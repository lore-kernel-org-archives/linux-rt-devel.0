Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011534;
	b=cBT/Z400RRRyZfYUlI2ZUDrOfqVeeiXPYua7XMwV6lbUkusfvQRV7baB/B78lUF4t8kG
	 6Nlf4t17PMK/ZdAXnWTNICk7ayGWf0X81bm8s7j1MrMwj6xngO4/tXrnizlzrWluEquLC
	 2JH5x6jy/Q1jD91GmHsZV2cQ6ol+VWVL0wgXfi3xdy0MLMc+6KLbyNQkhvT02bCnRgdTT
	 oyotdlPKtp5TCzsSCpXKWyz2/IyXiD6Ve2Q3cF8XRvR9f5iHtUBzc9z72mN2bhgT531P7
	 YCUAjurtJ+818ulaPnJ/mQQqwlH1/IuFw3hk1ogNd+bL0KQI0HmgFyQWgbXs7P5jvqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011534;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=p8zDGmH2VJov00qbmBEWUSEk2QFkNut1rAFxeW5dC0Y=;
	b=4ULsqW7SENRJGZve+ffbh7ugRIEfFFmkcBGtrojs1DLiffN57kqT6HL5C6AIc0wE4ZdU
	 yXfP9yN0W0sOZiLSVMwTg3Z0MdHA7uMkqciLfwtOd8zEUQ50ibn+ayZ6+VYT6b+jVPDAZ
	 oqqAMC9om/XJk8hoWrRA1Qcl4KmMM7jgzIPVSoKwfPcMRV9nXM34FVAHtDBMtOcQku6kO
	 tpD+JZZsIzqxttH5jxb7W/bwG5ga5Yyisz4aWwydJh8k3aAh9h2S8PFevRDL7LEVWdyxC
	 NGq8mEHA6xrkZbYl9tib/S0LHFZ904/gRl70m5K6ojdcYJ1w0oPU3rDGVEwkFK08XBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TwvLDj65;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 936A2606A690;
	Fri, 11 Dec 2026 17:52:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TwvLDj65
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6A881F01565;
	Fri, 11 Dec 2026 17:52:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797011534;
	bh=p8zDGmH2VJov00qbmBEWUSEk2QFkNut1rAFxeW5dC0Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TwvLDj65AIda2oYL8C4R80ri0THG3HoLoMRCt7g2Kmp6XOATHpgs7kAQxqSqavha/
	 aHhdZhVTWNKDcgG4O+hApVdv0qX9rkT5+WdZ4CQjLneR5fLQtvSn7PM10VuCUY9Z8m
	 ZIAg3iPcW1/xSIkofthhxNqmcNqIDlXN7GKMgae1b86Uezt/kemgcjqFjCc/9GVVQn
	 bYdMJcRxaZKLQ3QNrGAghG1nPUiFDys0XnsO0phHnwLczf51J2KqZwdap8+cOSzHO9
	 /An42TUNfrMTZ7BxG/6vrIIMJOzCjRxI+DBhDr5uhPiyJVAssfz3wYC3X/n52CQEvQ
	 MTDgQEJskgdFg==
Message-ID: <sashiko-outbox-264175@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 28/58] cgroup/cpuset: Reserve the bandwidth in the
 root domain a task moves to
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <9e26024fba22db761acd8f6bfe8167b0abbfaa4e.1797008330.git.mathieu.desnoyers@efficios.com>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com>
 <9e26024fba22db761acd8f6bfe8167b0abbfaa4e.1797008330.git.mathieu.desnoyers@efficios.com>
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
Date: Fri, 11 Dec 2026 17:52:13 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] cgroup/cpuset: unconditional dl_task_bw_unreserve() walk
  defeats v2 fast path
- [Medium] sched/deadline: affine_move_task() skips migration to
  reserved root domain
- [Medium] sched/deadline: PI-boosted tasks with dl_bw bypass
  root-domain pinning
- [Medium] sched: sched_setaffinity() misses cpuset attach wait for
  PI-boosted DL tasks
- [Low] cpuset: unlocked dl_bw read and zero-bw alloc in
  cpuset_can_attach()
--

commit 7e9a34bbd8fd4a28995cb318ffb55be12352e22c
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

cgroup/cpuset: Reserve the bandwidth in the root domain a task moves to

This commit changes cpuset attach to choose and reserve a per-task
destination CPU for each migrating deadline task's bandwidth, rather
than reserving per destination cpuset, and passes that CPU to
set_cpus_allowed_bw_reserved() so the task and its bandwidth move to
that root domain together.

> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
> index 32df5768fb344..2aa388b593f00 100644
> --- a/kernel/cgroup/cpuset.c
> +++ b/kernel/cgroup/cpuset.c

[ ... ]

> @@ -3246,16 +3262,20 @@ static int cpuset_can_attach(struct cgroup_taskse=
t *tset)
>  				goto out_unlock;
>  		}
> =20
> -		if (dl_task(task)) {
> -			/*
> -			 * Count all migrating DL tasks, so that
> -			 * clear_attach_data() clears the deadline data of
> -			 * this cpuset. Only tasks that need a root-domain
> -			 * bandwidth move contribute to sum_migrate_dl_bw.
> -			 */
> -			cs->nr_migrate_dl_tasks++;
> -			if (dl_task_needs_bw_move(task, cs->effective_cpus))
> -				cs->sum_migrate_dl_bw +=3D task->dl.dl_bw;
> +		if (!dl_task(task))
> +			continue;
> +		/*
> +		 * Sum the bandwidth of the deadline tasks that move to another
> +		 * root domain, per CPU that the move records. That CPU depends
> +		 * on the CPUs the task gets. A cpuset can span more than one
> +		 * root domain, and the affinity of a task can keep it in any
> +		 * of them.
> +		 */
> +		cpuset_attach_cpus(cs, task, cpus_attach);
> +		cpu =3D dl_task_bw_reserve_cpu(task, cpus_attach);
> +		if (cpu >=3D 0) {
> +			per_cpu_ptr(&cpuset_dl_bw, cpu)->sum +=3D task->dl.dl_bw;
> +			cpumask_set_cpu(cpu, dl_attach_cpus);
>  		}
>  	}

[Severity: Low]
Can reading task->dl.dl_bw here without task_rq_lock() or READ_ONCE() race
with __dl_clear_params() and trigger a spurious -EBUSY?

dl_task_bw_reserve_cpu() drops task_rq_lock() before returning, so
__dl_clear_params() (for example from inactive_task_timer() or an exiting
task) can concurrently execute WRITE_ONCE(dl_se->dl_bw, 0).  Besides the
KCSAN data race, if task->dl.dl_bw drops to 0 before this read, cpu is still
added to dl_attach_cpus with sum =3D=3D 0.  Because cpuset_reserve_dl_bw() =
no
longer skips zero sums, it calls dl_bw_alloc(cpu, 0), which fails with
-EBUSY if the destination root domain is already overcommitted.

Returning the locked dl_bw snapshot from dl_task_bw_reserve_cpu() (or
reading it with READ_ONCE() and skipping zero sums) would avoid both.

[ ... ]

> @@ -3291,51 +3313,58 @@ static int cpuset_can_attach(struct cgroup_taskse=
t *tset)
>  static void cpuset_attach_task(struct cpuset *cs, struct task_struct *ta=
sk)
>  {
> -	bool reserved =3D false;
> +	struct cpuset_dl_bw *b =3D NULL;
>  	struct mm_struct *mm;
> +	int cpu =3D -1;
> =20
>  	lockdep_assert_cpuset_lock_held();
> =20
> -	if (cs !=3D &top_cpuset)
> -		guarantee_active_cpus(task, cpus_attach);
> -	else
> -		cpumask_andnot(cpus_attach, task_cpu_possible_mask(task),
> -			       subpartitions_cpus);
> +	cpuset_attach_cpus(cs, task, cpus_attach);
>  	/*
> -	 * cpuset_can_attach() counted the deadline tasks that need a
> -	 * bandwidth move, and cpuset_reserve_dl_bw() made room for them.
> -	 * Run the same test here. Flag the move of such a task, so that
> -	 * its bandwidth moves with it.
> +	 * For each deadline task whose bandwidth changes root domain,
> +	 * cpuset_can_attach() made room on a CPU, and saved that CPU in
> +	 * dl_bw_resv_cpu. Flag the move with that CPU, so that the
> +	 * bandwidth goes there. Do not choose again: the choice prefers the
> +	 * CPU the task is on, which may have changed since.
> +	 *
> +	 * A task with no CPU saved needs no move, or was not a deadline
> +	 * task in cpuset_can_attach(). Its move is not flagged, so that it
> +	 * cannot use the room made for another task. Its bandwidth stays
> +	 * where it is counted.
>  	 */
> -	if (dl_task(task) && dl_task_needs_bw_move(task, cs->effective_cpus))
> -		reserved =3D true;
> +	cpu =3D dl_task_bw_reserved_cpu(task);
> +	if (cpu >=3D 0)
> +		b =3D per_cpu_ptr(&cpuset_dl_bw, cpu);
>  	/*
>  	 * can_attach beforehand should guarantee that this doesn't
>  	 * fail.  TODO: have a better way to handle failure here
>  	 */
> -	if (reserved) {
> +	if (b) {
>  		u64 moved;
> =20
>  		/* @task may have left SCHED_DEADLINE: count only what moved. */
>  		WARN_ON_ONCE(set_cpus_allowed_bw_reserved(task, cpus_attach,
> -							  &moved));
> -		cs->sum_moved_dl_bw +=3D moved;
> +							  cpu, &moved));
> +		b->moved +=3D moved;
> +		/*
> +		 * set_cpus_allowed_dl() cleared dl_bw_resv_cpu, unless the task
> +		 * left SCHED_DEADLINE. Clear it then too.
> +		 */
> +		dl_task_bw_unreserve(task);
>  	} else {
>  		WARN_ON_ONCE(set_cpus_allowed_ptr(task, cpus_attach));
>  	}

[Severity: Medium]
Does this else branch allow a PI-boosted task carrying deadline bandwidth to
be migrated across root domains without admission control?

cpuset_can_attach() and __dl_task_bw_move_cpu() check dl_task(p) and
p->dl.dl_bw, so a task that left SCHED_DEADLINE for SCHED_NORMAL while still
PI-boosted (or boosted back before its 0-lag timer fires) is treated as a
deadline task.  When its counted root domain intersects the destination
mask, __dl_task_bw_move_cpu() returns -1 and cpuset_attach_task() takes the
else branch without SCA_DL_BW_RESERVED.

In __set_cpus_allowed_ptr_locked(), dest_cpu and p->wake_cpu are then
unconstrained, so cpumask_any_and_distribute() can pick a CPU in another
root domain (such as an isolated CPU under isolcpus=3Ddomain).  Later commit
"sched/deadline: Keep a task in the root domain that counts its bandwidth"
adds a dl_task_bw_span() fallback, but dl_task_bw_rd() checks
!task_has_dl_policy(p) and still returns NULL for these PI-boosted tasks.
When commit "sched/deadline: Move a task's bandwidth to the root domain it
runs in" then moves the task's bandwidth in migrate_task_rq_dl(), it can
overcommit the destination root domain.

Checking !dl_task(p) instead of !task_has_dl_policy(p) in dl_task_bw_rd()
would keep these tasks pinned to their counted root domain.

[ ... ]

> @@ -3409,6 +3438,16 @@ static void cpuset_attach(struct cgroup_taskset *t=
set)
>  	if (cpuset_v2() && !attach_ctx.cpus_updated && !attach_ctx.mems_updated=
) {
>  		llist_for_each_entry(cs, dst_cs_head.first, attach_node)
>  			cs->old_mems_allowed =3D attach_ctx.nodemask_to;
> +		/*
> +		 * No mask changes, so no bandwidth moves. Forget the CPU that
> +		 * cpuset_can_attach() saved with a deadline task, as
> +		 * cpuset_attach_task() does. A later cpuset_can_attach()
> +		 * saves a CPU only for the deadline tasks it sees. A task it
> +		 * did not see could then keep a stale CPU, and take the room
> +		 * made for another task.
> +		 */
> +		cgroup_taskset_for_each(task, css, tset)
> +			dl_task_bw_unreserve(task);
>  		goto out;
>  	}

[Severity: Medium]
Does this unconditional taskset walk defeat the cgroup v2 fast path in
cpuset_attach()?

This fast path was meant to avoid iterating over tset when neither effective
CPUs nor mems change, such as when enabling cpuset in cgroup.subtree_control
while cgroup_update_dfl_csses() holds the global cgroup_threadgroup_rwsem
write lock.  Calling dl_task_bw_unreserve() for every task reintroduces an
O(N) walk and cold task->dl.dl_bw_resv_cpu loads even when no deadline task
had bandwidth reserved.

cpuset_can_attach()'s error path and cpuset_cancel_attach() also walk the
entire taskset unconditionally after cpuset_free_dl_bw() has cleared
dl_attach_cpus.  Gating these loops on !cpumask_empty(dl_attach_cpus) before
calling cpuset_free_dl_bw() would preserve the fast path.

[ ... ]

> diff --git a/kernel/sched/core.c b/kernel/sched/core.c
> index bcbfdefb5e1f2..387234aea6042 100644
> --- a/kernel/sched/core.c
> +++ b/kernel/sched/core.c
> @@ -3264,6 +3264,23 @@ static int __set_cpus_allowed_ptr_locked(struct ta=
sk_struct *p,
>  		goto out;
>  	}
> =20
> +	/*
> +	 * The caller made room for the deadline bandwidth of @p in the root
> +	 * domain of ctx->dl_bw_cpu. The new mask can span more than one root
> +	 * domain: keep @p in that one. Also make dest_cpu the wakeup CPU of a
> +	 * sleeping @p. Else select_fallback_rq() could pick a CPU of another
> +	 * root domain.
> +	 */
> +	if ((ctx->flags & SCA_DL_BW_RESERVED) &&
> +	    cpumask_test_cpu(ctx->dl_bw_cpu, cpu_valid_mask) &&
> +	    cpumask_test_cpu(ctx->dl_bw_cpu, ctx->new_mask)) {
> +		if (!cpumask_test_cpu(dest_cpu,
> +			rcu_dereference_root_domain(cpu_rq(ctx->dl_bw_cpu)->rd)->span))
> +			dest_cpu =3D ctx->dl_bw_cpu;
> +		if (!task_on_rq_queued(p))
> +			p->wake_cpu =3D dest_cpu;
> +	}
> +
>  	do_set_cpus_allowed(p, ctx);
> =20
>  	return affine_move_task(rq, p, rf, dest_cpu, ctx->flags);

[Severity: Medium]
Can affine_move_task() skip migrating the task to ctx->dl_bw_cpu's root
domain even after set_cpus_allowed_dl() moves its bandwidth there?

__set_cpus_allowed_ptr_locked() constrains dest_cpu to ctx->dl_bw_cpu's root
domain and set_cpus_allowed_dl() moves p's bandwidth accounting there, but
affine_move_task() returns early without migrating p whenever
cpumask_test_cpu(task_cpu(p), &p->cpus_mask) is true.  If task_cpu(p) is in
a different root domain that is also part of the destination cpuset, p keeps
running there while its bandwidth is accounted in ctx->dl_bw_cpu's root
domain:

CPU0 (cgroup attach)              CPU1 (task T, arm64 32-bit execve)
cpuset_can_attach()
  reserves T's bw on hk CPU 2
  unlocks cpuset_mutex
cgroup_migrate_execute()
  css_set_move_task()
                                  force_compatible_cpus_allowed_ptr(T)
                                    cpuset_cpus_allowed() -> {0, 2, 3}
                                    migrates T to isolated CPU 0
cpuset_attach_task()
  set_cpus_allowed_bw_reserved(T, ..., cpu=3D2)
    set_cpus_allowed_dl()
      moves bw to hk CPU 2
    affine_move_task()
      CPU 0 in T->cpus_mask       <-- skips migration to CPU 2

T then continues running on the isolated root domain while its bandwidth is
counted in the housekeeping root domain, allowing the isolated domain to
over-admit deadline tasks and the housekeeping domain to reject tasks with
-EBUSY.  Later commits "sched/deadline: Move a task's bandwidth to the root
domain it runs in" and "sched/deadline: Keep a task in the root domain that
counts its bandwidth" do not fix this for a running task because
affine_move_task() never invokes migrate_task_rq_dl().

[ ... ]

> diff --git a/kernel/sched/syscalls.c b/kernel/sched/syscalls.c
> index b0f1ad25ae3dc..00d7c0b1ec70a 100644
> --- a/kernel/sched/syscalls.c
> +++ b/kernel/sched/syscalls.c
> @@ -1384,6 +1384,10 @@ long sched_setaffinity(pid_t pid, const struct cpu=
mask *in_mask)
>  	 * of a deadline task, as a policy change does. The wait is for any
>  	 * attach, not only one of @p, so a fatal signal ends it.
>  	 *
> +	 * cpuset_can_attach() picks the CPU of the reservation within the
> +	 * affinity of the task, and cpuset_attach_task() moves the bandwidth
> +	 * there. So the affinity must not change in between.
> +	 *
>  	 * Also keep a rebuild of the root domains out, as an admission does.
>  	 * dl_task_check_affinity() reads the span of a root domain, which a
>  	 * rebuild changes one CPU at a time. cpuset_mutex keeps a rebuild

[Severity: Medium]
Can sched_setaffinity() race with a cpuset attach for a PI-boosted task that
still carries deadline bandwidth?

cpuset_can_attach() reserves bandwidth for any task with dl_task(task) and
task->dl.dl_bw > 0, which includes a SCHED_NORMAL task that left
SCHED_DEADLINE while PI-boosted (or was boosted back before 0-lag).
However, sched_setaffinity() and the SCA_DL_NOWAIT check in
__set_cpus_allowed_ptr_locked() gate cpuset_lock_no_attach() on
task_has_dl_policy(p), so sched_setaffinity() does not wait for the attach:

CPU0 (cgroup attach)              CPU1 (sched_setaffinity on T)
cpuset_can_attach()
  reserves T's bw on hk CPU 0
  unlocks cpuset_mutex
cgroup_migrate_execute()
  css_set_move_task()
                                  task_has_dl_policy(T) is false
                                  skips cpuset_lock_no_attach()
                                  migrates T to isolated CPU 1
                                  user_cpus_ptr =3D {0, 1}
cpuset_attach_task()
  set_cpus_allowed_bw_reserved(T, ..., cpu=3D0)
    set_cpus_allowed_dl()
      moves bw to hk CPU 0
    affine_move_task()
      CPU 1 in {0, 1}             <-- skips migration to CPU 0

T stays running in dl_sched_class on the isolated root domain while its
bandwidth is accounted in the housekeeping root domain, leaving the isolated
domain under-accounted and the housekeeping domain holding unused bandwidth.
Gating the wait in sched_setaffinity() and the SCA_DL_NOWAIT check on
dl_task(p) (or task_has_dl_policy(p) || (dl_task(p) &&
READ_ONCE(p->dl.dl_bw))) would close this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797008330.gi=
t.mathieu.desnoyers@efficios.com?part=3D28
