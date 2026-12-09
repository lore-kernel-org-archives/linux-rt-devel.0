Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803429;
	b=mSJGiA9V+h55YNT5pzYAlN3VMn1OiJ8nHnCTCHxzSaC7YUtvwnSlU5zJohaX9qfmC1q7
	 10ApBBgMj09xKc2/B+M6THuYVptxpzqKsR1E4+YdyRfuZOjd6pPsiXQcW3nRWyXffvWIx
	 Tu/DjJ/hKeWv+klhzDwnj0GuruYu1jjhW30UkWXsJUZ2fQDJddIB2xgCxiypqs04uWa/U
	 nbjPpoNduZTIjQa9cfK/fj7Ab8KYsNVGHP6sHltdPKeA0m5qOphEoTMNtFkqQ7nr0JBS7
	 CFgCbwxp+3S8LyBvgS23KFWfAGXa6osf+jBuSS3vyd/bmQY/i6IjG/bpT4eLhaBpO9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803429;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=xHS55SAR2hGVkdXjFAmdUswxkQCCdmKS1bGNeDj8byQ=;
	b=Xaf25e15FsG3F8LbvY2SL+pKUdkAQLgifU1FhnnKq+h57+s2qNBg0sSKAQ4LXILQxY/e
	 r86mSQyFHyCaaDoy7OxYk8ephULA3PGFsi5VkncNrBkJm02rTve4oII5a3EzEyneAfTAP
	 Agqx8vsY3HyApfpSrJTInh3VbH0rvlWjpwZNID3q3WwVuIFWY9Uyl4g/QtztS32vdxWft
	 pBhvne4HE/R9ajiP6ARepx2VoFU0qBdsP79mdl9gOR1md+rvPKRRrc2RscBOtIUiGIYZj
	 n1UU1VLesolT5p0DPZgQtpISobL/DX8JYEmnguIH8B7cAV6pE30C9bdSnuyIrMe4Cug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=nWQZ0IqD;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=k2jPahfx;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8260606A31D;
	Wed,  9 Dec 2026 08:03:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8260606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=nWQZ0IqD;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=k2jPahfx
Date: Wed, 9 Dec 2026 09:03:43 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796803425;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=xHS55SAR2hGVkdXjFAmdUswxkQCCdmKS1bGNeDj8byQ=;
	b=nWQZ0IqDXuxyv4Uau/nE4TNM8URqyl0RSljiIGkY0hAQZ8qJtjXVtirfT+e3DzpFAgbMxE
	nyFZaXzhh4+ZEPecQqIhvmtUBmAXXeeHPodKV3w0jNRnBHa0pIC6EkthdSuwV+9Ok/2c43
	zE8Egih1SSddgBkLrc17XXZPcvViVmvixUZcViL6umKuhyOrKvNsOxVmMhica3w+q9TkwT
	fVRiPwSYiZ6MrE7ynNVfVyWNw+1l+yrwkg+uaZUEvW9ibJu2YCd50FTrJOKEFCfh/tcZhz
	g9rBMAKZ+fdJ4EOniQr7KLY3uzSCD5l1/YobnB/1zwejpIIbBuhQAs0nyHPXaw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796803425;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=xHS55SAR2hGVkdXjFAmdUswxkQCCdmKS1bGNeDj8byQ=;
	b=k2jPahfxnml3feWrbKliz8/4ma1kf4tfvanZTvrhIxbpKLlr5V+bEZnzJJByTC/aPTdJR8
	7uvCS66wMtRnx1Bg==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Liu Ying <victor.liu@nxp.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	dri-devel@lists.freedesktop.org, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH] drm/imx/dc: use raw spinlock for interrupt regmap
Message-ID: <20261209080343.7BM-0n1P@linutronix.de>
References: <20261209025046.221514-1-shanshanzhang711@gmail.com>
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
In-Reply-To: <20261209025046.221514-1-shanshanzhang711@gmail.com>

On 2026-12-09 10:50:46 [+0800], ShanShanZhang wrote:
> dc_ic_irq_handler() is installed as a chained interrupt handler with
> irq_set_chained_handler_and_data(). Chained handlers run in hardirq
> context. It reads interrupt status and enable registers through a
> fast_io regmap.
> 
> Regmap implements fast_io with spinlock_t by default. On PREEMPT_RT,
> spinlock_t is sleeping, so regmap_read() can sleep in this atomic
> context.
> 
> Set .use_raw_spinlock so regmap uses a raw spinlock. The protected
> accesses are MMIO register reads and are atomic-safe. Behavior is
> unchanged without PREEMPT_RT.
> 
> Fixes: 37571feb6c08 ("drm/imx: Add i.MX8qxp Display Controller interrupt controller")
> Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>

Reviewed-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>

Sebastian
