Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011912;
	b=3QXqDTptl/XaADE6LDmZM2yFHze8FAf1hjBlsA1tZvejAvgOh9bxflPgapwS/HVUlTwJ
	 GhyChdML9C1Ey9cqgrSpD9TZAFOLOmVbNAjoUDCGjJYeL+x5caUJ5jYvJXz+5jg4OyI5p
	 8CDF8T/8ahCFdF7UTVJdf1/QHh5J91hrAfXo50DmSOfO+th+LPMFlK0IZjh2KKrX+UkzF
	 18exZqq3aVG9sgD4Cg2Wi8ATc1TW/Zm87rfXYsjMTh7DXkHqKOmIdz/XGv9XetBDAZBfJ
	 CCooM0ARDCHmee7I1ypnklJa3vJHW7n1c/wiUg16cjSW9kFPp9VZKOfzpTgZOr1gMPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011912;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/uCDT+2b0+M6uPkfrSVEwswu6ZftECGkitWGyzb4YTk=;
	b=0VbZ8wQ+34C1ygeEuvp0wweVUHJeve4ZGYPRYo8DG1Fb31DAPFGRcZnQE5bC23RlcVIC
	 jOv3BYmlXJ/8oo1f3vT41Ubtxadyo13cKpa2cqlorh5VYbXrEznx9dQeaeRm3jmTg0CAb
	 rXnjOMgAt1U/Vf9AmTG+BspeWcjBbTN9eeIzHYHf9bh2XQsAkrzQTggKv3y1e4VxvbdAV
	 10VxpWXw6cnsL5gHHmlV7lJef5AvNJ+g2W1jn8ZXsZ7Tzf6qDxlrsh8uW7Mc6uMQSGC+M
	 Fkz/Yp+MPJHcibW7p6f4q84cQQxsbVsn1lfRKgsuQSY0lXQLw/pbyz+/fTnrEdFI6qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=khSMEvYq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 057E1606A31A;
	Fri, 11 Dec 2026 17:58:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=khSMEvYq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 898201F01563;
	Fri, 11 Dec 2026 17:58:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797011911;
	bh=/uCDT+2b0+M6uPkfrSVEwswu6ZftECGkitWGyzb4YTk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=khSMEvYq9+8oG1IbWoW2/8sIqsxQ13T6VoRdDMaf2swD7i8Tq3OhNjCOJP3x1rSLu
	 e+88vkaIG2a/sqw2iB0oduats6Id63qoSC8UPHk3m2a/Rn7TLC3DjauAR5FvTbgmk/
	 SZmYIJXxIbx4JQG6GecVDawiCGwZ7uRDqh+0cH6YESEQVhAgNfq9oNwcBT2dByUWWR
	 Rv97wKxfIWjqqfdUD/Ss9i2XiV5NMDzxYOArUHtjfo8kBpZVQWyamn+vt00Mfnxzaj
	 q9TUuaF4AyeVb68XW4kQMYulK2FhwusMtTThx9LGbJepkkgmapus8YZds4WB0QF60P
	 7Ug+pLP2Ycdcg==
Message-ID: <sashiko-outbox-264188@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 35/58] sched/deadline: Refuse an offline that moves
 a task to another root domain
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <3e61301cfa26057da51655e417bf455bc09f4bb0.1797008330.git.mathieu.desnoyers@efficios.com>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com>
 <3e61301cfa26057da51655e417bf455bc09f4bb0.1797008330.git.mathieu.desnoyers@efficios.com>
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
Date: Fri, 11 Dec 2026 17:58:31 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] sched/deadline: unlocked sched_dl_entity bitfield read in
  dl_task_in_cpuset()
- [Medium] sched/deadline: unnecessary full task and cgroup walks on CPU
  offline
- [Medium] sched/deadline: cgroup tree walk under raw pi_lock in
  dl_task_leaves_span()
- [Low] cgroup/cpuset: data race on top_cpuset.cpus_allowed with
  cpuset_bind()
--

commit 193c7fc150bae6bb70682b9330684626c85dc1b3
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

sched/deadline: Refuse an offline that moves a task to another root domain

This commit adds checks to dl_bw_deactivate() to reject a CPU offline with
-EBUSY when it would move a SCHED_DEADLINE task into another root domain,
either because the CPU is the task's last CPU in its current root domain or
because offlining it invalidates a cpuset partition.

> diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
> index 3c6f26532a521..6493a6b52ed70 100644
> --- a/kernel/sched/deadline.c
> +++ b/kernel/sched/deadline.c
> @@ -5432,9 +5432,94 @@ static int dl_bw_manage(enum dl_bw_request req, in=
t cpu, u64 dl_bw)
[ ... ]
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
Is it safe to hold p->pi_lock with interrupts disabled across
cpuset_cpus_allowed_without()?

When a valid cgroup v2 partition loses its last active CPU,
cpuset_cpus_allowed_without() calls partition_child_lost() and then
partition_populated_offline(), running an unbounded
cpuset_for_each_descendant_pre() walk twice, followed by
effective_cpus_below().

Holding raw_spinlock_irqsave(&p->pi_lock) across these walks keeps hardware
interrupts disabled (even on PREEMPT_RT) and stalls concurrent wakeups or PI
boosting on p, repeating for every matching deadline task in the partition
when the fallback CPUs stay inside span.  Since cpu_hotplug_lock and
rcu_read_lock() already protect the cpuset hierarchy, p->pi_lock could be
dropped around the cgroup walk and only held for p->cpus_mask,
dl_task_bw_span(p), and tsk->user_cpus_ptr.

[Severity: Low]
Can cpuset_cpus_allowed_without() race with cpuset_bind() on
top_cpuset.cpus_allowed?

CPU0                              CPU1
_cpu_down()
  cpus_write_lock()
  ...
  dl_task_leaves_span()
    cpuset_cpus_allowed_without()
                                  rebind_subsystems()
                                    cpuset_bind()
                                      mutex_lock(&cpuset_mutex)
                                      spin_lock_irq(&callback_lock)
                                      cpumask_copy(top_cpuset.cpus_allowed,
                                                   ...)
      cpumask_subset(
        top_cpuset.cpus_allowed,
        possible)  <-- data race

On arm64 systems with asymmetric 32-bit EL0 and CONFIG_CPUSETS_V1, offlining
the last active 32-bit CPU while a 32-bit SCHED_DEADLINE task is in
top_cpuset reads top_cpuset.cpus_allowed without cpuset_mutex or
callback_lock, while a concurrent cgroup v1 cpuset mount or unmount updates
it in cpuset_bind() without cpus_read_lock().

This causes a KCSAN data race even though the offline decision itself is
unaffected.  Taking cpus_read_lock() in cpuset_bind() would serialize it wi=
th
CPU offline.

[ ... ]

> +static bool dl_cpu_last_of_task(int cpu)
> +{
> +	const struct cpumask *span;
> +	struct task_struct *g, *p;
> +
> +	if (cpuhp_tasks_frozen || !dl_bandwidth_enabled())
> +		return false;
> +	/* No task holds a bandwidth: do not walk the task list. */
> +	if (!atomic_read(&dl_nr_bw_tasks))
> +		return false;
> +	if (cpuset_offline_moves_dl(cpu))
> +		return true;

[Severity: Medium]
Does cpuset_offline_moves_dl() introduce a data race on struct
sched_dl_entity bitfields and deadline parameters in dl_task_in_cpuset()?

CPU0                              CPU1
dl_cpu_last_of_task()
  cpuset_offline_moves_dl()
    dl_task_in_cpuset()
      dl_task_holds_bw(task)
                                  rq_lock(rq)
                                  update_curr_dl_se()
                                    dl_se->dl_throttled =3D 1;
        dl_se->dl_server  <-- data race on shared bitfield word

dl_task_in_cpuset() reads task->policy and calls dl_task_holds_bw(task)
without holding task->pi_lock or task_rq(task)->__lock.  In struct
sched_dl_entity, dl_server shares the same unsigned int bitfield word as
dl_throttled, dl_yielded, dl_non_contending, dl_overrun, and dl_bw_oncpu,
which are continuously modified under rq->__lock.

Unlocked reads of task->policy, u64 dl_se->dl_bw (which can tear on 32-bit),
and dl_se->flags also race with concurrent __setparam_dl() or
__dl_clear_params(), which can produce a spurious -EBUSY or miss a deadline
task in an invalidated partition.  Taking task_rq_lock() around the check in
dl_task_in_cpuset() would close both races.

[ ... ]

> +	guard(rcu)();
> +	span =3D rcu_dereference_root_domain(cpu_rq(cpu)->rd)->span;
> +	for_each_process_thread(g, p) {
> +		if (task_has_dl_policy(p) && dl_task_leaves_span(p, cpu, span))
> +			return true;
> +	}
> +	return false;
> +}

[Severity: Medium]
Can dl_cpu_last_of_task() skip the cgroup and full thread-list walks on
standard single-root-domain systems?

Whenever any SCHED_DEADLINE task exists globally, every CPU offline now runs
cpuset_offline_moves_dl() over the entire cgroup v2 cpuset hierarchy (even
when subpartitions_cpus is empty) and walks every thread in the system under
a single rcu_read_lock() (even when cpumask_subset(cpu_active_mask, span)
holds, where a task cannot leave span).

Both walks run while _cpu_down() holds global cpus_write_lock() and without
cond_resched() inside the RCU read section (disabling preemption on
!CONFIG_PREEMPT_RCU), turning multi-CPU offline paths such as
cpuhp_smt_disable() and smp_shutdown_nonboot_cpus() into O(M * (C + T)) wor=
k.
Returning early when cpumask_empty(subpartitions_cpus) before the cpuset wa=
lk
and when cpumask_subset(cpu_active_mask, span) before the thread walk would
keep the single-root-domain case O(1).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797008330.gi=
t.mathieu.desnoyers@efficios.com?part=3D35
