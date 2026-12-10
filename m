Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796886881;
	b=tNHUtTlePPPw20lWDKM5pmRou2iCc9C6Ex+folmSufSwdLTqSyXUSwL7VGH/BYjnCZvM
	 XWF+JifNEHvgpsLkTy+V26JKuiMbXFh+nY5BcNKcekrqXKHkk+EO/HQ/ph+5Ic1CRccCU
	 9RlQ0L0QEuchoGSmkVIfI9263+aeEsxnRy5lCkPK/2VKPomHzu3b4Qo5ecDVeuX6Ervno
	 AIc/SzlSIHMqBao3k5TgNOd3ysYgJrVH/dHuVGNAx1Na6KO/pOc2h4qbcrw8rJ4dzZe3l
	 pRqQIboc0wuZvbOv7egnYbozBmn3PTVL3T1i1uDESpMf4hY4uWfxGRV4FShiyHoltKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796886881;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tDuOD0ZpyDAzYbj0aTV/+a/bNzPsZlxzWCmjqUqCGfY=;
	b=M9IXjdv4gVT6ban67umLa8jfdOBvSjw1NmwoztNnx1EK/W5a902PtHL4OQNiI/hx/UI2
	 xzu4K6jIPbw+wce5Q4msl7w85sWe4hRtEuaoEWdS1RSPvfmCLHiBDdoidFYinBrbvLaRL
	 HiOgibFhbCMKpw+WEa4ZBcDCUPbrsKvw5535ez9d1FJOJKwRqq8PT1Ez09n3WBY66pI/P
	 u0yL1Um7NBwvj/s89tW3g9R5XdSzsnXsuTniupJ+fyG/HLIoOuh2hwv+ifS7Me5xG4mc/
	 a+YXySukdJ/KqPk+jCPF2VcfGnpHR01WMPoYyJD3lyWw2BpmdKShbOFzqYcEPxbT73A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VyHxKKSG;
	arc=none smtp.remote-ip=74.125.227.128
Received: from mail-pj2-f0.google.com (mail-pj2-f0.google.com [74.125.227.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69F05606A325
	for <linux-rt-devel@lists.linux.dev>; Thu, 10 Dec 2026 07:14:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69F05606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VyHxKKSG
Received: by mail-pj2-f0.google.com with SMTP id 98e67ed59e1d1-3b5aabaaf5cso520620a91.1
        for <linux-rt-devel@lists.linux.dev>; Wed, 09 Dec 2026 23:14:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796886880; x=1797491680; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tDuOD0ZpyDAzYbj0aTV/+a/bNzPsZlxzWCmjqUqCGfY=;
        b=VyHxKKSGCBEod9AhOnktOQqe68yoyHKmL/r3OBDKi7D40NNnTBb44nDMtrgxf2ZYJ3
         9qPyGFvvJt0tozXKdQKQaBjf2SHvX/11dSi3rXabMujIrcI/T0JFtmyos+DiqWVy2ou5
         PjoA4ACUFOj+S0gEh9ugF7y58oqri5hYes5s0e27IwKIm8WZYjrerpRonGypYolvKRlf
         Zlax1KZF4W51eOf1o/mF0H6BLnGh2nMTeRBAdefHBe9VMU/bIS/DIM1hPmrCVMO5mszT
         RWOifTntoWVwkLtC7/hcW9BNIh1Z9ufSsnrby/3HiW7yWmK5JOCYjhPNAfTPDH/SvBaI
         58Ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796886880; x=1797491680;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tDuOD0ZpyDAzYbj0aTV/+a/bNzPsZlxzWCmjqUqCGfY=;
        b=WSXWpTnhdJur3gzjiIpvKFYNR6Pxw0aQertsKHjjWn6YGAuYFn39YY0CGSp9itimPy
         VvRwJboaTS30vbbUL+ki1w9+fBN0JW/N50f+I347p62gtXOGQnXCuO7HoAtozy5s/bq6
         bqFYfw8zhlNrihlDutIg20ll9DcO8SZnxfBQX+leH7nMSwGsRyGES8ewZA5z1c276Nad
         ybUS3EymMk3fQ5Vd76vQX6kBJmb+L01kuOpL+czWBVEYTEtf/uiIlcxDRYEwpSJLsaM8
         /WoqkgtPyksmeQQ3Bgwrz6bqrqRcgXorAT5gvlpM1gpOGyup8PhY8bsEojyeFzde6HX2
         qtZw==
X-Forwarded-Encrypted: i=1; AL+hErFGYWIS2Qx+mk3tQqPq9+eMFjTzcyJ1B3OjqU4LLOk4DIIlBa+VSNHUWDzYz0jAxdmexa4HpBDnjcislsxMgg==@lists.linux.dev
X-Gm-Message-State: AB4q+uGkIMVkVHd5fqeEgQfVSuPdNasdT7Dvn2yFbOlDcoaBV+4d7fxI
	6oXUEsIP/UqB+pRPE/Z9mHxcy3YiDPGZUyXn3W15lALlDSxPVpokXL+7
X-Gm-Gg: AZFdTZc5Luk3Ok5frwGHttMCe0Cw0jKHIWxXcAdpLa+L4BPaysSvOc5Ym37nEE/lWtX
	TI4ZkQyhvD3KLOnUmbj5yRSfNYeMX8k2jRG41/ukstiseD+2/KePXUh07y//rg/A4SovfKNtelo
	OG0QhPsR+bbnotI38P+YWezEygq8jT3lButXSm1JiCNCEqywaDafbOeBTmEiT1vlsGCbeYKbaIP
	RiN10L5HOBEWcaT+BLTiEtyMCLSd0CoF8dTvxC1G0xBN2B3FL2dMevSTtkALdWSIEDw2/UVi42u
	3aDpMc+9x2auBx36eN5Po5C7i1p50SpK3/7r0xyJ47SX0IZHYwSz8e1c+imxwIRpeUJmPDITS9+
	WKwF75BOqKUkUg6zCrNEyoB4vzjXgb9iGTLK7I6TsqnzKN4EsHTwiuzk+zq73xwaiRtYoxHNzif
	OYepq9ozaZFScUHTKq78U5/CYfjTZyBcWtpz0YJTpYwZhjK9J6gHTPqXkj8B6T4e3k+jy3tIpnZ
	Q6tpz/XqPGPaOPAmp0WSYvb1u+z4HjLP9P6Pd+ViACp9YOa8ztE/xrFME06rfQTN9OhYzoQm8Mi
	9HDY+YzesQ5mBqovg36ikZEEQInkFlEYHukD23YBzpw0fOl8gvWnrMHcFcTlsdEB0718sOweGNs
	7DPT7qkmvZ5GfaLCXTOo=
X-Received: by 2002:a17:90b:1d04:b0:3b0:d070:3c46 with SMTP id 98e67ed59e1d1-3b86f59700emr4868833a91.12.1796886879574;
        Wed, 09 Dec 2026 23:14:39 -0800 (PST)
Received: from shan-YTG-XXX.. (ec2-18-166-118-38.ap-east-1.compute.amazonaws.com. [18.166.118.38])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a05433c3sm1986369a91.7.2026.12.09.23.14.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 23:14:39 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Thomas Gleixner <tglx@kernel.org>,
	linux-kernel@vger.kernel.org
Cc: Radu Rendec <radu@rendec.net>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Paul Burton <paulburton@kernel.org>,
	Marc Zyngier <maz@kernel.org>,
	Paul Cercueil <paul@crapouillou.net>,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH v3] irqchip/ingenic-tcu: Use direct MMIO access in IRQ path
Date: Thu, 10 Dec 2026 15:14:17 +0800
Message-ID: <20261210071417.370348-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <87ecbqi0cl.ffs@fw13>
References: <87ecbqi0cl.ffs@fw13>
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

The TCU IRQ cascade handler runs under the parent IRQ descriptor lock,
and the generic irq_chip callbacks run under the generic chip raw
spinlock. They currently access the TCU registers through a regmap
returned by device_node_to_regmap().

The TCU device node is shared with other drivers, so this regmap may
already have been created as a generic syscon regmap backed by
spinlock_t, which sleeps under PREEMPT_RT. Map the TCU registers
directly and use the generic chip MMIO accessors instead. This avoids
the sleeping lock access and does not create or register a second
regmap for the shared node.

Fixes: 9536eba03ec7 ("irqchip: Add irq-ingenic-tcu driver")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
Changes in v3:
- Use the proper irqchip/ingenic-tcu subject prefix.
- Capitalize the subject description per tip-tree rules.

Changes in v2:
- Do not create or publish a second regmap for the shared TCU node.
- Use direct generic-chip MMIO accessors in the IRQ path.

Link: https://lore.kernel.org/all/20261209120316.301331-1-shanshanzhang711@gmail.com/
Link: https://lore.kernel.org/all/20261209125743.328465-1-shanshanzhang711@gmail.com/
Link: https://lore.kernel.org/all/20261209161729.t3R-ysvn@linutronix.de/
Link: https://lore.kernel.org/all/87ecbqi0cl.ffs@fw13/
---
 drivers/irqchip/irq-ingenic-tcu.c | 43 ++++++++++++++-----------------
 1 file changed, 19 insertions(+), 24 deletions(-)

diff --git a/drivers/irqchip/irq-ingenic-tcu.c b/drivers/irqchip/irq-ingenic-tcu.c
index eebfdf107bd9..e9ab234486de 100644
--- a/drivers/irqchip/irq-ingenic-tcu.c
+++ b/drivers/irqchip/irq-ingenic-tcu.c
@@ -9,12 +9,10 @@
 #include <linux/irqchip.h>
 #include <linux/irqchip/chained_irq.h>
 #include <linux/mfd/ingenic-tcu.h>
-#include <linux/mfd/syscon.h>
+#include <linux/of_address.h>
 #include <linux/of_irq.h>
-#include <linux/regmap.h>
 
 struct ingenic_tcu {
-	struct regmap *map;
 	struct clk *clk;
 	struct irq_domain *domain;
 	unsigned int nb_parent_irqs;
@@ -26,13 +24,12 @@ static void ingenic_tcu_intc_cascade(struct irq_desc *desc)
 	struct irq_chip *irq_chip = irq_data_get_irq_chip(&desc->irq_data);
 	struct irq_domain *domain = irq_desc_get_handler_data(desc);
 	struct irq_chip_generic *gc = irq_get_domain_generic_chip(domain, 0);
-	struct regmap *map = gc->private;
-	uint32_t irq_reg, irq_mask;
+	u32 irq_reg, irq_mask;
 	unsigned long bits;
 	unsigned int i;
 
-	regmap_read(map, TCU_REG_TFR, &irq_reg);
-	regmap_read(map, TCU_REG_TMR, &irq_mask);
+	irq_reg = irq_reg_readl(gc, TCU_REG_TFR);
+	irq_mask = irq_reg_readl(gc, TCU_REG_TMR);
 
 	chained_irq_enter(irq_chip, desc);
 
@@ -49,12 +46,11 @@ static void ingenic_tcu_gc_unmask_enable_reg(struct irq_data *d)
 {
 	struct irq_chip_generic *gc = irq_data_get_irq_chip_data(d);
 	struct irq_chip_type *ct = irq_data_get_chip_type(d);
-	struct regmap *map = gc->private;
 	u32 mask = d->mask;
 
 	guard(raw_spinlock)(&gc->lock);
-	regmap_write(map, ct->regs.ack, mask);
-	regmap_write(map, ct->regs.enable, mask);
+	irq_reg_writel(gc, mask, ct->regs.ack);
+	irq_reg_writel(gc, mask, ct->regs.enable);
 	*ct->mask_cache |= mask;
 }
 
@@ -62,11 +58,10 @@ static void ingenic_tcu_gc_mask_disable_reg(struct irq_data *d)
 {
 	struct irq_chip_generic *gc = irq_data_get_irq_chip_data(d);
 	struct irq_chip_type *ct = irq_data_get_chip_type(d);
-	struct regmap *map = gc->private;
 	u32 mask = d->mask;
 
 	guard(raw_spinlock)(&gc->lock);
-	regmap_write(map, ct->regs.disable, mask);
+	irq_reg_writel(gc, mask, ct->regs.disable);
 	*ct->mask_cache &= ~mask;
 }
 
@@ -74,12 +69,11 @@ static void ingenic_tcu_gc_mask_disable_reg_and_ack(struct irq_data *d)
 {
 	struct irq_chip_generic *gc = irq_data_get_irq_chip_data(d);
 	struct irq_chip_type *ct = irq_data_get_chip_type(d);
-	struct regmap *map = gc->private;
 	u32 mask = d->mask;
 
 	guard(raw_spinlock)(&gc->lock);
-	regmap_write(map, ct->regs.ack, mask);
-	regmap_write(map, ct->regs.disable, mask);
+	irq_reg_writel(gc, mask, ct->regs.ack);
+	irq_reg_writel(gc, mask, ct->regs.disable);
 }
 
 static int __init ingenic_tcu_irq_init(struct device_node *np,
@@ -88,19 +82,19 @@ static int __init ingenic_tcu_irq_init(struct device_node *np,
 	struct irq_chip_generic *gc;
 	struct irq_chip_type *ct;
 	struct ingenic_tcu *tcu;
-	struct regmap *map;
+	void __iomem *base;
 	unsigned int i;
 	int ret, irqs;
 
-	map = device_node_to_regmap(np);
-	if (IS_ERR(map))
-		return PTR_ERR(map);
+	base = of_iomap(np, 0);
+	if (!base)
+		return -ENOMEM;
 
 	tcu = kzalloc_obj(*tcu);
-	if (!tcu)
+	if (!tcu) {
+		iounmap(base);
 		return -ENOMEM;
-
-	tcu->map = map;
+	}
 
 	irqs = of_property_count_elems_of_size(np, "interrupts", sizeof(u32));
 	if (irqs < 0 || irqs > ARRAY_SIZE(tcu->parent_irqs)) {
@@ -129,8 +123,8 @@ static int __init ingenic_tcu_irq_init(struct device_node *np,
 	gc = irq_get_domain_generic_chip(tcu->domain, 0);
 	ct = gc->chip_types;
 
+	gc->reg_base = base;
 	gc->wake_enabled = IRQ_MSK(32);
-	gc->private = tcu->map;
 
 	ct->regs.disable = TCU_REG_TMSR;
 	ct->regs.enable = TCU_REG_TMCR;
@@ -141,7 +135,7 @@ static int __init ingenic_tcu_irq_init(struct device_node *np,
 	ct->chip.flags = IRQCHIP_MASK_ON_SUSPEND | IRQCHIP_SKIP_SET_WAKE;
 
 	/* Mask all IRQs by default */
-	regmap_write(tcu->map, TCU_REG_TMSR, IRQ_MSK(32));
+	irq_reg_writel(gc, IRQ_MSK(32), TCU_REG_TMSR);
 
 	/*
 	 * On JZ4740, timer 0 and timer 1 have their own interrupt line;
@@ -174,6 +168,7 @@ static int __init ingenic_tcu_irq_init(struct device_node *np,
 	irq_domain_remove(tcu->domain);
 err_free_tcu:
 	kfree(tcu);
+	iounmap(base);
 	return ret;
 }
 IRQCHIP_DECLARE(jz4740_tcu_irq, "ingenic,jz4740-tcu", ingenic_tcu_irq_init);
-- 
2.43.0

