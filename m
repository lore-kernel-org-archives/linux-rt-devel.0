Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797012623;
	b=SfZ28XHN/U74CM4q540ped2GToInpmsfd3rSPfx4ikgNRxr1aiMT3+YnPHOm2y+VQk6L
	 O6VTB29FVIvC+efQ4JgyL+mvw542Yvx30MJrVVnxn+WOjo73u3meP+LfGpubXSSUSDt2i
	 jCFiSm9/E2rEyyD/SdhzXSE483oL2uWY6j/9M3EjOsycvrAkh4dGmhumej5fT3GMX9xcX
	 X3UQbZFxF8UIOyK+iGdQM/zUjSCxnvpMInIQHEZjb8F90XuuAH+gou3Q/hin4bJMZXmg/
	 yHSUxFWxpgfsJz9HNercl2m7B0T57C9+ariMmu+HWTIddx2KTUmYQJtU4QqMoiNFJ1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012623;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hiA0ry4DFwu8u0lQ16lJTvpZsaBH8OmIYYkBhHpcVkc=;
	b=R67x3eLdWbWx/YL/MQCMlIfyjCbM8As8yVxi9lo2owG1SiXedTZZd3RJa2tBXiujn5RC
	 PZCjMH+70sC9sFQK00A8NtsxtJ6P3+WxbA+ZdrwX5TkOdmgrqbGqEtJqMXxew8Ynkx4Qj
	 OKvbrODaCsZ9ORtgWPAK/LW7bh5S1m5FSBnBttFKNUX38BcTfF1p2ddoKLT021xpM8uGf
	 EC0iSFN4U8UQoR4vG3INc6O19pid1ieCX70b2FvVD5hYrWyXDudMTJMPfS4Y+00anF0Ic
	 ZMEKWJK6hU3QIQvx4Jm7fL2XGH+Fis/dhQTWbjMt/6bsfrFJi4V25nq3Q/tP5YKJGwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=curFcNoa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C07B7606A31D;
	Fri, 11 Dec 2026 18:10:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=curFcNoa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 221941F01562;
	Fri, 11 Dec 2026 18:10:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797012623;
	bh=hiA0ry4DFwu8u0lQ16lJTvpZsaBH8OmIYYkBhHpcVkc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=curFcNoaY/5DTWLM1VgxKfuMTlzNO7MYIIR/dtB0Xa1JGqAJnCvJVyDzus6cgzZEy
	 vg2BOHF/TnBfDhB5NeJ1rSvAnawqy6BuPK58tBH0KpkD9jF+/3Be22Q1LHfpbSnch4
	 IzBFWMSb78BFurv9xc9uvWfCWh+QNlM58y11BFV5stqP2dGMnaR/AY+k2MSmErn4Uy
	 6HrW9wOVFQVyvV9ZLFHL2zNjk9VMvfW84LowkYyOe4TzIigTONBMaXuyP9MYCj3yGQ
	 9f5/vSygADUIf7YKxrIfQNTV9tla0KOtcvw75F2LlFJ+GvBo1Z3alXAwqBE9IvDucy
	 PNYbZq3+KBczg==
Message-ID: <sashiko-outbox-264226@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 46/58] sched/deadline: Add a flag to check the
 runtime at the next enqueue
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <7dcc9ad7c0a744cc88158fbf07306c165d7bb198.1797008330.git.mathieu.desnoyers@efficios.com>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com>
 <7dcc9ad7c0a744cc88158fbf07306c165d7bb198.1797008330.git.mathieu.desnoyers@efficios.com>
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
Date: Fri, 11 Dec 2026 18:10:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] sched/deadline: enqueue_dl_entity() skips dl_new_params check
  on replenish
--

commit b225a1879290fb39c3def70d257c311dc5124040
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

sched/deadline: Add a flag to check the runtime at the next enqueue

This commit adds the dl_new_params flag to struct sched_dl_entity so
enqueue_dl_entity() runs update_dl_entity() on the next unboosted enqueue
after a parameter change.

> diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
> index f26494ca7ffc0..83e2a8e8c2f3b 100644
> --- a/kernel/sched/deadline.c
> +++ b/kernel/sched/deadline.c
> @@ -2899,7 +2899,18 @@ static void __dequeue_dl_entity(struct sched_dl_en=
tity *dl_se)
>  static void
>  enqueue_dl_entity(struct sched_dl_entity *dl_se, int flags)
>  {
> +	bool new_params =3D dl_se->dl_new_params;
> +
>  	WARN_ON_ONCE(on_dl_rq(dl_se));
> +	/*
> +	 * Clear the flag: the code below checks the runtime left, as a
> +	 * wakeup does. A throttled task gets the new parameters at its
> +	 * replenishment instead. A boosted task runs on its donor's
> +	 * reservation: keep the flag for its first enqueue after the
> +	 * deboost.
> +	 */
> +	if (!is_dl_boosted(dl_se))
> +		dl_se->dl_new_params =3D 0;
> =20
>  	update_stats_enqueue_dl(dl_rq_of_se(dl_se), dl_se, flags);
> =20
> @@ -2948,12 +2959,12 @@ enqueue_dl_entity(struct sched_dl_entity *dl_se, =
int flags)
>  		update_dl_entity(dl_se);
>  	} else if (flags & ENQUEUE_REPLENISH) {
>  		replenish_dl_entity(dl_se);
> -	} else if ((flags & ENQUEUE_CLASS) && !is_dl_boosted(dl_se)) {
> +	} else if (((flags & ENQUEUE_CLASS) || new_params) &&
> +		   !is_dl_boosted(dl_se)) {
>  		/*
> -		 * The task enters the class runnable. It may come back before
> -		 * its deadline, with the runtime left from older parameters.
> -		 * Check that runtime against the new parameters, as a wakeup
> -		 * does.
> +		 * The task enters the class while it is runnable, or it has
> +		 * dl_new_params set. Its runtime left may come from older
> +		 * parameters. Check it as a wakeup does.
>  		 */
>  		update_dl_entity(dl_se);
>  	} else if ((flags & ENQUEUE_MOVE) &&

[Severity: Medium]
Can clearing dl_new_params before the throttled early return and skipping
update_dl_entity() on ENQUEUE_REPLENISH violate CBS bandwidth guarantees?

Suppose a sleeping, throttled SCHED_DEADLINE task (period 200ms,
period_start =3D 0, runtime =3D 0, dl_timer at 200ms) is PI-boosted on an
rt_mutex.  While boosted, sched_setattr() shortens its period and deadline
to 101ms (runtime 50ms).

With commit "sched/deadline: Keep the debt of a task across a change of
parameters", dl_setattr_period() leaves dl_timer at 200ms and period_start
at 0 with dl_new_params set.  If the task is deboosted and wakes up before
200ms, enqueue_dl_entity() clears dl_new_params and returns early.

When dl_task_timer() fires at 200ms, ENQUEUE_REPLENISH runs
replenish_dl_entity(), advancing period_start to 101ms, setting deadline
to 202ms, and granting 50ms of runtime.  Since 202ms is still after
rq_clock(rq), replenish_dl_new_period() is skipped.

The task then runs with 50ms of runtime and a deadline 2ms away.  Once
that runtime expires, dl_next_period() is already in the past and triggers
an immediate second replenishment, which can cause other SCHED_DEADLINE
tasks to miss their deadlines.

Preserving dl_new_params across the throttled early return and running
update_dl_entity() after replenish_dl_entity() when new_params is set and
!is_dl_boosted(dl_se) would avoid this overflow.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797008330.gi=
t.mathieu.desnoyers@efficios.com?part=3D46
