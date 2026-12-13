Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797154272;
	b=1UjALgSAnPgQdbeAo8rcvWtK/fZGThPga36Lb6UedWK+wIXC7BI9ZXofMd0C8Yn5XnUO
	 607MN3scHhuw8RUVeQfTmOVeTbeFWZiy1VfDDk4RVZwAFV3nf8qevY6phDATExBONHpb7
	 OZVldwnycM2xo6EaZaPNVRHNEiT5XF1So3NwLwLLh4YzNcBnBhheJorTEzL6YxY0BWyDT
	 Rrz5+u9ebKshS5bMGIGSDoeCc0DvkgVhHvyby/evVLDNWbMOo/aYibrtoFV12PyHNfNd3
	 /NMIE7wQ91OnTiolfd10pZgFc+aJkLfmW0KPwX7h89pFxghhy1Ky1ARkkfVViLn1GzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797154272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uDfNkYkBocVQ2wYDEw2JgD7lxg1u9J3PJWwLB1BAgks=;
	b=DuvE5R3WuWhpgJ2UubUsv5nxieWrUd507t18EW+DPdPzsMno8UTGIObB6/OclQkif2Ts
	 7eiQ8pPbAh3x5MBSAKWckcdz9nB3s3zTP5RKZb8/cs2vcUQvwoHEVlrR7esWllEtApXP8
	 QAJq6vLr/ZZScPfPC18/XRyAaO6AjD6mhHVSLBfQNga/YmQV4Tn3ZQs0+IP87V8dxJs+Q
	 iXNHgVWzGiYy4GRj0ynBR+dFHZUyohbYsiHLlsXzE7j/lWFsiu4gDe8nOd2s3hpGiE7ru
	 I7/vZfD63R09qXnY9OCRs5zj/FAUuNyF0o7/l1lG273bhuq/4WoMZ0xEyeuxoiMjTVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=acBO8xqi;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4BC9606A31D
	for <linux-rt-devel@lists.linux.dev>; Sun, 13 Dec 2026 09:31:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4BC9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=acBO8xqi
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f01f296937so20197445ad.3
        for <linux-rt-devel@lists.linux.dev>; Sun, 13 Dec 2026 01:31:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797154271; x=1797759071; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uDfNkYkBocVQ2wYDEw2JgD7lxg1u9J3PJWwLB1BAgks=;
        b=acBO8xqikZN1s7IX44/qY9wjj9xKBEskX756pW0CANYSyoILRJqSD4f3PBCyRKSJUK
         XA9odKZ4YChYUKudC8ZOsjD2s/3/Qm7dT20C6y8aRmiofVsXvfsbDWs4zefC47K8NsxM
         nVvijMAr5lAEt5R+eF+1eNIsvOwUMtvZU9winLhWOz1gaSOZoRgHIYcROZlJP4CDTI35
         bdYHyZJFRnRz/S4KIVaIE3NrNrjLJzVMU6yCbmGjhjADjXet1e2HT53TDnw32pX3Sqb4
         biSfGXfeeT3RDK+3mfq7Sjh46y6Dr5RF95bkh6WPEhkuSvmC3rdWu2LUjeryKt76BhbS
         Nuxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797154271; x=1797759071;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uDfNkYkBocVQ2wYDEw2JgD7lxg1u9J3PJWwLB1BAgks=;
        b=1ql6M2iH6vE7tvSvK0aI13Emnu+bjgDOnnNzlhCx2f70PFTFwxM+T5gHOztmYx9HxN
         WjE2PaaL21xFHRW/c3mmBVwePmd0fOESg8JJs+EO1WvVyN4tvit3G3K1yDOAo+Ji2vFO
         l090YPJyIbqCc8oIkdv7dWrSY+PB4yEb6opqXcw67ad0GzgCC51s1LhmdmYjahRgHaWv
         WeIh05xVgtgYhneh5a69o3j5/TO+Z4RnQEuOMUuURnyDfxZr68lj7OHdzFl4A0MnjsY7
         AzoNzLw4WKe6bmCNPkLh7Dzbl30sjeCa50eobVzxWaJRZj8eeCiD2LruVdlO/A+M8lHs
         nbUQ==
X-Forwarded-Encrypted: i=1; AL+hErEI1xlSbWEyj5eBMjRXwqMeSM+UleEoq7FndER0NpxIvw0g7+FOnEaypVbMB5bw+H9H3dKvBW4RkH28FpoVbA==@lists.linux.dev
X-Gm-Message-State: AB4q+uF/KOG9IrP7jwGaFyRgo5oicF+7PYwRA8TYsSI5d/K4WF+MWAPc
	w7lJwFbRl1SbO83CGinAEkkQApu9A8UL1OZxlKEsyhl8cLJ3xQ/SMbo4
X-Gm-Gg: AZFdTZfiX3pxZHyYpqAgQ0jNC6u9YofNMF/aRcKjIkenfC23uUT3KZdHwzRXWxKsC7w
	kTK0mEa14tQ++tgdrxq6wBKeT7iiN81Nmo3CrcbY7YsVKNHC67n1n0/eX6aQ4WjIdC1Xg1hS6Ku
	Y07VvYASi8ib1m5W+GbohZ6V5hxVjhuKpx1u0YVOtyOXiMDIkUgERYk0Lx8TErT1f9AGpb0lNnN
	cD7CXCOgxY/FpfyU2Xf70OEpO6lZKTYit/z1P/txy8yMiq07VOjBQquF/+Geu877++6I428ocdP
	DoEvsnUXkpZwPaOUOcqkqxFTvo6AXqc+w68wawXc6BXo/BwVPv1+sbRyL2awvJvwKd19JisOb7N
	gVj3CDAb0oIKi6ZxvNTWKAd+GS4dNHSB4Argy9fnvCKwBU4AW4mZJZXxJOGgskkf4Cd02AZKstJ
	jKNd61jk4ZeOeeN3DP08TTju4Fpas/r6dx1zi7zFR8xU9PEnmCED1xCv1ZZ41L2P+5W5lKAotr3
	oJ+4QgrAZruPKT+1nOuKTPKS3WEazjLSfCltcNva/JKm/E0LDfRQSPcRhrtyT4+ZOq2IFgLTURd
	2mcU608hcYk7e8El0lAlpsIoVFFaTh5n5TFwKFTWfK5mEu13wGjLxBIM9m0m7WjTQfhJJkHBxIw
	A7i/dSCZEJW301SD4hqo=
X-Received: by 2002:a17:903:3888:b0:2f1:950d:f7df with SMTP id d9443c01a7336-2f49f388df0mr28249505ad.1.1797154270949;
        Sun, 13 Dec 2026 01:31:10 -0800 (PST)
Received: from shan-YTG-XXX.. (ec2-16-106-84-210.ap-east-1.compute.amazonaws.com. [16.106.84.210])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b9c320sm15794825ad.64.2026.12.13.01.31.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 01:31:10 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: linusw@kernel.org,
	brgl@kernel.org
Cc: hayashi.kunihiko@socionext.com,
	mhiramat@kernel.org,
	bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	yamada.masahiro@socionext.com,
	linux-gpio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rt-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	baijiaju1990@gmail.com
Subject: [PATCH] gpio: uniphier: Use raw spinlock for register updates
Date: Sun, 13 Dec 2026 17:31:03 +0800
Message-ID: <20261213093103.176418-1-shanshanzhang711@gmail.com>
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

The UniPhier GPIO IRQ chip implements .irq_mask(), .irq_unmask(), and
.irq_set_type(). These callbacks run with the IRQ descriptor raw spin
lock held. uniphier_gpio_reg_update() then takes priv->lock with
spin_lock_irqsave(), which is a sleeping lock on PREEMPT_RT and causes
an invalid wait context.

Protect register updates with a raw spinlock. The lock only protects
short MMIO read-modify-write operations, so it is safe in atomic
context.

Fixes: dbe776c2ca54 ("gpio: uniphier: add UniPhier GPIO controller driver")

Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
 drivers/gpio/gpio-uniphier.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/gpio/gpio-uniphier.c b/drivers/gpio/gpio-uniphier.c
index cafbd5f957d6..7a55b7acfe7f 100644
--- a/drivers/gpio/gpio-uniphier.c
+++ b/drivers/gpio/gpio-uniphier.c
@@ -29,7 +29,7 @@ struct uniphier_gpio_priv {
 	struct irq_chip irq_chip;
 	struct irq_domain *domain;
 	void __iomem *regs;
-	spinlock_t lock;
+	raw_spinlock_t lock;
 	u32 saved_vals[];
 };
 
@@ -62,12 +62,12 @@ static void uniphier_gpio_reg_update(struct uniphier_gpio_priv *priv,
 	unsigned long flags;
 	u32 tmp;
 
-	spin_lock_irqsave(&priv->lock, flags);
+	raw_spin_lock_irqsave(&priv->lock, flags);
 	tmp = readl(priv->regs + reg);
 	tmp &= ~mask;
 	tmp |= mask & val;
 	writel(tmp, priv->regs + reg);
-	spin_unlock_irqrestore(&priv->lock, flags);
+	raw_spin_unlock_irqrestore(&priv->lock, flags);
 }
 
 static void uniphier_gpio_bank_write(struct gpio_chip *chip, unsigned int bank,
@@ -374,7 +374,7 @@ static int uniphier_gpio_probe(struct platform_device *pdev)
 	if (IS_ERR(priv->regs))
 		return PTR_ERR(priv->regs);
 
-	spin_lock_init(&priv->lock);
+	raw_spin_lock_init(&priv->lock);
 
 	chip = &priv->chip;
 	chip->label = dev_name(dev);
-- 
2.43.0

