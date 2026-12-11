Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797010693;
	b=Jwb19Qwlm7OPoxpvC0DLLBh9Nk+1OqSh1qndl2ocpb8U0nRDJO/gmE+IiUebPu2lH/mF
	 9JiUtpnsMIcjIBuS3F6fVn7AZGcK3FZQ0FRzSoaVJ6jRiCaYmPZxS0LeOg6SjewdsP4qF
	 iAd6Lo5G11JuoGQcWlAIRevANlVYr8OzhQG9IeHHlMspszN6RmEXE4q58ELcbpXIxGNlQ
	 7qA/vMEVjxMM1WKT7MK4Wglon00jTpv7bm1gItikXK45FSR0dRkoIWCEiyb/wtCFgEZ1P
	 RoBxW7HCrnEwEWX2+Vs0BDe7c484erU2rCD2hkI47jwSrfHH3B7G0RL7mzhqa4NAAmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010693;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jt1XhbZ5/r2KoeetV7DtFZ3YWPSVtrOvjQdl+3M80zE=;
	b=kZR+jGl6mKl053B7NjiJgzOY2rRmLk8migd6kD0nvCOjT+BCErvLWRY7jv+3bMr8veFq
	 aI4psmq8l9RRsGH0jCvGGPSvzbTA4zLxM/KjJTzmlGmF35xAWJF+fUg9XcsRQ32iDYSG7
	 bPggxz+rlYnvyb/DI89ZhVMzuYO5JzrZkqDw//BKLPZaS3mNDtY6LC2QOjk6V5h3qWGx8
	 aWtvmOFsPjqlbyIH/DTnkP2TP7JGkIyIiRwZRtfe07phI4lPpteN7iT/ZoqMKwnvfVtIY
	 HT7phu+/xY9Dz/Rids8olhnTxMrkICVZkNLiKmThw9N46YhXH1mGp9+iUpi2ryDLR4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aTOI47R6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CB13606A334;
	Fri, 11 Dec 2026 17:38:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aTOI47R6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A12AC1F01564;
	Fri, 11 Dec 2026 17:38:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797010692;
	bh=jt1XhbZ5/r2KoeetV7DtFZ3YWPSVtrOvjQdl+3M80zE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aTOI47R6aLkYvSPUqFJ/RPV2b8lqc3cpRIV9FEwkJbXW2IB/gulHmuNatpDbIkWvL
	 pDKoxz/EYH3wVjn727Y7ktvgO+kGGNIHF7/2kDxGA/p1Wsh2SNKehR3RcB/Kmcb8x4
	 vhLQFQRLpMPVRbBNTfJIs0/Ys8E04r/rI2EUvfFk3vT0wv6VxvLY0rGox/cznEdtIk
	 f1HNfKU8hTWajUuw1B51zXAteAriSai78zU4jtgCJBLpuBIuxGTeDH16EBOXDDceP6
	 XjVAr75BSCpIxudJLU2wXYofo6no4J6UOgDh9dzpTRJYkKW7WM56L7LHDTUMoTCjh6
	 Ti3/DfLAY0YoA==
Message-ID: <sashiko-outbox-264153@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 16/58] sched/deadline: Admit a sleeping task in the
 root domain it runs in
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <86f4bbe48d05343b030299fe3b825efa0db7c4b8.1797008330.git.mathieu.desnoyers@efficios.com>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com>
 <86f4bbe48d05343b030299fe3b825efa0db7c4b8.1797008330.git.mathieu.desnoyers@efficios.com>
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
Date: Fri, 11 Dec 2026 17:38:12 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] sched/deadline: stale dl_bw_cpu read order in
  dl_task_admit_cpu()
- [Medium] sched/deadline: dl_task_admit_cpu() returns stale dl_bw_cpu
  during rebuild
- [Medium] sched/deadline: TOCTOU root-domain mismatch in
  __sched_setscheduler()
- [Low] sched/deadline: unmarked concurrent reads in dl_task_admit_cpu()
--

commit ba9272a1b0671eb82779c2bd03793c971da840f8
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

sched/deadline: Admit a sleeping task in the root domain it runs in

This commit updates dl_task_admit_cpu() to fall back to an active CPU in
the task's affinity mask when task_cpu(p) is offline or outside the mask,
and uses it in __sched_setscheduler() and dl_task_check_affinity()
instead of rq->rd or task_rq(p)->rd.

> diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
> index 393841ada4275..dc45753f811eb 100644
> --- a/kernel/sched/deadline.c
> +++ b/kernel/sched/deadline.c
> @@ -3714,19 +3714,37 @@ static unsigned int dl_task_root_domain_cpu(struc=
t task_struct *p)
>  }
> =20
>  /*
> - * Return a CPU of the root domain that admits new parameters for @p, in
> - * sched_dl_overflow(). It is the CPU recorded with the bandwidth of a
> - * deadline task, if that bandwidth is counted and not 0. Else it is the
> - * CPU @p is on. The caller holds the rq lock of @p. It also holds
> - * cpuset_mutex, or dl_accounting_mutex without cpusets. So no rebuild
> - * writes the record meanwhile.
> + * Return a CPU of the root domain in which @p will run, to admit new
> + * parameters for @p. A sleeping task can still be on a CPU out of its
> + * mask, or offline. So for a deadline task whose bandwidth is counted
> + * and not 0, return the CPU recorded with it. Else return the CPU of @p
> + * if it is active and in its mask. Else return an active CPU of that
> + * mask, or the CPU of @p if the mask has none.
> + *
> + * sched_setattr() holds the rq lock of @p. It also holds cpuset_mutex, =
or
> + * dl_accounting_mutex without cpusets. So no rebuild writes the record
> + * meanwhile. sched_setaffinity() holds the rq lock of @p, and may hold
> + * neither mutex. A rebuild can then write the record while it is read,
> + * but a rebuild writes only valid CPUs. On arm64, compat_elf_check_arch=
()
> + * holds no lock at all. A policy change or a release of the bandwidth c=
an
> + * then write -1 meanwhile. So read the record once.
>   */
>  static unsigned int dl_task_admit_cpu(struct task_struct *p)
>  {
> -	if (task_has_dl_policy(p) && p->dl.dl_bw && p->dl.dl_bw_cpu >=3D 0 &&
> +	int rec =3D READ_ONCE(p->dl.dl_bw_cpu);
> +	unsigned int cpu;
> +
> +	if (task_has_dl_policy(p) && p->dl.dl_bw && rec >=3D 0 &&
>  	    p->dl.dl_bw_gen =3D=3D dl_bw_gen)
> -		return p->dl.dl_bw_cpu;
> -	return task_cpu(p);
> +		return rec;
> +	cpu =3D task_cpu(p);
> +	if (!cpumask_test_cpu(cpu, &p->cpus_mask) || !cpu_active(cpu)) {
> +		unsigned int other =3D cpumask_first_and(cpu_active_mask, &p->cpus_mas=
k);
> +
> +		if (other < nr_cpu_ids)
> +			cpu =3D other;
> +	}
> +	return cpu;
>  }

[Severity: Medium]
Can dl_task_admit_cpu() return a stale pre-rebuild dl_bw_cpu when called
locklessly from arm64 compat_elf_check_arch()?

Writers such as dl_add_task_root_domain() store p->dl.dl_bw_cpu before
p->dl.dl_bw_gen without release ordering, while dl_task_admit_cpu() loads
p->dl.dl_bw_cpu before checking p->dl.dl_bw_gen =3D=3D dl_bw_gen without
acquire ordering:

CPU0 (compat_elf_check_arch)      CPU1 (dl_rebuild_rd_accounting)
                                  dl_clear_root_domains()
                                    dl_bw_gen =3D G
dl_task_admit_cpu(current)
  rec =3D READ_ONCE(dl_bw_cpu)
    (stale CPU1, now offline)
                                  dl_add_task_root_domain(current)
                                    p->dl.dl_bw_cpu =3D 2
                                    WRITE_ONCE(p->dl.dl_bw_gen, G)
  p->dl.dl_bw_gen =3D=3D dl_bw_gen
    (G =3D=3D G, returns stale 1)     <-- checks def_root_domain

Even without preemption, arm64 can reorder these accesses without
release/acquire pairing.  dl_task_check_affinity() then checks the
offline CPU's def_root_domain instead of current's active root domain,
causing a valid 32-bit execve() to fail with -ENOEXEC or letting a
SCHED_DEADLINE task bypass the affinity check.

[Severity: Low]
Can the plain reads of p->dl.dl_bw, p->dl.dl_bw_gen, and dl_bw_gen in
dl_task_admit_cpu() cause data races now that dl_task_check_affinity()
calls it?

relax_compatible_cpus_allowed_ptr() reaches dl_task_check_affinity()
without cpuset_mutex or dl_accounting_mutex, racing on dl_bw_gen against
dl_clear_root_domains().  arm64 compat_elf_check_arch() holds no
scheduler locks and also races on p->dl.dl_bw_gen and p->dl.dl_bw
against dl_add_task_root_domain(), __dl_clear_params(), and the plain
write in __setparam_dl().

Using READ_ONCE() for these fields (and WRITE_ONCE() in __setparam_dl())
avoids KCSAN data races.

Separately, the comment above dl_task_admit_cpu() states that a rebuild
can write the recorded CPU while the rq lock is held, whereas
dl_add_task_root_domain() acquires p->pi_lock and it is global dl_bw_gen
in dl_clear_root_domains() that mutates without p->pi_lock or rq->__lock.

> diff --git a/kernel/sched/syscalls.c b/kernel/sched/syscalls.c
> index c56c2b8fe41c3..7d8b19020c574 100644
> --- a/kernel/sched/syscalls.c
> +++ b/kernel/sched/syscalls.c
> @@ -664,15 +664,22 @@ int __sched_setscheduler(struct task_struct *p,
>  #endif /* CONFIG_RT_GROUP_SCHED */
>  		if (dl_bandwidth_enabled() && dl_policy(policy) &&
>  				!(attr->sched_flags & SCHED_FLAG_SUGOV)) {
> -			struct root_domain *rd =3D rcu_dereference_root_domain(rq->rd);
> +			/*
> +			 * Test the root domain in which @p will run. A
> +			 * sleeping task can still be on a CPU of another
> +			 * root domain.
> +			 */
> +			struct root_domain *rd =3D
> +				rcu_dereference_root_domain(cpu_rq(dl_task_admit_cpu(p))->rd);
> +			cpumask_t *span =3D rd->span;
> =20
>  			/*
>  			 * Don't allow tasks with an affinity mask smaller than
>  			 * the entire root_domain to become SCHED_DEADLINE. We
>  			 * will also fail if there's no bandwidth available.
>  			 */
> -			if (!cpumask_subset(rd->span, &p->cpus_mask) ||
> -			    rq->rd->dl_bw.bw =3D=3D 0) {
> +			if (!cpumask_subset(span, &p->cpus_mask) ||
> +			    rd->dl_bw.bw =3D=3D 0) {
>  				retval =3D -EPERM;
>  				goto unlock;
>  			}

[Severity: Medium]
Can a concurrent CPU hotplug cause __sched_setscheduler() and
sched_dl_overflow() to admit a task against different root domains?

__sched_setscheduler() calls dl_task_admit_cpu(p) here to check
cpumask_subset(span, &p->cpus_mask), and sched_dl_overflow() calls it a
second time without cpus_read_lock().  Meanwhile, sched_cpu_deactivate()
updates cpu_active_mask before taking cpuset_mutex or dl_accounting_mutex:

CPU0 (sched_setattr)              CPU1 (sched_cpu_deactivate(0))
dl_task_admit_cpu(p) -> 0
  checks def_root_domain ({0})
  subset of cpus_mask {0,1} (ok)
                                  set_cpu_active(0, false)
sched_dl_overflow(p)
  dl_task_admit_cpu(p) -> 1
  admits p into rd_hk ({1,2})     <-- cpus_mask {0,1} not superset

A sleeping task with cpus_mask {0,1} can be permanently admitted into a
root domain spanning {1,2}, violating global-EDF admission control.  If
the last active CPU in p->cpus_mask is deactivated between the two calls,
the second call also falls back to an out-of-mask task_cpu(p) and charges
an unrelated sibling root domain.

Computing the admission CPU once in __sched_setscheduler() and passing it
to sched_dl_overflow() (and rejecting admission when p->cpus_mask has no
active CPU) would keep both checks on the same root domain.

[ ... ]

> @@ -1228,9 +1237,13 @@ int dl_task_check_affinity(struct task_struct *p, =
const struct cpumask *mask)
>  	 * if admission test is enabled, we only admit -deadline
>  	 * tasks allowed to run on all the CPUs in the task's
>  	 * root_domain.
> +	 *
> +	 * That is the root domain in which @p will run. dl_task_admit_cpu()
> +	 * gives a CPU of it, as for sched_setattr().
>  	 */
> +	cpu =3D dl_task_admit_cpu(p);
>  	guard(rcu)();
> -	if (!cpumask_subset(rcu_dereference_root_domain(task_rq(p)->rd)->span, =
mask))
> +	if (!cpumask_subset(rcu_dereference_root_domain(cpu_rq(cpu)->rd)->span,=
 mask))
>  		return -EBUSY;
> =20
>  	return 0;

[Severity: Medium]
Can dl_task_check_affinity() inspect a stale root domain while a
sched-domain rebuild is in progress?

During partition_sched_domains_locked(), build_sched_domains() attaches
active CPUs to the new root domain and leaves offlined CPUs in
def_root_domain, then build_perf_domains() and
update_sched_domain_debugfs() run before dl_rebuild_rd_accounting()
increments dl_bw_gen and updates p->dl.dl_bw_cpu.

Throughout that window, p->dl.dl_bw_gen =3D=3D dl_bw_gen still holds, so
dl_task_admit_cpu() returns the stale recorded CPU instead of
task_cpu(p):

CPU0 (64-bit execve)              CPU1 (partition_sched_domains_locked)
                                  build_sched_domains()
                                    (rec moved to def_root_domain
                                     or another partition)
                                  build_perf_domains() / debugfs
relax_compatible_cpus_allowed_ptr()
  __sched_setaffinity()
    dl_task_check_affinity()
      dl_task_admit_cpu() -> rec  <-- wrong rd->span, returns -EBUSY
  WARN_ON_ONCE(ret)
                                  dl_rebuild_rd_accounting()

Previously, task_rq(current)->rd already pointed to the new root domain.
Now, on arm64 with allow_mismatched_32bit_el0, a 64-bit execve() from a
SCHED_DEADLINE task hits WARN_ON_ONCE(ret) in
relax_compatible_cpus_allowed_ptr() and leaves its affinity unrestored.

A 32-bit execve() via compat_elf_check_arch() can likewise spuriously
fail or bypass admission control.  Falling back from rec when a rebuild
is in progress or when rec is no longer active and in p->cpus_mask would
avoid this for lockless callers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797008330.gi=
t.mathieu.desnoyers@efficios.com?part=3D16
