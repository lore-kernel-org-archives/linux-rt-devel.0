Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996221;
	b=HqlfFr1k7Ph9BBfzx+exQlIDxfFZVT4K3oStnx6wuHqBtYPD5iOAdlZ4da2gWAAMZFWJ
	 rwZx2JkkABfGATDr1Zr+VYUdDfGgcIzuTjTe711o7kmMYAidCy1xjcfU7HaVZb50CtKAL
	 nE5Kz8xy+7MMMIjyehatKThnpw0xozzsKmiSIjGbB6D0D6cPKk600WuYIWZtDhSaJhkHt
	 DQDJgYuVi7BLXV481/EpgLmKP/V0aaWLVslPRp8EMGws3SOTMK02EbkMkrhTBNwmgiBfC
	 AKhxDAIHT1UMMlOthsqPXP9RuFpcOCMmulIE3y+eXKhmQa9i6HWT3B49dAFQvo2amzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yCjvGjCh6seYEN0K3ftXlZ0g9avYJaZcqneTijwW2+4=;
	b=DAeJqtifuoZT3OOuaugRSJUPyDXXD5MJXrwwmckmAGYwUt0SZl5BLnsVEERULeU+FM79
	 m7AS9IXqZRalPo3V9jrx9cUhsA3L7LCp8ZBpEIhGRfPQGEVoHR5XS3Y7XNDhUTatdMb/6
	 s99h+5uhufYe+1cp+dIZ80nMaZ0oSPFmjy8FgoaU1zAW8+9nlBYuzxTlloTx4deeJAlC2
	 xKexDB3Xqtd3E4udn2dyzLry8hPrWnvffOuIhXEI+BIperZu58z1UCE/hVabz6ZcCvOpR
	 8LP7i4QWayDI/2imNanzfeXgOupuZkzYUktoOJOB6kEGH4SPNJmglcytoIVw8RdlpAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RPMKeoEl;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF446606A31A
	for <linux-rt-devel@lists.linux.dev>; Wed, 23 Dec 2026 03:23:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF446606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RPMKeoEl
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4efee1d20d1so739189f8f.2
        for <linux-rt-devel@lists.linux.dev>; Tue, 22 Dec 2026 19:23:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797996219; x=1798601019; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yCjvGjCh6seYEN0K3ftXlZ0g9avYJaZcqneTijwW2+4=;
        b=RPMKeoEl1eZUE00fyfuksWvN+dyI4gwClW38VyZ4/d9inKkoBF5AN+g49W5mGTLYGC
         SwzHOKhmI9yADF/4zp44Zx/jywaM21dogwx4ERArkZ+KT1AY81LGDM2wgyc62GZRgfWP
         0jQNCBcwoCkRLDCI9iuML85g2HdIVh1g1OHmIcrqZNXg+6tULGEqNdcfz7Q3CP4N13Qg
         ZKPIN6hxDnFWMM0fkvv0nm3y/EexfXz7f8NlBPKaRRFhVRRlpkv7pgnRuM6zs9fD9Kdn
         /RWyPYFsM8cGtCMGriP7e6KfJ93dW4JtHaUiMmfzlJn8fseqxPo0z3YWACKWicr8QjW1
         vmog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797996219; x=1798601019;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yCjvGjCh6seYEN0K3ftXlZ0g9avYJaZcqneTijwW2+4=;
        b=wJ1ncdlEHWxuqsttAvwln7XW1atu9d8QbfyB06eXRsfEyK+2GNZ7GtXA+xVPmcluuc
         tUt3jhgav2oDmkA56YF0S9dHoTjnD8QBgGwsaqm+9926XJiER3xR5yQUhMyHe97dHowh
         +lSDoIQJWGKbWKe2qJMVXs8DN0JROsmc4Jnl/sKw2qkKrD/P3HJAGcdHfXeiy4sDWA96
         07TPdOdl7IPEEre/E9L57f3P15BOB3K5SWe5yRVjzrzpqPwCTxbEWP1cxbIlzggR+GGp
         HimgF0vtIB6yBWmKpTKAUbPaWwfJYhAUgelFlLQjCXiK3Ju2JXB2BTDWmG18w/vZdCUE
         0MAg==
X-Forwarded-Encrypted: i=1; AL+hErEZAEGBb2tx+7LnLjhBV/B8dXJtjuG3h0Ch5mXc6wZ4HIy6ypi7WYN+WieaQlzeqNTLgT+SISVzC+jN3f/93w==@lists.linux.dev
X-Gm-Message-State: AB4q+uFHkpAcWuq1lq2v0/ZorjLVMDXY1vnFTXPkwfqH/0cDAu8pR8r/
	kDG3lnEiP7a15L5dZdgio2hmHY3qmO/Xw/HH+Wl/RNbQzmARKvT3fXK3
X-Gm-Gg: AZFdTZcXY0IX8ct9rJDVq/6Qs2F4Hs78ZMj3s02hX/XyynmzkLbJVsgNh3as+Qq1qCa
	64fAWTJfV9wsRKOL0GfPCIbCbYD3+++e+HmGTVXOwUYqmZIIIIz+kOn23dkUYmpbhCzHoZIvX0x
	yGVFoTY2M0o7SRrc1WfIYJy8sP5K3JAs9EQoSjD4lEQj68LX3IaaKAg/UtXSck3+6b44NkqUQNQ
	dGyDQ4Vbt61Eighp3oFXlIJ3z3kBMKx8nGztq0e1lWgwfn8Hiz4fEyYU2cosJ/UYbFPd/+Q0/4p
	2/FGjQOy96V8/dEl053Kfv7Y3PI+eqHwAAocDAtJi7uu0/LrpLsTJVyie7TRoPbKWTzqZs6GbYH
	h6S+Pf5kz1jjdqptXkHaeMoHb6fR3K+R6dy1X5fYXzLmkeh5VvL3I0P0DG7372KUDY1Rm0l7cRP
	UNxv1FNBZqrnrss/1drl2HBCWmDWeUpy5FHMyNaCUC7uFcy6kmrUd3iZaZdat7Kbum4aumbAPuV
	Df8UdFqr6eG6CErICg8rkJ44KK4nEgYTiLx/hBuSOG9ob/UXbqqmGInIKea7UfGwXbD5+txvZGq
	EUFtjIIn1As8cny1tfso+/igiAU1FxfRcL/GB5VJXCS8O7ICKCTI6V6nGRhR
X-Received: by 2002:a05:6000:1887:b0:4eb:d1b:e52a with SMTP id ffacd0b85a97d-4effb7972admr7617501f8f.6.1797996219172;
        Tue, 22 Dec 2026 19:23:39 -0800 (PST)
Received: from shan-YTG-XXX.. ([191.40.27.22])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1413a3713sm1330037f8f.11.2026.12.22.19.23.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:23:38 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: ulfh@kernel.org
Cc: neil.armstrong@linaro.org,
	khilman@baylibre.com,
	jbrunet@baylibre.com,
	martin.blumenstingl@googlemail.com,
	carlo@endlessm.com,
	bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	linux-mmc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com,
	ShanShanZhang <shanshanzhang711@gmail.com>
Subject: [PATCH v3 2/2] mmc: meson-mx-sdio: Handle command IRQs in the IRQ thread
Date: Wed, 23 Dec 2026 11:23:07 +0800
Message-ID: <45cc385e0f4acb0495ead182cdf197e64780acda.1797996154.git.shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797996154.git.shanshanzhang711@gmail.com>
References: <cover.1797996154.git.shanshanzhang711@gmail.com>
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

The primary IRQ handler takes irq_lock and accesses an MMIO
regmap protected by its own lock. Both are spinlock_t locks,
which can sleep on PREEMPT_RT. Since the driver requests
IRQF_ONESHOT, the IRQ core does not force-thread this primary
handler on PREEMPT_RT, and those accesses remain in hard IRQ
context.

Use the default primary handler to wake the IRQ thread and keep
IRQF_ONESHOT. Move status reads, response reads and interrupt
acknowledgment into the IRQ thread, removing the command handoff
between handlers. The IRQ thread still reads the response before
acknowledging the interrupt and synchronizes with the timer
before starting the next command.

Found by static analysis. No runtime trace is available.

Fixes: ed80a13bb4c4 ("mmc: meson-mx-sdio: Add a driver for the Amlogic Meson8 and Meson8b SoCs")
Fixes: 59472e8c2943 ("mmc: meson-mx-sdio: Switch to regmap for register access")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
 drivers/mmc/host/meson-mx-sdio.c | 29 ++++++-----------------------
 1 file changed, 6 insertions(+), 23 deletions(-)

diff --git a/drivers/mmc/host/meson-mx-sdio.c b/drivers/mmc/host/meson-mx-sdio.c
index 1ee0d28db100..83ae13106092 100644
--- a/drivers/mmc/host/meson-mx-sdio.c
+++ b/drivers/mmc/host/meson-mx-sdio.c
@@ -119,7 +119,6 @@ struct meson_mx_mmc_host {
 
 	struct mmc_request		*mrq;
 	struct mmc_command		*cmd;
-	struct mmc_command		*irq_cmd;
 	int				error;
 };
 
@@ -401,38 +400,23 @@ static void meson_mx_mmc_process_cmd_irq(struct meson_mx_mmc_host *host,
 static irqreturn_t meson_mx_mmc_irq(int irq, void *data)
 {
 	struct meson_mx_mmc_host *host = data;
-	struct mmc_command *cmd = NULL;
+	struct mmc_command *cmd = NULL, *next_cmd;
+	unsigned long flags;
 	u32 irqs, send;
 
-	spin_lock(&host->irq_lock);
+	spin_lock_irqsave(&host->irq_lock, flags);
 
 	regmap_read(host->regmap, MESON_MX_SDIO_IRQS, &irqs);
 	regmap_read(host->regmap, MESON_MX_SDIO_SEND, &send);
 
 	if (irqs & MESON_MX_SDIO_IRQS_CMD_INT) {
 		cmd = meson_mx_mmc_take_cmd(host);
-		if (cmd) {
+		if (cmd)
 			meson_mx_mmc_process_cmd_irq(host, cmd, irqs, send);
-			host->irq_cmd = cmd;
-		}
 	}
 
 	/* ACK pending interrupts even for a duplicate command interrupt. */
 	regmap_write(host->regmap, MESON_MX_SDIO_IRQS, irqs);
-	spin_unlock(&host->irq_lock);
-
-	return cmd ? IRQ_WAKE_THREAD : IRQ_HANDLED;
-}
-
-static irqreturn_t meson_mx_mmc_irq_thread(int irq, void *data)
-{
-	struct meson_mx_mmc_host *host = data;
-	struct mmc_command *cmd, *next_cmd;
-	unsigned long flags;
-
-	spin_lock_irqsave(&host->irq_lock, flags);
-	cmd = host->irq_cmd;
-	host->irq_cmd = NULL;
 	spin_unlock_irqrestore(&host->irq_lock, flags);
 
 	if (!cmd)
@@ -681,9 +665,8 @@ static int meson_mx_mmc_probe(struct platform_device *pdev)
 		goto error_unregister_slot_pdev;
 	}
 
-	ret = devm_request_threaded_irq(host->controller_dev, irq,
-					meson_mx_mmc_irq,
-					meson_mx_mmc_irq_thread, IRQF_ONESHOT,
+	ret = devm_request_threaded_irq(host->controller_dev, irq, NULL,
+					meson_mx_mmc_irq, IRQF_ONESHOT,
 					NULL, host);
 	if (ret)
 		goto error_unregister_slot_pdev;
-- 
2.43.0

