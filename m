Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813523;
	b=NHkcNi2NC+LJYGWPsIHUUPSpQEL13H8Cj2V9k5VmmwM5+yQSRS43jHimpdZ0uudUsSUx
	 GsQx//5BmiEQOHuxMIKXLjtEgdtBRuQP1IuRQgnunxtq2po+KJ8MY41Ky7zAohp23ZQ8c
	 FUldb8cWLS5WHiTF9IIvexd5cOB4E8wBevBaUZT9IjRvoeoySgkruE4jz0WwugIqKnsq0
	 JJ2AtxaIjf9paCXmCe0/OXFYxYisLXldzjWI8kRzbp3ftwZj+PdMCBq62wzxVUPwPtmNd
	 OvfhJ8K5w9DaNv1zf7aIXUB925zzOM9aoJKZaxSNyUcwo+vsYNihcvNkxbiT8ApjcHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=cQ8MlMMtFxsRURfGU4y6Qa9XG+6W9p6dDIKztrjyriU=;
	b=D/6KCd7VgeCSYlJ0P2txTk29+Trb+ExSRNj3taENyBEW0d2Df/PmPMB0szs9MnNZFZTy
	 /5vxbz0CyqlCMzh9UJlS9sqsh1N8imaHYOsRXLbYJB44IW3a6ZhA0x2t4vXOtTeL+tzKU
	 hrSqJv6Rj7fNKDOXjFrr+KnfsxdrasFD6ekM+MQrpenYycatHQ0eTsDcdgi7WWR67WFkA
	 XZ2TE3MM6RZIhDRpKvk43DAdfr03iLL1X/bZgAmmbClpR3//wT0WK6m8bLpWyfk1KWJ77
	 JlPenRKeVdyXrseBgAhEMjj7mfgx91wvcuaPH0RQaqIPpOZZPplWQ5U3wK1NHdPUq9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Qte/kMCo";
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26EEC606A32D
	for <linux-rt-devel@lists.linux.dev>; Wed,  9 Dec 2026 10:52:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26EEC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qte/kMCo
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f0634667aaso10428345ad.0
        for <linux-rt-devel@lists.linux.dev>; Wed, 09 Dec 2026 02:52:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796813522; x=1797418322; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cQ8MlMMtFxsRURfGU4y6Qa9XG+6W9p6dDIKztrjyriU=;
        b=Qte/kMCo36aTtxXrE8S+VoKhIii561Rtrq907fAwyg0/3UBm3nD2q71kVbsaN0XeGj
         ZlSfFbhDrXCmsHSrlY+E6i30jhcsFLH3+Ddsk8wkVcOBNxHmULx6g6RAPgSW9cuy9Xz8
         YHU9Jq6QY+XNSklWIEUCVK2ULOKww+WCi97Y+4TIaQTaixW6bOnCOqu719DzCSbyzOym
         tfFJwc4vu9a8eQmtxV62Sf9Z/hMTxGCEcvJsfnC6Li6xbqlJntcVQ97HqWHujSiKMfYj
         5aQdklxBPbPBm6crSpQK1dgJiDlMIXk8d33SpRRGVC+xFN2JhcrzExM5quw5myZsSvSY
         nIvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796813522; x=1797418322;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cQ8MlMMtFxsRURfGU4y6Qa9XG+6W9p6dDIKztrjyriU=;
        b=q8OP07DPZ6EvKjyVovFYggbosnnU7iZ5md5r7vsjYLFbkkwkCXb6eHhGbfZuf1tvVZ
         KFyFHf/tSL0p+1uWI6KgfkMPH1zzfJ5NVteWWW6O10mB43LXv4dIZt68k+yEXZMd9msx
         ARGOd2kJBjIjaYh8D43iNyGsb9fj8CilCbM/6heaZoRS7Pp3u0BPs9LAnGTm+y5odSWZ
         2C5VB7stpHxBswQLzS0Z7DICB86dZLNtRt/Fn5+7HZS/GutIUCG/NRzlI0gYKpqMYE/F
         3hV+EXXUsvwhA5Mu/NnFF4BLwY6yUtDuAID4Rzun7j59eNg172Ify95PZOPvjMKR1N8N
         Po/w==
X-Forwarded-Encrypted: i=1; AL+hErFs8fZ3zDi2IgJUnDQOsOSoRBkSgawWY5aRd9sIoZb8ulI6o87WhmFCbL77G2Vh76Tb2QSc8ZLL+2j+ENG1Hg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHZGwxLejlf5Dcbhi1LJJ1sNQYVsK2pViUkTH/vX2FWa1H/auoe
	7PyKxU0L7aLpTpmiHS6fRZo8jRqdz4kBrqcXoazNXRXpQxlQa7/FQlZy
X-Gm-Gg: AZFdTZd7K+9YR835Beej0HL6whnDB+G5GpL3jA3m1L7A5O95TseuYCoEtuwLaMHR5ci
	ZFtsXJUF5vf3UwC98T7ES9wKJ4Bcz0K56wFHXfN407M+fMw8XdJ3mXYvSHLnFr+sMBDm+awmT1k
	xBwUslhhzn1AAJv+a83KJQ6bqDOuYsr5NsnHzDApu4/e9xgIEKbyhwp0KBIJsTsJwtOmBw4n+kZ
	KOV7Kw8xsssIdSWohlcUMPzH2d9SaOK9n8BSRCdvk9KDzTjVxmxxrYdrS9BnZs1GJ3pIuw14ztw
	F16VbkijWC0b6hdeCKlq+XTrshQOwh9LWWcDzAWrBOfj37xaMXtbBz2/55xqV3I+JW6FSm7Pd6b
	4iM498FsbZbqbtPhh+9SVIUW5s+XzyQI57M6iuFdQUAw1y3ZzoKUWfNgFe4FSLFb5Vb6Py8w3Rh
	AAoByXX5IXZjmfMHrAE+s9jmz0PzJXegch17HveSsgqTUGz7x0J4jWZy8N8+XcNNXWx2G6r5Wcj
	To0kuJQbABGWLG7HjN2uF6aEvpU9A1Ogh1u7KxsmPjEd3S1NSlDK2vqKmyqqc8PVJ2TKKP7yU4i
	VqvlmBh6iWGaoJ1tLh5z/lHZLISI1HjRX88k8lGg
X-Received: by 2002:a17:903:fae:b0:2f1:185d:b2b3 with SMTP id d9443c01a7336-2f3fe7d3456mr44559545ad.15.1796813522448;
        Wed, 09 Dec 2026 02:52:02 -0800 (PST)
Received: from shan-YTG-XXX.. ([209.33.160.121])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3de237sm13835435ad.50.2026.12.09.02.51.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:52:02 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: Ulf Hansson <ulfh@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Xin Yin <yinxin_1989@aliyun.com>,
	linux-mmc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH] mmc: meson-mx-sdhc: use raw spinlock for the regmap
Date: Wed,  9 Dec 2026 18:51:52 +0800
Message-ID: <20261209105152.260987-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209081634.ZQ9pFasM@linutronix.de>
References: <20261209034654.237594-1-shanshanzhang711@gmail.com> <20261209081634.ZQ9pFasM@linutronix.de>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Sebastian,

Thanks for the review.

On Wed, Dec 09, 2026 at 09:16:34AM +0100, Sebastian Andrzej Siewior wrote:
> However, this has been like this since day 1. I don't understand why
> this is split into two handlers. Couldn't this be just one?

The primary handler only reads ICTL/ISTA to identify the interrupt and
wake the thread. The threaded handler then does the slow completion
work: meson_mx_sdhc_wait_cmd_ready() polls with a sleep interval,
meson_mx_sdhc_reset() uses usleep_range(), and the driver also unmaps
DMA before calling mmc_request_done().

The IRQ is not requested with IRQF_SHARED, so I agree that the
ICTL/ISTA decoding could move into the threaded handler and the primary
handler could be NULL. I kept this patch as the minimal PREEMPT_RT fix
to avoid changing the interrupt completion model. I can post a separate
followup for that if you prefer.

Best regards,
ShanShanZhang
