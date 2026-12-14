Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266307;
	b=tcLMoDFvFBe1uOyzQuj0g4U3g6yL+LXpw9Xpm4ao8OCRrfgck5bHBcTnpqBaYVqBv699
	 qOWzvJlajPpcS3hB3wu0xcico4aMumwiX2dfpqGsrltOYNiAr8pqU7Hcn4fRsl0AFMZED
	 gCY5orh/paKxmQuSZl72+6yiq7MqhG8b/QX/4TyVEGgb9N3sFA67zVa+KSSTBJcK9SEDn
	 4pQGEJ2qnoFFeglOZTfRzZ/DOYb9eHBnvmPEHn6tomO0DGkzhIDjh5j9i6lNfhS0zgl18
	 Jl6M4eTnlDDv1tVOf7WoImUfYc8JSoonBfTfdafdsP750exnP3+iMEIdATvIIZiM1VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266307;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Li3Mr/CaquXYBmnU6EkBvnkrY4qpq6aZQUwuOHOpd6Y=;
	b=obxcAOBYDAkDEmafBY6nCOhsLviFoO3ggoUpgqjUtrgd/beYYhPETSIHlcIo8UpQv/6s
	 y6hCoiLTcu/X3K9xwJZiFstzHuzw2WOA8jZoEezDaBGguKhGPxL3/8cGf7HgVf1xsJ/mi
	 0CR+PfqyfEJFd6tL+tE24XsIYBXbGPlZHopfLL1Dvd9HUelETSgC3DWAeiRpNaq3Oragm
	 c0dq0KSWhvbMUqWQiAgdxXMWG4k2Qqq04gZtFUY+lY3HPNpByrWVY/qM9OM0nlz+L09ms
	 QyFDX9qZl6dto/dHti3/4iNqIUH+Nbd2oEkRu6cEfCEqhS+ALxESdPaMx8UmoQJi+hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JujQBj65;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19C64606A329;
	Mon, 14 Dec 2026 16:38:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JujQBj65
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4D481F01564;
	Mon, 14 Dec 2026 16:38:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797266307;
	bh=Li3Mr/CaquXYBmnU6EkBvnkrY4qpq6aZQUwuOHOpd6Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JujQBj65094z1I2bIz53NLW5y7vhCcNRZNDNB+lWkxB7hfzRmh3OUch25oYo6UeKT
	 zM5hpLmfcf2W1XfZf1ZpwqBaoqnG9cblnMLnWnfyjYPQ+Z+F9+Gdo2hY7bMMiHf/WD
	 trSV/KSmGYVtBzwt9fCQ095NEsBbosf1Mw35dahbQXLP32xVntF82DPKlSC/JbUwe+
	 laB2UhRfjV7POSa3bgxLSsnfIPKlBjxMAsKTJhS5QV3S3Lbg6XdoopzGAXRPu8Mcxu
	 kDV8u+f4PXxSOV5dtbatxx/JEq9UJ4x9Il5EdHOmHdyJfaP/XSPMtNQ2NwwEx08Wjp
	 ElLlZZAZzxDBw==
Message-ID: <sashiko-outbox-269025@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 35/58] sched/deadline: Refuse an offline that moves
 a task to another root domain
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <1112c4b5250629a65443e9c3f3e8b430083898d7.1797258820.git.mathieu.desnoyers@efficios.com>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <1112c4b5250629a65443e9c3f3e8b430083898d7.1797258820.git.mathieu.desnoyers@efficios.com>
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
Date: Mon, 14 Dec 2026 16:38:26 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [Medium] sched/deadline: cpuset_offline_moves_dl() misses departed and
  boosted DL tasks
- [Medium] sched/deadline: dl_cpu_last_of_task() skips PI-boosted
  former-DL tasks
- [Medium] sched/deadline: unmodeled balance_push() fallback in
  dl_task_leaves_span()
- [Medium] sched/deadline: TOCTOU race in dl_bw_deactivate() with
  concurrent admission
- [Medium] sched/deadline: unlocked policy and sched_dl_entity reads on
  CPU offline
- [Medium] sched/deadline: redundant full cgroup and task walks in
  dl_cpu_last_of_task()
- [Medium] sched/deadline: cgroup walk under raw pi_lock in
  dl_task_leaves_span()
- [Medium] sched/deadline: dl_task_leaves_span() misses NULL span during
  rebuild wakeup
- [Low] cgroup/cpuset: data race between cpuset_bind() and CPU offline
  check
--

commit a07c24947f4b08dbb44b3ac614134885c862fbc1
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

sched/deadline: Refuse an offline that moves a task to another root domain

This patch extends dl_bw_deactivate() to refuse a CPU offline with -EBUSY
when it would invalidate a cpuset partition or leave a deadline task with
active CPUs only outside its root domain.

> diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
> index 3ddaa5733f8dd..7c6aa95600b74 100644
> --- a/kernel/sched/deadline.c
> +++ b/kernel/sched/deadline.c
> @@ -5447,9 +5447,94 @@ static int dl_bw_manage(enum dl_bw_request req, in=
t cpu, u64 dl_bw)
>  	return overflow ? -EBUSY : 0;
>  }
> =20
> +/*
> + * Return true if @p has CPUs to run on once @cpu is offline, but none in
> + * @span, the root domain of @cpu. Return false if @span does not count =
the
> + * bandwidth of @p. Return false for a dead task too. It can stay in the
> + * thread list until it is reaped, but it runs no more.
> + */
> +static bool dl_task_leaves_span(struct task_struct *p, int cpu,
> +				const struct cpumask *span)
> +{
> +	struct cpumask *msk;
> +
> +	guard(raw_spinlock_irqsave)(&p->pi_lock);
> +	if (READ_ONCE(p->__state) =3D=3D TASK_DEAD || dl_task_bw_span(p) !=3D s=
pan)
> +		return false;
> +	msk =3D this_cpu_cpumask_var_ptr(local_cpu_mask_dl);
> +	/* Use cpus_mask: cpus_ptr has one CPU under migrate_disable(). */
> +	cpumask_and(msk, &p->cpus_mask, cpu_active_mask);
> +	cpumask_clear_cpu(cpu, msk);
> +	/* With no CPU left, ask which CPUs the cpuset gives @p. */
> +	if (cpumask_empty(msk) && !cpuset_cpus_allowed_without(p, cpu, msk)) {

[Severity: Medium]
Is it safe to hold raw p->pi_lock with interrupts disabled across
cpuset_cpus_allowed_without()?

When an enclosing valid partition loses its last active CPU,
cpuset_cpus_allowed_without() calls partition_child_lost() and
partition_populated_offline(), which traverse all non-partition descendant
cgroups via cpuset_for_each_descendant_pre().  That keeps hardware IRQs
disabled (even on CONFIG_PREEMPT_RT) and stalls remote wakeups or PI
operations on p for an unbounded cgroup walk, repeated for each matching
deadline task.

Since cpu_hotplug_lock and rcu_read_lock() already protect the cpuset
hierarchy, p->pi_lock only needs to be held for the task fields
(dl_task_bw_span(), p->cpus_mask, and tsk->user_cpus_ptr).

[Severity: Low]
Can cpuset_cpus_allowed_without() race with cpuset_bind() on
top_cpuset.cpus_allowed and cpuset_v2_mode?

CPU0                                CPU1
sched_cpu_deactivate()
  dl_bw_deactivate()
    ...
      cpuset_cpus_allowed_without()
        is_in_v2_mode()
                                    rebind_subsystems()
                                      cpuset_bind()
                                        WRITE_ONCE(cpuset_v2_mode, ...)
                                        cpumask_copy(top_cpuset.cpus_allowe=
d,
                                                     ...)
        cpumask_subset(cs->cpus_allowed, ...)
          <-- data race

cpuset_cpus_allowed_without() relies on cpu_hotplug_lock without taking
cpuset_mutex or callback_lock, while cpuset_bind() updates cpuset_v2_mode
and top_cpuset.cpus_allowed without holding cpus_read_lock().  Taking
cpus_read_lock() in cpuset_bind() would serialize it with CPU hotplug.

> +		/*
> +		 * select_fallback_rq() picks the CPU. It gives @p the CPUs of
> +		 * @span if one of them is active and @p can run on all of them.
> +		 */
> +		if (cpumask_any_and_but(span, cpu_active_mask, cpu) < nr_cpu_ids &&
> +		    cpumask_subset(span, task_cpu_possible_mask(p)))
> +			return false;
> +	}

[Severity: Medium]
What happens on asymmetric CPU systems when cpuset_cpus_allowed_without()
returns true, before cpuset_cpu_inactive() updates task masks?

dl_task_leaves_span() only models select_fallback_rq() when
cpuset_cpus_allowed_without() returns false.  On a system with asymmetric
task_cpu_possible_mask(p) (such as 32-bit EL0 on arm64), a non-partition
cpuset whose cpus_allowed spans housekeeping and isolated CPUs can yield a
housekeeping CPU from cpuset_cpus_allowed_without(), allowing the offline.

Before cpuset_cpu_inactive() runs, sched_cpu_deactivate() marks cpu
inactive and triggers balance_push() across synchronize_rcu().
__select_fallback_rq() then applies cpuset_cpus_allowed_fallback(p), fails
cpumask_subset(span, task_cpu_possible_mask(p)) when span includes a
64-bit-only CPU, and migrates p to an isolated CPU in def_root_domain,
moving its bandwidth via migrate_task_rq_dl() -> dl_task_move_bw() without
admission control.

[Severity: Medium]
Will select_fallback_rq() still force p onto span if p wakes up during the
sched-domain rebuild?

CPU0                                CPU1
sched_cpu_deactivate()
  set_cpu_active(cpu, false)
  ...
  partition_sched_domains_locked()
    dl_bw_rebuild_begin()
                                    try_to_wake_up(p)
                                      __select_fallback_rq()
                                        dl_task_bw_span(p) =3D=3D NULL
                                        __set_cpus_allowed_force(p,
                                          task_cpu_fallback_mask(p))
                                          <-- leaves span
    dl_rebuild_rd_accounting()
      dl_add_task_root_domain(p)  <-- adds bw to housekeeping rd

While dl_bw_rebuild_seq is odd (and until dl_rebuild_rd_accounting() updates
p->dl.dl_bw_gen), dl_task_bw_rd() returns NULL.  A sleeping deadline task
whose only active CPU was offlined skips the span-forcing block in
__select_fallback_rq() and falls through to task_cpu_fallback_mask(p).

That permanently overwrites p->cpus_mask with housekeeping CPUs, and
dl_add_task_root_domain(p) then accounts p->dl.dl_bw into the housekeeping
root domain without admission control.

[ ... ]

> +	if (!atomic_read(&dl_nr_bw_tasks))
> +		return false;
> +	if (cpuset_offline_moves_dl(cpu))
> +		return true;

[Severity: Medium]
Does cpuset_offline_moves_dl() miss tasks that still hold deadline
bandwidth in an invalidated partition?

dl_task_in_cpuset() checks task->policy =3D=3D SCHED_DEADLINE &&
dl_task_holds_bw(task) && READ_ONCE(task->__state) !=3D TASK_DEAD.  That
skips tasks on dl_departed_list (tasks that switched out of SCHED_DEADLINE
or exited before 0-lag time) as well as former deadline tasks PI-boosted
back into dl_sched_class before 0-lag expiry.

When an offline invalidates an isolated child partition and moves its
active CPU into a parent partition, dl_clear_root_domains() adds
dl_departed_list bandwidth via __dl_add() and dl_rebuild_rd_accounting()
counts tasks by dl_task(p).  The parent root domain can then exceed its
capacity and underflow u64 rq->dl.extra_bw.

> +	/*
> +	 * sched_setattr() and sched_setaffinity() can run during the walk.
> +	 * With admission control on, both require the mask of a deadline
> +	 * task to hold its whole root domain. Such a task keeps a CPU
> +	 * there: dl_bw_manage() refuses to take the last one offline. A
> +	 * cpuset write, a cpuset attach or a CPU online can give a task a
> +	 * smaller mask. They take the CPU hotplug lock, which the offline
> +	 * holds.
> +	 *
> +	 * One window is left. dl_bw_manage() lets the last CPU of a root
> +	 * domain go offline when that root domain counts no deadline
> +	 * bandwidth. Until @cpu is inactive, sched_setattr() can still
> +	 * admit a task in that root domain. A walk that has already passed
> +	 * that task misses it.
> +	 */

[Severity: Medium]
Is the race window limited to admitting a task in @cpu's root domain before
@cpu becomes inactive?

CPU0                                CPU1
sched_cpu_deactivate(cpu0)
  dl_bw_deactivate(cpu0)
    dl_cpu_last_of_task(cpu0) -> 0
  set_cpu_active(cpu0, false)
  synchronize_rcu()
                                    __sched_setscheduler(T, DEADLINE)
                                      cpuset_lock_no_attach()
                                      dl_accounting_lock()
                                      admits T in child partition C
  cpuset_cpu_inactive(cpu0)
    cpuset_handle_hotplug()
      invalidates C, moves T to P  <-- unadmitted bw in P's rd

__sched_setscheduler() takes cpuset_mutex and dl_accounting_lock() without
cpus_read_lock(), so it races with dl_bw_deactivate() and stays open across
synchronize_rcu() until cpuset_handle_hotplug() takes cpuset_mutex.  A task
in child partition C whose CPUs are still active can be admitted after cpu0
is inactive, then moved into parent P's root domain when C is invalidated.

In addition, __setparam_dl() increments dl_nr_bw_tasks only after
sched_dl_overflow() has admitted bandwidth and dropped dl_b->lock, so the
early atomic_read(&dl_nr_bw_tasks) check can return false after admission.
clone3(CLONE_INTO_CGROUP) can similarly populate an empty partition root
before cpuset_cpu_inactive() runs.

> +	guard(rcu)();
> +	span =3D rcu_dereference_root_domain(cpu_rq(cpu)->rd)->span;
> +	for_each_process_thread(g, p) {
> +		if (task_has_dl_policy(p) && dl_task_leaves_span(p, cpu, span))
> +			return true;
> +	}

[Severity: Medium]
Should this check dl_task(p) instead of task_has_dl_policy(p)?

When a former SCHED_DEADLINE task is PI-boosted back into dl_sched_class
before its 0-lag time, dl_task(p) is true while task_has_dl_policy(p) is
false, and switched_to_dl() -> dl_task_undepart() keeps its bandwidth
record.  Skipping it here lets migrate_task_rq_dl() -> dl_task_move_bw()
move p->dl.dl_bw into another root domain without admission control, unlike
dl_task_bw_rd() and dl_rebuild_rd_accounting() which test dl_task(p).

[Severity: Medium]
Are the unlocked reads of p->policy here and of struct sched_dl_entity in
dl_task_in_cpuset() data races?

task_has_dl_policy(p) reads p->policy without READ_ONCE() or
task_rq_lock(), racing with __setscheduler_params() which writes p->policy
without cpus_read_lock().

In cpuset_offline_moves_dl() -> dl_task_in_cpuset(), task->policy and
dl_task_holds_bw(task) -> dl_se_holds_bw() are also read without
task_rq_lock().  That performs plain reads of u64 dl_se->dl_bw (which can
tear on 32-bit systems), dl_se->flags, and the dl_server bitfield, which
shares an unsigned int word with dl_throttled, dl_yielded, and other fields
updated under rq->__lock.  Using READ_ONCE(p->policy) here (with paired
WRITE_ONCE()) and taking task_rq_lock() in dl_task_in_cpuset() would close
these KCSAN data races.

[Severity: Medium]
Can dl_cpu_last_of_task() skip the full cgroup and thread walks in the
common single-root-domain case?

Whenever any deadline task exists (dl_nr_bw_tasks > 0), every CPU offline
holds global cpus_write_lock() while cpuset_offline_moves_dl() walks all
descendants under top_cpuset under one rcu_read_lock(), and
dl_cpu_last_of_task() scans for_each_process_thread() under one
guard(rcu)().  Bulk offlines such as cpuhp_smt_disable() repeat both scans
for every offlined CPU.

Checking cpumask_empty(subpartitions_cpus) before the cpuset walk and
cpumask_subset(cpu_active_mask, span) before the thread walk would avoid
both scans when no subpartitions exist or all active CPUs belong to span.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797258819.gi=
t.mathieu.desnoyers@efficios.com?part=3D35
