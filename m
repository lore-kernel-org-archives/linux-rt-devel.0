Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797168398;
	b=bbCoHwcq+AzdGjrK48OUOoS2eeK0HPfdhdVMR+UbfExUacqaTpRynJKI20odz8ImVF91
	 +6cUrYZ0U7T5LQgFOSKWH6g+rYaFLRKe71M+jdF8lkNxD3ChnYlIl2i6ctYPcvG89keN3
	 XukXIE774IEQBJVDNc8QUwgfARdULh08ek3inMQskySACukoozs7IGvhmYGyOJTY8PcAD
	 1Fx+6mYSSlT0wL7cVdW1X/sB0+Gnu7ni5aJuOioFJlUnQujcNgcqaUuWttwLQB/sWY/vT
	 96SyGs0Y1DfxW6P8DagsTFIW+k/kidrAREsfp2x8G9g3UhxiOtGmJqugZmbLPGa8xlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797168398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sh23AfV+j5pNS56wX226GuZVPE+UO5l7rDT4SVss7Uo=;
	b=G9FzMi5T+l/sOTOqJf45/Tq+oxorX/zLjvQgeBA8xz9HS/oFcHYz8cssuR2MnqWmBnfE
	 hbc24QVsO3XUfGx/hS2XvRiYQHxooGwmT8QXLHddrAwjTvqDZazcd18DgVU68QldGX8qk
	 ukgKNAmIoVYYXfV0pAYZgRB5XtbeC5GH1jEARhlKrZrUptsV7jJ49lSXBKIT5FDagzWKk
	 E/Ku/hqhyzbowzZA8iRwbgAbTNZbpuaoy5B9qu30d5w9D8uTp+4taczPsoZ5//pP+bsWe
	 gtzhICiJeseKZJ1owX+mP0YZnwYWFRXrFHdKDZPWz9OQB++6ahL6yknV+Ox9WYY3orQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="w/L+gPk/";
	arc=none smtp.remote-ip=74.125.227.201
Received: from mail-pi2-f9.google.com (mail-pi2-f9.google.com [74.125.227.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22306606A32C
	for <linux-rt-devel@lists.linux.dev>; Sun, 13 Dec 2026 13:26:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22306606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w/L+gPk/
Received: by mail-pi2-f9.google.com with SMTP id 41be03b00d2f7-ce18ca183daso1288219a12.0
        for <linux-rt-devel@lists.linux.dev>; Sun, 13 Dec 2026 05:26:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797168397; x=1797773197; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sh23AfV+j5pNS56wX226GuZVPE+UO5l7rDT4SVss7Uo=;
        b=w/L+gPk/wtS9N/6EGC84p6/4y8nnL+l74DBWqrUUkEkJGQXX0Rg9NFoHyawiERe3FE
         xAx6vjBesBwOTKMOSUuBuw0HyRgYaKAVTAvBdRUb4p1yYyoqKgc/6psd+jLqAUPxdJm5
         DGETy8k8lF/yTrqOeIAKl+pTx5VbinpqNlkezX9Pu4mG9dW+IoW+6lXKebJsurXokDs4
         3DUqo7PpPgnXmw793IiUOJteCWU0wbOMhvbcS/LHbbHLAtkEOk1HVIOhOnvePIsYKM2C
         bHdpAX2N5XPSPF9NoO2YblZbQUgHmYfcPl8ooXkhTrFv7wLWj3gmHFrImU0z3SZXg0Sb
         kubw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797168397; x=1797773197;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sh23AfV+j5pNS56wX226GuZVPE+UO5l7rDT4SVss7Uo=;
        b=s/y/BYT+MZRWBuYihV+vVcAozzzcexL2cVl7T7h2PnFQAY7UvsrqYKVZda2AYQVHQE
         OkOV3sbSPI6FgsIPOaEghiCQ6vzlrydPuXQJ+D912ObulbCrpNoPS/e2MffmosUy1ZMO
         plmk3ygaqvpM8DQvp2ofaCe8QJfp8MD/5qWXY1KLQTeALPvNBk4sX1t6udTYwd4TIwEd
         VtVgf//fCEPUdKdrzDwQFuEqBxiPd7bJNHkLa1i5w0wrBGGkLNxd1ocOILhvsfGfN5tM
         Yy9FPhevpizLZiIkjfCvkTQZO/OZfe/amQ1TL3NhLxGum0Byg6GZkqzOYOE2XEtM4C/c
         SBnw==
X-Forwarded-Encrypted: i=1; AL+hErGNlg0zMwRRpaeCoTX0/cdjbdrBcjvmHeluFKmVMNN9qayTHP667nx9L1Bbsg2avG8nx7qd/ah7dFI3wrMH6w==@lists.linux.dev
X-Gm-Message-State: APuU4Z/OUsJcSj1GDKXsleW3f8+9sUA1pEnKl8mgczB540gDnm1ZMMLP
	0CcC7E3aX8bILRiVpOgeZj2nOunrkFym6ZOeDdNro0yNFLdraVJUe59z
X-Gm-Gg: AZFdTZfyGn96PcoBUSQGW9ezdqMq/0IYxmD2HDzhUINjHHpA+wtHrzCC3fryWmI3Ss1
	Joixf6d0SzSjxMiGKXL/Ajl4P25gfkwM18UEEEHuE1NsOSCRSilkVT9M16DADKHfvKpzCSIGtAz
	b1LgM0AuvMqVIoUlnXCPj+wNVLkMFZMYPfKFlHK/Onkz95dHgVBH+xX05JKousadwGCWZgTX/FW
	tdrYFYnrngB2Ri2HSgnCL/hD4XdmtvjIw62QewhhB0MO5f6v9L31mtzUeZsAc0CqivaABnnR0wy
	8eZyH6Siq5FhXaZRaH97NjgV2mr5rQOuQ6nceG7MEY8erQpCy0Xn3FDvCB42U9RyVgbLOvziv7Y
	3wyzLkcvqRDh+CjAHQJv8fCN6S+oSFQO4XrsiX6RlAVUcttHELIoplO8/XLO3UOGwRcs4CbukI/
	L7Myg5AO9zxAs9927QFFNDOuOoux7fhuORNN1aA659eLKvxsOoSbLoRiGJVrxXa1jGghbbKwWlo
	rlfiv5/gZegyGuhQcgX3Rr/IK26D2FJWPRFg/ogOQtVgtwE2GjcMKkELWrgTf/yxmkzcTD8uenC
	c8f5PkvcBrlX3Fx66g3Otw2DyHZc7QV592cjpIDUSJz4YfoYn28Q0msgnqcNHbdAkJ+2hRlN86q
	jaqXVKdcXrZSEQC7HM5Q=
X-Received: by 2002:a05:6a21:2c04:b0:40b:68e:ea21 with SMTP id adf61e73a8af0-42341f1ac34mr3142645637.19.1797168397495;
        Sun, 13 Dec 2026 05:26:37 -0800 (PST)
Received: from shan-YTG-XXX.. (ec2-16-106-84-210.ap-east-1.compute.amazonaws.com. [16.106.84.210])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bb6f98edsm1006532a12.0.2026.12.13.05.26.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 05:26:37 -0800 (PST)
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
Subject: [PATCH v2 1/3] irqchip/irq-pic32-evic: Set IRQCHIP_EOI_THREADED for level IRQs
Date: Sun, 13 Dec 2026 21:26:03 +0800
Message-ID: <0a79dd708e4e86c789f5bbabf88d5819c46f9df7.1797168239.git.shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797168239.git.shanshanzhang711@gmail.com>
References: <sashiko-outbox-266387@kernel.org> <cover.1797168239.git.shanshanzhang711@gmail.com>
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

