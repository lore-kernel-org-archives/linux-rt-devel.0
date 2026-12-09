Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804199;
	b=sUOult5Zx6fD2Ybg2QQBqgcBH/6OFOnwC06es/65N+dkbAHJQex6b/XMrx9pVwjfDwym
	 b/38FHyydz4DqhCMLV33+sedtYUboVbqxLAdLHg+o912jIydCOsJIlmKieK0zPk2iDQS4
	 vKKgmMb86rMT3Odvop8pC7OAh4cN3WshplFuqhu40/+0taTf0RYYFeGN/3/ZuuS/C+AUM
	 a/xt2FabEutrjGnG5RjcRAwfmXS87COn1BZ9bLBiOKO0oEE+oc1SM4nAMQd6e5tSqXiFf
	 QGE3V5ZPpHN1svFZ4dRWgZSocFVsYXWpmu3FYVzLjrKp7lKHo0F8uwoXD7SreCfDqNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804199;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=V7YE2t1zblT7sDrH/zG6njPG9BDL3v5583LyKe6KyA4=;
	b=jOVxiBX/MoIyY9HJHil+NzgDxV9An3YVfeGoEBouaNpjdP3Y3QBYjLSc2p7c94eq12dt
	 w2XjwnbW90fTA+RgR1Pf1esISAvmPhhCRIvvn9+yOUSGzjfh4ihM2vfVV9Svs3nl6bdRL
	 93vFJWC87fdTKVltj5yBUnv4pHc5mTSwxCtIpZ8YPIO8gREfTW6pKX1ZnW1DZwCZx13Dz
	 tRCqB0aThHAOuSUzbRnYG+kHlAXGF6a8ELrjrvNPpWtFkz7xHzf6QMXginopE97DwxY5d
	 z4avLlngpTYMUSxAB5HZS44S1AYLdFYTtUw0n6TM/A5mXjR4mz0QniKPgx0/pYpmgWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=NPJ50sMW;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=D8uHiMUe;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2968606A32D
	for <linux-rt-devel@lists.linux.dev>; Wed,  9 Dec 2026 08:16:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2968606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=NPJ50sMW;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=D8uHiMUe
Date: Wed, 9 Dec 2026 09:16:34 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796804196;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=V7YE2t1zblT7sDrH/zG6njPG9BDL3v5583LyKe6KyA4=;
	b=NPJ50sMWlcoe9gy6WUEGOoV3ZLsWzlCMINJmpLXCM11h9t3J7/OXz49eMr3pVrX0a0eP6X
	9a7UrSP/v2Bpi2tlej9XlE0xD6CML4Mja27C1tXxv06JrlSCfZ+8K6R+8bM+d/hS8UiqQ6
	u2FrGhX0R+2YbMpLOZTee6P9IZAeHyfRIt9QiN1T1cQuD0CtH0fOLYsVreUESAKht2WvWd
	cJ9toj41/w/AvT1AkTXOaNDB0qZVhoybmmIj1mZ4uW2VZOYyyeRRNbVIYZgQx+HaFi/o3G
	jubSezEYFyhRWt66WjWsnkB69xvK5WJTSbCSs8MVUYzqGJn0ZHJOA1GrCc6BIA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796804196;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=V7YE2t1zblT7sDrH/zG6njPG9BDL3v5583LyKe6KyA4=;
	b=D8uHiMUe0Qbj4O8kWmkH0Cj0oLyZNrD1wLxDn5SJ5ZMrxny1W+tPtZ34ybM0jndrmWQr6D
	zZgJkBXrPKcmxKAA==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Ulf Hansson <ulfh@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Xin Yin <yinxin_1989@aliyun.com>, linux-mmc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org, linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH] mmc: meson-mx-sdhc: use raw spinlock for the regmap
Message-ID: <20261209081634.ZQ9pFasM@linutronix.de>
References: <20261209034654.237594-1-shanshanzhang711@gmail.com>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261209034654.237594-1-shanshanzhang711@gmail.com>

On 2026-12-09 11:46:54 [+0800], ShanShanZhang wrote:
> meson_mx_sdhc_irq() is registered as the primary handler with
> IRQF_ONESHOT. Handlers of such irqactions are not force-threaded on
> PREEMPT_RT, so it runs in hardirq context.
> 
> The handler reads ICTL and ISTA through an MMIO regmap. MMIO regmaps
> use a spinlock_t by default, which can sleep under PREEMPT_RT.
> 
> Set use_raw_spinlock so these atomic-context reads use a raw spinlock.
> There is no functional change without PREEMPT_RT.
> 
> Fixes: e4bf1b0970ef ("mmc: host: meson-mx-sdhc: new driver for the Amlogic Meson SDHC host")
> Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
This looks correct.
Reviewed-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>

However, this has been like this since day 1. I don't understand why
this is split into two handlers. Couldn't this be just one?

Sebastian
