Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830228;
	b=RnZ8lCJXa3A+bNauaoXZRkvVaSG4hSA1Nt56csuiK+XBzDn3bYVkKIdmj9ubmy+dl5uQ
	 MMaiPkmAPsiDftMOBBKji/sHD0XgKiy52nMH/JOdkwtHBW1/Fy9EgWMPxUmKPAX74DV86
	 fdCVQVJw6LNAkEgf0xhQC2pX3k83fM3bQgdLuH2HEGqHMH4yQAioHrNKFFf7/Wj836agu
	 7UhAE4KKtgnyLTg0do+jGr6kDqWNU3l6oY/+DEPI9PdujVnnYdqG3AsBGPa499F+jYCoI
	 ZONdTrA4Abxu2DcAo8e2utdfmVwuB/0CbRG+cgm2VWvoZfxd3ZXj3RuThx87qE1vPdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830228;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=Z/9fJUsF13lN4dYVHBPEha2o6YyA9PJSr3g3SaWI5+g=;
	b=cD8vCDGUC5zyhRGd2/wZ8XmrSPsN3Rn9bC4C4CbJp9opaVaG0OweY4iJzSZz5JMRgkoy
	 WzeiDhBBtQEza/mQ8MBYfUaD15aKFgZfsNJLtvfnWYn589pDcqg4GUfLmvVeFPWpdxPHr
	 oehzd3IZUQU6SvTjNSfj+n47uB0qbW32NGtYr+ouTQdPeFeV1zInw2aYO4gM1NR8RBvbs
	 7FRnAiKV03ZFAxj8TjHj5uQ/7kvzdER9a9i4yP3ZfImV8lMg3wrHhprkWN9Gw55psGIYJ
	 SyzZL70IJA/HJQkrktKvSNtKOY3BWCGH8K2HMNogD9mNtA+qQFIAnzhlMoL1LS6HQdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="CK6/C7Lg";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Pul+z9Yg;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E80A1606A32D;
	Wed,  9 Dec 2026 15:30:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E80A1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=CK6/C7Lg;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Pul+z9Yg
Date: Wed, 9 Dec 2026 16:30:22 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796830224;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Z/9fJUsF13lN4dYVHBPEha2o6YyA9PJSr3g3SaWI5+g=;
	b=CK6/C7LgQLLO9yckZq0wOdF8BxIzlAUlshNIss2qeBQrNtS7uQQ1W1jei2ftwWeieLWmCS
	dx+nq5fS6vZngpfQLTK8eheoYHPKvi4T92zZMtD7sxPaDCwQbQfPHccxa7ty3jlaRcuOkV
	8+E1nSGyYFfRDsYjh1G92iJBz6sbd/TXRNCm5UqS+yihtnbHQCk40A4uz3Nowb3kvH7zKe
	QnIXv5BysORUeVh4Kx18ZlLPPnDgOh1SA41dFtM+7WqjoYD+KI6XJzPFKiUKDsNIQtWoHz
	mMSrUkh+NhtkJXdQxOC47F4bwsmBXlUlgpLabMLRHs1gMJoVlPOu+MO67HIi/Q==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796830224;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Z/9fJUsF13lN4dYVHBPEha2o6YyA9PJSr3g3SaWI5+g=;
	b=Pul+z9YgmN4USWeJuNi7aXelCWQW+k/jaKhW02eUGk+Zcy/kkUGGHgEPgnEhWHaG2f86TR
	mneGw+yBZ5Q8bRBw==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Lee Jones <lee@kernel.org>, mfd@lists.linux.dev,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Jonathan Cameron <jic23@kernel.org>,
	Denis Carikli <denis@eukrea.com>,
	Markus Schneider-Pargmann <msp@baylibre.com>,
	Juergen Borleis <jbe@pengutronix.de>, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-rt-devel@lists.linux.dev, baijiaju1990@gmail.com
Subject: Re: [PATCH] mfd: fsl-imx25-tsadc: use raw spinlock for regmap
Message-ID: <20261209153022.aPLWU5wN@linutronix.de>
References: <20261209114750.283399-1-shanshanzhang711@gmail.com>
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
In-Reply-To: <20261209114750.283399-1-shanshanzhang711@gmail.com>

On 2026-12-09 19:47:50 [+0800], ShanShanZhang wrote:
> mx25_tsadc_irq_handler() is installed as a chained interrupt handler
> with irq_set_chained_handler_and_data(). Chained handlers run in
> hardirq context. The handler reads interrupt status through regmap.
> 
> The driver uses MMIO regmap, whose bus is marked fast_io. Regmap
> implements fast_io with spinlock_t by default. On PREEMPT_RT,
> spinlock_t is sleeping, so regmap_read() can sleep in this atomic
> context.
> 
> Set .use_raw_spinlock so regmap uses a raw spinlock. The protected
> accesses are MMIO register reads and are atomic-safe. Behavior is
> unchanged without PREEMPT_RT.
> 
> Fixes: e2fccf5c1515 ("mfd: fsl-imx25-tsadc: Register touchscreen ADC driver")
> Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>

Reviewed-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>

Sebastian
