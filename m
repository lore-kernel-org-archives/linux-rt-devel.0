Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796802971;
	b=kwPdsAu1wyazC8VeFUmCE0WqxhkBbhRTnGVMBMiUQFpUF6YTNUESkxxCdhID/0KDQdyl
	 2fDNODSzi0YDfFt3oCqJDz2ZbmrEiucNPfKCvINuYkBQQL60h9xp0VhQ9YQGjckMEqCnZ
	 n5pH1tBvokauWH0bvvat9jheUm8tnm3qnuKnyAtq4zJTAzaljcA1d1HfCwW8q8NCewoLR
	 68rc5VeoRyG3zR3ZALZamRFSkrI+68/Iz/kfeFO05qUbZOl0SRGEPprsZGfF+eV9YLOcn
	 FiFEKzNE01+IAnKxiYNxQn8svUQAP0CLUaiUHnObcJ+xoLiqx8+i8rGHIFIaF8JXiWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796802971;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=kwBHUqUsLyGx7Qr0UgLY5BvFqmY7hS810PM8RK8ytGA=;
	b=imBQsXmG/II7IN1CyuSymm8coaH9SNZHIF0+u2KTfJp0/ULaDopdpfihmFHy3znNFSpK
	 fZkG1ghtckwKcHDC2DnkUDeo7tCt5aiqvAj7eOr7UO1XPHJimmZcE+G5dlePpHs0IbrBk
	 yUjPWeKmOTw2yhh7q157LkMRbGgc8KmT8nOhKrNMYTbUPdRUQEXB8Y7RcOVrWYYk6HSmt
	 Rr5EjcRYgjs0VW6mHFRhPtwtTy9OIiQydCffeblNxYfxqodYLBSsJxuzCgM0qXUO5Af0E
	 F8ZadpSe/erCISYMV0t+wdGdoUmnpqKa6SdHAjmqXbDywSPQyS6NkgoyiMdFpmfh1Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=djRgp+Bb;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=+jnoVDKK;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AACAD606A32D
	for <linux-rt-devel@lists.linux.dev>; Wed,  9 Dec 2026 07:56:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AACAD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=djRgp+Bb;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=+jnoVDKK
Date: Wed, 9 Dec 2026 08:56:07 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796802968;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kwBHUqUsLyGx7Qr0UgLY5BvFqmY7hS810PM8RK8ytGA=;
	b=djRgp+BbWTJAW5JhDARhK3sHw2Lj5/pCjFdhnTGmBGsUN/tFHtNKQMjdF5CxVW0coB9RWD
	xoR4cBgbu9mgmmzkNMRpUexpbnMuZWY29kfk4KEk54B+NHXVreRIZbGmTQ6pm0wKq3ZJqk
	A9n+X/5OChROF76/U970ZnCzNdOfAuxF0CqQrP5aIupQLm86ZYzGiYYhndstnqMlQeH6p0
	3LqjW9CFPMNaE+be8VtL14KquQR7Amuf8w+6UKwk2r+1HTxyXqD0eLabEoc44nZ5joV96B
	tofNTM+VyIlhxfwUhPxAr0Zm9M9kBLK2rVHMQaTGX9fYamD28zBnP1/O9+xq9A==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796802968;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kwBHUqUsLyGx7Qr0UgLY5BvFqmY7hS810PM8RK8ytGA=;
	b=+jnoVDKKCpRwI6TykIvvthJnhKenZ7A+JQvf6tX+6aE6+f2GwEchmJrlKVUigZFFYR322P
	AP2Y8F2IrIAh19CQ==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Yiyang Chen <cyyzero16@gmail.com>
Cc: Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Thomas Gleixner <tglx@kernel.org>, Xin Zhao <jackzxcui1989@163.com>,
	linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] softirq: Limit the BH count warning to RT BH lock
 users
Message-ID: <20261209075607.3AP4SjYf@linutronix.de>
References: <4103eb7e6caea1afad16e5523ded3f2a30c40ee8.1795455101.git.cyyzero16@gmail.com>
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
In-Reply-To: <4103eb7e6caea1afad16e5523ded3f2a30c40ee8.1795455101.git.cyyzero16@gmail.com>

On 2026-11-24 01:42:11 [+0800], Yiyang Chen wrote:
> __local_bh_disable_ip() warns if a non-preemptible task first disables
> BHs while the per-CPU BH count is nonzero. Without the RT BH lock,
> this check can turn off lock debugging on a valid call sequence.
=E2=80=A6
> Guard the warning with CONFIG_PREEMPT_RT_NEEDS_BH_LOCK for as long as
> the lock is optional. If the lock is removed, as discussed earlier,
> the check can go away with it.
>=20
> Fixes: 3253cb49cbad ("softirq: Allow to drop the softirq-BKL lock on PREE=
MPT_RT")
> Link: https://lore.kernel.org/lkml/20260310115534.3477871-1-jackzxcui1989=
@163.com
> Signed-off-by: Yiyang Chen <cyyzero16@gmail.com>

Reviewed-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>

Sebastian
