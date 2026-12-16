Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428828;
	b=Q8Tnllz0HpQcxUa8FC4zWzTbz0MztB6cMoONZagljt3/ck07cwIekhVwaVt2aL8P/jUE
	 ai1kUQbOU2y64ggcqpkWfhSrQh9HVm86yd1id5ZBsywIxJVxTMG46S5CnMVtscriLPz3x
	 qvbCGN9hKoUt5qPEijHzqYg5M/sR7beIwgt6Bp50UVh5nBBDiy4mNp375GnuNndmH/7Ro
	 r8h7U6hvwNuam1oEWDi6+OOf+HEgc17xY631Pwu7yRNdkQHwd9HpkuH0OxtiR58d10c5H
	 O9A0sTX2EzUmSGM00d8zu8CJL7pBYaTa00+8IipFdSP66NNHEjsdILhnTnuMBYUW0Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428828;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=CoWi+6ej39/loNns2KvHJnsgwsOcCdZiuBOdTUQO1kA=;
	b=1T66+T+/3aqQIEpT8tmNAIOsNGOqKnvHhX8KHmSTFg7pMFRDAMhHH2CMN5ew+QKyNZWx
	 TI9hrQDl3Yamu4VKsTD73PEN3ToxHJrEB1bnri4UBAk83B6EMmW98GBnQ9FjQWexd8eWN
	 hfDqmc7pj5ZXja/lllHcdl8ArZvzsQ1ThoosqjautQ2w02AACXq7evB9HBxkw4ezdGFxE
	 6ecEyj9Ula3FEKXa3t3aGoogtw2YN+zx37MiQENWN8nuX03d3+dl6vVG9KHccBLI0gmCL
	 e9edPXYqgMDbybGyzki/yZbSLW5WghJgMSsTBUcHiWzWnu/eahAfbgwsShBeXluCmjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=TX1Itanw;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=14ddbVgp;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A15DD606A320
	for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 13:47:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A15DD606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=TX1Itanw;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=14ddbVgp
Date: Wed, 16 Dec 2026 14:47:03 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797428825;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=CoWi+6ej39/loNns2KvHJnsgwsOcCdZiuBOdTUQO1kA=;
	b=TX1ItanwNkRDeEa33n/+c1O4ynNIksC+ArCPG+ustnA8WDvuqOv6SrFR7Xzw+FRvf52AEY
	rR1iDy/J+SVrVBZJvOiEB0Td5UVGacXHgtRECG1nFb8L1C2Fr5heqOr1+2fEsRURQdk5ug
	KxDJkZeBbq44alnepUqzKUJnM6Htz8oQuTGKDqfnTgfbfiepeCvCMP0I1P+SEEOuOQsfRH
	uYWkRkxL2sCogp7Lv/wmWN4Xq8+mth9fgqotQ0GKdWuxU9VEKM54+XAqUxfiabTienQ152
	fuMf402MFZo3PljpfQ4UKj59tTIODizojHWy5kQw73a85QQsTd/JfSZGoEft3A==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797428825;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=CoWi+6ej39/loNns2KvHJnsgwsOcCdZiuBOdTUQO1kA=;
	b=14ddbVgpPPdRXIHIUDf/AXDU7iQQS8tMslRf6211e1jGyMgWWGCFuAIsCiELI4Sv+AHZyO
	tCV3WBAcWu97GbBA==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Marc Zyngier <maz@kernel.org>,
	Kunihiko Hayashi <hayashi.kunihiko@socionext.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	Radu Rendec <radu@rendec.net>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>, Rob Herring <robh@kernel.org>,
	Masahiro Yamada <yamada.masahiro@socionext.com>,
	linux-rt-devel@lists.linux.dev, baijiaju1990@gmail.com
Subject: Re: [PATCH] irqchip/uniphier-aidet: Use raw spinlock for register
 update
Message-ID: <20261216134703.UHFQjmmR@linutronix.de>
References: <20261213090520.163639-1-shanshanzhang711@gmail.com>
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
In-Reply-To: <20261213090520.163639-1-shanshanzhang711@gmail.com>

On 2026-12-13 17:05:20 [+0800], ShanShanZhang wrote:
> The AIDET interrupt chip implements .irq_set_type(). The callback is
> reached from irq_set_irq_type() via __irq_set_trigger(), or from
> __setup_irq() while configuring IRQF_TRIGGER_* flags. In both cases the
> IRQ core holds the raw desc->lock while calling the chip callback.
> 
> uniphier_aidet_irq_set_type() -> uniphier_aidet_detconf_update() ->
> uniphier_aidet_reg_update() then acquires priv->lock with
> spin_lock_irqsave(). On PREEMPT_RT, spinlock_t is a sleeping lock, so
> this is an invalid wait context.
> 
> Protect the DETCONF register update with a raw spinlock. The critical
> section only performs relaxed MMIO accesses, so it is safe to keep it
> in atomic context.
> 
> Fixes: 5ed34d3a4387 ("irqchip: Add UniPhier AIDET irqchip driver")
> 
> Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>

Reviewed-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>

Sebastian
