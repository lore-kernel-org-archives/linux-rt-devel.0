Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797012466;
	b=z+R0E9PejEkWfVnWWxTjfXli8Pw2jVOVENY5iJmOWrs7Bx/Ldlast5zyztdJ6JI+qCvu
	 Y22kbSJoHEzQ+2GxlZyxku0Q87CytZiRuooOFF2iwxe8XUYSEI3mLV2ivNWMyM20F/t8S
	 Kjgb73kiQUVUDj6YwrtKNzrpGWN7hHoC+bbqYdPOw0wdr1TRNtO57de1PJ9UCmHFUAR9N
	 7dM73aZX1ubMibTxPKNzLOEn4vdjgVYE1su2uplgc+pBg9ghHGadDZTcjPWtxWPnE1/oH
	 OXiodLM8hxsuKsp1YFyxpWOamscBsEHRGv3AY4J+PGBMJGlwt6MrO8cPETn+7N4qeQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012466;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pNIMoSADMvL//CCUAH1+fIH6unGb/PEbdjB5OixKk44=;
	b=DvZmZ1If8ODLKCOci1U0akVfY3S2My2r9kWgbavfnShW9serYgvoCNaLfmYyT4TbtKi6
	 lxLJ2K5Mkb4ZY8Cfx9IDAfJb8xWNmSa6NGPSg83Tjt1mpBnoJl/4HrX0AVkDKdbdk1Mbd
	 2gv7xTvHdiYdnWJ9fIEQSY0Z9Y68+Dw9Iq59Qzf12E94b94cl48SpN1kBpBs7AR3va93U
	 R2RcSRx+oLK+VVvngC0H+F9X2W9wrZLPeWlIDJ63OofEZ4PqZ2veqolZwy7coAykdddQF
	 7bEeq1gGa+yM8a/zJ34x091Zh2CbvmLyqY/Gmn+0hoYNY6QffANrZoX17ydGJvJRQ4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MqzGZI57;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9EF1606A31A;
	Fri, 11 Dec 2026 18:07:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MqzGZI57
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4139E1F01562;
	Fri, 11 Dec 2026 18:07:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797012466;
	bh=pNIMoSADMvL//CCUAH1+fIH6unGb/PEbdjB5OixKk44=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MqzGZI57Uym/HZShz67EFtS6D6FYERAyqkJq53I1B7/Y2yJJVNYqElmyolXBU/b7d
	 tVnqIkO9aAi0kR1+Mg8NaXUquIF1Ern/mNM0WDKuuYKgqK5vSaXZhg/dlncaUXSeOF
	 s4vJmKvPW9hJ4BA+bGLQ/rZn88J5pKc3TFKBXv/CQm1pbp4CrE+uWSKyuL0eQX4gHu
	 jYN2qvr6cce1zYOj+Y3zTa6DAoYhF6Z3W8rnax64eVL+GEcnhxTTEVCvwlJDFpsgXs
	 sRSlntiNQfmN7Eu1InSOQRFF7CTG4RanMzPoSbcuNPbVlmoLJUQBFO98iAWelkXsti
	 OW7PuSZMSy3fQ==
Message-ID: <sashiko-outbox-264216@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 43/58] sched/deadline: Check the runtime of a task
 that comes back runnable
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <e6088c93719acc3a1f5c2e8f83f0c900c9fc4393.1797008330.git.mathieu.desnoyers@efficios.com>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com>
 <e6088c93719acc3a1f5c2e8f83f0c900c9fc4393.1797008330.git.mathieu.desnoyers@efficios.com>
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
Date: Fri, 11 Dec 2026 18:07:45 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] sched/deadline: ENQUEUE_CLASS in enqueue_dl_entity() drops
  fitted debt
--

commit a8c142d1d34f82261b69b031dd75ab562f435ede
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

sched/deadline: Check the runtime of a task that comes back runnable

This commit calls update_dl_entity() in enqueue_dl_entity() when a
non-boosted runnable task enters SCHED_DEADLINE with ENQUEUE_CLASS, so
remaining runtime from previous parameters is checked against the new
ones.

> diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
> index 223cf305437ba..b4c876290ca5a 100644
> --- a/kernel/sched/deadline.c
> +++ b/kernel/sched/deadline.c
> @@ -2943,6 +2943,14 @@ enqueue_dl_entity(struct sched_dl_entity *dl_se, i=
nt flags)
>  		update_dl_entity(dl_se);
>  	} else if (flags & ENQUEUE_REPLENISH) {
>  		replenish_dl_entity(dl_se);
> +	} else if ((flags & ENQUEUE_CLASS) && !is_dl_boosted(dl_se)) {
> +		/*
> +		 * The task enters the class runnable. It may come back before
> +		 * its deadline, with the runtime left from older parameters.
> +		 * Check that runtime against the new parameters, as a wakeup
> +		 * does.
> +		 */
> +		update_dl_entity(dl_se);

[Severity: Medium]
Can keeping (flags & ENQUEUE_CLASS) here cause enqueue_dl_entity() to
drop the runtime debt fitted by dl_setattr_period() later in this series?

Commit "sched/deadline: Keep the debt of a task across a change of
parameters" fits an in-progress period in dl_setattr_period() and clears
dl_new_params in __setparam_dl() so update_dl_entity() is skipped.

Because ENQUEUE_CLASS remains in this condition alongside dl_new_params,
a runnable task returning from SCHED_OTHER with new parameters and
positive remaining runtime (dl_throttled =3D=3D 0) still runs
update_dl_entity() -> dl_entity_overflow().

For example, a task with 2046 ns runtime and 1 s period that runs
1022 ns and hops through SCHED_OTHER back with 2047 ns runtime gets
1024 ns kept and deadline =3D now + 999511481 ns from dl_setattr_place().

In dl_entity_overflow(), the DL_SCALE (10-bit) right shift computes
right (976085) < left (976562).  replenish_dl_new_period() then resets
the period, discarding ~500 ms of debt and granting a fresh 2047 ns
runtime.

Once commit "sched/deadline: Add a flag to check the runtime at the next
enqueue" tracks parameter checks with dl_new_params, dropping
(flags & ENQUEUE_CLASS) here would avoid overriding dl_setattr_period().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797008330.gi=
t.mathieu.desnoyers@efficios.com?part=3D43
