Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797012815;
	b=IE1hv6eZghk3DWPToaNSI8H7+aVT3y7xoIzU8QNPvDElZPv3VCpWK+yAVZJRdrnDpn5n
	 6SWZNz/9QWDWKW+de5Lk29A3nlfcPKCmSBXEvAceknqp36mb5MRPSCVpr6KFFkeOvr63l
	 BVvJrSjFz4XXEEMX3WvI4okJRbZ2C8kdopBQEWdoGxSf1WUwbxLE84FDQeRxIpVcJVCB3
	 2gzFtv4IX5UU3myrO83oOcoExyXrm1+dSAywFQgrbFmBDSNfxIoGAdVyNqIB7dKuj76Ik
	 KWKfi4PP9tY9URZwsdrtHCguOlXplrQZ6rLqGY5ClMwrytgQYRJq0WA3t/XrstOll1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012815;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=X24kt6TJQ3JhwlDNrJq2ipmLkXdPONde55w95tfoQEo=;
	b=XC2QW8oxfd2zy0h05JLHbiFq+PIFAduXX1vCwQOy4CjIgHBz/rwxoPj9uc11KpLOk9Qz
	 PZrYE+tRsc4LqOxrMF9Mj3MIJDx3JMKpOeYo+W9LyYiNSHaclevefT7YPwOCRjjVrjrwC
	 NZdlh15zjvX//GNXQY4n1xMhinsZi+GAs+gn5MbEA/xgq/5UROdHzYjs7jnj8oP1OdKhw
	 IPlkV0v/yu9NKfvVnlOYDIBfAtlHdglPqLLfjV8YeiBLV23C+nVnQ5KsL0sjWMWMY/AEj
	 ATz+skLjdZk+G1Vmwn8kpMXMxJxVjaluBSqZTW+Yn0/SlfjKrhdJ8x3zd3dGmqLehDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=igaBuu0C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D389606A31A;
	Fri, 11 Dec 2026 18:13:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=igaBuu0C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 780A31F01562;
	Fri, 11 Dec 2026 18:13:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797012814;
	bh=X24kt6TJQ3JhwlDNrJq2ipmLkXdPONde55w95tfoQEo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=igaBuu0CNkMtmWGTsMlV45WVcewHV9spI9TVfBF/GD2KoV9DBm8noj3+x7NfTE60z
	 ZVhzybvdbsct0JAtYQW9tM0/1lrSQjLTxQeVM6ywfMz0ogSeZhwrT0sC9nLrLDii+N
	 IwGOgAssY8ZVP169M/kbkak5nBFfcl4aYj2h/5nLvBfDDcFOzdozPiVfhk0aQfXce9
	 nSKpZNBpIV1NssBpje4zJFmOAK9BIXvz9wmULqrtySHj+Nb0gVPD9M0W8jN4c9HCsb
	 UdpqtEtMKErWUEAKqgFW111OlXTqdRvRLThSHT1UyIgUyV+72Nhv7jpWz/aarfLtd3
	 4hGLdkox3Hu5A==
Message-ID: <sashiko-outbox-264251@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 49/58] selftests/sched: Test parameter changes in
 deadline_bw_test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <5190288ea0263eb20345fb2553721f7ea1a3ca7b.1797008330.git.mathieu.desnoyers@efficios.com>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com>
 <5190288ea0263eb20345fb2553721f7ea1a3ca7b.1797008330.git.mathieu.desnoyers@efficios.com>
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
Date: Fri, 11 Dec 2026 18:13:34 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] selftests/sched: sub-tick throttling margins fail without
  HRTICK_DL
- [Low] selftests/sched: redundant monolithic sched/debug scans in
  run_p_cases()
- [Low] selftests/sched: reenter_pi_blocked_in_gap() fails on
  !CONFIG_FUTEX_PI
- [Low] selftests/sched: missing bandwidth capacity check causes
  KSFT_FAIL
--

commit 7f530c83845af9d1a5e17b398e0bf798a37c42fd
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

selftests/sched: Test parameter changes in deadline_bw_test

This commit adds 26 parameter-change test cases to deadline_bw_test and
waits in run_p_cases() for total_bw and this_bw to settle after each
case.

> diff --git a/tools/testing/selftests/sched/deadline/deadline_bw_test.c b/=
tools/testing/selftests/sched/deadline/deadline_bw_test.c
> index 4b87e799cedfb..f5542a8e1753c 100644
> --- a/tools/testing/selftests/sched/deadline/deadline_bw_test.c
> +++ b/tools/testing/selftests/sched/deadline/deadline_bw_test.c

[ ... ]

> @@ -1909,130 +2012,1883 @@ static int deboost_keeps_own_runtime(void)

[ ... ]

> +	if (widen_used_us >=3D 5000) {
> +		ksft_print_msg("T got %lld us before its deadline, with 2ms left\n",
> +			       (long long)widen_used_us);
> +		goto out;
> +	}

[Severity: Medium]
Can deadline_widened_asleep() and five other new cases fail spuriously
when HRTICK_DL is disabled?

In kernel/sched/features.h, HRTICK_DL defaults to false whenever
CONFIG_HRTIMER_REARM_DEFERRED is not enabled, which is the default on
arm64, arm, and powerpc.  Without HRTICK_DL, a running SCHED_DEADLINE
task is only throttled on scheduler_tick() (every 4ms at HZ=3D250 or 10ms
at HZ=3D100).

Here T wakes with 2ms of runtime left, so a one-tick overrun lets it run
about 6ms at HZ=3D250 (or 12ms at HZ=3D100) and trip the 5000us threshold.
The same sub-tick margin affects pr_t() in period_shrunk_running(),
period_grown_running(), period_grown_untouched(), and
runtime_raised_waited() (1.5ms to 4ms overshoot), as well as
constrained_after_job() (where A's overrun at HZ=3D100 pushes B past the
172ms threshold).

Scaling these periods and margins above a tick, or skipping when
HRTICK_DL is off, would avoid false failures on those kernels.

[ ... ]

> +	if (sem_wait_for(&cmix_b_ready, 5000) || cmix_b_err) {
> +		cmix_stop =3D 1;
> +		sem_post(&cmix_go);
> +		join(b);
> +		/*
> +		 * A and B take 90% of P's CPU. The default limits leave
> +		 * just that: 95% for deadline tasks, less 5% for the fair
> +		 * server. On EBUSY, the case still fails and does not
> +		 * skip: a leak of bandwidth by an earlier case also causes
> +		 * EBUSY.
> +		 */
> +		goto out;	/* B said why */
> +	}

[Severity: Low]
Should constrained_after_job() and params_swap_overload() check the
configured bandwidth headroom up front and skip when the host leaves too
little room?

main() only checks that sched_rt_runtime_us is non-negative, while
constrained_after_job() needs 90% of P's CPU and params_swap_overload()
needs 71%.  With a partial sched_ext scheduler loaded
(SCX_OPS_SWITCH_PARTIAL), both fair_server and ext_server stay attached
at 5% each, leaving only 85% free on default limits so cmix_a() gets
-EBUSY and reports KSFT_FAIL instead of KSFT_SKIP.

Checking sched_rt_runtime_us, sched_rt_period_us, and the configured
server bandwidths before starting the tasks would skip on unmet host
configuration while still failing if -EBUSY is hit due to an earlier
leak.

[ ... ]

> +	rb2_t_locking =3D 1;
> +	if (syscall(SYS_futex, &rb2_pi, FUTEX_LOCK_PI | FUTEX_PRIVATE_FLAG,
> +		    0, NULL, NULL, 0)) {
> +		ksft_print_msg("FUTEX_LOCK_PI: %s\n", strerror(errno));
> +		set_other(0);
> +		return (void *)1;
> +	}

[ ... ]

> +	err =3D pthread_mutexattr_init(&a);
> +	if (!err) {
> +		err =3D pthread_mutexattr_setprotocol(&a, PTHREAD_PRIO_INHERIT);
> +		if (!err)
> +			err =3D pthread_mutex_init(&m, &a);
> +		if (!err)
> +			pthread_mutex_destroy(&m);
> +		pthread_mutexattr_destroy(&a);
> +	}
> +	if (err) {
> +		ksft_print_msg("no priority inheritance mutex: %s\n", strerror(err));
> +		return KSFT_SKIP;
> +	}

[Severity: Low]
Does this pthread_mutex_init() probe fail to detect !CONFIG_FUTEX_PI on
glibc?

On glibc, pthread_mutex_init() with PTHREAD_PRIO_INHERIT runs purely in
userspace without issuing FUTEX_LOCK_PI, so it returns 0 even when
CONFIG_FUTEX_PI is disabled.  rb2_t() then hits -ENOSYS on FUTEX_LOCK_PI
and exits without setting rb2_t_locking negative, so
reenter_pi_blocked_in_gap() stalls for the full 1000ms wait_for()
timeout and reports KSFT_FAIL instead of KSFT_SKIP.

Probing FUTEX_LOCK_PI directly and setting rb2_t_locking negative on
error in rb2_t() would avoid both the 1s stall and the false failure.

[ ... ]

> @@ -12177,6 +14352,35 @@ static const struct hp_case {
> =20
>  #define N_HP_CASES	((int)ARRAY_SIZE(hp_cases))
> =20
> +/*
> + * Return the this_bw of the runqueue of @cpu, or -1 if sched_debug does
> + * not show it.
> + */
> +static long this_bw_of(int cpu)
> +{
> +	long this_bw, running_bw;
> +
> +	return rq_bw_of(cpu, &this_bw, &running_bw) ? -1 : this_bw;
> +}
> +
> +/*
> + * Return 1 if total_bw, and the this_bw of the three CPUs that
> + * random_mix() checks, are at @bw0 and @this0[] or lower. Return 0 if
> + * not. Skip a value of -1: sched_debug does not show it.
> + */
> +static int bw_settled(long long bw0, const long this0[3])
> +{
> +	int k;
> +
> +	if (bw0 >=3D 0 && total_bw_of(top_cpu(1)) > bw0)
> +		return 0;
> +	for (k =3D 0; k < 3; k++) {
> +		if (this0[k] >=3D 0 && this_bw_of(top_cpu(k + 1)) > this0[k])
> +			return 0;
> +	}
> +	return 1;
> +}
> +
>  /* Run the cases of p_cases[], each with a P made anew. */
>  static void run_p_cases(void)
>  {
> @@ -12201,6 +14405,13 @@ static void run_p_cases(void)
>  	}
>  	for (i =3D 0; i < N_P_CASES; i++) {
>  		const struct p_case *c =3D &p_cases[i];
> +		/* Read sched_debug only for a case that runs: it is slow. */
> +		long long bw0 =3D ok ? total_bw_of(top_cpu(1)) : -1;
> +		long this0[3];
> +		int k, late;
> +
> +		for (k =3D 0; k < 3; k++)
> +			this0[k] =3D ok ? this_bw_of(top_cpu(k + 1)) : -1;
> =20
>  		if (ok && make_p()) {
>  			remove_p();
> @@ -12220,6 +14431,32 @@ static void run_p_cases(void)
>  			ret =3D c->fn();
>  		remove_p();
>  		server_restore();
> +		/*
> +		 * A task of the case can keep its bandwidth counted after
> +		 * it exits, until its 0-lag time. A debt puts that time
> +		 * later. Wait for that time, so that the next case starts
> +		 * from the same total_bw. The wait ends at a lower total_bw
> +		 * too. A case that dropped a bandwidth leaves total_bw lower
> +		 * until the next rebuild. Waiting for the old value would
> +		 * then take the whole 10s.
> +		 *
> +		 * this_bw can keep a bandwidth that total_bw no longer
> +		 * counts. A task moved to another cpuset while it sleeps
> +		 * leaves its bandwidth in the this_bw of its old CPU until
> +		 * it wakes up or dies. So the same wait also checks the
> +		 * this_bw of the three CPUs that random_mix() checks.
> +		 */
> +		late =3D wait_for_step(10000, 10 * NSEC_PER_MSEC, bw_settled(bw0, this=
0));
> +		if (late && bw0 >=3D 0 && total_bw_of(top_cpu(1)) > bw0)
> +			ksft_print_msg("%s: total_bw %lld after the case, %lld before\n",
> +				       c->name, total_bw_of(top_cpu(1)), bw0);
> +		for (k =3D 0; late && k < 3; k++) {
> +			int cpu =3D top_cpu(k + 1);
> +
> +			if (this0[k] >=3D 0 && this_bw_of(cpu) > this0[k])
> +				ksft_print_msg("%s: this_bw of CPU %d %ld after the case, %ld before=
\n",
> +					       c->name, cpu, this_bw_of(cpu), this0[k]);
> +		}

[Severity: Low]
Can these repeated full scans of /sys/kernel/debug/sched/debug inflate
test runtime on large SMP systems?

Both total_bw_of() and rq_bw_of() open the monolithic sched/debug file
and scan from CPU 0 through top_cpu(1..3), where print_rq() walks
for_each_process_thread() per CPU.  run_p_cases() does four separate
scans before every case, up to four scans every 10ms in bw_settled(),
and up to eight more on timeout, which can threaten the 600s kselftest
timeout on systems with many CPUs and threads.

Reading the per-CPU /sys/kernel/debug/sched/cpu/cpuN/debug files (or
collecting all four values in a single pass and reusing them for the
timeout messages) would avoid the redundant scans.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797008330.gi=
t.mathieu.desnoyers@efficios.com?part=3D49
