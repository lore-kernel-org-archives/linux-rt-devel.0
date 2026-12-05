Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796440283;
	b=Bm7KkJvDutA5upjja6w9wIU6i/loPYd3vSc+/S+SuxJx5h7yrBGgF9YtMrxXuhxo5fcF
	 5vLRw3az3TtgFaJ7C1JBHMskjtxgr2z8JrHy24/YRwiILRZNy8HGScEPQAvWyAxUr/0oH
	 Xx6EDaxlRzmH51L4Qw5vAagOTWamq/VLxR3XUcOPm0ynAG7ZLzmRSjXwt4mk9fdmmMiRb
	 Qg2+SSj+2+77RI4KZUS3U1Z5S/3CIaj/rdBu8XjVx8AT8FhbWiDUj/VjVKEJ08p61rMGG
	 j3ilMl+jRwS0VtoB0JNLxedmSeyfR+Iccjw++3LDSi4zcMaBxG4xL3I62yVIHsmBPqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796440283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bVRJqWDkgjxjWqI+ioxtlLMIn54EdFvSW8bVh42FRlc=;
	b=vVU/CgDItvOTkICBKGz607y/zaU9FYjjAbHP+TWG+VPtUeLH6uAViSB3mFUMmvwhgEV9
	 W1xKegQQlhEsayGSMpQc5n8jXLSPc2fcW6Br+/JzkrcNQbJu2fZqOMZz+t6kZ5DrROurQ
	 090Mqwc0TlHFBAp2sesZbuIXQa4EkGhYiTZ7tBcHuEf+M03onlYGpBBIwE9b2Se89pJ8r
	 B+YfYICQSxmMZa8AkxmEwKRBET0pimQCsvlKLdhZ/41q0BUkcpaEFZR5EO4W/8AYrleSB
	 uR05VoTKV+BFcUWHUSGTj5nCUqLWVsquZElXtSwmtDNWGOJTq5v4rOyfuk65IoIK1Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ELMULGxa;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C787606A32D
	for <linux-rt-devel@lists.linux.dev>; Sat,  5 Dec 2026 03:11:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C787606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ELMULGxa
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b402824d07so985299a91.1
        for <linux-rt-devel@lists.linux.dev>; Fri, 04 Dec 2026 19:11:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796440282; x=1797045082; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bVRJqWDkgjxjWqI+ioxtlLMIn54EdFvSW8bVh42FRlc=;
        b=ELMULGxaWDQA3STVJkaV9+tH33MXDUf95L2tVmmONtak8pd/K9TKVu895XFrT7wBhs
         G2UuC16SD9QGEKc5j8/rJiP7f0BcLi2KoBKXD4WnzwBmpgWEXV8w7VenWJkA5CtqqWDo
         Q/WwEK7ZSFm444OzULvoNptxc24J7hzUkDX7gB1qpCWFHrqqBIgP+ogyn7rgEX5OX0Vx
         aKRFOq2+8myhkwdTBATx/NlawF1+EBnDgFE90g3xT5PaT9gNRtVgoguI09+VugaaSfQN
         ByGXKcu93NBDR8l00e3aBJQwKWTrtzjOLA1X59kFxRKwMMtTSDvw5Mv/mHw5mkebsktt
         xbYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796440282; x=1797045082;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bVRJqWDkgjxjWqI+ioxtlLMIn54EdFvSW8bVh42FRlc=;
        b=C/0ZGbZShHSHKN+YQ77PLEnIWnQ64NVUwM4a+uo2LdsAGe4nt2ZgReiHUsbTF/52MT
         tiM1bzh3rEp/0wFRYmyParLMC5OJPaurlDwIai9FyK8Xpl2DCdUti31cVYiDpsjHb6nO
         iyl0gCIXhvZp7jESW8KCaMpvRQGhYu2cLnambUsOH/azhhpQJUWkDyqeN2awM+ORoHbC
         2CdNVUtBMZA0BQWof3Yhh0dKnrVngOGAoBjTSrmBl7/JAKYGvZ/VeGwwZubj3hp8ttVh
         j+4dsL2E8ICwHaDVocgzlBJpUAlLZqexztn5l8x6zVsErm1GFt2pAqdwQE2kfsj12HFA
         Tupg==
X-Forwarded-Encrypted: i=1; AL+hErH4EF7mf1VJDtT1cCvU/zQ6ib2YCZLwA3Eb0Px8fAwUdQIxUrchvusw8qbU9jeaItTJnFpQ7kbt/YXdfZW/sA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGCNtxFsgcLuzRNK6L4bF9zQb8cxsN72Je9DRqMSjTChWnSYVsZ
	u1ZSyCorq32rNTIOBYsGBGARjFqTkyP57I8yqt3qeiIvGVR57DSjhk+p
X-Gm-Gg: AZFdTZdEXHtW3xf+Mrwtl2n8SLYHZ1pzplH7Lg8UCZEAo6wHxFPje1VbGxneZ7Awgjq
	GLNP504owmGfU822kU3/5aaBcrE7hwtb0jAT9lpiJd9oUayrCvpB5uJOBC1MR7Xx29OnBZzQESg
	+SVHgn8Oc6loOmMZvx0Ljv0AdNPQpJ09WzDYclO/+CNOTLDlghnsyi3t5gSOuP1wohUD2eBvGYY
	FrB0RI4/05N/JXbfonSAN8b1RBqJIRyj3iz+Yzh1JznbwwyYgrnkEShpPmAKBKCo8yBwmHSZZuq
	J/+myOvcg1nSN79dhlulLG7xIJpGJbyYU5AwCVfPFimwk5x8s5vD7YJ9RZ9yv/Fy5acKqaf8I88
	XCN+448GyoRRF2NpjMoSUo0ilFPWL1M69QekVssfnFH4gZ2rnKuSxieV/6cTGlAMOPXT+IDCv4d
	HL3QrxqbUOBmBJOk70ZEDJ/9fp287PuerRPW1FOHma6+TVq/hlhKLkgq3V91tYHPiPZjj3Hn1xj
	XwzGIv60lls+b2JWllZgdGvrv9lGTtf0VOoqj0tzBzBiQ+MzL8s9kyjf1jNJAj6wktiiutX+EyB
	ExXrlMcrB93E1EY6MMXx1D2vGUfPlT6SJdHnZP9Ne6RO4mzl1oxvxTgJdXe1XcaN6Ff2Z19jL2X
	ZFeSRkh8w5mp+/0/05mHFAhXkpUYGc7lDwfZpTxGPX39xRp1dw/9IX64k8uSm6Ch0s9XJRrX/g/
	ADzcVvmgs+kQQ/1y7OD63va4Et
X-Received: by 2002:a17:90b:4987:b0:3b0:ab34:afc8 with SMTP id 98e67ed59e1d1-3b5e0649e55mr3144910a91.20.1796440281622;
        Fri, 04 Dec 2026 19:11:21 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e35])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10d11sm12273663a91.6.2026.12.04.19.11.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:11:21 -0800 (PST)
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
Subject: [PATCH v2 3/5] gpio: mvebu: don't re-mask irqs unmasked during early resume
Date: Fri,  4 Dec 2026 19:11:09 -0800
Message-ID: <20261205031111.12306-4-rosenp@gmail.com>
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

Fixes: 02af7eac17bc ("gpio: mvebu: keep resume masks within the irqchip cache")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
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

