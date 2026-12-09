Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796833054;
	b=4WtDLFe3F5dNU4ns8qv/pauG+Ww+VWBk/ipayi87GPhCnn4yiDk7/1xoo2In9LjGH4Km
	 oYn0pz+fQbcPh44p3TEZOyKBIkxED6NhL7j005eF4aIiqDbZuRFCxUtF8pOU6DnDrrFnH
	 L8RCcN3Lf3uRbwiZ4K+cm5RrPb0Rnor5TMGVvaFI64V2v7QbNy3dNKPr2QqPYh1CGbL7o
	 nKdCQS1rb/J+S+SDYE7Q+WaTObZyJ248rC6THra1O5F/gySv3qsdXc3iPdt/NPXcAzS0L
	 JzwphbGeV3WFYDOLhBbBcCsVQN5+y/0gnxS6EtOC7Sc1q71WfTqgzwYzB7QgiA2cRsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833054;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=cgM2ejBQvu+/OIYlfihSLwuDeDS2BHQ907ho0/dYEgY=;
	b=TT8yXHx7m2ZC5CTPd5gWsg3PBHnXJsWRRt2OM5rnXJiD0Zk7y7U6uyzMyoYXuSRtGNvq
	 Cz7HqFFtRZOswiyOIc+cmR8FQEsVidphb/8b2Hzo1Y/+isSvwb7DlG6a7eJDf7nKD1C5L
	 hINmnVNVHWndg4s7+R3gdFT0UTVQckLwO9h2iQsSbI66cfA1PEl4CP1jNbV2CQNKTwo3y
	 qcVtyzMuddqeHPpWfmfj+4tfr7lp599ea5qhZqWUGzck9jIt8QzJwiMtifzaMr1o6i2bX
	 SN63pLMZXQO6Xn52AZOQhnra5H7lFIkr7apMlop8U0TJhrnIiPLBlxlZDH7OpfWjaDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=pnYYVn0F;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=UAFfMMLO;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23746606A33A
	for <linux-rt-devel@lists.linux.dev>; Wed,  9 Dec 2026 16:17:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23746606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=pnYYVn0F;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=UAFfMMLO
Date: Wed, 9 Dec 2026 17:17:29 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796833051;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=cgM2ejBQvu+/OIYlfihSLwuDeDS2BHQ907ho0/dYEgY=;
	b=pnYYVn0FNlbsauKmZuPeoJepDpbAmZeLoDOgOD6EDnM+mxMlMY4So7v4hFeYuRUM+kq7vQ
	ZqgJICSxPkW+Wct4q/z+1+G0QSnWYUVwsUyibVMea5q5Wc2IzbYl4E3kDUvSk1nIWDsNTO
	eB5y4DTiLFtmL7SCEZJub9Aag3AvEEOZ1HhG4kEo6W+LuBcB94D8GxUW7YzSt13AxYNg5P
	Y7A288XSoFjEys7PDWPsYZyGnNJIhA2KOCI4ftxQ2i4WbPBVv7DqJ/sWQ0WgkKZxc1hyqu
	JDELyWPh+y0qVUiUEuVOBytCyzwPvV3ea4xsyHOtqMpt49qdkReNlp0bhCNHUQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796833051;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=cgM2ejBQvu+/OIYlfihSLwuDeDS2BHQ907ho0/dYEgY=;
	b=UAFfMMLOg7+P2ErtoDRXHuA7HV3EOYPSfkJwENj4U1OL+p65XSKMExC4LLLWTjbXGxFgU/
	QzGZHjUVZFWDSFBQ==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Paul Cercueil <paul@crapouillou.net>,
	linux-kernel@vger.kernel.org, Radu Rendec <radu@rendec.net>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>, Marc Zyngier <maz@kernel.org>,
	Paul Burton <paulburton@kernel.org>, linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: Re: [PATCH v2] irqchip: ingenic-tcu: use direct MMIO access in IRQ
 path
Message-ID: <20261209161729.t3R-ysvn@linutronix.de>
References: <ec5c23f864f975feb85b65a7f074c14ec9d17fd9.camel@crapouillou.net>
 <20261209125743.328465-1-shanshanzhang711@gmail.com>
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
In-Reply-To: <20261209125743.328465-1-shanshanzhang711@gmail.com>

On 2026-12-09 20:57:43 [+0800], ShanShanZhang wrote:
> The TCU IRQ cascade handler runs under the parent IRQ descriptor lock,
> and the generic irq_chip callbacks run under the generic chip raw
> spinlock. They currently access the TCU registers through a regmap
> returned by device_node_to_regmap().
> 
> The TCU device node is shared with other drivers, so this regmap may
> already have been created as a generic syscon regmap backed by
> spinlock_t, which sleeps under PREEMPT_RT. Map the TCU registers
> directly and use the generic chip MMIO accessors instead. This avoids
> the sleeping lock access and does not create or register a second
> regmap for the shared node.

Okay :) Then this.

> Fixes: 9536eba03ec7 ("irqchip: Add irq-ingenic-tcu driver")
> Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>

Sebastian
