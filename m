Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011923;
	b=fHHVaRP86uNEKzzoOwt3aM5YpyKwFG4CfkWiUSEtA5ZRXZfN12AHqdLM01fh9gHvB4Jm
	 w93jJXbiDT9hXbHscNSDFMyuSClVt0b4A7+dHcFNjWtWTiYM13y0dbdaDJkTkphrIof6C
	 pyT9+s2izl6lRnu89ED73rCYa/uHDudJC5xaysQce5C8mFBEidbiPGo8e1ZJ5qlUqry6B
	 /SrNES+wkS5icIHPfwH5Qa/KvFFVKc/uHjtz+WY+F0Pu8JfN3111Iw3s8Tw3+ZGAY3w46
	 TyIyNXQImX5rEfpsYRtxNGSLSzNW4MreooTidYFdfhxpsxEh2ZxiJ8wKAkH+1lOj8MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011923;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hSBAOMhfB5UhmA2OGWvDV5wVd4cNt7OIITpNkDMQvFA=;
	b=nGSo1NOmNI5PEmwPV90Y5TY+pd444FGxTqV6Q85pLslVfguo8Pm35K86VBsLbC1wsld3
	 zjG500OTRFV7kbDLc6do0VgvF2sPlZ71TleYGdNLGTDxhqltF1O5SwKdwcfJJAjSbfkDU
	 bGqYBmwfAn3UqptEKzEf04tDq3eyPnnJL6Z2EKhJ6xm2ED8hV1/ast5Hvz0/RQwcxXMSI
	 VwJLrMOjxAWm+3+1kCHhckoxe7PvGm9UZGW/zDXL6anjpjYsUXaOhL247waWmiZGJvMhE
	 xNcMjmzt16DPECvwrcG2ue2qlISi56NmWxAp55H3TR0cqYjoB9irKAEnqL9jTuVJ78Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fkxcGuzh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 973B5606A327;
	Fri, 11 Dec 2026 17:58:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fkxcGuzh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC3FC1F01562;
	Fri, 11 Dec 2026 17:58:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797011923;
	bh=hSBAOMhfB5UhmA2OGWvDV5wVd4cNt7OIITpNkDMQvFA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fkxcGuzhUNB81FqRFebgwGBRJsDgmbitR/wQjpRSDi+3p3crk4ABJjLBaqCfQ8BeN
	 r/hFTvifkhv18HXEhs5BazoI+wSBaHJ/pmRPiqcSCngvUks2fiMqTzVT01I1qKpBy6
	 25K6BR96CNtGwgxcxuhi/QmdXfzMbnM+eDNYh4j9EP35HmDa+D9YMFGIpHD4deMmJK
	 tf56ICFj3GrewL6+olZgQXweDQMnha+6dkYrcP9Q1NstHZz9j+JwLHjxhRiiJGcLMs
	 PlCL8boWWc4ShM0AYS3knMcuYWQDwX0NGzBb3+OeqXOKgz5Xk5HKcRE2BIGVZwLthe
	 hGTMmrT2Oxu6w==
Message-ID: <sashiko-outbox-264189@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 33/58] sched/deadline: Keep a task in the root
 domain that counts its bandwidth
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <9831360b5757e84f2069f38fafd74c28e356f62b.1797008330.git.mathieu.desnoyers@efficios.com>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com>
 <9831360b5757e84f2069f38fafd74c28e356f62b.1797008330.git.mathieu.desnoyers@efficios.com>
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
Date: Fri, 11 Dec 2026 17:58:42 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] sched/deadline: dl_task_offline_migration() ignores
  task_cpu_possible_mask()
- [Medium] sched/deadline: __select_fallback_rq() checks subset instead
  of masking span
- [Medium] sched/deadline: cpumask_first_and_and() bypasses cpudl and
  capacity checks
- [Medium] sched/deadline: race reading live rd->span in
  dl_task_offline_migration()
- [Medium] sched/deadline: unconditional dl_task_bw_span() in
  select_task_rq_dl()
--

commit a95f48e925410c3b960a9d7246a2bb8e19a68847
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

sched/deadline: Keep a task in the root domain that counts its bandwidth

This commit adds dl_task_bw_span() and dl_task_bw_span_copy() so that
affinity updates, wakeups, fallback selection, and offline migration keep
a SCHED_DEADLINE task on a CPU in the root domain that counts its
bandwidth.

> diff --git a/kernel/sched/core.c b/kernel/sched/core.c
> index 387234aea6042..ce58277538c6a 100644
> --- a/kernel/sched/core.c
> +++ b/kernel/sched/core.c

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
Can cpumask_subset(msk, task_cpu_possible_mask(p)) reject a root domain
span that still has an active 32-bit-capable CPU on asymmetric arm64?

On an arm64 system with arm64_mismatched_32bit_el0, a 32-bit compat
deadline task can belong to a mixed 32-bit/64-bit root domain. When its
last allowed CPU goes offline and cpuset_cpus_allowed_fallback() widens
p->cpus_ptr to cs->cpus_allowed (containing a 32-bit CPU in another root
domain), cpumask_subset() fails because of the 64-bit-only CPU in msk.

__select_fallback_rq() then picks the CPU in the foreign root domain, and
migrate_task_rq_dl() -> dl_task_move_bw() moves the task's bandwidth there
with no admission check. Intersecting msk in place with
cpumask_and(msk, msk, task_cpu_possible_mask(p)) before testing
cpumask_intersects(msk, cpu_active_mask) would keep the task in its own
root domain (commit "sched/deadline: Refuse an offline that moves a task
to another root domain" has a matching cpumask_subset() check in
dl_task_leaves_span()).

> diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
> index 2e66ff6404a50..dc80746497064 100644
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
Can cpumask_first_and(cpu_active_mask, span) migrate a 32-bit compat task
onto a 64-bit-only CPU on arm64 systems with arm64_mismatched_32bit_el0?

Unlike the companion fallback in __select_fallback_rq(), this path does
not restrict the choice to task_cpu_possible_mask(p). If a throttled
32-bit deadline task is in a mixed 32-bit/64-bit root domain and its last
allowed CPU goes offline, dl_task_offline_migration() can pick a
64-bit-only CPU and dl_task_timer() enqueues the task there, causing
SIGILL on return to 32-bit EL0.

Using cpumask_first_and_and(cpu_active_mask, span,
task_cpu_possible_mask(p)) avoids selecting an incompatible CPU.

[Severity: Medium]
Can reading the live rd->span from dl_task_bw_span() race with a
concurrent sched-domain rebuild?

CPU0 (dl_task_timer)                CPU1 (partition_sched_domains_locked)
dl_task_offline_migration(rq_2, p)
  span =3D dl_task_bw_span(p)
    /* returns def_root_domain.span */
                                    dl_bw_rebuild_begin()
                                    detach_destroy_domains()
                                      rq_attach_root(rq_0,
                                                     &def_root_domain)
                                        cpumask_set_cpu(0, rd->span)
  cpumask_first_and(cpu_active_mask,
                    span)  <-- picks housekeeping CPU 0
  set_task_cpu(p, 0)
                                    dl_rebuild_rd_accounting()
                                      dl_task_rebuild_cpu(p)
                                        /* counts p in housekeeping rd */

dl_task_offline_migration() holds p->pi_lock and the offline rq lock,
which does not serialize against rq_attach_root() adding a housekeeping
CPU to def_root_domain.span during a rebuild. Without intersecting
p->cpus_ptr or rechecking dl_bw_rebuild_seq, cpumask_first_and() can
migrate an isolated task onto that housekeeping CPU, and
dl_task_rebuild_cpu() then counts its bandwidth in the housekeeping root
domain with no admission test.

Snapshotting the span into a per-CPU scratch mask via
dl_task_bw_span_copy() after find_lock_later_rq() returns would validate
dl_bw_rebuild_since() before using the mask.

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
> +	if (span && !cpumask_test_cpu(cpu, span)) {

[Severity: Medium]
Does calling dl_task_bw_span() unconditionally in select_task_rq_dl()
regress wakeup latency on standard single-root-domain systems?

On every WF_TTWU wakeup of a multi-CPU deadline task, dl_task_bw_span()
executes smp_load_acquire() and smp_rmb() on dl_bw_rebuild_seq, reads
cpu_rq(p->dl.dl_bw_cpu)->rd from a potentially remote rq cacheline
dirtied on every tick, and reads rd->span from the contended first
cacheline of struct root_domain (shared with rto_count, dlo_count, and
overloaded). Before this change, the common wakeup fast path only read
rq->curr and rq->donor on cpu_rq(cpu).

Gating this check behind a static_branch_unlikely() for multi-root-domain
or isolcpus=3Ddomain configurations, or short-circuiting when
cpu =3D=3D p->dl.dl_bw_cpu, would keep the single-root-domain fast path free
of these barriers and cache misses.

> +		unsigned int in_span;
> +
> +		in_span =3D cpumask_first_and_and(span, p->cpus_ptr, cpu_active_mask);
> +		if (in_span < nr_cpu_ids)
> +			cpu =3D in_span;
> +	}

[Severity: Medium]
Can overwriting cpu with cpumask_first_and_and() bypass cpudl_find() and
capacity filtering on asymmetric CPU capacity systems?

When cpu is outside span, select_task_rq_dl() unconditionally picks the
lowest-numbered active CPU in span & p->cpus_ptr. On an asymmetric system
where lower-numbered CPUs have lower capacity, this can place a
high-utilization deadline task onto an idle under-capacity core that fails
dl_task_fits_capacity().

Because dl_scaled_delta_exec() scales execution time by CPU capacity, a
CPU-bound task can overrun its deadline; start_dl_timer() then returns 0
and update_curr_dl_se() immediately replenishes and re-enqueues it on the
same rq, trapping it on that core across periods.

The same cpumask_first_and_and() fallback in
__set_cpus_allowed_ptr_locked() also defeats cpumask_any_and_distribute(),
piling out-of-span selections onto the lowest-numbered CPU in span during
bulk affinity or cpuset updates.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797008330.gi=
t.mathieu.desnoyers@efficios.com?part=3D33
