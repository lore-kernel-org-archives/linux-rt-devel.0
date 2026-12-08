Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720569;
	b=P9aE/4kdvNFt1py31Lzy6Q7RhnDzNfiaoZVDXDOAEF0Tbv4MzMGiu+IOHMM7nb3iaqpP
	 LIi8CHxCMB0RPY/f9QSpuUuX0UD4Kr0pN7NO3rITz/Gk9SGJLW9J9woXRgWFkrzy55X2V
	 /nUL0qTRuMaZVuAhhMqkqxSqLLrNMMJVRixn2XpBcbtMX8wXIwby4y+uT4sgMRuDMyh2+
	 mzuOXoTF4bsSzD8z+gvDeZcsAgNIS4xbgICU+Hek+cIEdXUcufUHVz2CL146rESl4oAW6
	 1ZikoacXdENFjQjb/8kxxkG1j9Ah/yui7BZC6slUeuzeZg+MyQWdO/ereQi3R3QPxOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720569;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=e/6UqcMX5oJ90rcKfp7fn8ynVWU3q5GwrwEmlbqQdOc=;
	b=HWTDdA+UbfwICSJW6myrJvMT3E/3cQT/XjBiQkesvMtE/sco9mhISHCS9D2nsMLRCSmW
	 zrh0uuGSldezoAv9dG8stW0u2+FFuo0Z2Ud+9SQq/9ttRJ3SU2gBDbM2qyXrhI5JR52gj
	 zW+3M0oneRM5CCMpDfYJTLCQIPyLILjEbvUOXNF8/t0arOrUJzAHNfvb5oFbvzCV7qneP
	 igX0BpCIMe1Ark19AoSBiThZkh9Lv6ixkdnSfjRduNcRc2IK7ubIwRS5UVZXAUmz6qMlZ
	 MXHX7+Qt7/x0iwco4uscYPjAI0NZfUxIgzBwFwdIrbK6YSI6Cm2epEqEHUWhXe8nb9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ix6UpdNC;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4032F606A330
	for <linux-rt-devel@lists.linux.dev>; Tue,  8 Dec 2026 09:02:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4032F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ix6UpdNC
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38190551625so5790921eec.1
        for <linux-rt-devel@lists.linux.dev>; Tue, 08 Dec 2026 01:02:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796720567; x=1797325367; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=e/6UqcMX5oJ90rcKfp7fn8ynVWU3q5GwrwEmlbqQdOc=;
        b=ix6UpdNCd6LpFsr9HGjtixDwgH4Qn6DS/kw9rQ36/0kdae4oaYHmBgoXt12OIJqRqu
         G+kcJ0ivpIRv63eeBT3larhWliCSQKng4WSBIicmczg5e4BgUUDvKLsX/6ota/D4xFEf
         ApmzXU8FgmHKuT8UYJ2JUQTXnawYsaAwxwbFEEr40KW+8I6ecsfSdA82hQphdIJmeuy5
         yAASNnNwdj3jTrJSm7jZvCHdWWsLVE2FlDhmbPXbk8ZUWLhJfg2QOnNXZus8jS308cwu
         n/XfAv0/oiheNsdyxKp4sQZDzy67Avxg7sLmNC8y7c6/9mXLXpmhtWYlXFKVbHN41OFO
         WArg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720567; x=1797325367;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e/6UqcMX5oJ90rcKfp7fn8ynVWU3q5GwrwEmlbqQdOc=;
        b=1GkdJcj7Z8bFZ1ss7nhGbfu+n1rA0tiS3ysn1BwwGTmoxG+KvTSSLVuNTmfshEHOtW
         KRmtWIAmPOXRa9tqCJTHyAXgnSB3bA8QIe1B+3WlYVH+CtREbTlfAktnTAyyi044uosq
         zGeiMTODspLykFVcLSkOMyBDv3aDY9lm8ZAj7bJLsvmh/FMW9msJv47CPR+sp5rsRCN/
         pGbRGYfpCpYsWtzHPb5iuQ/l/5CMkSW973rkc0KdIlTEfoq/2+InyEWvhYtnpC3XnxD0
         nSxF4Fx3XjqQcLZbajeU1Ed7lTirzjTm62odxvATFrFSyJYEJcovN03znEkD7EYng6bU
         yUkA==
X-Forwarded-Encrypted: i=1; AL+hErH5178PImxLu7N3dRsoItHAuFIxhHiLSoEJGlCWtrweQrzTm4RaQPgSwyXsYIxnTkK3dvUsSsrDDzWj41sSEg==@lists.linux.dev
X-Gm-Message-State: AB4q+uG9abbobG907U2n+ZAoDym5D9LrmOxtE3qz7uTJjJb4Gmb0Vhe8
	+TZUCG3s0jJ8TS8eHURRf8t+7cXGA1hELvtuzfizNUNO/1YYIIj2CpSiX7AXUpYnfKg=
X-Gm-Gg: AZFdTZf/PHygPa89V4h6orZofPh0A5LuhBi29BUtgSzsqOO45mDbx5h+BZnDTMlBuNQ
	rdgoCO6cRyP4XJ+YQ9kG9u8OTbr/YxtXIuRH7Ci1GGrdABcpEBp7koThue9Jupt9e8QVDqfpHK7
	RkCx1FQjeIjgGK/MdenIdde24hE4vs5GxdF0viuKV3usp7MIq7iWbozZeONC/defvKAOdEXzbxg
	3JgwXLWWz/P2HAyW7/bkKaruTfsdjEc9GgYKOWP1cEBcfa1w2+h1rIwL0px6/TtHkrXRCrjl4nP
	GaqenR4EEGmipvYSMzXsUrtZqoMAWj7cz0yCcFyjeb1gYS6zLqK5Qqr1qMxtY3TGqDEwsLnIuzW
	syRD4nPjB1VIreAM2TSdQ7Tl5z3cfqvMG5c4+/W2ipavprNcC+OVDh6UZhbD7IabiVe7H/zWh7k
	1YqXlwHph8lDk+MZkRpBIEv65+Wmn84v1w3Uj/V6PLGyfNyQPjVXUoeHmKGYKRf22661gYHeCGL
	2IZnTYV3RUBgjn39dzSAfBktmZlyoLgMFLsgM88XuZUCSKQnhryqrzXDwsJUr0SMbID8xPeO+GT
	DgjecPH0K9ljoKssDek/YrFKBhZDY0C94HEyKieCRMLQo4VfwmGO3rsq+C1hJw==
X-Received: by 2002:a05:7300:430b:b0:386:b7d0:adb3 with SMTP id 5a478bee46e88-387521e1bcemr18163437eec.30.1796720567204;
        Tue, 08 Dec 2026 01:02:47 -0800 (PST)
Received: from shan-YTG-XXX.. ([23.151.104.234])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e1c55sm46059854eec.16.2026.12.08.01.02.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:02:46 -0800 (PST)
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
Subject: [PATCH v2] mfd: qcom-pm8xxx: Use raw spinlock for SSBI regmap
Date: Tue,  8 Dec 2026 17:02:33 +0800
Message-ID: <20261208090233.214120-1-shanshanzhang711@gmail.com>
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

The critical sections only perform MMIO accesses and short udelay()
polling, which is valid with interrupts disabled under a raw spinlock.

Fixes: c013f0a56c56 ("mfd: Add pm8xxx irq support")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>

---
Changes in v2:
- Capitalize the subject line (Sashiko AI review).
- Register the PMIC IRQ handler with IRQF_NO_THREAD so it runs in
  hardirq context on PREEMPT_RT as well (Sebastian Andrzej Siewior).
- Clarify the __setup_irq() call chain in the commit message
  (Sebastian Andrzej Siewior).

Link: https://lore.kernel.org/all/20261207065439.18991-1-shanshanzhang711@gmail.com/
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

