Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612499;
	b=EsZnDWIEnMYvPohDgsCA4qBg2tv6WxHtV0bcbFVZnGDj6sNoJcLdv1KE+pu8YB4qqOcN
	 FQ5EixQdpFmHWFfV7983ctwNhtm4E2jqhhTvO1g3YwfY/SdzvUa4w92fgnmglCoe/qcJH
	 1O1ZxYhSrm9dcbPw36zd0PJKozp/jsHTpd1L3xwAydBwcecNAPq1mIBHucMm781ABlOTg
	 D4jYPz45W7AtbP5ZCQxrnrnu5ldmSECHM+cJynrQ8tH1CqAwSjyS7I33B2rviF7VVama2
	 /L9b/irEh7Ui15oVPj/8mDv+jgMlKoOLI3EkHyUxLDkkrMeg1IgOxa9NOtVTvBHalUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612499;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WGtV1WMvlQj1Plomzv7YDU6jmishg026tzIBH4EZj20=;
	b=Pmo0slUFoYqiUue/iZjCUBz+Gn5tfxcJdzUlBePevFrZd6Q/IwZjp6RVkULE+nkoqwlU
	 1ikrrkDEpI34gc/cMWguYSB99JqYIoQddWhtCz50DjtozGNpc9MvuRn2SUwZflxBJWzlh
	 webDN0C6XCj9ST3FH9q+977KfaKnpc9jcsv7KBAh0Lnse6cZG3zpmAPvryQH2boYBR41X
	 2QAQwZe6JBBqo9DNlNLXgsYATdd3dcSsZ4Z6YSwS/IV0JxqEHVaIH6n37eYHx7xyOF1qS
	 /mtApsJBurPCsvfu0dTH0l6Kj+srPU8Za3V3uBRPfW+Z5LLnfYoOcptrHoySMdcUjCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="GBv0Q/gn";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09953606A33D;
	Fri, 18 Dec 2026 16:48:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GBv0Q/gn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C38F21F000DD;
	Fri, 18 Dec 2026 16:48:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797612498;
	bh=WGtV1WMvlQj1Plomzv7YDU6jmishg026tzIBH4EZj20=;
	h=From:To:Cc:Subject:Date;
	b=GBv0Q/gnZqGS/HFe7Ra/giXuxkCChh5HKQwdp6MtjJUZ+V3RD2rgR9u/I/O7AofXp
	 2/Y4771vVPtksuux4gvYLiHIcprhrPDqqsI2VqYhEdgaAM2H5lHKNZhWJ6/h84VGrJ
	 42Nn+nmwgyVMOutbHHDpQEwGrKdllnxBE1kfZH5PrKVPMBUeW7fXfvG4sJbEIwOfC5
	 wkkT157bvBq3seHAoY+pNBhZMY0JpB+dGinbFwZxUpwQEf8NKMGeznY17+decOourG
	 a5fgRQk1K3lHlbCqSofWl+BM+Jk5RmZ7/ajkE40ZBnysSKBDJWNgk5yIpNk5ctL0P9
	 QgwRDuyQJHx4Q==
From: Sasha Levin <sashal@kernel.org>
To: Linus Walleij <linusw@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-usb@vger.kernel.org,
	linux-rt-devel@lists.linux.dev
Subject: [PATCH] usb: fotg210-udc: fix recursive locking on CLEAR_FEATURE(ENDPOINT_HALT)
Date: Fri, 18 Dec 2026 11:48:16 -0500
Message-ID: <20261218164816.3544490-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

fotg210_irq() calls fotg210_setup_packet() with fotg210->lock held. For
CLEAR_FEATURE(ENDPOINT_HALT) on an endpoint that was halted with
usb_ep_set_halt(), fotg210_clear_feature() calls
fotg210_set_halt_and_wedge(), which takes fotg210->lock again. Lockdep
reports recursive locking, and SMP or PREEMPT_RT kernels deadlock in the
interrupt handler.

Move the body of fotg210_set_halt_and_wedge() into an unlocked helper
and call that from fotg210_clear_feature().

Found with slockdep.

Fixes: b84a8dee23fd ("usb: gadget: add Faraday fotg210_udc driver")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/usb/fotg210/fotg210-udc.c | 23 ++++++++++++-----------
 1 file changed, 12 insertions(+), 11 deletions(-)

diff --git a/drivers/usb/fotg210/fotg210-udc.c b/drivers/usb/fotg210/fotg210-udc.c
index e172f6a7856d8..0ff5c686e1fca 100644
--- a/drivers/usb/fotg210/fotg210-udc.c
+++ b/drivers/usb/fotg210/fotg210-udc.c
@@ -492,17 +492,10 @@ static void fotg210_clear_epnstall(struct fotg210_ep *ep)
 	iowrite32(value, reg);
 }
 
-static int fotg210_set_halt_and_wedge(struct usb_ep *_ep, int value, int wedge)
+static void __fotg210_set_halt_and_wedge(struct fotg210_ep *ep, int value,
+					 int wedge)
 {
-	struct fotg210_ep *ep;
-	struct fotg210_udc *fotg210;
-	unsigned long flags;
-
-	ep = container_of(_ep, struct fotg210_ep, ep);
-
-	fotg210 = ep->fotg210;
-
-	spin_lock_irqsave(&ep->fotg210->lock, flags);
+	struct fotg210_udc *fotg210 = ep->fotg210;
 
 	if (value) {
 		fotg210_set_epnstall(ep);
@@ -517,7 +510,15 @@ static int fotg210_set_halt_and_wedge(struct usb_ep *_ep, int value, int wedge)
 		if (!list_empty(&ep->queue))
 			fotg210_enable_fifo_int(ep);
 	}
+}
+
+static int fotg210_set_halt_and_wedge(struct usb_ep *_ep, int value, int wedge)
+{
+	struct fotg210_ep *ep = container_of(_ep, struct fotg210_ep, ep);
+	unsigned long flags;
 
+	spin_lock_irqsave(&ep->fotg210->lock, flags);
+	__fotg210_set_halt_and_wedge(ep, value, wedge);
 	spin_unlock_irqrestore(&ep->fotg210->lock, flags);
 	return 0;
 }
@@ -704,7 +705,7 @@ static void fotg210_clear_feature(struct fotg210_udc *fotg210,
 				break;
 			}
 			if (ep->stall)
-				fotg210_set_halt_and_wedge(&ep->ep, 0, 0);
+				__fotg210_set_halt_and_wedge(ep, 0, 0);
 		}
 		fotg210_set_cxdone(fotg210);
 		break;
-- 
2.53.0

