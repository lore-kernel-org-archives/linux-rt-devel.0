Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796817820;
	b=zFdyflbm9uXpKeTcA77Tpj9WWXJD6o9KZZ3HNaurNU/iBERx1Wo3r4rrMQjF7g/Rqwkl
	 iVNcLVM6M6f86qDlzlMOJDeHtSVzPlwk0xU47UFkxgi3IDHZqFUf3wLlFuKUrqDx3gSlF
	 gjsXtbbxsNmUkFSQ9LD7SVWJAToBoUeYut5FUQZwnRIevOuQwWMSfZJiPLEJc2odsOdNP
	 1a2nMoa76rMQO3pODN21EO6r+ynBpWFE5MMmitYOfpQCAnMNqIt3Ru5A+SAQwFM6/FezQ
	 VbZ7WaBiT5JMBrSHpl1IcdqT0NfsDOe2n4PvpLcQdlMr6HCfwPM0lQoyDd1jGXKFXbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817820;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GaP0C7ekrj/zRlv2lHeWPZvRAoROGsQUoX6ObNGjPLA=;
	b=5BqL02671sQz4gAeCd/NKHCFrq0zqrjTSjRsl4HntTIpSyk++xMlpo849vvYR952/7sA
	 s01fLF/O8PlElVnGOPd6Es2rflgCaaKAorPjtv0g4MbrQbPLdLIkRTuPShxWcpin2avWF
	 jbCU/8dH4532+sUnLRPkgMUeo8QAsDMd1nA8muE09W4KjhB/f5UcVe5XF5X53r8mqpgeH
	 K23LFZ+9O2i0ben9WkiCtGVTui7EaAYTfev2kXhjW5myH+7WZQanxtVqjheLiXxMUGNf8
	 STU8sLDfSKVSyQlKrVSE95ZyBYGZVmaQP0ZZ/3z61RInYrdaSzNRLMocOyB0LBia5dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pvDUJ0VY;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81E16606A330
	for <linux-rt-devel@lists.linux.dev>; Wed,  9 Dec 2026 12:03:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81E16606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pvDUJ0VY
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b564fe29cfso299658a91.3
        for <linux-rt-devel@lists.linux.dev>; Wed, 09 Dec 2026 04:03:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796817819; x=1797422619; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GaP0C7ekrj/zRlv2lHeWPZvRAoROGsQUoX6ObNGjPLA=;
        b=pvDUJ0VY0gyuGuMJmrGW1pkxqpa5iqTZGzjG7JZFrx0Jh3+IR5rj96tmR95rMxT6Lg
         RkBSYwllnYHuCNG6bMRTG2/zHWTgLpgXFeHkuD3evdHaGwyjT9BQFONi0Sy3L7YwXmJm
         IZN22OUm9Vn7KKcrujqwL6544g2fhS3UxpteDFkGMyLq1HiqhCktVUrefLeRP+BaYiDT
         Q8hSSo9e+8R619OwL8aLlsAyO72dDj2xftXEUaxrSz/ks7GuVvsvqGnj9t8wnBayu1sl
         eyr+NSh9JhxB6Rv2djMrnjATMMpZhiK1ug0Dre0A8bcagZovJknx2pVX3w7WbQtLQCKY
         eT+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796817819; x=1797422619;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GaP0C7ekrj/zRlv2lHeWPZvRAoROGsQUoX6ObNGjPLA=;
        b=PnwG+6vXyTC8F6nptztLfKTfk4vslavtdUvtb/XXad7yy7FeS42u1KG7EU71f6a8xn
         xd1rvH5+IuydzY4pdwOW0gjlU5zGTEjiKa0mK+dJmtQcIZzj51/AAw9cKYp6Uqh1NQzr
         kyMw13dqXx8nMNYdmwhvHyDoSo4H3m9WGA5zhrUJF1sf3nKdK1S9Y96EiidaSObkgX59
         UYTOfktr8ZmHcR6kn3MNgoxJjS/uFoOp1BkqJ6ZcBncUG+OB0O96PNB81TBPSmkirXED
         TcDYj2TOkz4GSCBTGv6htY/3b9FpdZUnrs/C4n9JToFAj7mxxt64OUL/K4l5BXwES1r+
         GVfg==
X-Forwarded-Encrypted: i=1; AL+hErFsaJiH+SdbCX4hTBCyUWFSu8R5QQgay4X5h7JKdhBhfKu0S6P47rGcnDHUNM1VWBuoKYP8DhKaXjqkgCZkqg==@lists.linux.dev
X-Gm-Message-State: AB4q+uGj095sIb2JVE3CyWLYf4UYKuCp+Mb/0PzskSR24DIrlmbnkc8A
	Z3NeBv027VvZaBQgACuc4X+A1vCMqtpDyt4XI/Oc6nZkJ9ICu1kgQh0C
X-Gm-Gg: AZFdTZfsElkJGueyMXXQ7TwjRTJM9xHcZ9MqvBoqRS7M4+Zo2xS6mltp5M5KUj4fWqt
	ct9D+OcVrQ+FLQLoZUZtMD11XXXJVuWt37Pol8nsvvMFmyIp3Uu50cLHJEfsJjtij8kDz/QBkhI
	3WIDZhJVcuM14HESP3c66HZrX8s3eOaPZbJAnVya+6mgynCN+UxQRPpZ/9uod5yRNwHeaSHVZCU
	9QtFHoAb71SA3Xll9wBSVM+etaDXJZ1619QDKXwQZn8epuZgft7o7u/eflBkNAYdiogJ4AelOpM
	DMys/gpt29LVsXreP7VNNawy4a/o8dqeAMKfWSg2fx7IDrZAAvZnKTOxu9l3BPqp0QoYkuSgkzS
	A52FMQbbqeSkTJkwQ6ShrBNsSuBIx1++JSbaQvIwbbSdwB/kmpSUKo2NYRUCVZ8+RvMsXFb0YxS
	JGNux0WJT2E04gpU5WgkGgrlwgfrQxZyFmgi98/fUP53N802jUlWCe9wV+Y5oF++OsmbLcu+4u7
	qSW/b8GwITs1KE8vp/hvArTJgNEe3qkpW+FkQbvW4ZUfWAEBpNFSERPsCpYNq6Yxb8nLk7swv3j
	I6IkZKu2oGu8+XhN2d7iYgO5c3S/LPb/bSbWPwyzjOrWhv8FhPfpem4+tfXv5S4=
X-Received: by 2002:a17:90b:448e:b0:3b0:92b2:2e74 with SMTP id 98e67ed59e1d1-3b86f855f03mr2877006a91.62.1796817818724;
        Wed, 09 Dec 2026 04:03:38 -0800 (PST)
Received: from shan-YTG-XXX.. ([64.118.136.178])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fb7b2782sm1614797b3a.21.2026.12.09.04.03.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:03:38 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Thomas Gleixner <tglx@kernel.org>,
	linux-kernel@vger.kernel.org
Cc: Radu Rendec <radu@rendec.net>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Paul Cercueil <paul@crapouillou.net>,
	Marc Zyngier <maz@kernel.org>,
	Paul Burton <paulburton@kernel.org>,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH] irqchip: use a raw-spinlock regmap for the TCU
Date: Wed,  9 Dec 2026 20:03:15 +0800
Message-ID: <20261209120316.301331-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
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

ingenic_tcu_intc_cascade() is a chained interrupt handler.  The other
TCU irq_chip callbacks run with the raw generic chip lock held.  All of
them access TCU registers through regmap.

The regmap currently comes from device_node_to_regmap(), which creates
a generic syscon regmap backed by spinlock_t.  On PREEMPT_RT,
spinlock_t is sleeping, so these atomic accesses can sleep.

Create an MMIO regmap with a raw spinlock and publish it with
of_syscon_register_regmap(), so the IRQ, clocksource and PWM TCU
consumers share the same raw regmap.  Behavior is unchanged without
PREEMPT_RT.

Fixes: 9536eba03ec7 ("irqchip: Add irq-ingenic-tcu driver")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
 drivers/irqchip/irq-ingenic-tcu.c | 28 ++++++++++++++++++++++++++--
 1 file changed, 26 insertions(+), 2 deletions(-)

diff --git a/drivers/irqchip/irq-ingenic-tcu.c b/drivers/irqchip/irq-ingenic-tcu.c
index eebfdf107bd9..277550c80566 100644
--- a/drivers/irqchip/irq-ingenic-tcu.c
+++ b/drivers/irqchip/irq-ingenic-tcu.c
@@ -10,9 +10,19 @@
 #include <linux/irqchip/chained_irq.h>
 #include <linux/mfd/ingenic-tcu.h>
 #include <linux/mfd/syscon.h>
+#include <linux/of_address.h>
 #include <linux/of_irq.h>
 #include <linux/regmap.h>
 
+static const struct regmap_config ingenic_tcu_regmap_config = {
+	.name = "ingenic-tcu",
+	.reg_bits = 32,
+	.reg_stride = 4,
+	.val_bits = 32,
+	.max_register = TCU_REG_OST_CNTHBUF,
+	.use_raw_spinlock = true,
+};
+
 struct ingenic_tcu {
 	struct regmap *map;
 	struct clk *clk;
@@ -85,6 +95,7 @@ static void ingenic_tcu_gc_mask_disable_reg_and_ack(struct irq_data *d)
 static int __init ingenic_tcu_irq_init(struct device_node *np,
 				       struct device_node *parent)
 {
+	void __iomem *base;
 	struct irq_chip_generic *gc;
 	struct irq_chip_type *ct;
 	struct ingenic_tcu *tcu;
@@ -92,9 +103,22 @@ static int __init ingenic_tcu_irq_init(struct device_node *np,
 	unsigned int i;
 	int ret, irqs;
 
-	map = device_node_to_regmap(np);
-	if (IS_ERR(map))
+	base = of_iomap(np, 0);
+	if (!base)
+		return -ENOMEM;
+
+	map = regmap_init_mmio(NULL, base, &ingenic_tcu_regmap_config);
+	if (IS_ERR(map)) {
+		iounmap(base);
 		return PTR_ERR(map);
+	}
+
+	ret = of_syscon_register_regmap(np, map);
+	if (ret) {
+		regmap_exit(map);
+		iounmap(base);
+		return ret;
+	}
 
 	tcu = kzalloc_obj(*tcu);
 	if (!tcu)
-- 
2.43.0

