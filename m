Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796549033;
	b=LVFi9IgQk3CHkLyc00MnxpHbz+pU2l9s1FeF5Atsq70Iu1RHhvHdcBO5XwV3jexHCd55
	 jmc6Ptwi86gI9hzLxDa10B7Oj52TJ6HXjG4igd4/mQFbbFCNyh9pgjObEYDkC+qKbxvCr
	 GADoX5KdLBBKaZIJAvYUxAA8lyiRK32Y0XjWPXhUiHRiW0qjrlh5gOuBauWiADPqDSFi7
	 ly5x+fh+kwru7AcaD6juT6m5GWgv9WmXm9085KJK4M5ggfrzX6Kuo8BL5U6OO59dHHL1D
	 5lkslPA27f9tLuXtTPSCrqC3Qb5IkVvvgLs+vXkNjspTr5oBHbzHJI6dmftU7Rgf4xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796549033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qmoi+ZguGeypznGvunixtleEL7VGUkC96x757TVsnd8=;
	b=3GaHDm0FUtPg2ahTD+6Tt3Z8QwwmGYDOfN+jAdYPRpUblsDWG3FevjjPqcqoJvb9/9Rg
	 Re0wVBPeVHR9vJcBgibKBxDpkQWwuelXTmXGDitA0qKx8vhytEWsGFtluXBgOSP4K44u3
	 9xwb1tf4tUsQbP9XsPOYviWFXRQKjR8St2LwhU0Qh1xUPdOu1VfoSG5lU8TDoUPEYYHuu
	 rUB9BSA4Nk4P5Nqzxw1F/c0x787Dhb72ZzffJFUDZgjayyHWlcJXxDyGoHa4DWGNWSgYm
	 hN80/31msUxFxHbmXOaVP3o2nvxUvUPc1xYeeRZtUj+4pUFl3+bcujTDIprFB++b5gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xWsAjFiq;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81530606A680
	for <linux-rt-devel@lists.linux.dev>; Sun,  6 Dec 2026 09:23:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81530606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xWsAjFiq
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f04bea9a93so23209175ad.3
        for <linux-rt-devel@lists.linux.dev>; Sun, 06 Dec 2026 01:23:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796549031; x=1797153831; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qmoi+ZguGeypznGvunixtleEL7VGUkC96x757TVsnd8=;
        b=xWsAjFiq1YXmmWwfkJPBZGUyKw+k8m2XQPun8gvjFuM8uNAu7eJBonclamiTvjHOpv
         j3CWNR05YJ3RBgiy8sK9i/hcbSZDG54HHnLY0sUDK44zNMuH2GAcIEXSOe93T6oy1zJf
         LmW9UkbofxJfPlfJ5UZwOGNMu0Ny7dD+dLUXddQWzTQRTi1x98ivllBkrVT/JpXVdyrE
         bfy5Lb6nDJPkgprpfwEvS5TQrX9GMyFeqhCTzFxQmw6EzVxBhwLqwFtLIHwS+g0MEA//
         H3gNt+GnwHuHV9ShhjxE6Uv0MTLweNGniLp9zsGQQ4S4wBzZDKsCGqVLWdRQ9ufMld5n
         jZhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796549031; x=1797153831;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qmoi+ZguGeypznGvunixtleEL7VGUkC96x757TVsnd8=;
        b=p85sVcwCPgeHXaKzuVuckCE0joAVs96kRwBXYGU5TWN0vLiMWIWOOK45xsbWA+sOEY
         TIvUDV//xbOuJjQfU712Uwj9E1RklMPKPzZM5ATM1WescGr+K98GE+ixtuyo4AyEn5q2
         wozRdb5Hx7M7v1Jr2B7NX/0VR4XWgApi2ASIB2ILfllvOBO7sEi9XA/qmZs8zDNdLAXm
         ai9lnwDhlylM3huZkHBAX1L8y5l8J/FaMZuNtTx9Z3erjiiLJKHEw5Bzr6/lZ0UTv36g
         z4rqLY5dBQxBU6/IsjcSPRXMmvN+SQMQ43doJOyvSk1a9Tx0k525r0UQo1xeSr0Vk5PY
         eAnA==
X-Forwarded-Encrypted: i=1; AL+hErEF3iy3I07/Z2H8auLaiemIV6yAhFHJ90xKOjJ5a+0b6+Yl5l1pTPrrN/HQ5oGoKpeU69MJJjNdboT+jWCW7g==@lists.linux.dev
X-Gm-Message-State: AB4q+uEN2gXThl7Vy250464goEBQK8nKCe4NZGYtBDBStuTI9O37q9FP
	hJl7pEyIwfhjgW/SwziMtPQvYAh4W+JWdPMKZfwdCHe+rxAlDslJT5Hf
X-Gm-Gg: AZFdTZcycrGF8cw06fNOMPVWgUCy2jF49QKvlM7QXkqenT/kAM7mF6phhNsfo/VXvUX
	/A9L/9GhKFmS6xgzDg+nMRUt0PqtpL9yiKsT+XvkJVG2DoN+wlsko+H/+9rsZgnSTfZNTTvmU1f
	wogQUhQfA/Y9N5g9loHmXLfJWLyAkhh253U0dWR9nMLS1bR5ZSSwiu3LfCriXWdHHovjpNOUnN3
	opEMiVaRlRB/5g5NY6esZJ4nbBi3Jn7RWAAuZ522NZJjQQRnJPGGkoBERV9u1jr3AqdfaI5hVg2
	yXTmZaJdR5dHVVYlXrPeUljqzLa6BoicBLoCLMb8cUYS3iN9RRZA7GHL/ihASNCcicjwcoj0C1O
	w4Cm7Do25ui38DmXZsi0RwiHfGjqmMbZ8S26ce40R5sZXxswDDy971Iuz2iZZm9lUpPsRadf5li
	TtaR+qHa2paWkxx3H2t11QjvUUNuw59O7y9Rr0pvMMyKYnWlVVXtWe6bUBXiHqrZi1CB+0CShOs
	8YGmsBEPtrgtShG7DglsricUfRcdeol6DqsNEmFTUP3r2e1T8ahytBRdWf6izsij9AbsUiNb85H
	dP3GoUoSmpj7qUk/r66ux6+NSD3byNNwPMYkAypx/TKk31eTPrzdoib4Rkeb5Fr4w0INgP0ZiKy
	pfbB9Zv+HdC72sgHTdjvTtnJ9kKT1sEQBxktHBUbS605iN2FsRCAfTjuCCa7Ozjt+HwhLN/eFpu
	e7dQ==
X-Received: by 2002:a17:90b:248f:b0:3b5:35eb:5e9d with SMTP id 98e67ed59e1d1-3b5e053b55amr4824093a91.3.1796549030849;
        Sun, 06 Dec 2026 01:23:50 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6166c7c72sm4475512a91.3.2026.12.06.01.23.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 01:23:49 -0800 (PST)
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
Subject: [PATCH v3 2/5] gpio: mvebu: restore suspend-time irq masks under gc->lock
Date: Sun,  6 Dec 2026 01:23:38 -0800
Message-ID: <20261206092341.951083-3-rosenp@gmail.com>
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
Reviewed-by: Linus Walleij <linusw@kernel.org>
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

