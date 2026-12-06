Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796549038;
	b=3T9wByKaKMhDDXI2fYZEFDUUbUVkkUAbYYGWWVJ2Q6g9Tr9Ewujca22RORIeMOV/zvLM
	 J3fWyBbGw5ENRNzkuiQpb3Hl04/ewLx+73WrQH/zBlCZw53FwqlR/sZM1CK3R8OiA5SK0
	 B8l11i2xqI9UhUItDkc7a/P5QxXM/t7p/HboVOlJ11ltiPh9ovNcI9xHBj7cS/MJu3gfS
	 GOehJEAezkC0vsTeS+thcwFxU8NqQ9HjOsHOwu95ihAiENM9aGpM9sZRvwl4uo3IBOOXo
	 H9mcQplOZ3NieDHV81QsfVPf8Etk/yrECSwTa8Zg3Bptx2/trvi2CoLiwQ/HkFtMdYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796549038;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OH8H8ldvfQ1otgIRk3X8zOh4NraoZm4FP/ti4Y30NJc=;
	b=c/ZfqLMqCIM96zHkxyPCsJwE99uXHbTPbvhtmI3yxSyIgOnBtpeSxWUDpBAJ8AgJ1bzd
	 0Jfneb0YIZU+GGGXVHYHRSFdxu9rmMV0zHmudc6Ao2Fy0FCf/VPLE9/5oQ4YJQ/xd4ykW
	 V52fmiMRqpjWmh+qJbaEkytxSva3G6JnTvujklfQjD10JUnuDUmC9B74qJolRdn2wNbxE
	 siBDrvJBM0Z5zqtbuZqK/CKGHRAkdTg61sUd2YAkNF6ZBSYb8j3pkU4e2g9qJzAKJIXYP
	 Q7j0G4z4qEmdaEp7i4UMDcZqS/GCcgIerw8fk59S4ygUTsnufQDljPznAOnvmNaWW+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GBtvSpTa;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBE00606A339
	for <linux-rt-devel@lists.linux.dev>; Sun,  6 Dec 2026 09:23:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBE00606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GBtvSpTa
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f04ad2c46dso12360725ad.2
        for <linux-rt-devel@lists.linux.dev>; Sun, 06 Dec 2026 01:23:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796549037; x=1797153837; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OH8H8ldvfQ1otgIRk3X8zOh4NraoZm4FP/ti4Y30NJc=;
        b=GBtvSpTalUS1MAIQhPPnryyHJTH3U3YiKm4lTf3eVdDf2JEyt+jvRmiHLtivT9aCBi
         qRsTB+ZlY6N/X2g3rvj3oN335VBe+FoNpF4V/FYdUvY+qWCNrTaYMKZWckgIsBBcpZM6
         jmmc1DyMPJfNdmSeZUz/BEYg+Vc7MnzySvBjNnMFV9dS5cYLqBoPzmxCwvB8Vov5KR/G
         +xXmXt16stXVzO+ffKvvm6Kgvij8l8y6sZGMEkL2mnSWniQib84z2uP/7fYQHKzlSZez
         mRbvZg3PNriyUWksOBar5Z15GO4fcaB+LEk1q2Tit/vuqOU6vXkeQYSvDPCC+Tm6coEe
         hnhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796549037; x=1797153837;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OH8H8ldvfQ1otgIRk3X8zOh4NraoZm4FP/ti4Y30NJc=;
        b=b579dQQ/NS9Hi7x4TPOXRLY1JVgg6lXWedhRR4jfNfaEhWaCvyp6koHLznoCNpvhfC
         Wuvz0Lea0UfVdqGEufgS9X3KyJodRfPLw8nJ53Lj/cyqE6MorsBYgftDaUiSNFGhy8QT
         eg/+pShb3Wf8YfGC5EZJl9OIzu9fvaPOpqSBmLk14PGKnRPwIYLsGF5t/h/BKT00AeuB
         HLd6HKBXg2FlwtitratmGtjLGRBWekP73JnQF6z3ss97cMHhb+8crPuN2c8S+6paQWmt
         iDByD9ZhgBVpMSb+lrpnNKMKw/IQJD1kdtYlbuwqG0n6BZ4GNt8NtguvELrePwoXcq4c
         TW5g==
X-Forwarded-Encrypted: i=1; AL+hErGqBx7QS22e14WejJqPo+g8EDSkqVtXUmwpZXjs2fM0UmtFbZXsT5/CwxEmZoODz8TddM7l96sUZYLx78+VyQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFcv36BcdZLUnVxeS3RUTeg59UqfzldtI8Gu/DlJ9zx2cxmDFD2
	FHxVNe/onwWbzzgcuabl8p2zIVX37uzx8bXfJ/4CdYAW2voXxoUlfISJ
X-Gm-Gg: AZFdTZdodJOiD2FoGYX/7NJQ7y6ECcoAavCyBoBa9+q/IxdN8ilZbdkCnQTQ9D4d78L
	Lo227tP75v1TNKEw6REQTzf1rxVYieUB8ON/P9h3pL7jBpPv+gbk9u5q5z8gaWy8weVqKYDFRwC
	yLdeA4aXKNOD9LSURlfmKLMT+D43ibaylM1l9goMk7zJLuglfG8qih4Y3zLK0PxWLL9ALyAlkEM
	5UbSBG40E4da3vZPZOkbzMXdiMht0pNP/HeFRiiVSKHg7qeCrqm4CyTI5HcIjHZahRnODQSTVst
	STpiiAESJC2h7ov3Ey0I09UT33oKWH6Zx3ewikmqJwQ5ziPp6SZ509jdUhcxJkL5oj5otFF/Mhc
	CUrODcancm72UYe/WdSTy/JftW97i0FF3pMSPqi/O1UbUqUMmeHIUxrErZv9BEeh1pjgt8HF65q
	ry+VAWgzJjLGJjpahhCUILYSoR+Zv+gVyabK/msbspqrOoob++OkURI4+aLlWWN+UJx2Bv8Xgw6
	KWK6Kd6QxPNQed1xTKedKGSqFck6/flrPK0/9VM4zi/I1yozbSoVNB/NGv/votAQ4NMQGh8xtno
	HxMkN9G0RvoqIZAq9at9mRr8k59wJ7RHm6HaF0v1Z+8lakLqOPiBd9myelf9e6/KqIlKeqRNiPV
	zCyRv5F1RdWTSrqwdFFgGS7tQ9WqJUHTLBJmCoVs4shsd3x4rJa9FHv9iwmUPqDQSFEL6kXOymz
	Q5SA==
X-Received: by 2002:a17:90b:3c86:b0:3b3:fc1f:a5c4 with SMTP id 98e67ed59e1d1-3b5e06924d6mr6265030a91.20.1796549037288;
        Sun, 06 Dec 2026 01:23:57 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6166c7c72sm4475512a91.3.2026.12.06.01.23.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 01:23:56 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Gregory CLEMENT <gregory.clement@bootlin.com>,
	Rosen Penev <rosenp@gmail.com>,
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Rob Herring <robh@kernel.org>,
	Thierry Reding <thierry.reding@gmail.com>,
	Ralph Sennhauser <ralph.sennhauser@gmail.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	linux-gpio@vger.kernel.org,
	linux-rt-devel@lists.linux.dev
Subject: [PATCH v3 5/5] gpio: mvebu: report the PWM line's own enable bit
Date: Sun,  6 Dec 2026 01:23:41 -0800
Message-ID: <20261206092341.951083-6-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206092341.951083-1-rosenp@gmail.com>
References: <20261206092341.951083-1-rosenp@gmail.com>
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

mvebu_pwm_get_state() reads GPIO_BLINK_EN and reports the PWM as
enabled if any bit in it is set.  The register has one bit per line,
so any blink bit on another line of the bank, for example one left set
by the boot loader, makes a disabled PWM read back as enabled.  The PWM
core uses get_state() to read the initial state of the PWM, so a
consumer then starts from the wrong state.

Check only the bit for this PWM's line.

Fixes: 757642f9a584 ("gpio: mvebu: Add limited PWM support")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
Reviewed-by: Linus Walleij <linusw@kernel.org>
---
 drivers/gpio/gpio-mvebu.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/drivers/gpio/gpio-mvebu.c b/drivers/gpio/gpio-mvebu.c
index 0672528e97dc..bfe4721eaa9a 100644
--- a/drivers/gpio/gpio-mvebu.c
+++ b/drivers/gpio/gpio-mvebu.c
@@ -720,10 +720,7 @@ static int mvebu_pwm_get_state(struct pwm_chip *chip,
 	state->period = DIV_ROUND_UP_ULL(val * NSEC_PER_SEC, mvpwm->clk_rate);
 
 	regmap_read(mvchip->regs, GPIO_BLINK_EN_OFF + mvchip->offset, &u);
-	if (u)
-		state->enabled = true;
-	else
-		state->enabled = false;
+	state->enabled = !!(u & BIT(pwm->hwpwm));
 
 	spin_unlock_irqrestore(&mvpwm->lock, flags);
 
-- 
2.56.1

