Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797403518;
	b=skQNAWLGRDbXwXN0mgMlVbfctx83z5Av/r1cd+9TBGVNriundtjc5gu/8ccTmCxMZVDK
	 SGBrVbJadqxLZ3ltSHrITPZji5c8yca22H1MPFLTq0nY8K8GKrY2iTKhuPBtn8QgNJw32
	 6b8eJY7ikA1EG1lW+e/eS5Xhj4HqtyhNNNHzR+uNdOzVmgAkf9YYytfy7IUADSangyQz/
	 mlLs/TOiTYlqcgY9ULsuuvg6tdRmdB4EkA+QcBs5pt6gWd3OPm5ySN7JiVrY/TKcEYWSa
	 uyQbqe9DnfaXViflGPtgRRyLAZFPQOKjT5MUU3ZcxR5dqd5DuQXs7d6ivJz6RBE2PPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797403518;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZQLI6ZIq99Erzu4rlNqAfZLBfrdOaFrt6fWfmR4DEyo=;
	b=EDo+U1JwsZpB9ZxJ6R4gdnnKnJZhvjO/u9HjdnocJkWFrDTsEvl4upeBut3KWOW8Y2MC
	 B8tte/q6pDZ9Vy44gQkIA7asXPOl/O6mCUGe3BIS7pcy73kE5p+XzPOqC6/B+IDEKS9UU
	 xLC/urVAKcztLPgF4Znu++Zzin9PeEQOBvyZlbqv/k8+EmaE244t2/uwZyeCognvyJDt1
	 HxcdBtsoeFklm2Qgt8it410T8X6aq5LuRFtXmgQqMuICHuJLokVo5EdmGonXYnS0nKT1c
	 K0Dan64h9YsSQY9oYARezcKdL85AOnziMA+5BeV7ywhWLmipQ85vqx1FoqS2PR48irg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dvE9RhNX;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1361F606A321
	for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 06:45:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1361F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dvE9RhNX
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b602512f9aso845830a91.1
        for <linux-rt-devel@lists.linux.dev>; Tue, 15 Dec 2026 22:45:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797403517; x=1798008317; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZQLI6ZIq99Erzu4rlNqAfZLBfrdOaFrt6fWfmR4DEyo=;
        b=dvE9RhNXSeduHTHvYF5rWXBHn3bF+2C3qmWWduYgYiB9fcmetd+8XmUjUNZ0m7Dz+N
         i8xsctgg6ok1QWT8dypto46Hj6ywrkjrsEtUnglYOGhY1WqHDRMnodwQXt5HjYzfGnMJ
         5yLA4xa9wQ9a2p1gcqNp2IjRrksI7/Hf74ghXHVCi1XZsOuCQouaVANCRmVTzIvfxUFc
         KRzY5hOWqbkW8wwFF13F8E5UByWtituZCTHuPWItt8l6DSGqaPgU0/ULSQi64J51TLOQ
         2i26KYTwUbdEO+8jA8bEzn80nau6DTe3yad4cmKrAAkQZmb43vzFeVAi87k3DvLr6TUN
         /kTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797403517; x=1798008317;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZQLI6ZIq99Erzu4rlNqAfZLBfrdOaFrt6fWfmR4DEyo=;
        b=AQe3ao8ARdSzsP2SvGnJxnN5V2hbjTSlxFoQncjXD05kgRcB7mVHtwMrGJ+TJDwTWO
         Y2Sqex3zUz3AavDE3HOVnR5B45ZF3qu+QMeNiDQWssPteBPbImPSAFzov7rYRdjqgxJt
         MmVzxwMQ0mD2E5bVzQiAeUsq9/oFxkvBNCNTojBJOaWJf0iKbO+bWrvHuCey8ntUbzBv
         5930VqxBsM+2TLFwCBorBP5770X5kIFUkUnK2QM5QyZQtePR44VQT1vTF+tpsBBdUSAI
         kqQeHw1B+xpxXQkfZ4f56mRSi0HOVd3ewyjzrrJjAzWGXioUIrd5nyqJcA2Yjz4aIeRT
         QUTg==
X-Forwarded-Encrypted: i=1; AL+hErGeyS3pbgq79L87MijKDtIm/G2WYMPUDH5Gdb3U4X1z7mHSUbGgTZTts1qifWGMhfP2VYIS38kBkKHGzURWjg==@lists.linux.dev
X-Gm-Message-State: AB4q+uE0JEj5+tDsE0SVlVEEHR4skreBfaYzrhXiL6ajgkv0JVEw5ykH
	drQrVNxcwX7mVLuoneE13tJsqAwYWiL3+GOmnQoYo3ZT8VVVJig1XzfB
X-Gm-Gg: AZFdTZcH6Dd2xOgKLU2o7PrVjVr6dpYNEhV36HVmc/3Qj3eYYhtONda7mkLEC7QQnBF
	yLW3jFJqveQn7v+p3DTOWHtgEkKbKs3YXtYlAivcEZ2PEBWNZcLOMNKIqCdAfc5q2wjeJANN24x
	RaVkL17HOZNmvR0NYtDawY9+GxSGc4RVwFnersoecOgA/nnXIijZiY/wskfEU4ofyG+M6REzFdw
	E4JgdsIhKCh8zE2zOOuhHNwylkK8NK2yKF+2Jg6rZoChxC9+fZC5gKdCWY1ELw6VMo7B/vIeJFD
	hoPqVe6hgyj1P23nGcz4gNTH/MMK39mBNw9dG8B+s9zaN8LHdWg+cNXheg6P8X0wTKqSljhSuPt
	wQ7OudFhpbGQOgVGj84jTpM0MqA0bGqeHtnVW+yONb4sAykUdB2Y3PaN/tPx1Qg34SkydcqaW23
	3o6DlwVJMpjt07liDd2v4Kok1KPeN8WDrKyofaXwJLgZdb+mnB9cjNuQFQG/daM8st708QmHjbY
	dE3tItRTtO+ywo3vSfG4m0js5Tm64UsG1B2VNSdgGx9FvLDSPYJwLQwskUuXVcDbetq8bjR1Mde
	6t7MpobkAarv3J5BiLxtRUGWd4AZvifI+LJShC20SkAbCekkjG6TYe3Tjc2s/Q==
X-Received: by 2002:a17:90b:5410:b0:3b4:12a9:2d8 with SMTP id 98e67ed59e1d1-3b945e6133emr1778798a91.2.1797403517216;
        Tue, 15 Dec 2026 22:45:17 -0800 (PST)
Received: from shan-YTG-XXX.. ([209.33.166.175])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b93531975csm8007422a91.15.2026.12.15.22.45.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:45:16 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Kunihiko Hayashi <hayashi.kunihiko@socionext.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	linux-gpio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Masahiro Yamada <yamada.masahiro@socionext.com>,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH v2] gpio: uniphier: Use raw spinlock for register updates
Date: Wed, 16 Dec 2026 14:44:57 +0800
Message-ID: <20261216064457.101474-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <CAD++jLnGKRRcsR7JRXGT6A0G=BRc9-GTenYv_9AGM345z+3=fw@mail.gmail.com>
References: <CAD++jLnGKRRcsR7JRXGT6A0G=BRc9-GTenYv_9AGM345z+3=fw@mail.gmail.com>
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

The UniPhier GPIO IRQ chip implements .irq_mask(), .irq_unmask(), and
.irq_set_type(). These callbacks run with the IRQ descriptor raw spin
lock held. uniphier_gpio_reg_update() then takes priv->lock with
spin_lock_irqsave(), which is a sleeping lock on PREEMPT_RT and causes
an invalid wait context.

Protect register updates with a raw spinlock. The lock only protects
short MMIO read-modify-write operations, so it is safe in atomic
context. Use the scoped guard helper to keep the lock and unlock paired.

This was found by static analysis; no runtime trace is available.

Fixes: dbe776c2ca54 ("gpio: uniphier: add UniPhier GPIO controller driver")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
Changes in v2:
- Use guard(raw_spinlock_irqsave)(&priv->lock) instead of manual
  raw_spin_lock_irqsave()/raw_spin_unlock_irqrestore(), as suggested by
  Linus Walleij.
- Remove the stray blank line between Fixes: and Signed-off-by:.

Link: https://lore.kernel.org/all/20261213093103.176418-1-shanshanzhang711@gmail.com/
---
 drivers/gpio/gpio-uniphier.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/drivers/gpio/gpio-uniphier.c b/drivers/gpio/gpio-uniphier.c
index cafbd5f957d6..7535a2836c72 100644
--- a/drivers/gpio/gpio-uniphier.c
+++ b/drivers/gpio/gpio-uniphier.c
@@ -4,6 +4,7 @@
 //   Author: Masahiro Yamada <yamada.masahiro@socionext.com>
 
 #include <linux/bits.h>
+#include <linux/cleanup.h>
 #include <linux/gpio/driver.h>
 #include <linux/irq.h>
 #include <linux/irqdomain.h>
@@ -29,7 +30,7 @@ struct uniphier_gpio_priv {
 	struct irq_chip irq_chip;
 	struct irq_domain *domain;
 	void __iomem *regs;
-	spinlock_t lock;
+	raw_spinlock_t lock;
 	u32 saved_vals[];
 };
 
@@ -59,15 +60,13 @@ static void uniphier_gpio_get_bank_and_mask(unsigned int offset,
 static void uniphier_gpio_reg_update(struct uniphier_gpio_priv *priv,
 				     unsigned int reg, u32 mask, u32 val)
 {
-	unsigned long flags;
 	u32 tmp;
 
-	spin_lock_irqsave(&priv->lock, flags);
+	guard(raw_spinlock_irqsave)(&priv->lock);
 	tmp = readl(priv->regs + reg);
 	tmp &= ~mask;
 	tmp |= mask & val;
 	writel(tmp, priv->regs + reg);
-	spin_unlock_irqrestore(&priv->lock, flags);
 }
 
 static void uniphier_gpio_bank_write(struct gpio_chip *chip, unsigned int bank,
@@ -374,7 +373,7 @@ static int uniphier_gpio_probe(struct platform_device *pdev)
 	if (IS_ERR(priv->regs))
 		return PTR_ERR(priv->regs);
 
-	spin_lock_init(&priv->lock);
+	raw_spin_lock_init(&priv->lock);
 
 	chip = &priv->chip;
 	chip->label = dev_name(dev);
-- 
2.43.0

