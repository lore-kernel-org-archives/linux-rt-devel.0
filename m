Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798138037;
	b=igifPHVnH/NDBImuoUs35OVpVasjjJce9rcbO+NjauhfAPYe2Fkfz5y0RHf2qXmmAkEa
	 6f1IKLeefs7+QzLhvrLCaj7pui0HWpVh896eS6TMAFb/LuMoiE727BmSSyTkK1V9VWdCh
	 z/hYQgclM/6CRu10qB2OuKD1dHFcgFJHTJmJm+xJ5nHs8uftIldPTAHZEWTGaS9UDfA9W
	 6V1owGOym5KKQtwQbnkWhjFniHHaEl9wQtFlRYFHfKFPuvwTrGw29jYJT7nQoCy+KgbhG
	 p1hiO8V0Kdre26FJLz1ZkqnwDeH+DEC5Gy1cLeNrUY2GMN+3afjUZJDTnm3qSrtrfOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798138037;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=c7cNa+ies2Ov0DYafkaTNVJew0268bpf1SX2QuqwZq0=;
	b=SSLC+nFaQR1QBx77wpiF20A0hDJ6WDpC6teSK8ry1G+RjG8UqE3z28GW7pwVGGdWinpm
	 e2lrQOGftqGAKt7bI2F+yBcrFsr90WjOAo3KYcd7fEk7XLgFJbInE4y9XAfEQqxWjGdSa
	 5qD7sfL0DUKaTpbSXZ+uKPFWjr/U35yuk8Q0/PW+s528s/ISDMxAgjstYVZy1QT0VviGX
	 k3WUq2OWoeiZL8mbzzDiCnkH+u6uN0QE5v0DDGIVZ7HClwJgGAhYc76OSV1vMvDpDhUuC
	 1+YMm9fgYSgBWg2RoDrZcKQ2QUBv2HzOGje5XXRshplOIgyAiC2DZiTSvblQ7U7etag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=1zUvOXv4;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52C7C606A321
	for <linux-rt-devel@lists.linux.dev>; Thu, 24 Dec 2026 18:47:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52C7C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=1zUvOXv4
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 1D2BCC0D61E;
	Thu, 24 Dec 2026 18:47:14 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id E8F1A608A0;
	Thu, 24 Dec 2026 18:47:14 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 82F1811550169;
	Thu, 24 Dec 2026 19:47:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798138032; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=c7cNa+ies2Ov0DYafkaTNVJew0268bpf1SX2QuqwZq0=;
	b=1zUvOXv4HIAl9tdWnZy8dDSrWVY8/Fd73VCGPUuG5pCwbvLBpb/xLyDx/YHP8hU7wuzHMJ
	0Jwb/zS14kn46t/tvmVf6sbV6Ww64LRMDOaoswPo6GU31TEIp8Q6/i65ilzJSDoB6EhvuC
	bH6ODkJkj7YpXdMkWBenWEkPMa+SlpwNbPoB64PQQrapP2JKLjQmVoRL5U4Fmxo59LG6ac
	Q5hHoq4TIawuqIPmQpwbaUd3ML/ckK90pL4Y1vg+QTlfmxHEShMJ/uSQgypCCAvxorYRLa
	oPC2BsvPupHYyOpuTMeqlrc/zrOdFafSpuyako9aqoJXCXMXKyAZ1kLl0RbUSw==
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Date: Thu, 24 Dec 2026 19:45:42 +0100
Subject: [PATCH v2 12/33] irqchip/ingenic-tcu: Use a raw spinlock for the
 shared TCU regmap
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261224-rt-mips-preempt-rt-v2-12-be8ce9341ef3@bootlin.com>
References: <20261224-rt-mips-preempt-rt-v2-0-be8ce9341ef3@bootlin.com>
In-Reply-To: <20261224-rt-mips-preempt-rt-v2-0-be8ce9341ef3@bootlin.com>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Adrian Hunter <adrian.hunter@intel.com>, 
 James Clark <james.clark@linaro.org>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 John Crispin <john@phrozen.org>, Jiaxun Yang <jiaxun.yang@flygoat.com>, 
 Huacai Chen <chenhuacai@kernel.org>, Paolo Bonzini <pbonzini@redhat.com>, 
 Paul Cercueil <paul@crapouillou.net>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Linus Walleij <linusw@kernel.org>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev, linux-perf-users@vger.kernel.org, 
 linux-gpio@vger.kernel.org, kvm@vger.kernel.org, 
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
 Gregory CLEMENT <gregory.clement@bootlin.com>, 
 =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>, 
 Tawfik Bayouk <tawfik.bayouk@mobileye.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>, 
 Florian Fainelli <f.fainelli@gmail.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

From: Florian Fainelli <f.fainelli@gmail.com>

The TCU cascade reads the interrupt status and mask in hard IRQ
context. The mask and acknowledge callbacks also access the same
register map while holding the generic IRQ chip's raw spinlock.
The default MMIO regmap spinlock can sleep on PREEMPT_RT.

The TCU interrupt controller runs before the clock and timer drivers.
Create the map here with use_raw_spinlock and register it with syscon.
All TCU users then serialize register accesses through the same lock,
including the clock event and clocksource callbacks.

Sashiko flagged the TCU locking issue. On a CI20 keeping just the
INTC cascade unthreaded still left the RT kernel unable to boot.
With the TCU change it reached userspace and ran cyclictest on both
CPUs. OpenAI Codex prepared and tested the change.

Link: https://lore.kernel.org/all/sashiko-outbox-281700@kernel.org/
Fixes: 9536eba03ec7 ("irqchip: Add irq-ingenic-tcu driver")
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
 drivers/irqchip/irq-ingenic-tcu.c | 41 ++++++++++++++++++++++++++++++++++++++-
 1 file changed, 40 insertions(+), 1 deletion(-)

diff --git a/drivers/irqchip/irq-ingenic-tcu.c b/drivers/irqchip/irq-ingenic-tcu.c
index eebfdf107bd9..1076a80d5832 100644
--- a/drivers/irqchip/irq-ingenic-tcu.c
+++ b/drivers/irqchip/irq-ingenic-tcu.c
@@ -10,6 +10,7 @@
 #include <linux/irqchip/chained_irq.h>
 #include <linux/mfd/ingenic-tcu.h>
 #include <linux/mfd/syscon.h>
+#include <linux/of_address.h>
 #include <linux/of_irq.h>
 #include <linux/regmap.h>
 
@@ -82,6 +83,44 @@ static void ingenic_tcu_gc_mask_disable_reg_and_ack(struct irq_data *d)
 	regmap_write(map, ct->regs.disable, mask);
 }
 
+/*
+ * The irqchip is the first TCU user. Publish one regmap for the IRQ,
+ * timer and clock drivers before they look it up through syscon.
+ * The cascade and clock event paths must be able to use it in hard IRQs.
+ */
+static struct regmap *__init ingenic_tcu_init_regmap(struct device_node *np)
+{
+	static const struct regmap_config config = {
+		.reg_bits = 32,
+		.val_bits = 32,
+		.reg_stride = 4,
+		.max_register = TCU_REG_OST_CNTHBUF,
+		.use_raw_spinlock = true,
+	};
+	void __iomem *base;
+	struct regmap *map;
+	int ret;
+
+	base = of_iomap(np, 0);
+	if (!base)
+		return ERR_PTR(-ENOMEM);
+
+	map = regmap_init_mmio(NULL, base, &config);
+	if (IS_ERR(map)) {
+		iounmap(base);
+		return map;
+	}
+
+	ret = of_syscon_register_regmap(np, map);
+	if (ret) {
+		regmap_exit(map);
+		iounmap(base);
+		return ERR_PTR(ret);
+	}
+
+	return map;
+}
+
 static int __init ingenic_tcu_irq_init(struct device_node *np,
 				       struct device_node *parent)
 {
@@ -92,7 +131,7 @@ static int __init ingenic_tcu_irq_init(struct device_node *np,
 	unsigned int i;
 	int ret, irqs;
 
-	map = device_node_to_regmap(np);
+	map = ingenic_tcu_init_regmap(np);
 	if (IS_ERR(map))
 		return PTR_ERR(map);
 

-- 
2.56.1

