Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996215;
	b=MR6XwGcHemHUzN62dRJXe7rB1Hs+ceX+Mg52lLv+vVtmgaUfwSnkwaaohqob/K1VuwAI
	 B5IeHejHhbHhGJ8Eb5+YxXtuS6X1sVdiPOP1Khn30x6kcYFJ839V4km9eLrK0ToKAo7ke
	 8rwyAxwoKi93h2Uxr8V1wsWkLCK4iSUhBBr5veKiOX5GfLMCgBginWziy30DlW4JLK+Pm
	 VPJ7V6W3gbXSxgcLBgM8sQC1StkERXF3MryAXKG5ymC/v3JcxiM3PkEY3wGOz48wtAA5k
	 e6bjoS0WQzcruNHYGmk68VLfjbmJ8t4tR0QTutLDW1m+eIzlNTcf/7NlulUaEhx/asg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996215;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NejvJ69xHO8njqPW5BWGLSLmB4KK2KPRItTmuGFn/R8=;
	b=d8A2XpyKO/al8cvMwQnGMZN5ySRbIeXrqnoAiJTl3wXO4830nnFyA8X4AZyG1i8BmWPT
	 ClYwP3beApwj+yzpf4wXatHwQk+c4VNEWCIkbrQfn3PpuI29XYSoQM88e7Q5WPNOxYyRr
	 UEJ+NmuLcrTWve+2dcf+HpUcerB+ct9OzoN4RdCxCW06sgQVoThpui4b2KdM5XY2D4Xcr
	 HnWocQ/55ucpW8EtbNsHtfBfjAuKDSPgzSGtHVDDuUiSQakHr2+CqiyiDlg0m2POl6roZ
	 Yvpts9ADEyTSd/Fz0COXZiDZ8sj6DV1hrtxAva9pedxumHsC71bwR+wHiIFBhkPFzyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0BiUCxMi;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64666606A31A
	for <linux-rt-devel@lists.linux.dev>; Wed, 23 Dec 2026 03:23:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64666606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0BiUCxMi
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4efee1d20d1so739176f8f.2
        for <linux-rt-devel@lists.linux.dev>; Tue, 22 Dec 2026 19:23:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797996214; x=1798601014; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NejvJ69xHO8njqPW5BWGLSLmB4KK2KPRItTmuGFn/R8=;
        b=0BiUCxMigVA5rvBHJaO7EKkSkaVF7WXTqsRjdTSIB1iNSjvQpigqB2De30VDOnvB7K
         /jXfy55DdmSYQwJX+GVPFO980kUPc2VwDzyemk0w3cg1OA+4hfUqoW8MUkO450rCkjCT
         nDQjljLP78oQxZ6C/yHdZ92vL+LUf5TYjrUayFqOcYDZG4rkcy/zQpaMMaXjfBa9qpUq
         QFyhNVOyd4ajO5u8083URc/9LYjL7NSk0jYmwGK3GCQ0naeSgmdF4fZBwRHiSFmwMrFG
         00WIiwtdX8eAcfSX/ZkcLwvxwGTBa0Cq6nmeKFBrHTCpmdrCPRH8+IbrF7IhMfvZln/p
         VReg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797996214; x=1798601014;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NejvJ69xHO8njqPW5BWGLSLmB4KK2KPRItTmuGFn/R8=;
        b=2NeOeiEtogNtMPq9izuG//seQoizVpLWq6kMHeZzWeQvBpku6EYfdrjJwDK6anSR1y
         qAK6KkEAxQMtWV+cYttGGgIfiirfx9RQqAMQ0/rGVBW+3mQJeZJA8njDCUfaF6jhGoFB
         3eUBUX8cDdh1lfF2rhDrtr9TqFAXJsxxkAmsYRBBwf9Vhgj4eJQXm75IbxoQ/vOU9rV9
         DHH9j0OR0VT65UonVyTuzHWsya7cYsdTpByB1vAqi75sTkobfRdhHrpeueZaYVgmi+B3
         aMXAmJnnU/Q0MScQzDx07Q7Wts6M6Wt8G9SThGEdBnOfJz+FmltIw138gkO35iVWn3aK
         ChaA==
X-Forwarded-Encrypted: i=1; AL+hErGIjSpegTWeOrXdB1Z7ADAyLeKXLmayDS+eGX3PFfQw4jKeu9aGCP/StHZ2HC3n1lYKY7Pzj6PAY1MGtcOTOQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHRrbQptuxqWBC6j9OiaGeZm6N4f4zujgY7vasQDHFCOevHaMhE
	qCzApuaMvormR5Z9yztpx6Gi938fNO9H93kjEWSDAZZ+hgro9eGS+Tc3
X-Gm-Gg: AZFdTZfwo3KrgeqqBOoz9Ct4dG7NSmYPtAfCGB0gpXGaDNUgeYS1FMDUpRcshGoZwkm
	9Z7YHFQ0+E3+1r1zdF6maXYAJuFVqaCmaqp3+TADSTh/Mg0YB4SDT8/QcsmqMi/XdGRaeGokzpu
	1/t5EYxqPv2mUSPD4z7xt6oZWdYDCEwT1Ax+OFnrVsWIsHzebCCGSrpsUPvuiCDX5WpMupqCRat
	85AYpqDOW4zpNlfDYMRbPFs845HJyENp7tic3RniBLQxdleuq+mpluIF0rdnw9HjGkQUtCQ5C3k
	SSti5G5ZdpRxsoqn6I6RJpjd1wCST5L5olVx7gM6h/dy17a9uoi+luO61YymEHsFbnlPSwK231n
	gQ+cBapcWNVAhjF1T0lka/81l5BFUPa+dMP0ZI9/ZD6NNtNrnwrYiUjqa/gzpsVa2SdVA7enn/P
	aG+XRmtW7ba3OQl4aLshs0ngVPgfCUQR5U0C1GPZp9UiMtp+nMMaLMy8lA+9gRsp3Bp7zxNX8hv
	OghkluFUmZxIYg3jm/BTQQbffrjpJjKzI5GodCn8uyPM00sG3pMt472oeWmzBMJd9M7lqYJMd7U
	O9ErDZ5ddA7TnUUC3DAUMcZVh/KeaulesBWxK9x2FJ/Lun9sUf2oRHUqTgz7
X-Received: by 2002:a05:6000:2903:b0:4ef:f233:bfaf with SMTP id ffacd0b85a97d-4effe7bda26mr6954622f8f.30.1797996213825;
        Tue, 22 Dec 2026 19:23:33 -0800 (PST)
Received: from shan-YTG-XXX.. ([191.40.27.22])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1413a3713sm1330037f8f.11.2026.12.22.19.23.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:23:33 -0800 (PST)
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
Subject: [PATCH v3 1/2] mmc: meson-mx-sdio: Serialize IRQ and timeout completion
Date: Wed, 23 Dec 2026 11:23:06 +0800
Message-ID: <c108230bb8cab6b57146a66059f93e3d60230f3f.1797996154.git.shanshanzhang711@gmail.com>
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

The IRQ thread reads host->cmd before calling timer_delete_sync().
If the timeout callback is already running, it can complete the
request and clear host->cmd while the thread waits. The thread
then continues processing a command whose request has completed.

The driver also arms the timer after dropping irq_lock. A fast
IRQ can complete the command before its timer has been armed,
leaving the timer armed after completion.

Have the primary IRQ handler and the timeout callback take and
clear host->cmd under irq_lock, so only one can process the
command. The primary handler passes the command it takes to the
IRQ thread. If the IRQ took the command, the timeout callback
returns without disabling the command interrupt.

Arm the timer after writing SEND and before releasing irq_lock.
In the IRQ thread, call timer_delete_sync() after releasing
irq_lock so a running timeout callback can finish.

Fixes: ed80a13bb4c4 ("mmc: meson-mx-sdio: Add a driver for the Amlogic Meson8 and Meson8b SoCs")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
 drivers/mmc/host/meson-mx-sdio.c | 94 ++++++++++++++++----------------
 1 file changed, 48 insertions(+), 46 deletions(-)

diff --git a/drivers/mmc/host/meson-mx-sdio.c b/drivers/mmc/host/meson-mx-sdio.c
index bef5e843f449..1ee0d28db100 100644
--- a/drivers/mmc/host/meson-mx-sdio.c
+++ b/drivers/mmc/host/meson-mx-sdio.c
@@ -119,6 +119,7 @@ struct meson_mx_mmc_host {
 
 	struct mmc_request		*mrq;
 	struct mmc_command		*cmd;
+	struct mmc_command		*irq_cmd;
 	int				error;
 };
 
@@ -148,8 +149,6 @@ static void meson_mx_mmc_start_cmd(struct mmc_host *mmc,
 	unsigned long irqflags, timeout;
 	u32 send = 0, ext = 0;
 
-	host->cmd = cmd;
-
 	if (cmd->busy_timeout)
 		timeout = msecs_to_jiffies(cmd->busy_timeout);
 	else
@@ -202,6 +201,7 @@ static void meson_mx_mmc_start_cmd(struct mmc_host *mmc,
 			   (0x40 | cmd->opcode));
 
 	spin_lock_irqsave(&host->irq_lock, irqflags);
+	host->cmd = cmd;
 
 	regmap_update_bits(host->regmap, MESON_MX_SDIO_MULT,
 			   MESON_MX_SDIO_MULT_PORT_SEL_MASK | BIT(31),
@@ -219,23 +219,22 @@ static void meson_mx_mmc_start_cmd(struct mmc_host *mmc,
 	regmap_write(host->regmap, MESON_MX_SDIO_ARGU, cmd->arg);
 	regmap_write(host->regmap, MESON_MX_SDIO_EXT, ext);
 	regmap_write(host->regmap, MESON_MX_SDIO_SEND, send);
+	mod_timer(&host->cmd_timeout, jiffies + timeout);
 
 	spin_unlock_irqrestore(&host->irq_lock, irqflags);
-
-	mod_timer(&host->cmd_timeout, jiffies + timeout);
 }
 
-static void meson_mx_mmc_request_done(struct meson_mx_mmc_host *host)
+static void meson_mx_mmc_request_done(struct meson_mx_mmc_host *host,
+				      struct mmc_command *cmd)
 {
 	struct mmc_request *mrq;
 
 	mrq = host->mrq;
 
-	if (host->cmd->error)
+	if (cmd->error)
 		meson_mx_mmc_soft_reset(host);
 
 	host->mrq = NULL;
-	host->cmd = NULL;
 
 	mmc_request_done(host->mmc, mrq);
 }
@@ -371,19 +370,20 @@ static void meson_mx_mmc_read_response(struct mmc_host *mmc,
 	}
 }
 
-static irqreturn_t meson_mx_mmc_process_cmd_irq(struct meson_mx_mmc_host *host,
-						u32 irqs, u32 send)
+/* Claim the command for either IRQ processing or timeout handling. */
+static struct mmc_command *meson_mx_mmc_take_cmd(struct meson_mx_mmc_host *host)
 {
 	struct mmc_command *cmd = host->cmd;
 
-	/*
-	 * NOTE: even though it shouldn't happen we sometimes get command
-	 * interrupts twice (at least this is what it looks like). Ideally
-	 * we find out why this happens and warn here as soon as it occurs.
-	 */
-	if (!cmd)
-		return IRQ_HANDLED;
+	lockdep_assert_held(&host->irq_lock);
+	host->cmd = NULL;
+
+	return cmd;
+}
 
+static void meson_mx_mmc_process_cmd_irq(struct meson_mx_mmc_host *host,
+					 struct mmc_command *cmd, u32 irqs, u32 send)
+{
 	cmd->error = 0;
 	meson_mx_mmc_read_response(host->mmc, cmd);
 
@@ -396,40 +396,46 @@ static irqreturn_t meson_mx_mmc_process_cmd_irq(struct meson_mx_mmc_host *host,
 		      (send & MESON_MX_SDIO_SEND_RESP_WITHOUT_CRC7)))
 			cmd->error = -EILSEQ;
 	}
-
-	return IRQ_WAKE_THREAD;
 }
 
 static irqreturn_t meson_mx_mmc_irq(int irq, void *data)
 {
-	struct meson_mx_mmc_host *host = (void *) data;
+	struct meson_mx_mmc_host *host = data;
+	struct mmc_command *cmd = NULL;
 	u32 irqs, send;
-	irqreturn_t ret;
 
 	spin_lock(&host->irq_lock);
 
 	regmap_read(host->regmap, MESON_MX_SDIO_IRQS, &irqs);
 	regmap_read(host->regmap, MESON_MX_SDIO_SEND, &send);
 
-	if (irqs & MESON_MX_SDIO_IRQS_CMD_INT)
-		ret = meson_mx_mmc_process_cmd_irq(host, irqs, send);
-	else
-		ret = IRQ_HANDLED;
+	if (irqs & MESON_MX_SDIO_IRQS_CMD_INT) {
+		cmd = meson_mx_mmc_take_cmd(host);
+		if (cmd) {
+			meson_mx_mmc_process_cmd_irq(host, cmd, irqs, send);
+			host->irq_cmd = cmd;
+		}
+	}
 
-	/* finally ACK all pending interrupts */
+	/* ACK pending interrupts even for a duplicate command interrupt. */
 	regmap_write(host->regmap, MESON_MX_SDIO_IRQS, irqs);
-
 	spin_unlock(&host->irq_lock);
 
-	return ret;
+	return cmd ? IRQ_WAKE_THREAD : IRQ_HANDLED;
 }
 
-static irqreturn_t meson_mx_mmc_irq_thread(int irq, void *irq_data)
+static irqreturn_t meson_mx_mmc_irq_thread(int irq, void *data)
 {
-	struct meson_mx_mmc_host *host = (void *) irq_data;
-	struct mmc_command *cmd = host->cmd, *next_cmd;
+	struct meson_mx_mmc_host *host = data;
+	struct mmc_command *cmd, *next_cmd;
+	unsigned long flags;
 
-	if (WARN_ON(!cmd))
+	spin_lock_irqsave(&host->irq_lock, flags);
+	cmd = host->irq_cmd;
+	host->irq_cmd = NULL;
+	spin_unlock_irqrestore(&host->irq_lock, flags);
+
+	if (!cmd)
 		return IRQ_HANDLED;
 
 	timer_delete_sync(&host->cmd_timeout);
@@ -445,7 +451,7 @@ static irqreturn_t meson_mx_mmc_irq_thread(int irq, void *irq_data)
 	if (next_cmd)
 		meson_mx_mmc_start_cmd(host->mmc, next_cmd);
 	else
-		meson_mx_mmc_request_done(host);
+		meson_mx_mmc_request_done(host, cmd);
 
 	return IRQ_HANDLED;
 }
@@ -454,34 +460,30 @@ static void meson_mx_mmc_timeout(struct timer_list *t)
 {
 	struct meson_mx_mmc_host *host = timer_container_of(host, t,
 							    cmd_timeout);
+	struct mmc_command *cmd;
 	unsigned long irqflags;
 	u32 irqs, argu;
 
 	spin_lock_irqsave(&host->irq_lock, irqflags);
+	cmd = meson_mx_mmc_take_cmd(host);
+	if (!cmd) {
+		spin_unlock_irqrestore(&host->irq_lock, irqflags);
+		return;
+	}
 
-	/* disable the CMD interrupt */
 	regmap_clear_bits(host->regmap, MESON_MX_SDIO_IRQC,
 			  MESON_MX_SDIO_IRQC_ARC_CMD_INT_EN);
-
-	spin_unlock_irqrestore(&host->irq_lock, irqflags);
-
-	/*
-	 * skip the timeout handling if the interrupt handler already processed
-	 * the command.
-	 */
-	if (!host->cmd)
-		return;
-
 	regmap_read(host->regmap, MESON_MX_SDIO_IRQS, &irqs);
 	regmap_read(host->regmap, MESON_MX_SDIO_ARGU, &argu);
+	spin_unlock_irqrestore(&host->irq_lock, irqflags);
 
 	dev_dbg(mmc_dev(host->mmc),
 		"Timeout on CMD%u (IRQS = 0x%08x, ARGU = 0x%08x)\n",
-		host->cmd->opcode, irqs, argu);
+		cmd->opcode, irqs, argu);
 
-	host->cmd->error = -ETIMEDOUT;
+	cmd->error = -ETIMEDOUT;
 
-	meson_mx_mmc_request_done(host);
+	meson_mx_mmc_request_done(host, cmd);
 }
 
 static struct mmc_host_ops meson_mx_mmc_ops = {
-- 
2.43.0

