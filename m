Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013301;
	b=okT7xGZr+DUFuE7QSBrKxR1HKeP7bPYoZq7NZm1Az5ZJgw6qb237F4KMbI/owd21G/wm
	 4tdVtum2jtiKtlJvIDDfyjksj/9TVCW4T15GQt8AAfXvX7sS/xkoKUYZYKykRz1R49Odj
	 LkS1v5VVY2ew7+LiZxGbrXrufVs2e9pSx2Z43Qdp6Cvlca5JKNC/V8M3s4CTn3okBC3u2
	 19Lg91VmQI0Mo8Q0v6DVdN9YiWtjX78Wn4N34zOsAu+zjzaDRTmDPQLZ3gY3xGIzQn4mZ
	 UVeyskeO6QxrDLj9J+N3gmVgt6FEZoF6rp/cdjcZgEC6yyVNiNAEbFcy9u2MX6L1VFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013301;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9mNAF4ym5x4vN5yJOXV+C9Js/lrxVXYyXgFfWxY2bGE=;
	b=rcIoIybjIuHBL3Y91nHyD+g5Haw2pUZ02jWMyR6DgIp2RRcLWt/pmRfc5K8Z6KJph23z
	 mxF1aIdN+oCFRug4Z0Z+mcmc3ItBlxbxMoiNbZ+2a1mGNHJfyQFFtkucCZMk7rCgPIcMr
	 CYxahQglrVpf5T7KAMwGaIJzbd/iCLm+PxhZw4sDbDyshwCJHmU3vcCnGQ6hxzK00Sdev
	 3OEqcQryBUG+khTcr+V/+5McVDAP8w5P9WJ79OfTvQvEWt8HnqNo0dDkK/phnS+xowGnD
	 GT1uOxc757VAyKEDcDjqq/4XXOucqgHeGh0YRF3qI+hqiCs+MI6Cyk0RlttPCTVDlfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VPFfrgmJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEFF5606A31D;
	Fri, 11 Dec 2026 18:21:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VPFfrgmJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD05E1F01562;
	Fri, 11 Dec 2026 18:21:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797013301;
	bh=9mNAF4ym5x4vN5yJOXV+C9Js/lrxVXYyXgFfWxY2bGE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VPFfrgmJ7ZJveUzZZyhg+NLjNhvCiis1jVMou/Z1FTBP1k5VPzljL+MUFzYk7OYNq
	 BKHqlJ9gPIervPDQwo8DMBzOZOPyiF2cGgUOWCWk3vLGd7aPh+ni6HwsCGz+WoBoYe
	 VlltGlc7DMhSbE1JRM7r8DqtBXuCKMzhvRIIFFg6qK7+ZGLIORKWkxfGtN6JwMh+6N
	 i9dxll4DTtBCWPVpQL3ZhLA9RW6KDkiE8aGa7UYTzT0Ed13mbo83LM5mOnwvRnFiJy
	 LQ2hx05jXg+1F4m/PfmwSHZrWB+/Nrg18Yeu7ExxNDYkhxn+fEShN1UJrMoIoOvj7I
	 mw27sfVXwutuQ==
Message-ID: <sashiko-outbox-264277@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 48/58] sched/deadline: Keep the debt of a task
 across a change of parameters
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <5a2e77518adb6184d703f93c08f0a3a5fe5d31bd.1797008330.git.mathieu.desnoyers@efficios.com>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com>
 <5a2e77518adb6184d703f93c08f0a3a5fe5d31bd.1797008330.git.mathieu.desnoyers@efficios.com>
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
Date: Fri, 11 Dec 2026 18:21:40 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] sched/deadline: mul_u64_u64_div_u64() overflow in
  dl_setattr_place()
- [Medium] sched/deadline: uncapped next/zerolag in dl_setattr_place()
  wraps ktime_t
- [Medium] sched/deadline: ENQUEUE_CLASS runs update_dl_entity() on
  fitted period
- [Medium] sched/deadline: missing resched and push when
  dl_setattr_period() unthrottles
- [Medium] sched/deadline: departed constrained task throttled extra
  period on re-entry
- [Medium] sched/deadline: __setparam_dl() conflates pending check with
  param change
- [Medium] sched/deadline: dl_setattr_place() causes unreplenished
  boosted wakeup
--

commit 4a27a7afafbc5c204652ef590f94fc6a20d9f0c2
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

sched/deadline: Keep the debt of a task across a change of parameters

This commit applies sched_setattr() parameter changes immediately to the
period in progress, preserving CBS debt at the new bandwidth, and updates
dl_next_period() and replenish_dl_entity() to compute deadlines and next
periods from period_start.

> diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
> index 6482aff8679a2..f9e9784e9f560 100644
> --- a/kernel/sched/deadline.c
> +++ b/kernel/sched/deadline.c

[ ... ]

> @@ -1301,7 +1302,19 @@ static void replenish_dl_entity(struct sched_dl_en=
tity *dl_se)
>  		dl_se->deadline +=3D period;
>  		dl_se->period_start +=3D period;
>  		dl_se->runtime +=3D runtime;
> +		new_period =3D true;
>  	}
> +	/*
> +	 * The loop moves the deadline and period_start together. After
> +	 * sched_setattr(), deadline - period_start can differ from
> +	 * dl_deadline. Set the deadline from period_start for the new
> +	 * period. A boosted task runs on the parameters of its donor:
> +	 * leave its deadline as the loop moved it. A dl_server needs no
> +	 * fix: sched_setattr() does not change its parameters, and
> +	 * dl_server_apply_params() resets its period.
> +	 */
> +	if (new_period && !is_dl_boosted(dl_se) && !dl_server(dl_se))
> +		dl_se->deadline =3D dl_se->period_start + dl_se->dl_deadline;

[Severity: Medium]
Can replenish_dl_entity() advancing period_start and deadline for a departed
constrained task cause it to be throttled for an extra unused period if it
later re-enters SCHED_DEADLINE?

When a throttled constrained task (dl_deadline < dl_period) with runtime <=
=3D 0
switches to SCHED_OTHER, switched_from_dl() leaves dl_timer armed for
dl_next_period() (T_next) and arms inactive_timer for T_next (or strictly
later if runtime < 0).

dl_task_timer()                     inactive_task_timer()
  !dl_task(p) && dl_throttled
  replenish_dl_entity()
    period_start =3D T_next
    deadline =3D T_next + dl_deadline
    dl_throttled =3D 0
                                      !dl_task(p)
                                      dl_task_release_bw()
                                      dl_release_params()
                                        clears dl_runtime and runtime
                                        keeps period_start and deadline

When the task re-enters SCHED_DEADLINE after T_next, dl_setattr_period()
returns early because old_runtime is 0, leaving runtime =3D=3D 0 with
period_start =3D T_next and deadline =3D T_next + old_dl_deadline in the fu=
ture.
enqueue_dl_entity() then throttles the task until T_next + new_dl_period,
starving it for an entire unused period even if it re-enters with implicit
parameters.

[ ... ]

> +static bool dl_setattr_place(struct sched_dl_entity *dl_se, u64 now,
> +			     u64 *start, u64 *deadline, s64 *runtime,
> +			     u64 old_runtime, u64 old_deadline, u64 old_period,
> +			     bool run, bool asleep)
> +{
> +	u64 dl_runtime =3D dl_se->dl_runtime;
> +	u64 dl_deadline =3D dl_se->dl_deadline;
> +	u64 dl_period =3D dl_se->dl_period;
> +	bool constrained =3D dl_deadline < dl_period || old_deadline < old_peri=
od;
> +	u64 release =3D *deadline - old_deadline;
> +	u64 zerolag =3D *start + old_period;
> +	u64 debt =3D 0, keep =3D 0, used =3D 0, next =3D now, end =3D *deadline;
> +
> +	/* Round against the task, here and below. */
> +	if (*runtime > 0)
> +		zerolag -=3D mul_u64_u64_div_u64(*runtime, old_period, old_runtime);

[Severity: High]
Can mul_u64_u64_div_u64(*runtime, old_period, old_runtime) overflow 64 bits
and trigger a divide-error trap (#DE) on x86-64?

Unlike the *runtime <=3D 0 branch, this call assumes *runtime <=3D old_runt=
ime.
However, *runtime can far exceed old_runtime after a PI boost and deboost:
if a task with old_runtime =3D 1024 ns and old_period =3D 200s (with a rais=
ed
sched_deadline_period_max_us) is replenished from a donor with
dl_runtime =3D 150s and then deboosted, rt_mutex_setprio() clears pi_se
without capping p->dl.runtime.

A subsequent sched_setattr() then computes (150e9 * 200e9) / 1024 > U64_MAX,
causing a kernel #DE panic in divq while holding pi_lock and rq->__lock with
interrupts disabled.  Smaller quotients in [2^63, 2^64) wrap zerolag backwa=
rd
past 2^63 on all architectures, fabricating a huge debt and throttling the
task for up to DL_SETATTR_WAIT_MAX.  Checking *runtime against the scaled
remaining period before dividing, as dl_time_to_zerolag() does, avoids both.

[ ... ]

> +	if (constrained && dl_time_before(next, release + dl_period))
> +		next =3D release + dl_period;
> +	/* A job that ran counts as a whole job: see above. */
> +	if (dl_deadline < dl_period && (keep || used) &&
> +	    dl_time_before(next, end - dl_deadline + dl_period))
> +		next =3D end - dl_deadline + dl_period;

[Severity: Medium]
Can advancing next here without re-applying the DL_SETATTR_WAIT_MAX cap wrap
ktime_t in start_dl_timer() and drop the task's debt?

dl_mul_div_cap() caps the initial repayment offset at DL_SETATTR_WAIT_MAX,
but these constrained-deadline adjustments are uncapped.  Repeatedly toggli=
ng
a constrained dl_deadline between dl_period - 1024 and 1024 moves next
forward by roughly dl_period per pair of calls.

Once dl_next_period(dl_se) - rq_clock(rq) + ktime_get() crosses S64_MAX,
start_dl_timer() wraps act negative and returns 0.  dl_setattr_period() then
hits WARN_ON_ONCE(!start_dl_timer(dl_se)) and calls replenish_dl_entity(),
which unthrottles the task and erases its debt.  Similarly, adding
dl_mul_div_cap() to an already far-future zerolag when *runtime < 0 can wrap
zerolag past now + 2^63 and zero out the debt.  Capping both zerolag and ne=
xt
relative to now + DL_SETATTR_WAIT_MAX prevents the wraparound.

[ ... ]

> +	*runtime =3D 0;
> +	if (asleep && dl_deadline < dl_period) {
> +		if (dl_time_before(next, now))
> +			next =3D now;
> +		*start =3D next - dl_period;
> +		*deadline =3D *start + dl_deadline;
> +		return false;
> +	}

[Severity: Medium]
If a sleeping task carrying debt is updated here and then PI-boosted before
waking up, does zeroing *runtime with a debt-delayed future deadline leave =
it
unreplenished on wakeup?

Because dl_setattr_period() passes run =3D false for a sleeping task,
dl_setattr_place() sets *runtime =3D 0 and pushes *deadline into the future=
 to
repay the debt.  If a higher-urgency SCHED_DEADLINE waiter then boosts the
sleeping task via rt_mutex_setprio(), the wakeup path in update_dl_entity()
sees deadline in the future and runtime =3D=3D 0 (so dl_entity_overflow() is
false), and the runtime <=3D 0 throttle check in enqueue_dl_entity() skips
is_dl_boosted(dl_se).

The boosted owner is therefore enqueued with runtime =3D=3D 0 and its
debt-delayed deadline instead of its donor's urgency.  When it finally runs
and hits replenish_dl_entity(), dl_se->dl_deadline is non-zero, so the loop
adds the donor's period on top of the debt-delayed deadline rather than
starting a fresh period, extending the priority inversion further.

[ ... ]

> +	if (!dl_setattr_place(dl_se, now, &dl_se->period_start, &dl_se->deadlin=
e,
> +			      &dl_se->runtime, old_runtime, old_deadline,
> +			      old_period, !dl_se->dl_throttled && !asleep, asleep)) {
> +		dl_se->dl_throttled =3D 0;
> +		return false;
> +	}

[Severity: Medium]
When dl_setattr_period() unthrottles a queued, non-running task here, does
the caller miss push balancing and a reschedule when the new deadline equals
old_deadline?

When dl_setattr_place() starts a new period immediately for a queued
throttled task (for instance after yield_task_dl() once its 0-lag time has
passed), sched_change_end() re-enqueues the task onto dl_rq and calls
prio_changed_dl(rq, p, old_deadline).  Unlike dl_task_timer() and
switched_to_dl(), prio_changed_dl() never calls deadline_queue_push_tasks(r=
q)
when the runqueue becomes overloaded, and returns early without
resched_curr(rq) if p->dl.deadline =3D=3D old_deadline.

The newly unthrottled task can then remain stranded on an overloaded CPU
while another CPU is idle, or fail to preempt a lower-class task on its own
CPU.

[ ... ]

> +	if (dl_se->dl_new_params &&
> +	    !dl_setattr_period(dl_se, old_runtime, old_deadline, old_period) &&
> +	    !pending)
> +		dl_se->dl_new_params =3D 0;

[Severity: Medium]
Does overloading dl_se->dl_new_params to represent both a pre-existing
pending check and a timing change in this call cause bogus period fitting
and stale flag retention?

When pending is already true (for example, a sleeping task returned to
SCHED_DEADLINE with identical parameters, leaving dl_new_params =3D 1), a
subsequent flag-only or no-op sched_setattr() still calls
dl_setattr_period() with asleep =3D true, wiping remaining runtime to 0 and
throttling the task until its 0-lag time.

When pending was left set while boosted or after dl_release_params() (which
preserves period_start and deadline for a constrained task while zeroing
dl_runtime), a later sched_setattr() fits the period against mismatched
old_* values, either erasing real debt or fabricating multi-period
throttling debt.

Keeping dl_new_params set whenever pending was true also causes
dl_check_blocked_params() to run update_dl_entity() on the freshly fitted
period of a PI-blocked task, where DL_SCALE truncation in
dl_entity_overflow() can falsely trigger replenish_dl_new_period() and drop
the debt.

> diff --git a/kernel/sched/syscalls.c b/kernel/sched/syscalls.c
> index 32747619ea533..dfea66885aed3 100644
> --- a/kernel/sched/syscalls.c
> +++ b/kernel/sched/syscalls.c
> @@ -230,15 +230,31 @@ static void __setscheduler_params(struct task_struc=
t *p,
>  		const struct sched_attr *attr)
>  {
>  	int policy =3D attr->sched_policy;
> +	bool enters_dl;
> =20
>  	if (policy =3D=3D SETPARAM_POLICY)
>  		policy =3D p->policy;
> =20
> +	enters_dl =3D dl_policy(policy) && !dl_policy(p->policy);
>  	p->policy =3D policy;
> =20
> -	if (dl_policy(policy))
> +	if (dl_policy(policy)) {
> +		u64 period =3D attr->sched_period ?: attr->sched_deadline;
> +		bool same =3D attr->sched_runtime =3D=3D p->dl.dl_runtime &&
> +			    attr->sched_deadline =3D=3D p->dl.dl_deadline &&
> +			    period =3D=3D p->dl.dl_period;
> +
>  		__setparam_dl(p, attr);
> -	else if (fair_policy(policy))
> +		/*
> +		 * A task that comes back to the class before its 0-lag time
> +		 * still has its old runtime and deadline. With new parameters,
> +		 * __setparam_dl() has fitted its period to them. With the same
> +		 * ones, set dl_new_params, so that the runtime left is checked
> +		 * as at a wakeup.
> +		 */
> +		if (enters_dl && same)
> +			p->dl.dl_new_params =3D 1;

[Severity: Medium]
Does ENQUEUE_CLASS in enqueue_dl_entity() still invoke update_dl_entity() on
a runnable task re-entering SCHED_DEADLINE with new parameters, defeating
__setparam_dl() clearing dl_new_params?

When a runnable task switches from SCHED_OTHER back to SCHED_DEADLINE with
new parameters, __sched_setscheduler() sets ENQUEUE_CLASS:

kernel/sched/deadline.c:enqueue_dl_entity() {
    ...
	} else if (((flags & ENQUEUE_CLASS) || new_params) &&
		   !is_dl_boosted(dl_se)) {
		update_dl_entity(dl_se);
    ...
}

Because dl_entity_overflow() truncates runtime and deadline by DL_SCALE
(10 bits), a task with small runtime (such as 2046 ns / 100 ms switching to
2047 ns / 100 ms after running 1000 ns) triggers a false overflow and
replenish_dl_new_period(), wiping out roughly 49 ms of debt per switch and
letting it run continuously without throttling.  Removing
(flags & ENQUEUE_CLASS) from that condition lets new_params control when
update_dl_entity() runs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797008330.gi=
t.mathieu.desnoyers@efficios.com?part=3D48
