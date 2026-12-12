Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065498;
	b=PMpOsnYrmJ/6dOPDFg+Rc1eFDJTGZT+zSEFs1QdIE0NNdu2DXo8sbWHJOUpMfgtG8pCK
	 9EUZqAKxUcUNd8SF0IdjqIp+dK3V6o7xbkWFUVlA5qvpNJbiR5KnBJ0vXrbUFHfC7KP2C
	 jvy8PDr0ivIJLoY+0rD1j6mGGUp4tvLdaCOxDsdL2nSTE7e7BmNWZU5yPiwdrAAxJEyku
	 Je2CoYWQTFDyT/9nAS2JUfaesEdvwvXV9Y8Id1RVaodC5PNcj4hGly/V2sSqFzisPjbSh
	 YQqZzec3eU70whzDOHNs2LCBiBED91vLtFAfvlekugNb+YuuU1VHMR54Xf8+Xws8S+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7fZLEfQSeibqDYPs0Wr2qXCG5FzOdtrYQMYdFGxG2uU=;
	b=bUWFphtvBpG91UhH0/Vtt38Hm+QP+WDFL48NuRtgae/XMS68+s9woAJnDU/J1dIMFteY
	 /2WXtXjr5m9/g6FhRUrGATUbNRPDBVb00eE+X6aOTgn2n+RJmbh0f+uVBU4tjBsavHZ8A
	 72Q8C+tpvmCcBINt5Qg7X+1QdvlpYSmo3C68JMQ7DqNV4GeTftbtqYjPM/chUhBV8wnA6
	 1dyaRtjkiabngmNe60cqYAUahF3m0tGyGb/yQlaEldKR07/c7SqD75P+qk2E5rht5YBeB
	 LmVStcF3I7LEbcCmWlZvcjA+4/K17J9FUh6HBPVCDZJLNDHX9eW1TiRpOBk96xR5blA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W7qsidVH;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F1CD606A334
	for <linux-rt-devel@lists.linux.dev>; Sat, 12 Dec 2026 08:51:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F1CD606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W7qsidVH
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8dfbecb6b2eso914629b3a.3
        for <linux-rt-devel@lists.linux.dev>; Sat, 12 Dec 2026 00:51:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797065498; x=1797670298; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7fZLEfQSeibqDYPs0Wr2qXCG5FzOdtrYQMYdFGxG2uU=;
        b=W7qsidVH99ctjhXGYRNiE4pv5XXSWUet3+iDkzVOAAKHs+k9AnjJFTDp976wSYIKnw
         uduNY70ea+AkBnTrRk4N1ohbDFLRbX1SZv0oKgsO185YLK8JBiIYDkadJUKeDUCWd9Lz
         dALs/dnUgoFXysZzonBLW6K5zsniJ6gbitWFD5lqesG2QBuPt7VRktddyZgbv+WFl0u/
         RqbySvLf015Zzen082xTsLtGoI6mQRDfhF5myYvrW7j0U/cof0j/BHIYQibPyeqC6/i0
         K7sh2zS8/MkPd3saezYWR8zxZRf448R0IgH46NT12NDqax5gm9Ig2fCrNqvlt8U83BDv
         Wl9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797065498; x=1797670298;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7fZLEfQSeibqDYPs0Wr2qXCG5FzOdtrYQMYdFGxG2uU=;
        b=XTY5ywgUyhCDxXKSwiBmMzlz3HkLmfFwOCkEOZP/xxfDvbgy+7FDJoJ2gOAnbQdEDK
         sexV8KmOS5nW0zQNqtfPThl4NTtq4ZnHStN/7fTsrhTEpc6rif0Y94AhhvI2pvTo0TkV
         IDbugRJt3SwRq/pzZWUih/1t18KcKZSFeby1Ol6hujmvEN9f/jecBuxueD3Xn1xRAKrs
         374GU5p+hdK9LwtXZcw5NT9DpRYYdLT7QIc9/nCQQkWGE97XYdPLbccVTkgBMiU2Lchx
         KF8tZW0J7Whi6oETZgM29Qg0wVWLO0OCw5F2R9dHnT/qv92XmmSnSqecNpVl+GPLe97+
         pZEw==
X-Forwarded-Encrypted: i=1; AL+hErEeYXqFTUbEipddV1kUW9EwvmQeLbqVoFg3sC7UAVhVmv9otmZjJDXKkg9JRpNzYXAKU8OHvVKwPGncM3JuGw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFS21wRUw7vn3CFLsIIGjLpARf+zKwe2R2H2Wghq4vSuRy7FJqk
	JGJ+nglkI0dLtjjjfPRyGT/neAhtnEmHLRomn3VlpiVjgZ+2ZsS0hoAW
X-Gm-Gg: AZFdTZdsbL89BNmYtJQt5n8wTy+9DiZE1b0IRMvCxHbv2O2idaBRAjp8sYsnu/v/ZkT
	TkH972nfY0qlAuZm9nqss5KBaQLUSv2kGz0OP1S8aIv5zicrMtA/2uGKjiKha1NB7C+gqvtbFdb
	S9KqltbfEYpk0y6atmADo28Q1/E5bjFp9P5Sues2ScfPXxJo+uyMnWGcNGM/mxButZbjExr2y4y
	tk2RT76vdSEHOg6jE3/qqlz9tT+eGKLYElJZqRqfPNkfAT8YukTI6fi6161/mNA9Uu2Ngwe2fcQ
	fFE5t+OIsmcYVVQsf8bw3IlqkonpBXOLLvIzHOmxkSt4nN6zFbZmLVug94nQ5EGeiZrAaXX6iIw
	xVjYrqInbCCpvTkCI7UFRH4PG9xm1s8u6SYhd+AZThqWqZyO2ow57w0kJvk3b7Ur+t7N1Psvrbj
	2Lz/R/xvrV5Zy56CA/QTuCm1i+PSexKZ0Cq0ttMtzJ364acLt2M4GJm2OrwrWB9Fx25lz+eYXZI
	dYLW0XoOiPXTa3vTDbB/4oBpSQJLFWNckhOHSCOgTh/Gjt0zhBSBWNwNkn/cjeOh6TsdpClsB7K
	/8qdNzQNwONSxJZQiQa8O+xpY0zoqssdsvyPvir3
X-Received: by 2002:a17:90b:5348:b0:3b3:b595:2473 with SMTP id 98e67ed59e1d1-3b8e066ea99mr919700a91.24.1797065497675;
        Sat, 12 Dec 2026 00:51:37 -0800 (PST)
Received: from shan-YTG-XXX.. ([23.151.104.235])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4ad4943ffsm1806125ad.6.2026.12.12.00.51.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 00:51:37 -0800 (PST)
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
Subject: [PATCH 1/3] spmi: hisi-spmi-controller: Use raw spinlock
Date: Sat, 12 Dec 2026 16:51:16 +0800
Message-ID: <20261212085118.67875-2-shanshanzhang711@gmail.com>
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

The SPMI transfer lock protects the controller registers and the bounded
MMIO polling loop used to complete a transfer.  This operation is reached
from PREEMPT_RT atomic contexts through child PMIC drivers; for example,
the Hi6421v600 IRQ chip callbacks run with the genirq descriptor raw
spinlock held and access the parent regmap, which forwards register I/O
to this controller.

On PREEMPT_RT, spinlock_t becomes a sleeping lock, so taking it in these
paths is invalid.  Use a raw spinlock because the critical section only
performs MMIO and never sleeps.

Fixes: e562cf3aea3e ("spmi: hisi-spmi-controller: move driver from staging")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
 drivers/spmi/hisi-spmi-controller.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/spmi/hisi-spmi-controller.c b/drivers/spmi/hisi-spmi-controller.c
index 122140b97579..e9476ee631cc 100644
--- a/drivers/spmi/hisi-spmi-controller.c
+++ b/drivers/spmi/hisi-spmi-controller.c
@@ -75,7 +75,7 @@ struct spmi_controller_dev {
 	struct spmi_controller	*controller;
 	struct device		*dev;
 	void __iomem		*base;
-	spinlock_t		lock;
+	raw_spinlock_t		lock;
 	u32			channel;
 };
 
@@ -147,7 +147,7 @@ static int spmi_read_cmd(struct spmi_controller *ctrl,
 	     ((slave_id & 0xf) << SPMI_APB_SPMI_CMD_SLAVEID_OFFSET) |  /* slvid */
 	     ((slave_addr & 0xffff)  << SPMI_APB_SPMI_CMD_ADDR_OFFSET); /* slave_addr */
 
-	spin_lock_irqsave(&spmi_controller->lock, flags);
+	raw_spin_lock_irqsave(&spmi_controller->lock, flags);
 
 	writel(cmd, spmi_controller->base + chnl_ofst + SPMI_APB_SPMI_CMD_BASE_ADDR);
 
@@ -172,7 +172,7 @@ static int spmi_read_cmd(struct spmi_controller *ctrl,
 	}
 
 done:
-	spin_unlock_irqrestore(&spmi_controller->lock, flags);
+	raw_spin_unlock_irqrestore(&spmi_controller->lock, flags);
 	if (rc)
 		dev_err(&ctrl->dev,
 			"spmi read wait timeout op:0x%x slave_id:%d slave_addr:0x%x bc:%zu\n",
@@ -224,7 +224,7 @@ static int spmi_write_cmd(struct spmi_controller *ctrl,
 	      ((slave_addr & 0xffff)  << SPMI_APB_SPMI_CMD_ADDR_OFFSET);
 
 	/* Write data to FIFOs */
-	spin_lock_irqsave(&spmi_controller->lock, flags);
+	raw_spin_lock_irqsave(&spmi_controller->lock, flags);
 
 	for (i = 0; bc > i * SPMI_PER_DATAREG_BYTE; i++) {
 		data = 0;
@@ -248,7 +248,7 @@ static int spmi_write_cmd(struct spmi_controller *ctrl,
 	rc = spmi_controller_wait_for_done(&ctrl->dev, spmi_controller,
 					   spmi_controller->base, slave_id,
 					   slave_addr);
-	spin_unlock_irqrestore(&spmi_controller->lock, flags);
+	raw_spin_unlock_irqrestore(&spmi_controller->lock, flags);
 
 	if (rc)
 		dev_err(&ctrl->dev, "spmi write wait timeout op:0x%x slave_id:%d slave_addr:0x%x bc:%zu\n",
@@ -298,7 +298,7 @@ static int spmi_controller_probe(struct platform_device *pdev)
 	platform_set_drvdata(pdev, spmi_controller);
 	dev_set_drvdata(&ctrl->dev, spmi_controller);
 
-	spin_lock_init(&spmi_controller->lock);
+	raw_spin_lock_init(&spmi_controller->lock);
 
 	/* Callbacks */
 	ctrl->read_cmd = spmi_read_cmd;
-- 
2.43.0

