Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269205;
	b=XY4S1yXteQpZWBJ9JwraHYJrwqEGFzCfHthFN3p78BTFmKBgs10DqjSPignBI5R2etTO
	 HzHx9ZWgiFJlvGhfzr44sDYk0Ml20MKfMO2USZ03XiTTnn0dDiQXrSCy72V1qAgUpY5qg
	 9TgfTTZaIrfTGHex7iJua741OSwMbzCO+9YeVyG+JlHJjxy34Z9THfDYDBindfYfxRyRK
	 dGqwyZFOdAycUcpWGC5VerbcOpsWlayRdcscP3HGd6KB1gQLyzNxn42RqEn8tkHn503Sv
	 Hciq70cuwNyxksZMjmGk3CNe4edgOxwo9Ysdft++FJX9aRpSiq+5/ZjNbigcNTa1rsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269205;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ECWl3FmsR9BUEbuxhMwpmACoCmdkWMkDBhACowAWfXA=;
	b=ZSeUZoUvXgHPKKAPLpGiLMFxpbRFq/6tyWxnc9glTYFzT/t90vcrNWoKxX0Xls2g74kb
	 4D0ICxPr6WsaSBgOYNbqgWrab7OHTGSvHPuaUxC4gSDVJFTBdBHGa02Rf5uNPxmJFuQsT
	 GiPv8vR6KWkXH3NwLCtEfsup3puGvkTQc07ZwCIAErWQHW9wcqPb4Y+wgRBO6cyOXoUCx
	 sxa3Nf2MztX8DFZBjxwNqGZSuay0dgO4fRssRI4w4MUUzl9MismL5/8mGzAPen4iYXuQA
	 9sr5Dt2mS00kc2dY2Mf2SOH58eRjO1L2xAH+i+S4rO+Gk5Cb6IQlIWr7w2AFG5/ZqrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ZdXFR/Ol";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B12EE606A329;
	Mon, 14 Dec 2026 17:26:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZdXFR/Ol
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4AE761F01566;
	Mon, 14 Dec 2026 17:26:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797269205;
	bh=ECWl3FmsR9BUEbuxhMwpmACoCmdkWMkDBhACowAWfXA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZdXFR/OlhiT6QawhhaXjKbXHDuuZKnjVu/WIiZJWVmn/q/O+i3sy3qmQoOK8yf9JV
	 9Av8pXR4FjZUCQwP5Z/8nGQXlabPsu30G4F/f8Zc1IQEUgpQJpW25YpHeSSb39oRhM
	 66qUgJWabdgm0J+xSI7Jk/9pc9FVCeiMk7KA+u3PbqHlBnnI3NO2dHbF6hWi9hk7dp
	 /lvxb+W9yi2aknq70hJrq1qpzz4XhS4Ah0pOTTicPCL68Zzlo76ynd6XmjAYEpzZ6P
	 IKqeDTk3fk+I+dPdR6TAw2khpKuonHSjrx5BjjUQ6RWSnz+GvvNAyL0ZhWjlGlhV4K
	 uLUW0GTA5ULOw==
Message-ID: <sashiko-outbox-269145@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 48/58] sched/deadline: Keep the debt of a task
 across a change of parameters
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <bcc94406dc077164822c100a4d806e5d95c39dbc.1797258820.git.mathieu.desnoyers@efficios.com>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <bcc94406dc077164822c100a4d806e5d95c39dbc.1797258820.git.mathieu.desnoyers@efficios.com>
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
Date: Mon, 14 Dec 2026 17:26:44 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [High] sched/deadline: far-future deadline from dl_setattr_place()
  overflows wakeup
- [Medium] sched/deadline: overloaded dl_new_params in __setparam_dl()
  misfits period
- [Medium] sched/deadline: missing push and resched when
  dl_setattr_period() unthrottles
- [Medium] sched/deadline: dl_setattr_place() enforces period floor on
  unused jobs
- [Medium] sched/deadline: dl_setattr_place() derives release from
  PI-modified deadline
- [Medium] sched/deadline: DL_SETATTR_WAIT_MAX pins exited tasks and
  total_bw for decades
- [Medium] sched/deadline: departed constrained task throttled extra
  period on re-entry
- [Medium] sched/deadline: dl_setattr_place() causes unreplenished
  boosted wakeup
- [Low] sched/deadline: zerolag wraparound in dl_setattr_place() drops
  debt
--

commit 148f2c080bb6a9ce80806a0a5b0092eed48969a6
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

sched/deadline: Keep the debt of a task across a change of parameters

This patch applies sched_setattr() parameter changes to the period in
progress by carrying CBS debt across the change and repaying it at the new
bandwidth, computes dl_next_period() from period_start, and updates
replenishment and enqueue handling accordingly.

> diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
> index 7ffc18784442b..abc449acae505 100644
> --- a/kernel/sched/deadline.c
> +++ b/kernel/sched/deadline.c

[ ... ]

> @@ -1527,9 +1542,15 @@ static void update_dl_entity(struct sched_dl_entit=
y *dl_se)
>  	}
>  }
> =20
> +/*
> + * Return the start of the next period of @dl_se. Do not work it out
> + * from the deadline. A PI boost sets the deadline from the relative
> + * deadline of the donor, and sched_setattr() can change dl_deadline
> + * during the period.
> + */
>  static inline u64 dl_next_period(struct sched_dl_entity *dl_se)
>  {
> -	return dl_se->deadline - dl_se->dl_deadline + dl_se->dl_period;
> +	return dl_se->period_start + dl_se->dl_period;
>  }

[Severity: Medium]
Can this, together with dl_task_timer() and dl_release_params(), throttle a
departed constrained task for an extra unused period when it re-enters
SCHED_DEADLINE?

When a throttled constrained task with an overrun (runtime < 0) switches to
SCHED_OTHER, dl_task_timer() fires at T_next before inactive_task_timer()
and calls replenish_dl_entity(), advancing period_start to T_next and
deadline to T_next + dl_deadline.  inactive_task_timer() then calls
dl_release_params(), which zeroes dl_runtime and runtime while keeping that
unused period_start and deadline.

On re-entry before T_next + new_dl_period, dl_setattr_period() returns early
on !old_runtime, and enqueue_dl_entity() sees runtime =3D=3D 0 with a future
deadline (or hits dl_check_constrained_dl()).  It then throttles the task
until dl_next_period() (T_next + new_dl_period), starving it for an entire
unused period even if it re-entered with an implicit deadline.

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

[Severity: Medium]
Is deriving release from *deadline - old_deadline valid after a PI boost and
deboost?

As the new dl_next_period() comment notes, a replenishment while boosted se=
ts
*deadline from the donor's relative deadline while *start records the actual
period start, and rt_mutex_setprio() leaves that deadline intact on deboost.
A later sched_setattr() involving a constrained deadline then computes a
corrupted release: a shorter donor deadline shifts release backward so
release + dl_deadline <=3D now and spuriously zeroes keep and throttles the
task, while a longer donor deadline shifts release into the future, weakeni=
ng
the density cap and pushing next ahead.

Using *start instead of *deadline - old_deadline would avoid depending on t=
he
PI-modified deadline.

[ ... ]

> +	if (*runtime > 0)
> +		zerolag -=3D mul_u64_u64_div_u64(min_t(u64, *runtime, old_runtime),
> +					       old_period, old_runtime);
> +	else
> +		zerolag +=3D dl_mul_div_cap(-*runtime, old_period, old_runtime,
> +					  DL_SETATTR_WAIT_MAX);
> +	if (dl_time_before(now, zerolag))
> +		debt =3D mul_u64_u64_div_u64_roundup(zerolag - now, old_runtime, old_p=
eriod);

[Severity: Low]
Can adding up to DL_SETATTR_WAIT_MAX (2^62) to zerolag wrap past now + 2^63
and drop the task's debt?

replenish_dl_entity() advances period_start by the PI donor's dl_period
without a DL_SETATTR_WAIT_MAX cap, so a task that ran boosted (or increased
dl_period while boosted) can enter dl_setattr_place() with *start +
old_period already beyond now + 2^62.  If it then overruns (*runtime < 0)
and calls sched_setattr(), adding the overrun wait can push zerolag past
now + 2^63, causing dl_time_before(now, zerolag) to return false, setting
debt to 0, and immediately unthrottling the task with a full runtime.

Capping zerolag - now directly (as dl_time_to_zerolag() does) instead of on=
ly
the overrun increment would prevent the signed wraparound.

[ ... ]

> +	if (constrained && dl_time_before(next, release + dl_period))
> +		next =3D release + dl_period;

[Severity: Medium]
Should this release + dl_period floor be guarded by (keep || used || debt)
like the constrained-job check right below it?

If a task is replenished while asleep or blocked on an rt_mutex and never
runs in that period (used =3D=3D 0, debt =3D=3D 0, keep =3D=3D 0), changing=
 it to a
constrained deadline with a longer dl_period still pushes next to
release + dl_period.  An asleep task is then spuriously throttled until
release + dl_period on wakeup.

For an rt_mutex-blocked task (asleep =3D=3D false), this also sets *deadlin=
e to
release + dl_deadline in the past while throttling it, and
rt_mutex_adjust_pi() immediately copies that expired deadline into
waiter->tree.deadline, boosting the lock owner ahead of all active deadline
tasks.

> +	/* A job that ran counts as a whole job: see above. */
> +	if (dl_deadline < dl_period && (keep || used) &&
> +	    dl_time_before(next, end - dl_deadline + dl_period))
> +		next =3D end - dl_deadline + dl_period;
> +	/*
> +	 * The steps above can move next later at each change. Cap the wait,
> +	 * so that repeated changes cannot make the timer of the task wrap.
> +	 */
> +	if (dl_time_before(now + DL_SETATTR_WAIT_MAX, next)) {
> +		next =3D now + DL_SETATTR_WAIT_MAX;
> +		if (dl_time_before(next, end))
> +			end =3D next;
> +	}

[Severity: Medium]
Can capping next at DL_SETATTR_WAIT_MAX (1ULL << 62, ~146 years) permanently
pin struct task_struct and root-domain bandwidth after the task leaves
SCHED_DEADLINE or exits?

Repeatedly toggling a throttled task's constrained dl_deadline while keeping
a high dl_bw advances next up to now + DL_SETATTR_WAIT_MAX.  When the task
switches to SCHED_OTHER or is killed, task_non_contending() gets
next - now from dl_time_to_zerolag(), pins the task with get_task_struct(),
links it onto dl_departed_list, and arms inactive_timer for up to 146 years.

Until reboot, the dead task_struct is never freed and its dl_bw remains
charged in dl_b->total_bw, denying EBUSY to other deadline tasks.  This also
contradicts the commit message statement that the delay falls only on the
task and tasks waiting on its locks.

> +
> +	if (keep) {
> +		*runtime =3D keep;
> +		*start =3D next - dl_period;
> +		*deadline =3D dl_deadline < dl_period ? end : next;
> +		return false;
> +	}

[Severity: High]
Can setting *deadline far in the future here overflow dl_entity_overflow()
and update_dl_revised_wakeup(), breaking CBS throttling?

Under the default 4s max period, a task with (2s, 4s, 4s) that runs 1.9s and
calls sched_setattr() to (1024ns, 4s, 4s) stays unthrottled (keep =3D 1024n=
s)
with *deadline ~43 days (~3.71e15 ns) ahead.  If it is then PI-boosted, cal=
ls
sched_setattr() to constrained (3s, 3s, 4s) (so dl_setattr_period() leaves
the far-future deadline intact and keeps dl_new_params set), and unlocks the
PI futex, enqueue_dl_entity() calls update_dl_entity():

kernel/sched/deadline.c:dl_entity_overflow() {
    ...
	right =3D ((dl_se->deadline - t) >> DL_SCALE) *
		(pi_of(dl_se)->dl_runtime >> DL_SCALE);

	return dl_time_before(right, left);
}

Here right lands in [2^63, 2^64), so signed dl_time_before(right, left)
returns true.  For constrained parameters, update_dl_revised_wakeup() then
computes (dl_se->dl_density * laxity) >> BW_SHIFT without overflow handling
or clamping to dl_runtime, granting up to ~4.88 hours of continuous
unthrottled SCHED_DEADLINE execution; for implicit parameters,
replenish_dl_new_period() erases the entire 43-day debt.

> +	*runtime =3D 0;
> +	if (asleep && dl_deadline < dl_period) {
> +		if (dl_time_before(next, now))
> +			next =3D now;
> +		*start =3D next - dl_period;
> +		*deadline =3D *start + dl_deadline;
> +		return false;
> +	}

[Severity: Medium]
Can zeroing *runtime and pushing *deadline ahead for a sleeping task leave =
it
unreplenished with its debt-delayed deadline if it is PI-boosted before
waking up?

If a sleeping SCHED_DEADLINE mutex owner carrying debt has its runtime
reduced via sched_setattr(), dl_setattr_place() sets runtime =3D 0 and push=
es
deadline into the future.  When a higher-urgency SCHED_DEADLINE waiter bloc=
ks
on the mutex, rt_mutex_setprio() sets pi_se and ENQUEUE_REPLENISH, which
sched_change_end() skips while the owner is asleep.

On wakeup, update_dl_entity() sees deadline > now and runtime =3D=3D 0 (so
dl_entity_overflow() returns false), and enqueue_dl_entity() skips boosted
entities in its runtime <=3D 0 check, queuing the owner with runtime =3D=3D=
 0 and
its debt-delayed deadline instead of the donor's urgency.  Once it later ru=
ns
and triggers replenish_dl_entity(), the loop adds the donor's dl_period on
top of that delayed deadline.

[ ... ]

> +static bool dl_setattr_period(struct sched_dl_entity *dl_se, u64 old_run=
time,
> +			      u64 old_deadline, u64 old_period)
> +{

[ ... ]

> +	if (!dl_setattr_place(dl_se, now, &dl_se->period_start, &dl_se->deadlin=
e,
> +			      &dl_se->runtime, old_runtime, old_deadline,
> +			      old_period, !dl_se->dl_throttled && !asleep, asleep)) {
> +		dl_se->dl_throttled =3D 0;
> +		return false;
> +	}

[Severity: Medium]
When dl_setattr_period() unthrottles a queued, non-running task, is push
balancing or rescheduling missing?

After dl_throttled is cleared (for example, on a task that yielded and later
receives sched_setattr() past its 0-lag time), sched_change_end() re-enqueu=
es
the task, adding it to pushable_dl_tasks_root and marking the CPU overloade=
d,
then calls prio_changed_dl().  Unlike dl_task_timer() and switched_to_dl(),
prio_changed_dl() never calls deadline_queue_push_tasks(rq), so the newly
runnable task can stay stranded on an overloaded CPU while another CPU is
idle.

In addition, if the new deadline equals old_deadline, prio_changed_dl()
returns early without calling resched_curr(rq), failing to preempt a running
lower-class task.

[ ... ]

> +	/*
> +	 * Fit the period in progress to the new parameters. Then clear
> +	 * dl_new_params if the runtime left needs no check. Keep it if it
> +	 * was set before this change: that check is still due.
> +	 */
> +	if (dl_se->dl_new_params &&
> +	    !dl_setattr_period(dl_se, old_runtime, old_deadline, old_period) &&
> +	    !pending)
> +		dl_se->dl_new_params =3D 0;

[Severity: Medium]
Does reusing dl_new_params here misfit the period or leave a stale
dl_new_params set across multi-step sched_setattr() calls?

If a task running on P1 is PI-boosted while asleep, receives sched_setattr()
to P2 (storing P2 in dl_se while dl_setattr_period() returns true on
is_dl_boosted(), leaving dynamic state on P1 and dl_new_params set), is
deboosted while asleep, and then receives another sched_setattr(),
dl_setattr_period() fits P1's dynamic state using old_* =3D P2, fabricating
multi-minute throttling debt or erasing real CBS debt.  The same mismatch
happens after dl_release_params() preserves a constrained task's non-zero
deadline while zeroing dl_runtime, if two sched_setattr() calls occur while
it sleeps.

Separately, a sleeping task returning to SCHED_DEADLINE with identical
parameters gets dl_new_params =3D 1 in __setscheduler_params(); a follow-up
flag-only call (such as SCHED_FLAG_DL_OVERRUN) then invokes
dl_setattr_period() with asleep =3D=3D true, zeroing its remaining runtime =
and
throttling it until its 0-lag time.

Finally, when pending was true and dl_setattr_period() validly fits the
period, && !pending leaves dl_new_params set, causing
dl_check_blocked_params() (for a PI-blocked task) or
enqueue_dl_entity(ENQUEUE_REPLENISH) (for a throttled task) to run
update_dl_entity() on the already-fitted period, where DL_SCALE rounding can
drop debt or trim the new period's runtime.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797258819.gi=
t.mathieu.desnoyers@efficios.com?part=3D48
