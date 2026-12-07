Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636748;
	b=zOdsiq2bz9cxsU19KPXXE6P5oWweQO7SiJLBWDI9iaV2WDYbGx1VfLxUZP239crdoHMg
	 ctvExlWQ7GyrLuVMl11Ms16HXruNoBRoheKRNJDQMWZo6Fu/lFLI2M9QxtC01dS2dR0RI
	 9bjS+VAr8vyooyCh9ms3YhWa1K2Aid3Iuw1kl1SqWAwZJp6FyCdpezrBtznGIedr4duNb
	 1gkW54EGUxTMWtnUtJozcxTNwaoUEMquwcA2fb9yQZXkBkXnMl297r+DLoMyGX7syLIEB
	 XSJ3ePEu3EEM+TPGYMvLPy8RD7juwfChOjNnlGRpGQy7q0QUUDm3WABctffJ6BINsrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636748;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=yJGqrzo1Ec9K1zFYG3VsgkjLKjx8/47r0Ax2ztAnkOc=;
	b=dGlZp8mLEutfFkRJV779zLG2KLwxyanKFqnVWCYsZEY1TKOB/05OBU8HCxp4lo2jyiJZ
	 GX1fNqCXn5FxsL8/Ja3Pk/NZaI38307au4aGl9zdsuYypc+zbZld02YXB6O2T4Ja5M3cU
	 oTjR7rbr8Scjs97S+tYmD3HmtDNKYQOXYOCgyukO1wbUDVd+73ZPMXOF61qmnjmThvzgR
	 CkJyCvdCa3gDnM86IQ1HZLAj6RP1rpYjx6z2oEeOnnim9le6lhwbd5clN9NsoTzXhG6uD
	 1jQhtAVYNsIkvbcwl0cmAs34fUbqDhqhrJw7LBzobEFNDQzhpAnXC4X1mV1dkuM+ELA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=byDn4BuN;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=QfvF2i+5;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FD82606A31D;
	Mon,  7 Dec 2026 09:45:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FD82606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=byDn4BuN;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=QfvF2i+5
Date: Mon, 7 Dec 2026 10:45:44 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796636746;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=yJGqrzo1Ec9K1zFYG3VsgkjLKjx8/47r0Ax2ztAnkOc=;
	b=byDn4BuN5drVD99Vsc6PSWb3QA2JY30j2oV/hIGb3proTyoUw81UdLlsZEDTLnqIb4v+eI
	LXUSnmZixwpJHv6fFlNC/m8N5Tau0Hg0ja3Dxe6981FeTdISZGwpdkeKBrL5ho+R2+rslW
	+cqcLMFE1FZmd1esMn8wt+b417Ldh2zUs8DJQXosmt800mrEJTCnSsG4vCkFdz/bCQmMZZ
	eaGaZPYowvc6QbsiHhB5tlXflimpW3bPkPqdGPgzXjCXaLEauJsaA7xRRVnxhcxx3Nx/tH
	IZT5tgFeUgs+CVpyVq64MsGS0yBTt4pszlywuFeNYyVzHR4BMQbbYVFjEphQlA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796636746;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=yJGqrzo1Ec9K1zFYG3VsgkjLKjx8/47r0Ax2ztAnkOc=;
	b=QfvF2i+5OZvR7ZaLROm7cJk1BzHlYobb0lmc3zyqgOshFYMdnJYL6lyNryNTU8+KUkZ3+P
	B1cCTeV8pBQH99Aw==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: lee@kernel.org, linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org, linux-rt-devel@lists.linux.dev,
	clrkwllms@kernel.org, rostedt@goodmis.org,
	quic_adharmap@quicinc.com, baijiaju1990@gmail.com
Subject: Re: [PATCH] mfd: qcom-pm8xxx: use raw spinlock for SSBI regmap
Message-ID: <20261207094544.Ax0LCyGs@linutronix.de>
References: <20261207065439.18991-1-shanshanzhang711@gmail.com>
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
In-Reply-To: <20261207065439.18991-1-shanshanzhang711@gmail.com>

On 2026-12-07 14:54:39 [+0800], ShanShanZhang wrote:
> Convert pm_irq_lock and ssbi->lock to raw_spinlock_t and switch the
> regmap to use_raw_spinlock, so the whole chain uses non-sleeping locks.
> pm8xxx_read_block_irq() also needs raw_spin_lock_irqsave(): on
> PREEMPT_RT the PMIC IRQ handler is force-threaded, so this code runs
> from the IRQ thread while the same lock is acquired from the hardirq
> flow handler, and a plain raw_spin_lock() could deadlock against it.
> 
> The critical sections only perform MMIO accesses and short udelay()
> polling, which is valid with interrupts disabled under a raw spinlock.

This looks like the right thing to do.
The two irq handler
|         .irq_handler = pm8xxx_irq_handler,
|         .irq_handler = pm8821_irq_handler,

are used are IRQ chips if I see this right. Shouldn't those two be
registered with IRQF_NO_THREAD? The commit message had something
about setup_irq() but I don't see this.

> Fixes: c013f0a56c56 ("mfd: Add pm8xxx irq support")
> Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>

Sebastian
