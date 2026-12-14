Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268573;
	b=DTgvVHn3QUbyAu8mmtuYhLP1AMNmboINqL21FXf3gusu2Ihky+bMkU2X58FhZS7O/VRx
	 csOewvztzlFv0kWGfFCkBNk5YGtlQn4ZMjsZ/QUGs21GeuPZTnalU8Wjmdhm/JBiOl4+7
	 dlND7oe5IpDOfFj/3CLojfIlDZ9+BkwXhqSZT1RmjX6G7yR8HnLPSiyTHRhiUxJvsr6Dk
	 6YVueWOnL0MGGZhuptCVHylTqBQ4zcDWLtzqk0y2AY5juuZGvMSiwkUQRPT1KTylJCkPU
	 MzaHRZi0JIbkl2/ABwS90zHaT7DCsJejlSsDVONjD5enDjKWP6bETO3Hat68y/6EgOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268573;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=k81o6svuSt4NccYgrCtnySiIcBzxPGhPDjFAF9+4f2Y=;
	b=Qdl3IPCdRKuc0rFQp65AhVOUEswyX80pfCsxtJmLMcvaN2nadKiwLWKdkS4SMR7GULrn
	 MO5X+bhFpcLDBk6fvMvdwG8AjCOSvxAN3L0ILr0WuMOv8714QA6hIZLKTrSR7zd+1DhNZ
	 jOModPtPYBGLhVsXHXC9KLCe6Zm4xNO4HXYtlzQ6ZOUzDIUsC5OL+M/9VNQki3pAJeTmH
	 lJZRFDTNQbRgIFbdedgiSBWWFji2U0i6i3jgMeYQAHJPF9OR/wZcixY9tPyjK4bqwQSGO
	 asTeSgRqGsRZ4k6yj7lr1o6YT2GHPQ9dFp+9n+5jC5csrbiXL2sgxY+9soDklHmLu9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BFzcEg9O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76FD7606A31D;
	Mon, 14 Dec 2026 17:16:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BFzcEg9O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC1151F01564;
	Mon, 14 Dec 2026 17:16:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797268573;
	bh=k81o6svuSt4NccYgrCtnySiIcBzxPGhPDjFAF9+4f2Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BFzcEg9OLzIG0rfqqrYf3WqE+V2rcR1axcVjlFplhD560xreG5sXFEGh6aJV/WqeK
	 N1yDHVksK6op16P07rHUUSyRcjjYtf3NkM4/2DbEWcc1pdy+PKndXTnVLecKmzu4Mv
	 wwziqp0C9QXLT+q9bQ0sbe03Jw4JL6cXjpeOXgQNhqKJPR7CewlcNwIG0p7NUnARRy
	 PQNpyZHn9fEzmrhgYOge9hV6j8mmM6TR4Wln6VR4auwHuoBtLCFGV0i9nBaZwCEe68
	 MnlsaSfeJ11f6XFp17IuDFmIjTmNQ/mldcwDY03qEcG1AtEkwZoYEdxGhxPYUQhVKo
	 kA+bIvOarITPA==
Message-ID: <sashiko-outbox-269130@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 49/58] selftests/sched: Test parameter changes in
 deadline_bw_test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <ab619a5a6c2d55166b78c4e25493869e08e47a8e.1797258820.git.mathieu.desnoyers@efficios.com>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <ab619a5a6c2d55166b78c4e25493869e08e47a8e.1797258820.git.mathieu.desnoyers@efficios.com>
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
Date: Mon, 14 Dec 2026 17:16:12 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] selftests/sched: sub-tick throttling margins fail without
  HRTICK_DL
- [Low] selftests/sched: missing period wait for H in
  constrained_gap_change_running()
- [Low] selftests/sched: redundant monolithic sched/debug scans in
  run_p_cases()
- [Low] selftests/sched: missing headroom check causes KSFT_FAIL on
  valid host limits
--

commit 367bce8154a75cae6609187c9cf236c7a433f6de
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

selftests/sched: Test parameter changes in deadline_bw_test

This commit adds 26 parameter-change test cases to deadline_bw_test and
updates run_p_cases() to wait after each case until total_bw and this_bw
settle back to their pre-case values.

> diff --git a/tools/testing/selftests/sched/deadline/deadline_bw_test.c b/=
tools/testing/selftests/sched/deadline/deadline_bw_test.c
> index 1fbb8546f1c5f..40d9b9e451e9d 100644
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
Can deadline_widened_asleep() fail spuriously when HRTICK_DL is disabled?

HRTICK_DL defaults to false when CONFIG_HRTIMER_REARM_DEFERRED is off (the
default on arm64, arm, and powerpc).  Without it, spinning deadline tasks
are only throttled at scheduler_tick() (4ms at HZ=3D250, 10ms at HZ=3D100),=
 so
T can overrun its 2ms left past the 5000us failure threshold.

The four period_rule_case() tests in pr_t() spin only 1.5ms to 4ms past
their remaining runtime, and constrained_after_job() leaves cmix_a() 0.5ms
before B must finish by 172ms.  Without HRTICK_DL, those six cases can fail
on healthy kernels unless their margins exceed a tick or they skip.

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
Should constrained_after_job() skip rather than fail when the host's
configured limits do not leave 90% free bandwidth on P?

With a partial sched_ext scheduler loaded (!scx_switched_all()),
scx_root_enable() keeps fair_server attached alongside ext_server, leaving
only 85% free on P even under default sysctl settings.  cmix_a() then fails
with EBUSY and reports KSFT_FAIL instead of KSFT_SKIP.

params_swap_overload() has the same issue for its 71% requirement when host
admission or server limits are tightened.  Checking the configured admission
limit minus attached server bandwidths up front would distinguish unmet host
prerequisites from a bandwidth leak.

[ ... ]

> +	if (sem_wait_for(&gap_h_ready, 5000) || gap_h_err) {
> +		sem_post(&gap_h_go);
> +		sem_post(&gap_h_end);
> +		join(h);
> +		goto out;	/* H said why */
> +	}
> +	if (pthread_create(&t, NULL, gap_t, NULL)) {

[Severity: Low]
Does constrained_gap_change_running() need a sleep past H's initial period
before creating T, matching period_rule_case()?

Without sleep_ns(PERIOD + 10 * NSEC_PER_MSEC), T wakes H inside H's first
constrained period (40ms in 45ms).  If startup is delayed under load,
update_dl_revised_wakeup() shrinks H's runtime below its 35ms spin (or
throttles H in its gap), so T is not delayed and fails gap_used_ms > 30.

[ ... ]

> @@ -12265,6 +14440,35 @@ static const struct hp_case {

[ ... ]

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
> @@ -12289,6 +14493,13 @@ static void run_p_cases(void)
>  	for (i =3D 0; i < N_P_CASES; i++) {
>  		const struct p_case *c =3D &p_cases[i];
> +		/* Read sched_debug only for a case that runs: it is slow. */
> +		long long bw0 =3D ok ? total_bw_of(top_cpu(1)) : -1;
> +		long this0[3];
> +		int k, late;
> +
> +		for (k =3D 0; k < 3; k++)
> +			this0[k] =3D ok ? this_bw_of(top_cpu(k + 1)) : -1;

[ ... ]

> @@ -12308,6 +14519,32 @@ static void run_p_cases(void)
> +		late =3D wait_for_step(10000, 10 * NSEC_PER_MSEC, bw_settled(bw0, this=
0));
> +		if (late && bw0 >=3D 0 && total_bw_of(top_cpu(1)) > bw0)
> +			ksft_print_msg("%s: total_bw %lld after the case, %lld before\n",
> +				       c->name, total_bw_of(top_cpu(1)), bw0);

[Severity: Low]
Can run_p_cases() avoid repeatedly scanning the monolithic
/sys/kernel/debug/sched/debug file for every metric and poll iteration?

Each total_bw_of() and this_bw_of() call reopens monolithic sched/debug and
scans from CPU 0 through top_cpu(1..3).  Because print_rq() walks all tasks
for every CPU printed, each open is O(nr_cpus * nr_tasks), and polling
bw_settled() every 10ms across all p_cases[] can push large SMP hosts toward
the 600s suite timeout.

Reading the per-CPU /sys/kernel/debug/sched/cpu/cpuN/debug files (or
collecting all four values in a single pass and reusing them on timeout)
would avoid scanning all preceding CPUs on each check.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797258819.gi=
t.mathieu.desnoyers@efficios.com?part=3D49
