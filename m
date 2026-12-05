Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796440280;
	b=wbR+V7ZuLvl1ASrJHq8QSpWDxs1gtLyH8wirA5tF6LbTefaZYDjx+8eMetxii2ea208M
	 luz4BXxVGauDE5r0/ILYfpdPfbrerGq074C/inrjIX2wcwtEgSFaM16xcr4w4d8rtF/5h
	 djWU5cQSFg2kTy1/AwFUyGaBREGP9Y0RwSj5hO2ytAN8nVA1HgEysDZS9eGSodNKXKKsD
	 1GF42RxlqWr3NevFpl4vvoLA8lboZSYXghBiR6ztLJ7qMsn3LWqzLeXCoagjcLFSmEjQ6
	 FUVBu/GPivK2UURRPoxnh2MlT7B4Jozg+sC94pueXpMB8GGnQ8NzVCF+KKYdA7jkokg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796440280;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jWMAvEz+qVQoKQUYa+S07N2REGYeLniRc794F61C+B4=;
	b=dkQ9aSc4k3QBCcMPvcnVSYuU9z/zw0ua8mqOApmBtetixN/hTroOIMgC3ZV60tOUg1Hp
	 +xA4xcgghnBT6QyvP1UWC2viuNZLK2e/Dr5wrQouh8fFx7R/VKanQFJ7uvT6swa1APWt4
	 pf6rmbzmrT0Q9p5izNjt+FgPfKaIl+DdSjthJqxyoZIpLBAvfgUZB/+0bGqrIiA3Cmasv
	 ogCR3xweymfxKdTQrFdiaMDL60BXZst1+b3WvVjLfYjqka7tU7EjpYwOrPsHzgfXCSNSu
	 4Ihb9jxRSgx1tQ37w8E0ofI98v+1j7dE30AzkVKgd1DqfhrHfTB4epcBXujDRC1Gkcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zDj58rHl;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B37A5606A322
	for <linux-rt-devel@lists.linux.dev>; Sat,  5 Dec 2026 03:11:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B37A5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zDj58rHl
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-cde84cb8803so642651a12.1
        for <linux-rt-devel@lists.linux.dev>; Fri, 04 Dec 2026 19:11:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796440279; x=1797045079; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jWMAvEz+qVQoKQUYa+S07N2REGYeLniRc794F61C+B4=;
        b=zDj58rHlDluCJp/OKi0CJ1PxO/pQpkS9U93GoBHCf9edYf8in2drPdP7a/ZdMHh6YC
         J2RldTiOD6aaKmO43FzApAsugVr5l3yr8vuP1PMB4kNsPrgQBGZCVwFpuzeXtXWkYENl
         LyR4zC1tASGGJQab5ZNuDur7czPABbD1+AB88AboLbG9Gh/zguhjFD+wu5TNKP/FN+Fs
         o4xDggfY4sZ76EEkoRpGpLGy6RHHkeYBBEJ3zHGNov+85RZazyxYMcKnXeecKc9X+dQR
         GOF68y9W7EvKhXVbDJGYeUQ/yTrbNN0i5DJt24Onk0ZAle/t8OzvphDtUwuZ+2qnkW0P
         /vkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796440279; x=1797045079;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jWMAvEz+qVQoKQUYa+S07N2REGYeLniRc794F61C+B4=;
        b=KxjDaTqcJk0VqOxK3ZnHJWCj5UkMtQwA5pb52/yZ/s6rNNDbDbg8kDqleM0L/eaPay
         iqm7cJHWVW9BZIpbfEehSqNdhW0k+N78AHKkg4jj4kMnTxK6xQJujcBT5+PTmT2NbY3B
         gQ3MVrDTjS5cX0lCM23v3pfBQSj2eMErPkBqVF5XGH/LJRhhnWTIAEsBVuQGWIg2BIdV
         8LOoE40OZ7Pimv9iHrg3PG4C4EwvxdTEjhhsbTwTm4tIknoMy8x1ekAHspslVSSU/nt6
         w8lUChJYxvG59RiHrqRn694jiLgWDkuPZcKiMOIWhoqzhzMj7+6Pop3cWQlmhQI9suce
         WlrA==
X-Forwarded-Encrypted: i=1; AL+hErGZeTZWc2QFlwr4mTEfgk2fBKC/E6t38sj13LeIHAVGfsiCrF43cxYYI4EQZmToeIw27UPJf6mI5BL+2g8c+A==@lists.linux.dev
X-Gm-Message-State: AB4q+uHMnTFkIcU0xrynGvGkuZiNInRxjNZH0FvRS2NOBAQU831V8DTA
	YbOLdllgArLhyDZ2E452uKNdAX0iUq08bvBjxSOpAMW6PcjR5NHpo/d6
X-Gm-Gg: AZFdTZezfrdQs+GD7QFJcTxPqJD5e9XfiFcWzWAA2yVhap2bIW1IwMYbAQbWpLaQY7U
	6+P8AyjputRP+fehzVNF7VwO7VcEXnp85qcqTwQ4LoT9Ijc9UxaJg2UWcWnIQbNTGO6QBB3OA3Z
	oY9uVHZsquPsFCxCfgrdo8KP5s5OovimSnmBI8d5ZbQLDwdoX6EXWlyXeHD0LNemzGUktT42Vo5
	AeZ5YIsdrg/WbZur7zo9+zuAWgRFFAQoYHrjGOLeB6tyGrHJuzT4adjOTcFJeeJqJHHQd3QKh+/
	hfLyr3OCDlUM2/Tv17z9hQl7G3x+bGCiniahKYePa57XDxAdJ6xzU+oUvvJm+zFdzaWdMcCkeeD
	wh6yQgSa9r6CswO2cP9xh0ezOVlt7aNjvMCpbZKZXFATdo1qR+WGAo9rg6f9kQJY0/DrjmumunH
	sjdcRAL3cmFvzSH+9UXZddB4Uw8ojCKAbt+xz94p4XyobV5c3vZ5I2byg24Kdwmvt4QrFaOkEcW
	/X8GGiNsMmXz19HBuqepzDM9F2Gene9u8bce1wbf8bBcBCvxWf4eRFXrckaxgV3i8Y8Qi03Ar6S
	OyafSuPQ/izCSnDeROGKcbgGDKmFi7wkzJcKkl9wxEUKkljU8+DW3UDI/hzNvaGmDpDW7L0Q83y
	cifpQkvnA1tQz2cvWe4fuUh6Uxy2dZMpwD6EJxjBDLOuqWpeTxeB0uxr3D9SVA28C8/z21uqjV+
	mRSg==
X-Received: by 2002:a17:90b:53c8:b0:3b3:b750:d2ed with SMTP id 98e67ed59e1d1-3b5e054f0e8mr3453301a91.8.1796440278821;
        Fri, 04 Dec 2026 19:11:18 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e35])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10d11sm12273663a91.6.2026.12.04.19.11.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:11:18 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Gregory CLEMENT <gregory.clement@bootlin.com>,
	Rosen Penev <rosenp@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Thierry Reding <thierry.reding@gmail.com>,
	Ralph Sennhauser <ralph.sennhauser@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	linux-gpio@vger.kernel.org,
	linux-rt-devel@lists.linux.dev
Subject: [PATCH v2 1/5] gpio: mvebu: use a raw-locked regmap on Armada 7K/8K too
Date: Fri,  4 Dec 2026 19:11:07 -0800
Message-ID: <20261205031111.12306-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205031111.12306-1-rosenp@gmail.com>
References: <20261205031111.12306-1-rosenp@gmail.com>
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

Commit 42269cdb3d3b ("gpio: mvebu: fix sleeping-while-atomic in
mvebu_gpio_level_irq_mask()") made the driver's MMIO regmaps use raw
spinlocks, because the irq_chip mask/unmask callbacks write the mask
registers while holding the generic chip's raw gc->lock.  That only
covers the regmaps the driver creates itself.  On Armada 7K/8K
("marvell,armada-8k-gpio") the GPIO block sits inside a system
controller and the driver uses the parent's syscon regmap, which syscon
creates with an ordinary spinlock.  On PREEMPT_RT that lock sleeps, so
masking or unmasking a GPIO interrupt there still sleeps in atomic
context.

The syscon regmap's lock cannot be changed from here, and nothing else
accesses the GPIO bank's registers at its offset, so the shared lock is
not protecting anything this driver needs.  Map the parent's register
range again and create a regmap of our own with the raw-locked
mvebu_gpio_regmap_config, as the non-syscon path already does.  The
mapping is not requested, as syscon does not request it either.

Fixes: b6730b20837e ("gpio: mvebu: Add support for the Armada 7K/8K SoCs")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/gpio/gpio-mvebu.c | 26 ++++++++++++++++++++++++--
 1 file changed, 24 insertions(+), 2 deletions(-)

diff --git a/drivers/gpio/gpio-mvebu.c b/drivers/gpio/gpio-mvebu.c
index 6c2bcc5d749c..ab350c8686e3 100644
--- a/drivers/gpio/gpio-mvebu.c
+++ b/drivers/gpio/gpio-mvebu.c
@@ -42,8 +42,8 @@
 #include <linux/irq.h>
 #include <linux/irqchip/chained_irq.h>
 #include <linux/irqdomain.h>
-#include <linux/mfd/syscon.h>
 #include <linux/of.h>
+#include <linux/of_address.h>
 #include <linux/pinctrl/consumer.h>
 #include <linux/platform_device.h>
 #include <linux/property.h>
@@ -1163,7 +1163,29 @@ static int mvebu_gpio_probe_raw(struct platform_device *pdev,
 static int mvebu_gpio_probe_syscon(struct platform_device *pdev,
 				   struct mvebu_gpio_chip *mvchip)
 {
-	mvchip->regs = syscon_node_to_regmap(pdev->dev.parent->of_node);
+	struct device_node *np = pdev->dev.parent->of_node;
+	void __iomem *base;
+	struct resource res;
+	int ret;
+
+	/*
+	 * The GPIO registers live inside the parent system controller, but
+	 * don't use its syscon regmap: that one is created with a normal
+	 * spinlock, which sleeps on PREEMPT_RT, and the irq_chip callbacks
+	 * write the mask registers under the raw gc->lock. This driver is
+	 * the only user of the registers at its offset, so map the parent's
+	 * range again and access it through a raw-locked regmap of our own.
+	 */
+	ret = of_address_to_resource(np, 0, &res);
+	if (ret)
+		return ret;
+
+	base = devm_ioremap(&pdev->dev, res.start, resource_size(&res));
+	if (!base)
+		return -ENOMEM;
+
+	mvchip->regs = devm_regmap_init_mmio(&pdev->dev, base,
+					     &mvebu_gpio_regmap_config);
 	if (IS_ERR(mvchip->regs))
 		return PTR_ERR(mvchip->regs);
 
-- 
2.56.1

