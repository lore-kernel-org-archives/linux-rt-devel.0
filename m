Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797498210;
	b=iBzB+O1k9Lrhqaoaqn6C79eGx5qQ0dGwdNabc1Nn5Zhoi86GP2Lx6/LJd4VJWa66YaLs
	 oHbyGCW/MvjodtQAOwZHo2LSh7BttQ1/+j4685fczM7O24hcwiw6gjOhP6x1qHBwKzsf/
	 2HXFAkAj7K4wp2HdijGhnTqKHlclp0FTMpFDGpkUFf3PPRJmw+28t5UwMXvj4EKOG1dmu
	 3s+1D1ARQhzOOKjgZzqYOcMdOQRV/+VpqyupdysmiJYcJKquUyhWeW7KSMoBrBGXED0Kf
	 j4x6z2e2uRwZOX9I/bTsJAUEmN7h98HFlHk5mygFBEqWTo58VgkIKo4hnQ/JN3QlyLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498210;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SlBfk3Iq4AJaTHiC0DB0x2SagxcG13CtehE+yPPCKhU=;
	b=Alt7iVYddouel0LGfAMmpyVAbT/Uy4uMVSGfeIauEaoQk679cOpVl/xxKs2LgjrdJh/M
	 zCXy3p4EFpup3RmMHhCTNj4FerRUBvncfTMxkhm/zoADKYyNFrKAz9z1hlymmwI9FZOeD
	 b/qGelmSMiLkd2pXRGPz75aHBL5x3I0zUgYmutqkw0+tnemuCt7n2p8EXiB7K/FVUqR4X
	 7t4enDU/WIZ5grNYvkZe21M1HlK/W9J8BbDn1heFUjm+jE2apwDUMD6pDaYhnM5IIm64u
	 thSnOR76QhX+8KKTE4ZAKGtSQonPBwe4kCdHgZtl0AXyDH6WVAWHhTHFn1dkqrXQXfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Z/btBDFW";
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C697606A32C
	for <linux-rt-devel@lists.linux.dev>; Thu, 17 Dec 2026 09:03:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C697606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z/btBDFW
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a9be758734so250550f8f.1
        for <linux-rt-devel@lists.linux.dev>; Thu, 17 Dec 2026 01:03:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797498207; x=1798103007; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SlBfk3Iq4AJaTHiC0DB0x2SagxcG13CtehE+yPPCKhU=;
        b=Z/btBDFWhC3F5WiQYsXTkyp1Y2TQDhRxPHNTrAFA2X1dNCZ72spWDE5oeoeooFgW2I
         uqtnRo4N0qA/Q7+Q3fmZt+V5uiuzkHfD+xC2NhPU5L4mYONm7PDxaNREPGoIDA6hsZLH
         nNSSaRS6H3S8QSsNu8wL7FmR0GUYzf1w0VJkuF9mXcRucscgaSRdgVMi5LEnzXhiC2PJ
         YdCCdUVArEMQFbwvST0mi2gM2nmSFT1BXicDGQZ127kK7LkaPiToJnSMH7Ya1Ss7Q9w9
         PgdFvlG7TxS/xEyJpqLs6pv5QUGsRBSXWAacttLauOpLqHoNTDrkj+Ik1h2d1G+5MyMD
         vGNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797498208; x=1798103008;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SlBfk3Iq4AJaTHiC0DB0x2SagxcG13CtehE+yPPCKhU=;
        b=IvkJZAAiPvld3Z17uUZ+a80O7g0iti6qPyQ+o75nSx54e3I0V5Dj9/AlIfr+jcDYRX
         zz4YGg0fJ60Da4Uamvhg0ttgMoYk/bd8g09CNHB3FnxXnQXuQ1+0pnf5mfDgy5Y6Acdw
         JqTqQO8ewKCq5d5/JM1EKlREuFK5QaSCtil69dfIBKHuSAsQzX6fbYocgfKRyJDpiiA4
         3MB1aONtS2GEAb8BAlelLB1HDJ945Nu57Go/umzhnRLkPW78zxNeO9Z9kJQCqyltUpmW
         DX9lxUxU6nOSV7PxwxejJA7L30cpg6u8BM+CVObtEuTWh8KQw7/TSRNmfzMedhNaOfAh
         M77g==
X-Forwarded-Encrypted: i=1; AL+hErE1UKWDKuPNQ4LXHFY9RyL+3X78TzueO3el57+kgWU89oCKGTAbQxJ5I9KdzO7YRE3gQM+YEONuApsWcgEGwA==@lists.linux.dev
X-Gm-Message-State: AB4q+uG90XIEx+lHm+4G/9N1RwIVktYuspft9hv1YZXFqOeg/t6O3WXr
	fcB6ulBbr4c4GW4X7tevXVGXc+6wQVfRkDewhdJlb1YYIzkbD08bqpGv
X-Gm-Gg: AZFdTZf45krbl4R0yfhniF+jDVCW0HAyidia/yQkPU/icLGM2twGP78E2RUdDW+4/VJ
	S42VbZEKNFt25NQjsnsFY6JIbwrhR0rYTDjNUTBmx3l7V/Wzf3UoX2VFYzugPBy7BLPGdKQpD9f
	Ff5jjGe+Fu4+I/TF6GDocEaXKMQ126VRdXmfgeouV9aDusLpnVEpsisVjIXngHrkqMN1t0J3Mt9
	Pp5OkMIcxFwuN74rcXgIj4Zw6l3mQgF7SnFMr8Y8L8RYcehbQbhHJZPqCIzo2vNQt1Rzixc4P4Z
	PQOUpm1dvz0aCDvvBjOuru2M3AymwF0fHrcj5+KHzezPNQAEeetsx6+ni1feGVMvAdn81+4S6Ug
	dMv8bPo5m3mDfDmojWGY/NDLeHbXyIzdQrD+lU+bHWxd//I9iTs+Vu1kU5C3iEv7OgTqaaR1xGv
	essa/aMa0XNiD/ampDsDw7EjYj7Y93f/ob7+lb1oVm0G6fs96qgvQJ06o1j6TwQmmoqtlVM0ms3
	yDyseSkbS+HSwSvjOKuJW2/Br3lPVx46yMjHT0oM5GXieq8958f2tfiM6YzD1DHql7gEbZ6LR7s
	YSOJ/he1xv7Rr1Pi0+OSMk92/hNLOQ5u5P+62LhFJv0EesPgyHPHUr+N9S/7xU8=
X-Received: by 2002:a05:6000:430d:b0:492:b5e9:4916 with SMTP id ffacd0b85a97d-4ec1de58259mr2141705f8f.24.1797498207459;
        Thu, 17 Dec 2026 01:03:27 -0800 (PST)
Received: from shan-YTG-XXX.. ([64.118.158.203])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb6d1e21fbsm6809304f8f.47.2026.12.17.01.03.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:03:27 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: ulfh@kernel.org
Cc: bigeasy@linutronix.de,
	martin.blumenstingl@googlemail.com,
	linux-mmc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	neil.armstrong@linaro.org,
	khilman@baylibre.com,
	jbrunet@baylibre.com,
	yinxin_1989@aliyun.com,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH v4] mmc: meson-mx-sdhc: Move IRQ handling to threaded handler
Date: Thu, 17 Dec 2026 17:03:18 +0800
Message-ID: <20261217090319.409380-1-shanshanzhang711@gmail.com>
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

The primary handler reads ICTL and ISTA through regmap. Since the
driver requests the IRQ with IRQF_ONESHOT, the primary handler still
runs in hard IRQ context on PREEMPT_RT. The MMIO regmap takes a
spinlock_t, which can sleep on PREEMPT_RT.

The IRQ is not shared and the primary handler does not need to mask
the interrupt source. Move the status check and error handling into
the IRQ thread and provide only a threaded handler. Keep IRQF_ONESHOT
so the interrupt line stays masked while the thread runs.

I found this by static analysis and have no runtime trace.

Fixes: e4bf1b0970ef ("mmc: host: meson-mx-sdhc: new driver for the Amlogic Meson SDHC host")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
Changes in v4:
- Keep the initialization of cmd at the declaration.
- Put the handler on the first line of devm_request_threaded_irq().
- Fix the IRQ context description and shorten the commit message.

Changes in v3:
- Drop the use_raw_spinlock change from v2.

Changes in v2:
- Merge the two handlers and provide only a threaded handler.

Previous version:
https://lore.kernel.org/all/20261216094840.149097-1-shanshanzhang711@gmail.com/

 drivers/mmc/host/meson-mx-sdhc-mmc.c | 23 ++++++-----------------
 1 file changed, 6 insertions(+), 17 deletions(-)

diff --git a/drivers/mmc/host/meson-mx-sdhc-mmc.c b/drivers/mmc/host/meson-mx-sdhc-mmc.c
index fb49ea71289e..424b8e51ca6c 100644
--- a/drivers/mmc/host/meson-mx-sdhc-mmc.c
+++ b/drivers/mmc/host/meson-mx-sdhc-mmc.c
@@ -538,7 +538,7 @@ static irqreturn_t meson_mx_sdhc_irq(int irq, void *data)
 {
 	struct meson_mx_sdhc_host *host = data;
 	struct mmc_command *cmd = host->cmd;
-	u32 ictl, ista;
+	u32 ictl, ista, val;
 
 	regmap_read(host->regmap, MESON_SDHC_ICTL, &ictl);
 	regmap_read(host->regmap, MESON_SDHC_ISTA, &ista);
@@ -546,6 +546,9 @@ static irqreturn_t meson_mx_sdhc_irq(int irq, void *data)
 	if (!(ictl & ista))
 		return IRQ_NONE;
 
+	if (WARN_ON(!cmd))
+		return IRQ_HANDLED;
+
 	if (ista & MESON_SDHC_ISTA_RXFIFO_FULL ||
 	    ista & MESON_SDHC_ISTA_TXFIFO_EMPTY)
 		cmd->error = -EIO;
@@ -565,19 +568,6 @@ static irqreturn_t meson_mx_sdhc_irq(int irq, void *data)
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
@@ -833,9 +823,8 @@ static int meson_mx_sdhc_probe(struct platform_device *pdev)
 		goto err_disable_pclk;
 	}
 
-	ret = devm_request_threaded_irq(dev, irq, meson_mx_sdhc_irq,
-					meson_mx_sdhc_irq_thread, IRQF_ONESHOT,
-					NULL, host);
+	ret = devm_request_threaded_irq(dev, irq, NULL, meson_mx_sdhc_irq,
+					IRQF_ONESHOT, NULL, host);
 	if (ret)
 		goto err_disable_pclk;
 

base-commit: 7cc687aec9c3ea7a341d9e3f691266c67ac5c2f3
-- 
2.43.0

