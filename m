Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796954717;
	b=mhNIJ8cMxqX0KIr0Gp/D7AmRQeaaanVCNz82ckDY6iVmtnq5osK8+qLzlgStnkQYKsJZ
	 HrArizSCqiq6/rs0VuEdepuhJvcUXBZnMMtG5lVJ+Zf3qRXxshBYtxev6OrCAmDKb92wo
	 3NHevhBpzys5CbaPGQ1tlLgArAmXFC+BS9fGPr8M0i6peI41Zg1zRCuUzfcZh5RACtyFl
	 T88+o2XPQEHQYmEuhM+itt10dqudQ9gJ7tBgz695THpMkrR0HJUa2gieI9umTYoYcKvpF
	 UozfBwWfbX92ifs89xSPa3FeqyRxO5HS493r/mSBpV+wK+kr4B4mBdNQw2fJpJbn7jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796954717;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=goodFZggPOMyAAESs8nVihjxBwfC1G7wkFVJ7R0fylM=;
	b=0j01bUylRFCQ0jPUgSkjU8v68LQkDJVPbUIT14BihJEOV02KAlOwwlUldGBVMHbi40S0
	 6lFDC7J+v8bbC8YgMwl1L7R1EnCYNAYcAS/h1V03QxOIPMMvq2FsoCt0nzMlZTnOwEnQ5
	 MFJmRws0qf8aIqzTza2iEC7t+zFR+DA/+hl+iGSOnbcmNGC0D7sZSasJph7TO7lskeP88
	 +bdGqB6xqILJftwWh26UzKUg1ejR3T/jOIABuh2xYSdg1/o4h/H+Q88LgCsW/p2UlCcdH
	 Xprv5GW5vIxx0fW+Lq5AuBwIpw5g2i9UnDbwk4zhQpsryhd+GRho9EZArdJVVklyv4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EgPyDXZ6;
	arc=none smtp.remote-ip=74.125.227.128
Received: from mail-pj2-f0.google.com (mail-pj2-f0.google.com [74.125.227.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 676E1606A31A
	for <linux-rt-devel@lists.linux.dev>; Fri, 11 Dec 2026 02:05:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 676E1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EgPyDXZ6
Received: by mail-pj2-f0.google.com with SMTP id d9443c01a7336-2f15523ca79so234665ad.0
        for <linux-rt-devel@lists.linux.dev>; Thu, 10 Dec 2026 18:05:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796954717; x=1797559517; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=goodFZggPOMyAAESs8nVihjxBwfC1G7wkFVJ7R0fylM=;
        b=EgPyDXZ6TZOQhqa9K+pC/KKDTYR/qFmixQ+K5PQ49hAYScCtDu+tktouBs3yXwMnen
         kax4kJfzFvJLgTY20mlC48SBZbYbui2dt1xuV37g1QTcaDFX53l18tT83Z5RDdl7pDjZ
         z41xiVf666mnv0CCODlRqTTDLhPoFzAKR88VSVytJnvsD4F+chgPzeUT+WVYJUwp/BVD
         hwp9P0lDfWQN3uL6dPYCrlO/X2W6cTYBJ7OqnojdCX3FDe7vc18Oy9AluNCEGYG2ziBG
         OUio4ixg/jo4mjxHp8Ou698KF2O5N/JXRLZOh4By3c0nNnEk9joBDNYpSGXLCLz9/4hh
         XPUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796954717; x=1797559517;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=goodFZggPOMyAAESs8nVihjxBwfC1G7wkFVJ7R0fylM=;
        b=aA8NzevYuda0ZY8/91zwSFhw72OhBd0VzmP20O1YHfdOw4mkcinq4/9/BMBpjZdmx6
         sNQhZYzdJeRIJZdA50TgSmt74UHPwA4INeloDDnT5kaO+4SVKukX1a3l2qC7VhnLeWEF
         KgmNx0mGKpxs0k/RLx5RzbQVcTVdiVwmffLUogxiGZo0S7llMCLCT37YnO4dMq/LtgGr
         7CY/+osfjt37PLfSBZcPBSSh1wfk1WFft0swKPVvlFq2UWlXAlsodqVrTurDtLEhFGU9
         lOr2xHzCmhJ925gTRXpjclzWKZ8AQEdCjMqnTNXaK8MtrvnNcddQkOTIUEaHdX6jrUqP
         fXHQ==
X-Forwarded-Encrypted: i=1; AL+hErEyzphvqlHegc1Mn+xcjkzNn6xffEG+ApbLa+9vr4PSIMvXiMumD547rXsINg10Pnb3zA5xwEBnmrrYBQFdTA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEPZGNBghDXADrEbxaEjVNut9HsZ5ubquc2YJnbwjmh5xEUif7W
	hZ8gQaq3M5oXe4EASLz8RegJT1TUaB0lOYbfqsPZuwGmAAmIdRw0+QkG
X-Gm-Gg: AZFdTZfyWov1UJQebSc5/wffquRxDpER9+AAB0zUe6981YY3S1tBuVzk0UX/h5OH4a5
	VRi+6pVg7b/KtGdpC3jYNiA8+ss8AGHtIgg7MrON7o8aOICONoEoc4rgkWLWCaK92IGgdcpp4FK
	JQ4O55FjuyKuu+vZ/2y4yb+zp0skJImcV/CMLUEnoYzucvX2XZdgwzkOE82LHWkKk4l4dF3HdwT
	y6vZPS3gN1pZxzMc1v2ghexwEgieUo2KB8uiAYnF5ex/ybRaRNW7BaAUfFvKs7/55qdLqGoAIHp
	P3trghr1wjdVjrmt8LmVwHU213uili0xAdXdAWorckw261ZdpIQcQw0cFsIB3PGflExhBWbIrUP
	7vJAQgomwuGE3cyKH0q1JGHXp0Sta26HmqmPsWiEM2aKH7cxAIX7/nqMOKS/ANDHTewKzVgP6Kt
	kh8+ARg199+uxdVIFmUTMAQuJi62W6Adnj5mxq8rzZvr2JGYzaqY8Ju8+jXglHU9XfWVcMQ/CAs
	BuHaRnmJismzMsgEIylh43dK3UZBvTZaP6tQV5WeldlUadhsTEKJm3zRKd1SyTt/Je2EWZtuTuJ
	LpbNIG3VLX8xw1pCQSupgwjhrJuku5764CuJkFgT0D8gaH2sbEivubwvEYRp6Y4=
X-Received: by 2002:a17:903:4590:b0:2f0:d976:655a with SMTP id d9443c01a7336-2f47d36a8c7mr6889325ad.9.1796954716627;
        Thu, 10 Dec 2026 18:05:16 -0800 (PST)
Received: from shan-YTG-XXX.. ([209.33.167.226])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9ad693sm4738565ad.65.2026.12.10.18.05.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:05:15 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Thomas Gleixner <tglx@kernel.org>
Cc: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Radu Rendec <radu@rendec.net>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Paul Burton <paulburton@kernel.org>,
	Paul Cercueil <paul@crapouillou.net>,
	Marc Zyngier <maz@kernel.org>,
	linux-mips@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev
Subject: [PATCH v4] irqchip/ingenic-tcu: Use direct MMIO access in IRQ path
Date: Fri, 11 Dec 2026 10:04:57 +0800
Message-ID: <20261211020457.496198-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <8733s5hyeh.ffs@fw13>
References: <8733s5hyeh.ffs@fw13>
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

The TCU interrupt cascade handler runs in hardirq context. It currently
reads TFR and TMR through a regmap returned by device_node_to_regmap().
The generic irqchip callbacks use the same regmap.

The TCU device node is shared with other drivers, so the returned regmap
may already be backed by a spinlock_t, which sleeps under PREEMPT_RT.
Map the TCU registers directly and use the generic irqchip MMIO
accessors so the interrupt path does not depend on regmap locking. This
also avoids creating or publishing a duplicate regmap for the shared
node.

Drop the now-unused MFD_SYSCON selection and update the TCU
documentation. Use the generic irq_gc_mask_disable_reg() callback now
that its local implementation is identical.

Fixes: 9536eba03ec7 ("irqchip: Add irq-ingenic-tcu driver")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
Changes in v4:
- Use the generic irq_gc_mask_disable_reg() callback.
- Drop the now-unused select MFD_SYSCON.
- Update Documentation/arch/mips/ingenic-tcu.rst.
- Correct the commit message hardirq and shared-regmap description.
- Reorder the new base declaration per tip-tree rules.

Changes in v3:
- Use the proper irqchip/ingenic-tcu subject prefix.
- Capitalize the subject description per tip-tree rules.

Changes in v2:
- Do not create or publish a second regmap for the shared TCU node.
- Use direct generic-chip MMIO accessors in the IRQ path.

Link: https://lore.kernel.org/all/20261209120316.301331-1-shanshanzhang711@gmail.com/
Link: https://lore.kernel.org/all/20261209125743.328465-1-shanshanzhang711@gmail.com/
Link: https://lore.kernel.org/all/sashiko-outbox-258787@kernel.org/
Link: https://lore.kernel.org/all/20261209161729.t3R-ysvn@linutronix.de/
Link: https://lore.kernel.org/all/87ecbqi0cl.ffs@fw13/
Link: https://lore.kernel.org/all/20261210071417.370348-1-shanshanzhang711@gmail.com/
Link: https://lore.kernel.org/all/sashiko-outbox-260407@kernel.org/
Link: https://lore.kernel.org/all/8733s5hyeh.ffs@fw13/
---
 Documentation/arch/mips/ingenic-tcu.rst |  6 ++-
 drivers/irqchip/Kconfig                 |  1 -
 drivers/irqchip/irq-ingenic-tcu.c       | 54 +++++++++----------------
 3 files changed, 23 insertions(+), 38 deletions(-)

diff --git a/Documentation/arch/mips/ingenic-tcu.rst b/Documentation/arch/mips/ingenic-tcu.rst
index 2ce4cb1314dc..277fedb718e1 100644
--- a/Documentation/arch/mips/ingenic-tcu.rst
+++ b/Documentation/arch/mips/ingenic-tcu.rst
@@ -64,8 +64,10 @@ watchdog     drivers/watchdog/jz4740_wdt.c
 ===========  =====
 
 Because various functionalities of the TCU that belong to different drivers
-and frameworks can be controlled from the same registers, all of these
-drivers access their registers through the same regmap.
+and frameworks can be controlled from the same registers, most of these
+drivers access their registers through the same regmap. The interrupt
+controller instead maps the registers directly so that its interrupt path
+does not take a sleeping regmap lock in hardirq context.
 
 For more information regarding the devicetree bindings of the TCU drivers,
 have a look at Documentation/devicetree/bindings/timer/ingenic,tcu.yaml.
diff --git a/drivers/irqchip/Kconfig b/drivers/irqchip/Kconfig
index ca915fca0ef5..c0530a6b9303 100644
--- a/drivers/irqchip/Kconfig
+++ b/drivers/irqchip/Kconfig
@@ -421,7 +421,6 @@ config INGENIC_TCU_IRQ
 	bool "Ingenic JZ47xx TCU interrupt controller"
 	default MACH_INGENIC
 	depends on MIPS || COMPILE_TEST
-	select MFD_SYSCON
 	select GENERIC_IRQ_CHIP
 	help
 	  Support for interrupts in the Timer/Counter Unit (TCU) of the Ingenic
diff --git a/drivers/irqchip/irq-ingenic-tcu.c b/drivers/irqchip/irq-ingenic-tcu.c
index eebfdf107bd9..0e20d4b5a423 100644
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
 
@@ -49,58 +46,44 @@ static void ingenic_tcu_gc_unmask_enable_reg(struct irq_data *d)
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
 
-static void ingenic_tcu_gc_mask_disable_reg(struct irq_data *d)
-{
-	struct irq_chip_generic *gc = irq_data_get_irq_chip_data(d);
-	struct irq_chip_type *ct = irq_data_get_chip_type(d);
-	struct regmap *map = gc->private;
-	u32 mask = d->mask;
-
-	guard(raw_spinlock)(&gc->lock);
-	regmap_write(map, ct->regs.disable, mask);
-	*ct->mask_cache &= ~mask;
-}
-
 static void ingenic_tcu_gc_mask_disable_reg_and_ack(struct irq_data *d)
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
 				       struct device_node *parent)
 {
+	void __iomem *base;
 	struct irq_chip_generic *gc;
 	struct irq_chip_type *ct;
 	struct ingenic_tcu *tcu;
-	struct regmap *map;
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
@@ -129,19 +112,19 @@ static int __init ingenic_tcu_irq_init(struct device_node *np,
 	gc = irq_get_domain_generic_chip(tcu->domain, 0);
 	ct = gc->chip_types;
 
+	gc->reg_base = base;
 	gc->wake_enabled = IRQ_MSK(32);
-	gc->private = tcu->map;
 
 	ct->regs.disable = TCU_REG_TMSR;
 	ct->regs.enable = TCU_REG_TMCR;
 	ct->regs.ack = TCU_REG_TFCR;
 	ct->chip.irq_unmask = ingenic_tcu_gc_unmask_enable_reg;
-	ct->chip.irq_mask = ingenic_tcu_gc_mask_disable_reg;
+	ct->chip.irq_mask = irq_gc_mask_disable_reg;
 	ct->chip.irq_mask_ack = ingenic_tcu_gc_mask_disable_reg_and_ack;
 	ct->chip.flags = IRQCHIP_MASK_ON_SUSPEND | IRQCHIP_SKIP_SET_WAKE;
 
 	/* Mask all IRQs by default */
-	regmap_write(tcu->map, TCU_REG_TMSR, IRQ_MSK(32));
+	irq_reg_writel(gc, IRQ_MSK(32), TCU_REG_TMSR);
 
 	/*
 	 * On JZ4740, timer 0 and timer 1 have their own interrupt line;
@@ -174,6 +157,7 @@ static int __init ingenic_tcu_irq_init(struct device_node *np,
 	irq_domain_remove(tcu->domain);
 err_free_tcu:
 	kfree(tcu);
+	iounmap(base);
 	return ret;
 }
 IRQCHIP_DECLARE(jz4740_tcu_irq, "ingenic,jz4740-tcu", ingenic_tcu_irq_init);
-- 
2.43.0

