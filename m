Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785281;
	b=j7Segy7hBBqd0r3IbIH4e9OTplgfYtO2OcNF/4vnHRFOv9nKFFSfhhLzbJq2pUkrqOa9
	 nOd2lMJa3Pip3yShL1xTxxeQpg5s0XJ2hLYUoFAL1SESYhK046exin7EPAByf7Qw0NJud
	 uGKehcSX5E6eCjOzVrLSpdfLaAwkjFzIG9yTlpiYOqV9DBEGyVzJhukK8Tvcci2A4Z5XN
	 oVKuok0LxpFmGY0U1APMrGGiFaRAOBBHmu0Foia/4So5cFmJiHMCPY2uF+RD6KMjtd1N4
	 80kUxC5E/8pxCiY+EKTSq1z8Xgqozb8uBn5J8NrOgPGWck8bqJ54PmxXCE63qUy0KqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785281;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ropai2ChRARL9zqp+QzgLQrAxoNEMZFTEtaEdAA0Q7Y=;
	b=kuhy+LAFn71FOcrldgvsI0tYN3JxS8oT4Q1OtRtvm/I6p+Q8YvzCcTrK+45OugN06+li
	 QkAoeVftR5/BrGZAKUYk5rxbgHzdR33YrBwg8ctoNwtpNx19a3w6ndRluPIrJ7NZEcX7w
	 IOUcI4wxoBGp3TXzbJ55rGWReqezEvaMD+5svmnZls+2TksoSMRnAEtpwDtso7ERrnGZZ
	 sxv16BSEzFv0ubrxy9K9oQG6jW0zKemhY8i8qH+FXpnrZtkkwsFqLyMgFx/hNYnYZKltp
	 gOmUAYO4z3AppNmKsfcUkUyVlKxrHaq96FnIoLArmCWVG/aRur7oZ/W4UW/z1VjPXnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T7Q35Zb2;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC9FB606A32D
	for <linux-rt-devel@lists.linux.dev>; Wed,  9 Dec 2026 03:01:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC9FB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T7Q35Zb2
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b413997581so310807a91.2
        for <linux-rt-devel@lists.linux.dev>; Tue, 08 Dec 2026 19:01:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796785280; x=1797390080; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ropai2ChRARL9zqp+QzgLQrAxoNEMZFTEtaEdAA0Q7Y=;
        b=T7Q35Zb23yGTug6IOitilYs9mz8ViZW84a6iKV9812ol/2wGolt4jsA471QUq9nUdW
         EGZLZ81YbRK48gE8fqJ6/c78WaU7AAQeOyxhoENOk18eNlNon8kmMLNd4+sFpiJA88LR
         AwycWd3WZG0eThZTrNeJ1N7Bh2HKCDyTS0neKKdiqOeHaaXROUhOijj9eg/sR2Bdv/TC
         gMHdlHAhOurQ3585zvkCIEiNI3bcN9UZZ0zswxlAurFBmIwpzXUAWu9NGCRRfM2xZ+T7
         lL7hqKcJD9jBdcZAMdJ6VhRUnPSa4upDyMADnMYSGuW8Snnhx9WEuAEo5ux2DHAd11je
         6qMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785280; x=1797390080;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ropai2ChRARL9zqp+QzgLQrAxoNEMZFTEtaEdAA0Q7Y=;
        b=ahGmGB/d9BUiprMAmihjkklYLllEitpeWkbX2JKiceormrSLKLWGR47WNkoaY22ojt
         dq3Z0b8M/Gkyhuc6yaeypFEoOL/UJC6EarmkAck+IUR8M2dZMyXQIf/mvw73PhwfvKca
         IgEKf+LsqrWWADja5XsoWkNpKAQ0ot7j310tebZSLdEcJiDU9O+wYn+yoUCAP44rko+a
         jXVMEecS8F8wbr3Tjipqm+6dLfgrGHZenjsC+9/M0/dOqgp7ycNQuOdQszgUi83Mqook
         NMSu7UJcqj5V4hl2ja6MmT9MMXmoZEpBSs7KPffPOiUQZ0SrtZ/B06ZHu175xRvFjQlp
         g/aQ==
X-Forwarded-Encrypted: i=1; AL+hErHAN85DPjuhZc5nOV7qB1R10QbZjuCkT3wW3LoFZX0Q87GHNRzP/kAa2hHj2OcfTdfa8wGOm9J9VyQB+1tQew==@lists.linux.dev
X-Gm-Message-State: AB4q+uE1hPQF9zt9AVGfFfxvmROM6bZtyMDMHIIxgnUz6+/RM/abI+0h
	HsfenNto8JpfLoOz9EzRUVd1ucIQiB+UaHO8JGgPpA0ej5sigt1A8kwo
X-Gm-Gg: AZFdTZd0+aOSdaAKncF8978wt1cWwOWSvmHxSzOhzScTOGWDcMfp92ALBPuLvtMlMgN
	RRciVZifOZ/SRA8LcIX2ieFPEa6T/56sRXIlF2lJIV+Gfp6eFbM4AAbh1IpQ8lohV+WnQiow4Cl
	DtPdXxHRhJdigkBay+Dp4AEw6CQgFqd6onAU+CdYG7cV8b7bDYL2MOtXYMQnZExFARggwsUZfCJ
	/Sh3kpl4z2+KZkR09hL/CWC3709ipOfG2ROgJTTDdsO5QtWL0r7tIW4MEC2xAVykk7eO+aYZv0i
	CkcGc3NlyCSAgshXxuhx1Z9tnihmhQhnXLFYqy68OuXF27dn7WqfTzm+5eHXinEtq3wKI3G6H2b
	uHZlLgSX16K7M//FtOXPX1vExzzPw+VJ7UyZr3ehYLSV/1kissTbmpGYiPt/4weKoc5Ye+QyMAr
	NQ1NCFK/9QFvXEXbX+sYNWACzNiH/btlnTcgcIDP8otu66cooRC45PnZeGLUnrY2VQqbTjVtH+m
	oGtlh6pW338pgIjEQ9j+PLdzHXiZG+AgFwRzoK4mD8yAUw1wtF3p4w/wRlNqY7Gq/WNZ+vR06Qj
	o7P95mJaFVhUmU/WN2Rr9rucOeEpnCGFhjvI9LQW
X-Received: by 2002:a17:90b:3912:b0:3b0:ac2c:1619 with SMTP id 98e67ed59e1d1-3b86f3e5460mr1581865a91.39.1796785279927;
        Tue, 08 Dec 2026 19:01:19 -0800 (PST)
Received: from shan-YTG-XXX.. ([209.33.160.121])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b873440280sm545265a91.3.2026.12.08.19.01.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:01:19 -0800 (PST)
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
	sameo@linux.intel.com,
	shanshanzhang711@gmail.com,
	baijiaju1990@gmail.com
Subject: [PATCH v3] mfd: qcom-pm8xxx: Use raw spinlock for SSBI regmap
Date: Wed,  9 Dec 2026 11:01:06 +0800
Message-ID: <20261209030106.222878-1-shanshanzhang711@gmail.com>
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
- request_irq() -> __setup_irq() -> __irq_set_trigger() invokes
  ->irq_set_type while holding the raw desc->lock with interrupts
  disabled.  This leads to pm8xxx_irq_set_type() ->
  pm8xxx_config_irq() and the same three locks.  __setup_irq() itself
  is not modified; it is the caller that makes ->irq_set_type atomic.
- ->irq_unmask is called with desc->lock held as well.

Taking a sleeping lock there triggers "BUG: Invalid wait context" /
"sleeping function called from invalid context" on PREEMPT_RT.

Convert pm_irq_lock and ssbi->lock to raw_spinlock_t and switch the
regmap to use_raw_spinlock, so the whole chain uses non-sleeping locks.
Register the PMIC IRQ handler with IRQF_NO_THREAD so that it runs in
hardirq context on PREEMPT_RT as well: it only reads the PMIC status
registers and calls generic_handle_domain_irq(), so it must not sleep
and must not be force-threaded.

pm8xxx_read_block_irq() uses raw_spin_lock_irqsave() to keep the
locking discipline of pm_irq_lock uniform.  The lock is shared with
pm8xxx_config_irq() and pm8xxx_irq_get_irqchip_state(), which are also
called from process context; taking it with interrupts disabled
prevents the hardirq flow handler from preempting a lock holder on the
same CPU.

The critical sections only perform MMIO accesses and bounded udelay()
polling.  The documented worst case is 20us, and the poll loop times
out after 100us, which is valid with interrupts disabled under a raw
spinlock.

Fixes: c013f0a56c56 ("mfd: Add pm8xxx irq support")
Reviewed-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>

---
Changes in v3:
- Reword the udelay() polling description: the poll loop times out
  after 100us and the documented worst case is 20us (Sebastian).
- Add Reviewed-by from Sebastian Andrzej Siewior.

Link: https://lore.kernel.org/all/20261208090233.214120-1-shanshanzhang711@gmail.com/
---
 drivers/mfd/qcom-pm8xxx.c | 21 ++++++++++++---------
 drivers/mfd/ssbi.c        | 12 ++++++------
 2 files changed, 18 insertions(+), 15 deletions(-)

diff --git a/drivers/mfd/qcom-pm8xxx.c b/drivers/mfd/qcom-pm8xxx.c
index 0c3634f46cf3..2be2e65cbd43 100644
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
@@ -555,14 +557,15 @@ static int pm8xxx_probe(struct platform_device *pdev)
 	chip->num_blocks = DIV_ROUND_UP(data->num_irqs, 8);
 	chip->num_masters = DIV_ROUND_UP(chip->num_blocks, 8);
 	chip->pm_irq_data = data;
-	spin_lock_init(&chip->pm_irq_lock);
+	raw_spin_lock_init(&chip->pm_irq_lock);
 
 	chip->irqdomain = irq_domain_create_linear(dev_fwnode(&pdev->dev), data->num_irqs,
 						   &pm8xxx_irq_domain_ops, chip);
 	if (!chip->irqdomain)
 		return -ENODEV;
 
-	rc = devm_request_irq(&pdev->dev, irq, data->irq_handler, 0, dev_name(&pdev->dev), chip);
+	rc = devm_request_irq(&pdev->dev, irq, data->irq_handler, IRQF_NO_THREAD,
+			      dev_name(&pdev->dev), chip);
 	if (rc)
 		return rc;
 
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

