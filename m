Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816889;
	b=hNr2VajPQlecV5gJmX6GxznqCiToOxaYhezeOBIaqhtwHI64VNZ65WQXm7gwEOuRt62g
	 kyHcxG7La1zfSJLvJgGI4wuq5Cc3fnSIQM3E98DvaITdFYhcVk2bOwGip4txWA8PWkbdx
	 tSrSuwZrzsREwxtDgRyMHtLuKQSXsQ1Ori/LkMCmcg0Na29OvMDJHJOVxaHT2HjaIc8kG
	 VN10M0MMqkqCVQ1y+rumuSLrKkfouS76flkfSamCYQLnDkCNDbx23SkWdqrMgmUUk/gS7
	 YhvytViNx78GbZjW2Iw35AfkoQucHgt2Y+Sb7KLbql+jWBy7XYaW7U2srG1ZIEVmMtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816889;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PtU182Ag5Y7dUvDBWornWS5LTowd3+Ohdeog63poUOw=;
	b=Hcl1hAZEE1SYbl6yh4fCg+mFVcd+4wceSzXLwSkK5fSF7ywMk9wNmGKM1q8Y9QumlUSS
	 J9bFh6luUAlbXXBGott6bYEAucT95dcmAb77aAwBlq8on5B7YFiJ6PhG6O392mzJ4DCew
	 WuGRI0ubdyafQs/hRqwRCNEaOBhciDg3gqSdxR7EY4LNV/G7LOgdeuKnFzoojb2S3aAjl
	 i19vZQ0FgXYEMNLAJCAlYBXfEiuGCtL+GVejyT3awSjDQMybUs6nNQ+I3yr4EYYMDdsza
	 Jft+t4ap+k2Zy5mbzQGN+WsFAT8v0m9u2dJcmWH8fMHVDRxcjOW6iJU6nh/IWY9zN7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pCc4rHw7;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 073D5606A334
	for <linux-rt-devel@lists.linux.dev>; Wed,  9 Dec 2026 11:48:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 073D5606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pCc4rHw7
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8e1cd45e26dso545657b3a.0
        for <linux-rt-devel@lists.linux.dev>; Wed, 09 Dec 2026 03:48:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796816888; x=1797421688; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PtU182Ag5Y7dUvDBWornWS5LTowd3+Ohdeog63poUOw=;
        b=pCc4rHw7qZu/etEgLoQAnLco8ulqx+GX9OaYKTauwJUEfqlsM33PO2nb9Wvsw5nBuo
         p1k0YvXzygBSavwD/WuP7/V8VqywBgH1DCxwCVotxMKCuso1O1uiCBfjYaHmV/DtHVDX
         U37uGtClOHRJFCVMu9fUX8bUC8pT7FOKviaTdG0GBFWAsnp2mha6Hmwflr/l0hn8idwE
         0wozAVlfKz+mNzqujk8LF2xsH+MqCOPNZggdpgtUcslOJyTssxoI6yesWONwv95zh3cP
         j61SbUDO6ahFnD4nIZ+khw8Yzb4auY87ZcV0c0FbaXJX3H8PzKNoPYYA0cbbBkDTo9z2
         a9HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816888; x=1797421688;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PtU182Ag5Y7dUvDBWornWS5LTowd3+Ohdeog63poUOw=;
        b=X1QMfCYW2gxxEatBesK5KZ1ojQOMxl4KLp7lwygLDqmI1LHuGD/EVxPwcVL7OOFM6w
         ML28P7x8ONj9cBvU2Fccf0q7QtUMhXqbQ0yasBwKnpoBIbMStQ3aHXQ5qR7gp0BGb2V3
         uBRN4TLJ8Z3RpyqA+h8my38DXaQxFTGlZyd2OI6Q2jXmpQ0a5x1idle8TFxsgaEk/74r
         z2SRDltrVySZM+da1wi5oLl50cbKmGX+knpk79EpmR8urD4TUPmEY7m4llRNIM19Yt/D
         YHkftOV4Zye2fC288J9wpyWYMXPWnq7LjIcbpgVVVInEkXXlfw2mcBkuLl3GKN7BVHVm
         U7nw==
X-Forwarded-Encrypted: i=1; AL+hErHHdJVYDPpF0yl3zz1oAokSQhRrA5YgQbhnHCq79Y4DAZTWMB9yoM0BcNPXvzYaRMBQTxdqY/3bbZggSRIXSg==@lists.linux.dev
X-Gm-Message-State: AB4q+uGj+ACPt58hA2fjn4P6O/yxnD5TbbkB2pzvr+BIDQg8+ipA/mOX
	BoIHDhXUh4WY89s3IQw8f3vsBbrzju4adWkRdQqXc/W0vOhYRakmPRNR
X-Gm-Gg: AZFdTZfxU2Q5SFHby3N2oy3t6d3/ZvYCl/MJXmfiZeWw1X9Kj6UemGQua9CUOEVerYf
	KmYSDZEaSmoM7fdujnK2NgQ+zJWNNdBk/5AqsOhZr4Zvs90D61T75kdCD695ag95QBTMo7x90Cg
	k1wHoIA8zHA7SBAEQJCdGrAOLArFh30UnzLQ342OOcVdwBW17YeoG8rg2y1hjUuBMEKQXS+Rh18
	bR7pwSrqBwSq5W18ChKkDYpRSDvgHPvK8B4CVvKQDcLa8dMnXu0zH71jPQuONq+u38Hs8nCSRAP
	Td6rmlxaW482vPvu0Dz6orcN5ku5HgieTAN6dChra9/HNQ5WcImOXtDOzMbzCNhKA7RHAN0w1pb
	fOF89twqfRywqgzkxe9kutrx24044UY16ElQgCcidm6TgBsmzBa7evyh/xHKQv9t3HaGL6L5gKW
	kY2I8HVaPuAWr+gWpV6lxp+3GVS7jS+36PB10W9vXOWttcfCRnkZET7n7sl85sZ1WySjckW4evu
	sDUnCkIBt9dN2fbqIXds1/CUcoBZ6IJIxO0K46UhYCB+8YrUFFE6IErC8qPlbO+IJYZJyf4pr+B
	0uGPjlvPO0Wh0XNj+zkmw/5AH1OWM61GWA8Z81fJ+tR5GNNxC9MCGNQBVzr7
X-Received: by 2002:a05:6a00:1414:b0:8e0:b06a:bf2e with SMTP id d2e1a72fcca58-8e50059d0b8mr2991642b3a.52.1796816888192;
        Wed, 09 Dec 2026 03:48:08 -0800 (PST)
Received: from shan-YTG-XXX.. ([64.118.131.36])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc95fe64sm1565520b3a.51.2026.12.09.03.47.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:48:07 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Lee Jones <lee@kernel.org>,
	mfd@lists.linux.dev
Cc: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Jonathan Cameron <jic23@kernel.org>,
	Denis Carikli <denis@eukrea.com>,
	Markus Schneider-Pargmann <msp@baylibre.com>,
	Juergen Borleis <jbe@pengutronix.de>,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH] mfd: fsl-imx25-tsadc: use raw spinlock for regmap
Date: Wed,  9 Dec 2026 19:47:50 +0800
Message-ID: <20261209114750.283399-1-shanshanzhang711@gmail.com>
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

mx25_tsadc_irq_handler() is installed as a chained interrupt handler
with irq_set_chained_handler_and_data(). Chained handlers run in
hardirq context. The handler reads interrupt status through regmap.

The driver uses MMIO regmap, whose bus is marked fast_io. Regmap
implements fast_io with spinlock_t by default. On PREEMPT_RT,
spinlock_t is sleeping, so regmap_read() can sleep in this atomic
context.

Set .use_raw_spinlock so regmap uses a raw spinlock. The protected
accesses are MMIO register reads and are atomic-safe. Behavior is
unchanged without PREEMPT_RT.

Fixes: e2fccf5c1515 ("mfd: fsl-imx25-tsadc: Register touchscreen ADC driver")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
 drivers/mfd/fsl-imx25-tsadc.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/mfd/fsl-imx25-tsadc.c b/drivers/mfd/fsl-imx25-tsadc.c
index f2c204cc24fa..8ed17b5cc408 100644
--- a/drivers/mfd/fsl-imx25-tsadc.c
+++ b/drivers/mfd/fsl-imx25-tsadc.c
@@ -18,6 +18,7 @@
 
 static const struct regmap_config mx25_tsadc_regmap_config = {
 	.max_register = 8,
+	.use_raw_spinlock = true,
 	.reg_bits = 32,
 	.val_bits = 32,
 	.reg_stride = 4,
-- 
2.43.0

