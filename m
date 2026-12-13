Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797152741;
	b=U1EQAMC1KpiGLYe8MKQiqBT+6DLNTul+nNRGp/U1ML4HBIE03wUr5mbfRNSBPIMm8UbB
	 6/tWjPk/I/Nsiou5HfGQRdA1JDkJenY+9zSVm2DIjkELdC0sUJvpO/MnP3NsIJPLuIpuE
	 1RCOGQEqyANgIJr8OPj0sUpVhGG7hTxAKjmXT+3Cmu/vkzYxVQdN3sAcD+2DrKcZaseBG
	 iIKItYiAH8on0KglA4ioYDt10BZUbwpBeOfagJ+vjpKuQVqx2sYNgsqVUrnzqcct0bDeC
	 tlwDlpveCJDC3kCPT7hOhYXZbNh32P3kV7r2hOqbJrE2uq+9Set/EnRjLGa1fQBE+6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797152741;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hFGaryj/8DMo4qVJ3ojlzndLBMGjqFPpHGFCIpu/geE=;
	b=dDbR1IiXvO2ZFUtbPO0muPP+fxPi/jrYm/ci+GDhP5FxX2haDgCAZkz4oQaVUCMXyzE8
	 DAju1zyWQTBVOm9dMrYqpi4O3uZrcBfaq5jUDS1HIsITl9xQTrlNtr1BQ9pZIhrcDArTC
	 zXJaupnoqBNq+Cp+wyHkzWSl/HU/TrCjeSlzokyRDamj3++sQ4tdzcbvKi+0at3unCyjy
	 aa24DEfiVILgRv/1vneLd1jKC66QY9tPJzmNX+jNEFXp/azP+GgFyzHEDj0/L4ogqGwqP
	 iR8sD97NB/opLOG/Ps0po9xWkHTNIDj99Dv6PIZdW2Yzbc9dVLWuXc7MBVN/jUqEqFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eMO5AIjV;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B54B6606A31D
	for <linux-rt-devel@lists.linux.dev>; Sun, 13 Dec 2026 09:05:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B54B6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eMO5AIjV
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f045b921caso13777125ad.3
        for <linux-rt-devel@lists.linux.dev>; Sun, 13 Dec 2026 01:05:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797152740; x=1797757540; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hFGaryj/8DMo4qVJ3ojlzndLBMGjqFPpHGFCIpu/geE=;
        b=eMO5AIjVav2Ec1WL9RFvdMLZbXH0hnGBvVJ43M7cam/SsoYRJEjZEyYrRhNKwJdjEM
         gjLDSu8OJFR5T8Gf5IuefDKLyCQ8mLc4tnseisIHBm4LKoyyqq1Cfb3dmMOThN5Eh1Lu
         U8z0bJyUdbSb2oHjhYdIxQ9rFkJncqAzYx00NwP2CEmEI8Fptu3vYt4clnWAOIIq5FRu
         sm0pS1dx6Nkt3VTCVXtEVUwWDByOiAb+9cRWkAo9EonES3dyWf+k6wReUXoIynsKfH6k
         Mna1BObQc4A550KY8nwHePKLe8uk9PxSud2+rFePrWuTWAzhQSQ706b/rLwv9nI0VJx/
         JODQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797152740; x=1797757540;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hFGaryj/8DMo4qVJ3ojlzndLBMGjqFPpHGFCIpu/geE=;
        b=E//1kWs8SAagJnysblswxPHvq5qXmz0jk03gD8M0iXIk/XtwTv9CKE9nQ4peM5zw8c
         dzt1GTC0mEI1ztoXJyFSsAC+CbQ97qgftanoB937q8EmR7BJstTzDKk5i0JtXtuSDuhm
         Ay9gXMOXlFFMlnqEuEb5ftugD1tLrwTvxiWChunulF/BejHawbNdLFMLN6/xWllx31NA
         pYYCm5GGQG87eJNOJ+OM62ak8w7TufuDcJwpMI+LGIOCEbfaRMc5RsKN3/JxNcR6fYbu
         xeZSDP1iGtAGN5HCyZXBsoVzNFGnAlHf4Tv6EuCjizcn13LQtckH4TE1ZTsdCaPG4/+/
         pKVw==
X-Forwarded-Encrypted: i=1; AL+hErEbTwut3r6IUceiYavbMQPk5ePWJ1tGWAwqFelxIX28MjcYRfF0CdOQrtbeBpnA9u9fY6yAv1rVnCM4f66G/w==@lists.linux.dev
X-Gm-Message-State: AB4q+uERkjcg0D4mUIvT4zn8+459LlZIX7bnlTMdI0kFRgwzTaUAtvDi
	WcrhNg9V9CJbfRbsihyWbcJJFx7FlCeMOw/p2zWOWyn8DovgiQIt2LGfAhHksXozxDQRFP4zd6A
	=
X-Gm-Gg: AZFdTZes1YYYlBZgFkzHm0R8nigSSAOSNs0Hn3JwFNP4Pz/o2kgomC0lyTyXdvb/EoN
	eYIRS8fcvqCpFSuO8hkHNLzPG3xpAwoWT1s0dA5zwveqN1Sf1royTLpeoYtcZ9NWTOKsSwxjham
	1SoY4sNO1dkISdaj1LxJQxSj9syswc06cDO+Yi1U/0Eg5Pqa/AzCu3W4FXMO/Rra4lckGvbp+8M
	6FjeoIlrIFn/9a+MgB9GXb2/vsuze66m1/Chl2S4P6+lhS9p6vaCExy++LrPOms/wSqpZDqvLUS
	zVnernlnj12uvF9iSYDeP3Yk/p3+MrnGk2Hf3suS3GfMdB/2M9927SJH57C93Bn9lnrG78MjxTo
	xf9snsF1rAnFBV/ByDAkdutZ196gAZIlccucDuOUGDXPIWe0yOXn2XOQjcwhsm1E5k4lxK4D/1C
	AVsTtp1z778tDT19KBuYyWVjMV11o7Gr3bSL/BPyNzcBIN62Ava8rRAEkrTeeeCt5yDp0RbMM6L
	MDalX6qnM//4dittHJDWbtB7J9h3jXxSWLhwNgqwFNgzwMXcrt7wumNWAf8kyyV+2fJ0ZX/+GuF
	xIwdfRqYjSIpEfJ2PNZyZyZ1mxIuw7ngpwSTG5bG
X-Received: by 2002:a17:903:196d:b0:2e9:3ec9:5ad7 with SMTP id d9443c01a7336-2f4a92d6975mr24798765ad.39.1797152739997;
        Sun, 13 Dec 2026 01:05:39 -0800 (PST)
Received: from shan-YTG-XXX.. ([64.118.131.27])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3079f6esm15604385ad.24.2026.12.13.01.05.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 01:05:39 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Thomas Gleixner <tglx@kernel.org>,
	Marc Zyngier <maz@kernel.org>,
	Kunihiko Hayashi <hayashi.kunihiko@socionext.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: Radu Rendec <radu@rendec.net>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Rob Herring <robh@kernel.org>,
	Masahiro Yamada <yamada.masahiro@socionext.com>,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH] irqchip/uniphier-aidet: Use raw spinlock for register update
Date: Sun, 13 Dec 2026 17:05:20 +0800
Message-ID: <20261213090520.163639-1-shanshanzhang711@gmail.com>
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

The AIDET interrupt chip implements .irq_set_type(). The callback is
reached from irq_set_irq_type() via __irq_set_trigger(), or from
__setup_irq() while configuring IRQF_TRIGGER_* flags. In both cases the
IRQ core holds the raw desc->lock while calling the chip callback.

uniphier_aidet_irq_set_type() -> uniphier_aidet_detconf_update() ->
uniphier_aidet_reg_update() then acquires priv->lock with
spin_lock_irqsave(). On PREEMPT_RT, spinlock_t is a sleeping lock, so
this is an invalid wait context.

Protect the DETCONF register update with a raw spinlock. The critical
section only performs relaxed MMIO accesses, so it is safe to keep it
in atomic context.

Fixes: 5ed34d3a4387 ("irqchip: Add UniPhier AIDET irqchip driver")

Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
 drivers/irqchip/irq-uniphier-aidet.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/irqchip/irq-uniphier-aidet.c b/drivers/irqchip/irq-uniphier-aidet.c
index dca3c6003539..a96221a0f23b 100644
--- a/drivers/irqchip/irq-uniphier-aidet.c
+++ b/drivers/irqchip/irq-uniphier-aidet.c
@@ -23,7 +23,7 @@
 struct uniphier_aidet_priv {
 	struct irq_domain *domain;
 	void __iomem *reg_base;
-	spinlock_t lock;
+	raw_spinlock_t lock;
 	u32 saved_vals[UNIPHIER_AIDET_NR_IRQS / 32];
 };
 
@@ -33,12 +33,12 @@ static void uniphier_aidet_reg_update(struct uniphier_aidet_priv *priv,
 	unsigned long flags;
 	u32 tmp;
 
-	spin_lock_irqsave(&priv->lock, flags);
+	raw_spin_lock_irqsave(&priv->lock, flags);
 	tmp = readl_relaxed(priv->reg_base + reg);
 	tmp &= ~mask;
 	tmp |= mask & val;
 	writel_relaxed(tmp, priv->reg_base + reg);
-	spin_unlock_irqrestore(&priv->lock, flags);
+	raw_spin_unlock_irqrestore(&priv->lock, flags);
 }
 
 static void uniphier_aidet_detconf_update(struct uniphier_aidet_priv *priv,
@@ -183,7 +183,7 @@ static int uniphier_aidet_probe(struct platform_device *pdev)
 	if (IS_ERR(priv->reg_base))
 		return PTR_ERR(priv->reg_base);
 
-	spin_lock_init(&priv->lock);
+	raw_spin_lock_init(&priv->lock);
 
 	priv->domain = irq_domain_create_hierarchy(
 					parent_domain, 0,
-- 
2.43.0

