Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797155158;
	b=TrMPjr1QJYJ2Z5zRP/UqGq2f5HCvxgqZeyrZ7xfOmNynNNqwk6GYK4Hh0WL82364zcQ4
	 Z/w3KNfdH7EAIzZcEcupbn8/b2fPCUczSbEf1UgkYlFW3ZRKa0GrmBoNf7TF4ev6RZk8W
	 PMD+pe4HUGvoMm4OubbqmaqUKtsFL4idndm7AaT08GbytO+YR7WOfjSq0UQTCrDWJZzKI
	 N/XlpU/PXiyDeFyBoDrmcxOFP7CkYrLf1gZ2FD7eKb68LroaeIflMxEOGutDdbVPN4thu
	 ZmSlDBKfd7ENrOWfaB/dGLvyGT7SWJRvwgxuq8cifbbKEaJNMcPP6K6sXse7ato+fHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797155158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dwseFGoG0j6CHvcQi/H1T3QkDecl0SzAznBUI9rLpLM=;
	b=OjyDGSEw0KGgowIYjYor29uepdOqDvrb/NtoxCcifFJYhXcoKJnGMV+earI/gA7O+uDs
	 iSoWJ242ZOEUG56nE69dpDBewASUL5EXUK++uHaFBLKVqsJYZCA7JPP/GSpxJWoJiWb10
	 0V9OstU46JQK88dImPkBzopWHoLMFIb8ybeBzuBT+UUDItbpDDSEoMjf/ElE7+UeRaPuW
	 vOLsSMwNRZ9fahLloBq1v4rhPJ2eZJzPpSGAzgnQSvgowWrLgftJRmL7OA6LyfZc1GbYz
	 FmBO1VNaibmyBqZHmO5YCIZArPtV8O2zzocjHeicUKH9Mbm5dxEpFfOoVWgOIEZfK1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LlVvPKtl;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49726606A327
	for <linux-rt-devel@lists.linux.dev>; Sun, 13 Dec 2026 09:45:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49726606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LlVvPKtl
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f4b1592265so4013805ad.3
        for <linux-rt-devel@lists.linux.dev>; Sun, 13 Dec 2026 01:45:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797155157; x=1797759957; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dwseFGoG0j6CHvcQi/H1T3QkDecl0SzAznBUI9rLpLM=;
        b=LlVvPKtlB2OX5xop0NDzWBXwDY49fjoVZPHHOXtWImd0gKO0hEp3w98zI8agdgeX3H
         JJ09qteAw1KiZGEyVI7iEFcoasbGXPAY3KKldUbT9QcAQsgzD9FfK0XlGbUpdUA6aF1R
         PfY/CGloxL5/5Y/B6PEPIwsZsJzJte478Lg0oCkOCApnVBSDHyxiJOT88p64Vn638uvz
         SMEgvl5GJvNQgLuegcXCP42vZB9wRZTNO+31+o+DgQtJi/ZO3BvvoAS7HVxVLpwYD8kc
         PCEx02pbhaJSn50ugiqkqECTQr1qnw6jHRdmSgu2WpHxurmZvHnY3akxxrnmFZtKb7s/
         H9QQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797155157; x=1797759957;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dwseFGoG0j6CHvcQi/H1T3QkDecl0SzAznBUI9rLpLM=;
        b=ggCC0MSXjuaEJ3QyVEddFxD++RjxmmYSGaOkXoYGdPKRi6CeRFPmEC4+eHKs7PXB7B
         8VUn1kONfvTnN4R8TMFtl+7lB1TWooMBMM+kIvMEDNeJe41Q5tjIwG8Q4bDoYh/ACkzs
         RHj5M1m8aj61a0uB75NarjJgKl4iQF1GPzh2/cIT6ZFVbmeTTK7kvP3V1hLBycKhls3x
         L8VOI8g2n4aU/WLXN3ChKjsK+PovtXmvJCyV2/k2+KO30lgYeTqp8fxazKg+aCRXYMhi
         ijwcnvAE6xGp76ZFeyTaxUoI8Rc20R1VJSNmZWkFiY4Ge+oE9wugBsjd0/tBZ57bSfXP
         J1ZA==
X-Forwarded-Encrypted: i=1; AL+hErHmSYZBakvPlhL+ep08kgFrCa1P64orSOqswQPbYJAA4BtBfcHMBvnFopI7fjVJjSH4Y+DEhQzov3ltQfhEYg==@lists.linux.dev
X-Gm-Message-State: AB4q+uFvLS+92LyM2/O2rJi7aWt40sQ/YRzN1AJS6nU4DS0Nhic/9FB5
	g+VItsMLulYfdFZ/vSPQGcnjxRT8RlDHimhu54ljQw0Gz6IsqOEJR5Qa
X-Gm-Gg: AZFdTZd6Z8X9dJ8wkNp4g8ohdbfNIqIh/LQYXP7HGy9OnTVGQ3bcwENXGlJ5ePI7wok
	5tlqJZ9GyJ/jEQ4EZLd067gYd53QIT0QhE8VwZqKPAk3CyQhBpoJIHg4zJ9cGlyQfdysMkfwcNO
	aEDi/5eKCihWWBysi45O5lJ2WBaxddLVsU6Z5cqMoF7JQE+owlWh34YuFh8NVlS1N8m50b+dBDi
	8IDzwmU+1jKDExcSTYmS5fp+9MjiYrGI6pa2X0L1JtpExNJ42utkZcQ02AWSz0Img5zo53LQ9M9
	WvdH2t8tE44VYDjJG9INdP1LBJElFrv3UPU1P+woH89Ti7GP9w2psnze1y7T3inr0bgqg0jYCBR
	UjoowNNnWkzlDHG/qmTINHWSYMWpw5kkKS5YLBJiCKQa0CXi523CrSvIe9C7m7ZiqASP70y95gJ
	/VkO/miIXoX84Xa9iAtqDnBuXLQzbB4DA42gr1Z0bXx3TZSdp33voy5Uw/DqYCtTaW+0dZ+dHlu
	eNbtntD2o6DYutcxqy8GnUsdP217BfpBx9xCz61HvTqCH9PJJPNE2sM1H1VFsWKh4h4KI7USb4e
	jN7sFd11abTmfPygek+8y8Yqqjb0LmwktgbIPCoLugqwPlnq5R5kcOet68bKWZOafBLAML94APP
	b/Vbc0VXnyj7jerSd9xI=
X-Received: by 2002:a17:903:184c:b0:2ef:d46a:aa2b with SMTP id d9443c01a7336-2f49f545f2emr25852925ad.38.1797155157609;
        Sun, 13 Dec 2026 01:45:57 -0800 (PST)
Received: from shan-YTG-XXX.. (ec2-16-106-84-210.ap-east-1.compute.amazonaws.com. [16.106.84.210])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b70e23sm15445335ad.42.2026.12.13.01.45.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 01:45:56 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Sergey Ryazanov <ryazanov.s.a@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	M Chetan Kumar <m.chetan.kumar@intel.com>,
	netdev@vger.kernel.org
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: Re: [PATCH] net: wwan: iosm: Use raw spinlock for task queue
Date: Sun, 13 Dec 2026 17:45:46 +0800
Message-ID: <20261213075000.99999-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212101511.82121-1-shanshanzhang711@gmail.com>
References: <20261212101511.82121-1-shanshanzhang711@gmail.com>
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

Hello Loic,

You are right. I rechecked the hrtimer modes and the original commit
message was incorrect.

All five reported hrtimers are initialized with HRTIMER_MODE_REL in
ipc_imem_config(), and their hrtimer_start() calls also use
HRTIMER_MODE_REL. They are not marked with HRTIMER_MODE_HARD, so on a
PREEMPT_RT kernel these callbacks run in softirq context by default,
typically in the ktimers thread, rather than in hardirq context.

There is also no hardirq caller from the device IRQ path: the MSI
interrupt is requested with request_threaded_irq() and a NULL primary
handler, so ipc_msi_interrupt() runs as a threaded IRQ handler. The
q_lock critical section therefore does not require a raw spinlock based
on the reported paths.

For additional context, the patch came from a static-analysis scan and
was theoretical; I have no runtime stack trace or kernel log. The tool
incorrectly modeled all hrtimer callbacks as hardirq context on
PREEMPT_RT without checking for HRTIMER_MODE_HARD. This answers the
automated netdev-bot question as well.

I am withdrawing the patch. Thanks for catching this.

Best regards,
ShanShanZhang
