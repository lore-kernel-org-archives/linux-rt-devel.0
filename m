Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065513;
	b=WM8u2vr6vFCod0qU45gULkAwcUkLdancaNE1WsHQZfSLf5eR0J0smFKQL1NeZ3jgrmPm
	 j7x7eSo2qGU7ucTqlZZVofX6yEoghrjK0pMb+ovfqM4ABPnDIZIn59o+3sTROM5uvvitp
	 XSDmOxL33KrfM/Z+OPUZSuyqyxe4DwrcqsMk2DJtXYnViNxgvue1MGyMfNNx1PFYe4q1u
	 bu1s0lILFwn0TSgs6QhvP8SwQ+6TfZF3tuiiuk380bWrJE96yv4wI+/eRIXSG8C5xfq2l
	 QRKlqskqfcgfeONRdGbaoYD/RJ/G4inyY10D5vFzAEu5GpvxryCrgee6Uo3K/b891bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+d/ZWBb9RECxf7EiQwgAtW73kH/b2v1iRe6jgt7v3hU=;
	b=i/6sjxsAWk/EK0U7YnSJF0XUfxbcDGQZsU++0o6ZdJzKXP/aCHVpY4uyhW68klSoXDAh
	 lVLFJVPx54lfoXVBqFmKnorIGd0VGgGNAmB4HV1xaLemIRXI2skErW4c45GkeU5Ap3xi2
	 sNKd0CceMyJVyPleaJhG+4WhcXKI4UE2rcetdGGMf9r1cumIbfzVgOHhQDbIHQIwvJU1U
	 lT0dCI60RgUgYP3xFsRBiD+sHfabje2wFRL8llsDQ77bTOdK0PoTdy+QNK8IwIHkrMpqC
	 SWiIOS44f9ddYN/k1rqxL6U9MdjH++/W18FMcjXI94dN//bpqY2oYlvwktH3zU8ot9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mc+N15vJ;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F22AD606A32F
	for <linux-rt-devel@lists.linux.dev>; Sat, 12 Dec 2026 08:51:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F22AD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mc+N15vJ
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f0621eec70so16511205ad.2
        for <linux-rt-devel@lists.linux.dev>; Sat, 12 Dec 2026 00:51:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797065512; x=1797670312; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+d/ZWBb9RECxf7EiQwgAtW73kH/b2v1iRe6jgt7v3hU=;
        b=mc+N15vJTjV1FNgJ9Lmr5K/QAuaHXYFnye19WpBd/gFOJUCOfrt4uzDGxIL0DQ5iT2
         1JChrepVIei3xksXAEfzrBCYdEczP7qGXCTWXAypo5YDvqujCpn2cEPy7LaD6csnrDTE
         aTtEcdrC5iTrud/9nrYle+33HZfMZLWgMNd86RY4H8sxygmxm0hB8UPRoR6fAk1DkfNe
         0MWlVP9i51IuWq8xLsscDA26ac24MWvbmdKQq2e4X43AKpnitbxUgA3CUaE34KfYpvpd
         u0PBZzItmIBqe11lI98f7q4z630spjzasEH7Sd4cuqY766k7ujFWyEUKSEpLzHeUiFK1
         eWTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797065512; x=1797670312;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+d/ZWBb9RECxf7EiQwgAtW73kH/b2v1iRe6jgt7v3hU=;
        b=D9vx61NNa8mfqQLAjA/PuSkCvx5/R4GNSPq7S5KMcCm8jvzDw01/6m7hGUWzezilmb
         6OP5368VwlpBxxPBxowoFqIxu/tmaImiQc8h9ygZ60SN0t3IJvWspogn0ZfQ0ALoKltA
         6fDj+bRzHFUDosrfwTpE761Ws3szcdtVGv+BK1SFyviasMWlkmhwEl33vKsPmcJBnurF
         UaqBu8ib4dJ/Jt10J7dffE2umP7/wGJ/YK4N6uANe5QVMRON2CAQN8KjCWlG7zTbFoA4
         5Bq3ZNd7v5gRPT4CVTOUBpjyeIS8xFArva64ODhXNrFkG3P+gjEM/1wMvvm/RXCSa2kM
         OZRw==
X-Forwarded-Encrypted: i=1; AL+hErGFVyf7DEbQfcaNhELalJkOHBruKZ/eqBlEQ7LmlVorxDvKFrq+HolTyUuTao39x4T7AAxs+kIosKFZ4tifmg==@lists.linux.dev
X-Gm-Message-State: AB4q+uE7xTnfDR+zzl/SKIOT8jFyJZ0kEqiibV9HP1fad40r5VbZhQE5
	5IrO4bCEUDwYZUChb7AqxlvK7i39jw+HwoD6nVAtIIXg8284zCQAy5qn
X-Gm-Gg: AZFdTZcmor68Tk1p8MPbWA9+4H9XhWoeCdreG8Sh7JIIA5AzLYyERNOFoLMfgMRIWM+
	O7OWmfEzdgL3oB4XQwzQFbisWfI96Lv2Y/nw1BQQCdnUzioLb0Brb+k4ndS6iTG+NaHZtHlVOA4
	GDtA1f6LT+VxnBxuLl43SuDPw7hMBN/qvIAOkdn5WVed+rxGi/PW8MuBoqHR4x8vi+Rt0a3VN2L
	tUZgcr6dGgqEgkkNLJD6REM1hbcdeg85szUk1zx8BagWgBq5aVsWbv4466bULvWz9tR//+L1Kzi
	EKxs9fes/Yj46ZrqlNTk3nnWJ4/IkNqxj23ZSf0Z1uI/26zkWzZxhPupsM0e5TVlx9AFIWAELL+
	m8sJdZHKBCwCA6/EN4H7m2a/0UHhSRvHNnMRN2kZoafuD73KrhJZb9nrdlGXoh56O9P/3IhibKA
	o79mY+zFeDfHeR1o2MeuADW02O6swH4kUY23VIiGDB7ysho1x1/rTSTYL5NaNTr8E01clahxIew
	Cf62385CYB2M0Ibdapl1ryRU/WrsX16Kzz+tPsKwwR7/KKaX4nehvIgbFgBwvBR1pHxHUEf4rWG
	nf9LoBwlEMC1r2MDuy3VgHvDHE4DKuUHQ0UEUgQ1vA==
X-Received: by 2002:a17:902:f78e:b0:2e2:c283:354f with SMTP id d9443c01a7336-2f49f545f4fmr10706275ad.28.1797065512344;
        Sat, 12 Dec 2026 00:51:52 -0800 (PST)
Received: from shan-YTG-XXX.. ([23.151.104.235])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4ad4943ffsm1806125ad.6.2026.12.12.00.51.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 00:51:52 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-kernel@vger.kernel.org
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-rt-devel@lists.linux.dev,
	mfd@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH 3/3] misc: hi6421v600-irq: Use regmap update bits
Date: Sat, 12 Dec 2026 16:51:18 +0800
Message-ID: <20261212085118.67875-4-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212085118.67875-1-shanshanzhang711@gmail.com>
References: <20261212085118.67875-1-shanshanzhang711@gmail.com>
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

The mask and unmask callbacks are irq_chip operations and run with the
genirq interrupt descriptor raw spinlock held.  They previously acquired
a private sleeping spinlock and then accessed the parent regmap, whose
SPMI transfer path also takes sleeping locks on PREEMPT_RT.

Serialize the read-modify-write with the regmap lock instead of the
redundant private driver lock by using regmap_update_bits().  Together
with raw locking in the parent regmap and SPMI controller, this keeps
the IRQ-chip path atomic-safe.

Fixes: bb3b6552a5b0 ("staging: hikey9xx: split hi6421v600 irq into a separate driver")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
 drivers/misc/hi6421v600-irq.c | 32 ++++----------------------------
 1 file changed, 4 insertions(+), 28 deletions(-)

diff --git a/drivers/misc/hi6421v600-irq.c b/drivers/misc/hi6421v600-irq.c
index 7d2eb7ed7698..9cb69b83a344 100644
--- a/drivers/misc/hi6421v600-irq.c
+++ b/drivers/misc/hi6421v600-irq.c
@@ -22,9 +22,6 @@ struct hi6421v600_irq {
 	int			irq;
 	unsigned int		*irqs;
 	struct regmap		*regmap;
-
-	/* Protect IRQ mask changes */
-	spinlock_t		lock;
 };
 
 enum hi6421v600_irq_list {
@@ -135,36 +132,17 @@ static irqreturn_t hi6421v600_irq_handler(int irq, void *__priv)
 static void hi6421v600_irq_mask(struct irq_data *d)
 {
 	struct hi6421v600_irq *priv = irq_data_get_irq_chip_data(d);
-	unsigned long flags;
-	unsigned int data;
-	u32 offset;
-
-	offset = HISI_IRQ_MASK_REG(d);
-
-	spin_lock_irqsave(&priv->lock, flags);
-
-	regmap_read(priv->regmap, offset, &data);
-	data |= HISI_IRQ_MASK_BIT(d);
-	regmap_write(priv->regmap, offset, data);
 
-	spin_unlock_irqrestore(&priv->lock, flags);
+	regmap_update_bits(priv->regmap, HISI_IRQ_MASK_REG(d),
+			   HISI_IRQ_MASK_BIT(d), HISI_IRQ_MASK_BIT(d));
 }
 
 static void hi6421v600_irq_unmask(struct irq_data *d)
 {
 	struct hi6421v600_irq *priv = irq_data_get_irq_chip_data(d);
-	u32 data, offset;
-	unsigned long flags;
 
-	offset = HISI_IRQ_MASK_REG(d);
-
-	spin_lock_irqsave(&priv->lock, flags);
-
-	regmap_read(priv->regmap, offset, &data);
-	data &= ~HISI_IRQ_MASK_BIT(d);
-	regmap_write(priv->regmap, offset, data);
-
-	spin_unlock_irqrestore(&priv->lock, flags);
+	regmap_update_bits(priv->regmap, HISI_IRQ_MASK_REG(d),
+			   HISI_IRQ_MASK_BIT(d), 0);
 }
 
 static struct irq_chip hi6421v600_pmu_irqchip = {
@@ -237,8 +215,6 @@ static int hi6421v600_irq_probe(struct platform_device *pdev)
 	priv->dev = dev;
 	priv->regmap = regmap;
 
-	spin_lock_init(&priv->lock);
-
 	pmic_pdev = container_of(pmic_dev, struct platform_device, dev);
 
 	priv->irq = platform_get_irq(pmic_pdev, 0);
-- 
2.43.0

