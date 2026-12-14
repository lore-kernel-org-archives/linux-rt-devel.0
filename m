Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261728;
	b=xYnEuawbmXgyGuScNoVh58d/5Yh+G1FCPIdVuiIurCwBb+fBukT/J+NYqDkOtokSjt0Y
	 2dXfSAAnE8LL/i8+yoq/PqcEe46IBVNKx6xga/FVmmCX/MkxiQcKycDeF58JpoFGVUnH4
	 enhdMulUxTaLNKt4a3Gwz37jqtVF6OueeIfJsvQ5jQdmd+l7B+1TJNq640mYjrRlyl8mC
	 FLlQHi+0PS8jPaQCFZBaZqiI6qGzmB/mqm/5oB7ra840dhAw8m++VMbbclgBg8JxbuQGx
	 ADhGYvnt3cVHN0zpuCSVml2fSpaodgf8FLSUxZk6jsBVyCLdV5o6YrJLaNg4rGK/zQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261728;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=g1zyY6/+bs4DSi8Mn0iUAk14tnDgDn+A22i0fxArNFc=;
	b=b7K5gl+oMwq3p0o0yJ27fwJqs/3hvgfRqZqikAeiTK6ktXWvW3NnIrrtHONv80BU4sU3
	 kF4iTr8Tb3kMiE4aHcy6iEXQNx7JaGaqXH3ovDoNKGnb15fC0XOHwWL9zXBLMWQr/Tijg
	 oY1UCdbuxhQl0HephVqA8ROP6Cnk4xRgFVFycfeiC+59mi0MH9XLx4mFdr9qALkB1VnOS
	 N1UarPRbrhvZ0UJCYuRNM8lC9emb4bQ1X1U22PdEpuK9PbPFwIMMwtH3f8bc2fUIhA2dR
	 AqCEUwRjoSjjSxAdYBOet2dJiW5sgtX4x+KKGZoQFVUahoK1qLxgUnhx0BspdrsnG5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="eXEuuyv/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64F7F606A31D;
	Mon, 14 Dec 2026 15:22:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eXEuuyv/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C455E1F01567;
	Mon, 14 Dec 2026 15:22:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797261728;
	bh=g1zyY6/+bs4DSi8Mn0iUAk14tnDgDn+A22i0fxArNFc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eXEuuyv/0yJZWAvK8jteiBJERHVa4rBHoNeHPqn76E8LUofqQ64jAyQ7b0VgGkDgj
	 Zi+WTgYLUrVC3zCaXCMh4p/YN1OeGfL5RUh6jrUaFNAIz2MOUXg56ikn6maqWUYVRV
	 ZJeB1iqM5aGTbZq4qoRjI7NaBzA+Fv5ysyVY4TphATnTkPubuuI3HPM5gYWALW6b83
	 qp2N0MN8A7kR1FPY1lAoK0tPSQqjODX4i6iS7E25xQRxoU2/LlQPvCU1NQ5yQjYGco
	 dJGqNrIOGGctGX4pncDc9320flMLcY1e6WHY5TiRhEajUursNFzlvXM/HlGViecNMn
	 mMz1YvJ2KqREg==
Message-ID: <sashiko-outbox-268847@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 09/58] sched/deadline: Keep the deadline of a
 departed constrained task
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <9bc3e33d5f205d12642c5f5ee30e646e8a80ef6b.1797258820.git.mathieu.desnoyers@efficios.com>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <9bc3e33d5f205d12642c5f5ee30e646e8a80ef6b.1797258820.git.mathieu.desnoyers@efficios.com>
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
Date: Mon, 14 Dec 2026 15:22:07 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] sched/deadline: kept deadline in dl_release_params() pins
  unused bandwidth
- [Medium] sched/deadline: kept future deadline breaks sleeping PI boost
  and reentry
- [Medium] sched/deadline: dl_release_params() keeps replenished
  next-period deadline
- [Medium] sched/deadline: implicit bounce in dl_release_params()
  bypasses throttling
- [Medium] sched/deadline: dl_release_params() retains stale deadline
  after period ends
- [Medium] sched/deadline: dl_release_params() preserves PI donor
  deadline on deboost
--

commit cef0032f4cb6c07fbcd28d30f48e0df35b5df686
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

sched/deadline: Keep the deadline of a departed constrained task

This commit adds dl_release_params() to keep dl_se->deadline when releasing
the bandwidth of a departed constrained SCHED_DEADLINE task, and updates
switched_from_dl() so the boosted-task check does not clear that kept
deadline.

Link: https://lore.kernel.org/all/axAxdNEE1Q2OuxNQ@jlelli-thinkpadt14gen4.r=
emote.csb/

> diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
> index c698afb57ea52..86e26c3ccb154 100644
> --- a/kernel/sched/deadline.c
> +++ b/kernel/sched/deadline.c

[ ... ]

> @@ -543,7 +544,7 @@ static void task_non_contending(struct sched_dl_entit=
y *dl_se, bool dl_task)
>  				raw_spin_lock(&dl_b->lock);
>  				__dl_sub(dl_b, dl_se->dl_bw, dl_bw_cpus(task_cpu(p)));
>  				raw_spin_unlock(&dl_b->lock);
> -				__dl_clear_params(dl_se);
> +				dl_release_params(dl_se);
>  			}
>  		}

[Severity: Medium]
Can keeping dl_se->deadline here cause task_non_contending() to pin unused
bandwidth in dl_b->total_bw?

dl_time_to_zerolag() relies on !dl_se->deadline to tell that a task has no
active period yet.  If a departed constrained task re-enters SCHED_DEADLINE
while asleep with a longer dl_period and switches back to SCHED_OTHER
without ever waking up, dl_se->deadline is still non-zero while runtime is
0.

dl_time_to_zerolag() then skips the !dl_se->deadline check, computes a
positive time to dl_next_period() from the new dl_period, and arms
inactive_timer.  That pins the unused bandwidth in dl_b->total_bw (and a
task_struct reference) for up to dl_period, which can cause spurious EBUSY
failures on sched_setattr() or CPU offlining.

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
When a throttled constrained task with a runtime overrun leaves
SCHED_DEADLINE before dl_next_period(), does dl_release_params() preserve
the next period's replenished deadline?

Because runtime is negative, dl_time_to_zerolag() schedules
inactive_task_timer() strictly after dl_next_period().  dl_task_timer()
then fires first, sees !dl_task(p) && dl_se->dl_throttled, and calls
replenish_dl_entity(), advancing dl_se->deadline into the next period.

When inactive_task_timer() runs afterward, dl_release_params() zeroes
runtime while keeping that replenished deadline.  A task that re-enters
SCHED_DEADLINE in that next period is then throttled for the entire extra
period, even after waiting out its previous period and repaying the overrun.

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
still carries its own static parameters?

If a constrained SCHED_DEADLINE task holds an rt_mutex with a longer-period
deadline waiter and switches to SCHED_OTHER, it stays in dl_sched_class
with non-zero dl_runtime while __setscheduler_dl_pi() sets the waiter as
donor.  replenish_dl_entity() then advances deadline by the donor's period.

On unlock, rt_mutex_setprio() calls switched_from_dl() before
dl_clear_donor(), so is_dl_boosted(&p->dl) is still true while boosted is
false.  dl_release_params() zeroes runtime and preserves the donor's
far-future deadline.

Re-entering SCHED_DEADLINE then throttles the task until the donor's
shifted next period, and inactive_timer can also pin bandwidth until then.
Checking is_dl_boosted(&p->dl) would clear the donor's deadline on deboost.

[ ... ]

> @@ -4166,6 +4174,36 @@ static void __dl_clear_params(struct sched_dl_enti=
ty *dl_se)
>  	dl_se->dl_bw_oncpu		=3D 0;
>  }
> =20
> +/*
> + * Clear the parameters of a task which left the class, once its
> + * bandwidth is released. A task with a constrained deadline keeps its
> + * deadline, so that coming back before its next period gives it no new
> + * runtime. Back in the class, it waits for that period:
> + * - between its deadline and its next period, dl_check_constrained_dl()
> + *   throttles it, as it does a task asleep in the class;
> + * - before its deadline, it has no runtime left.
> + *
> + * An implicit deadline task keeps nothing. A task which stays in the
> + * class also starts a new period when it wakes up after its 0-lag time.
> + */
> +static void dl_release_params(struct sched_dl_entity *dl_se)
> +{
> +	u64 deadline =3D dl_se->deadline;
> +	bool constrained =3D !dl_is_implicit(dl_se);

[Severity: Medium]
Can a departed constrained task wipe its kept deadline with zero delay by
bouncing through an implicit SCHED_DEADLINE reservation?

After dl_release_params() keeps dl_se->deadline on a sleeping task,
switching it to an implicit reservation with dl_next_period() in the past
and right back to SCHED_OTHER makes task_non_contending() call
dl_release_params() with dl_is_implicit() true, zeroing dl_se->deadline.

Switching back to the original constrained parameters before the old period
ends then bypasses dl_check_constrained_dl() on wakeup, letting the task
start a fresh period and exceed its reserved runtime.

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
Can preserving a future dl_se->deadline while zeroing runtime and
dl_deadline break priority inheritance for a sleeping task?

When a departed constrained task whose 0-lag time preceded its deadline is
PI-boosted while asleep, rt_mutex_setprio() does not enqueue it.  On wakeup
before the kept deadline, update_dl_entity() sees both dl_time_before() and
dl_entity_overflow() return false because runtime is 0.

It then skips replenish_dl_new_period() and enqueues the lock holder with
its stale deadline and 0 runtime, causing priority inversion.  If the
sleeping boosted task is blocked on another rt_mutex, waiter_update_prio()
also propagates that stale deadline into waiter->tree.deadline.

Re-entering SCHED_DEADLINE with implicit parameters before the kept
deadline likewise skips replenishment in update_dl_entity() and
enqueue_dl_entity(), starving the task until the old deadline.

[Severity: Medium]
Because dl_release_params() discards dl_period while keeping
dl_se->deadline indefinitely, does mixing an expired deadline with a longer
new dl_period affect other tasks beyond the noted self-throttling?

If the task re-enters SCHED_DEADLINE while asleep long after its old period
ended, with a larger dl_period, and leaves without running,
dl_time_to_zerolag() computes dl_next_period() from the new dl_period and
pins unused bandwidth in dl_b->total_bw, causing EBUSY for other tasks.

Later in this series, after commit "sched/deadline: Check the new
parameters of a task blocked on an rt_mutex", if that task is blocked on an
rt_mutex when given a longer dl_period, dl_check_blocked_params() skips
updating it and rt_mutex_adjust_pi() boosts the owner with the old deadline.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797258819.gi=
t.mathieu.desnoyers@efficios.com?part=3D9
