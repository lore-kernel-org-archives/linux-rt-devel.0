Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796440281;
	b=aBP9AefhIpynJwpw8ma3gMySIOtBKo7deQ+sIb3V+5nzYIm9n4O/QTH2quyybIZGb3BI
	 eAOIO33TmHcCjxvO4RS08+gRGgptG6/tKohkkh/pSxH9RGXIMPxhRgwBOQWp7KJ58HB40
	 aixHqtBgG/T2JR9Z+armnKGvk+Q5x4knpE01GMubqzzdXsbEq9xoxYdiIR8Xo60v5twYK
	 xOhkOey9/UaeAkF58Fde+d1w1FyGpgTT8IOXg2endj3G7ozs8zHSl3L5wtTuXa8NWnjBt
	 7g07iiwP3fOyx1SCwuXggaIUqgPkbU0eXKs6GkzQscQOI/A0foWbKL16Awss1Bu0eQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796440281;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=L4pb7v7FFidnRu034hnFJWAqFLYe/wrz51Ek61roCLc=;
	b=GZUx/t/ORMjVzAv273svHTpQtmd938f2q4LnyOVrZiogKquoeRHzEKp4ws8vUxP/hXSj
	 Qi1+8dhIS9aQck2ItjDtyMNHLxPQKc+unYP/EA8sTwnENxDvjlFj+EJ71FB6+8kE+hgTh
	 FXVZhnhjOl+H253zYoSuwkFAU34JqFGqBn39r/nNvhTo+qRU7WeZ+40+aRqCrjrldlvd3
	 4qiXwGrBIa9d7KdNAgCMpcbGOXPx0OxChm94UTegmh7hQ943DrdhpDnhfrpHUI+q9AZcH
	 v1sRDBN4psvvHpcBTMbMiAv0jK/HPzondmeu1pZ2crQySUr1suQp9NCM4T+mIxUW9+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eUUf+1L7;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CC83606A332
	for <linux-rt-devel@lists.linux.dev>; Sat,  5 Dec 2026 03:11:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CC83606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eUUf+1L7
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b49a6e8212so1063452a91.2
        for <linux-rt-devel@lists.linux.dev>; Fri, 04 Dec 2026 19:11:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796440280; x=1797045080; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L4pb7v7FFidnRu034hnFJWAqFLYe/wrz51Ek61roCLc=;
        b=eUUf+1L7X1uv5p+ZdBUnhE3eNPrKfLo4U5vXF0mMKYgPQ9mGyO9alhfg0MfmL7Z3Wn
         LjEaeh5OhHHMyRaBxavg4d84myleqmf8m3ybfR+onIpwjaNajLx+2oLWquG9sxxhNHuh
         hlYnRVISh0mODoHo5gQ9HXg7Yc9dOyeLZQ/SEcmyTqPUSn/mRtLql1hdZIuCoFZsmQ5S
         MpuV0TXd8bG54RviHRrcTfKv+X4BxeZGO5drGCmGsDVwQd2S4fLQk0tj20DZnNXcNhG9
         +43qgdwFQdvMMakVNK+WRcIdFQzUsiCSNz3V3zRTeemvKvNSQxUtvuOQ8FSxh4JpzxVq
         h/6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796440280; x=1797045080;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=L4pb7v7FFidnRu034hnFJWAqFLYe/wrz51Ek61roCLc=;
        b=WA0JS9HHqgS2rhw+VF9JPJSXuMvkSGG6LYVDp/MU/9kLVfYkkSpZ0GSZKSf4piZAlF
         LkkDW8/Rn7ll9ETiArzg+SAVc+jb1odEr4LEalTSK9SNWmFQDw9NNMSm6hlCwLjldDhu
         WAbdwspnpRnTdzdz1Of65WAnPKomds5drTqHuoNNfLFO+mRJ+22n/m0uMnE2mLT/HmHV
         I9/cwxf6FzjizCuhPCBd7o/Zpy5GKUfga0dB2nwmZpmk/in6Qly/kvv6GY7azFG3yggl
         UouFLkq8a0c9DePnm8RiElEsYUgDuPjK5108ur/Jw/fzaGoOgZ5tAq/EqBN5R93IcC3T
         To8g==
X-Forwarded-Encrypted: i=1; AL+hErECm4TqfmxXQjn+RiECGzz2G4jvagoUTWQOIwrPZi+LrRvxzb3mxlFOHDOscBI4v+aBA9VWOyBZCTd4OtuVGA==@lists.linux.dev
X-Gm-Message-State: AB4q+uG85FevXyxMnl9R2Ks4EYDc8g32ZanqUdtBskuvNBZOGiXCaq/B
	5Yi86h7ZywobPvLz4Z+b2tey1cKr0HXgbiPMKdP/RTTPuIO4BVKF/4WR
X-Gm-Gg: AZFdTZdzLkWwkWrWGtrsnPVNNpi5fiO2/1D3L7XfYmQsDoBGD7toQs/u33Rqmyf8ElO
	TXZH7z5lH/THS72lsd8hqCn/pu9BlrUBS2goXn4iZPM7qUOB+AZsATv7TTc8WFlMhLleqojK9Hg
	dg87DII5sHn8Fo925Zx3gh+DYWj6c2sLViEp+kpuj0sMHa7A5xH/z95FIZmqkXxg07Ex6wCfVDD
	loijtRsBJSgQWOyVqZJ77Dh/yCWJJ1FKzVfqhHkA8cr48tXjA3wUEVqz6Okcl3hw9/hDyhRmOrH
	dReZqh24Ni3AZBmxPxABLlY0MkIpNiPppOEYfjZY5MKP97E/yiKLbcVTWOIroL1xfpZ94xEhGfY
	qdAGJt4YCSgqluRwaO+6HdtxTEPSQLVTtb4Bc+wzuzkbkGQDKzQweczpUGPS2HAwK7qTcFJm/ck
	1T/GdyVZxOmryUBn1/piyUMFa7TkHx9Vv5iRO9KRbNx99wbi1aYQRuts4+iHlsz79a/K4Fo4A5w
	bL7ZrNh7h+0me8fgEk1/5U1rfKy3tLaucUVhXaoVfQNMMHFVhZ+GDV3LMp0LW9wbNIJk6FWFQwK
	TWH1sQ/b20n5/aAEKksu3Huy7NrDFP0iamiTd8PAMFx4cIXNPY1Mbe9BMuowIUqJC4rIOkwzhP5
	1GjZSFC5RXAWD1ywu8bnvchg90eUcYQYlljRSSxqLb8T5XVMzgHbxf+BLEiKJ2udIMSI0ca9Jxs
	Udqw==
X-Received: by 2002:a17:90b:2507:b0:3b6:2023:69b7 with SMTP id 98e67ed59e1d1-3b6202370d2mr582515a91.38.1796440280203;
        Fri, 04 Dec 2026 19:11:20 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e35])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10d11sm12273663a91.6.2026.12.04.19.11.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:11:19 -0800 (PST)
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
Subject: [PATCH v2 2/5] gpio: mvebu: restore suspend-time irq masks under gc->lock
Date: Fri,  4 Dec 2026 19:11:08 -0800
Message-ID: <20261205031111.12306-3-rosenp@gmail.com>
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

mvebu_gpio_resume() snapshots the irqchip's mask_cache_priv under
gc->lock, drops the lock, and only then writes the saved edge/level
masks ANDed with that snapshot back to hardware.  A mask or unmask
handler running in that window updates the cache and the register, and
the restore then overwrites the register with the stale value.  A line
masked in the window ends up unmasked behind genirq's back, so an
asserted level line has nobody to ack it and the chained handler
storms; a line unmasked in the window stays masked in hardware and
loses its interrupts.

Hold gc->lock for the whole restore, as the mask/unmask handlers
already do for their cache update and register write, so the two
cannot interleave.  Move the per-variant register writes into
mvebu_gpio_restore_irq_masks() to keep the locked section readable,
and replace the BUG() on an unknown SoC variant with WARN_ON_ONCE().

Controllers without an irq domain no longer have their mask registers
written on resume.  Nothing unmasks lines on such a controller, so the
registers it saved at suspend time are not ones the driver set.

Fixes: 02af7eac17bc ("gpio: mvebu: keep resume masks within the irqchip cache")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/gpio/gpio-mvebu.c | 88 ++++++++++++++++++++-------------------
 1 file changed, 46 insertions(+), 42 deletions(-)

diff --git a/drivers/gpio/gpio-mvebu.c b/drivers/gpio/gpio-mvebu.c
index ab350c8686e3..a2974515b408 100644
--- a/drivers/gpio/gpio-mvebu.c
+++ b/drivers/gpio/gpio-mvebu.c
@@ -996,6 +996,45 @@ static const struct of_device_id mvebu_gpio_of_match[] = {
 	},
 };
 
+static void
+mvebu_gpio_restore_irq_masks(struct mvebu_gpio_chip *mvchip, u32 level_cache,
+			     u32 edge_cache)
+{
+	int i;
+
+	switch (mvchip->soc_variant) {
+	case MVEBU_GPIO_SOC_VARIANT_ORION:
+	case MVEBU_GPIO_SOC_VARIANT_A8K:
+		regmap_write(mvchip->regs, GPIO_EDGE_MASK_OFF + mvchip->offset,
+			     mvchip->edge_mask_regs[0] & edge_cache);
+		regmap_write(mvchip->regs, GPIO_LEVEL_MASK_OFF + mvchip->offset,
+			     mvchip->level_mask_regs[0] & level_cache);
+		break;
+	case MVEBU_GPIO_SOC_VARIANT_MV78200:
+		for (i = 0; i < 2; i++) {
+			regmap_write(mvchip->regs,
+				     GPIO_EDGE_MASK_MV78200_OFF(i),
+				     mvchip->edge_mask_regs[i] & edge_cache);
+			regmap_write(mvchip->regs,
+				     GPIO_LEVEL_MASK_MV78200_OFF(i),
+				     mvchip->level_mask_regs[i] & level_cache);
+		}
+		break;
+	case MVEBU_GPIO_SOC_VARIANT_ARMADAXP:
+		for (i = 0; i < 4; i++) {
+			regmap_write(mvchip->percpu_regs,
+				     GPIO_EDGE_MASK_ARMADAXP_OFF(i),
+				     mvchip->edge_mask_regs[i] & edge_cache);
+			regmap_write(mvchip->percpu_regs,
+				     GPIO_LEVEL_MASK_ARMADAXP_OFF(i),
+				     mvchip->level_mask_regs[i] & level_cache);
+		}
+		break;
+	default:
+		WARN_ON_ONCE(1);
+	}
+}
+
 static int mvebu_gpio_suspend(struct platform_device *pdev, pm_message_t state)
 {
 	struct mvebu_gpio_chip *mvchip = platform_get_drvdata(pdev);
@@ -1051,9 +1090,6 @@ static int mvebu_gpio_suspend(struct platform_device *pdev, pm_message_t state)
 static int mvebu_gpio_resume(struct platform_device *pdev)
 {
 	struct mvebu_gpio_chip *mvchip = platform_get_drvdata(pdev);
-	u32 edge_cache = ~0U, level_cache = ~0U;
-	unsigned long flags;
-	int i;
 
 	regmap_write(mvchip->regs, GPIO_OUT_OFF + mvchip->offset,
 		     mvchip->out_reg);
@@ -1069,50 +1105,18 @@ static int mvebu_gpio_resume(struct platform_device *pdev)
 	 * unmasking one behind its back leaves an asserted level line that
 	 * nobody masks. Restore only bits the irqchip cache still has set.
 	 *
-	 * Snapshot the caches under the raw spinlock, but release it before
-	 * the regmap writes below: regmap_write() takes a sleepable lock on
-	 * PREEMPT_RT.
+	 * Hold gc->lock across the writes so the restore cannot race the
+	 * mask/unmask handlers, which update the cache and write the mask
+	 * registers under the same lock.
 	 */
 	if (mvchip->domain) {
 		struct irq_chip_generic *gc;
 
 		gc = irq_get_domain_generic_chip(mvchip->domain, 0);
-		raw_spin_lock_irqsave(&gc->lock, flags);
-		level_cache = gc->chip_types[0].mask_cache_priv;
-		edge_cache = gc->chip_types[1].mask_cache_priv;
-		raw_spin_unlock_irqrestore(&gc->lock, flags);
-	}
-
-	switch (mvchip->soc_variant) {
-	case MVEBU_GPIO_SOC_VARIANT_ORION:
-	case MVEBU_GPIO_SOC_VARIANT_A8K:
-		regmap_write(mvchip->regs, GPIO_EDGE_MASK_OFF + mvchip->offset,
-			     mvchip->edge_mask_regs[0] & edge_cache);
-		regmap_write(mvchip->regs, GPIO_LEVEL_MASK_OFF + mvchip->offset,
-			     mvchip->level_mask_regs[0] & level_cache);
-		break;
-	case MVEBU_GPIO_SOC_VARIANT_MV78200:
-		for (i = 0; i < 2; i++) {
-			regmap_write(mvchip->regs,
-				     GPIO_EDGE_MASK_MV78200_OFF(i),
-				     mvchip->edge_mask_regs[i] & edge_cache);
-			regmap_write(mvchip->regs,
-				     GPIO_LEVEL_MASK_MV78200_OFF(i),
-				     mvchip->level_mask_regs[i] & level_cache);
-		}
-		break;
-	case MVEBU_GPIO_SOC_VARIANT_ARMADAXP:
-		for (i = 0; i < 4; i++) {
-			regmap_write(mvchip->percpu_regs,
-				     GPIO_EDGE_MASK_ARMADAXP_OFF(i),
-				     mvchip->edge_mask_regs[i] & edge_cache);
-			regmap_write(mvchip->percpu_regs,
-				     GPIO_LEVEL_MASK_ARMADAXP_OFF(i),
-				     mvchip->level_mask_regs[i] & level_cache);
-		}
-		break;
-	default:
-		BUG();
+		guard(raw_spinlock_irqsave)(&gc->lock);
+		mvebu_gpio_restore_irq_masks(mvchip,
+					     gc->chip_types[0].mask_cache_priv,
+					     gc->chip_types[1].mask_cache_priv);
 	}
 
 	if (IS_REACHABLE(CONFIG_PWM) && mvchip->mvpwm)
-- 
2.56.1

