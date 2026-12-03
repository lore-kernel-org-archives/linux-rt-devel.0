Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796338720;
	b=G6Gx/sLdBJnrgI3FC6RyK0rqq4azbBIf2TEmk1v9ADGkZJKD7/rVp3CUFMkpgydbK6Vs
	 7CjPH+pNL/BPUctsgCuy2oZTjdRUqusME334TkFFuScDGiYLVkg6UyPACkhP1f6pNMPML
	 0HrsT23Rqn91MhDKydaMH0ueZsPBZfcgEUv0l73Mo07DN8poHcs03ZbyCRj3rZ53ZVfQ2
	 vbZbiXQ7HJLgEmgVfkXK3jLBslmIo46MbyJKatkR3qSUm1owIC7F8tolvbnm93sffSaH0
	 6vlYVLQKqVSMHKRXrUD9dpwSa/N3niPgLlL3yMphWvpTvWrtcEdUY4YUOaSpK92EBuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796338720;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=f1us2Ma4jVVscmf2WEeuY2TDqHbuMQ6Sxnr/4ztv2ag=;
	b=JqpVzLbCRSLU8CsPCRrj9BmiCcU2m5TbXb3CZedtJxoY6+6XbqoKrIG4mMxJLo2K4Z51
	 YmPAUYj4ar1wxhYcVeUzUdzqA65XC2LqtvQWw4+f9JCA6X/aQV3S/oZRH8uGze2sKucDj
	 UJDIIa9AwtlAjo0pzOtCdaScsKgm9yZQTLJZ4UC5xTla8iihhJbJBTT4gaCHkt3M5Q55M
	 DnHz7O1UzLFjROhi81FWTWwWzuBRGD3WWXwh0Jzf6UB5N/D1/2C98ScSMy3PCN24PCPoK
	 RUlcjxxXz+ubzYZsZtqRHaatFZqaSRpulra2/AB4VkXX8IYv9QxyMactbtyWTGWMNDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qot1unLr;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF848606A330
	for <linux-rt-devel@lists.linux.dev>; Thu,  3 Dec 2026 22:58:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF848606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qot1unLr
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8a070781f63so184715b3a.1
        for <linux-rt-devel@lists.linux.dev>; Thu, 03 Dec 2026 14:58:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796338719; x=1796943519; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f1us2Ma4jVVscmf2WEeuY2TDqHbuMQ6Sxnr/4ztv2ag=;
        b=qot1unLrxsEz2zUu3Qn/aZ7+2bWlrtb7mXdl1cIY5Fh8WDSwuTbJlTe60I07KbAthb
         /cowFPjfHzFsOzgBmVAOY1jU7g0unVFPjek1dgqxqNGo7mEuwUY/wZzyFnQzhl9upJLN
         Dt3we+wJAFNQPmSmpIKJhxkKV9WnPu2kLubA1iT5W0igq09D3b4DR22RdquzkSjsIZU5
         uLwxa8A1lHhbQRzFfc4jB0+KnEfyRzGrJkg2vj1R8Oj1rHd3bdtOLg4MpFixNFL2TN2r
         yMlpI3jyBw2o0XJKCLn5C9pSE2lZEa2UhALxn7VIDocQZVOa1G8CuGD869/FoBuTsxP+
         4BgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796338719; x=1796943519;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=f1us2Ma4jVVscmf2WEeuY2TDqHbuMQ6Sxnr/4ztv2ag=;
        b=gYmlmKndBEVJhgUyTELF+2NLVeIr9JIXywSDQFCjhNKveGwTOkp79awNMW+QZXxJnT
         ns+quuzheEl9piZnrD1JHdJ8Aa0ced00KCTdWerNtj0WgOenJXKJtGofo0vKmxq3HpEQ
         3aBsNv/BVI2+KvS1sWpSm4czyFQ+BFq/y/Bbe/5/mqRa211AgYbTQ7nwo66VqkOx5A6P
         /7HcdwCosGhxKEUFYIEahmCf7lpOz5DVf+XrMDOcex2NeITQCbfGToAV1oVfm/GdUGVn
         ES9EXkWE+57WLvHI37j9IHEdkFGc9oy5oIBi9zbnIxyU3fMiVU2sXlLKLY82BfRCXKw6
         kbRw==
X-Forwarded-Encrypted: i=1; AL+hErFrcfCxv0+FFiPsGPrc9g7gyO0iKIEYyfD9ohn5rGnyYItqLQnxwXLlxz1dA+jiasXCs3alo4+7AhBhbjEWmA==@lists.linux.dev
X-Gm-Message-State: APuU4Z+M2Fx7XCxNBB4NGRyYMP6ZKzgpSb2BEKtl7iCyctfbIUj9URBs
	wAY/1oqoAGku3Kobl1BNTNGlgcqlnpiPK7nzP3PSZ5TQztPmOiQ7NvsL
X-Gm-Gg: AZFdTZfz5pGxB5UupIcvpnTJzcsvUqSc7AAWbrB2nBORFVfjqMGQQAyzld/lR0C+Fp4
	JiTX/SM4NjSAfTnCDhfw+lNwAaIMytlNPmjDEphU7FBqGLek+YcDasxHKm6CY0e7R8z1cm2H0w2
	fCfGyjq9q9I9vA7FT1erVRb9kbQ2Ps3YSSBlpq313ky/3Fz9h77aIZoez8QfdqpWQVh9QF+1UVW
	bJH+HeknHtHe6hcqicJaMeP+y65jp1ISXb9F4xuNEAoiTYIo2CK2jcu6/NVDwLuc8+mUxt5qzJf
	MPXt8yHGqzR1PcWiGzr2vVuKMtcM3zJddWlMHiLHDpEsLFHdA0UyyLDyYnKGwX8yONYIL78qd/a
	4Isc11emXJmF6eyaAwtXTFlEBfxxz8WCu1rAAXXugR9utVPMv60uiVdWIQoWQt25NEh2l5cIxz7
	2kiiNCefGdQ82SjXWzqpXkI0LGWbsDJdS7vPaWx+yquuT/888qkUO0AjOiA4FzTxCX1Sl8PRtnS
	zEtiOtMkBC+RA7nB1bhy9xifqmSU537aF64zsnR0qdTdWgxmR2HM6oAI6BhMDNA83Glb6ABR+k4
	Yort6JRJUS/Um/y9NOr+4aNKiBVJ09rwF/41pvyEFlfd3HvRSsV3Gla8OUBrL0i0rO5/7/nXHZQ
	PQG5GSm6YYsg2lU4yxFjRGUgOd3F5XftT0T3l9ByIAM9a7r+PzxbwaScbrszuLn8VOS9eaXc4BF
	lqZQ==
X-Received: by 2002:a05:6a00:8d6:b0:8dc:8857:49d5 with SMTP id d2e1a72fcca58-8de2ca5139amr282057b3a.14.1796338719100;
        Thu, 03 Dec 2026 14:58:39 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de1348e8a5sm301494b3a.47.2026.12.03.14.58.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 14:58:38 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Rosen Penev <rosenp@gmail.com>,
	Gregory CLEMENT <gregory.clement@bootlin.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	linux-gpio@vger.kernel.org,
	linux-rt-devel@lists.linux.dev
Subject: [PATCH 1/2] gpio: mvebu: restore suspend-time irq masks under gc->lock
Date: Thu,  3 Dec 2026 14:58:19 -0800
Message-ID: <20261203225820.83277-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203225820.83277-1-rosenp@gmail.com>
References: <20261203225820.83277-1-rosenp@gmail.com>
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
index 6c2bcc5d749c..c202b946f595 100644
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

