Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011963;
	b=1gDoS8hUBKpzNsQF5hwUID5wl1C1xs3n19k0qr2FnteKsu7/xX/q6G5sMVkEz3DVBGij
	 AEwr1MgOwdhyCfySRbGLwyt7mEKxAfDUzDYAoc1+BHflIIZAlhu4M78O2SkDambR0uJwu
	 xWcLiGB2W32/Yz7+DodH8Zc6kqjpMTK4pmzKwaKC5S624fEGpxSV6ig8VW1x3IGJ5p+HZ
	 w/uikAxdUoUencPG3m5uXBfON0VrOIRm08qrGwRWqtn3ncPpzDZwwqoV6s1+hWNoazsS8
	 JjFyhlw+BTbsIOcdDJMTZCjoxBXfVO1YhPWFscDdIvr9GKpxggGF+N1VjT3/UPlbwSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011963;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NWzzlp4t5XFmVFT7ajCBva/mOFy7lip/O+bvC3T2Bqw=;
	b=JuxE69hNFVRDvZhnm5zsSIO4R6ostTvXKlocW6N42x875D5IOAv0jtHNwHNgXmIAwgCY
	 Dxg7H6OyuXeFzILYASg7lQzDWfp6SFPUHNGbRa2FQdjzAPrWAQJHsy/7qdwCUsQo/sqRv
	 Ck+UX65+j4+856qfxHUc6A68XpIJvL4PAYmgU0KRCxxIX93QS16E9JISoxY4ia7najjOr
	 aXwHwKpK+uXUMMdmgxVdIZkcrxIpkHGEY5VpHmlALDqpBWdJbx/kTCxURqMJOKvQK0FN4
	 EmKNZHWCfuDNYd3W+O+dfKihkD8lLIaF+z9jMySr3NEA2x94PlR2Hn6oapxZer8n1SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jdSRpwVl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3220606A31A;
	Fri, 11 Dec 2026 17:59:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jdSRpwVl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 715FF1F01562;
	Fri, 11 Dec 2026 17:59:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797011962;
	bh=NWzzlp4t5XFmVFT7ajCBva/mOFy7lip/O+bvC3T2Bqw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jdSRpwVl+VtU1wBFiEKC9i1gorG7cOJP/xyFWuTWlSn6xLATc0HG1XYHU7GWe7f5C
	 wwX66916zRKFA+cXVQH8j83u5xO2ufnOgED3lKUBRfizY8nyI/BaEbY+s2SvXvYgdT
	 u8ShxCPbK2X+A8WDjt8vgTMSzyM0WVW7cxoq/K3kG9uaSGbjZ2ROHWt+J4MmLyVaG1
	 NH15cQAPGPFooD0Y8y4900M90Y4AVJmJfgKd7oatNmXZVQ+FCr9no6wDn5PmsRdDzP
	 F06CtEEkbydJoAweMRj3302HKTSWsq2ugRcnx+z6murflYFpaouVa1svY01sDUQ7tZ
	 e/J/0IUNQIiHw==
Message-ID: <sashiko-outbox-264199@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 39/58] selftests/sched: Test the root domain of a
 task in deadline_bw_test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <83d38f03e3187414b938c8270f799ac72033abae.1797008330.git.mathieu.desnoyers@efficios.com>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com>
 <83d38f03e3187414b938c8270f799ac72033abae.1797008330.git.mathieu.desnoyers@efficios.com>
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
Date: Fri, 11 Dec 2026 17:59:22 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Low] selftests/sched: partition_has() substring check hides skip
  reasons
- [Low] selftests/sched: spin_offline() 90% runtime leaves 1/2^20 margin
  on 2 isolcpus
- [Low] selftests/sched: hotplug_server_refused() turns probe() error
  into KSFT_SKIP
- [Low] selftests/sched: new deadline_bw_test cases duplicate existing
  helpers
- [Low] selftests/sched: gives_back_case() omits live total_bw check and
  misformats errors
- [Low] selftests/sched: silent KSFT_SKIP paths without reason messages
  in deadline_bw_test
- [Low] selftests/sched: fallback_case() duplicates cs_setup() and
  cs_cleanup()
--

commit 256e7c903a7db2022c772a8e29121055be2d8993
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

selftests/sched: Test the root domain of a task in deadline_bw_test

This commit adds 43 test cases to deadline_bw_test covering CPU hotplug,
cpuset writes, partition roots, and isolcpus=3Ddomain to verify that
SCHED_DEADLINE tasks remain in the root domain accounting their bandwidth.

Link: https://lore.kernel.org/r/20261108145744.1532128-1-mathieu.desnoyers@=
efficios.com

> diff --git a/tools/testing/selftests/sched/deadline/deadline_bw_test.c b/=
tools/testing/selftests/sched/deadline/deadline_bw_test.c
> index be4a0b7193a90..b4a19596053ad 100644
> --- a/tools/testing/selftests/sched/deadline/deadline_bw_test.c
> +++ b/tools/testing/selftests/sched/deadline/deadline_bw_test.c

[ ... ]

> @@ -7021,6 +7022,69 @@ static int hotplug_server(void)
[ ... ]
> +	n =3D probe(NULL);
> +	if (n < 2) {
> +		ksft_print_msg("no room for two probe tasks\n");
> +		return KSFT_SKIP;
> +	}

[Severity: Low]
Does this turn a probe() error into KSFT_SKIP?  probe() returns -1 on
unexpected sched_setattr() errors, timeouts, or internal failures, so
checking n < 0 and returning KSFT_FAIL first (as hotplug_server() does)
would avoid masking real failures as skips.

[ ... ]

> @@ -7061,12 +7125,510 @@ static int fallback_wake(int fd, pid_t pid)
[ ... ]
> +	snprintf(path, sizeof(path), "%s/cgroup.subtree_control", root);
> +	if (read_file(path, buf, sizeof(buf))) {
> +		ksft_print_msg("no cgroup.subtree_control\n");
> +		return KSFT_SKIP;
> +	}
> +	if (!strstr(buf, "cpuset")) {
> +		if (write_file(root, "cgroup.subtree_control", "+cpuset")) {
> +			ksft_print_msg("no cpuset controller\n");
> +			return KSFT_SKIP;
> +		}
> +		added =3D 1;
> +	}
> +	if (snprintf(cg_q, sizeof(cg_q), "%s/deadline_bw_q", root) >=3D (int)si=
zeof(cg_q) ||
> +	    snprintf(cg_b, sizeof(cg_b), "%s/deadline_bw_b", root) >=3D (int)si=
zeof(cg_b) ||
> +	    snprintf(cg_c, sizeof(cg_c), "%s/c", cg_b) >=3D (int)sizeof(cg_c))
> +		goto out;
[ ... ]
> +	if (made) {
> +		if (rmdir(cg_q) && errno !=3D ENOENT)
> +			ksft_print_msg("rmdir %s: %s\n", cg_q, strerror(errno));
> +		if (wait_for(1000, !rmdir(cg_c) || errno =3D=3D ENOENT) ||
> +		    wait_for(1000, !rmdir(cg_b) || errno =3D=3D ENOENT))
> +			ksft_print_msg("rmdir %s: %s\n", cg_b, strerror(errno));
> +	}
> +	if (added && write_file(root, "cgroup.subtree_control", "-cpuset"))
> +		ksft_print_msg("the cpuset controller stays enabled\n");

[Severity: Low]
Can fallback_case() reuse cs_setup(), cs_make(), and cs_cleanup() instead
of open-coding the same cpuset setup and teardown for deadline_bw_b,
deadline_bw_b/c, and deadline_bw_q?  Moving those helpers above
fallback_case() would also avoid the bare rmdir(cg_q) instead of
remove_partition() and the silent skip when snprintf() truncates.

[ ... ]

> @@ -7324,937 +7890,3267 @@ static int move_back_cpu_offline(void)
[ ... ]
> +static int spin_offline(enum sp_mode mode)
> +{
> +	uint64_t runtime =3D (mode =3D=3D SP_HK_10 ? 10 : 90) * NSEC_PER_MSEC;
[ ... ]
> +		if (cpu_online(x, 0)) {
> +			ksft_print_msg("offline of CPU %d with the task on it refused\n", x);
> +			goto next;
> +		}

[Severity: Low]
Is 90% runtime too tight for SP_ISO_WAKING when only two isolated CPUs are
present?  After taking one isolated CPU offline, a single CPU at the default
95% admission limit and 5% fair server has only 1/2^20 of spare bandwidth
above a 90% task.

On a system with sched_rt_runtime_us below 950000, a larger fair server, or
asymmetric CPU capacities, set_deadline() succeeds across both CPUs and
cpu_online(x, 0) then legitimately returns -EBUSY, producing a false
KSFT_FAIL even though the task only runs at a 50% duty cycle.

[ ... ]

> +	if (cs_make(cs_c, buf) ||
> +	    write_file(cs_c, "cpuset.cpus.partition", "isolated") ||
> +	    !partition_has(cs_b, "isolated", 1) || partition_has(cs_b, "invalid=
", 0) ||
> +	    !partition_has(cs_c, "isolated", 1) || partition_has(cs_c, "invalid=
", 0))
> +		goto out;

[Severity: Low]
Does this pattern suppress the diagnostic message whenever a partition
becomes invalid?  cpuset_partition_show() prints "isolated invalid (...)\n"
(or "root invalid (...)\n"), so partition_has() using strstr() still matches
"isolated" without logging, and the second call matches "invalid" with
tell=3D0.

That causes silent KSFT_SKIP returns across the setup checks (including
cc_make() and the other partition tests), and also makes the failure-path
partition_has(cs_c, "isolated", 1) calls in partition_child_nocpu_refused()
and partition_child_hk_refused() print nothing when cs_c becomes invalid.
Matching "isolated\n" or "root\n" (as rebuild_record_taken() does) would
log the invalidation reason.

[ ... ]

> +	for (i =3D 0; i < nisol && n < (int)sizeof(iso); i++)
> +		n +=3D snprintf(iso + n, sizeof(iso) - n, "%s%d", i ? "," : "", isol[i=
]);
> +	if (n >=3D (int)sizeof(iso) || cs_setup())
> +		return KSFT_SKIP;

[Severity: Low]
Will this return KSFT_SKIP without printing a reason if the isolated CPU
list overflows iso[]?  fallback_case() has similar silent KSFT_SKIP paths
when total_bw_of() returns -1 while off_cpu is offline or when cgroup path
formatting truncates, and the invalid-partition setup checks above also skip
silently.

[ ... ]

> +	if (pid < 0 || child_up("partition_gives_back_only_refused", 0) ||
> +	    wait_for(1000, proc_state_of(pid) =3D=3D 'S') || totals_of(i1, h, &=
def, &hk))
> +		goto out;
[ ... ]
> +	err =3D cs_make(cs_b, buf);
> +	if (!err)
> +		err =3D enter(cs_b, pid);
> +	cpu =3D task_cpu_of(pid);
> +	for (i =3D 0; i < nisol && isol[i] !=3D cpu; i++)
> +		;
> +	if (err || i =3D=3D nisol) {
> +		ksft_print_msg("the task in B: %s, on CPU %d\n", strerror(-err), cpu);
> +		goto out;
> +	}
[ ... ]
> +	if (!partition_has(cs_q, "isolated", 1) || partition_has(cs_q, "invalid=
", 0) ||
> +	    fallback_wake(fd[1], pid))
> +		goto out;
> +	cpu =3D task_cpu_of(pid);
> +	for (i =3D 0; i < nisol && isol[i] !=3D cpu; i++)
> +		;
> +	if (i =3D=3D nisol) {
> +		ksft_print_msg("woken on CPU %d, not an isolated CPU\n", cpu);
> +		goto out;
> +	}
> +	ret =3D KSFT_PASS;

[Severity: Low]
Does gives_back_case() omit the live total_bw check after waking the task?
The comment above it states that the default root domain must count the
task after wakeup, and bw is computed earlier but never checked with
totals_check() before setting KSFT_PASS.

Two smaller issues in the same helper: child_up() hardcodes
"partition_gives_back_only_refused" even when called from
partition_swap_gives_back_refused(), and cs_make() returns -1 rather than
-errno, so strerror(-err) prints EPERM when cs_make() fails (the same
strerror(-err) pattern also appears in
partition_root_swap_gives_back_refused()).

[ ... ]

> @@ -8316,11 +11212,915 @@ static const struct p_case {
[ ... ]
> +/* Return 1 if @cpu is a CPU that isolcpus=3D"domain" isolates, else 0. =
*/
> +static int is_isol(int cpu)
> +{
> +	int i;
> +
> +	for (i =3D 0; i < nisol; i++) {
> +		if (isol[i] =3D=3D cpu)
> +			return 1;
> +	}
> +	return 0;
> +}

[Severity: Low]
Is is_isol() duplicating in_cpu_list(isolated, cpu), which is already used
in other cases?  Several other new functions in this commit
(hotplug_isolated_partition_falls_back(), partition_gives_back_refused(),
gives_back_case(), and partition_root_swap_gives_back_refused()) also
open-code the same scan over isol[], and
hotplug_isolated_partition_falls_back() open-codes
(long long)((runtime << 20) / period) instead of calling bw_of().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797008330.gi=
t.mathieu.desnoyers@efficios.com?part=3D39
