Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797054392;
	b=GlfrM59iFBO+n/uIQFP3vKzrUVAJl1g4CV9WtEuEhdkAsPnuuNWpUfqkk2f7rtafyYDR
	 COR0NUBR4hQptxmxtfmyG2mD+K+KX+Fs47wH2/WsNkmnz1BWlapUpr0+PfbOnefFbQWba
	 ymW+fN0hw1R3MKFyUcHw8NOkgfShMjvruzphYxXKt0zBezkMp4xCNXBDVMcJhpB7eij3+
	 Eaw2jHkHiCIgcVeeoX3SQmR9qlV7UWKD9WUF5kq5H2FrST2vNT6ouaGFFXspZnz+SSIRW
	 N+M0o5FNHKaUWMe3a/6afUVfuIZkc3lXRgekylmL4dTtculgbteF7cx3uGRhYLdAP9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797054392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PnpgMnMtZVQuR8RYQIv9AFIWWNKXgeo1Tv2PGDTVt1Q=;
	b=cFHWY8sRZPATJhNy92ZxXbfZgsmmhe1I5+efyhvtuoW60vWsPTZgKr0hVPSlSC9ZiX1h
	 Agior2ld/aRv7IleLLZqRnoDbOYThQKsEXn/O00lO7a4tqEHEMT77R2BJHFXT+oDhgvqv
	 n2wIrjfhNX2wKWR3wpXXJBxU65dU7WwT4Xo0RJBUVBQWN1Yj+rvVQBERifpCG5sYOo5HN
	 W1hvKINwjHR9vI9ETTXvMqTPd8TXY6QNbSGdb+tzAkYyvg3ohF7OTJta4WcDgsZwOZOaF
	 iBw8Fc81QhJsmnaMR/7B1Cbg1QS0VkOtjIcdxkhHOMwofGx5rfyUiUL3NScrBgwRY4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GT+ek7at;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAABD606A327
	for <linux-rt-devel@lists.linux.dev>; Sat, 12 Dec 2026 05:46:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAABD606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GT+ek7at
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b4021b572dso1063819a91.2
        for <linux-rt-devel@lists.linux.dev>; Fri, 11 Dec 2026 21:46:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797054391; x=1797659191; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PnpgMnMtZVQuR8RYQIv9AFIWWNKXgeo1Tv2PGDTVt1Q=;
        b=GT+ek7at++xRHesq71AHY5DPppx7YIzQqUhyozd13nmhU2b3Jba+S6XHY6RGLzmnDc
         fHjVaqSik94e1XVLnSSQ8DQdiYKnhD7Yn+0Yn3sAJPEP8YkH8DLGTWkFaETFwJkXqlH4
         pqVCpMw0AOdL7EWeRl5RopLUCcTL06nW8nFa4gEI1P/YDs8SPTfbiyS5KUlvgDJG9iD/
         XY7XmZ6XA5IV5LfFrQQAVrgZMYlf/cd2tAedwmz6ktJU9lwvHB63qEnSfAck9uII7vx4
         6paXfGVBEiEoY7cw+v8nwA+AtritGZy173onURPYktqBEL9G4lOW6KdcgBM8av111SxQ
         vI0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797054391; x=1797659191;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PnpgMnMtZVQuR8RYQIv9AFIWWNKXgeo1Tv2PGDTVt1Q=;
        b=jGEbl0FvDpA+Nn3/Iy5Rbn1Q5zwCbtDIuos6yPJNClLjo7fiqS6ECPkfwyfUe/zLxo
         BGCC3GYJwBm3vCUpkOz23ExLJcZ7ZLznc/9paHUMmEudxnZ9fBWee90edjK0yMrUyqEL
         n4pArPyeGabTWjDKhbDh6Xa2apwjM7fDOXNH/hFZ5MdUvssT9wWr1vJMV2iwsGtP6dJs
         surN6wR9Bfc02jFVzsAuNt9nE4cw0Tje93TWsAAwejUrgTeXcAnONutQL2kAN5jwELjA
         jRx1Ejj8YHD2NpJdCsWg/gX0NJYamgbcjHpPx9NzLVXEoeFlDhtfvqzTnWz4tQVIN3gd
         ZoRQ==
X-Forwarded-Encrypted: i=1; AL+hErGNw2U3NC/LYnuv3Y93ayRLBVEcEzcYsE1tc/xPDUUSKz474D0iov9e8YuXNgkTO78phMk8I4/aaj2IEJ6S3Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uGincjtMapt8w9hsFfFO28Mejz1VU6yfrt91oHe/SspF0yPzL42
	IszRYOJ8DEvSc02+NlFncZS/bhq5UgVSsnabkD1wE9DDn+ZmreHtTWae
X-Gm-Gg: AZFdTZdlpXiSYwTyVOdZGyy+/g5WsxkQKvRMlpuLrGrLSGCzvkxQJ7FCNuRoKprbSZx
	Au9rpbEgN7C4+xZTup7Tn7lYsOqpuDgf+nwS/beExsdMgyTB9iR8NEZClzToufMrizWtza+4M1u
	xuhBN41M/00K96yXJepacQ+LM3ax2N7uWCohBNUVJbs2hBZEqhJ4Ge1DY1zIrlFsW4Qbj8OusFK
	WfR75GaqYla5OxnlYWbtO1GkWSLHszGv+0v2+X0dAgeKJ5pHeY+2pcn+lxlRYq0Rb/FHmndJnO6
	JGyUCpwD7QEfm+s5wGam9I+GXghYyG9S9wCpWohJlteSU7kw6jfqFxYoA69wBlz21ZMFpNmpqC6
	iKpG69kvzozKM74cGH/Xc8/zjYqzJuFGie8fYZ87zoAEbwAGD9aHXgTPClH7v1N8TGR4StwlDoO
	UkdyoJoXQ86Fk4OJw5FYplCP1IIURH56iZr43YBbvSY3Zc7Yc+oDjkAcK8kyfkZxAz0pGNw3U7e
	2dGf6Fw6gf1+2sHwBs284lmpT5SIylJHWq7ZeVJGAdZUMatcjZqa5sZTof8dya2sVV98FKt9qnI
	mRNg6nnXlxI0In2XK3q8719U4VpOtv45xE7kK3l7MAEgHqn9bKXtd81q/v+seQthsQBCEytOCFW
	ZDWdcXRbL5R/12n5aGadJLw==
X-Received: by 2002:a17:90b:4a06:b0:3b8:bab0:86da with SMTP id 98e67ed59e1d1-3b8e03ed7bdmr705055a91.8.1797054391125;
        Fri, 11 Dec 2026 21:46:31 -0800 (PST)
Received: from shan-YTG-XXX.. (ec2-16-163-163-222.ap-east-1.compute.amazonaws.com. [16.163.163.222])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b927fbd8sm4488843a91.1.2026.12.11.21.46.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 21:46:30 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Steen Hegelund <Steen.Hegelund@microchip.com>,
	Daniel Machon <daniel.machon@microchip.com>,
	UNGLinuxDriver@microchip.com,
	Linus Walleij <linusw@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-rt-devel@lists.linux.dev,
	Colin Foster <colin.foster@in-advantage.com>,
	Michael Walle <michael@walle.cc>,
	baijiaju1990@gmail.com
Subject: [PATCH] pinctrl: microchip-sgpio: Use raw locking for IRQ context
Date: Sat, 12 Dec 2026 13:46:21 +0800
Message-ID: <20261212054622.22107-1-shanshanzhang711@gmail.com>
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

The SGPIO IRQ chip callbacks run in genirq atomic context, and the
chained parent handler runs in hardirq context.  sgpio_readl(),
sgpio_writel() and sgpio_clrsetbits() access the MMIO regmap from those
paths.

On PREEMPT_RT the default regmap spinlock_t is sleeping, so set
.use_raw_spinlock to use a raw spinlock instead.  The MMIO bus uses
fast I/O and the protected sections only perform short register
accesses.

Also convert priv->lock to a raw spinlock; microchip_sgpio_irq_settype()
holds it across the IRQ register updates in atomic context.

Fixes: 2afbbab45c26 ("pinctrl: microchip-sgpio: update to support regmap")
Fixes: 7996c5f5ec7a ("pinctrl: microchip-sgpio: lock RMW access")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
 drivers/pinctrl/pinctrl-microchip-sgpio.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-microchip-sgpio.c b/drivers/pinctrl/pinctrl-microchip-sgpio.c
index 7ffc34240dc5..9ef409ecb3a1 100644
--- a/drivers/pinctrl/pinctrl-microchip-sgpio.c
+++ b/drivers/pinctrl/pinctrl-microchip-sgpio.c
@@ -121,7 +121,7 @@ struct sgpio_priv {
 	u32 clock;
 	struct regmap *regs;
 	const struct sgpio_properties *properties;
-	spinlock_t lock;
+	raw_spinlock_t lock;
 	/* protects the config register and single shot mode */
 	struct mutex poll_lock;
 };
@@ -647,7 +647,7 @@ static void microchip_sgpio_irq_settype(struct irq_data *data,
 
 	sgpio_pin_to_addr(bank->priv, gpio, &addr);
 
-	spin_lock_irqsave(&bank->priv->lock, flags);
+	raw_spin_lock_irqsave(&bank->priv->lock, flags);
 
 	/* Disable interrupt while changing type */
 	ena = sgpio_readl(bank->priv, REG_INT_ENABLE, addr.bit);
@@ -666,7 +666,7 @@ static void microchip_sgpio_irq_settype(struct irq_data *data,
 	/* Possibly re-enable interrupts */
 	sgpio_writel(bank->priv, ena, REG_INT_ENABLE, addr.bit);
 
-	spin_unlock_irqrestore(&bank->priv->lock, flags);
+	raw_spin_unlock_irqrestore(&bank->priv->lock, flags);
 }
 
 static void microchip_sgpio_irq_setreg(struct irq_data *data,
@@ -910,6 +910,7 @@ static int microchip_sgpio_probe(struct platform_device *pdev)
 		.reg_bits = 32,
 		.val_bits = 32,
 		.reg_stride = 4,
+		.use_raw_spinlock = true,
 	};
 
 	priv = devm_kzalloc_obj(dev, *priv);
@@ -917,7 +918,7 @@ static int microchip_sgpio_probe(struct platform_device *pdev)
 		return -ENOMEM;
 
 	priv->dev = dev;
-	spin_lock_init(&priv->lock);
+	raw_spin_lock_init(&priv->lock);
 	mutex_init(&priv->poll_lock);
 
 	reset = devm_reset_control_get_optional_shared(&pdev->dev, "switch");
-- 
2.43.0

