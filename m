Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957176;
	b=qc5BL12C2+iXQJN/5b/FH64q2fKxi0Zv6AlfNVrCr75g5J1zcKZHdtymkUc4HyKCGo6E
	 D7dwbFWene2dIpqEHYcJ2RaEZOyF3esVSDPWPiV2LCkq3GUlPNz12CHSsJ8sktXet8Qfw
	 rgqXnhB+UGiof9YItDf41Mc4IJe6EDCcNh+8brDBYh5kl2QXfqnMSIvNEqnpqQduggGVb
	 lMEeAgUPVcAOktfwbUFd6f3Vvw4CUltz3p4QRJjF0YusvbN40yo/4PpKgOhfMQvMUKHVB
	 GPfahvMA23r4RZAtjYCTqFlw3A3Qpmts1i3iBGUNkElyoqcPOT/RZijCO5r5GKN4nBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957176;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FuJsanFnXqA6MDIgpaLbUAxwma/9O5F/XWQHEgH0WFo=;
	b=cj2eJHeM4vqT3jX7FEyDqsjw3+bSY5+cMJ1EouOOTXoIeDx3qkC0LV34SKGNTXMuyhsu
	 cjDGMlKQUNQkRtDAl+ILM2QEMLOuDqXGR2ra4etBIBq3dhvpT8+TLi2cp1MhzLEuxSbVJ
	 MJMCSd8kfURZTZel0lQbe9Hld+Kqv86is15/ASkfwNDbPO82OlwL+JFr2Uzm2vs+0/vjJ
	 bjboPlQn/gYfPGv5OAV1BS0Y+MaL9N9GmwiACQJHM/8fqtfv15PL0/tjfJIMcJJVCcCJn
	 2e3SNG2hxAx7gwfuQN5dJxlrCbc1JogJ9WZF4qCbUcNSImUIOeXoGHpDIJZWoCjoQaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EKMu2tsp;
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62A9C606A31D
	for <linux-rt-devel@lists.linux.dev>; Fri, 11 Dec 2026 02:46:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62A9C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EKMu2tsp
Received: by mail-pj2-f7.google.com with SMTP id 98e67ed59e1d1-3b4be95e0afso170329a91.1
        for <linux-rt-devel@lists.linux.dev>; Thu, 10 Dec 2026 18:46:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957175; x=1797561975; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FuJsanFnXqA6MDIgpaLbUAxwma/9O5F/XWQHEgH0WFo=;
        b=EKMu2tsp0wSbcPC2kr36/bldORW05r87pSYoQmEROYcQksKzKhwQr4ZVJNUWTmsTv7
         lZJ9FZqCVWftGgJtm1bfGfBZLvzNcdlrAGmdD+5NH25XgTMDsdl8dAj9/5dSRnXy2CdH
         WQq6Pspf/fbiXe6UIQzQfUDWliwzoJ7EQlavF6hMTSFsYR5BNffTGItTuauW2sh6APye
         59VIR78F1TXdYKqyjMVs9ujJ8RYdzYEnn/aEKMwYMpoNO6JkG6P3z5/s2O+YP1dHxF5j
         UahanxQU09h/i89ssot74JCEx8OgNwP2MmvSrxKlR8MNnVXZrvk5duPaeoMMtCG6aSdX
         qIGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957175; x=1797561975;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FuJsanFnXqA6MDIgpaLbUAxwma/9O5F/XWQHEgH0WFo=;
        b=QbO4OP8AnTgHRVE4/HOgzRMo5hJn8cR2sSmP9marNC2smVze9E2874N9YiIgVTkuP/
         n+KDNjnu1AfdmPrLxZl2+om6jst6S+DkTwfTyjDVqj71kCVN4MlQvYhja3R+x2/nm2S9
         QWSa3iEQFjfkJ5EG7921ahZcgVk1tp+sssr2ofSUQsjFVTQanCpyvGyZF0Np8IDXmd9w
         lIbPdiGtiOU7FxLBIRo1FGHn2T4L9614YDYk2hAYJa+77IZpTJ1gTE96bP7+rJ59tAHn
         GnUUdlWAJM/wqyqX6/Jkd7p96CnzOFav74GNUKKeuX/5tmLofS4bicd1ayqhVfLBb2Y/
         FjQw==
X-Forwarded-Encrypted: i=1; AL+hErFemfB70sy2MNEbk85IvFEQPT2tTi+ZRsDqCGwxWev5LSJmGO17nIGKi+GCGBngDGcb+E0hiK7duLy+jPlzBA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGjyIxDi1d3PD+aeOUb8APEmUBg/XWHCN+Ww30KN5XphDpiL7NO
	9zovUOYc3wUl5yi1xzLmFI2n/lpUweNbs5KfhndLapJ+i5O6+pVte1Vt
X-Gm-Gg: AZFdTZd5Bes5ajb7hT2uGz7DyeH2Ud5ekZsm7bDvoLU2xhDONR1ZNZIAHusciviHRsb
	d3lXnB0hWN6W66MdB/LtcohrY/pMh32ID9Ue0jhIXjldUzyiNTgnwy9y+9zlGoUgjera4YESAy0
	g8XZEuvewfnoE2lLi+5Y65cuKdILls1BzX9vDJgaZqdbXetAnbuW91v+d2GIKgxqI1hqGTDms8Z
	biuYfxAFky8SrvanxAyyiGfBxCpVbLartid/T859WGVOxVmcrZ6pNWtaIlK3tYSjoRUCKMUAuz2
	Tc4RmnDqnHXwg265GbLJhc5IGCPZyz+MlmEdmaA5+XV/r9QN5GHIrJcnI2J6fkxDF4skeFuL4gg
	ryScOx89eortM1mG4GBdJIeV6yIQyOqIq8McqxjtxgmGCqLYkyVTQgYHeLVtUBKmqEqFvlM0eNJ
	ZhWQCGqL1DJ6TKs0cpdhaZ9NKO/24E3OAOVRGV45CVe8AzC/csp4n7dyNKZ2h1oSYZxcs9dXoQZ
	75sEsnlJNBIxQbki8XHsjb0O8uL5Uzpdpj+7aquT2Sg4FEQc7Ud15Vfb4HQsHib4HwGmda3vy0P
	bEAXvUO20mPy/Ppf9jOa3uOfbxqmhxLW5nrLz435m1w=
X-Received: by 2002:a17:90b:4b8d:b0:3b3:bf8f:9cce with SMTP id 98e67ed59e1d1-3b8ba7e989cmr972212a91.35.1796957174638;
        Thu, 10 Dec 2026 18:46:14 -0800 (PST)
Received: from shan-YTG-XXX.. ([195.86.215.126])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf339f31sm822557a91.1.2026.12.10.18.46.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:46:14 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Paul Cercueil <paul@crapouillou.net>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: stable@vger.kernel.org,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-mips@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH v2] pinctrl: ingenic: Use raw spinlock for regmap
Date: Fri, 11 Dec 2026 10:46:02 +0800
Message-ID: <20261211024602.514080-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210100914.417267-1-shanshanzhang711@gmail.com>
References: <20261210100914.417267-1-shanshanzhang711@gmail.com>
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

The Ingenic GPIO irqchip callbacks run in atomic context: irq_mask(),
irq_unmask(), irq_enable(), irq_disable(), irq_ack() and irq_set_type()
are invoked by genirq with the raw interrupt descriptor lock held, and
the chained parent handler enters the same raw context before calling
the GPIO domain.

These callbacks reach the MMIO regmap through ingenic_gpio_set_bit()
and ingenic_gpio_read_reg().  On PREEMPT_RT, the default regmap
spinlock_t is sleeping, so regmap_write(), regmap_update_bits() and
regmap_read() can sleep in this raw atomic context.

Because the MMIO bus uses fast I/O, setting .use_raw_spinlock makes
regmap use a raw spinlock.  The protected sections only perform short
MMIO accesses; behavior on non-RT builds is unchanged.

Fixes: e72394e2ea19 ("pinctrl: ingenic: Merge GPIO functionality")
Cc: <stable@vger.kernel.org> # v4.20+
Reviewed-by: Paul Cercueil <paul@crapouillou.net>
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
Changes in v2:
- Add Cc: stable because the fixed commit is present since v4.20.

Link: https://lore.kernel.org/all/20261210100914.417267-1-shanshanzhang711@gmail.com/
---
 drivers/pinctrl/pinctrl-ingenic.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/pinctrl/pinctrl-ingenic.c b/drivers/pinctrl/pinctrl-ingenic.c
index f4ad9bda92f2..37adf3e126fa 100644
--- a/drivers/pinctrl/pinctrl-ingenic.c
+++ b/drivers/pinctrl/pinctrl-ingenic.c
@@ -4394,6 +4394,7 @@ static const struct regmap_config ingenic_pinctrl_regmap_config = {
 	.reg_bits = 32,
 	.val_bits = 32,
 	.reg_stride = 4,
+	.use_raw_spinlock = true,
 };
 
 static const struct of_device_id ingenic_gpio_of_matches[] __initconst = {
-- 
2.43.0

