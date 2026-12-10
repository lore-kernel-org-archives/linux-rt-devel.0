Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796886148;
	b=ejUExkcfKnhCu01KIPgQziQF0JtzB52EL7qrfwa3AiJyjHPsFIUNrofquNNUQUq7uI1j
	 4aDZ3Aa+e6V6XD9tVvEdwZSBQv81U9HBwwhSnGyGQ0J5anLeFQquxmPamhQ4mwRqbnBYX
	 FhjrmIMPG4/ZCxeQeV0Ya6fJy1izCTbfYkbwvZQFkz+siyODOhM5bBgqgJmgzapM0lSnq
	 OUmoFWNeuIZGR1E6gkYjdQFAe63wkhQihRq8+pnfxss2nVSqd9MBDdnfDAmdYMU25EoqY
	 EKRQQOfloCmA/SCPRH1cqcR0WITrvMscCh/M+CNziVnry/XN3ZKKwrP7CcfGrMvLHrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796886148;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=R4czMOo0pw99pHJupovi2XCMj2rSOgGrV85+5KgdPOU=;
	b=MXwVNehWILNTsoebYjAWJ1lQ/2qNmvyF4Zwt2W7j99saJz4/ihTvPCHI3aKUFVunHxUY
	 Zel2ETFRHis5NBffPqB01SF0pbcBEaJyqdhJ6fMLPaAcvcDRn0tFg7q8Toh/pMDfRB0aa
	 PWhmCYRIC8fpT8kAfYlsYxJxjVl+64YKPgHDjvVVL5tq2lRPkrytuBMK3s4hRVpMA/Vhc
	 CoCmBpI9QgSc+QznF3MYyfKUYH5h/ouKmCUQAG30GWKff+s+vgVaYShvh+GBasIc+FkwT
	 mg3R+XQst2OaKE5CYFhBjZMP+/H3fjsBadY6vQxwWnyZPGFDAGdVsXkeXL0BD+lfrow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PLSkfCTW;
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B25B606A681
	for <linux-rt-devel@lists.linux.dev>; Thu, 10 Dec 2026 07:02:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B25B606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PLSkfCTW
Received: by mail-pj2-f10.google.com with SMTP id 98e67ed59e1d1-3b53479b094so74539a91.0
        for <linux-rt-devel@lists.linux.dev>; Wed, 09 Dec 2026 23:02:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796886145; x=1797490945; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R4czMOo0pw99pHJupovi2XCMj2rSOgGrV85+5KgdPOU=;
        b=PLSkfCTWdVgC50SHru6Qy881+9QOHx1lgEsDZ7nsxKqCi4Mp5FvrHQQkOl0PwaOjDR
         do/kN70NyujuomwFvNDEtoe4gUQX8Y3aVA75jVamzx5lalreqWSSi3MD+PlPcQ3nsu2s
         QdXtj/KQk3ZstSwqUwydzPv41Sz+VbsZ+IifaAEwuR7WGr3+HwL+z8cjsnk8fmXEPpqS
         aJtxxi6/6IfbvMZq9+/ASCGqe7ie+ZD1aglBU14U+Fdcm9zV42Xga9EgcX47rgyYC+a5
         IZesbkW0JoThIuDjnLIb4JeOPsZNrrWElrunrZMRqOOdbKbgqBFFddjvRi9Jma8nwvxe
         yW0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796886145; x=1797490945;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R4czMOo0pw99pHJupovi2XCMj2rSOgGrV85+5KgdPOU=;
        b=kbJs4gfNeoJ4MPgr6Lho/zawtS9EQkalhQdfW+qJ1P9frXWH9ScVNqFX5J2ME8DfR0
         jpzseF4KTip7WUcuRG5YDBA/52XwOkPOsSdBMy8e59ASQNv1XV1gBvjQUGSg/I32qvRV
         mw9ewIYwDVHXTLuDf6SfPtvIoEG8ONQoWi8N/08qLKStc74wHoEUhGrFc83QW6x0FttD
         xJFB5vo4VGX6DEb65kAgpGZ0MQ35ksvgXkGIGdw6ZNpMeopE8S0H7e0cpMxKABbvnKrh
         0WK5XVi+GyXG40Fu8NQbcjAqkUr7C9oDdgXCEKIWlsgg/UdZyShUFDL1i1TWX/jRqgF2
         U5uA==
X-Forwarded-Encrypted: i=1; AL+hErHdy/QBrM5EEFNgK0vsx61qbwhVqD31L8uyR6vMkgC5hGUgLAKTX+EBH9HqHTyfwSOkW2EGEgeUvkNjyfbPdQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHyM3+P//UiME+iI+JbwcEIwVVzDIly2EwGg8lMh1iGYg17NK90
	8Gab48zuBP+OaK06VPPAHTzPD7196PLYv1U1bMpf4BYSc2HtpxZlpBYt
X-Gm-Gg: AZFdTZdE3ZtoVwtZr72qu8EJRAjd+WKoa0bRoG58hBxinPZ9PBFaVeRmTziczLnseQG
	Y18/43jDZwoEWVBGKlBIL9Bdou94qY6rs1XDm71+LqsKnN8Ijbz153vwUPjed+Ng0gcoAOy3lON
	OTJbH/ulF0UNcr/tLbg2FcnaVWY1f8/hxqbDjxaB6dMrVuPHur2jeqIw0YnggpWkCiuv42G2QOp
	0faHnt0tL1T9fijnTstxjADWn5HAD+FJvUtAUoqdvv8VkC5ES+ImtdW/TWI73qvX5Sh0A5aTuRU
	z8m/xAyzlc9/vDaP+ePSnAAXcGJycQWe3CW08RwDI4dljQQ+q4cZIew+QPSP31wCV4Q/5Tvg4QI
	hhcTQd/TXTmd54xV6FxQdD8dGwcnrX57L+vEEdovnYp6nsGM/btiPjyQKNGQ2If7hDR4DNCf7R/
	5job565vXw5ryfj54FUf0hU4rSt3GRcN65RSmZYTMT1CBQI/QvxAiUautUjBmelbEwYWHlPOYrL
	W2azDrZIrfkjGQSAwdqKhAQTlKRrUQ01f4zltMtlPYyNfKAPRjMy6MFTSozDTJ4Az+Q/y8qIEs4
	Yf8fZWnsZq3CWnGABSty9oln92x6TxU02qBpZz/x/dsMZBvXYo/jyg8qejRzf2ikdRhKGUviwdz
	8lxln1mdq95YQBA6B0oCNiPplAkVYR6EJ1JyqGPqj
X-Received: by 2002:a17:90b:58e7:b0:3ac:860e:1af9 with SMTP id 98e67ed59e1d1-3b89d15c20amr1151789a91.41.1796886145418;
        Wed, 09 Dec 2026 23:02:25 -0800 (PST)
Received: from shan-YTG-XXX.. (ec2-18-166-118-38.ap-east-1.compute.amazonaws.com. [18.166.118.38])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d35858asm2543802a91.4.2026.12.09.23.02.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 23:02:25 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Xin Yin <yinxin_1989@aliyun.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH v2] mmc: meson-mx-sdhc: move IRQ handling to threaded handler
Date: Thu, 10 Dec 2026 15:02:07 +0800
Message-ID: <20261210070207.367475-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209161130.Qz2Vnt0p@linutronix.de>
References: <20261209161130.Qz2Vnt0p@linutronix.de>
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

The IRQ is requested with a primary handler and a threaded handler.
The primary handler reads the ICTL and ISTA registers through regmap
from hardirq context. The regmap uses spinlock_t by default, which
sleeps under PREEMPT_RT.

The IRQ is not shared, and IRQF_ONESHOT masks the interrupt while the
threaded handler runs, so a separate primary handler has no advantage.
Move the status decoding into the threaded handler and request only
the threaded handler. This avoids regmap access from hardirq context.

Keep use_raw_spinlock for the regmap; it is not harmful and keeps the
MMIO accesses atomic-safe.

Suggested-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Fixes: e4bf1b0970ef ("mmc: host: meson-mx-sdhc: new driver for the Amlogic Meson SDHC host")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
Changes in v2:
- Merge the primary and threaded IRQ handlers into the threaded handler.
- Keep use_raw_spinlock for the regmap.

Link: https://lore.kernel.org/all/20261209034654.237594-1-shanshanzhang711@gmail.com/
Link: https://lore.kernel.org/all/20261209081634.ZQ9pFasM@linutronix.de/
Link: https://lore.kernel.org/all/20261209161130.Qz2Vnt0p@linutronix.de/
---
 drivers/mmc/host/meson-mx-sdhc-mmc.c | 32 +++++++++++-----------------
 1 file changed, 12 insertions(+), 20 deletions(-)

diff --git a/drivers/mmc/host/meson-mx-sdhc-mmc.c b/drivers/mmc/host/meson-mx-sdhc-mmc.c
index fb49ea71289e..85cb7f5a9914 100644
--- a/drivers/mmc/host/meson-mx-sdhc-mmc.c
+++ b/drivers/mmc/host/meson-mx-sdhc-mmc.c
@@ -62,6 +62,7 @@ static const struct regmap_config meson_mx_sdhc_regmap_config = {
 	.reg_bits = 8,
 	.val_bits = 32,
 	.reg_stride = 4,
+	.use_raw_spinlock = true,
 	.max_register = MESON_SDHC_CLK2,
 };
 
@@ -534,11 +535,11 @@ static u32 meson_mx_sdhc_read_response(struct meson_mx_sdhc_host *host, u8 idx)
 	return val;
 }
 
-static irqreturn_t meson_mx_sdhc_irq(int irq, void *data)
+static irqreturn_t meson_mx_sdhc_irq_thread(int irq, void *irq_data)
 {
-	struct meson_mx_sdhc_host *host = data;
-	struct mmc_command *cmd = host->cmd;
-	u32 ictl, ista;
+	struct meson_mx_sdhc_host *host = irq_data;
+	struct mmc_command *cmd;
+	u32 ictl, ista, val;
 
 	regmap_read(host->regmap, MESON_SDHC_ICTL, &ictl);
 	regmap_read(host->regmap, MESON_SDHC_ISTA, &ista);
@@ -546,6 +547,10 @@ static irqreturn_t meson_mx_sdhc_irq(int irq, void *data)
 	if (!(ictl & ista))
 		return IRQ_NONE;
 
+	cmd = host->cmd;
+	if (WARN_ON(!cmd))
+		return IRQ_HANDLED;
+
 	if (ista & MESON_SDHC_ISTA_RXFIFO_FULL ||
 	    ista & MESON_SDHC_ISTA_TXFIFO_EMPTY)
 		cmd->error = -EIO;
@@ -565,19 +570,6 @@ static irqreturn_t meson_mx_sdhc_irq(int irq, void *data)
 		dev_dbg(mmc_dev(host->mmc), "CMD%d error, ISTA: 0x%08x\n",
 			cmd->opcode, ista);
 
-	return IRQ_WAKE_THREAD;
-}
-
-static irqreturn_t meson_mx_sdhc_irq_thread(int irq, void *irq_data)
-{
-	struct meson_mx_sdhc_host *host = irq_data;
-	struct mmc_command *cmd;
-	u32 val;
-
-	cmd = host->cmd;
-	if (WARN_ON(!cmd))
-		return IRQ_HANDLED;
-
 	if (cmd->data && !cmd->data->error) {
 		if (!host->platform->hardware_flush_all_cmds &&
 		    cmd->data->flags & MMC_DATA_READ) {
@@ -833,9 +825,9 @@ static int meson_mx_sdhc_probe(struct platform_device *pdev)
 		goto err_disable_pclk;
 	}
 
-	ret = devm_request_threaded_irq(dev, irq, meson_mx_sdhc_irq,
-					meson_mx_sdhc_irq_thread, IRQF_ONESHOT,
-					NULL, host);
+	ret = devm_request_threaded_irq(dev, irq, NULL,
+					meson_mx_sdhc_irq_thread,
+					IRQF_ONESHOT, NULL, host);
 	if (ret)
 		goto err_disable_pclk;
 
-- 
2.43.0

