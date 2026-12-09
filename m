Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821076;
	b=WGKdch8JsGbdg8EOuqZMC95GaiNEtJoaHUtdmhIQXGGhWRpxdWXasDDboxyrXrvTc0+i
	 +3AQVbVibjT5tjwW4+RR9AJJ9LRqzZ6K6iQYfyoOP7stdw06WUDajz9aBMBSp5swR4SPL
	 C0EQxG4yGWQ8TKR+N1pk554wjv7UtLq1laaKvIQwCaVipF6bpTh2+O1bgHYRGnRXkz2Nl
	 zvKxmufXN0g+SohYSk/8Jk4YAFpKKqXuB8h1MR8Xfz/Q30jMLngR+NhM2yJ71c+wUl714
	 pTxeEW1mOCmBtAJp1knnzXKOGkeCkc4FVrSuByE7tCV3pPkxA+VhWa2iXKLmBIvZSzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821076;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c+Ei+nA8nCt7X1HegYP/FBkwHZjj7YUaUie/GAKspXI=;
	b=K/tL8bc9MjQs7azxp19VRTZpEuL/QUttmB48vkASwsbjqnrZepaadPQzfrhMB8POm7Ho
	 NgIZSmiZVviaCH3yCmS4R6oE/OapOxKVSeV5xxZbAJm/Sj2Rs0ZgwpsNtTl+KRHsrg7DO
	 F5iB9HVen42CvcEWIfJ6VSs3IxwDgm/SjyrfUAb2SmYjhp3BUfiUHlxSKhVe0hMwQRaiD
	 DCvJnjtpG+MiBexV1uLNCKcu+S5ObrTsrRj22JIqrwOCGuPhEazhSG9mtNZaaVmvlF+py
	 /4t3+F54HpFswM8byuGmTAaftVI1WtyyQocfp2fXAeLhr/l0xj/7wDT1Z/rVM2kAUcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rgz3S6Ma;
	arc=none smtp.remote-ip=74.125.227.137
Received: from mail-pj2-f9.google.com (mail-pj2-f9.google.com [74.125.227.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E3E3606A330
	for <linux-rt-devel@lists.linux.dev>; Wed,  9 Dec 2026 12:57:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E3E3606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rgz3S6Ma
Received: by mail-pj2-f9.google.com with SMTP id d9443c01a7336-2f1ae9cd0a2so5966385ad.1
        for <linux-rt-devel@lists.linux.dev>; Wed, 09 Dec 2026 04:57:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796821075; x=1797425875; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c+Ei+nA8nCt7X1HegYP/FBkwHZjj7YUaUie/GAKspXI=;
        b=Rgz3S6MaNvteYJoCKj/UevKAO/hOH7BH58l8j6BMRVTlJP3cEG2hphKWmksSLKTuNG
         A44va4b+ovwNxAnJFVQnqNToBG7oVj/z05keUE5rRz5b4TqzBlTJtGScn2ZJWbRTjrGe
         NAmmQnkir1PS/yQl8NgAOd4MgiPWpQX/QkVAoJdV4Y5eV4AA7AP6111OjIxIgKtcA9Ew
         YPVyiuMdBlR7KSlRodvOiXewT5LxhFPIt2lOlQcP13gbBDSmmZi6FuW8b2IOsYcxLUXK
         q0WwwZp5LUlNIoVh9byt5Jy3+YQsSAba/t0VJZAxNj05RfkCgarmXl1kh1qPtutJ2O8N
         GNKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821075; x=1797425875;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c+Ei+nA8nCt7X1HegYP/FBkwHZjj7YUaUie/GAKspXI=;
        b=c8zND5CbwslT5h6jGkd0eTsnP9nNO8HFxGKmn4so9hY2MH+ZxTfzYK83sPCXPhuztH
         XiMZJCjF59731kPph+tGmOhdKKX1HkU4U1liTJBw9gshC0gnCXtqW4iW6rcurtjAcuwq
         N1getrjWrYJoc9YQaoyw598guPJ7GuNABOx8Z9lL18QwxrnYBpssflJUZ2uG/vvYZom9
         yvVBzYaQPMrKG/APCiqqp82UE4uyUkO31639kkYUPhWO7VZVLqYd/xLcjsAPyM0odOfK
         C43uGpBzpS+/atT5BEyiW3Fe4if+znbWWFjPW3fs5Q8507p5CvQInc1vR2WRLMtfnJJ1
         9/ag==
X-Forwarded-Encrypted: i=1; AL+hErGgSYCAOZcoc2qbj8+S4uC+9UUlNd9Lg+f44ysTxqkbvqm5FXh2UlmgUtHumn+KzCBwyqM147B74ThqbZ74QA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGSmwT+8/pKcK8XP6ZtiVNioiFJLaOFNeWKhgbSjRyVhOG4NHuT
	vTixMH5jxaRpRdhi77vFGGRx7u4G2NtLEFL0jad18sXsFsMhfonFzHb8
X-Gm-Gg: AZFdTZfZlQfqgbQeRrzr8Krg7iXyFQSx4SRmEdThQwtsZYo966MqbOYyUM/psUB7vGF
	m2WQRw5hHlJUE8kzcBdPX3JFVT/z4yHTP8QuSdDfnxxrCmxwteTOpRVyDEy4TWf3SttP8sYfBu2
	xKcmqIuyXtUFiOecTpfIBnsYavI7zNXalKipuek30VFkW3JWGfC0T1yiOmlJy/XaoG4JheJG0I0
	8QkifrRzE+TwAmhiI0NsG467QO9vVcbq8EcNr88gW4/Nln9Ucw0yj7LspjLYdM+fwZUoRNqvWJM
	GMuhVR/E/C9HnUGIaBkScvx/x9R6dxUFUgDfz9ZoCoVagWGqijsgbkRYcwU8kwIIc8cMSQeVJdZ
	C3UtzGZB1cji8qpGI/CcUGOkc0Cz1O7YHliq1vq0qEwWcGgOYeiJcsP4i0OrlGXMfza91DXZ2SS
	XMeuYtmD7dMj5+Fv+98HaJgag+Cq5ZDLbHz01vIi9EH3CVLmU3RQmy9hsQhxqrSnNz+YF1AQ5Jd
	aypYKJQ2cI6BZU+8zvGHp/L6hrD2tfInQQO0BAOqeOtXcUNU6874/jCtCej4AdghGVj1Dtyhui+
	oN41z064l9c2R1DpiRI4C1EBnFsE7vHTmGbE0YA=
X-Received: by 2002:a17:903:388b:b0:2ed:379:159f with SMTP id d9443c01a7336-2f42c3ebd8fmr28379195ad.20.1796821074753;
        Wed, 09 Dec 2026 04:57:54 -0800 (PST)
Received: from shan-YTG-XXX.. ([64.118.131.36])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c58fdsm16291435ad.27.2026.12.09.04.57.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:57:53 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Thomas Gleixner <tglx@kernel.org>,
	Paul Cercueil <paul@crapouillou.net>,
	linux-kernel@vger.kernel.org
Cc: Radu Rendec <radu@rendec.net>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Marc Zyngier <maz@kernel.org>,
	Paul Burton <paulburton@kernel.org>,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH v2] irqchip: ingenic-tcu: use direct MMIO access in IRQ path
Date: Wed,  9 Dec 2026 20:57:43 +0800
Message-ID: <20261209125743.328465-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <ec5c23f864f975feb85b65a7f074c14ec9d17fd9.camel@crapouillou.net>
References: <ec5c23f864f975feb85b65a7f074c14ec9d17fd9.camel@crapouillou.net>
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
Changes in v2:
- Do not create or publish a second regmap for the shared TCU node.
- Use direct generic-chip MMIO accessors in the IRQ path.

Link: https://lore.kernel.org/all/20261209120316.301331-1-shanshanzhang711@gmail.com/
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

