Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797265418;
	b=gxheXV/lNbRyz35fuAAtRWfEHnLS6Ut7f1j4MODJqz7Utw1QE7EY2yP6DDh15OZkDt3l
	 NRL9V2mGq0FjDUrpahoqHbGZ2FwPcv2TFtxvjqpV49qYLCEQGDzj3EhBXK15/qa1uGOcw
	 j7q7DSSqxHXQ5UT7Ah7ZfrF6trcIcJGhk91ni96CYAMbHGIQJVcLbu1j0/SpnXFz9oYB2
	 SzNgPr0xuxfZUyOJm4ihAIu50dYxLa+HXy3C5xYG7hqd35ofsv9ZfCDdvdfipIr2wrr8p
	 dER8bplMfnJz/y6BUbYR1x1cD1eIbo0WwYFxBNgPt5zSNBit49l4nBlSJS2zmE8iDNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265418;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qnvyMr4OEtbT4DVgON7s6Sq9Qid19jYCNXZ5B87bFDw=;
	b=Fao2G0g5DwN7FqMzRjcA8LNzoMyImosldmdLxy+OcJUcz2Wp4pK2deDDbVWw7/spxOPZ
	 STq9ks7AielROqT4p8g682EqEO6ChOEyqpn4/yb4GgdF1pdAidlr7+YM2C1tjYgrBuSvz
	 EksMdEH7U1dMtilO37aa8hLB9UrISr860xLGeWV9ygvPmaiA35BKjlhpyPgiLMRDg1RdL
	 OAwkkykCBi/JvhjKsEWbjL7/aodHQudA7cTzfsqq73MS3YVSwmUGK26w86PE8dSpk1V3e
	 IYD787JhCVGaG844LewabQ5STpCFfNpwZPyDxKsFcrO0egTGDmiDGFppBD27Tr88LFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JaBzVWDs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E07C606A327;
	Mon, 14 Dec 2026 16:23:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JaBzVWDs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10EE01F01565;
	Mon, 14 Dec 2026 16:23:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797265418;
	bh=qnvyMr4OEtbT4DVgON7s6Sq9Qid19jYCNXZ5B87bFDw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JaBzVWDsdMKaps1wLBmqKkxwqoaWQwhBA1TLM0U8fNlJE5aT04HLQ4td3kb88vZqu
	 AiDlbe/OZ2N+XkETOBiNYWYOLLDg+Bfr+VeW/tHS+Ibq/EjfgbsgH1FdnhBWchc0mq
	 ykZujOHZlaALAgzbEM+EJKrpqZEbBm9MI9elqFf6lF6T0YbpbRP3+54LIah+GleCE4
	 e8gKxL0BSOCKFUmZnfZ+p5dLFUd7gb3I8mqjZ5nTVClsnckpLfva08loQVXTT7qtmb
	 P/3N5JxaJew8d9MNVTNc6SCX0vav3Q37PB4DX88pCPnfXvA4yuKT8IsV8l5C8d8JN3
	 D2Qe9PfX7hj6A==
Message-ID: <sashiko-outbox-268997@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 33/58] sched/deadline: Keep a task in the root
 domain that counts its bandwidth
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <5e82e26bb80cc8ab5eb7ea11dd29e95d6a588f2e.1797258820.git.mathieu.desnoyers@efficios.com>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <5e82e26bb80cc8ab5eb7ea11dd29e95d6a588f2e.1797258820.git.mathieu.desnoyers@efficios.com>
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
Date: Mon, 14 Dec 2026 16:23:37 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] sched/deadline: __select_fallback_rq() checks subset instead
  of masking span
- [Medium] sched/deadline: unconditional dl_task_bw_span() and barrier
  for non-DL tasks
- [Medium] sched/deadline: dl_task_offline_migration() leaves
  all-offline cpus_mask
- [Medium] sched/deadline: dl_task_offline_migration() ignores
  task_cpu_possible_mask()
- [Medium] sched/deadline: unconditional dl_task_bw_span() in
  select_task_rq_dl()
- [Medium] sched/deadline: cpumask_first_and_and() bypasses cpudl and
  capacity checks
- [Medium] sched/deadline: race reading live rd->span in
  dl_task_offline_migration()
--

commit 3b3bf5975212ba813d3d0a20545da8cb887c3357
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

sched/deadline: Keep a task in the root domain that counts its bandwidth

This commit adds dl_task_bw_span() and dl_task_bw_span_copy() to query the
root domain counting a SCHED_DEADLINE task's bandwidth, and updates CPU
selection paths in core.c and deadline.c to prefer CPUs in that root
domain.

> diff --git a/kernel/sched/core.c b/kernel/sched/core.c
> index 387234aea6042..ce58277538c6a 100644
> --- a/kernel/sched/core.c
> +++ b/kernel/sched/core.c
> @@ -3279,6 +3279,32 @@ static int __set_cpus_allowed_ptr_locked(struct ta=
sk_struct *p,
>  			dest_cpu =3D ctx->dl_bw_cpu;
>  		if (!task_on_rq_queued(p))
>  			p->wake_cpu =3D dest_cpu;
> +	} else {
> +		const struct cpumask *span =3D dl_task_bw_span(p);

[Severity: Medium]
Should the dl_task_bw_span() calls in __set_cpus_allowed_ptr_locked() and
__select_fallback_rq() be guarded by unlikely(dl_task(p))?

Because deadline.c is built in a separate translation unit from core.c,
every non-deadline task calling sched_setaffinity(), ___migrate_enable(),
or __select_fallback_rq() now takes an out-of-line call into
dl_task_bw_rd().  There, smp_load_acquire(&dl_bw_rebuild_seq) runs before
the !dl_task(p) check, adding an acquire barrier and reading a .bss
cacheline shared with dl_departed_lock and dl_nr_bw_tasks.

Guarding the call sites with unlikely(dl_task(p)), checking !dl_task(p)
before smp_load_acquire(), and separating the read-mostly sequence
counters from dl_departed_lock would avoid this overhead for non-deadline
tasks.

[ ... ]

> @@ -3702,6 +3749,37 @@ static int __select_fallback_rq(int cpu, struct ta=
sk_struct *p)
>  	}
> =20
>  	for (;;) {
> +		/* The mask is wider now: look again in that root domain. */
> +		if (span && state !=3D cpuset) {
> +			for_each_cpu_and(dest_cpu, span, p->cpus_ptr) {
> +				if (is_cpu_allowed(p, dest_cpu))
> +					goto out;
> +			}
> +			/*
> +			 * The wider mask has no active CPU in that root
> +			 * domain. Allow the CPUs of the root domain instead,
> +			 * even outside the cpuset. At an offline, the cpuset
> +			 * update that comes next sets the real mask. During a
> +			 * suspend, that update comes at the resume. Without
> +			 * cpusets, the mask stays, as the fallback mask does.
> +			 * A task of the top cpuset does not get here: its
> +			 * fallback mask holds every CPU of the span. Give @p
> +			 * a copy of the span: a rebuild can change the span
> +			 * itself.
> +			 */
> +			if (!span_forced) {
> +				struct cpumask *msk =3D dl_fallback_mask();
> +
> +				span_forced =3D true;
> +				if (dl_task_bw_span_copy(p, msk) &&
> +				    cpumask_intersects(msk, cpu_active_mask) &&
> +				    cpumask_subset(msk, task_cpu_possible_mask(p))) {
> +					__set_cpus_allowed_force(p, msk);
> +					continue;
> +				}
> +			}
> +		}

[Severity: Medium]
Why check cpumask_subset(msk, task_cpu_possible_mask(p)) instead of
intersecting msk with task_cpu_possible_mask(p)?

On arm64 with mismatched 32-bit support, task_cpu_possible_mask(p) for a
32-bit compat task excludes 64-bit-only CPUs.  If the task's root domain
contains both 32-bit-capable and 64-bit-only CPUs, cpumask_subset() fails
even when an active 32-bit-capable CPU remains in the root domain.

__select_fallback_rq() then falls through to the widened p->cpus_ptr and
can move the task into a foreign root domain without an admission check,
risking deadline oversubscription.  Calling cpumask_and(msk, msk,
task_cpu_possible_mask(p)) before testing cpumask_intersects() keeps the
task in its own root domain on compatible CPUs.

> diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
> index f2b07fad5f029..a456f83885852 100644
> --- a/kernel/sched/deadline.c
> +++ b/kernel/sched/deadline.c

[ ... ]

> @@ -1016,18 +1024,44 @@ static struct rq *find_lock_later_rq(struct task_=
struct *task, struct rq *rq);
> =20
>  static struct rq *dl_task_offline_migration(struct rq *rq, struct task_s=
truct *p)
>  {
> +	const struct cpumask *span;
>  	struct rq *later_rq =3D NULL;
>  	struct dl_bw *dl_b;
> =20
>  	later_rq =3D find_lock_later_rq(p, rq);
> +	/*
> +	 * find_lock_later_rq() looks in the root domain of @rq. Once @rq is
> +	 * offline, a rebuild attaches it to def_root_domain. That root domain
> +	 * may not count @p. Do not take @p out of the root domain that counts
> +	 * it while its mask has an active CPU there.
> +	 */
> +	span =3D dl_task_bw_span(p);
> +	if (later_rq && span && !cpumask_test_cpu(later_rq->cpu, span) &&
> +	    cpumask_first_and_and(cpu_active_mask, p->cpus_ptr, span) < nr_cpu_=
ids) {
> +		double_unlock_balance(rq, later_rq);
> +		later_rq =3D NULL;
> +	}
>  	if (!later_rq) {
>  		int cpu;
> =20
>  		/*
>  		 * If we cannot preempt any rq, fall back to pick any
> -		 * online CPU:
> +		 * online CPU. Try the root domain that counts @p first.
>  		 */
> -		cpu =3D cpumask_any_and(cpu_active_mask, p->cpus_ptr);
> +		cpu =3D nr_cpu_ids;
> +		if (span)
> +			cpu =3D cpumask_first_and_and(cpu_active_mask,
> +						    p->cpus_ptr, span);
> +		if (cpu >=3D nr_cpu_ids)
> +			cpu =3D cpumask_any_and(cpu_active_mask, p->cpus_ptr);
> +		/*
> +		 * No CPU of its mask is active: the CPU goes offline before
> +		 * cpuset updates the mask. Keep the task in the root domain
> +		 * that counts it, if that root domain has an active CPU. The
> +		 * task runs there, outside its mask, until it gets a new one.
> +		 */
> +		if (cpu >=3D nr_cpu_ids && span)
> +			cpu =3D cpumask_first_and(cpu_active_mask, span);

[Severity: Medium]
Can this fallback leave a runnable task with an all-offline p->cpus_mask?

Unlike __select_fallback_rq(), dl_task_offline_migration() moves a
throttled task onto an active CPU in span without calling
__set_cpus_allowed_force(), and dl_task_timer() immediately enqueues it
there.  If the task is preempted inside a migrate_disable() section before
its mask gets an online CPU, migrate_disable_switch() sets p->cpus_ptr to
cpumask_of(cpu).

On migrate_enable(), ___migrate_enable() -> __set_cpus_allowed_ptr_locked()
finds no online CPU in p->cpus_mask and returns -EINVAL without restoring
p->cpus_ptr.  Because __migrate_enable() ignores the error and clears
p->migration_disabled, p->cpus_ptr stays stuck on that single CPU and
subsequent affinity updates only touch p->cpus_mask, causing
__select_fallback_rq() to hit BUG() if that CPU later goes offline.

[Severity: Medium]
Does cpumask_first_and(cpu_active_mask, span) also need to intersect
task_cpu_possible_mask(p)?

On arm64 with mismatched 32-bit support, a mixed root domain span can
contain a lower-numbered 64-bit-only CPU.  Without filtering by
task_cpu_possible_mask(p), dl_task_offline_migration() can migrate a
throttled 32-bit compat task onto a 64-bit-only CPU, where dl_task_timer()
enqueues it and returning to user space triggers SIGILL.

Using cpumask_first_and_and(cpu_active_mask, span,
task_cpu_possible_mask(p)) matches the compatibility check in
__select_fallback_rq().

[Severity: Medium]
Can reading the live rd->span from dl_task_bw_span() race with a
concurrent sched-domain rebuild?

Neither p->pi_lock nor the offline rq lock serializes against
partition_sched_domains_locked(), which temporarily attaches active
housekeeping CPUs to def_root_domain.span in rq_attach_root():

CPU0                              CPU1
dl_task_offline_migration()
  span =3D dl_task_bw_span(p)
                                  partition_sched_domains_locked()
                                    dl_bw_rebuild_begin()
                                    detach_destroy_domains()
                                      rq_attach_root(..., &def_root_domain)
                                        cpumask_set_cpu(hk_cpu, rd->span)
  cpumask_first_and(
      cpu_active_mask, span)      <-- picks hk_cpu outside p->cpus_ptr

Because dl_bw_move_blocked(p) is true during the rebuild, the task is
enqueued on hk_cpu outside p->cpus_mask, and dl_rebuild_rd_accounting() ->
dl_task_rebuild_cpu() then counts its bandwidth in the housekeeping root
domain with no admission check.  Snapshotting the span into a per-CPU
scratch mask with dl_task_bw_span_copy() after find_lock_later_rq()
returns would close this race.

[ ... ]

> @@ -3103,6 +3139,20 @@ select_task_rq_dl(struct task_struct *p, int cpu, =
int flags)
>  		    dl_task_is_earliest_deadline(p, cpu_rq(target)))
>  			cpu =3D target;
>  	}
> +
> +	/*
> +	 * Keep @p in the root domain that counts its bandwidth. Its mask
> +	 * can hold CPUs of another root domain, with isolcpus=3D"domain",
> +	 * and @p can sleep on one of them.
> +	 */
> +	span =3D dl_task_bw_span(p);

[Severity: Medium]
Can this unconditional dl_task_bw_span() lookup on the WF_TTWU fast path
be avoided on single-root-domain systems?

Every wakeup of a multi-CPU deadline task now executes two ordering
barriers (smp_load_acquire() in dl_task_bw_rd() and smp_rmb() in
dl_bw_rebuild_since()), dereferences cpu_rq(p->dl.dl_bw_cpu)->rd on a
potentially remote dirty rq cacheline, and reads rd->span from the
contended first cacheline of struct root_domain.

Gating this check on a static_branch_unlikely() for multi-root-domain or
isolcpus=3Ddomain setups (or short-circuiting when cpu equals
p->dl.dl_bw_cpu) would keep the single-root-domain wakeup path free of
this overhead.

> +	if (span && !cpumask_test_cpu(cpu, span)) {
> +		unsigned int in_span;
> +
> +		in_span =3D cpumask_first_and_and(span, p->cpus_ptr, cpu_active_mask);
> +		if (in_span < nr_cpu_ids)
> +			cpu =3D in_span;
> +	}

[Severity: Medium]
Does falling back to cpumask_first_and_and() here bypass cpudl and
capacity checks?

When a waking deadline task is outside span, unconditionally picking the
lowest-numbered active CPU ignores the target root domain's cpudl state
and dl_task_fits_capacity().  On asymmetric capacity systems where lower
CPUs are smaller cores, a CPU-bound deadline task placed there can overrun
its scaled runtime and get immediately re-enqueued on the same core by
update_curr_dl_se() when start_dl_timer() returns 0, repeatedly missing
deadlines.

Similarly, the cpumask_first_and_and() fallback in
__set_cpus_allowed_ptr_locked() overrides cpumask_any_and_distribute() and
piles all out-of-span affinity updates onto the single lowest active CPU
in span.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797258819.gi=
t.mathieu.desnoyers@efficios.com?part=3D33
