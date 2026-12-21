Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797849728;
	b=20IReWJBi/H9Q1GaD+o0f3qRErxvZEOjUhNbBEYGKHSrVU2oBlBUGI8ZvuxysdjSseb3
	 aKe3EnIn/U/KLz3+aOMYH2j+sAtvDixLwoVlmhff7UrcVy1R537d2SQifgOOJrwjt4zts
	 8SWG8VkZJl9I7EtW5KcH0ISlXYF2fHDN07rUWCGS6/6a4jwzkQOm5hiUEV5L9p0cwd66K
	 EX5GZqL2qiuUQLQYggjUnOFKKgeyAAW6yLEFUt080l+8TMidj6r9kj2H6bkC46+vBVFau
	 xhiJC5+cNT9ZRAMakRN5TwR+ted+a24lrd+BwW2RX6neJq+UCxBPxzr74FmMUJ6s2gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797849728;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=pG3nIJnfz2CNIFPKvjWBywNdeP2MRMP/vhggwCNj0RM=;
	b=AQnwlSTylT1/F+sCD2mKkmJyp6e0Pzb9S1WbZx79uyHT++UembV2AbHdOMabXPrmwyeI
	 NO7HD+IB7l6BAEv3jpXkib2kkcpr2FNZPhBF9+L15a/AIWN2f2E1imNyLzI2zo4MRuvQX
	 8J9kSvqpNqQGZStJ9HU0+OIG12kaVjezo0lsiBjtSDM/txc/b+5fHf04inZPmJ09K7FKd
	 fvFVTLsk5XhlLUwkeirPlNgEBuiVoIEEKfma7ODo3ACOgzRzEO89oQPW84isWh8jfPuhd
	 mG4JUVscY6T48W4z0I06MnFXhYmq9YaDBEHwZLz2csCUGK/XOVDQTm67rreaZjWUl3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=EpWQ6FfG;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=frixoFZR;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88356606A337
	for <linux-rt-devel@lists.linux.dev>; Mon, 21 Dec 2026 10:42:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88356606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=EpWQ6FfG;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=frixoFZR
Date: Mon, 21 Dec 2026 11:41:57 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797849719;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=pG3nIJnfz2CNIFPKvjWBywNdeP2MRMP/vhggwCNj0RM=;
	b=EpWQ6FfGZVCVitiswIcIgPUeKKG9g31eimcCf0QoMO3MdREB2nC1emwZ2A6H95TlPDHw6y
	up+HhDtZ3uXCNzkI1icsXbeqCb/tGTUAsfM2HRCcd2cCHTapVWnM1LbRK7ZszS+3Er8Tag
	5Uy3AUaLFJ02qjy8BjcjadaH51bUBz20YnhorZHXW2E0GhrwSig5Aa3lzJ17wv1/3Le7Ah
	2sZYwFSEcVkgKyvb5DM1pJLHtkyHNfVu2v9ApqE3jea4g6OGp1JFnfCZrlB1jqDIAvOjp1
	zvOy1UKVLJfZdkjZpEgsrbgMnhKiE7Ceuay7lPZdUGzbbb7n1BUaxBgoL05FCw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797849719;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=pG3nIJnfz2CNIFPKvjWBywNdeP2MRMP/vhggwCNj0RM=;
	b=frixoFZRS1PK8UYR8NkosMjCQ38STXTtmgSPjFBCgw19NbfHnUDkfQwGYJSGpC9+um/BMp
	2XHzA7/8VG5+rbBg==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Alvin =?utf-8?Q?=C5=A0ipraga?= <alvin.sipraga@analog.com>
Cc: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Alvin =?utf-8?Q?=C5=A0ipraga?= <alvin@pqrs.dk>,
	Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Sean Young <sean@mess.org>, linux-pwm@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH] pwm: core: disable interrupts when acquiring the atomic
 chip lock
Message-ID: <20261221104157.h6xlZXrT@linutronix.de>
References: <20261218-pwm-atomic-irqsave-v1-1-d154b40cfec6@analog.com>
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
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20261218-pwm-atomic-irqsave-v1-1-d154b40cfec6@analog.com>

On 2026-12-18 16:00:21 [+0100], Alvin =C5=A0ipraga wrote:
> PWM chips' .ops calls are serialized through a per-chip lock in the
> core. If the chip advertises pwm_chip::atomic =3D true, an atomic_lock of
> type spinlock_t is used. These locks were introduced in the blamed
> commit below.
>=20
> pwm_apply_atomic() may be called from any context, including hardirq.
> Indeed, of the few users of this API, pwm-ir-tx does exactly that: it
> calls pwm_apply_atomic() from a hrtimer callback which - on
> non-PREEMPT_RT kernels - runs in hardirq context.
>=20
> pwm_apply_might_sleep() is basically the same function, except that it's
> not allowed to be called in atomic context and contains a might_sleep().
> Internally, both can call ops->apply(), wrapped with the equivalent of a
> spin_lock(&chip->atomic_lock).
>=20
> This situation can lead to a deadlock. Consider an atomic PWM chip with
> two channels, one consumed by a user (P) in process context, and the
> other by a user (Q) in hardirq context (like pwm-ir-tx):
>=20
>   (P) pwm_apply_might_sleep()
>   (P)   spin_lock(&chip->atomic_lock);
>         // IRQ fires for (Q) on the same CPU
>   (Q)     pwm_apply_atomic()
>   (Q)       spin_lock(&chip->atomic_lock); // deadlock
>=20
> The problem is that (P)'s spin_lock() didn't disable interrupts, so it
> got interrupted by (Q).
>=20
> There are other APIs besides pwm_apply_*() which lock in the same way,
> and for which the above scenario can be rephrased.
>=20
> With a synthetic reproducer in QEMU, lockdep rightly complains with:
>=20
>   inconsistent {HARDIRQ-ON-W} -> {IN-HARDIRQ-W} usage.
>   pwm-dl/0/64 [HC1[1]:SC0[0]:HE0:SE1] takes:
>   ffff892601dc1e30 (&chip->atomic_lock){?.+.}-{3:3}, at: pwm_apply_atomic=
+0x35/0xb0
>   ...
>   locks held by pwm-dl/0/64: 1, on CPU#0:
>    #0: ffff892601dc1e30 (&chip->atomic_lock){?.+.}-{3:3}, at: pwm_apply_m=
ight_sleep+0x46/0xb0

So the intention is to have an atomic user without any sleeping locks.
Why is there non_block_start()? It has been clearly demonstrated that
lockdep would catch any of those.

> Fix this by using the spin_lock_irqsave() variant instead. While it can
> arguably lead to longer irqsoff periods triggered from process context,
> the underlying PWM chip is atomic anyway, so it should be relatively
> brisk in its ->apply() op and the impact should be quite minimal.
>=20
> On PREEMPT_RT this change has no effect, since spin_lock_irqsave()
> doesn't disable interrupts there (it's exactly the same as spin_lock()).
>=20
> Fixes: 1cc2e1faafb3 ("pwm: Add more locking")
> Signed-off-by: Alvin =C5=A0ipraga <alvin.sipraga@analog.com>

Reviewed-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>

Sebastian
