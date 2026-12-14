Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797265933;
	b=JN2xPHW3QdiWzlWr4EVuJ/cLPvb6CyUmm/UblsgymZj9ttBg27lKQejhSuF/T5CR670w
	 udLskgrr67H+5InxTyKVsninVowtwaGgDfxnC/f53jIOqhOr2pbNwuv2glSDSD5B6iIj+
	 Ce1SRpoCHnhHbYEWVEqQpW7kDzCIVA2PtPNwjbdeKDuhcNShWrNNKkSF2d829kQmp3nyK
	 vDxgKq5JAOmltN6HjSusAMKGPaIH0fhQaeG3EpFmhx9t9CL3lDsq1YekNykVlCbuXypBH
	 FBS01oNzbZtfLLUF0s5dJ+pW15zn4VLr9OKLKgZsL27GCKhJudTWomBOT0PDIZYeLUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265933;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KTE+mUfOon+XiWpjwyy4CmPdPLpGuIS6NGKsLutjRGM=;
	b=yeY8Rtr1PUtXWTSWqdpNDLI3564BdKv9LfDhb5Wsbk4ToHsT8UyGwnL36QNQe92diIK+
	 bPVLqHZTs0p6tnhkouc0ESIW5UnszKXSFruZ+OWQBjHBCjJeEXoKykn/qoXKfhRlq804m
	 xUYngJG74T8n0r5GfrMRdN0/Nqqjn1A9M+QToNv7t2KWBoUN/SLOm2YpV1M7DRYAgr79k
	 kLg3jrP4QMpMhXjnA2ziiVg1C1Kskif20dJ03x/DaLFXvmAWtwEE7tlEqUjwKAGcp6U7a
	 oEVCGw2DOIxt0agwhJNAo56p2vqggg+wIhWbPtz1Vc9Gk36bzfkFj7s230DMzE9sEOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kPZpnd0t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3AEB606A32C;
	Mon, 14 Dec 2026 16:32:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kPZpnd0t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73A471F01565;
	Mon, 14 Dec 2026 16:32:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797265933;
	bh=KTE+mUfOon+XiWpjwyy4CmPdPLpGuIS6NGKsLutjRGM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kPZpnd0thZTzmtOuUjXzC2we2Mi9klMkqIWppE8ze0PSn8dzaNgNRDUqfd3pNVgUe
	 ckhtrYMtk8vgfoD30oewiM5WK1nOJuIeiJEj/9ON1iOpyz1CoZq4eyVpRb/qB2YthX
	 WFj8tGd1Ko1zqSaH62c0oppzo5Qr5yKbecF9+uZal9sLpVft7Rvdl651OlRqsP/lrt
	 46oY70bZVPgARL0agtbDJ7BlvJXQcXfzw+R71WAEmKGhuVFet2823drcG54VwAg6Xu
	 UCVjsUhknGJshguBsJ7jSouOQKpEJIy6fYaFSc/h+ZsML5Ou9FmefLht7hHr7WXIqm
	 4PKbH8B0aaeRg==
Message-ID: <sashiko-outbox-269008@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 36/58] sched/deadline: Add
 dl_task_keeps_root_domain()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <64f5da71ef206341ec09bea66b632d3c5b4879a2.1797258820.git.mathieu.desnoyers@efficios.com>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <64f5da71ef206341ec09bea66b632d3c5b4879a2.1797258820.git.mathieu.desnoyers@efficios.com>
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
Date: Mon, 14 Dec 2026 16:32:13 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] sched/deadline: dl_task_keeps_root_domain() skips PI-boosted
  former-DL tasks
- [Medium] sched/deadline: dl_tasks_hold_bw() races with
  sched_rt_handler()
- [Medium] sched/deadline: dl_task_keeps_root_domain() ignores
  task_cpu_possible_mask()
- [Low] sched/deadline: TASK_DEAD check before pi_lock in
  dl_task_keeps_root_domain()
- [Low] sched/deadline: dl_cpu_last_of_task() skips PI-boosted former-DL
  tasks
- [Low] sched/deadline: unlocked plain read of p->policy in
  dl_task_keeps_root_domain()
--

commit a5f960dccb71f55f1b0b71197ac7c47477d8648f
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

sched/deadline: Add dl_task_keeps_root_domain()

This commit adds dl_task_keeps_root_domain() and dl_tasks_hold_bw() to
support upcoming cpuset checks that refuse CPU mask or partition changes
which would move a deadline task out of the root domain counting its
bandwidth.

> diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
> index 7c6aa95600b74..5be16a5f04a21 100644
> --- a/kernel/sched/deadline.c
> +++ b/kernel/sched/deadline.c
> @@ -5537,6 +5537,76 @@ int dl_bw_deactivate(int cpu)
>  	return ret;
>  }

[Severity: Low]
In dl_cpu_last_of_task() (called from dl_bw_deactivate() and added in
commit "sched/deadline: Refuse an offline that moves a task to another
root domain"), can filtering on task_has_dl_policy(p) skip
priority-inheritance-boosted tasks that still hold deadline bandwidth?

A task that leaves SCHED_DEADLINE before its 0-lag time retains non-zero
p->dl.dl_bw.  If priority inheritance boosts it back into the deadline
class before the inactive timer fires, dl_task_bw_rd() tracks it via
dl_task(p) and migrate_task_rq_dl() moves its bandwidth on migration.
Skipping it in dl_cpu_last_of_task() allows a CPU offline to move the
task and its bandwidth into another root domain without admission
control.  Checking dl_task(p) instead matches dl_task_bw_rd().

[ ... ]

> +bool dl_task_keeps_root_domain(struct task_struct *p,
> +			       const struct cpumask *new_mask,
> +			       const struct cpumask *pending,
> +			       const struct cpumask *leaving)
> +{
> +	const struct cpumask *span, *user =3D cpu_possible_mask;
> +
> +	if (!dl_bandwidth_enabled() || !task_has_dl_policy(p))
> +		return true;

[Severity: Medium]
Can !task_has_dl_policy(p) skip priority-inheritance-boosted former
deadline tasks that still hold bandwidth?

When a task leaves SCHED_DEADLINE before its 0-lag time and is boosted
back into the deadline class before the inactive timer fires,
switched_to_dl() cancels the timer and calls dl_task_undepart().
p->policy remains non-deadline while dl_task(p) is true and
dl_task_bw_span(p) still returns the root domain counting p->dl.dl_bw.
Returning true here lets cpuset updates move the task into another root
domain without admission control, where migrate_task_rq_dl() ->
dl_task_move_bw() unconditionally adds p->dl.dl_bw and can oversubscribe
it.  Testing !dl_task(p) instead matches dl_task_bw_rd() and
__dl_task_bw_move_cpu().

[Severity: Low]
Is the unlocked plain read of p->policy in task_has_dl_policy(p) a data
race with concurrent policy changes?

Cpuset callers hold cpuset_mutex, not p->pi_lock or rq->__lock.
__sched_setscheduler() only acquires cpuset_mutex when entering or
leaving SCHED_DEADLINE with pi set, so a concurrent transition between
non-deadline policies (such as SCHED_NORMAL to SCHED_BATCH) writes
p->policy in __setscheduler_params() without cpuset_mutex.  Using
READ_ONCE(p->policy) or checking under p->pi_lock avoids the data race.

> +	/* A dead task does not run again, so its mask does not matter. */
> +	if (READ_ONCE(p->__state) =3D=3D TASK_DEAD)
> +		return true;
> +	/* pi_lock also protects p->user_cpus_ptr. */
> +	guard(raw_spinlock_irqsave)(&p->pi_lock);
> +	guard(rcu)();
> +	span =3D dl_task_bw_span(p);

[Severity: Low]
Can checking TASK_DEAD before acquiring p->pi_lock race with an exiting
deadline task clearing its parameters?

CPU0                              CPU1
dl_task_keeps_root_domain(p, ...)
  READ_ONCE(p->__state) !=3D TASK_DEAD
                                  do_task_dead()
                                    set_special_state(TASK_DEAD)
                                    __schedule()
                                      dequeue_task_dl()
                                        task_non_contending()
                                          __dl_clear_params()
guard(raw_spinlock_irqsave)(&p->pi_lock)
dl_task_bw_span(p)
  dl_task_bw_rd(p, ...)           <-- data race on p->dl.flags / dl_bw

__schedule() holds rq->__lock rather than p->pi_lock when
__dl_clear_params() writes dl_se->flags =3D 0 and WRITE_ONCE(dl_se->dl_bw,
0), while dl_task_bw_rd() reads p->dl.flags (via dl_entity_is_special())
and p->dl.dl_bw as plain loads under p->pi_lock.  This causes a data race
(including possible 64-bit load tearing on 32-bit architectures) and can
return a spurious -EBUSY on a cpuset write racing with task exit.  Moving
the TASK_DEAD check inside p->pi_lock, as dl_task_leaves_span() does,
serializes it against set_special_state(TASK_DEAD).

[ ... ]

> +	if (p->user_cpus_ptr && cpumask_intersects(new_mask, p->user_cpus_ptr))
> +		user =3D p->user_cpus_ptr;
> +	if (leaving) {
> +		int cpu;
> +
> +		for_each_cpu_and(cpu, span, new_mask) {
> +			if (cpumask_test_cpu(cpu, user) &&
> +			    !cpumask_test_cpu(cpu, leaving))
> +				return true;
> +		}
> +	} else if (cpumask_intersects_and(span, new_mask, user)) {
> +		return true;
> +	}
> +	/*
> +	 * If the root domain of @p holds CPUs of @pending now, it spans all
> +	 * of @pending after the rebuild. So a CPU of @pending in @new_mask
> +	 * also keeps @p in it.
> +	 */
> +	return pending && cpumask_intersects(span, pending) &&
> +	       cpumask_intersects_and(pending, new_mask, user);
> +}

[Severity: Medium]
Should dl_task_keeps_root_domain() intersect new_mask and user with
task_cpu_possible_mask(p)?

When cpuset applies a change in cpuset_update_tasks_cpumask(), it masks
the cpuset mask with task_cpu_possible_mask(task) before calling
set_cpus_allowed_ptr(), whereas sched_setaffinity() stores the unfiltered
userspace mask in p->user_cpus_ptr.  On asymmetric arm64 systems with
mismatched 32-bit EL0 support, if a 32-bit deadline task's root domain
overlaps new_mask only on a 64-bit-only CPU, dl_task_keeps_root_domain()
returns true even though cpuset_update_tasks_cpumask() strips that CPU
and migrates the task into another root domain without admission control.

Conversely, if p->user_cpus_ptr intersects new_mask only on a 64-bit-only
CPU outside span while a 32-bit CPU in span remains in new_mask,
narrowing user to p->user_cpus_ptr falsely rejects a valid cpuset update
with -EBUSY.

> +/*
> + * Return true if admission control is on and a task holds a bandwidth.
> + * Otherwise dl_task_keeps_root_domain() accepts any mask. The caller mu=
st
> + * hold cpuset_mutex. A task gets a bandwidth only under it, in
> + * __sched_setscheduler(), so none gets one while the caller holds it.
> + */
> +bool dl_tasks_hold_bw(void)
> +{
> +	return dl_bandwidth_enabled() && atomic_read(&dl_nr_bw_tasks);
> +}

[Severity: Medium]
Does dl_tasks_hold_bw() race with sched_rt_handler() when admission
control is toggled?

CPU0 (cpuset write)               CPU1 (sysctl sched_rt_runtime_us)
lock(cpuset_mutex)
dl_tasks_hold_bw()
  dl_bandwidth_enabled() -> false
  (skips task walk)
                                  sched_rt_handler()
                                    lock(sched_domains_mutex)
                                    sysctl_sched_rt_runtime =3D 950000
                                    sched_dl_global_validate() -> ok
                                    sched_dl_do_global()
                                    unlock(sched_domains_mutex)
                                    rebuild_sched_domains()
                                      lock(cpuset_mutex) [blocks]
update task masks & rebuild
  dl_rebuild_rd_accounting()      <-- moves task into oversubscribed
unlock(cpuset_mutex)                  root domain

Holding cpuset_mutex does not serialize writes to
sysctl_sched_rt_runtime, because sched_rt_handler() only acquires
cpuset_mutex later in rebuild_sched_domains().  A concurrent re-enable of
admission control can therefore validate the old root domains while CPU0
skips checking tasks and moves a deadline task into a root domain whose
bandwidth limit is exceeded.

Because sched_rt_handler() writes sysctl_sched_rt_runtime in place via
proc_dointvec_minmax() before validating and rolling back on error, a
failed write of -1 can also transiently make dl_bandwidth_enabled()
return false while admission control remains on.

In addition, dl_bandwidth_enabled() (also called by
dl_task_keeps_root_domain()) reads sysctl_sched_rt_runtime without
READ_ONCE() concurrently with plain writes in sched_rt_handler(), causing
a data race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797258819.gi=
t.mathieu.desnoyers@efficios.com?part=3D36
