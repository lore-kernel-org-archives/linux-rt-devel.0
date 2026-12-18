Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609899;
	b=w+bqNPr2GDrVnhBiTLkcgrHaqHD9gSnlV+QZJNcsHLdn20xQtkDLXr38yhKsbucHLjxF
	 YahXSczMgyQVij1I3K906J+/bYgbsTDP9Q3KEkLoXKrxbZLYF9xiY90AKZjBCtRGR3sL5
	 BpiEkkmuDDKC/KRwJYv/HchMUNBc58Mg4/9Bfbx12NlF8mjW4IvhZ5iRygMgcjz+xxMZy
	 ND51wM7B6UF+1Yjzi+iRUp7gzoJiwaCF6PBnmUwzGmDp6Bx1btU4b+qw7fzhoEyUDdodo
	 3aYvOu+T75qDmx80SWedQH0mOXehDFoGyOSyKeEY4iJbyx4MCGjsb1/0iYXUqlVZxiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609899;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=v/RM7FKNhd4bdRGpi5DuG88tOG1xcXskISlrNMaCa7E=;
	b=OS/NEV1rbLFhZl93hzGC5h/SZ4egnK+ATGmp0Qy1MoF1/RV3lVUvhkz66k+BOCuwmKlp
	 blkWgKI2QNkLmR7Qwt6Rl9dLZxSG2ctXHTuuy1HdHrmh8JwWj8LMXNE+LBsX+Rn5zgtNX
	 cgCYSnrrnq3BTpepvoZzFQiDM1edzXAKgzjqaGesg55YS1XUq9be2SI05SPf6ogvKXSq/
	 Gk1lH1/nquaMvgBZkWc7wwd8LEOPGns/K3yzDrRHX9lrly98nWo5mg3flqIwFIPb6VrbQ
	 6FkLbBry6CoQvffjS25sZa/exJeywnOWemcMEvtDQiodec64maI9sBMspInYYBcGo9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="RGdos1/R";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F852606A336;
	Fri, 18 Dec 2026 16:04:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RGdos1/R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D50D1F000DB;
	Fri, 18 Dec 2026 16:04:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797609899;
	bh=v/RM7FKNhd4bdRGpi5DuG88tOG1xcXskISlrNMaCa7E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RGdos1/RdeQRQB0TGT/UtUITdE35wjgbjuApDQK8c8GhdvPoSIV1K1Z/tHwyNrVwQ
	 MGKvOI9jAj7+EcYa7Tfk9zUGYUU84pyxKmPXGR/S9trr859Jt0Syi+PJ5G3yzj7QMJ
	 E0qPClzrMnw+4gnvDCYoUO+A7O9Oy6A4Cxl4LuKEF/7noc+OJ4aSxETAVaV+Op+axD
	 jeDKUe+Q6tdKZ2PLW4UeOOo4FdXu3JtBMsl8rngrvKSvu46/AxJBqQonlRz/rMQF4G
	 V+XRoR/V3i4APMHOf72QdH5rythlJN0WP5shBgOLtO05SH8GAfe2xX5eOsqSawEBzo
	 PaPVSIGnrSF2A==
Message-ID: <sashiko-outbox-278137@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 02/17] sched/deadline: Do not refill a boosted owner
 whose donor did not change
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <9d9090f6482a287de607df7b04896ab152b70793.1797608828.git.mathieu.desnoyers@efficios.com>
References: <cover.1797608828.git.mathieu.desnoyers@efficios.com>
 <9d9090f6482a287de607df7b04896ab152b70793.1797608828.git.mathieu.desnoyers@efficios.com>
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
Date: Fri, 18 Dec 2026 16:04:58 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] sched/deadline: dl_donor_unchanged() compares stale owner
  deadline
- [Medium] sched/deadline: unlocked plain reads of pi_task in
  dl_donor_unchanged()
- [Medium] sched/deadline: rt_mutex_setprio() misses pre-lock bailout
  for DL chains
--

commit aaad488adba00c4d3117ad87caddeea18e1d204f
Author: Juri Lelli <juri.lelli@redhat.com>

sched/deadline: Do not refill a boosted owner whose donor did not change

This patch adds dl_donor_unchanged() and uses it in rt_mutex_setprio() to
skip re-enqueuing and replenishing a deadline task when both its priority
and its deadline donor remain unchanged.

> diff --git a/kernel/sched/core.c b/kernel/sched/core.c
> index 4d6353082339c..0a240b7e341a7 100644
> --- a/kernel/sched/core.c
> +++ b/kernel/sched/core.c
> @@ -7831,6 +7831,22 @@ void rt_mutex_futex_post_schedule(void)
>  	lockdep_assert(fetch_and_set(current->sched_rt_mutex, 0));
>  }
> =20
> +/*
> + * Would rt_mutex_setprio() leave the donor of the deadline task @p as it
> + * is? It picks the donor of @pi_task when @p has no deadline parameters
> + * of its own, or when @pi_task has the earlier deadline, and @p itself
> + * otherwise.
> + */
> +static bool dl_donor_unchanged(struct task_struct *p, struct task_struct=
 *pi_task)
> +{
> +	if (!dl_prio(p->normal_prio) ||
> +	    (pi_task && dl_prio(pi_task->prio) &&
> +	     dl_entity_preempt(&pi_task->dl, &p->dl)))
> +		return p->dl.pi_se =3D=3D READ_ONCE(pi_task->dl.pi_se);
> +
> +	return p->dl.pi_se =3D=3D &p->dl;
> +}
> +

[Severity: Medium]
Can dl_donor_unchanged() race with concurrent updates to pi_task on another
CPU?

When p is a SCHED_DEADLINE task, dl_donor_unchanged() uses READ_ONCE() for
pi_task->dl.pi_se, but reads pi_task->prio, pi_task->dl.flags, and 64-bit
pi_task->dl.deadline without holding pi_task->pi_lock or
task_rq(pi_task)->__lock:

CPU0 (holds p->pi_lock, rq(p)->__lock)    CPU1 (holds rq(pi_task)->__lock)
rt_mutex_setprio(p, pi_task)
  dl_donor_unchanged(p, pi_task)          dl_task_timer()
    dl_entity_preempt(&pi_task->dl, ...)    replenish_dl_entity()
      read pi_task->dl.deadline               pi_task->dl.deadline =3D ...
        <-- data race / 32-bit tear

Likewise, inactive_task_timer() -> __dl_clear_params() zeroes
pi_task->dl.flags and pi_task->dl.deadline, and concurrent priority updates
write pi_task->prio under task_rq(pi_task)->__lock.

This causes KCSAN data races and, on 32-bit architectures, 64-bit load
tearing of pi_task->dl.deadline can invert dl_entity_preempt(), skipping a
needed boost or deboost or causing an unnecessary replenish.

[ ... ]

> @@ -7875,8 +7892,11 @@ void rt_mutex_setprio(struct task_struct *p, struc=
t task_struct *pi_task)
> =20
>  	/*
>  	 * For FIFO/RR we only need to set prio, if that matches we're done.
> +	 * For DEADLINE the donor must match too. A chain walk calls in here
> +	 * at every owner of a deadline-boosted chain, and the re-enqueue
> +	 * below would replenish the owner for nothing.
>  	 */
> -	if (prio =3D=3D p->prio && !dl_prio(prio))
> +	if (prio =3D=3D p->prio && (!dl_prio(prio) || dl_donor_unchanged(p, pi_=
task)))
>  		goto out_unlock;

[Severity: Medium]
Does this early return compare pi_task->dl.deadline against a stale
p->dl.deadline?

Previously, deadline tasks always entered scoped_guard(sched_change, ...),
where get_prio_dl() and dequeue_task_dl() called update_curr_dl(rq) before
dl_entity_preempt(&pi_task->dl, &p->dl).

If an unboosted running SCHED_DEADLINE owner p overruns past
dl_next_period(&p->dl) before update_curr_dl(rq) runs, update_curr_dl_se()
would see !start_dl_timer(&p->dl) and replenish p to its next period.

When a waiter pi_task blocks on p with a deadline between the stale and
replenished deadlines, dl_donor_unchanged() compares against the stale
p->dl.deadline, returns true, and skips boosting p.

Once update_curr_dl(rq) runs, p->dl.deadline advances past
pi_task->dl.deadline while p remains unboosted, causing priority inversion
until lock release or another top-waiter change.  Calling update_curr_dl()
when task_current_donor(rq, p) before dl_donor_unchanged() avoids this.

[Severity: Medium]
Should the pre-lock early exit in rt_mutex_setprio() also handle unchanged
deadline donors?

The pre-lock check earlier in rt_mutex_setprio() still excludes all
dl_prio(prio) tasks.  Every redundant chain walk from commit "rtmutex: Do
not stop the chain walk early at a deadline task" therefore still takes
__task_rq_lock(p, &rf) and updates rq_clock on every boosted owner.

For boosted non-deadline owners (!dl_prio(p->normal_prio)),
dl_donor_unchanged() only reads p->normal_prio and p->dl.pi_se (protected
by p->pi_lock) plus READ_ONCE(pi_task->dl.pi_se).

Without bailing out before __task_rq_lock() in that case, an unprivileged
task looping on timed FUTEX_LOCK_PI can still drive sustained cross-CPU
rq->__lock contention on the CPUs hosting boosted owners along the chain.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797608828.gi=
t.mathieu.desnoyers@efficios.com?part=3D2
