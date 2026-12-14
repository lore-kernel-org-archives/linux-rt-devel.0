Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262630;
	b=s2rYTNChSl9tF1qgRbsV+GzFgnsqclcEXVrEv/amDyZUaPcx+Nm1IFJVUVx5TGoxzkkF
	 KZL+JGnozRl4IcbePZlsowrkdqeZY4ayUiyeo11xqBYAwtH5AGWTK1ZpzTTukz5EGAFaD
	 k9xFPxW5TFwmz8+zNUK5oJEop7IpU0wpop+etfUSlad8EuBq135g4VuEWvvkfXSy/jwIG
	 RQpUqMBDhEgdj5PoAKC8kNWHHys7uwZIfN0xYgMkPRdZ84H4fkcw9gZhvhMJY+p6zo4hw
	 464qfGoPQ6efSYcIjgsYnR/taHLDnzHLzohDYshQ98BisRDTpCcO05kyYCOlEIXjp3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262630;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=l4KWoA1AgWI9Tqg6yFUHj8pTQz/aTbOFEghgvkoWcbQ=;
	b=fLN3dUwfWps0FZGwHl3x3H7y9Zb7XYGvpvMks+WUGu3qJkbvgKublbWg6YIZiM8Q3Xuy
	 F+2HkeZKZvXXfEnrLdS8P0swgrH6fO5/cBlt5FY+IbfM8mR4gjswbdMK4xMZz3EDmMjK1
	 TRbsd/A1fYiiqviO3BO96FNAK0KY3PcjKQM9FaPJQ1OA5OHT0Vr/MPfeEaoH3GiK2hJDy
	 nrCBo+OhkprLh7qX0+zIIribfxhN1zBs6uifvg+YCDK9b12X7TqxNv3rufeHBitOahwxw
	 oWTN+0I7Wz3NdKl+3M8PO8cA8JWIwg16Jebb1uRDxkb4dq1g9iy4l4qs77YGDRAf/vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TZrPrs8s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7165C606A31D;
	Mon, 14 Dec 2026 15:37:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TZrPrs8s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA32F1F01564;
	Mon, 14 Dec 2026 15:37:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797262630;
	bh=l4KWoA1AgWI9Tqg6yFUHj8pTQz/aTbOFEghgvkoWcbQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TZrPrs8sDBmnSM6RQe5xfxzARVJILSO0T+h5rjXSHUiYqJEWkxDT0Wzd87upCg6NO
	 eNdfsKSH1r24RdzLlWHErEIrqfkEp9iNnXe47/Z1SpEZZoSjUUomKPrnYG3DPvtMkD
	 qvB+QMOgDdzO6nB7Ayj0s0ODPU63jWdwuevZFaBIXT7CFGvcsGvD+PmXxGS3X6U8ww
	 MxnZ3u2BsQ9DP5NIAiNQ4iQLluHd942peHIkJsCaopquLrsZ20Ef544fjRIdEpwDOk
	 +8fwwFS7iwR+7NVajHIqXIfAnl7SGHtBjRC/qRIxvsiBg+sAj4748s0JtCgPdOcnE0
	 pG/pIGf8T0GmQ==
Message-ID: <sashiko-outbox-268897@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 16/58] sched/deadline: Admit a sleeping task in the
 root domain it runs in
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <8c0f8b55fd9179bbb927cf019eb91850df9bc5fc.1797258820.git.mathieu.desnoyers@efficios.com>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <8c0f8b55fd9179bbb927cf019eb91850df9bc5fc.1797258820.git.mathieu.desnoyers@efficios.com>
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
Date: Mon, 14 Dec 2026 15:37:09 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] sched/deadline: torn read of dl_bw_cpu and dl_bw_gen in
  dl_task_admit_cpu()
- [Medium] sched/deadline: dl_task_admit_cpu() returns stale dl_bw_cpu
  during rebuild
--

commit 35bc0036a44044d07dd512aaf871137f7261e1ec
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

sched/deadline: Admit a sleeping task in the root domain it runs in

This commit updates dl_task_admit_cpu() and its callers in
__sched_setscheduler() and dl_task_check_affinity() so admission checks
inspect the root domain in which a sleeping task will run rather than the
CPU it last ran on.

> diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
> index 0f57169bf5143..0af8d23fe718a 100644
> --- a/kernel/sched/deadline.c
> +++ b/kernel/sched/deadline.c
> @@ -3714,19 +3714,37 @@ static unsigned int dl_task_root_domain_cpu(struc=
t task_struct *p)

[ ... ]

>  static unsigned int dl_task_admit_cpu(struct task_struct *p)
>  {
> -	if (task_has_dl_policy(p) && p->dl.dl_bw && p->dl.dl_bw_cpu >=3D 0 &&
> -	    p->dl.dl_bw_gen =3D=3D dl_bw_gen)
> -		return p->dl.dl_bw_cpu;
> -	return task_cpu(p);
> +	int rec =3D READ_ONCE(p->dl.dl_bw_cpu);
> +	unsigned int cpu;
> +
> +	if (task_has_dl_policy(p) && READ_ONCE(p->dl.dl_bw) && rec >=3D 0 &&
> +	    READ_ONCE(p->dl.dl_bw_gen) =3D=3D READ_ONCE(dl_bw_gen))
> +		return rec;

[Severity: Medium]
Can dl_task_admit_cpu() return a stale p->dl.dl_bw_cpu paired with a newer
p->dl.dl_bw_gen on lockless callers?

On arm64, compat_elf_check_arch() calls dl_task_check_affinity() with
preemption enabled and no scheduler or rebuild locks held.  Writers such as
dl_add_task_root_domain() update p->dl.dl_bw_cpu before p->dl.dl_bw_gen
without release ordering, while dl_task_admit_cpu() reads p->dl.dl_bw_cpu
before checking p->dl.dl_bw_gen:

CPU0 (compat_elf_check_arch)      CPU1 (dl_add_task_root_domain)
rec =3D READ_ONCE(p->dl.dl_bw_cpu)
  /* reads stale CPU 1 */
                                  p->dl.dl_bw_cpu =3D 2
                                  WRITE_ONCE(p->dl.dl_bw_gen, G)
READ_ONCE(p->dl.dl_bw_gen) =3D=3D G
  return rec                      <-- returns stale CPU 1

Even without preemption, arm64 can reorder these loads and stores without
acquire/release pairing.  dl_task_check_affinity() then checks the wrong
root_domain->span (such as an offlined CPU's def_root_domain), which can
either fail a valid 32-bit execve() with -ENOEXEC or let a SCHED_DEADLINE
task bypass the check and get restricted to a subset of its active root
domain.

Pairing smp_store_release() on p->dl.dl_bw_gen writes with checking
smp_load_acquire(&p->dl.dl_bw_gen) =3D=3D READ_ONCE(dl_bw_gen) before readi=
ng
p->dl.dl_bw_cpu would prevent the torn read without needing locks in
execve().

[ ... ]

> diff --git a/kernel/sched/syscalls.c b/kernel/sched/syscalls.c
> index c56c2b8fe41c3..107d640f7a9d0 100644
> --- a/kernel/sched/syscalls.c
> +++ b/kernel/sched/syscalls.c

[ ... ]

> @@ -1228,9 +1245,13 @@ int dl_task_check_affinity(struct task_struct *p, =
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
Can dl_task_check_affinity() inspect a stale root domain during a
sched-domain rebuild?

In partition_sched_domains_locked(), build_perf_domains() and
update_sched_domain_debugfs() run after root domains are rebuilt and before
dl_rebuild_rd_accounting() increments dl_bw_gen.  On arm64 with
allow_mismatched_32bit_el0, relax_compatible_cpus_allowed_ptr() and
compat_elf_check_arch() call dl_task_check_affinity() without cpuset_mutex
or dl_accounting_mutex, so p->dl.dl_bw_gen =3D=3D dl_bw_gen still holds and
dl_task_admit_cpu() returns the stale recorded CPU:

CPU0 (execve)                     CPU1 (partition_sched_domains_locked)
                                  detach_destroy_domains()
                                  build_sched_domains()
                                    /* rec now in def_root_domain */
                                  build_perf_domains()
                                  update_sched_domain_debugfs()
relax_compatible_cpus_allowed_ptr()
  __sched_setaffinity()
    dl_task_check_affinity()
      dl_task_admit_cpu()         <-- returns stale rec, -EBUSY
                                  dl_rebuild_rd_accounting()
                                    dl_clear_root_domains()

During that sleepable window, if the recorded CPU was offlined into
def_root_domain or moved to another partition,
relax_compatible_cpus_allowed_ptr() gets -EBUSY, hits WARN_ON_ONCE(ret),
and leaves affinity unrestored on 64-bit execve() (and
compat_elf_check_arch() can spuriously fail 32-bit execve() with -ENOEXEC
or bypass admission control).

Checking !dl_bw_rebuilding() in dl_task_admit_cpu() (as introduced later in
this series in commit "sched/deadline: Count a task in the root domain it
runs in at a rebuild") would fall back to task_cpu(current), which is
already attached to the new root domain.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797258819.gi=
t.mathieu.desnoyers@efficios.com?part=3D16
