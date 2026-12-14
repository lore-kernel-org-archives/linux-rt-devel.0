Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264508;
	b=i91INsMQTZIgXlIj0aA/qtQNmOD9hVJAsZUneu4moKy3zzI5BvUe7TbK4XnC5Y6NVmQj
	 bEWwl8vRfXxzQVH1OUhf13dv+ao6X0vEvxr1IiHEwqXCvkB2H+GO1NaCBJFrIFfHx6IaI
	 sClv2IH1CP4rqzoPOEnxZrec5ZsuKn4iCt/WzvfW5PjVsHYyUD7dXVQ6DWkwW0iiQcJuw
	 PB/QeO/d3uEM+AR2yKfC8CJdsO6l02LYf/Qlh7tgC5Jnme61ok0GgeIRUzymuru+fm5pp
	 eJVgJrFAeklS+VD9oTyIbiOrF0FuD6Ykf+mUg4L1bcJNJU5m4xLau9eEGb5ZSPFNA9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264508;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eMRTqoFYKXsQeSOM8sDlhN5OhB7H+p3PrQ5Tf0rSdXc=;
	b=xQvj6kRE7KfobSxAdQ4D1n9ujNZEr0Hy9GeJKberV19vpsZ/0muxOiLIQYryHPYpEr2/
	 nSKVkSSAPzMr6mKHom8EYDnqlIdKxZrThPf/nro1MoVMoV8D3bT7lvuAsTniV7mqg6YO9
	 ML3VTdjon61g3h0Vk0BghYomclgHf1r/BYwQsJ+3amHEVyiWMhZ6psKG2lcReWx4n+Abl
	 333UPhpPXbjST3sJ/APQvsvypA8na3ArNVr8ma12Ests3v/Ydq9UofvrnT0lyi9WllngX
	 fQT35vAPtyz+QDoN/7PyTI1U4MX6KJC4CKZqJjX6l1g7K2pyfLaAZSx2oaGkRDppwuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BM9KQoki;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD7C6606A32C;
	Mon, 14 Dec 2026 16:08:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BM9KQoki
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 038691F01564;
	Mon, 14 Dec 2026 16:08:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797264508;
	bh=eMRTqoFYKXsQeSOM8sDlhN5OhB7H+p3PrQ5Tf0rSdXc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BM9KQoki2A0Q1i2JOLR1hZc8R6ApewENP+T/Jx4DGJ2bbNdyESGAa8zRDOQSoMwvV
	 ebc6mgz3H4+OCzDO+A+CZ2L6hX68Uvvcpm8JM9fMzdD2ife7rQtoKIlFMcj1QUdgcP
	 oitYF1mo3xobDaW6a2qyYi7o8YsyxzZY9EL3Xguoxkvy6YOL5NimkNmcAv/lsGCRPE
	 z8iBxB2B2m5vzygx3hgY/3LRkgghINx8k+1BjsOhUJ0z9HHlUr9pDYB/vxG2Nubt5s
	 HtxY/uGO9Kgez+L8UyfEqJYwbHVm4S4cPpyu5wy6I82njiVuJFjWQei9kgDaeuZvGY
	 +xuDgE5KNiSMA==
Message-ID: <sashiko-outbox-268966@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 28/58] cgroup/cpuset: Reserve the bandwidth in the
 root domain a task moves to
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <dc3a0eee452b3fd2066e59173cfeffd93222c2c6.1797258820.git.mathieu.desnoyers@efficios.com>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <dc3a0eee452b3fd2066e59173cfeffd93222c2c6.1797258820.git.mathieu.desnoyers@efficios.com>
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
Date: Mon, 14 Dec 2026 16:08:27 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] cgroup/cpuset: reserve DL bandwidth on v2 no-op attach
- [Medium] sched: sched_setaffinity() misses attach wait for PI-boosted
  DL tasks
- [Medium] cgroup/cpuset: unconditional dl_task_bw_unreserve() walk
  defeats v2 fast path
- [Medium] sched/deadline: affine_move_task() skips migration to
  reserved root domain
- [Low] cgroup/cpuset: unlocked dl_bw read and zero-bw alloc in
  cpuset_can_attach()
- [Low] cgroup/cpuset: uncoalesced per-CPU dl_bw_alloc() causes O(C^2)
  updates
--

commit afc6fb12e0aba1b28d3ef45b7ed84ff54b8bf0d5
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

cgroup/cpuset: Reserve the bandwidth in the root domain a task moves to

This commit changes cpuset attach to pick an active destination CPU per
migrating deadline task in cpuset_can_attach(), reserve bandwidth per chosen
CPU in the destination root domain, and direct the task and its bandwidth
there during cpuset_attach_task().

> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
> index 32df5768fb344..2aa388b593f00 100644
> --- a/kernel/cgroup/cpuset.c
> +++ b/kernel/cgroup/cpuset.c

[ ... ]

> @@ -3116,61 +3106,87 @@ static int cpuset_can_attach_check(struct cpuset =
*cs, struct cpuset *oldcs,

[ ... ]

>  static int cpuset_reserve_dl_bw(void)
>  {
> -	struct cpuset *cs;
>  	int cpu, ret;
> =20
> -	llist_for_each_entry(cs, dst_cs_head.first, attach_node) {
> -		if (!cs->sum_migrate_dl_bw)
> -			continue;
> -
> -		cpu =3D cpumask_any_and(cpu_active_mask, cs->effective_cpus);
> -		if (unlikely(cpu >=3D nr_cpu_ids))
> -			return -EINVAL;
> +	for_each_cpu(cpu, dl_attach_cpus) {
> +		struct cpuset_dl_bw *b =3D per_cpu_ptr(&cpuset_dl_bw, cpu);
> =20
> -		ret =3D dl_bw_alloc(cpu, cs->sum_migrate_dl_bw);
> +		ret =3D dl_bw_alloc(cpu, b->sum);
>  		if (ret)
>  			return ret;
> -
> -		cs->dl_bw_cpu =3D cpu;
> +		b->reserved =3D true;
>  	}
>  	return 0;
>  }

[Severity: Low]
Can calling dl_bw_alloc() once per CPU in dl_attach_cpus cause O(C^2)
root-domain updates when many deadline tasks move into the same root domain?

When migrating a multi-threaded SCHED_DEADLINE process where each thread has
a distinct user_cpus_ptr affinity within a large root domain,
dl_task_bw_reserve_cpu() returns a different CPU for each thread even though
they map to the same root_domain.  Each dl_bw_alloc() call (and each
dl_bw_free() in cpuset_free_dl_bw() on rollback or unmoved tasks) takes
dl_b->lock with IRQs disabled and runs __dl_update(), which iterates over a=
ll
active CPUs in rd->span to update rq->dl.extra_bw.

Coalescing per-CPU sums that belong to the same root_domain before calling
dl_bw_alloc() and dl_bw_free() would preserve the previous O(C) scaling.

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
Is reading task->dl.dl_bw here without task_rq_lock() or READ_ONCE() a data
race with __dl_clear_params()?

dl_task_bw_reserve_cpu() releases task_rq_lock() before returning.  Another
CPU can then zero task->dl.dl_bw via WRITE_ONCE(dl_se->dl_bw, 0) in
__dl_clear_params() (for example from inactive_task_timer() or an exiting
task in task_non_contending()), causing a KCSAN data race.

If task->dl.dl_bw drops to 0 in that window, cpu is still set in
dl_attach_cpus with b->sum =3D=3D 0, and cpuset_reserve_dl_bw() no longer s=
kips
zero sums, so it still invokes dl_bw_alloc(cpu, 0).  Returning the locked
dl_bw snapshot from dl_task_bw_reserve_cpu() and skipping zero sums avoids
both issues.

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

[Severity: Medium]
Can cpuset_can_attach() spuriously fail with -EBUSY on this cgroup v2 no-op
attach path?

Because cpuset_can_attach() now picks a reservation CPU from
cpuset_attach_cpus() intersected with task->user_cpus_ptr,
dl_task_bw_reserve_cpu() can return a CPU in another root domain even when
oldcs->effective_cpus equals cs->effective_cpus (for example after an arm64
32-bit execve() shrinks task_cpu_possible_mask() or after sched_setaffinity=
()
with admission control disabled).  cpuset_can_attach() then calls
cpuset_reserve_dl_bw() unconditionally.

If that root domain lacks spare capacity, the attach fails with -EBUSY even
though cpuset_attach() skips cpuset_attach_task(), changes no CPU masks, and
moves no bandwidth.  Skipping cpuset_reserve_dl_bw() when
cpuset_v2() && !attach_ctx.cpus_updated && !attach_ctx.mems_updated would
align cpuset_can_attach() with cpuset_attach().

> +		cgroup_taskset_for_each(task, css, tset)
> +			dl_task_bw_unreserve(task);
>  		goto out;
>  	}

[Severity: Medium]
Does this unconditional taskset walk defeat the cgroup v2 fast-path
optimization in cpuset_attach()?

This branch exists to skip iterating tset when effective CPUs and mems are
unchanged.  Walking every task with an out-of-line dl_task_bw_unreserve()
call touches task->dl.dl_bw_resv_cpu for every non-deadline task while
cgroup_update_dfl_csses() holds the global cgroup_threadgroup_rwsem write
lock during +cpuset enablement, stalling system-wide forks and exits.  The
same unconditional walk is also added to cpuset_can_attach() error rollback
and cpuset_cancel_attach() after cpuset_free_dl_bw() clears dl_attach_cpus.

Since cpuset_can_attach() sets a bit in dl_attach_cpus whenever
dl_task_bw_reserve_cpu() returns a CPU >=3D 0, gating these unreserve loops=
 on
!cpumask_empty(dl_attach_cpus) before cpuset_free_dl_bw() preserves the fast
path when no deadline tasks reserved bandwidth.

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
Can affine_move_task() leave a runnable deadline task executing in a
different root domain than ctx->dl_bw_cpu after set_cpus_allowed_dl() moves
its bandwidth?

affine_move_task() returns immediately without migrating p to dest_cpu
whenever task_cpu(p) is already in p->cpus_mask, regardless of whether
task_cpu(p) is in ctx->dl_bw_cpu's root domain:

CPU0 (cpuset attach)               CPU1 (task T, 32-bit execve)
cpuset_can_attach()
  reserves T on CPU 2 (RD_hk)
  unlocks cpuset_mutex
cgroup_migrate_execute()
  css_set_move_task(T -> top_cs)
                                   force_compatible_cpus_allowed_ptr(T)
                                     cpuset_cpus_allowed(T) -> {0, 2, 3}
                                     set_cpus_allowed_ptr(T, {0, 2, 3})
                                       migrates T to isolated CPU 0 (RD_iso)
cpuset_attach_task(T)
  set_cpus_allowed_bw_reserved(T, {0, 2, 3}, 2)
    set_cpus_allowed_dl()
      moves T's bw to RD_hk (CPU 2)
    affine_move_task()
      CPU 0 is in p->cpus_mask    <-- skips migration to CPU 2

T then continues running in RD_iso while its bandwidth is accounted in RD_h=
k,
so RD_iso can over-admit deadline tasks and RD_hk can reject valid ones with
-EBUSY until T later migrates or a sched-domain rebuild occurs.

[ ... ]

> diff --git a/kernel/sched/syscalls.c b/kernel/sched/syscalls.c
> index 113eaf3e9f798..5ae59c4813472 100644
> --- a/kernel/sched/syscalls.c
> +++ b/kernel/sched/syscalls.c
> @@ -1392,6 +1392,10 @@ long sched_setaffinity(pid_t pid, const struct cpu=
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
Does sched_setaffinity() miss waiting for an in-progress cpuset attach when
@p is a PI-boosted non-deadline task carrying departed deadline bandwidth?

cpuset_can_attach() and __dl_task_bw_move_cpu() reserve and move bandwidth
for any task with dl_task(p) and p->dl.dl_bw > 0, which includes a
SCHED_NORMAL task that left SCHED_DEADLINE and was PI-boosted back into
dl_sched_class before its 0-lag timer expired.  However, sched_setaffinity()
gates cpuset_lock_no_attach() on dl_policy(READ_ONCE(p->policy)), and the
SCA_DL_NOWAIT recheck in __set_cpus_allowed_ptr_locked() checks
task_has_dl_policy(p).

CPU0 (cpuset attach)               CPU1 (sched_setaffinity)
cpuset_can_attach()
  dl_task(T) is true
  reserves T on CPU 0 (RD_hk)
  unlocks cpuset_mutex
cgroup_migrate_execute()
  css_set_move_task(T -> top_cs)
                                   sched_setaffinity(T, {0, 1})
                                     dl_policy(T) is false -> no wait
                                     SCA_DL_NOWAIT sees !task_has_dl_policy
                                     migrates T to CPU 1 (RD_iso)
cpuset_attach_task(T)
  set_cpus_allowed_bw_reserved(T, ..., 0)
    set_cpus_allowed_dl()
      moves T's bw to RD_hk (CPU 0)
    affine_move_task()
      CPU 1 is in p->cpus_mask    <-- T stays in RD_iso

T then runs in RD_iso while its bandwidth is accounted in RD_hk (or if
sched_setaffinity() set {1}, CPU 0 is excluded from new_mask and the
bandwidth stays in the old root domain).  Gating the attach wait and
SCA_DL_NOWAIT check on dl_task(p) would close this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797258819.gi=
t.mathieu.desnoyers@efficios.com?part=3D28
