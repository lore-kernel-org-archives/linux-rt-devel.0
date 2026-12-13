Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156936;
	b=s5RjaR7ejvJ2aTx5iRg9K2LkUuBevGAl8v8TQlLQHxzGQ8aSSPFSpG0ix/uxLGOSp0HL
	 ViRcfWuHdp2ogpKVsopzMxNWfdP9RfHy17E2l14FIO4hrNJ9JOC7ETFUyzDybSwjYbrfH
	 17vpWlZ9ZYGJiPJRBMRPs2j69XJZqt+yqedAQuw4VMiiXp16Njma1bGkWDXtpz3hCoCiT
	 l8jICfM+E+gTa535/mSamJHmLEVj8vpmLN9PFO67n2SWTDGamMy7eYIRcAPoycg1HX5yT
	 xmCuduEb5530TI2GU+4cEun8eXYTHVUYLFpl6dImfpeXi3YfyJT8Hg1Ouf4CKUdYefQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156936;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KuT70pHa/Xp1Kkxy1YHp5Sb9p1O0xRmA4XXNZ87psUM=;
	b=RSYjwLbIgzZTZ9mSOhBFFcNV8l1bYEGxwrl/OHpZTXwtJl+x5MqDqoDcQcvNYmILqVze
	 jAIxif3FrI5B+la28THlDf4qIXbS6JSttCitu2bi3zqXJomtKBGIrTUW/biND1nYrKggi
	 jj7eDDs7LVrjmJlFyXEXzHwOzhCj32ZPBwTLwaScmmV3KDkI4sza2x5us3fXBfrFa5Uha
	 kMZD/imZRgk6VY2stsKPncV4TxGXHvJOG1QbmiYMyG1UritCmx/+9Jnre3CKC8RTZt0Fy
	 elVcWeRQqkit5Sf2K2/LXYfXtw8tb3yIOIVdrb1DAUTs+66OQUwpzoslm47x0g0PHMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NiVZFao8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87690606A32E;
	Sun, 13 Dec 2026 10:15:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NiVZFao8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEE5E1F00936;
	Sun, 13 Dec 2026 10:15:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797156936;
	bh=KuT70pHa/Xp1Kkxy1YHp5Sb9p1O0xRmA4XXNZ87psUM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NiVZFao82n5Fb5JF5DlX3ZXb0Zy61PPG8plhxBqEoRldIz2Mk4jxC6bShrAuZIVhi
	 cqtVJ2xfBtzHLMmgmBVa1E+mTDoHnf0V1U1KzkDZI/fVHKWHpBezjZ2dARU3+6+/Pt
	 L8mAQPKqnd7cIhV974LDQ/w15fFUpYy/VBmovGqEtmX9NyV1PMBelMElSilQo9hWb+
	 24QfG2yDCxev6LyTwhqkPiIelYlCTH+gQb9MnThZdXmggmnszVQLUvfqAShnD2pyiv
	 82skbcSLigjLEqXao9k2znyJM313JRn07YQZVv2YUCMgdWAK/lNqFCETH41x6x6lQp
	 iokZylof9rEiQ==
Message-ID: <sashiko-outbox-266619@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] net: wwan: iosm: Use raw spinlock for task queue
Reply-To: sashiko-reviews@lists.linux.dev
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
In-Reply-To: <20261212101511.82121-1-shanshanzhang711@gmail.com>
References: <20261212101511.82121-1-shanshanzhang711@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 10:15:35 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net: wwan: iosm: false PREEMPT_RT premise for raw_spinlock_t
  q_lock
--

commit 39b6b9bf1eb50a338fe6cb959d08145dedd14388
Author: ShanShanZhang <shanshanzhang711@gmail.com>

net: wwan: iosm: Use raw spinlock for task queue

This commit converts q_lock in struct ipc_task_queue from spinlock_t to
raw_spinlock_t, updating ipc_task_init() and ipc_task_queue_add_task().

> diff --git a/drivers/net/wwan/iosm/iosm_ipc_task_queue.c b/drivers/net/ww=
an/iosm/iosm_ipc_task_queue.c
> index 069075481825e..70f12252160c1 100644
> --- a/drivers/net/wwan/iosm/iosm_ipc_task_queue.c
> +++ b/drivers/net/wwan/iosm/iosm_ipc_task_queue.c
> @@ -92,7 +92,7 @@ ipc_task_queue_add_task(struct iosm_imem *ipc_imem,
>  	/* tasklet send may be called from both interrupt or thread
>  	 * context, therefore protect queue operation by spinlock
>  	 */
> -	spin_lock_irqsave(&ipc_task->q_lock, flags);
> +	raw_spin_lock_irqsave(&ipc_task->q_lock, flags);

[Severity: Medium]
Does q_lock need to be a raw_spinlock_t?

All five hrtimers in ipc_imem_init() use HRTIMER_MODE_REL without
HRTIMER_MODE_HARD.  On CONFIG_PREEMPT_RT, __hrtimer_setup() forces
non-hard hrtimers onto softirq expiry (softtimer =3D true), so their
callbacks run in preemptible softirq context where spinlock_t is valid.

No other caller of ipc_task_queue_send_task() executes in hardirq context
either; ipc_msi_interrupt() is registered via request_threaded_irq() with
a NULL primary handler in ipc_acquire_irq(), and lockdep_hrtimer_enter()
likewise permits spinlock_t in non-hard hrtimers on non-RT kernels.

Switching q_lock to raw_spinlock_t unnecessarily disables hardware
interrupts and preemption and busy-spins across CPUs on CONFIG_PREEMPT_RT
hot paths.  The Fixes: 3b575260cb86 ("net: iosm: bottom half") tag also
queues this unnecessary change for -stable backporting.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212101511.8212=
1-1-shanshanzhang711@gmail.com?part=3D1
