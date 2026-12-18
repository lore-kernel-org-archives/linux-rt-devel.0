Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797610194;
	b=P3zE6ZjM8YiSWLaaONbNzVUoPmJ2cMVOl2Rg73W6o3JuS4yNPTKjhihrg2og+wXNNreE
	 X/Z1kTLU7zkgWN5cEfaXXsuab+ibD52ejCFnaf+/OnkKyk6aq6Qi0pwIB0Lrrqd+Ljhr6
	 l4LT1B+UgWcc69eGV5R4PMwvFMOOX2tSX4zxGnl74tdoB0QAeMRUaWoY9RGNht6ISSXeJ
	 mby+ickwDH9EcglJZ/ycb0AmME7QpRkPQ6M5Lcvq4E9ujlFNtSU/CytD85oqewrRfWTPq
	 pOPeW77pg8FDomdTjXkP4n0HvpJvW5xxW9n+OUAWn3Y5mEkfhXd6yluoruJ8Kyqa2Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610194;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Y74tMCbkT0DWAqtYta1LJ0T3Gbsg26Co9vRfiSNefyk=;
	b=x3iMdOZ+7Q/5tN8E/exsC9AfmFTZxoBqkkFSjho8RTnYEFfGHyJWsIEFSX4W6Q66vCYX
	 XiWnEi19pYoCuM+ZXhh8K8AIO6LzgE5pb2yEgH6oNqmBY/MSyEhHR0ilwiTxLyyYMmw0+
	 4obEiu/ctyngvYblC/9YEvI90j2XyXMCskAyxW+cbJeWG1RyVNnwP/3DZu3PEDQTaUmZo
	 2rt41lwIVwQApi1SKiRgvS/uz19TCLD/LCaJNtVYYZnfErnP9SJ6gkpTGDvDljWXsTrMf
	 7LsuI4zrxzQRdduIVswXYGwd9BC+Bqy4SoIxNbYeLh4AlMY3wEAbCEB58TK8Kl0Ev+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hfrxvNT6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 653CF606A32D;
	Fri, 18 Dec 2026 16:09:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hfrxvNT6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB7981F000DB;
	Fri, 18 Dec 2026 16:09:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797610194;
	bh=Y74tMCbkT0DWAqtYta1LJ0T3Gbsg26Co9vRfiSNefyk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hfrxvNT6GrU0uf6WA85R8xfSPx+lSNNaGBkCCFBJyQN/uUgHiggtKGKug2RqcTEeL
	 sbPOabWMf1VBLyffE/S8xSv/5T4iua4RaIeavUU+Ieigy0mxSFk6dfekjyKNNI4+Vg
	 4L3lYsZmG1p+bwewXvptaqazxnAzCq+VKBvuWcK9ezjP5Ji5AaIiB47pI7G4+OJQB4
	 WRkZHn2f2JTreRYeMOdEDBamqyDM3NCtylows6g2TSzkYMgar/GW+Mfv3zEcECSHh7
	 W5MjrH8sLt1rWXrSpqlpW6G56JVwWKynI6izIu2HnhsXRTx3oG3UgUP5d+Slkql1gM
	 t7QLzjfY8IP9Q==
Message-ID: <sashiko-outbox-278146@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 04/17] sched/deadline: Lift the throttle of a task
 boosted while asleep
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <742b0ce5aca4a9b190c066fe972352b7b4a8708e.1797608828.git.mathieu.desnoyers@efficios.com>
References: <cover.1797608828.git.mathieu.desnoyers@efficios.com>
 <742b0ce5aca4a9b190c066fe972352b7b4a8708e.1797608828.git.mathieu.desnoyers@efficios.com>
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
Date: Fri, 18 Dec 2026 16:09:53 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] sched/deadline: dl_task_timer() leaves stale dl_yielded when
  unthrottling
- [Low] sched/deadline: dl_task_timer() forgives pre-boost CBS overruns
- [Low] sched/deadline: dl_task_timer() lifts throttle without advancing
  deadline
--

commit f3d2cfc2bb62e6ff7c0b8936c581f69a49840236
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

sched/deadline: Lift the throttle of a task boosted while asleep

This commit clears dl_se->dl_throttled in dl_task_timer() when the timer
fires for a sleeping PI-boosted task, so that a task boosted and deboosted
while asleep is not left permanently throttled when it wakes up.

> diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
> index e02f117b214f6..17256b5c431a6 100644
> --- a/kernel/sched/deadline.c
> +++ b/kernel/sched/deadline.c
> @@ -1363,11 +1363,17 @@ static enum hrtimer_restart dl_task_timer(struct =
hrtimer *timer)
>  	}
> =20
>  	/*
> -	 * The task might have been boosted by someone else and might be in the
> -	 * boosting/deboosting path, its not throttled.
> +	 * A boost overrides the throttle. enqueue_task_dl() lifts it when a
> +	 * boosted task is enqueued, so a queued task needs nothing here. Lift
> +	 * it for a sleeping task: it can be boosted and deboosted before it
> +	 * wakes up, and nothing else would lift it then. Its deadline has
> +	 * passed, so its wakeup starts a new period.
>  	 */
> -	if (is_dl_boosted(dl_se))
> +	if (is_dl_boosted(dl_se)) {
> +		if (!task_on_rq_queued(p))
> +			dl_se->dl_throttled =3D 0;
>  		goto unlock;
> +	}

[Severity: Medium]
Can clearing dl_se->dl_throttled without clearing dl_se->dl_yielded leave a
stale dl_yielded flag across the next wakeup?

If a SCHED_DEADLINE task holding an rt_mutex calls sched_yield(), switches
to SCHED_OTHER before its 0-lag time, blocks before inactive_timer fires,
and is then PI-boosted by a SCHED_DEADLINE waiter, switched_to_dl() cancels
inactive_timer and dl_yielded stays set when dl_task_timer() fires.

On wakeup, replenish_dl_new_period() leaves dl_yielded set, unlike
replenish_dl_entity().  The first update_curr_dl_se() then immediately
throttles an unboosted task for its new period, or zeroes a boosted task's
fresh runtime and pushes its deadline back by an extra donor period.

[Severity: Low]
Does this discard pre-boost CBS runtime overruns when a sleeping task is
transiently boosted across dl_task_timer()?

If a task overruns its runtime by multiple periods before blocking, the
non-boosted path calls replenish_dl_entity() to advance dl_se->deadline and
deduct the negative runtime.  Here, dl_se->dl_throttled is cleared while
dl_se->deadline stays in the past and dl_se->runtime stays negative.

If the waiter times out before the task wakes up, the task never ran under
the boost, yet update_dl_entity() calls replenish_dl_new_period() and
grants a fresh full period without repaying the pre-boost overrun debt.

[Severity: Low]
Is dl_se->deadline guaranteed to have passed when dl_task_timer() fires?

dl_timer runs on CLOCK_MONOTONIC, which is NTP/PTP frequency-adjusted,
while rq_clock(rq) uses raw sched_clock_cpu().  Under positive slew, an
implicit-deadline task's timer can fire while rq_clock(rq) <=3D dl_se->dead=
line.

If the task is then deboosted and wakes up before rq_clock(rq) passes
dl_se->deadline, update_dl_entity() skips replenish_dl_new_period() because
dl_se->runtime <=3D 0 makes dl_entity_overflow() return false.  The task is
enqueued with non-positive runtime and its stale deadline.

It can then preempt other deadline tasks and run unbudgeted until the first
update_curr_dl_se(), which immediately re-throttles it and sets dl_overrun
again, potentially delivering a second SIGXCPU under SCHED_FLAG_DL_OVERRUN.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797608828.gi=
t.mathieu.desnoyers@efficios.com?part=3D4
