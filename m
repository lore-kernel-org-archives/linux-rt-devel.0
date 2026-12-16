Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413245;
	b=ZVpOqYRXfe5YFnHsqviSR3JKVzhHyVxLBOsDa2kaPNAFnUGbIi+099ko47sIDPkx2oeb
	 jBK7D7anFnWT/+pF4eMtV1uy5muVbO51km+OzqKkEJFsUQISGhAa02Gvx/CABZivo3MKc
	 RW+c8Y1l+LGeTA+ZHbGGaYWSzRx8pQMkghGVIjUiPZ3n/K4mqpReRgwmmZCiuaiT5O0D8
	 D7JhwrrVINkzTRxe8KltOdrnrgrNIsP77Ss/ftBw66CjvqVofc00TWIvWjqFps8jDMou6
	 TgH5xMtqsu+N6OY306MrEuPJHbS4LwoazWjQQKlzyyFNh1QNz5M1Hwt8iTlz7VkkVhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413245;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1o58thkK2cZSV22G/HR4c2o6NKHWf3P0NC27qDSn4q0=;
	b=Ep4pwElwsZYfWZvURItmNi2PeObkHLcX5tmHi/AKTR5/05esZkYu7kKG9XtcsJWakbhr
	 h0HZ8+Ytqg8MPdizY4Vf/kr/jouGoPtEYF04vrJ/b5RFsR8e4KxZCKPJjCsvycar8Uysz
	 Mtc/3zoDAmhU4RXhWBZBpVEQ7mJ8MCDa94X/8OqkoJisVyfYfdqBKyDHOpTD+K6sV+sxC
	 Nai3Z1UL/o2/wJSAWxw/0G7g3k7D2pPeTfMX7/QA920pDuxtsQ7RgfrIi6iD2oWGwOi1o
	 TfAdzLLhiaBAwxpzc+xoscpj4BYb3wySHkEcXU61otn4NZlf+ugY29HQu5xVMgoL5nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y3EjThZZ;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ED95606A324
	for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 09:27:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6ED95606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y3EjThZZ
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce14d974ca7so552980a12.0
        for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 01:27:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797413245; x=1798018045; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1o58thkK2cZSV22G/HR4c2o6NKHWf3P0NC27qDSn4q0=;
        b=Y3EjThZZjsJfvrXRh5vPXEnofJgXEg3JLmSucUl6pYsbCr927KFnD20ZmFoE7ZdtU8
         eGeHAjYLPTAquXqHCPax8p8G0F4X4m5AzR7b6VWLtxvVD0mSiyp+YtUOqbQTCh5He8/D
         wxpriaNposOqwLrTNl+CPz4T0r3GBoCsTevjRHKJ+ha2zBgZPH3+dUUSbsYEumexDmuu
         Q26qe6BzKLY16Embw0rwKM7MdIjBsOXfdyr/cfnol12syyeTd/dGOOSvIC5ZOFTB14dg
         3ghb1/q+Fo53f79eBAy5TCe8TusDvsK04ME829kBENjXd9ZfAR0fYx5kPO2N6Ee5hF5v
         jPnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413245; x=1798018045;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1o58thkK2cZSV22G/HR4c2o6NKHWf3P0NC27qDSn4q0=;
        b=pn5beYBoE7cbKIlKneMVM9/RAtWrWsvGvvvXohwX2YRtlwUcU2jswZ8mkyIWnIjv/B
         J72E436J/gdU81O8D5qikVvJZTNaRCGlGldSUZLD745dhFGAEn8yUHg8AZkzp6QWWX4k
         /j8kYZ8WvSE/XdxdoAsM+AbtxqFOfIUxByF6RstG3H71yFqSSCcHpXlgT8rXt834bHYC
         MaVKpmywMSVjvz4kvH7qtOlmRh2b/JOi5vvZXsqW93aeBtTcU/ktc0ZmBD+tSaHeH/pp
         lZ8yXz2in4POAgabxW7Tc1Ugs401lNEuIdIyYSR+YYVuoD17cij6eV+e13Uae7XFp6OI
         eDMA==
X-Forwarded-Encrypted: i=1; AL+hErFTK3Iadu7bD90WVR8r6ioKMEy9pE/CIQys0Rh12vMtwG6/mARgfrCH0XaKe48YuWa3vgSH78+coGRCTF26lg==@lists.linux.dev
X-Gm-Message-State: AB4q+uGJFP8XZBsSMN/2icstDtu5GO7KDjwlDojR6tDwftGCH6Qo+h2u
	wwvbNumuQrv6Y9ryyaiyzDUCT1vhc7wYcDnS3cn+EZFrECmuWtirrBDN
X-Gm-Gg: AZFdTZcw0z7Tdqjpmz8PfTDGeKfGKEQrvy4QrMAg2ZLeIiYN/HlBQhb6jBn5A5PCjTm
	eatmnhsXBkpk2UXetaewvqBIlDJo1z8XxnGQR7+QQNyTq5BfUsGQZjeqNzzJcCSIgBtWZ3GnbbD
	rF2tW4U5pbtMZwisybaAOh5tmCLQ29iu7fkxpvBUfL4U/R6ZkYxqsStMtKyLdATDct3/qp7C5YD
	c2YjkYBvifoy+yYgRxyYZ+w4P5gsHFaZpP2FeXZr9ZTenPhBZ6DpjhwIn8r1UnP02KDCLR3SvsU
	V3s/GBkYZ3LRIqhVp83wfB3m0MQIhfpehMVgBZLDeqxdapyFy7L7T44oqRN0cxIMeMvrAJyfupi
	bhikhZL8EfR3ahQNYS6Yc5FZ9xjLIQTWbf62qPeWbARLJ/NuciHU0n13sx9im3MY272N+dnvRAv
	XV8w6zk3DtxZFbmSRRfHLQlmv9UMvRuqKcrxTlAiJ2fg9ll39az+p9NSrpLIvnPd6sKjfhkXYIz
	6RPX5YgO3hcdRjxE4GmLUuavNq4I9ZaNaT8arhWbjh24VCNoHFncwFOLMq2Hvs4zTnjMjsVz9YR
	P62kTROUXbMVPQpOX85SgoBeigjYOOyoxx4S3fyb8P58aQuvc7MkOsA3LqTp
X-Received: by 2002:a05:6a21:8201:b0:41d:5a39:ec09 with SMTP id adf61e73a8af0-42831cd2de6mr2063361637.89.1797413244758;
        Wed, 16 Dec 2026 01:27:24 -0800 (PST)
Received: from shan-YTG-XXX.. ([64.118.131.22])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf7d1c1sm1823133a12.22.2026.12.16.01.27.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:27:24 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
Cc: ShanShanZhang <shanshanzhang711@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Lee Jones <lee@kernel.org>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>,
	Benjamin Larsson <benjamin.larsson@genexis.eu>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: Re: [PATCH v3] soc: airoha: Add EN7581 GPIO system controller provider
Date: Wed, 16 Dec 2026 17:27:05 +0800
Message-ID: <20261216092706.126264-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <ayACBAA_RyujMvu7@monoceros>
References: <20261209124817.322096-1-shanshanzhang711@gmail.com> <axnG1S3C390grrCm@monoceros> <20261211051729.542007-1-shanshanzhang711@gmail.com> <ayACBAA_RyujMvu7@monoceros>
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

Hi Uwe,

You are right, and the tag was my mistake: your v1 review only asked
to drop <linux/mod_devicetable.h>; the provider design was not your
suggestion. The tag is removed in v4, posted here:

  https://lore.kernel.org/all/20261216092244.125599-1-shanshanzhang711@gmail.com/

Sorry for the confusion, and thanks for catching it.

Best regards,
ShanShanZhang
