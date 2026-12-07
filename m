Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626497;
	b=ilscRiGdjLIYqLiM+fclEpWD33gwTKmjVia6X5tTrRL4/OS/rMU38PlsgCChUDyDKK6T
	 LZHb8AmMmfEal2W4l0obvkj9akVuFX9sQWB9nXgLuZEWYY7XZEGVlgdQ9UPMobSkvEmJv
	 pj6fRcGJEJN9w9SeAVf2dA7JdpGfSCbMpi2RzwjSOUBS24vcMJqKS/aZ0frKU0nse13kQ
	 oY/+v+2VH+U+sTybp/nyFCQjtupw8h6K7xp6CK5wayCX5ae4REPTP0z6jfFMBeJZcC59+
	 t6jUJ7dKSWuUopc58Aw3BPLnXrK1NJa01AiS3kxQ7G8Rl2B6ESHYYovaGEgYaDRXaqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BCU+X/Aq4QTtZczn4HGIDEM/6WvBghJk1a+10U7+ilM=;
	b=CkFZNeTtjF85qjMv6uNnsZRmYGYb7lIEIniJG+AHxe7qnwM3qH3cV11p+f1llBJTrdH9
	 j50ZghMBEV4uoaUxi5npij0H9xVSRwW8r2QQlg/jJbkrvpdB3bPkPT8AaVEnwuPKUxEwm
	 g26JOKiuz1yayitQ88HWudTV4F1TK+9rhkeMGzCP+Mc1XyJs9XGHoMlFX/J9WdIfZrrbI
	 1WUM7MDOptNlEqHXvnNUuxMgaoB2YH+8OHKqmgaTfp818dvhwKAId414fgNtCjtFpD6/q
	 pSRn/Y/9xLGWniy+eznV8qjPF2X6Jfh3Q0ghfNNhnSJXRqnwNbreXhmT5AhCobuldgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d6nv+yG8;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBE2F606A322
	for <linux-rt-devel@lists.linux.dev>; Mon,  7 Dec 2026 06:54:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBE2F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d6nv+yG8
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8d1aec63541so1241301b3a.3
        for <linux-rt-devel@lists.linux.dev>; Sun, 06 Dec 2026 22:54:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796626496; x=1797231296; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BCU+X/Aq4QTtZczn4HGIDEM/6WvBghJk1a+10U7+ilM=;
        b=d6nv+yG8ZC/alAi2yWTbc0X61q5CplvwwR0SU4VKsQg/ZxeNq4KZPxksBhT1QZqCGp
         r7rqViSN7TGANjEpOpCH03JW2lJ2XDeo49DWYqrQRREJhNjMV7SUpvMyWrWvKmAnX3eV
         8bvLUzeHnsKYjDIS8HB6qa1iZsoOC3daN7wn/DQnK0dNnlrUpURBlI4gqs/S7rTfgmqT
         UiyfWUY0AysfI5cCOT22/uANPf5sSdqRQk4jm83tUO4jQ4KqzllXoWNq26k0uS5INRcA
         G79roFKLOdwWS7vBfLtSW1uWN7ZBCIxPDVKChh927x/bGvZUH0UolMRci9AxF/9EkRuT
         lVGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796626496; x=1797231296;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BCU+X/Aq4QTtZczn4HGIDEM/6WvBghJk1a+10U7+ilM=;
        b=FM4Jd4AmEkoGxMwDbOw4DmJm8OPMCuSihDVuzOu2auMf1dt3KYWA9CtC2fEL/VD5Ps
         g1G9AsgEh2m18ASAaFtbGWHHOKlhZuJSZ3ZqemMZyDns4iy1PW3CJ1DR8ut07A+bw6C8
         I8vm0OhbkMI0HMh/2JUZu+bx3WXcMJUAo1RVRj78pcbRWWtN6KujuGvILg0jQnz3PysN
         Bzml3osLyGzolbD3WWlZak2wzw6Q5zksexRN7YDv9+/2MVRggu4fbPHPAVuHmw3wlISZ
         kM8GFMmaWrGzSNITXkp7OZh5095UssD1S1k1QbOYbdyOVgBfGVM2V9DAnUFLmsxeLVlb
         2/sw==
X-Forwarded-Encrypted: i=1; AL+hErG//v6RFNPoAD4+WaEixeWI0zmji5I/AhXzxbc8mAPDYPdFY5Kc+CLVL189BSSp16/QhAL629V+DUfnBKHf3Q==@lists.linux.dev
X-Gm-Message-State: APuU4Z+Ow2Ujyom9EYYX+vWS2ItWem0rV3ig8UcAu6eMRtoxnq1zx2/o
	+GoN97uKpojXgS0fHPFvbyn/27UjaDPGr89brLpha1sMRt+2wLi1JaYu
X-Gm-Gg: AZFdTZeZCiN55uX4qonu261+z2uYLhNsQTd/ftP2wEFAO0zPCOBhXtUCBn5lW/slqpH
	f/PvuEJcxM9rlKYxshNmDP8mpBgXfysdqKCmQ5yhgQPO8FVihmrH16i7z/v0JIZsqc4F2isaYSb
	3AlSeFXGw16jfFMZvsJKHx3VH79/LaFr2Hji9OciVlC5ozqxu5DKPbMTxm2fo5/M87YqTwrDoUM
	IcHQn4D8YEm7X8svmqFJ3h8cl/yDTRV9LBvjS7zmTEHdtmRwM9Ix83LIoVIQ/D7KDF/jzRG9Hki
	jguYq9/eU1D+xUDPOamGJXEC95JUasTQDdARkQ6hV+x5GMgVp4U91wTSBrnWnMB2l2Ima35/I1R
	B/kHum5DyFnQ+FkXa+IfxuvNxRoYLTV43Cs1x0Mz1t/QyE7UE7FPAfTEch/LjpW9E3KTc/akwf5
	6mLB+zd+OmQ6ZzcGTd0Nb3zqMnb94EGHvHCEAZh7B0leJ0h/TBvUSFT02nBbF8cxqfBTI153ozx
	orv9gd2Gbc9099PQcPj03x+OxMaGUSU9jXoIAYi2qqLhCKJdBHtJdVBPvNljqd8/jRUAcwc9oFp
	dBAbKaYXYM0L+DF1C51oNN7hc2+Lth4uduzrrnUw4dXrEvVJudhJUI98A4Vb8A==
X-Received: by 2002:a05:6a00:e0d:b0:8dc:b7d9:5f30 with SMTP id d2e1a72fcca58-8de2da15f0bmr8288957b3a.36.1796626496149;
        Sun, 06 Dec 2026 22:54:56 -0800 (PST)
Received: from shan-YTG-XXX.. ([64.118.131.33])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e227c88afdsm801824b3a.32.2026.12.06.22.54.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 22:54:55 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: lee@kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	quic_adharmap@quicinc.com,
	shanshanzhang711@gmail.com,
	baijiaju1990@gmail.com
Subject: [PATCH] mfd: qcom-pm8xxx: use raw spinlock for SSBI regmap
Date: Mon,  7 Dec 2026 14:54:39 +0800
Message-ID: <20261207065439.18991-1-shanshanzhang711@gmail.com>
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

The PM8xxx PMIC interrupt controller is a regmap whose .reg_read and
.reg_write callbacks go through the Qualcomm SSBI bus.  The regmap is
created with .fast_io = true and without .use_raw_spinlock, so it is
protected by a spinlock_t; the SSBI bus serialises ssbi_read() and
ssbi_write() with another spinlock_t; and pm8xxx_config_irq() takes a
third spinlock_t, chip->pm_irq_lock.

On PREEMPT_RT all three spinlock_t instances are rtmutex-backed
sleeping locks, but they are taken from atomic context:

- handle_level_irq() calls the irq_chip ->irq_mask_ack callback with
  the raw desc->lock held, and from hardirq context.  This leads to
  pm8xxx_irq_mask_ack() -> pm8xxx_config_irq() -> pm_irq_lock, the
  regmap lock and ssbi->lock.
- __setup_irq() calls ->irq_set_type with the raw desc->lock held,
  which leads to pm8xxx_irq_set_type() -> pm8xxx_config_irq() and
  the same three locks.
- ->irq_unmask is called with desc->lock held as well.

Taking a sleeping lock there triggers "BUG: Invalid wait context" /
"sleeping function called from invalid context" on PREEMPT_RT.

Convert pm_irq_lock and ssbi->lock to raw_spinlock_t and switch the
regmap to use_raw_spinlock, so the whole chain uses non-sleeping locks.
pm8xxx_read_block_irq() also needs raw_spin_lock_irqsave(): on
PREEMPT_RT the PMIC IRQ handler is force-threaded, so this code runs
from the IRQ thread while the same lock is acquired from the hardirq
flow handler, and a plain raw_spin_lock() could deadlock against it.

The critical sections only perform MMIO accesses and short udelay()
polling, which is valid with interrupts disabled under a raw spinlock.

Fixes: c013f0a56c56 ("mfd: Add pm8xxx irq support")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
 drivers/mfd/qcom-pm8xxx.c | 18 ++++++++++--------
 drivers/mfd/ssbi.c        | 12 ++++++------
 2 files changed, 16 insertions(+), 14 deletions(-)

diff --git a/drivers/mfd/qcom-pm8xxx.c b/drivers/mfd/qcom-pm8xxx.c
index 0c3634f46cf3..2b09f790dbb7 100644
--- a/drivers/mfd/qcom-pm8xxx.c
+++ b/drivers/mfd/qcom-pm8xxx.c
@@ -70,7 +70,7 @@ struct pm_irq_data {
 
 struct pm_irq_chip {
 	struct regmap		*regmap;
-	spinlock_t		pm_irq_lock;
+	raw_spinlock_t		pm_irq_lock;
 	struct irq_domain	*irqdomain;
 	unsigned int		num_blocks;
 	unsigned int		num_masters;
@@ -83,8 +83,9 @@ static int pm8xxx_read_block_irq(struct pm_irq_chip *chip, unsigned int bp,
 				 unsigned int *ip)
 {
 	int	rc;
+	unsigned long flags;
 
-	spin_lock(&chip->pm_irq_lock);
+	raw_spin_lock_irqsave(&chip->pm_irq_lock, flags);
 	rc = regmap_write(chip->regmap, SSBI_REG_ADDR_IRQ_BLK_SEL, bp);
 	if (rc) {
 		pr_err("Failed Selecting Block %d rc=%d\n", bp, rc);
@@ -95,7 +96,7 @@ static int pm8xxx_read_block_irq(struct pm_irq_chip *chip, unsigned int bp,
 	if (rc)
 		pr_err("Failed Reading Status rc=%d\n", rc);
 bail:
-	spin_unlock(&chip->pm_irq_lock);
+	raw_spin_unlock_irqrestore(&chip->pm_irq_lock, flags);
 	return rc;
 }
 
@@ -105,7 +106,7 @@ pm8xxx_config_irq(struct pm_irq_chip *chip, unsigned int bp, unsigned int cp)
 	int	rc;
 	unsigned long flags;
 
-	spin_lock_irqsave(&chip->pm_irq_lock, flags);
+	raw_spin_lock_irqsave(&chip->pm_irq_lock, flags);
 	rc = regmap_write(chip->regmap, SSBI_REG_ADDR_IRQ_BLK_SEL, bp);
 	if (rc) {
 		pr_err("Failed Selecting Block %d rc=%d\n", bp, rc);
@@ -117,7 +118,7 @@ pm8xxx_config_irq(struct pm_irq_chip *chip, unsigned int bp, unsigned int cp)
 	if (rc)
 		pr_err("Failed Configuring IRQ rc=%d\n", rc);
 bail:
-	spin_unlock_irqrestore(&chip->pm_irq_lock, flags);
+	raw_spin_unlock_irqrestore(&chip->pm_irq_lock, flags);
 	return rc;
 }
 
@@ -333,7 +334,7 @@ static int pm8xxx_irq_get_irqchip_state(struct irq_data *d,
 	block = pmirq / 8;
 	irq_bit = pmirq % 8;
 
-	spin_lock_irqsave(&chip->pm_irq_lock, flags);
+	raw_spin_lock_irqsave(&chip->pm_irq_lock, flags);
 	rc = regmap_write(chip->regmap, SSBI_REG_ADDR_IRQ_BLK_SEL, block);
 	if (rc) {
 		pr_err("Failed Selecting Block %d rc=%d\n", block, rc);
@@ -348,7 +349,7 @@ static int pm8xxx_irq_get_irqchip_state(struct irq_data *d,
 
 	*state = !!(bits & BIT(irq_bit));
 bail:
-	spin_unlock_irqrestore(&chip->pm_irq_lock, flags);
+	raw_spin_unlock_irqrestore(&chip->pm_irq_lock, flags);
 
 	return rc;
 }
@@ -482,6 +483,7 @@ static const struct regmap_config ssbi_regmap_config = {
 	.val_bits = 8,
 	.max_register = 0x3ff,
 	.fast_io = true,
+	.use_raw_spinlock = true,
 	.reg_read = ssbi_reg_read,
 	.reg_write = ssbi_reg_write
 };
@@ -555,7 +557,7 @@ static int pm8xxx_probe(struct platform_device *pdev)
 	chip->num_blocks = DIV_ROUND_UP(data->num_irqs, 8);
 	chip->num_masters = DIV_ROUND_UP(chip->num_blocks, 8);
 	chip->pm_irq_data = data;
-	spin_lock_init(&chip->pm_irq_lock);
+	raw_spin_lock_init(&chip->pm_irq_lock);
 
 	chip->irqdomain = irq_domain_create_linear(dev_fwnode(&pdev->dev), data->num_irqs,
 						   &pm8xxx_irq_domain_ops, chip);
diff --git a/drivers/mfd/ssbi.c b/drivers/mfd/ssbi.c
index 551a18fcaa85..313251b2693e 100644
--- a/drivers/mfd/ssbi.c
+++ b/drivers/mfd/ssbi.c
@@ -65,7 +65,7 @@ enum ssbi_controller_type {
 
 struct ssbi {
 	void __iomem		*base;
-	spinlock_t		lock;
+	raw_spinlock_t		lock;
 	enum ssbi_controller_type controller_type;
 	int (*read)(struct ssbi *, u16 addr, u8 *buf, int len);
 	int (*write)(struct ssbi *, u16 addr, const u8 *buf, int len);
@@ -236,9 +236,9 @@ int ssbi_read(struct device *dev, u16 addr, u8 *buf, int len)
 	unsigned long flags;
 	int ret;
 
-	spin_lock_irqsave(&ssbi->lock, flags);
+	raw_spin_lock_irqsave(&ssbi->lock, flags);
 	ret = ssbi->read(ssbi, addr, buf, len);
-	spin_unlock_irqrestore(&ssbi->lock, flags);
+	raw_spin_unlock_irqrestore(&ssbi->lock, flags);
 
 	return ret;
 }
@@ -250,9 +250,9 @@ int ssbi_write(struct device *dev, u16 addr, const u8 *buf, int len)
 	unsigned long flags;
 	int ret;
 
-	spin_lock_irqsave(&ssbi->lock, flags);
+	raw_spin_lock_irqsave(&ssbi->lock, flags);
 	ret = ssbi->write(ssbi, addr, buf, len);
-	spin_unlock_irqrestore(&ssbi->lock, flags);
+	raw_spin_unlock_irqrestore(&ssbi->lock, flags);
 
 	return ret;
 }
@@ -299,7 +299,7 @@ static int ssbi_probe(struct platform_device *pdev)
 		ssbi->write = ssbi_write_bytes;
 	}
 
-	spin_lock_init(&ssbi->lock);
+	raw_spin_lock_init(&ssbi->lock);
 
 	return devm_of_platform_populate(&pdev->dev);
 }
-- 
2.43.0

