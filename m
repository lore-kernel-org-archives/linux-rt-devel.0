Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797265496;
	b=mH0daAk7l7q2KmPkblU+De8tgbtFuTliJlb8twNTEzq35B+1216usm9NsVYi4xVEUNCp
	 8sRgbGEqW2A/Q+2uVtBwqZaaLSjd6Q3rCHSGdE0kZgwrhPgYh+LG/1HFjZ/rMxr04XHpN
	 KW+9ZpzwbqH3JzPv4mK7eiWj8jwHIAuMbZLWtnHb6wywZZn9J5rQZmQ4XOEHRUIY1iNPo
	 YPs23VE3fIt+NM+iHDQRfy+axZK6TMeLFTeBJ1XQkc4VdO23iuIRXJUHh70D8jGq0pvFz
	 +pIrROeJA94wzrOdfUouOenfPXQgTKh47ouQN7dPJf+oYWuCL/UbSPFGDhNGe7w7x+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265496;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=d7Da0rdFg7ABdKgaKkPPEIOItNxUlz96t3eqZEWsOiA=;
	b=MP2bS7EAO/2tQQoaAG/7rqC7ZL2dNDHJR4tkiGRe45CMIgHjwzKBKbGPf1YsUpRuIGQi
	 NVITzJiCZPcAN+mXKb8f3Qoa63dlSZadtgQb+e9QhkpzWuX5+NzoM5fGlvTliN0pfYUVF
	 iCW1MPx3znM021fTlpUavx/r2XThA/cCZm51gNo97T/CqI9gJ4/L1j5uq3ywFLzVCPb8W
	 L3S2AhS+XXsZMHA2aBjJdKgagCcv76bQDgsK3XTL6jf24EzCMptnCq+Sl4u+rofsizWnv
	 cJMVfuZe+Fd2WyUltwqLOB0Q16ftc1hBB3PnKb+F9om0/QG9PaT+lS4D2CgLDT3MQbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=COVM4slH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93EBE606A31D;
	Mon, 14 Dec 2026 16:24:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=COVM4slH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E4AF1F01564;
	Mon, 14 Dec 2026 16:24:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797265496;
	bh=d7Da0rdFg7ABdKgaKkPPEIOItNxUlz96t3eqZEWsOiA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=COVM4slHURUqxftJ/lwzyVYYYWXcOVB9wrn+wdiy8vEX42hdeRtMUVocmRk7AmWnk
	 PcSD//o5VOLrvspvpsllv2RMVfWuuWO60d0yLO6vbO1eDbpCXzFMitd1sYc5QUUXra
	 juOUR8uC7KMpaRG3EfqLWZaV2JNrwWTmwSsNFUZnm3+vKbecg5kbF7qxu6VCJYHKGd
	 CbUXzP82/SksbAMm0cW+4jH+ABviMij4NxbfQqWk3J3X4VYsiBS5NyLZPygvo0EhWM
	 4LUnHjUCI9JxrNh9HFzsPhBQM4DUKkWuGRJBkxo2f6qGQt/H65tjbLT+SOmrxGKZCI
	 2TBy/Vs+39vfg==
Message-ID: <sashiko-outbox-269001@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 32/58] sched/deadline: Move a task's bandwidth to
 the root domain it runs in
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <4b5bad71690e081c66f05cdcc494cf7f37247ce2.1797258820.git.mathieu.desnoyers@efficios.com>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <4b5bad71690e081c66f05cdcc494cf7f37247ce2.1797258820.git.mathieu.desnoyers@efficios.com>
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
Date: Mon, 14 Dec 2026 16:24:55 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] sched/deadline: dl_task_rebuild_cpu() ignores task_cpu()
  after blocked move
- [Medium] sched/deadline: dl_task_move_bw() races cpuset_can_attach()
  reservation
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

commit e8f9c078893d67547f72b4342e942b4d54332205
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

sched/deadline: Move a task's bandwidth to the root domain it runs in

This patch moves a deadline task's bandwidth to the root domain of the CPU
it migrates to or wakes up on when that root domain does not count it yet.
It also blocks bandwidth moves during a sched-domain rebuild and during the
subsequent task-list walk until the walk has reached the task.

> diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
> index 2918151becd59..f2b07fad5f029 100644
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
Does placing dl_bw_gen, dl_bw_rebuild_seq, and dl_bw_walking alongside
dl_departed_lock and dl_nr_bw_tasks in .bss introduce false sharing on
SCHED_DEADLINE wakeups and migrations?

dl_task_bw_elsewhere() -> dl_bw_move_blocked() now reads these three
globals on every deadline wakeup and migration.  Any concurrent
dl_departed_lock acquisition or dl_nr_bw_tasks update dirties that shared
cacheline and invalidates them on other CPUs.  Marking dl_bw_gen,
dl_bw_rebuild_seq, and dl_bw_walking __read_mostly avoids this.

[ ... ]

> @@ -1028,12 +1072,12 @@ static struct rq *dl_task_offline_migration(struc=
t rq *rq, struct task_struct *p
>  	 * out, no root domain counts it, and the source has nothing to give
>  	 * back.
>  	 *
> -	 * Move nothing while the sched domains are rebuilt: the root domain
> -	 * of later_rq is not final. The walk of the task list that follows
> -	 * counts @p: see dl_task_rebuild_cpu().
> +	 * Move nothing while the sched domains are rebuilt, or before the
> +	 * walk that follows has counted @p, as dl_task_move_bw() does. The
> +	 * walk counts @p: see dl_task_rebuild_cpu().
>  	 */
>  	scoped_guard (raw_spinlock, &dl_departed_lock) {
> -		if (dl_bw_rebuilding())
> +		if (dl_bw_move_blocked(p))
>  			break;

[Severity: Medium]
When dl_bw_move_blocked(p) skips moving bandwidth here (or in
dl_task_bw_elsewhere() and dl_task_move_bw()), does dl_task_rebuild_cpu()
actually count the task in the root domain where it is running?

Consider a task whose cpus_mask spans a housekeeping root domain
(dl_bw_def false) and an isolcpus=3Ddomain CPU in def_root_domain (dl_bw_def
true).  If it moves to the isolated CPU while dl_bw_move_blocked(p) is
true, dl_bw_cpu and dl_bw_def remain stale.  When dl_add_task_root_domain()
reaches the task, dl_task_rebuild_cpu() skips the queued-task fast path
because task_cpu(p) !=3D recorded and task_cpu(p) is in p->cpus_mask, then
falls through to the stale dl_bw_def preference:

kernel/sched/deadline.c:dl_task_rebuild_cpu() {
    ...
	if (cpu_active(cpu) && task_on_rq_queued(p) && !task_is_blocked(p) &&
	    (cpu =3D=3D recorded || !cpumask_test_cpu(cpu, &p->cpus_mask)))
		return cpu;
    ...
	if (recorded >=3D 0) {
		bool def =3D READ_ONCE(p->dl.dl_bw_def);
		unsigned int same;

		if (cpumask_test_cpu(cpu, msk) && dl_cpu_in_def(cpu) =3D=3D def)
			return cpu;
		if (cpumask_test_cpu(recorded, msk) && dl_cpu_in_def(recorded) =3D=3D def)
			return recorded;
    ...
}

dl_add_task_root_domain() then charges the bandwidth back to the
housekeeping root domain while the task remains queued and running in
def_root_domain, allowing the running root domain to over-admit tasks and
miss deadlines.  In dl_task_offline_migration(), widening the guard to
dl_bw_move_blocked(p) also leaves the comment below about a rebuild
reaching the task after the move contradictory.

[ ... ]

> @@ -3064,11 +3108,84 @@ select_task_rq_dl(struct task_struct *p, int cpu,=
 int flags)
>  	return cpu;
>  }
> =20
> -static void migrate_task_rq_dl(struct task_struct *p, int new_cpu __mayb=
e_unused)
> +/*
> + * Return true if the root domain of @cpu might not count the bandwidth =
of
> + * @p. Either another root domain counts it, or a rebuild left @p out.
> + * Test without dl_departed_lock, so that a move inside a root domain
> + * does not take this global lock. dl_task_move_bw() tests again under i=
t.
> + *
> + * Return false if @cpu is not active. A migration-disabled task can wake
> + * up on a CPU that goes offline, after that CPU joined the default root
> + * domain. Keep the bandwidth where it is counted. balance_push() moves =
the
> + * task off that CPU once it enables migration, or its next wakeup does
> + * once the CPU is offline. That migration moves the bandwidth if needed.
> + *
> + * Return false also if @cpu is not in the mask of @p. A task that sleeps
> + * in a migrate_disable() section wakes up on the CPU it slept on. A
> + * cpuset attach can have moved its mask and its bandwidth elsewhere
> + * meanwhile. migrate_enable() then takes the task to its new mask.
> + *
> + * Return false also while a rebuild blocks the move (see
> + * dl_bw_move_blocked()). The rebuild then counts @p.
> + */
> +static bool dl_task_bw_elsewhere(struct task_struct *p, int cpu)
> +{
> +	int bw_cpu =3D READ_ONCE(p->dl.dl_bw_cpu);
> +
> +	if (bw_cpu < 0 || !p->dl.dl_bw || !cpu_active(cpu) ||
> +	    !cpumask_test_cpu(cpu, &p->cpus_mask) || dl_bw_move_blocked(p))
> +		return false;

[Severity: Medium]
Can dl_task_bw_elsewhere() move a task's bandwidth into def_root_domain
while a newly activating CPU is not yet attached to its final root domain?

CPU0                                CPU1
sched_cpu_activate(cpu)
  set_cpu_active(cpu, true)
  /* cpu_rq(cpu)->online =3D=3D 0,
     rd =3D=3D &def_root_domain */
  cpuset_cpu_active()
    cpuset_handle_hotplug()
      ...
                                    migrate_task_rq_dl(p, cpu)
                                      dl_task_bw_elsewhere(p, cpu)
                                      dl_task_move_bw(p, cpu)
                                        __dl_add(&def_root_domain, ...)
                                        dl_record_bw_cpu(&p->dl, cpu)
                                          /* dl_bw_def =3D true */
      rebuild_sched_domains_cpuslocked()
        dl_bw_rebuild_begin()

Between set_cpu_active(cpu, true) and dl_bw_rebuild_begin(), cpu_active()
is true and dl_bw_rebuilding() is false, while cpu_rq(cpu)->online is still
0 and cpu_rq(cpu)->rd still points to def_root_domain.  A housekeeping task
landing on that CPU moves its bandwidth into def_root_domain without an
admission check and flips dl_bw_def to true; if it is no longer queued
there when dl_rebuild_rd_accounting() runs, dl_task_rebuild_cpu() follows
the flipped dl_bw_def and assigns its bandwidth to an isolated CPU.
Checking READ_ONCE(cpu_rq(cpu)->online) in dl_task_bw_elsewhere() and
dl_task_move_bw() prevents moving bandwidth onto an unattached CPU.

[Severity: Medium]
Should dl_task_bw_elsewhere() and dl_task_move_bw() check
task_has_dl_policy(p) so a PI-boosted non-deadline task cannot move its
departing bandwidth across root domains?

When a SCHED_DEADLINE task switches to SCHED_OTHER before its 0-lag time,
moves its affinity to another root domain, and is PI-boosted back into
dl_sched_class, switched_to_dl() cancels inactive_timer while
!task_has_dl_policy(p) holds and p->dl.dl_bw is still non-zero.  On wakeup
or migration in the new root domain, dl_task_move_bw() subtracts the
departing bandwidth from the original root domain before 0-lag time and
adds it to the destination root domain via __dl_add() without an admission
check.  This allows over-admission in the original root domain, can push
the destination past capacity, and can underflow unsigned rq->dl.extra_bw
in __dl_update(), causing grub_reclaim() to apply maximum reclaiming on an
overcommitted CPU.

> +	return READ_ONCE(p->dl.dl_bw_gen) !=3D READ_ONCE(dl_bw_gen) ||
> +	       rcu_access_pointer(cpu_rq(bw_cpu)->rd) !=3D rcu_access_pointer(c=
pu_rq(cpu)->rd);
> +}

[Severity: Medium]
Can dl_task_bw_elsewhere() pair a stale dl_bw_cpu with an updated
dl_bw_gen and skip a needed bandwidth move?

CPU0                                CPU1
sched_ttwu_pending()
  ttwu_do_activate() [rq->lock]
    task_woken_dl()
      dl_task_bw_elsewhere()
        bw_cpu =3D READ_ONCE(dl_bw_cpu)
        /* stale offline CPU in def_rd */
                                    dl_add_task_root_domain()
                                      [p->pi_lock, dl_departed_lock]
                                      dl_record_bw_cpu(&p->dl, new_cpu)
                                      WRITE_ONCE(p->dl.dl_bw_gen, G)
        READ_ONCE(p->dl.dl_bw_gen) =3D=3D G
        cpu_rq(bw_cpu)->rd =3D=3D cpu_rq(cpu)->rd  <-- false negative

task_woken_dl() via sched_ttwu_pending() (and migrate_task_rq_dl() from
push/pull) holds only rq->__lock, while dl_add_task_root_domain() updates
dl_bw_cpu then dl_bw_gen under p->pi_lock and dl_departed_lock.  Reading
dl_bw_cpu before dl_bw_gen lets CPU0 pair the old offline CPU (now in
def_root_domain) with the new dl_bw_gen and skip dl_task_move_bw(), leaving
the task running in one root domain while counted in another.  Even with
the loads reversed, weakly ordered architectures need smp_store_release()
when publishing dl_bw_gen paired with smp_load_acquire() before reading
dl_bw_cpu.

[Severity: Medium]
Does reading cpu_rq(bw_cpu)->rd on every SCHED_DEADLINE wakeup and
migration cause remote cacheline bouncing even on a single-root-domain
system?

migrate_task_rq_dl() and task_woken_dl() call dl_task_bw_elsewhere()
unconditionally without short-circuiting bw_cpu =3D=3D cpu or single-root-
domain configurations.  Because dl_bw_cpu is not updated on intra-root-
domain migrations and helpers like __dl_task_bw_move_cpu() pick the first
active CPU in the mask, many deadline tasks share the same remote bw_cpu
(often CPU 0).  In struct rq, rd shares a 64-byte cacheline with frequently
written fields such as idle_balance (dirtied in sched_tick()) and
balance_callback, so every deadline wakeup and migration pulls that dirty
cacheline across CPUs and adds wakeup and migration latency jitter.

> +/*
> + * Move the bandwidth of @p to the root domain of @new_cpu. Count it the=
re
> + * also if a rebuild left @p out. Add it even without room, since @p runs
> + * there. The caller holds the rq lock of @p, or its pi_lock for a wakeu=
p.
> + */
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
Can dl_task_move_bw() race with cpuset_can_attach() and cause
cpuset_reserve_dl_bw() to double-count the task's bandwidth and spuriously
return -EBUSY?

CPU0                                CPU1
cpuset_can_attach()
  dl_task_bw_reserve_cpu(task, ...)
    /* locks & unlocks task rq */
  cpuset_dl_bw[cpu].sum +=3D dl_bw
                                    task_woken_dl() / migrate_task_rq_dl()
                                      dl_task_move_bw(task, new_cpu)
                                        __dl_add(dst_dl_b, dl_bw, ...)
  cpuset_reserve_dl_bw()
    dl_bw_alloc(cpu, b->sum)  <-- checks dst_dl_b with 2 * dl_bw (-EBUSY)

After dl_task_bw_reserve_cpu() releases the task's rq lock and records
task->dl.dl_bw in cpuset_dl_bw[cpu].sum, dl_task_move_bw() does not take
cpuset_mutex or check dl_bw_resv_cpu.  If the task wakes up or migrates
onto a CPU in the destination root domain before cpuset_reserve_dl_bw()
runs, dl_task_move_bw() adds dl_bw to the destination root domain first,
and dl_bw_alloc() then checks capacity against twice task->dl.dl_bw.  When
the destination fits the task once but not twice, the cpuset attach
spuriously fails with -EBUSY.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797258819.gi=
t.mathieu.desnoyers@efficios.com?part=3D32
