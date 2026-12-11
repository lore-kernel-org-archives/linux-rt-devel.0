Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797010359;
	b=hxNuIxmk47FuChvKFPnqbZykDQd41qjjS5g8ojK9ogl0njYxgy5fydJST/7PfdnnnTLn
	 ToHjkw3kk4Y378Fw6cLeH9aqzUix1OrfUPyPOcHCKKFg8+BYAa1rjtijYLHoRQQagLG49
	 w9T6cg2S5xpG8bz8jwAu/MQTNlTJTwtlKgs/oXFjEYVP8WFUrqszDzHyKBzLRs0aPO431
	 DFe1KCl7GRYjKUb3dxpk4EArN30xup/7zLo4k+zYzqC+0e5lM+6oCNot5s34lWxwJ1cWM
	 UTmmT/MbgkhRzbBvFnyYngCFzDSLVp8THWY5NxMqIBUl58Z3TLNNRO/HRFzj4Wr6nlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010359;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oLoAkqsQXPODtZOqBEANTvpkwXRbyiT/CEBNoYWu5+Q=;
	b=HT+eAnBKbxHVRin8cQcQ/8VMIv643Pki6YkJB9tsYrnPLcPJSvsJPR7D1qfsLU7ri+mG
	 Oz4nS9UeN8HwpGvezVqGLjEBeXm9jCV+51lJdRergXv+8pRno/xb9zUjPfhyGlkNDQbwf
	 v2fyYm2pw6EowOak/u8ESoyWXN+g0B0n5GGjcmRauLdlvV+BmXJge9Au3vQ8p+3wh1Pnn
	 AZpbSRBDYuCbZ86ReNNfOYoY6noWGuJbjhkaV+bpMSghbY4Z7FGrMpZ07MpFWrsbkHH2L
	 GkByVGZ1rKt7qE8D9vxGbksY36gNgA0J+QQswRIq5z0h9dJlbmX+dutphAG+h12MpQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=buwPBMM7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72BAA606A31A;
	Fri, 11 Dec 2026 17:32:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=buwPBMM7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB3571F01563;
	Fri, 11 Dec 2026 17:32:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797010359;
	bh=oLoAkqsQXPODtZOqBEANTvpkwXRbyiT/CEBNoYWu5+Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=buwPBMM70qOZRkF9nesVhIh4w6/ZuNWWjjSRb4Fr28yq0oh21y2a/eeXv52z6vrjn
	 kzKMLPnv5Mcx+rdPxIbgoCZEovOVPSoJyC5l1r/w/FvHjIePLtuKg5H5cRaaNEkKb4
	 iEOVQ3CxJTGUiGULFCw7ipT2WbE9j4nchWCtq/m3HUBhNrNmBqIM1CdJOtRyQTU2Hr
	 7QjB0cmMfcPsPKL/Au0aCfdEyrMHVCnCM1P+QkvCDKJAZS3MT8Hr7Q3NbirTB8vzc7
	 KZnqwm81lQUZf5g0g6UFp7br969EZgYiub3PaRxa8rzI0EvNBVJFaVEYGbTjA0nBbj
	 RgOj49bRTPuIg==
Message-ID: <sashiko-outbox-264141@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 18/58] selftests/sched: Test SCHED_DEADLINE
 bandwidth across a root domain rebuild
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <267ad774e07957723d8cb5b27b60cfc5e42affea.1797008330.git.mathieu.desnoyers@efficios.com>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com>
 <267ad774e07957723d8cb5b27b60cfc5e42affea.1797008330.git.mathieu.desnoyers@efficios.com>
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
Date: Fri, 11 Dec 2026 17:32:38 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Low] selftests/sched: setup failures reported as KSFT_FAIL instead of
  error
- [Low] selftests/sched: test_move() fails instead of skipping on
  housekeeping admission rejection
- [Low] selftests/sched: pick_cpus() truncates >4095-byte sysfs CPU
  lists silently
- [Low] selftests/sched: standalone deadline_rebuild_test duplicates
  deadline_bw_test
- [Low] selftests/sched: sleeper() returns before child sleeps in
  pause()
--

commit 175539d6415275062ea583d20d5d64a536a412cb
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

selftests/sched: Test SCHED_DEADLINE bandwidth across a root domain rebuild

This commit adds the deadline_rebuild_test selftest to verify that a
departing SCHED_DEADLINE task's bandwidth is removed once from the right
root domain when a root domain rebuild or cgroup move happens before its
0-lag time.

> diff --git a/tools/testing/selftests/sched/deadline/Makefile b/tools/test=
ing/selftests/sched/deadline/Makefile
> index c3156059bdcf4..15f1e96a21e6f 100644
> --- a/tools/testing/selftests/sched/deadline/Makefile
> +++ b/tools/testing/selftests/sched/deadline/Makefile
> @@ -3,6 +3,6 @@
>  CFLAGS +=3D -O2 -Wall -g -I./ $(KHDR_INCLUDES)
>  LDLIBS +=3D -lpthread
> =20
> -TEST_GEN_PROGS :=3D deadline_switch_test deadline_bw_test
> +TEST_GEN_PROGS :=3D deadline_switch_test deadline_rebuild_test deadline_=
bw_test
> =20
>  include ../../lib.mk

[Severity: Low]
Should these three cases be added to deadline_bw_test.c instead of adding
a separate deadline_rebuild_test binary?

deadline_bw_test.c already tests SCHED_DEADLINE bandwidth accounting with
cgroup v2 partition roots P and Q, and commit "selftests/sched: Test the
root domain rebuild in deadline_bw_test" later in this series adds eight
more rebuild cases there.

Even after commit "selftests/sched: Share the helpers of the deadline
tests" factors out several helpers, struct dl_attr, find_cgroup2(), and
make_partition() remain duplicated with deadline_bw_test.c.  Also,
report() duplicates ksft_test_result_report() from kselftest.h.

> diff --git a/tools/testing/selftests/sched/deadline/deadline_rebuild_test=
.c b/tools/testing/selftests/sched/deadline/deadline_rebuild_test.c
> new file mode 100644
> index 0000000000000..568d78fa2de2d
> --- /dev/null
> +++ b/tools/testing/selftests/sched/deadline/deadline_rebuild_test.c

[ ... ]

> +static pid_t sleeper(const char *cg)
> +{
> +	int fd[2];
> +	pid_t pid;
> +	char c;
> +
> +	if (pipe(fd))
> +		return -1;
> +	pid =3D fork();
> +	if (pid < 0)
> +		ksft_print_msg("fork: %s\n", strerror(errno));
> +	if (!pid) {
> +		die_with_parent();
> +		close(fd[0]);
> +		if (enter(cg, getpid()) || write(fd[1], "x", 1) !=3D 1)
> +			_exit(1);
> +		for (;;)
> +			pause();
> +	}
> +	close(fd[1]);
> +	if (pid > 0 && read(fd[0], &c, 1) !=3D 1) {
> +		reap(pid);
> +		pid =3D -1;
> +	}
> +	close(fd[0]);
> +	return pid;
> +}

[Severity: Low]
Can sleeper() return while the child is still runnable, before it enters
pause()?

p_has_room() and check_p() immediately call set_deadline() and then
reap(), which assumes the child stayed asleep so it has no started
deadline period and drops its 600ms bandwidth at once when switched to
SCHED_OTHER.

parent (CPU0)                     child (CPU1)
                                  write(fd[1], "x", 1) wakes parent
read(fd[0], &c, 1) returns
set_deadline(pid, 600ms)
  enqueue_dl_entity()
    setup_new_dl_entity()         <-- starts period while child is queued
                                  pause() -> task_non_contending()
reap(pid) -> set_other(pid)       <-- arms inactive_timer, keeps 600ms bw

If cpu_p's vCPU is preempted in a VM without paravirt steal-time
accounting, the elapsed time is charged to rq->clock_task and produces a
multi-millisecond 0-lag timer that can outlive partition teardown and
make the next test case fail with EBUSY.  Waiting for the child to reach
sleeping state 'S' in /proc/<pid>/stat, as deadline_bw_test.c does, would
close this window.

[ ... ]

> +	pid =3D departing(NULL, SWITCHED_OUT, fd);
> +	err =3D departed(&pid, SWITCHED_OUT, fd[0]);
> +	if (err) {
> +		ksft_print_msg("the deadline task failed (%d)\n", err);
> +		goto out;
> +	}

[Severity: Low]
Should test_move() skip rather than fail when set_deadline() is rejected
in the housekeeping root domain?

p_has_room() only probes admission in partition P.  When the test runs in
a cpuset-restricted cgroup (where __sched_setscheduler() returns -EPERM
because the task's cpus_mask does not cover the housekeeping root domain
span) or when housekeeping lacks 400ms/s of free deadline bandwidth
(-EBUSY), departing() exits with status 3 and test_move() reports a
failure instead of skipping for the unmet environment prerequisite.

[ ... ]

> +static int pick_cpus(void)
> +{
> +	char buf[4096], *online, *isol;
> +	int cpu, nr, n =3D 0;
> +
> +	if (read_file("/sys/devices/system/cpu/online", buf, sizeof(buf)))
> +		return 0;
> +	nr =3D last_cpu(buf) + 1;
> +	if (nr <=3D 0)
> +		return 0;
> +	online =3D calloc(nr, 1);
> +	isol =3D calloc(nr, 1);
> +	hk_set =3D CPU_ALLOC(nr);
> +	if (!online || !isol || !hk_set)
> +		return 0;
> +	hk_size =3D CPU_ALLOC_SIZE(nr);
> +	parse_cpulist(buf, online, nr);
> +	if (!read_file("/sys/devices/system/cpu/isolated", buf, sizeof(buf)))
> +		parse_cpulist(buf, isol, nr);

[Severity: Low]
Can pick_cpus() silently truncate /sys/devices/system/cpu/online or
/sys/devices/system/cpu/isolated when the sysfs output exceeds 4095 bytes?

sysfs_emit() formats up to PAGE_SIZE bytes (64 KiB on 64K-page systems),
so a fragmented list on a system with more than 1024 CPUs can exceed
buf[4096].  read_file() does not detect truncation, which can cause
last_cpu() to undercount nr or isolated CPUs past the cut-off to be
included in hk_set and picked for cpu_p or cpu_q.  Using a 65536-byte
buffer and checking for truncation, as deadline_bw_test.c does, would
avoid this.

[ ... ]

> +static void report(const char *name, int ret)
> +{
> +	if (ret =3D=3D KSFT_PASS)
> +		ksft_test_result_pass("%s\n", name);
> +	else if (ret =3D=3D KSFT_SKIP)
> +		ksft_test_result_skip("%s\n", name);
> +	else
> +		ksft_test_result_fail("%s\n", name);
> +}

[Severity: Low]
Should setup failures be reported with ksft_test_result_error() rather
than ksft_test_result_fail()?

report() never calls ksft_test_result_error(), so local setup failures
such as pipe() failing in test_rebuild() or test_move() (which also
return KSFT_FAIL without a diagnostic message), sleeper() failing in
check_p(), or enter(cg_p, pid) failing in test_move() are reported as
failures of the SCHED_DEADLINE behavior under test.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797008330.gi=
t.mathieu.desnoyers@efficios.com?part=3D18
