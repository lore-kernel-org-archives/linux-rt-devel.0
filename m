Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797849994;
	b=Eov6BJIGv4yU2PNy18ioQSXdw4RblB/6tlCjKu0UwPij1RPLvg5LWzg7a+ReRJovhhMp
	 wXDCNAnht98EXrV98OpD3r8/YKBzZelLtfpnkQKShXjTBLqzKVQsLmDhKTb5NMLLn5jea
	 jdCaxrc7hk4H9Q7iGxO506nstuWG5r2YZcM1SNlw9MZuf6M0ILHMnPpyGGECclRF8sXS5
	 nmswAVzndrhCkXc54Li/xUEDWS6x/vqPf/rMslupojwzLVU3Ro4xrd07oHJIR31BlCqtj
	 c1M/zl7rzQPIHPW1XSKKK+bMH8T45r7yVHbt2GPbiTFrnXrTuFC4iT26bnZ/sk/gAgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797849994;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=YvVwUTlxRG0rcnfew8b87XZ7ckIc6lOYuyJ/VzHlUk0=;
	b=2mCJF31aAFfB7iIpGAhJo2W3E3lyZ/Z6ijb/KOYDIQPUpIKT1I2bne0kTI+sw1YMy7HI
	 9GMj04QnfkZAVw+cCF6/ZFNCm5krlFvRR5pI80jjqZQIVP4j5kvsppm4qo/8xsLUQ5/Rl
	 8I5bfoQi7lGnrOMHGlfSRmrqLP2Ti9rO4RB6yRLYzhMVCN2D4S6+pu0jX0HHEfgWDCIuk
	 DnQlFRT/f1rmOaWfSPHVIFIhg5Lkxnttb6m+rADCwJQMlrb59mRNq58bneedvf9LvtSUX
	 ptjRxr+n/0m+RnmR2hElcwTqo8W4e2Bz4R2JJMieYU0ereU49JkgMvdbsPlWrSXU7dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=TFNMlJcj;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=1dATpy1O;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20E29606A31A
	for <linux-rt-devel@lists.linux.dev>; Mon, 21 Dec 2026 10:46:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20E29606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=TFNMlJcj;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=1dATpy1O
Date: Mon, 21 Dec 2026 11:46:31 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797849992;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=YvVwUTlxRG0rcnfew8b87XZ7ckIc6lOYuyJ/VzHlUk0=;
	b=TFNMlJcj/+Hnn21R5lxRNNwsUA68e2u+7IHjBbSl3dTGTGiNOf9MEmIC0dBJkMt1yU/g5E
	JJWKL2rKJ+pSi/+c3cl8aEA/y3MuHMAaGv+j/Tv3Xmiv+QlFY0fGa9qJTWfgfVn90dcwHB
	hG1SCSN6PSj3LUC/HBeQR+VFI2qy/0vu0fbFu5FM2S8kuyfmqUMi6Bc3Yy9Ovt39WYPtk3
	aE9LQMNo3wdUcOLAQWnUQD5M7MHTsJe7mTUzBK/1LSvTvxejiZw2rchbD2LQkIy6WlEXNU
	kcgiSZRlKWrg2Q7O50x9FRQtqUTufsUxhHp8D12DyJ3rYMK890oTWOTeB/WRCQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797849992;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=YvVwUTlxRG0rcnfew8b87XZ7ckIc6lOYuyJ/VzHlUk0=;
	b=1dATpy1OD05UfJs9U+Uev6muV7OdgqaqWV4xgYb6dniDf34k9MdsnAQMmJ89F8aqXxV4uM
	Thpfw7O3K/LU5tDQ==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>
Cc: Alvin =?utf-8?Q?=C5=A0ipraga?= <alvin.sipraga@analog.com>,
	Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Alvin =?utf-8?Q?=C5=A0ipraga?= <alvin@pqrs.dk>,
	Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Sean Young <sean@mess.org>, linux-pwm@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH] pwm: core: disable interrupts when acquiring the atomic
 chip lock
Message-ID: <20261221104631.lrzLtjYk@linutronix.de>
References: <20261218-pwm-atomic-irqsave-v1-1-d154b40cfec6@analog.com>
 <20261220115059.b3ca24f37e62f09c@analog.com>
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
In-Reply-To: <20261220115059.b3ca24f37e62f09c@analog.com>

On 2026-12-20 11:50:59 [+0000], Nuno S=C3=A1 wrote:
> IIRC, we should have ways to see if we're already in IRQ (or user) contex=
t so we
> could, in theory, decide what API to use based on that. But likely not
> worth the trouble. So...

All the functions like in_irq() are usually not meant for drivers. We
had plenty of cases where this led to bugs or other headaches.
If this just an optimisation regarding spin_lock_irqsave() vs
spin_lock() then it is not worth it.

Sebastian
