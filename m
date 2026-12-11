Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797010170;
	b=ZztbHF/Fs9qZiARO2mLRSPNIGE9meYnzpd/QP1MmMGNfbP0gIE13fsfwLRTjcKXz6h1k
	 RdBF2s5vYCuRqSG3OaXrrY0wkg/w7ACFlbjg4XWfLtX7yUgtDa7JdrfBu8Afzk/KID87C
	 JiCn9cVWBjR8coq0wdPKNh4A2YI6xs0+eYsOI1ENdDikTx1t5FWWKLI+qhgeoqiac+kC1
	 Sjff4UvNX+5YoY9EjxGt9RirZyFxnxr/L92iTOmKq4fZRKKt8w5EBQRE+Qx7KaSIGlU23
	 gMfVl3lgZ7t6z2kGtaxq9+zcUl7PiQEitUbJIPRb14+vX3EJHBvRGvtnYSZ7yFF5Now==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010170;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uav+RXYj1r3lCAEZmz1PMKaHZEQE2tr8odn6yvZJ56o=;
	b=Yr62wG8pl87tvIapOzNIVYP9+CIFROaZfflerA+ixpqd7e34Blxn7VFYVQUk0+A1Be/n
	 Rt5wJOMcOR35HMwuwVnJk4NJO9AAO7pqVebsaB/2QiGZO4li9pcx/95z5aRbh/whJoN/a
	 QK7eBslOcrlAtKoK14pz2cgXRsiIZX5c2tznzb0F9veIyN8zPua0LwsToTUUx34uZMw2T
	 8IOv2kIgbkQkk6zAJKI4I0PxH6kh+3LGqRH7rs3soE0wUm49rxvxOEBe6qxngRvsg68ue
	 IyT9AlDAJGJJmGsOteefTVelqkjDrnUbmr0FNChmVvdOpJBrYl9+NMlcHRh3cuG6rFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eiCj8Ont;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FAEB606A31A;
	Fri, 11 Dec 2026 17:29:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eiCj8Ont
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C9231F01563;
	Fri, 11 Dec 2026 17:29:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797010170;
	bh=uav+RXYj1r3lCAEZmz1PMKaHZEQE2tr8odn6yvZJ56o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eiCj8Ont3Wz2eHgAdcEG1nl1xfLOWGo1WFbstsZSZCEASQpKKeZgwX2ZYUvOGL8H2
	 3Y8t0r5HUByCopj0ISwDse+DYsUF86D0XYv3kCmFUeZLc58wy631qUl+LOwa7z3Exg
	 24MQSduzmy8qQJmHNwjb3dVKgll4dX04BJdLy8MCjc1zkmbI/b6nIwQdQPBIKtyf9v
	 5KtaNLV2ij6mqWQi6BfjIHpUvY9LDOAWLY8nvTHA2I/6yzzh5B0eqlXS5+sZJhdTco
	 75SzbNQSPTMcto6hwlbii+Te4bYW4Ymnbdgoctp/ATuJbuCed0YFDR0WydNF8cPVdG
	 tej1xNLaSVF9Q==
Message-ID: <sashiko-outbox-264127@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 09/58] sched/deadline: Keep the deadline of a
 departed constrained task
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <40800c1040dfb412548a7c01675bbde1c113e346.1797008330.git.mathieu.desnoyers@efficios.com>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com>
 <40800c1040dfb412548a7c01675bbde1c113e346.1797008330.git.mathieu.desnoyers@efficios.com>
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
Date: Fri, 11 Dec 2026 17:29:28 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] sched/deadline: kept deadline breaks PI boost in
  update_dl_entity()
- [Medium] sched/deadline: dl_release_params() keeps replenished
  next-period deadline
- [Medium] sched/deadline: dl_release_params() retains stale deadline
  indefinitely
- [Medium] sched/deadline: kept deadline in dl_release_params() pins
  unused bandwidth
- [Medium] sched/deadline: dl_release_params() preserves PI donor
  deadline on deboost
--

commit 34a8625a4ad543f6c940141ddf761935c68c0697
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

sched/deadline: Keep the deadline of a departed constrained task

This commit adds dl_release_params() to preserve dl_se->deadline when
releasing the bandwidth of a departed constrained SCHED_DEADLINE task, so
that returning before its next period does not start a new period early.

Link: https://lore.kernel.org/all/axAxdNEE1Q2OuxNQ@jlelli-thinkpadt14gen4.r=
emote.csb/

> diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
> index c698afb57ea52..86e26c3ccb154 100644
> --- a/kernel/sched/deadline.c
> +++ b/kernel/sched/deadline.c

[ ... ]

> @@ -2347,7 +2348,7 @@ static enum hrtimer_restart inactive_task_timer(str=
uct hrtimer *timer)
>  		raw_spin_lock(&dl_b->lock);
>  		__dl_sub(dl_b, p->dl.dl_bw, dl_bw_cpus(task_cpu(p)));
>  		raw_spin_unlock(&dl_b->lock);
> -		__dl_clear_params(dl_se);
> +		dl_release_params(dl_se);
> =20
>  		goto unlock;
>  	}

[Severity: Medium]
Can inactive_task_timer() preserve a next-period deadline that
dl_task_timer() already replenished?

When a constrained task overruns its runtime (runtime < 0) and leaves
SCHED_DEADLINE before dl_next_period(), dl_time_to_zerolag() places the
0-lag time strictly after dl_next_period().  dl_task_timer() then fires
first while !dl_task(p) and calls replenish_dl_entity(), advancing
dl_se->deadline into the next period.

inactive_task_timer() fires afterwards and calls dl_release_params(), which
zeroes dl_se->runtime while keeping that next-period deadline.  If the task
re-enters SCHED_DEADLINE during that next period, it has no runtime left
and is throttled for an entire extra period.

[ ... ]

> @@ -3685,13 +3686,20 @@ void dl_clear_root_domain_cpu(int cpu)
> =20
>  static void switched_from_dl(struct rq *rq, struct task_struct *p)
>  {
> +	/*
> +	 * A dl_runtime of 0 means the task was boosted into the class. Read
> +	 * it before task_non_contending(): a release there clears it too.
> +	 */
> +	bool boosted =3D !p->dl.dl_runtime;
> +
>  	/*
>  	 * task_non_contending() can start the "inactive timer" (if the 0-lag
>  	 * time is in the future). If the task switches back to dl before
>  	 * the "inactive timer" fires, it can continue to consume its current
>  	 * runtime using its current deadline. If it stays outside of
>  	 * SCHED_DEADLINE until the 0-lag time passes, inactive_task_timer()
> -	 * will reset the task parameters.
> +	 * will reset the task parameters. A constrained task keeps its
> +	 * deadline: see dl_release_params().
>  	 */
>  	if (task_on_rq_queued(p) && p->dl.dl_runtime)
>  		task_non_contending(&p->dl, false);
> @@ -3701,7 +3709,7 @@ static void switched_from_dl(struct rq *rq, struct =
task_struct *p)
>  	 * Its deadline and runtime are the donor's. Reset them, so that its
>  	 * next entry into the class starts a new period.
>  	 */
> -	if (!p->dl.dl_runtime) {
> +	if (boosted) {
>  		p->dl.deadline =3D 0;
>  		p->dl.runtime =3D 0;
>  	}

[Severity: Medium]
Does checking !p->dl.dl_runtime miss a PI-boosted constrained task that
still has its own static parameters, letting dl_release_params() preserve
the donor's deadline?

If a constrained SCHED_DEADLINE task holding an rt_mutex with a
longer-period deadline waiter is switched to SCHED_OTHER, its effective
priority stays deadline so switched_from_dl() is skipped, its constrained
static parameters remain intact, and __setscheduler_dl_pi() installs the
waiter as its donor.  After replenish_dl_entity() refills p->dl from the
donor, p->dl.deadline holds the donor's deadline.

When the task unlocks, rt_mutex_setprio() invokes switched_from_dl() before
dl_clear_donor().  Because p->dl.dl_runtime is non-zero, boosted is false,
dl_release_params() keeps the donor's deadline, and switched_from_dl() does
not clear it.  Re-entering SCHED_DEADLINE after the task's own period ends
then throttles it until the donor's next period.

[ ... ]

> +static void dl_release_params(struct sched_dl_entity *dl_se)
> +{
> +	u64 deadline =3D dl_se->deadline;
> +	bool constrained =3D !dl_is_implicit(dl_se);
> +
> +	/*
> +	 * Released already: inactive_task_timer() waited for the rq lock
> +	 * while the task left the class. dl_deadline and dl_period are then
> +	 * 0, so the task would look implicit, and lose its deadline.
> +	 */
> +	if (!dl_se->dl_runtime)
> +		return;
> +
> +	__dl_clear_params(dl_se);
> +	if (constrained)
> +		dl_se->deadline =3D deadline;
> +}

[Severity: Medium]
Can keeping a future dl_se->deadline with dl_deadline =3D=3D 0 break PI
boosting in update_dl_entity() when a departed task is boosted while
asleep?

If a constrained task whose 0-lag time precedes its deadline leaves
SCHED_DEADLINE while asleep, dl_release_params() zeroes dl_deadline and
runtime while leaving dl_se->deadline in the future.  When a
shorter-deadline waiter then boosts the sleeping task in
rt_mutex_setprio(), ENQUEUE_REPLENISH does not run for an unqueued task,
leaving replenishment to update_dl_entity() on wakeup.

Unlike replenish_dl_entity(), update_dl_entity() does not check
dl_se->dl_deadline =3D=3D 0.  With a future deadline and runtime =3D=3D 0, =
both
dl_time_before() and dl_entity_overflow() return false, so the task is
enqueued with its stale deadline and zero runtime instead of the donor's
parameters, causing priority inversion.  If the sleeping task is blocked on
another rt_mutex, waiter_update_prio() also propagates the stale deadline
into waiter->tree.deadline.

[Severity: Medium]
Does keeping dl_se->deadline indefinitely without expiring the old period
cause dl_check_constrained_dl() to spuriously throttle a task that
re-enters with a longer period?

__setparam_dl() installs new dl_deadline and dl_period values without
clearing a preserved deadline.  If a task leaves a short constrained
reservation (for example 1ms/2ms/10ms) and re-enters SCHED_DEADLINE seconds
later with a longer period (for example 10ms/20ms/4000ms), dl_next_period()
combines the stale deadline with the new dl_period.
dl_check_constrained_dl() then finds rq_clock(rq) between the stale
deadline and dl_next_period() and throttles the task for seconds, long
after its old period ended.

[Severity: Medium]
Can the kept dl_se->deadline pin unused bandwidth in dl_b->total_bw when a
sleeping task re-enters SCHED_DEADLINE and leaves without ever running?

dl_time_to_zerolag() uses !dl_se->deadline to detect a task that has not
started a period yet.  If a departed constrained task re-enters
SCHED_DEADLINE while asleep, switched_to_dl() leaves the kept deadline and
zero runtime untouched.  If it then switches back to SCHED_OTHER still
asleep, switched_from_dl() -> task_non_contending() -> dl_time_to_zerolag()
skips the !dl_se->deadline check, treats runtime =3D=3D 0 as a fully consum=
ed
reservation, and arms inactive_timer until dl_next_period().

This pins unused bandwidth in dl_b->total_bw for up to dl_period, which can
cause spurious -EBUSY rejections in sched_dl_overflow() or CPU offlining.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797008330.gi=
t.mathieu.desnoyers@efficios.com?part=3D9
