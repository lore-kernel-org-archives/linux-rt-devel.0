Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267086;
	b=c4CL6J17N+0SLr2XiAIUVrS9q6YDuRbtEHS8Qs3kivqJvCYZh1juIR7ZBNaeeOE4L1KM
	 skf5HQHJETW6iM0hBrpT1l0yP7KV4u92oGWOJR/ysC+C7ko7cbc1DEXiMug2IqXDhY8EA
	 VAoCTGGtgg7NgX3Mu4Pd++K9nL8eK3YxP5J0qsud7J1Hlg8T7+kVmqDjN2tryTPOSd+i/
	 Kk/0TO6pk0Tw5iFWpXw9GMMJzgemLCNocssEMxrGUJJrmJVQkPBM2nDBht/nW20Fhq57T
	 4CY5Sru5z6u2yYzyDTaVhiBgITQViu9x/nsc+EXVrM1bc/IBBdR2zKqanIZrYchny4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267086;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qWzpkOmUToN+fD5UHwu7n8WG+Dxl6sQQFi5fLYMPt9A=;
	b=a79tM0EP+yerVQMsY/8a9+RvfT4dsQMee25VBx5CKTmL1neA3tLqlLSjjbhzrGSAOFsp
	 H5Jgin4OQsl3h7aJvHBzWEVi2Ao1WxegULf9eqRx4+U7EwbGdmP8MJSMGf1guq3jwWd4u
	 R1eo2W3ZJIrvyHI2fMixGpY5UrUM/EdYcCRadrfEYSP0XCql3mLiqHabGhrT4224jK42S
	 xW6NJd6NVtGBt+ExSlw1n5a9ubpPS5VzobmxyfCwHVGeipnnZo8OxAzMZAjEbAGyET8t9
	 WjTuK4+5D4yIdD58P7qGvpDofbidzZCFAqmC7B9tj/q9XRohevmi9rgv5WKB8HY44KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lqXL5aLr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 937AD606A31D;
	Mon, 14 Dec 2026 16:51:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lqXL5aLr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E9011F01564;
	Mon, 14 Dec 2026 16:51:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797267086;
	bh=qWzpkOmUToN+fD5UHwu7n8WG+Dxl6sQQFi5fLYMPt9A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lqXL5aLrO9gLFubPKHKHv2yZmNKiVqqWzvAHaoO9y+dMaCIIXE3XUqE33v+FeUZgy
	 gNZ3xOj/izI0ZK4H79rJI0qVEKvp8L8N4OEPKiL4L0LlosoHd4H+erlEPlKBTXIWkB
	 wRMpGd4cEoNVeTkjBh23GFxTAs9edZpUWk101fymJ4wvev5mbgK4rJ1nUPUp0011vA
	 dQCeSOoeWqnAm6QxYKun3K4M5iL6xilIqKLCqabdTqgzsWJExb7nT3EJ8N+wEdQR1V
	 xEhGKsp0+4kJLdFwZQq1JSe1RLQO1KznMuCw/aTqVKIrYTUs8IGMRnppME0NdU3Pwe
	 B2FOAMgwvX0YQ==
Message-ID: <sashiko-outbox-269056@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 39/58] selftests/sched: Test the root domain of a
 task in deadline_bw_test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <ebc1ecd6809223a3048936533ed00b79c05ddc3f.1797258820.git.mathieu.desnoyers@efficios.com>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <ebc1ecd6809223a3048936533ed00b79c05ddc3f.1797258820.git.mathieu.desnoyers@efficios.com>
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
Date: Mon, 14 Dec 2026 16:51:25 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Low] selftests/sched: silent KSFT_SKIP returns on setup errors in
  deadline_bw_test
- [Low] selftests/sched: gives_back_case() checks isolated CPU h not
  housekeeping
- [Low] selftests/sched: unchecked negative task_cpu_of() before
  in_cpu_list()
- [Low] selftests/sched: partition_root_swap_gives_back_refused()
  misformats cs_make()
- [Low] selftests/sched: new deadline_bw_test cases duplicate existing
  helpers
- [Low] selftests/sched: spin_offline() 90% runtime leaves 1/2^20 margin
  on 2 isolcpus
--

commit e2458b397959ec93b786cae0e3278b6f97174c27
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

selftests/sched: Test the root domain of a task in deadline_bw_test

This commit adds 43 test cases to deadline_bw_test covering CPU hotplug,
cpuset writes, partition roots, and isolcpus=3Ddomain interactions with
SCHED_DEADLINE root domains.

Link: https://lore.kernel.org/r/20261108145744.1532128-1-mathieu.desnoyers@=
efficios.com [1]

> diff --git a/tools/testing/selftests/sched/deadline/deadline_bw_test.c b/=
tools/testing/selftests/sched/deadline/deadline_bw_test.c
> index e62cabd2eab17..3173baabb2720 100644
> --- a/tools/testing/selftests/sched/deadline/deadline_bw_test.c
> +++ b/tools/testing/selftests/sched/deadline/deadline_bw_test.c

[ ... ]

> @@ -7118,12 +7184,514 @@ static int fallback_wake(int fd, pid_t pid)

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
> +	    snprintf(cg_c, sizeof(cg_c), "%s/c", cg_b) >=3D (int)sizeof(cg_c)) {
> +		ksft_print_msg("the cgroup v2 path is too long\n");
> +		goto out;
> +	}

[Severity: Low]
Can fallback_case() reuse cs_setup(), cs_make(), partition_has(), and
cs_cleanup() instead of open-coding the same cpuset setup and teardown for
deadline_bw_b, deadline_bw_b/c, and deadline_bw_q?  This same commit extends
cs_setup() and cs_cleanup() to manage those exact three cpusets.

Similarly, hotplug_isolated_partition_falls_back() computes
(long long)((runtime << 20) / period) inline instead of calling bw_of(), and
is_isol() (plus four open-coded isol[] scans in the new partition cases)
duplicates in_cpu_list(isolated, cpu).

[ ... ]

> +	w =3D task_cpu_of(pid);
> +	ret =3D KSFT_PASS;
> +	if (in_cpu_list(isolated, w) ? def !=3D def_ref + bw || hk !=3D hk_ref :
> +				     hk !=3D hk_ref + bw || def !=3D def_ref) {
> +		ksft_print_msg("woken on CPU %d: total_bw %lld, %lld, not %lld, %lld\n=
",
> +			       w, def, hk,
> +			       in_cpu_list(isolated, w) ? def_ref + bw : def_ref,
> +			       in_cpu_list(isolated, w) ? hk_ref : hk_ref + bw);
> +		ret =3D KSFT_FAIL;
> +	} else if (in_cpu_list(isolated, w) =3D=3D in_b) {
> +		ksft_print_msg("woken on CPU %d: out of the root domain that counted i=
t\n",
> +			       w);
> +		ret =3D KSFT_FAIL;
> +	}

[Severity: Low]
What happens if task_cpu_of(pid) returns -1 here?  in_cpu_list(isolated, -1)
returns 0, so when in_b is set (FB_LAST_H, FB_PART_H, FB_STAY_K) and the
child exits before its 0-lag time or reading /proc/<pid>/stat fails, the
check treats -1 as a housekeeping CPU and leaves ret at KSFT_PASS.

The same unchecked task_cpu_of() return appears in the earlier at check in
fallback_case() for FB_ON_K, in spin_offline() when iso is 0, and in
rebuild_waking_keeps().  Guarding against negative return values, as
woken_on() already does, would avoid false passes.

[ ... ]

> @@ -7391,1003 +7963,4252 @@ static int move_back_cpu_offline(void)

[ ... ]

> +static int spin_offline(enum sp_mode mode)
> +{
> +	uint64_t runtime =3D (mode =3D=3D SP_HK_10 ? 10 : 90) * NSEC_PER_MSEC;
> +	int iso =3D mode =3D=3D SP_ISO_WAKING, start =3D -1, rounds =3D 0, roun=
d;
> +	long long def0, hk0, def, hk, ref_def, ref_hk, bw;
> +	int x, d, h, cpu, i, down, ret =3D KSFT_SKIP;
> +	pid_t pid;
> +
> +	for (i =3D 0; i < (iso ? nisol : ncpus); i++) {
> +		if (cpu_hotpluggable(iso ? isol[i] : online[i]))
> +			start =3D iso ? isol[i] : online[i];
> +	}
> +	if (!nisol || (iso && nisol < 2) || start < 0) {
> +		ksft_print_msg("needs isolcpus=3Ddomain: %d isolated CPUs, one hotplug=
gable\n",
> +			       iso ? 2 : 1);
> +		return KSFT_SKIP;
> +	}

[ ... ]

> +		if (cpu_online(x, 0)) {
> +			ksft_print_msg("offline of CPU %d with the task on it refused\n", x);
> +			goto next;
> +		}

[Severity: Low]
Does requesting 90% runtime for SP_ISO_WAKING leave enough headroom to take
one CPU offline when nisol =3D=3D 2?  With the default 95% RT admission lim=
it
(996147 / 2^20) and 5% fair server (52428 / 2^20), the single remaining
isolated CPU has 943719 / 2^20 free while the 90% task needs 943718 / 2^20,
leaving a margin of 1 / 2^20.

On a 2-isolated-CPU system with sched_rt_runtime_us below 950000, a larger
fair server, or asymmetric CPU capacities, dl_bw_manage() legitimately
returns -EBUSY on cpu_online(x, 0) and hotplug_isolated_keeps reports a
false KSFT_FAIL.  Since the waking loop only runs at a 50% duty cycle, a
lower runtime (or a headroom check that skips) would avoid this.

[ ... ]

> +static int hotplug_partition_invalid_refused(void)
> +{
> +	int fd[2] =3D { -1, -1 }, err, cpu, ret =3D KSFT_SKIP, x_off =3D 0;

[ ... ]

> +	if (cs_make(cs_b, buf) ||
> +	    write_file(cs_b, "cpuset.cpus.partition", "root") ||
> +	    write_file(cs_b, "cgroup.subtree_control", "+cpuset"))
> +		goto out;

[ ... ]

> +	other =3D fork_child("a task in N");
> +	if (!other) {
> +		for (;;)
> +			pause();
> +	}
> +	if (other < 0 || enter(cs_n, other) || totals_of(pc_y, pc_w, &def0, &hk=
0))
> +		goto out;
> +	ret =3D KSFT_FAIL;

[Severity: Low]
Should setup errors here print a skip reason, and should fork_child() or
enter() failures be reported as KSFT_FAIL rather than KSFT_SKIP?  report()
calls ksft_test_result_skip() with only the test name, and write_file() and
enter() log nothing on failure, so jumping to out while ret is still
KSFT_SKIP produces silent skips (and turns fork_child() failures into skips
here and in hotplug_sibling_partition_refused()).

The same silent KSFT_SKIP on write_file(), read_file(), or cc_make() setup
failures occurs in several other new cases (including
hotplug_user_mask_refused(), hotplug_nested_refused(),
hotplug_child_partition_kept(), hotplug_top_last_refused(), and
cascade_case()), as well as the bare return KSFT_SKIP in
hotplug_asleep_setattr().

[ ... ]

> +	if (swap)
> +		snprintf(buf, sizeof(buf), "%d", h);
> +	else
> +		snprintf(buf, sizeof(buf), "%d,%d", h, h2);
> +	if (cs_make(cs_q, buf) || write_file(cs_q, "cpuset.cpus.partition", "is=
olated") ||
> +	    !partition_has(cs_q, "isolated", 1) || partition_has(cs_q, "invalid=
", 0)) {
> +		ksft_print_msg("no isolated partition Q of CPUs %s\n", buf);
> +		goto out;
> +	}

[ ... ]

> +	if (totals_of(i1, h, &def, &hk))
> +		goto out;

[ ... ]

> +	ret =3D totals_check("woken", i1, h, def, hk);

[Severity: Low]
In gives_back_case(), isn't CPU h in isolated partition Q, and therefore in
the same default root domain as i1?  Calling totals_of(i1, h, &def, &hk) and
totals_check("woken", i1, h, def, hk) while Q is active reads the default
root domain twice and never checks the housekeeping root domain after the
refused write and wakeup.

Because gives_back_case() requires ncpus >=3D 3, passing online[0] instead =
of
h would query the housekeeping root domain throughout the test.

[ ... ]

> +	snprintf(buf, sizeof(buf), "%d", h);
> +	err =3D cs_make(cs_b, buf);
> +	if (!err)
> +		err =3D enter(cs_b, pid);
> +	cpu =3D task_cpu_of(pid);
> +	for (i =3D 0; i < nisol && isol[i] !=3D cpu; i++)
> +		;
> +	if (err || i =3D=3D nisol) {
> +		if (err)
> +			ksft_print_msg("the task cannot move into B: %s\n", strerror(-err));
> +		else
> +			ksft_print_msg("the task in B is on CPU %d, not an isolated CPU\n", c=
pu);
> +		goto out;
> +	}

[Severity: Low]
Does assigning cs_make()'s return value to err misreport a cs_make() failure
as an enter() failure with EPERM?  cs_make() already logs its own error and
returns -1 rather than -errno, so strerror(-err) prints "Operation not
permitted" even though enter() was never called.  Checking cs_make()
separately before enter(), as gives_back_case() does, avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797258819.gi=
t.mathieu.desnoyers@efficios.com?part=3D39
