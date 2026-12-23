Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.168
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797993210;
	b=iUwHv3WjzOkwA+VidY90awPVZ/hi3IGeyEh4bXrc6vStjwavbL82xCSZRCTh8l2eBOIK
	 IRcuyvBlptZGoMOwwpyIbmsZ2Mn9aIoIRbSs6dE95ubNNW0aDEWuFyiSVlhObfB30k5t9
	 AIStdxppMC/qn8a8iMpHRc9/xpvXjUnHqmsfybsYpsttw3ulAMqj6tJKkTDIUd8jYP1Rl
	 xx5iryeAiOVjKQx5yns/dMatJpU6vlnPH43bS1wQrnfm1DlI/YJfMIqlMXEm4YXbCzaCf
	 MVIwQf0fGOjQxQAkzo6M74iVV7MRn6Ze8o9hDmPTB4m08WYaU8hii9d/uG7NHO2n2nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797993210;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ef3zsdcdy/CNE6t0hcCwBlxvzhGOII/ayLfbrpllJXY=;
	b=pr3mjnhKfLYeJZyHA3W2tCdWxLGzF0rYRmavFILcX6xRzmW3+WOh6P8XVEEvP2dPRTM7
	 DPLuiJORNvBnJUMD9tMCUJnMAir0DK2UbsykDykPGIji/SsR80a6XvyVc3c/oE/U5bdo2
	 rOpZI3cGGWni9ZF/IHaRwx+e0G6i3DAtWVvtdiAY8r1TN1Wz38pLdYtPOc2C+zzxbLP6g
	 HKAHaby+tubfBlRMhjXJz4CE/G2DJux1d2w4y/qn3W6VMvlv56VIW2Iwc7McAdFPVaxJW
	 L+Lu3eFMQjp2VK7KmA3jyvdWUSM3PdvQTJ/NQnLzbSg7nX7ron4l6udYreiwVWN9siw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cwooper.dev;
	spf=pass smtp.mailfrom=cwooper.dev;
	dkim=pass header.d=cwooper.dev header.i=@cwooper.dev header.a=rsa-sha256 header.s=key1 header.b=ihs8ZwKk;
	arc=none smtp.remote-ip=91.218.175.168
Received: from mta0.migadu.com (out-168.mta0.migadu.com [91.218.175.168])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 366A7606A333
	for <linux-rt-devel@lists.linux.dev>; Wed, 23 Dec 2026 02:33:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 366A7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cwooper.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cwooper.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cwooper.dev header.i=@cwooper.dev header.a=rsa-sha256 header.s=key1 header.b=ihs8ZwKk
X-Envelope-To: linux-rt-devel@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=Ef3zsdcdy/CNE6t0hcCwBlxvzhGOII/ayLfbrpllJXY=;
 c=simple/simple; d=cwooper.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797993205; v=1; x=1798598005;
 b=ihs8ZwKkTczMWwTfdl4mLbGsbsl/wN7E4W5eftS7zV5n2xjYMQEPDeXY7kkCylXwIwBMRtHZ
 D0EsoSF39kJIM2gLh/ST2ORv06XraOvhr/3j4pMarI+QDzrVNxvZpdnb1Hfig041wRTLPTrjDm6
 wq1FaZKRK5kFtmANJ02+2no8huT+t2XIs5KOYvy5i42odLM6lX8X7v/zAGSWqXD4nU7wJe63ihR
 DVGgW9vH5sr1UQ9ewU9QRZRWhy7KvuepT8wKDJg18KN8YR0pDABaljIotbBDHmnpthUdAUarTVv
 LA1dFDYoULc/N8WpW4x2ivUNbVnI4CP2CixAe8P6cRKzw==
X-Envelope-To: linux-rt-devel@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id aacfc5b5b8965250;
	Wed, 23 Dec 2026 02:33:25 +0000
X-Mizu-Trace-ID: aacfc5b5b8965250
X-Migadu-Flow: FLOW_OUT
From: Cooper Morgan <ext-github@cwooper.dev>
To: Bert Karwatzki <spasswolf@web.de>
Cc: Alex Deucher <alexander.deucher@amd.com>,
	Rafal Ostrowski <rafal.ostrowski@amd.com>,
	Mario Limonciello <mario.limonciello@amd.com>,
	Mikhail Gavrilov <mikhail.v.gavrilov@gmail.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Thomas Gleixner <tglx@linutronix.de>,
	amd-gfx@lists.freedesktop.org,
	linux-rt-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/amd/display: fix usage of DC_FPU_{BEGIN,END} with PREEMPT_RT
Date: Tue, 22 Dec 2026 18:33:13 -0800
Message-ID: <20261223023314.16515-1-ext-github@cwooper.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260807125832.157856-1-spasswolf@web.de>
References: <20260807125832.157856-1-spasswolf@web.de>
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

Hi Bert,

Your patch also fixes a problem on normal, non-RT kernels that a lot of
people have started hitting on 7.3.9:

https://gitlab.freedesktop.org/drm/amd/-/issues/6307

Since commit 693c2e04e3f1 ("mm: kvmalloc: Bail if called with soft or hard
IRQs disabled"), kvzalloc() can't fall back to vmalloc inside
DC_FP_START(). So, when there's no free order-7 block, the phantom plane
allocation fails, and the driver panics right after.

I tested your patch on an RX 9070 XT with Fedora's 7.3.9. I split up every
free order-7 block in memory, then switched the refresh rate back and forth
for a minute. Without your patch, 24 allocations failed. With it, 13 fell
back to vmalloc and none failed.

Both runs also had a one-line fix for the panic itself, which I'm sending
separately. It stops the crash, but the allocation would still fail without
yours.

Tested-by: Cooper Morgan <ext-github@cwooper.dev>

It still applies to 7.3.10 and mainline. Alex, could this one get picked
up?

Thanks,
Cooper
