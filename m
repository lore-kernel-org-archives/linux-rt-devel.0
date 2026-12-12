Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797055043;
	b=Sd4gu5qBGYh1HS4q69bC1hIemoGpVi8b6uo/0tyOsuatUP5mN48m+0pBecq9myMSCFr0
	 nuEIujmGMYfxMmqmdf2hhl/kS783Xk/jhw/OhE4p6omJzUbgHSoMdlVLEbTQwhsxttu+O
	 mvDuQPSXFaAxYx2FpQk8AzVNAqFgeNps5A+QzbSH+Gn1/KSInr4dNCsnyB6VokVdNECvg
	 5YFOBXeI4j6+Xz2FSbK6YcECnPHWjZ2UlC3iPK40dIHS0aWNSHxGpswFxq13WCqs7TVsa
	 hDlJsbbOhod5vEHqp09NLNfonqcs3q4tuwUYATByVWyzAcCNl29FH/U4LE+DJf/wRvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797055043;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PbgQONY0VvcIDe7QsRku7gvtCj3NAHaNTOPiZRzUbqc=;
	b=FyI5sFML3wUCKXdc7KCSFWz8XnWETV4YPVFVwUk7aXdB1UKBfVyhxmpPVxlznGi6Eec2
	 59bl4lRGUF0vEmTjhP1xayPGtiUQ50U497xFeUp4c0k+xBYMmO11HTDnv7b9vHj6ag+Ga
	 ewcQJtLfOFcngd4ch3Y0TNsYM/mbrIqHJd150rIQJBkHaIYDMzcoDc1TACy4UBvDlZ4XZ
	 6LFhVw3174GObpwtUtqj49qOc1/CcHWY8sGRWOuQe506tVMDqJCvr52FvYPD7HZVpbH1k
	 S+gCX4mny6upjISViJ5F8piVcWAEZiA9DMLahz2jrLz3I4mvYF8DfTLRxBe0MOrTRsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="a8/iDiw3";
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47419606A31A
	for <linux-rt-devel@lists.linux.dev>; Sat, 12 Dec 2026 05:57:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47419606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a8/iDiw3
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso1200831a12.2
        for <linux-rt-devel@lists.linux.dev>; Fri, 11 Dec 2026 21:57:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797055043; x=1797659843; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PbgQONY0VvcIDe7QsRku7gvtCj3NAHaNTOPiZRzUbqc=;
        b=a8/iDiw3plOoU8P3K30ZxoR9CYye80+ig2OJ8Va2NnJTk8YQENbqBRiw2ImxqcC+/w
         kNDkkq/WmTb+kERCny6LHC7vue8JwZIYNht6fTpIJ51KDa4gAQfZtfxZh6EV536cQzcv
         FlvrmYZDwj8ForaHvhv7/vQa623CK+M7WTSj/z6Io9eseMefMrvHqnvMVgYkDFs6RCOr
         J8v/TqEB4nbTHbAHbu0VEekeaY++VXwvUaCUwxtDElSMcNpS5ms41GyJjrMVQFa5GnqI
         0J4BtaNoqc6kxbRAO+25Q4rfONYBSdJUMBGOelB+9ywietk9p0pal5i+x7g9oFw6OYbO
         VHGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797055043; x=1797659843;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PbgQONY0VvcIDe7QsRku7gvtCj3NAHaNTOPiZRzUbqc=;
        b=jx730GKd1bAfKXDqivF8AY3O/+conV54mhQ3pEjC2GtSg9COk5XZa5De84U51xH3fI
         TDfE+U5qBxvIrrPiy4zYbT/we5U17yHXFTSG9bDqCp3ZqEAft91wO0v4OVUkF4jmehAh
         8D2boYkfpVeqOBgw0382TZt9I83SjqIPc0ZE5MGNTac0Vai0x1Tl8PQdyd3S01s83XWA
         bXaXNiDwPHqMp7gCHwSONXak8avexpt6vmG/Y4iTkiT1gK293uA1GO/0phQF/SvnWLjw
         KP+ccpiUwPUmxNspVuW2c4HFyZIL0SE+tGdzcWDy9T5FaSrHJ0mRBM+jq/x+gvVEKxvO
         SZpg==
X-Forwarded-Encrypted: i=1; AL+hErEAJ1HhfQQFoR99K+Pk1o12aDANFWUFz9jWan2atOKhKBIlWstOtCZFUTVO7CHdGJ2rUwleBfmB4QlK28uVUA==@lists.linux.dev
X-Gm-Message-State: APuU4Z9iJrGIryu2ty/n1TNkBfZlNjsZSR0ARu83/R6snRucg0JmjJzB
	vEwqzvIwlwezBpoLE4eukPA0X9XA0H43mHaVyp3tpUasAKHf9yEVyq0i
X-Gm-Gg: AZFdTZe/CYZCAgojfpcvSa+CWXTtajyNt+krkkp3dh0ljf/zbDplsCObX7RPRZOoloP
	7O0RsB60bA2+6FvplXy5BPnUidb5gFW+x1NCiQ3hQcUeZcsHnUGrEjpiHngK86MvB/zN341qvOR
	F7cRRnv1a602i6Evn9Nbc81+aBLYq8w/c+ICstyr2MR7kfS4lbRlNaMRL+tlzdRO/z+nd7bD5Oi
	BaEo0oqPwe9bVbZN+pw83oRnCyA1EecmZxvg5KNdtSP2C1dCXKXLmP2rN9s62du/Va3CKmn2W/H
	MEo5/XU47nE5NYvstepB3Mi4xNvTJDC5c5qg+ZeQ+UdDhym4qyYjviBDIMYW+zSXXUnAYncD4LT
	KwniihuyrmtcAXFmscxGYnr9Asqyic4MHbUEZAeIfvFpgoUUOLVT0LoW494oKyqyFQOTtoZ9tWH
	4rckWaexQG02DfacdMuBptR3mLQfyO1pSz0tL2ALv4Xji19kSTHXc5b5sDOh/OwVn2Y8htP+QP0
	EN9CL6XFqJrJvlklTUPOA5OKoTcFXfdEldCp4KjuemnY4+eq7FGvJ2CryDbKSXkJZMH9hukSBiG
	tvJgbyvR7gZH0dgy5f6DW/2Zjmo99eoK/DCpcnPJk4+N1rLOAX+vMLl/7Vkmx2Y4NfzjdkIz6TW
	c6Pb39HQyxjnkZ/ZdsskpvA==
X-Received: by 2002:a05:6a20:c885:b0:41b:6817:2878 with SMTP id adf61e73a8af0-42340b23a57mr43558637.12.1797055042573;
        Fri, 11 Dec 2026 21:57:22 -0800 (PST)
Received: from shan-YTG-XXX.. (ec2-16-163-163-222.ap-east-1.compute.amazonaws.com. [16.163.163.222])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195c871d3sm2858598a12.19.2026.12.11.21.57.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 21:57:22 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	linux-mmc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH] mmc: meson-mx-sdio: Use raw locking for IRQ context
Date: Sat, 12 Dec 2026 13:57:06 +0800
Message-ID: <20261212055706.33695-1-shanshanzhang711@gmail.com>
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

meson_mx_mmc_irq() is the primary handler of a threaded IRQ, so it runs
in hardirq context.  It reads the IRQ status and command state, reads
the command response if a command has completed, and acks the pending
interrupts through the MMIO regmap.

On PREEMPT_RT the default regmap spinlock_t is sleeping, so those
register accesses can sleep in hardirq context.  Set .use_raw_spinlock
in the regmap config; the MMIO bus uses fast I/O, which makes regmap
select the raw_spinlock implementation.  The critical sections only
perform short register accesses.

host->irq_lock serializes the command register sequences between
meson_mx_mmc_start_cmd(), meson_mx_mmc_irq() and the timeout callback.
Since the hardirq path also takes it, convert the lock to a
raw_spinlock_t and use the raw lock variants.  Behavior on non-RT
builds is unchanged.

Fixes: 59472e8c2943 ("mmc: meson-mx-sdio: Switch to regmap for register access")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
 drivers/mmc/host/meson-mx-sdio.c | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/drivers/mmc/host/meson-mx-sdio.c b/drivers/mmc/host/meson-mx-sdio.c
index 5d48c8e7fbf9..b3eafed1826f 100644
--- a/drivers/mmc/host/meson-mx-sdio.c
+++ b/drivers/mmc/host/meson-mx-sdio.c
@@ -110,7 +110,7 @@ struct meson_mx_mmc_host {
 	struct clk			*cfg_div_clk;
 	struct regmap			*regmap;
 	int				irq;
-	spinlock_t			irq_lock;
+	raw_spinlock_t			irq_lock;
 
 	struct timer_list		cmd_timeout;
 
@@ -201,7 +201,7 @@ static void meson_mx_mmc_start_cmd(struct mmc_host *mmc,
 	send |= FIELD_PREP(MESON_MX_SDIO_SEND_COMMAND_INDEX_MASK,
 			   (0x40 | cmd->opcode));
 
-	spin_lock_irqsave(&host->irq_lock, irqflags);
+	raw_spin_lock_irqsave(&host->irq_lock, irqflags);
 
 	regmap_update_bits(host->regmap, MESON_MX_SDIO_MULT,
 			   MESON_MX_SDIO_MULT_PORT_SEL_MASK | BIT(31),
@@ -220,7 +220,7 @@ static void meson_mx_mmc_start_cmd(struct mmc_host *mmc,
 	regmap_write(host->regmap, MESON_MX_SDIO_EXT, ext);
 	regmap_write(host->regmap, MESON_MX_SDIO_SEND, send);
 
-	spin_unlock_irqrestore(&host->irq_lock, irqflags);
+	raw_spin_unlock_irqrestore(&host->irq_lock, irqflags);
 
 	mod_timer(&host->cmd_timeout, jiffies + timeout);
 }
@@ -406,7 +406,7 @@ static irqreturn_t meson_mx_mmc_irq(int irq, void *data)
 	u32 irqs, send;
 	irqreturn_t ret;
 
-	spin_lock(&host->irq_lock);
+	raw_spin_lock(&host->irq_lock);
 
 	regmap_read(host->regmap, MESON_MX_SDIO_IRQS, &irqs);
 	regmap_read(host->regmap, MESON_MX_SDIO_SEND, &send);
@@ -419,7 +419,7 @@ static irqreturn_t meson_mx_mmc_irq(int irq, void *data)
 	/* finally ACK all pending interrupts */
 	regmap_write(host->regmap, MESON_MX_SDIO_IRQS, irqs);
 
-	spin_unlock(&host->irq_lock);
+	raw_spin_unlock(&host->irq_lock);
 
 	return ret;
 }
@@ -457,13 +457,13 @@ static void meson_mx_mmc_timeout(struct timer_list *t)
 	unsigned long irqflags;
 	u32 irqs, argu;
 
-	spin_lock_irqsave(&host->irq_lock, irqflags);
+	raw_spin_lock_irqsave(&host->irq_lock, irqflags);
 
 	/* disable the CMD interrupt */
 	regmap_clear_bits(host->regmap, MESON_MX_SDIO_IRQC,
 			  MESON_MX_SDIO_IRQC_ARC_CMD_INT_EN);
 
-	spin_unlock_irqrestore(&host->irq_lock, irqflags);
+	raw_spin_unlock_irqrestore(&host->irq_lock, irqflags);
 
 	/*
 	 * skip the timeout handling if the interrupt handler already processed
@@ -633,6 +633,7 @@ static int meson_mx_mmc_probe(struct platform_device *pdev)
 		.val_bits = 32,
 		.reg_stride = 4,
 		.max_register = MESON_MX_SDIO_EXT,
+		.use_raw_spinlock = true,
 	};
 	struct platform_device *slot_pdev;
 	struct mmc_host *mmc;
@@ -660,7 +661,7 @@ static int meson_mx_mmc_probe(struct platform_device *pdev)
 	host->mmc = mmc;
 	host->controller_dev = &pdev->dev;
 
-	spin_lock_init(&host->irq_lock);
+	raw_spin_lock_init(&host->irq_lock);
 	timer_setup(&host->cmd_timeout, meson_mx_mmc_timeout, 0);
 
 	platform_set_drvdata(pdev, host);
-- 
2.43.0

