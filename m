Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414270;
	b=hRHhLszy9TqlrbuClHDG0otxdknV230f2hVCJQ/xU9hWMtpdsc6X4BSRVbNQ+y9byDIf
	 Hm+Jr8a095j/N3C+ncbqkzq58/0pLV0MhPCaIFE48CjVRq2mmwVK3a4CgaP90DblQRGoI
	 zsB+NsN0x3Cdi3L38tDjYOkDqYPbcyZ+JTgKriTNiV//sxr67Wug2Z+DqMbdIXFsm6On+
	 yP49TP8vE1L+zMn0ISHqcaIKwPR75H+G0aQsSJ9OfdeCf+bAVIDWGz1tOkQFVwwX77iEV
	 ck9LPFAv1cr+3vRqUOgmkxe6vFXTkllCK1ubFyxYNzF4iBozclQzQW8sspP22rQoqIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414270;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3X0p1kWJ/gwz3FkfjpnIauhxfBlSmrrboLdRDtdMzyk=;
	b=HTsRz7XmxuprkHM056Pe8WJzUY+DONiJDUPXgdTAd85E6ztNLBg2I/KRb9INVKT+vSN1
	 S5xoGre1MPnMYQHVvMKLJFC1GRnvckQ7EN6Bqi5VCRT4zZY45jsOaNujuTIA0yfDJ6irC
	 kv5JwHR38eUDR7iKvBRSxHdc7Io8Oqxel7GbBE10PGusKdb19hvbUalkzITH6h3jITkQy
	 f245Y+zBD/SKwUuKHl06HdcDiM1ghh3aFsdDeRBMUWps4JNvenqSY41kRJs1xTIAziDN5
	 xtlAe2ypVPJKs1t35AffnszuWR56XhK1pJ826HpjuNSPY9o5BypwIACtb6DV1jzRxuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IozCnRkP;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 582C5606A321
	for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 09:44:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 582C5606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IozCnRkP
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f037bc348dso13213715ad.0
        for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 01:44:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414270; x=1798019070; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3X0p1kWJ/gwz3FkfjpnIauhxfBlSmrrboLdRDtdMzyk=;
        b=IozCnRkPHgnQWbAAC8n1rcHNii4dcGR20KYRNBvJnuLvmtGbOv0dXhEreDfwa3XBat
         mVJii2w7KTzwlXfhXglqRSvAo/m6dDRQcZCMQ1yhOAQfrpKxOHfu08G7/MTa+3ewj9eb
         SumpXFqdBoQsqHHXi0aQgd5GffI/N7xJEwBaVesGrubnW3IhxjWsymtBMDPdBpVCapYO
         Dp1M5+9Hz4uE6Rgf3WxpqkDBOhpbbEY+N45PvOB8ajQnSTQMFqpWkBW0EyZmfwexfNW8
         +zqnKDCDHelDevgIPMZu+qtTInpvE+I54eMZpUFYmfE2tltr3BwomrNBbWzwewRqFJ7p
         /1SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414270; x=1798019070;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3X0p1kWJ/gwz3FkfjpnIauhxfBlSmrrboLdRDtdMzyk=;
        b=VZNHSxVxLO/Z5/zdSMXO3brnnPKYzukHLh8cOY/fvgXkODyfIlnrs1irCuLZd484aq
         Zj/0j6gdMWx4WIKbZfKRO4d3jgeJmPQ6lelttszPJ2Y7ZUwLlxTZyEtzReQarMVPZ65c
         m/49t8MjJUW6WD10Ala9r/QnwPjxT18K3ejKBBDZIP+dzaVsO1YLnJ/ROcdZgSY477JU
         cLg9/StoeXZuuPg18iN1KJymfcQHGPlhuYD2O1sOVT99nO952TmtWfctKablf7NpY2HH
         iLeInPDO/FB2xTjWWhfhHaaslqRN/2SAfIqc0sLPZFWOY74V8kvWsQ+8p6HGOGDaWP/9
         8xVg==
X-Forwarded-Encrypted: i=1; AL+hErEaYcKkvtETk/YdXKTfVD+34e7Wa/54iG/BajmWmMJbq00VoCUwevqkUlRsZL0SrFkh6afP6hzZv1eRL/Jg6A==@lists.linux.dev
X-Gm-Message-State: AB4q+uGYjjbNko8vrTPUNAltarDdmE79My/Gv1RVg90endmae+oUryha
	PjRSek16xmEx+neEBSKDRLv74pOL6MAjz3VjuBPb0Q2hIVys+naIHuJS
X-Gm-Gg: AZFdTZdHO6eD8i3SaTWpXNPJ9QZeSsj/h1xsFbkUwSFxtsxsbG8NWDTGcjFr5Biss6A
	ECg/C4M5i9WU3dwj7a9oDlOxXLkUOUQAXc1xt+ln4aIh44y/uU2wXgFu6lBM7LCcZqeK4X6UT12
	Entcv6mFT2YJ8zzXoS4+kNBdBBNS/5SDWL8RpeVIh2Tc+sYm8C91zECsHR/uFpabhvFP9ZKWuyE
	KQcIpllqZmPNjD2sx7pbtMINHnmLSJMsULyLNt3hDBxt0snXxDa0mL7Wt0NvvmMCKVukc4J3wFF
	7vfX2ZKesxFpPyrpCDtFT1dhfoGVX6/BO38xPBIUG3abL05WXNdIoylRBUP2TZd1qs+eTMjaklm
	Mld0UVM/6Bbt+wDXYeZtBmThnjiCTgXl/8T/jfjN1uYuuJ7NWrgQQa/5WwfQfN5F7iGJub0n9aF
	hnzNAr4m68dzDt9eUUD0/I9u7oHeHo/s+po3CfH2DSPG+2SdsfK0/gjDJMhGPLFhNRGbf3xVxA+
	h4/0puuV70+tszrpNGixtBbKjqpB+XsOmqKGCgfPwIfygkVXd4ArEr58fBpdCerdfOrCFjY5Xxh
	XvEReZyBlRrYZb/eBfNuUJtpEF25JdmvcO70fd3GzJvEygXfmqAmxWvWFKIfOw==
X-Received: by 2002:a17:903:37cc:b0:2ee:1f51:32ea with SMTP id d9443c01a7336-2f51ff750a7mr17346625ad.25.1797414269602;
        Wed, 16 Dec 2026 01:44:29 -0800 (PST)
Received: from shan-YTG-XXX.. ([209.33.166.175])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9b4bbsm42539625ad.44.2026.12.16.01.44.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:44:29 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Thomas Gleixner <tglx@kernel.org>,
	Radu Rendec <radu@rendec.net>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Cristian Birsan <cristian.birsan@microchip.com>,
	Joshua Henderson <joshua.henderson@microchip.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Kees Cook <kees+treewide@kernel.org>,
	Brian Masney <bmasney@redhat.com>,
	Andrei Pistirica <andrei.pistirica@microchip.com>,
	Alan Cox <alan@linux.intel.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH v3 1/3] irqchip/irq-pic32-evic: Set IRQCHIP_EOI_THREADED for level IRQs
Date: Wed, 16 Dec 2026 17:43:50 +0800
Message-ID: <20261216094352.137749-2-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216094352.137749-1-shanshanzhang711@gmail.com>
References: <20261216094352.137749-1-shanshanzhang711@gmail.com>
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

PIC32 EVIC level/persistent interrupts require the peripheral condition
to be cleared before the IFS bit can be acked.  The ->irq_eoi callback
writes IFSCLR for that purpose.

When such an interrupt is handled by a threaded handler,
handle_fasteoi_irq() masks the interrupt and wakes the thread.  Without
IRQCHIP_EOI_THREADED, cond_unmask_eoi_irq() calls ->irq_eoi before the
threaded handler has cleared the peripheral condition.  Unmasking the
interrupt after the thread completes can therefore retrigger the same
level interrupt.

Set IRQCHIP_EOI_THREADED so ->irq_eoi is deferred to
unmask_threaded_irq() and is issued after the threaded handler has
completed.  Non-threaded handlers still get the same immediate EOI via
handle_fasteoi_irq().

This is a prerequisite for threading the persistent RX/TX interrupts of
the PIC32 UART driver.

Fixes: aaa8666ada78 ("IRQCHIP: irq-pic32-evic: Add support for PIC32 interrupt controller")
Link: https://lore.kernel.org/all/sashiko-outbox-266387@kernel.org/
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
Changes in v2:
- New prerequisite patch: set IRQCHIP_EOI_THREADED on the EVIC level
  chip so a threaded handler completes before the level interrupt is
  acked and unmasked (Sashiko).

 drivers/irqchip/irq-pic32-evic.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/irqchip/irq-pic32-evic.c b/drivers/irqchip/irq-pic32-evic.c
index 3c48288c9e6c..01a18e57d555 100644
--- a/drivers/irqchip/irq-pic32-evic.c
+++ b/drivers/irqchip/irq-pic32-evic.c
@@ -280,7 +280,8 @@ static int __init pic32_of_init(struct device_node *node,
 		gc->chip_types[0].chip.irq_eoi		= irq_gc_ack_set_bit;
 		gc->chip_types[0].chip.irq_mask		= irq_gc_mask_clr_bit;
 		gc->chip_types[0].chip.irq_unmask	= irq_gc_mask_set_bit;
-		gc->chip_types[0].chip.flags		= IRQCHIP_SKIP_SET_WAKE;
+		gc->chip_types[0].chip.flags		= IRQCHIP_EOI_THREADED |
+							  IRQCHIP_SKIP_SET_WAKE;
 
 		/* Edge interrupts */
 		gc->chip_types[1].type			= IRQ_TYPE_EDGE_BOTH;
-- 
2.43.0

