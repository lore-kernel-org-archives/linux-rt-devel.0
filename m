Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797010590;
	b=tCLBp0gaeqluN0wHTiSnmP+Pmw86i6auaK1DHMr2PZWSP87bVhPbB+SO5asOaF8Wx3g4
	 4CER8PZXzwT6TNwszmxI+5Rx0VhMbsUflNbRS5zEuU11gZpPdRnM6Z48GPJ3M3Mpylmy9
	 ksdSqnFcdYYqfxIp9fSkQWb2D/F6lXW5JKfP/Uo8fJVwNBuyxXAoWsUfy4xZF/q0xv9Fa
	 yzkuD/Z//oxIfOVXg9MGOlzOVJbQ2/Ry/7/EavT4+fMJjkN4qUTcU7sHRdD4Qzaf9VKf6
	 z6zNz2ikQQUvYDXNQrXkpiqfzcAXOFrCiED8DwcQSz3101XbokD8Oa8kHoKjqDLje+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010590;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IfthZwDCrKWEDIhdqaw4WEGKTAIPLJUelhgod+QbOgs=;
	b=zP2Lg2k6InxzWBzEN88LojgXXBHn1ce868h+MCQ4LhJRqJwWA0w0EKc0mHSuG05aafs9
	 SusLHFRQ7C2DUxV496XZ2T1z29LCrfrKZe8ZrtT4JmRJmTAvxUilT8aEZwJ3PIJ5UWgrF
	 byluVMI8Kapg+pl0aaX1/9TAtkD/4R610HtsGxnqQqvuW6olgwK8ZB1OcKbX1rvgRJcvS
	 V+b0mwN4wxtspjiJeoijm53aZahTViX2/uOdn8TLBPqsUke3u9U90mIchtco47JbQgJp7
	 Bko4pVpDwrfe0fC5d4vu9RjkKox/kVfwAbFNeDtCS0EzpY/IMPEEZQ0k75N+Rz4vlLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T5pXozjh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95E7D606A31A;
	Fri, 11 Dec 2026 17:36:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T5pXozjh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F108D1F01562;
	Fri, 11 Dec 2026 17:36:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797010590;
	bh=IfthZwDCrKWEDIhdqaw4WEGKTAIPLJUelhgod+QbOgs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=T5pXozjh28VymdTSWfjnnL8AcO5Wz4gbCKd6Yipxx2RCxvfjkHEd3iWm0jqrD0sIE
	 0UuYXbe0NEIipu/8UnOk4356ZYchpFMuT6kVXfXA2/pqNj46zom7Nws1WdWuyx8o9X
	 kftV6pj6O3uZw6gpneN75uwvCkc9lmS4kNNjFaAD4xA+iO4Z3Pea9SuBS4T3CoH3/8
	 BHpZ+YQg1QlKalDxsN9f3T1nHLCFkovrS/vWacBtbnUFDUFCVPePBqOUVKfS35XFcf
	 uQyDBIWUAVbrmN2weKmnMytS+fTxIDdgUrSO/F9XSHUz9TCIrqlM7nIHxfgJq7mPAz
	 Lwz8Vksnk64kw==
Message-ID: <sashiko-outbox-264149@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 20/58] selftests/sched: Test the root domain rebuild
 in deadline_bw_test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <e7a77c8aa46dd62491e0c0fc071b5eb0ebc4abf4.1797008330.git.mathieu.desnoyers@efficios.com>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com>
 <e7a77c8aa46dd62491e0c0fc071b5eb0ebc4abf4.1797008330.git.mathieu.desnoyers@efficios.com>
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
Date: Fri, 11 Dec 2026 17:36:29 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] selftests/sched: hotplug_departed() assumes symmetric CPU
  capacities
- [Low] selftests/sched: fixed cpu_set_t breaks deadline_bw_test with
  >1024 CPUs
- [Low] selftests/sched: hotplug_sleeper_switched() skips 0-lag wait on
  early return
--

commit bedbdc86d6b019823b1067ecdc0b33601adf2645
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

selftests/sched: Test the root domain rebuild in deadline_bw_test

This commit adds eight test cases to deadline_bw_test covering root domain
bandwidth accounting across CPU hotplug, priority inheritance of departing
tasks, and races between sched_setaffinity() and sched_setattr().

Link: https://github.com/jlelli/sched-deadline-tests

> diff --git a/tools/testing/selftests/sched/deadline/deadline_bw_test.c b/=
tools/testing/selftests/sched/deadline/deadline_bw_test.c
> index 3463364e9b460..662907c6d1550 100644
> --- a/tools/testing/selftests/sched/deadline/deadline_bw_test.c
> +++ b/tools/testing/selftests/sched/deadline/deadline_bw_test.c

[ ... ]

> @@ -4594,6 +4606,231 @@ static void cpu_up(int cpu)

[ ... ]

> +static pid_t sleeper_on(int cpu)
> +{
> +	pid_t pid =3D fork_child("a deadline sleeper");
> +
> +	if (!pid) {
> +		cpu_set_t all, one;
> +
> +		CPU_ZERO(&one);
> +		CPU_SET(cpu, &one);
> +		if (sched_getaffinity(0, sizeof(all), &all) ||
> +		    sched_setaffinity(0, sizeof(one), &one)) {

[Severity: Low]
Will fixed-size cpu_set_t masks fail here when nr_cpu_ids > 1024?

sys_sched_getaffinity() returns -EINVAL whenever len * BITS_PER_BYTE is
smaller than nr_cpu_ids, so passing sizeof(all) fails unconditionally on
large-SMP hosts both here and in affinity_vs_setattr().

When hp_cpu >=3D 1024, CPU_SET() on a fixed cpu_set_t also drops the bit
and leaves an empty mask for sched_setaffinity() here, in
hotplug_no_admission_pinned(), and in hotplug_departed(), while
affinity_vs_setattr() only scans up to CPU_SETSIZE.

Using CPU_ALLOC() and CPU_ALLOC_SIZE(), as deadline_rebuild_test.c does,
would handle systems with more than 1024 CPUs.

[ ... ]

> +static int hotplug_sleeper_switched(void)
> +{

[ ... ]

> +	mv_state[0] =3D 0;
> +	pid =3D sleeper_on(hp_cpu);
> +	if (pid < 0 || child_up("a deadline sleeper", 0)) {
> +		reap(pid);
> +		return KSFT_FAIL;
> +	}
> +	sleep_ns(PERIOD);
> +	cpu =3D task_cpu_of(pid);
> +	if (cpu !=3D hp_cpu) {
> +		ksft_print_msg("the sleeper is on CPU %d, not on CPU %d\n", cpu, hp_cp=
u);
> +		reap(pid);
> +		return KSFT_SKIP;
> +	}

[Severity: Low]
Can these early returns leave departing bandwidth counted for the next
test case?

When cpu !=3D hp_cpu, reap(pid) wakes the 30% deadline sleeper with SIGKILL
into a fresh period.  If do_exit() runs long enough for
task_non_contending() to arm inactive_timer, the task's bandwidth stays
counted past waitpid().

Because main() runs hp_cases[] back-to-back, hotplug_no_admission_pinned()
can measure a reduced baseline in probe(NULL) and then fail on
after !=3D base.  Calling sleep_ns(3 * PERIOD) after reap(pid) here, as on
the normal exit path, would let the 0-lag time pass first.

[ ... ]

> @@ -4648,6 +4885,406 @@ static int hotplug_refused(void)

[ ... ]

> +static int hotplug_departed(void)
> +{
> +	int base =3D probe(NULL), base_off, after, cpu, ret =3D KSFT_PASS;
> +	pid_t pid;
> +
> +	/*
> +	 * Take the reference with hp_cpu offline and no task of ours. The
> +	 * task may end up on another CPU: the case assumes that any one CPU
> +	 * offline leaves the same room. The case compares while the task's
> +	 * CPU is still offline. Bringing it back rebuilds the accounting,
> +	 * which would hide an error.
> +	 */
> +	if (cpu_online(hp_cpu, 0)) {
> +		ksft_print_msg("offline of CPU %d refused\n", hp_cpu);
> +		return KSFT_FAIL;
> +	}
> +	base_off =3D probe(NULL);
> +	cpu_up(hp_cpu);

[ ... ]

> +	cpu =3D task_cpu_of(pid);
> +	if (cpu < 0 || !cpu_hotpluggable(cpu)) {
> +		cpu_set_t set;
> +
> +		/* Out of the class now, the task can be pinned to hp_cpu. */
> +		cpu =3D hp_cpu;
> +		CPU_ZERO(&set);
> +		CPU_SET(cpu, &set);
> +		if (sched_setaffinity(pid, sizeof(set), &set))
> +			ret =3D KSFT_FAIL;
> +	}
> +	if (ret =3D=3D KSFT_PASS && cpu_online(cpu, 0)) {
> +		ksft_print_msg("offline of CPU %d refused\n", cpu);
> +		ret =3D KSFT_FAIL;
> +	}
> +	sleep_ns(3 * PERIOD);	/* past its 0-lag time, the CPU still offline */
> +	if (ret =3D=3D KSFT_PASS) {
> +		after =3D probe(NULL);
> +		if (after !=3D base_off) {

[Severity: Medium]
Will comparing after against base_off falsely fail on asymmetric CPU
capacity systems?

base_off is measured with hp_cpu offline, while the unpinned task may run
on another hotpluggable CPU of different capacity.  On asymmetric systems
(e.g. big.LITTLE or hybrid x86), dl_bw_capacity() sums per-CPU capacities,
so offlining cpu leaves a different admission count than hp_cpu.

Placing the task on hp_cpu initially, or measuring the offline reference
for cpu when cpu !=3D hp_cpu, would avoid assuming symmetric capacities.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797008330.gi=
t.mathieu.desnoyers@efficios.com?part=3D20
