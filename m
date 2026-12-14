Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262787;
	b=IhB9s3xq9OwrCQGfEoC5j0iEdEhaEx3gNPBaclfTyN3LjJu+B8CUQpMFTdl+cgtcaqPK
	 fiNB35QaWxzIHN1/t16eWRLD5RjibnnIre+byiXe3hFnCWmvouKlzByxHw23v2wz4HBN2
	 AA1jIA1aY6AiUvjfkssNDhZkMlLO3/qD3z6SALAfczefq+JyAPyC10W2Hqb/350K3KItC
	 KWwmfkfcCIXzPMSP2NmiAlX6LF2V3uJ6CQu4rOI8LokdIKHNWSE0oQvp0zY8labGcJ6QK
	 Uq0HE3kSJMulFNatGssNQ2dkU8yZrWuHRNLDtUa44f1R6rYn4t2gYioYmayKEWrxsjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262787;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4ZOkh+gimkWvO9hr25xIO4AqwMno8d6rImfKnbEwieY=;
	b=EjwxCB0w4XtW44wWrPChObu7LC02Nsz5c4aY/4oBUMDJ+t6/IAtwwgm2ryoj+SI3dUAP
	 m1/ceM5v8zq4v3bStZj3EQcR2VEndfxxlH3XJocJclJ3BbfBQ9uwIWbeS4CgFiACUmu/3
	 1KvxJHHhjpeTBdLp7HHsLRgY3/2oEL4Nm+yAuFUnZiBKVu5Oa2nBsdwHR4lacPNzWZtsZ
	 K3F+fwTadxr0qqdV69vtONXY65I8Zb7/ZQ+IL62TABIgo+7udyeiBsJmOI6Es0E9CQEYp
	 xlPVdcXCbCZeNosMzBuvuHnHbkEkEWbQCtsZ9xW0XZSAoCLBjno/mqD4m5G2qbKqFJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M+aO3mkT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3221606A33A;
	Mon, 14 Dec 2026 15:39:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M+aO3mkT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A5DA1F01564;
	Mon, 14 Dec 2026 15:39:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797262787;
	bh=4ZOkh+gimkWvO9hr25xIO4AqwMno8d6rImfKnbEwieY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=M+aO3mkTkZxVVadxDH52UQZl6emMUbEq7VlTeVSRQy3gzQ+hAb8VK5axr7cOmtwGP
	 FWc5WZKgs3xys+0pPy42Cb9NrsXgFR6qCrWgjN0LqBkbViKiAu0zzQaQx/bYhYnpCq
	 2A19l/0+72/QSgCia8g3Le5gVLmeXnRLWVvm1d9E/8pOtl1Ayn/mq4qAJ7nI9cq6Zn
	 i9Jnfgmtmpd7B8TH/vspaKURu4Fa/hxKU5TJ07qRH3Pi5dv9mlEo/VjnlPMv6gZLzy
	 B1O/Gl4eekzm/WDud7+/RPttqMEMWTcJ6P8v97qfWb9veyoFB7dRQ8QJKlK6v/u1KW
	 q/jlrtFNMEgSA==
Message-ID: <sashiko-outbox-268904@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 18/58] selftests/sched: Test SCHED_DEADLINE
 bandwidth across a root domain rebuild
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <87c8d42265a6fa725cd9e8c8dd1fca74704dcbc7.1797258820.git.mathieu.desnoyers@efficios.com>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <87c8d42265a6fa725cd9e8c8dd1fca74704dcbc7.1797258820.git.mathieu.desnoyers@efficios.com>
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
Date: Mon, 14 Dec 2026 15:39:44 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] selftests/sched: sleeper() races /proc/pid/stat S state against
  rq dequeue
- [Low] selftests/sched: report() maps setup failures to KSFT_FAIL
  instead of error
- [Low] selftests/sched: pick_cpus() truncates >4095-byte sysfs CPU
  lists silently
--

commit 00ff6299e76d4212e72d0bed926ea0d4eabee0e4
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

selftests/sched: Test SCHED_DEADLINE bandwidth across a root domain rebuild

This commit adds deadline_rebuild_test to verify that departing
SCHED_DEADLINE bandwidth is removed once from the right root domain when a
root domain rebuild or cgroup move happens before the 0-lag time.

> diff --git a/tools/testing/selftests/sched/deadline/deadline_rebuild_test=
.c b/tools/testing/selftests/sched/deadline/deadline_rebuild_test.c
> new file mode 100644
> index 0000000000000..3e1f44ba6b633
> --- /dev/null
> +++ b/tools/testing/selftests/sched/deadline/deadline_rebuild_test.c

[ ... ]

> +	if (pid > 0) {
> +		char path[64], buf[1024], *p =3D NULL;
> +		uint64_t end =3D now_ns() + NSEC_PER_SEC;
> +
> +		snprintf(path, sizeof(path), "/proc/%d/stat", pid);
> +		while (now_ns() < end) {
> +			p =3D read_file(path, buf, sizeof(buf)) ? NULL : strrchr(buf, ')');
> +			if (p && p[1] =3D=3D ' ' && p[2] =3D=3D 'S')
> +				break;
> +			sleep_ns(NSEC_PER_MSEC / 10);
> +		}

[Severity: Low]
Can polling /proc/<pid>/stat for state 'S' return before the sleeper is
dequeued from the runqueue?

pause() sets TASK_INTERRUPTIBLE before calling schedule(), and
/proc/<pid>/stat reports tsk->__state without checking tsk->on_rq.  If
p_has_room() or check_p() calls set_deadline() in that window, the child
starts a live SCHED_DEADLINE period:

CPU0 (test)                        CPU1 (child)
                                   pause()
                                     __set_current_state(TASK_INTERRUPTIBLE)
read /proc/<pid>/stat -> 'S'
set_deadline(pid, 600ms)
  starts live DL period            <-- child still on_rq
                                     schedule()
                                       deactivate_task()
                                         task_non_contending()
reap(pid)
  set_other(pid)
    dl_task_depart()               <-- 600ms bw held until 0-lag

When delta_exec is stretched enough (for example by VM vCPU preemption)
that the resulting 0-lag timer outlives partition teardown and setup of the
next case, the next departing() task of 400ms can be rejected with EBUSY.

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
Can reading /sys/devices/system/cpu/online or isolated into buf[4096]
silently truncate the CPU list?

pick_cpus() uses CPU_ALLOC(nr) to support systems with more than 1024 CPUs,
but sysfs_emit() can produce up to PAGE_SIZE bytes (up to 64 KiB on
64K-page kernels), and read_file() does not report truncation.  If a
fragmented isolated list exceeds 4095 bytes, higher isolated CPUs remain
unmarked in isol[] and get added to hk_set and picked for cpu_p or cpu_q.

Using a 65536-byte buffer and checking for strlen(buf) =3D=3D sizeof(buf) -=
 1,
as deadline_bw_test.c:read_online() does, would avoid silent truncation.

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
Should report() use ksft_test_result_error() for setup failures instead of
mapping them to ksft_test_result_fail()?

Setup failures such as pipe() in test_rebuild() and test_move(),
enter(cg_p, pid) in test_move(), or sleeper() failing in check_p() are
currently reported as failures of the SCHED_DEADLINE behavior under test.
The pipe() failure paths in test_rebuild() and test_move() also return
KSFT_FAIL without printing a diagnostic message.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797258819.gi=
t.mathieu.desnoyers@efficios.com?part=3D18
