Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796549034;
	b=LvQaA8a8aahGPsd1DanlSDMp217mzeKPDkrN/rTI4g4XM5/wjIwkmHu1Whhyx4t3AutZ
	 O6pRUPJHwnGIfwfkoBUJ2CyM/cJcfvAEqiZRBGbn7Xm2KmwQmXVF14HPQWERQHou1TMAr
	 YHIh9IouFUwRMwZgRKFZYkEjKwNHuYkp9cW5/JV0Tg7Roqs8TvV8yW38To7OwKBz9YpK9
	 N1Di9X6H0C+Ae+aRc2V3uPcRq+O9A50NNZnxYVZ6dc91XcwLeeN51Tm6TvzbE767LUXtu
	 aXuDdtWQHrJpVgkDx/u1sgUW82yGlzd7XAdO4j8Z58ydL1IJz0bQLONGDUP6N2LOz4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796549034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FM6vIPyZJBfEnrt08lXMXPaYuWfDpaAwCMSJq0hPPFI=;
	b=HQ8EBCpccm5COv6/6IGkKbY7tdIaTGtlExdKBn5ZCCgarmzC4H/yqg32cx9/f0TTAUce
	 gpfTvwVVreXmaaA49+nG22Q91wXsXfXvZuZmK7m+gS4TWn1zjLv2FI5RiTYFLAzK2zCuR
	 nfIiefdRYVER+WH2UuQSq42YtsA3k8FPPV1CIUc4DYyjBq79d4xBbvxsnTCZ4oj31ZEZS
	 tgx3WiS5b+O9hoos9adQmg3rgk2Q3GMIe+DfeIC6PpFtNdev8iIRt1HMpunYB0aKhcLMx
	 xTs8FxmYi+fVfPGvahig2f2Nx5byfLBeZPLNPciY1+kPujdCisdb7HYHUbuMLw76Fog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fKDafJHZ;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F97D606A33A
	for <linux-rt-devel@lists.linux.dev>; Sun,  6 Dec 2026 09:23:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F97D606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fKDafJHZ
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f04ad2c46dso12360665ad.2
        for <linux-rt-devel@lists.linux.dev>; Sun, 06 Dec 2026 01:23:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796549033; x=1797153833; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FM6vIPyZJBfEnrt08lXMXPaYuWfDpaAwCMSJq0hPPFI=;
        b=fKDafJHZIMJWr/92LGs59pHgpTd9oK97ykM8hnZ1OcEwyUDv4N483/MP03ID8/1DOA
         aoeiiOPSpwE3PRn2L+8zVzxu/ZE8bS9/kiyJ1qok5x9mwGVA46Zt4SlMOnsTniTWERKf
         zTjWbiAbMRNKwMGEJV3n94/R3lcCaYKovM9FYHKb1zBlXQ64oORh25i7uRJL0MTBM4Pj
         wltZbc7MwwP1Xx7z6fkCshkNbbwcGL0nPkdi6POk4hJzwL5jd3nmseLLc1m79wPY3hs7
         hOiT1KtTq+ADgQt/lZhYPook951M739gGzr+2XBidBnNemMcfm88n+PuJ14o1uVOlyMy
         ujjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796549033; x=1797153833;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FM6vIPyZJBfEnrt08lXMXPaYuWfDpaAwCMSJq0hPPFI=;
        b=ywLxjpBQOokm63PCbyT6FyI1OpJIhH9KkA+DrkMLr/5vIId3ERvHSM/ITShRo3E9fM
         bvVF1nPAkLAApNXi/knjPngPWk2qKwwQTrUSh/G1BDSxkgRcBxF8mi0/LoKkaqUmB4/O
         d92EPQJUHgA/ReiyNYLBc+xBAFPT02MiHxcDj6hucROyF+JuwA4B23+rMLuHRW8ALeR+
         LXNmJZude4IccqRp4NkwH8aoZZSoc2MZEnSVbYcL9izyO1QfGeskkAgavRo3fZx77Keq
         YLXE0MC0t6EDmlc3uteEoQfCAbX+arQLMe6GOIxwzOTk7deo5qhEWccztcCf++j5WvKu
         pTCQ==
X-Forwarded-Encrypted: i=1; AL+hErG9R1maXwAlcxzpMNNZ99HKLaKCHs7v+/GExZlrzU5ILj6GIT+mITIi1bjKkupIlqVq/GXLw7Ze39f4OH+mng==@lists.linux.dev
X-Gm-Message-State: AB4q+uFDcBopKN6RyS0NtZdMaPhLpDHi6OTHZ5wEIEjsIv0aVc35qCky
	eo2pUxjwm6mrm24JOiwbXumJ++jOlDIL3ttvbNXZ9y5xEqpnInHOn82k
X-Gm-Gg: AZFdTZeUcuxv1cGkRnFKjhmqwvL57HMIsrL1owZSaPbrhdUX2tdnw+eg1Kb1e+hvh3P
	M/DoHCw3HGUiBG72m3QjLt3/s9TuP9KnoyT3VbUshPRLYBKXDmO7NBLPPBOs6Lc3aJRPa7MJqVY
	+BF8UkqVkjRaMBgYqfJAqBCrUmbZRzSXfmG830Ju1YMJBXXTZlD0vyYSwhnVhB7wuqbhPsvRrSs
	AMHAjdYGmPIU5m8Nptw0q4hXaiRF74e7iM4S5PnFaqwuITAeOvSphuXC1w8B/dVNbN9cA0PJLST
	RSW1cYHrx/nNmomehVe6/V5Vze43wC8R8e47UqxsZVco5So5Rbc6a7AupoDya5+oByQVMxcHYWj
	6zOtYspyhQ/qliwTsTbc6IFtCQlJHfirwrJREwWhMqF53KVmerDqTTljYkKfcTvXQO53PvDrkzw
	RXxkOGpWWylKUyoTEh6+Y3atEY+nf267HKl/Gey5qqoSFb44MS0eTGK4sL9cVebYLkKRbPqbSAI
	TxjvO/XueWBhzW8jDR4arUKsEIw+C0TdFI902MXi0TvVAqqc0OO8Pxs5Ok2qBSXdP/v9q0P9fIS
	2ESMq9WntpyZRsGW7gpFJDfYzvwYE8YQtTDJ4vohbPIQJrpcU47HQEdXbUmutjq4trbVZM7qb3G
	/NU1/H5yX/vpT/i+IasgrWUCNoW1z7MH+stc0gCXwpjKuXiIyQaGf5ZYm/2jp99P5f66y5zARV0
	qEZQ==
X-Received: by 2002:a17:90b:3c84:b0:3b5:6bbc:43c3 with SMTP id 98e67ed59e1d1-3b5e06c305fmr6416402a91.45.1796549033406;
        Sun, 06 Dec 2026 01:23:53 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6166c7c72sm4475512a91.3.2026.12.06.01.23.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 01:23:52 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Gregory CLEMENT <gregory.clement@bootlin.com>,
	Rosen Penev <rosenp@gmail.com>,
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Rob Herring <robh@kernel.org>,
	Thierry Reding <thierry.reding@gmail.com>,
	Ralph Sennhauser <ralph.sennhauser@gmail.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	linux-gpio@vger.kernel.org,
	linux-rt-devel@lists.linux.dev
Subject: [PATCH v3 3/5] gpio: mvebu: don't re-mask irqs unmasked during early resume
Date: Sun,  6 Dec 2026 01:23:39 -0800
Message-ID: <20261206092341.951083-4-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206092341.951083-1-rosenp@gmail.com>
References: <20261206092341.951083-1-rosenp@gmail.com>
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

mvebu_gpio_resume() writes back the mask registers saved at suspend
time, ANDed with the irqchip mask cache.  A line that was masked at
suspend time and unmasked before mvebu_gpio_resume() runs, for example
by enable_irq() in another driver's resume_noirq callback, is set in
both the cache and the hardware, but not in the saved value.  The
restore then masks it again behind genirq's back and its interrupts
are lost.

Include the current register value when restoring: keep a line
unmasked if it was unmasked at suspend time or is unmasked now, and
only while the cache still has it unmasked.  After a power loss the
mask registers come back as zero, so this changes nothing there.

Fixes: b5b7b487431b ("gpio: mvebu: add suspend/resume support")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
Reviewed-by: Linus Walleij <linusw@kernel.org>
---
 drivers/gpio/gpio-mvebu.c | 55 +++++++++++++++++++++++++++------------
 1 file changed, 38 insertions(+), 17 deletions(-)

diff --git a/drivers/gpio/gpio-mvebu.c b/drivers/gpio/gpio-mvebu.c
index a2974515b408..eda52cfaa145 100644
--- a/drivers/gpio/gpio-mvebu.c
+++ b/drivers/gpio/gpio-mvebu.c
@@ -996,6 +996,20 @@ static const struct of_device_id mvebu_gpio_of_match[] = {
 	},
 };
 
+/*
+ * Keep a line unmasked if it was unmasked at suspend time or has been unmasked
+ * since, for example by enable_irq() from another driver's resume_noirq
+ * callback, and only while the irqchip cache still has it unmasked.
+ */
+static void mvebu_gpio_restore_mask(struct regmap *map, unsigned int reg,
+				    u32 saved, u32 cache)
+{
+	u32 cur;
+
+	regmap_read(map, reg, &cur);
+	regmap_write(map, reg, (saved | cur) & cache);
+}
+
 static void
 mvebu_gpio_restore_irq_masks(struct mvebu_gpio_chip *mvchip, u32 level_cache,
 			     u32 edge_cache)
@@ -1005,29 +1019,35 @@ mvebu_gpio_restore_irq_masks(struct mvebu_gpio_chip *mvchip, u32 level_cache,
 	switch (mvchip->soc_variant) {
 	case MVEBU_GPIO_SOC_VARIANT_ORION:
 	case MVEBU_GPIO_SOC_VARIANT_A8K:
-		regmap_write(mvchip->regs, GPIO_EDGE_MASK_OFF + mvchip->offset,
-			     mvchip->edge_mask_regs[0] & edge_cache);
-		regmap_write(mvchip->regs, GPIO_LEVEL_MASK_OFF + mvchip->offset,
-			     mvchip->level_mask_regs[0] & level_cache);
+		mvebu_gpio_restore_mask(mvchip->regs,
+					GPIO_EDGE_MASK_OFF + mvchip->offset,
+					mvchip->edge_mask_regs[0], edge_cache);
+		mvebu_gpio_restore_mask(mvchip->regs,
+					GPIO_LEVEL_MASK_OFF + mvchip->offset,
+					mvchip->level_mask_regs[0], level_cache);
 		break;
 	case MVEBU_GPIO_SOC_VARIANT_MV78200:
 		for (i = 0; i < 2; i++) {
-			regmap_write(mvchip->regs,
-				     GPIO_EDGE_MASK_MV78200_OFF(i),
-				     mvchip->edge_mask_regs[i] & edge_cache);
-			regmap_write(mvchip->regs,
-				     GPIO_LEVEL_MASK_MV78200_OFF(i),
-				     mvchip->level_mask_regs[i] & level_cache);
+			mvebu_gpio_restore_mask(mvchip->regs,
+						GPIO_EDGE_MASK_MV78200_OFF(i),
+						mvchip->edge_mask_regs[i],
+						edge_cache);
+			mvebu_gpio_restore_mask(mvchip->regs,
+						GPIO_LEVEL_MASK_MV78200_OFF(i),
+						mvchip->level_mask_regs[i],
+						level_cache);
 		}
 		break;
 	case MVEBU_GPIO_SOC_VARIANT_ARMADAXP:
 		for (i = 0; i < 4; i++) {
-			regmap_write(mvchip->percpu_regs,
-				     GPIO_EDGE_MASK_ARMADAXP_OFF(i),
-				     mvchip->edge_mask_regs[i] & edge_cache);
-			regmap_write(mvchip->percpu_regs,
-				     GPIO_LEVEL_MASK_ARMADAXP_OFF(i),
-				     mvchip->level_mask_regs[i] & level_cache);
+			mvebu_gpio_restore_mask(mvchip->percpu_regs,
+						GPIO_EDGE_MASK_ARMADAXP_OFF(i),
+						mvchip->edge_mask_regs[i],
+						edge_cache);
+			mvebu_gpio_restore_mask(mvchip->percpu_regs,
+						GPIO_LEVEL_MASK_ARMADAXP_OFF(i),
+						mvchip->level_mask_regs[i],
+						level_cache);
 		}
 		break;
 	default:
@@ -1103,7 +1123,8 @@ static int mvebu_gpio_resume(struct platform_device *pdev)
 	/*
 	 * genirq skips mask_irq() for a line it already considers masked, so
 	 * unmasking one behind its back leaves an asserted level line that
-	 * nobody masks. Restore only bits the irqchip cache still has set.
+	 * nobody masks. Restore only bits the irqchip cache still has set; see
+	 * mvebu_gpio_restore_mask().
 	 *
 	 * Hold gc->lock across the writes so the restore cannot race the
 	 * mask/unmask handlers, which update the cache and write the mask
-- 
2.56.1

