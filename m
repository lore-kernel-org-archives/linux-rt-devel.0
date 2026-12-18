Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797610470;
	b=I6qi0uUzVsYqixuUL66q0sQIlDlnDY4aUFH9nZdNgskL8Lkw6gm/S8sSCln3NiwAaex/
	 STVzz6Mj3BQZlL3Ntb1tXxGQfOn2/NtzZlDdeb5If8+KXu9NvEfQMYeYz2ljFHZ+q/RtR
	 wFEL3FDNEttYk1u5/RydgRH7+0VEhy4ynBjjAT6l9t8Y5CFzN7kBYH5xh/1Fi5vVO4xfr
	 VpJ8ql/YnkqijnKyvajzORZOcrn8NktDpVn991bYkUkIcN1KMuV4BYRxWFHD+SadSQZkx
	 ldf6iGc/QesHcV8wNu1mz+3LcbU6bYosNmJOpih5K8ny8jQjNe78DtWLUGairr/wD4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610470;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+Thgauc8wsCa5ND8A1hvCeB2HfHHYGC0QMQRhpLgr+4=;
	b=LxPyl8f3klMeANXPZRPWTq0k0zGoaIrSSCMyjDoF92g0udCU/kif9TTutoNLhnbal66L
	 quS9Yx2HH8bpXOz1sbWtzH1eAiFyFmjS8KoTCF/zdGFzQTn/b0zKoiWP1oXmZR9RHmkyW
	 30CjS/QOwaQqR8N+CVJgo+yg22uqV/qZZ/nWC7+cA0nRJEFOOVXcx6z2acJtOKwXyzy8F
	 N2QFiUI36xsANOimJkDeLqkM3mEQObKIYS2IF7V4FeBdofndlqxUFqmM6ZU9SN1JUFUZx
	 GlbgYlYfvkprEJKZA3tp7o3yzDxdvsx9Xm6HK9VLpg9corIZj+AbV8/GLKtq8USpWDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="J/GTJY1O";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C80C606A32F;
	Fri, 18 Dec 2026 16:14:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J/GTJY1O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDB031F000DB;
	Fri, 18 Dec 2026 16:14:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797610470;
	bh=+Thgauc8wsCa5ND8A1hvCeB2HfHHYGC0QMQRhpLgr+4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=J/GTJY1OePUsU5DEFTEpfewvWzYsrhDZXvKSuKm38bQXmDVCbYKQRtM+QqNX1uAw1
	 g6hH4RKzFzHFdQ9yZUNOeExPjRFemw8t5CNHxrmsoaTNe0mDtPDUayTSJQqSar1k1P
	 s9E9N8c42G4+/+pncwCorijaE4UrkaymSn0m+Sym8o9sjyObuUhpBVL9fgD6ev7WMa
	 CfNP44eLESaYNKzQY1m9YCgp5B+VCuGONeHZUY+Sbniy7E36eXlNUI518KmPhCYb78
	 1Tq1DbJRkecI+0L9gdXvL9SGtxd0RUJPC7jC8RfgJPqIeBSSuc+riNt7KJctJuxQ/3
	 RYuJFsQ//0C0w==
Message-ID: <sashiko-outbox-278153@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 11/17] sched/deadline: Keep the deadline of a
 departed task
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <fc66072aceaae87e9783a19f00b6c5cf56ea5c09.1797608828.git.mathieu.desnoyers@efficios.com>
References: <cover.1797608828.git.mathieu.desnoyers@efficios.com>
 <fc66072aceaae87e9783a19f00b6c5cf56ea5c09.1797608828.git.mathieu.desnoyers@efficios.com>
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
Date: Fri, 18 Dec 2026 16:14:29 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] sched/deadline: dl_release_params() leaves stale dl_timer
  queued
- [Medium] sched/deadline: dl_release_params() keeps next-period
  deadline with 0 runtime
- [Medium] sched/deadline: dl_next_period() mixes kept deadline with new
  dl_deadline
- [Medium] sched/deadline: switched_from_dl() misses PI-boosted tasks
  with dl_runtime
- [Medium] sched/deadline: switched_from_dl() clears kept deadline on
  sleeping deboost
- [Medium] sched/deadline: kept future deadline breaks PI for sleeping
  boosted tasks
- [Medium] sched/deadline: task returning before kept deadline runs with
  zero runtime
--

commit 2f93292aef6a5237f20dfaf88f0745682c560dab
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

sched/deadline: Keep the deadline of a departed task

This commit introduces dl_release_params() to preserve a task's deadline
when its bandwidth is released after leaving SCHED_DEADLINE, while still
clearing its remaining runtime and static parameters.  It also adjusts the
boosted-task check in switched_from_dl() so that releasing parameters there
does not clear the kept deadline.

Link: https://lore.kernel.org/all/axAxdNEE1Q2OuxNQ@jlelli-thinkpadt14gen4.r=
emote.csb/

> diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
> index e5a2d30fcbe89..21e37675002e8 100644
> --- a/kernel/sched/deadline.c
> +++ b/kernel/sched/deadline.c

[ ... ]

> @@ -2353,7 +2354,7 @@ static enum hrtimer_restart inactive_task_timer(str=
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
Can dl_release_params() here preserve a next-period deadline with zero
runtime?

If a throttled task (say 10ms/500ms/500ms) slightly overruns its runtime
and leaves SCHED_DEADLINE before its 0-lag time, dl_task_timer() fires at
500ms first and calls replenish_dl_entity(), advancing dl_se->deadline to
1000ms.  When inactive_task_timer() then runs at the 0-lag time (550ms),
dl_release_params() zeroes runtime while keeping deadline at 1000ms.  The
same state occurs via task_non_contending() if a throttled task sleeps past
dl_task_timer() and switches out of SCHED_DEADLINE before waking.

When the task returns to SCHED_DEADLINE after 550ms, despite having used no
runtime in the new period, it is enqueued with runtime 0 and deadline
1000ms, immediately throttled until 1000ms, and gets a spurious dl_overrun
(SIGXCPU) if SCHED_FLAG_DL_OVERRUN is set.

[ ... ]

> @@ -3693,13 +3694,20 @@ void dl_clear_root_domain_cpu(int cpu)
> =20
>  static void switched_from_dl(struct rq *rq, struct task_struct *p)
>  {
> +	/*
> +	 * A dl_runtime of 0 means the task was boosted into the class. Read
> +	 * it before task_non_contending(): a release there clears it too.
> +	 */
> +	bool boosted =3D !p->dl.dl_runtime;

[Severity: Medium]
Does checking only !p->dl.dl_runtime miss PI-boosted tasks whose own static
parameters have not yet been cleared?

When a SCHED_DEADLINE task holding an rt_mutex contended by a longer-period
SCHED_DEADLINE waiter is setscheduled to SCHED_OTHER, __setscheduler_dl_pi()
sets the waiter as donor while leaving p->dl.dl_runtime non-zero, and
replenish_dl_entity() advances p->dl.deadline by the donor's period.  When
the task later unlocks, sched_change_begin() calls switched_from_dl() while
is_dl_boosted(&p->dl) is still true (before rt_mutex_setprio() calls
dl_clear_donor()) and p->dl.dl_runtime is non-zero.

Because boosted evaluates to false, dl_release_params() preserves the
donor's future deadline with runtime 0.  If the task re-enters
SCHED_DEADLINE, it is throttled for up to the donor's entire period.

[ ... ]

> @@ -3709,7 +3717,7 @@ static void switched_from_dl(struct rq *rq, struct =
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
Does this unconditionally clear a sleeping task's kept deadline on deboost,
contradicting the new comment above dl_release_params()?

If a departed sleeping constrained-deadline task with released parameters
(dl_runtime =3D=3D 0, kept deadline =3D=3D 20ms) receives a transient PI bo=
ost from
a deadline waiter that times out or cancels before the task wakes,
rt_mutex_setprio() calls switched_from_dl() while !task_on_rq_queued(p).
Zeroing p->dl.deadline here erases the kept deadline even though the boost
never replaced it, so returning to SCHED_DEADLINE before the next period
skips dl_check_constrained_dl() and starts a new period immediately.

[ ... ]

> @@ -4174,6 +4182,43 @@ static void __dl_clear_params(struct sched_dl_enti=
ty *dl_se)
>  	dl_se->dl_bw_oncpu		=3D 0;
>  }
> =20
> +/*
> + * Clear the parameters of a task which left the class or died, once
> + * its bandwidth is released. Keep its deadline, so that coming back
> + * before its next period gives it no new runtime. Back in the class, it
> + * waits for that period:
> + * - before its deadline, it has no runtime left;

[Severity: Medium]
Does a task returning before its kept deadline actually wait for its next
period, or does enqueue_dl_entity() let it run with zero runtime?

Suppose a 100us/4000ms/4000ms task has its bandwidth released at its 0-lag
time (40ms) and returns to SCHED_DEADLINE at 42ms.  dl_release_params()
left deadline at 4000ms with runtime =3D=3D 0 and dl_throttled =3D=3D 0.  In
enqueue_dl_entity(), dl_throttled is 0 and the deadline is in the future,
so neither dl_check_constrained_dl() nor update_dl_entity() throttles it
and __enqueue_dl_entity() queues it to run.

The task then executes for up to a full scheduler tick (or 10us under
HRTICK_DL), preempting later-deadline tasks, triggering spurious
SCHED_FLAG_DL_OVERRUN notifications, and accumulating negative runtime debt
repaid across multiple periods in replenish_dl_entity().

[ ... ]

> + * - a boost replaces the kept deadline of a runnable task, and leaves
> + *   it in place for a sleeping one;

[Severity: Medium]
Does leaving a kept future deadline in place on a sleeping task break
deadline PI when an urgent SCHED_DEADLINE waiter boosts it?

If a departed task (say 10ms/4000ms/4000ms) has its parameters released at
0-lag (400ms), it keeps deadline =3D=3D 4000ms and runtime =3D=3D 0.  When =
an
urgent waiter (say 1ms/2ms/10ms) boosts it while it is sleeping,
rt_mutex_setprio() sets ENQUEUE_REPLENISH, which sched_change_end() skips
because the task is not queued.  On wakeup, update_dl_entity() sees a
future deadline and runtime =3D=3D 0 (so dl_entity_overflow() is false),
skipping replenish_dl_new_period() and enqueuing the task with stale
deadline 4000ms instead of the donor's 2ms deadline.

If the sleeping task is itself blocked on another rt_mutex,
waiter_update_prio() also copies the stale 4000ms deadline into the waiter
tree, misordering waiters and preventing the urgent deadline from
propagating to downstream lock owners.

> + * - the kept deadline does not age: a task that comes back much later
> + *   with a longer dl_period is throttled until the kept start of its
> + *   period plus that dl_period.
> + */

[Severity: Medium]
Does dl_next_period() actually compute the kept period start plus the new
dl_period when the task returns with a different dl_deadline?

Because dl_release_params() zeroes dl_deadline while keeping the old
absolute deadline, dl_next_period() evaluates old_deadline - new_dl_deadline
+ new_dl_period, shifting the boundary by (old_dl_deadline -
new_dl_deadline):

- An implicit task (10ms/500ms/500ms) that leaves after its period ends at
  501ms (keeping deadline =3D=3D 500ms) and returns at 502ms as constrained
  10ms/20ms/500ms gets dl_next_period() =3D=3D 980ms and is falsely throttl=
ed
  until 980ms.
- In the commit message's 10ms/20ms/500ms example (kept deadline =3D=3D 20m=
s),
  returning at 155ms as constrained 10ms/400ms/500ms gives
  dl_next_period() =3D=3D 120ms < 155ms, bypassing dl_check_constrained_dl()
  and starting a new period immediately.

> +static void dl_release_params(struct sched_dl_entity *dl_se)
> +{
> +	u64 deadline =3D dl_se->deadline;
> +
> +	/*
> +	 * Released already by task_non_contending(), while
> +	 * inactive_task_timer() waited for the rq lock.
> +	 */
> +	if (!dl_se->dl_runtime)
> +		return;
> +
> +	__dl_clear_params(dl_se);
> +	dl_se->deadline =3D deadline;
> +}

[Severity: Medium]
Should dl_release_params() cancel a queued dl_timer before clearing
dl_throttled?

When a constrained task (10ms/20ms/500ms) calls sched_yield() at 2ms,
start_dl_timer() arms dl_timer for 500ms while leaving runtime =3D=3D 8ms
(0-lag at 100ms).  When the task departs and dl_release_params() runs at
100ms or 150ms, __dl_clear_params() clears dl_throttled without cancelling
dl_timer.  If the task returns at 155ms with a longer period (say
10ms/20ms/2000ms), dl_check_constrained_dl() sets dl_throttled =3D 1 and
calls start_dl_timer(), which skips reprogramming because
hrtimer_is_queued(timer) is still true.

At 500ms the stale dl_timer fires and dl_task_timer() replenishes and
unthrottles the task 1500ms early (or, on return with a shorter period,
leaves it starved until the stale later timer expires).  Calling
cancel_replenish_timer(dl_se) in dl_release_params() would avoid keeping
the stale timer queued.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797608828.gi=
t.mathieu.desnoyers@efficios.com?part=3D11
