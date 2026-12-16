Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414538;
	b=caDwKLYpxobWw46pDyH0a+t+M+wER4gUK0DwMKKaXXPZ6iu2LKj+Tzkhn2I6cu7Pr9gX
	 1DWUi1VQHKmbuvUVNl5RFtBcQAWuD6xkqAHttsaHFhr2B+ZtIemPMg1bYKRSOv8lG/hq2
	 Z/n3FeYfUC3hTYBOEoi34TbVeGKh7yBOAOaM8BmYCEFIjfIW7lSweosBK/0WVhWYRKfSZ
	 EZr2obRoW85l4fqWYZ+ezXQ8p1lFuPAWt31pXRu1QRn3rT9KWbAh1vJyYGJlD0xIkJRr9
	 hAr9u8Nk24Qg9RckruR0GHewC4DoJpK6mTFV4i/kt9PrWGoN+nJIK5g6a/24cXpp3Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414538;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VGGQLbqPD0LGCLgIM45Iy864FOvQJoPpfIskUDJq/IQ=;
	b=MrnMiBf/PmPtnSSlmg94VFjMrloBE+Lqp9dmmrVqLm5X9gyJxAtFWt/mT67frhAi6haa
	 GKNagE7/K5uq1dX4vpWAbiJ5X7ymKBlVaM0kLQmr55t0UtMme1Dp6O4L6/gf+CDCx+Oca
	 nsku9t01TevWmgE2jyON0n4yMx4M0wyX1MYPfTjCom0f1mPHDFdwgX5uqtu8v6l3O+EDC
	 H1Jt0QifrM9JWPMJ4Gsr3xN/eGHWOp0o2sjGrW/SUHWH8Rm0JFSV0W2Ib8va0ilE9LKOO
	 EBDpqj2OEN3y+FvysVgQRcJjtUdA9eaqP6LKHeygdjAuUeKsvcxZJ4DIp4vG0gNgcTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dX+BpQ3q;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01D7A606A322
	for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 09:48:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01D7A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dX+BpQ3q
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e1e3569cf9so800690b3a.1
        for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 01:48:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414537; x=1798019337; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VGGQLbqPD0LGCLgIM45Iy864FOvQJoPpfIskUDJq/IQ=;
        b=dX+BpQ3q4dNUxNrFgRQY79snTIvWE1bNEDXw2MHN5EaTlR7Sh1dJwWS4RRLa2T7ACR
         WdKtyEzOA+LbFemgRL1Yq66gCsHTn/HDI5dGORCFQ86EXv+ZUel3Kgmr8ts/uufpIXZv
         npSlBDBxA+htCOCfhVhMpgPSudmkqGlt2xYoj1kjufJCRBsk/Jb3PrLVkCG88MqFBT3a
         TBjRcb+o8uRDGOqhNAv+uZ688xp8Ui4pYEMAQfEQf+iV2faiG6g/m0sdLdvBG9bkNy86
         YMEXr5CbKmPKJsirzUjndU76kD6IosebmAzzgwZMadWUe91SOR+qDNUpnoDStItIwsO9
         ZxwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414537; x=1798019337;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VGGQLbqPD0LGCLgIM45Iy864FOvQJoPpfIskUDJq/IQ=;
        b=VRYJ3lsnPXZHFMiljLoPoU1bxEYsQo5dueS+d/hNUW8Zk6Or793+KTqJEDT3lR1b/l
         0dck6EY29YIcQFfTrdMg8wLQvtwl9dTqDNJAaMiS+NiH2iVPYyB/TUoLuW+xyIcG5ZCE
         J5yc/LHlMcRwV5DNzu12LZUNscNHhOPwH1bgj+cPLh68BCgqUIpsKV31hjGJdsNEiUDd
         3by4p36o0JjPBsuVlP8ebHZSX+0WYjcdYgV83KvW4pVhoFN6H+NMqrTTQ1EHT5LADh4p
         bQVZutaJtsR+DT4VULclPYDe4P4EkG6GsuaeLcDFydmy0hlbQ4fI7k8bSVTkUYFno1X5
         sayg==
X-Forwarded-Encrypted: i=1; AL+hErFCKUijZWsmS6FEqpxbdzunehaZN01cJ9Zbk6951iR6szdaahuhVIhZwxOkZlXM3KGqz4VWXpmFkSm40/1pHQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uE1tffSIGtyIziJkRPUVL34XBZrskFZvxTFiP+5W2PxyWzHuocz
	3KV0zVbBeDwnQ5xsBGrBvXyZS3+SO673U52dnYJNbEst0eSoMYSWnyzg
X-Gm-Gg: AZFdTZdNBtn6kFtTK9B7/OwN8IudeL8OBNAIUIVIT2RhbO7saqzPiOPGi46ahFLesNO
	FQ9P6KGRtaPNbqzjeXdrEt0Fu5mZV/2xaRFLthLEtQO3BpYAwgHZwxUOzgamyrfB0zVba6zm3Df
	3+foGqNbMcQdrIsIN07XdP8bY/wXhf0mRdbjOg1+35OsPw19DkLgYY1cu87XfYfFOVhmi2gss7u
	+23IunqgW4yPQgCmO7BKLaVUYLyPCqE9j7MmCkEjXQR1fZbu3SgxHwiIJOp3VnXWrFIOfaD7Zud
	0ljQLfkFtB0p6qVp8FwBlL4QniBVBIaThzLs1Xbuxr5DN2gSoWYWQ0Hy5C/KOpQU5+Tkv+k3DA+
	5Bxs7IlukA3DPmrmEGfunIc+BjoSOEN6kYFI/zW05z3sSvavlAtwn2hl4yfVMczPdmCel2suqUo
	/DYFrnj3PZYq6dY1dtn46ojqGChh+lhf1Hd80sfbUP/TpczToed2Xa28sUMPMSys2QWZSPqLb91
	V3wUdDM0tx5JCWDhpFFC7x1XSkaRdwQ0mDPUYC6CsPAwFLleBxUVi6lJA4+2HKSPAZACtPlYaBP
	XSvHimHur6Nls6ziK/u6A+8GxxQzCgTui6m+TWMmi11ED+xoNO2/J6r2pU4YqVs=
X-Received: by 2002:a17:90b:580b:b0:3a6:f1d2:57f3 with SMTP id 98e67ed59e1d1-3b94ca43d6bmr1359909a91.58.1797414537379;
        Wed, 16 Dec 2026 01:48:57 -0800 (PST)
Received: from shan-YTG-XXX.. ([209.33.166.175])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e38b2sm43059105ad.10.2026.12.16.01.48.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:48:56 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	linux-mmc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Xin Yin <yinxin_1989@aliyun.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH v3] mmc: meson-mx-sdhc: Move IRQ handling to threaded handler
Date: Wed, 16 Dec 2026 17:48:40 +0800
Message-ID: <20261216094840.149097-1-shanshanzhang711@gmail.com>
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

meson_mx_sdhc_irq() is registered as the primary IRQ handler and reads
ICTL and ISTA through the regmap before waking the threaded handler.
On PREEMPT_RT a threaded IRQ handler runs in a kworker with sleeping
allowed, but the primary handler runs in hardirq context, where the
regmap access takes the regmap spinlock_t, which is a sleeping lock on
PREEMPT_RT and causes an invalid wait context.

The handler only checks status bits and wakes the IRQ thread, so it can
run entirely in the threaded handler.  Register the IRQ with a NULL
primary handler so all IRQ handling, including the regmap accesses,
runs in the threaded handler where sleeping is allowed.

Drop the raw-spinlock regmap configuration introduced earlier: with all
regmap accesses in the threaded handler the generic sleeping regmap
lock is safe, as requested by Martin Blumenstingl.

This was found by static analysis; no runtime trace is available and no
Meson SDHC hardware was available for runtime testing.  The
meson-mx-sdhc-mmc object was built with COMPILE_TEST=y and
CONFIG_PREEMPT_RT=y under W=1 without warnings, and checkpatch.pl
--strict is clean.

Fixes: e4bf1b0970ef ("mmc: host: meson-mx-sdhc: new driver for the Amlogic Meson SDHC host")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
Changes in v2:
- Merge the primary IRQ handler into the threaded handler and request
  the IRQ with a NULL primary handler (Sebastian Andrzej Siewior).

Changes in v3:
- Drop .use_raw_spinlock from the regmap config: with a NULL primary
  handler all regmap accesses run in the threaded handler, so the
  generic sleeping regmap lock is safe (Martin Blumenstingl).

Link: https://lore.kernel.org/all/20261210070207.367475-1-shanshanzhang711@gmail.com/
Link: https://lore.kernel.org/all/CAFBinCAHzqdkbLHXB_8DzC_Wfeaypn68uz_=pcZkyZ2vNFwUNQ@mail.gmail.com/

 drivers/mmc/host/meson-mx-sdhc-mmc.c | 31 ++++++++++------------------
 1 file changed, 11 insertions(+), 20 deletions(-)

diff --git a/drivers/mmc/host/meson-mx-sdhc-mmc.c b/drivers/mmc/host/meson-mx-sdhc-mmc.c
index fb49ea71289e..aef00aec1d16 100644
--- a/drivers/mmc/host/meson-mx-sdhc-mmc.c
+++ b/drivers/mmc/host/meson-mx-sdhc-mmc.c
@@ -534,11 +534,11 @@ static u32 meson_mx_sdhc_read_response(struct meson_mx_sdhc_host *host, u8 idx)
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
@@ -546,6 +546,10 @@ static irqreturn_t meson_mx_sdhc_irq(int irq, void *data)
 	if (!(ictl & ista))
 		return IRQ_NONE;
 
+	cmd = host->cmd;
+	if (WARN_ON(!cmd))
+		return IRQ_HANDLED;
+
 	if (ista & MESON_SDHC_ISTA_RXFIFO_FULL ||
 	    ista & MESON_SDHC_ISTA_TXFIFO_EMPTY)
 		cmd->error = -EIO;
@@ -565,19 +569,6 @@ static irqreturn_t meson_mx_sdhc_irq(int irq, void *data)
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
@@ -833,9 +824,9 @@ static int meson_mx_sdhc_probe(struct platform_device *pdev)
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

