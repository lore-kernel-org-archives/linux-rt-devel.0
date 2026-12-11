Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011626;
	b=mYjSPbFgaGUlAQeZ03bPcKHAYEwVw42PGaCJ2+3C5E5IBFCERvKsbBclSzNE2oAPZimD
	 0OEc6Q36B30bB+ieZIW73DbXAB8m7lAPZCezrpIrZtWLopbWwT9I3iGVXAPVclKAbWPVV
	 sPNqFAP8e2H3naEILfDg7ekT1XA46Jh0vasEj1z26K4FWQ6B8ZrMn8Byu4TDoOi/WK5Vv
	 6q8dh8nE3WEM3yJr18s1fuUuV11UIlEqAXeBliLlmXspLCoC65SXIHVvLHc6dE63I299r
	 p0gYWhUG7VKDtdv4vWJd7BXe6xHQUqibb85PRalK0rSvtyOVj+3SLTQlP4HiBS0szRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011626;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wfapbPdRuQN/bc/cgKHhMkeo0vaLAnX+a8HSTIjpC/w=;
	b=l/DLG1TitEBCP5YTHnxxJpW9J3CS94EGkitXXVEJRDCalW9FoQk+FRxNTFGAdxOEtkwD
	 y1JHsTZkUGzlZ9UM7BqRd7r9e5dAAdHOmdNoD76JRMI4GX+SMO++ff0EVpj37kG9EMN49
	 gDCNbnhlMoSHdoTSsd4SnL0LrbhxYKCBfrn59vDf61POpgj5ZuWIjnKfSmtQgvMpt3iir
	 H+tK1oJRSHw/ogLpFgg47flhyX1Xg0g3g5COY2G6760P6MGZP2lXHvTr8SAMeChOEh7rE
	 G5NVdVsFbGAdD6a6bSo4Y0fifkfxywANQZ97/CkYUGuQcNqjPLPEtsi9yqji+ZZxcYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zg4dHBJZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD279606A336;
	Fri, 11 Dec 2026 17:53:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zg4dHBJZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C4C71F01564;
	Fri, 11 Dec 2026 17:53:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797011626;
	bh=wfapbPdRuQN/bc/cgKHhMkeo0vaLAnX+a8HSTIjpC/w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Zg4dHBJZpnYVFaWgzkC6ItmfDqbyjA2Cza9NakXX8wZTYE1oNwlox+iMyIXmD0rOj
	 JdhKZgEuIAcwxCXiSGrDMIW7EfT7KDSo+3XmKhT+Ht9CV7F/cYphmtXEkou9vsh3u8
	 AATobMVeuuLTuRUwyW6sIRMKzm0/NQFBh9N1F0z4C2IXiS7d8idqOgcj94Z0W319ez
	 4Y1Akm5cMhdRl8/eVzZ4YsicTSwy61wm4+Jf/uVFOOltM7F/2skrFc0420mkMNzf3W
	 /IU/O9zQKXEYvYN+2P8pq7MVU89bA36FpXWUq9zuua8N77L5s3BfYYovQlRYFRCTpf
	 A12gZv07zTmOA==
Message-ID: <sashiko-outbox-264180@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 32/58] sched/deadline: Move a task's bandwidth to
 the root domain it runs in
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <e605f68247fe9c2b5473f2e6cb414e2719de5813.1797008330.git.mathieu.desnoyers@efficios.com>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com>
 <e605f68247fe9c2b5473f2e6cb414e2719de5813.1797008330.git.mathieu.desnoyers@efficios.com>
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
Date: Fri, 11 Dec 2026 17:53:45 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] sched/deadline: lockless read order race in
  dl_task_bw_elsewhere()
- [Medium] sched/deadline: remote rq->rd cacheline bouncing in
  dl_task_bw_elsewhere()
- [Medium] sched/deadline: dl_task_move_bw() races with
  sched_cpu_activate()
- [Medium] sched/deadline: dl_task_move_bw() moves departed bw of
  PI-boosted tasks
- [Low] sched/deadline: false sharing of wakeup-hot dl_bw globals in
  .bss
--

commit e1c574b102c87ef86e4b8fc37cf1764472c8ecd4
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

sched/deadline: Move a task's bandwidth to the root domain it runs in

This commit moves a SCHED_DEADLINE task's bandwidth to the root domain of
the CPU it migrates to or wakes up on when another root domain counts it,
while blocking those moves during sched-domain rebuilds and the subsequent
task-list walk.

> diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
> index 97494368db015..2e66ff6404a50 100644
> --- a/kernel/sched/deadline.c
> +++ b/kernel/sched/deadline.c
> @@ -281,23 +281,59 @@ static unsigned int dl_bw_gen;
>   * with a task may not be the one that counts its bandwidth.
>   * The new root domains count no task yet.
>   *
> - * Changed under dl_departed_lock.
> + * Changed under dl_departed_lock. dl_task_bw_elsewhere() reads it
> + * without the lock.
>   */
>  static unsigned int dl_bw_rebuild_seq;
> =20
> +/*
> + * True while dl_rebuild_rd_accounting() walks the task list: from
> + * dl_clear_root_domains() until the walk ends. The root domains are fin=
al
> + * by then. A task the walk has not reached yet has a dl_bw_gen that is
> + * not current. Changed under dl_departed_lock. dl_task_bw_elsewhere()
> + * reads it without the lock.
> + */
> +static bool dl_bw_walking;

[Severity: Low]
Should dl_bw_gen, dl_bw_rebuild_seq, and dl_bw_walking be marked
__read_mostly to avoid false sharing with dl_departed_lock and
dl_nr_bw_tasks?

These globals are now read on every SCHED_DEADLINE wakeup and migration via
dl_task_bw_elsewhere() -> dl_bw_move_blocked(), while sitting contiguously
in .bss with dl_departed_lock and dl_nr_bw_tasks.  Any concurrent deadline
task creation, exit, or 0-lag release that touches dl_departed_lock or
dl_nr_bw_tasks invalidates that cacheline for unrelated wakeups.

[ ... ]

> @@ -3064,11 +3108,84 @@ select_task_rq_dl(struct task_struct *p, int cpu,=
 int flags)
>  	return cpu;
>  }
> =20
> -static void migrate_task_rq_dl(struct task_struct *p, int new_cpu __mayb=
e_unused)

[ ... ]

> +static bool dl_task_bw_elsewhere(struct task_struct *p, int cpu)
> +{
> +	int bw_cpu =3D READ_ONCE(p->dl.dl_bw_cpu);
> +
> +	if (bw_cpu < 0 || !p->dl.dl_bw || !cpu_active(cpu) ||
> +	    !cpumask_test_cpu(cpu, &p->cpus_mask) || dl_bw_move_blocked(p))
> +		return false;

[Severity: Medium]
Can dl_task_bw_elsewhere() and dl_task_move_bw() move a task's bandwidth
into def_root_domain while a CPU is coming online?

In sched_cpu_activate(), set_cpu_active(cpu, true) runs before
cpuset_cpu_active() reaches partition_sched_domains_locked() ->
dl_bw_rebuild_begin().  During that window, cpu_active(cpu) is true and
dl_bw_rebuilding() is false, while cpu_rq(cpu)->online is still 0 and
cpu_rq(cpu)->rd still points to def_root_domain:

CPU0 (hotplug)                     CPU1
sched_cpu_activate(cpu)
  set_cpu_active(cpu, true)
  cpuset_cpu_active()
    ...                            migrate_task_rq_dl(p, cpu)
                                     dl_task_bw_elsewhere(p, cpu)
                                     dl_task_move_bw(p, cpu)
                                       __dl_add(def_root_domain, ...)
                                       dl_record_bw_cpu(&p->dl, cpu)
                                       // dl_bw_def =3D true  <-- wrong rd
    partition_sched_domains_locked()
      dl_bw_rebuild_begin()
      ...
      dl_rebuild_rd_accounting()

With isolcpus=3Ddomain, if p is no longer queued on cpu when
dl_rebuild_rd_accounting() runs, dl_task_rebuild_cpu() follows the flipped
dl_bw_def =3D=3D true and assigns p's bandwidth to an isolated CPU in
def_root_domain, corrupting accounting for both root domains.  Checking
READ_ONCE(cpu_rq(cpu)->online) in dl_task_bw_elsewhere() and
dl_task_move_bw() would keep bandwidth out of a transient def_root_domain.

> +	return READ_ONCE(p->dl.dl_bw_gen) !=3D READ_ONCE(dl_bw_gen) ||
> +	       rcu_access_pointer(cpu_rq(bw_cpu)->rd) !=3D rcu_access_pointer(c=
pu_rq(cpu)->rd);
> +}

[Severity: Medium]
Could dl_task_bw_elsewhere() pair a stale dl_bw_cpu with a newly updated
dl_bw_gen and falsely return false?

dl_add_task_root_domain() updates p->dl.dl_bw_cpu then p->dl.dl_bw_gen
under p->pi_lock and dl_departed_lock without holding rq->__lock.
Meanwhile, sched_ttwu_pending() -> ttwu_do_activate() -> task_woken_dl()
(and push_dl_task() / pull_dl_task() -> migrate_task_rq_dl()) call
dl_task_bw_elsewhere() holding only rq->__lock.  Because
dl_task_bw_elsewhere() loads p->dl.dl_bw_cpu before p->dl.dl_bw_gen, this
interleaving breaks even on strongly ordered CPUs:

CPU0 (wakeup on def_root_domain)   CPU1 (rebuild walk)
task_woken_dl(rq0, p)
  dl_task_bw_elsewhere(p, 0)
    bw_cpu =3D p->dl.dl_bw_cpu (=3D 2)
    // CPU 2 went offline -> def_rd
                                   dl_add_task_root_domain(p)
                                     dl_record_bw_cpu(&p->dl, 3) // rd_hk
                                     p->dl.dl_bw_gen =3D G
    dl_bw_move_blocked(p) // false
    p->dl.dl_bw_gen !=3D dl_bw_gen
      // G =3D=3D G (false)
    cpu_rq(2)->rd !=3D cpu_rq(0)->rd
      // both def_rd  <-- returns false

dl_task_move_bw() is skipped, leaving p running in def_root_domain while
its bandwidth is counted in rd_hk, which lets def_root_domain over-admit
deadline tasks and miss deadlines.  On weakly ordered architectures,
writers also need smp_store_release() on p->dl.dl_bw_gen paired with
smp_load_acquire() before reading p->dl.dl_bw_cpu.

[Severity: Medium]
Does dl_task_bw_elsewhere() cause cross-CPU cacheline bouncing on every
SCHED_DEADLINE wakeup and migration?

migrate_task_rq_dl() and task_woken_dl() now call dl_task_bw_elsewhere()
unconditionally, even on single-root-domain systems, and p->dl.dl_bw_cpu is
never updated on intra-root-domain migrations.  Because admission and
rebuild helpers pick the first active CPU in the task's mask, many deadline
tasks share the same dl_bw_cpu (often CPU 0).

In struct rq, rd shares a 64-byte cacheline with ticks_without_resched,
membarrier_state, balance_callback, and idle_balance, which the remote
bw_cpu dirties on every sched_tick().  Reading cpu_rq(bw_cpu)->rd on every
wakeup and migration pulls that dirty cacheline across the interconnect and
adds latency jitter to SCHED_DEADLINE workloads.

[ ... ]

> +static void dl_task_move_bw(struct task_struct *p, int new_cpu)
> +{
> +	struct dl_bw *dl_b;
> +	int cpu;
> +
> +	if (dl_entity_is_special(&p->dl) || !p->dl.dl_bw)
> +		return;
> +
> +	guard(raw_spinlock)(&dl_departed_lock);
> +	cpu =3D p->dl.dl_bw_cpu;
> +	if (cpu < 0 || dl_bw_move_blocked(p))
> +		return;
> +	if (p->dl.dl_bw_gen =3D=3D dl_bw_gen) {
> +		if (rcu_access_pointer(cpu_rq(cpu)->rd) =3D=3D rcu_access_pointer(cpu_=
rq(new_cpu)->rd))
> +			return;
> +		dl_b =3D dl_bw_of(cpu);
> +		raw_spin_lock(&dl_b->lock);
> +		__dl_sub(dl_b, p->dl.dl_bw, dl_bw_cpus(cpu));
> +		raw_spin_unlock(&dl_b->lock);
> +	}
> +	dl_b =3D dl_bw_of(new_cpu);
> +	raw_spin_lock(&dl_b->lock);
> +	__dl_add(dl_b, p->dl.dl_bw, dl_bw_cpus(new_cpu));
> +	raw_spin_unlock(&dl_b->lock);
> +	dl_record_bw_cpu(&p->dl, new_cpu);
> +	WRITE_ONCE(p->dl.dl_bw_gen, dl_bw_gen);
> +}

[Severity: Medium]
What happens when a PI-boosted task with !task_has_dl_policy(p) reaches
dl_task_move_bw()?

A SCHED_DEADLINE task that switches to SCHED_OTHER before its 0-lag time
keeps its departing p->dl.dl_bw in its original root domain until
inactive_task_timer() fires.  If it then moves to another root domain and
is PI-boosted back into dl_sched_class by a deadline donor on an rt_mutex,
it runs on the donor's reservation (pi_of(&p->dl)), yet a wakeup or
migration calls dl_task_move_bw() because p->dl.dl_bw is still non-zero.

That subtracts the departing bandwidth from the original root domain before
0-lag time (allowing over-admission there) and adds it to the destination
root domain via __dl_add() without an admission check.  If the destination
exceeds capacity, __dl_update() underflows unsigned u64 rq->dl.extra_bw,
causing grub_reclaim() to reclaim at the maximum rate on an overcommitted
CPU until 0-lag time.  Skipping tasks with !task_has_dl_policy(p) in
dl_task_bw_elsewhere() and dl_task_move_bw() would keep departing bandwidth
in its original root domain.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797008330.gi=
t.mathieu.desnoyers@efficios.com?part=3D32
