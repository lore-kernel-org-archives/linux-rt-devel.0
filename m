Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796838027;
	b=R5s2HzlbE2hVM59mjuT6gEJIcr1W5FWGBTMjpPtLphAuZOsHft5otvPePJKbtKODtAZL
	 JQTNzU2Ffb/0k+aoZ8TtaXM6oZC2q8ZABiNn6/uTa0e7MX/wjmLFr39QDGTdI8kmkJS5l
	 Ctk8sIBAJWXHk6hsZWFsFbmhPnJ8SYCbA0W1YXNxJxDlG87c1Y+GHSTTSdDIE6pXk7jvN
	 8vXHjXrf+MiDfXFVZ+gr7i75PutRs966780dsQFznBO/Jddmb3A3J+f/2/e1Nwy95Zgag
	 L1+ttvMoiw0GAzsIx6ByP7v61WZ5PdzyL/UFovZRUcbV3F2POaVJUWQRyUE1QKNz8Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838027;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tHuPYJGfjYOwg9H6XOu1C047ktAyC46FBQxb+mPAQdM=;
	b=b/RIKU6MgrRIE+DHBRbPnSyjnxAwRpKMWZ6xNVCH3gvYqQQbYW1HoU5iQ3z6vby+dkVM
	 j/uCUlJHNeiDvA9Ea50VaPQW2BArA3j3GPM3ag+PuslDIm1QXi1Bdx7JtQgAgwUNdYaKG
	 JmbDdrWOJyyAm4iK63eQpXKvNQ8b5ssDANeLgNrXtihu8glsaNHCgkhZ9toWAJM7Q5AN9
	 RtCCWodm+5cLAYz3znzLnK3GGpGYPqF+KNjeG1O+P+cdq7mR7F2TpbOB+Kbiig5fR8OsA
	 L+6wIwM6YzRnohxWGWv0m/hzaLT627gEHDY0+S8a3Bhnlb5Qs33BJ6agEAEKTODMdaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=loW0sEjU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93FE0606A686;
	Wed,  9 Dec 2026 17:40:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=loW0sEjU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FC4D1F0092B;
	Wed,  9 Dec 2026 17:40:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796838027;
	bh=tHuPYJGfjYOwg9H6XOu1C047ktAyC46FBQxb+mPAQdM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=loW0sEjUF6HFPZiyjaSOd3ltcS8Tt0QI1X+lmqAaEwIGpFHyCuyU6PwTteALys9Co
	 0jEH3H3ZqceQm7Q1INXr/GrdaaWFa3E0QEs5KFMQ/4X+/La5YE6RNFExQnSIkFCLtt
	 5dVXchwrh7kyliNilu1Oz0YqTif9U9sKzWx+UBY9vemn+/4HnBpN6aeAiK1M3q2jgc
	 qHGXs8wAfo+ntXanSx37dGAl4WViAtNrqhwXlKFmhC7iVHQffSa1f6BeyeZgm96TDO
	 NMCzD70w1qX8xZyuHWOQVOOZdkYxAJf1qfo7eEOwY269CMfYQO9rlbLwfnfU+Wv6hr
	 r9IqNKeN7kg9A==
Message-ID: <sashiko-outbox-259305@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 5/8] selftests/futex: Test priority inheritance on PI
 futexes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
In-Reply-To: <20261209165638.570115-6-mathieu.desnoyers@efficios.com>
References: <20261209165638.570115-1-mathieu.desnoyers@efficios.com>
 <20261209165638.570115-6-mathieu.desnoyers@efficios.com>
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
Date: Wed, 09 Dec 2026 17:40:26 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] selftests/futex: 64-bit atomic handled_ns breaks 32-bit link
  and signal safety
- [Low] selftests/futex: hardcoded PRIO_OTHER fails under non-zero nice
  value
- [Low] selftests/futex: signal race underflows latency in
  signal_owner_running()
- [Low] selftests/futex: fail instead of skip on ENOSYS without
  CONFIG_FUTEX_PI
- [Low] selftests/futex: unchecked 64 KiB stack size in
  start_pi_thread()
- [Low] selftests/futex: trailing newline in SKIP() breaks TAP in
  max_lock_depth()
- [Low] selftests/futex: fixed cpu_set_t in pick_cpus() fails on
  >1024-CPU systems
--

commit 2c8778a35c7b519737a2a66fa659d661c1ecc138
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

selftests/futex: Test priority inheritance on PI futexes

This commit adds the futex_lock_pi_inherit selftest to check priority
inheritance across single owners and lock chains, deadlock and lock depth
detection, and timeout or signal wakeup latency behind a spinning owner.

> diff --git a/tools/testing/selftests/futex/functional/futex_lock_pi_inher=
it.c b/tools/testing/selftests/futex/functional/futex_lock_pi_inherit.c
> new file mode 100644
> index 0000000000000..a604674af4422
> --- /dev/null
> +++ b/tools/testing/selftests/futex/functional/futex_lock_pi_inherit.c

[ ... ]

> +#define PRIO_OTHER	20
> +#define PRIO_FIFO(n)	(-1 - (n))

[Severity: Low]
Will hardcoding PRIO_OTHER to 20 cause false failures when the test runs
under a non-zero nice value?

sched_setscheduler() in can_fifo() preserves the existing nice value when
switching back to SCHED_OTHER, and child threads inherit it.  Since /proc
reports 20 + nice, unboosted owners fail the PRIO_OTHER checks in the four
priority tests.

Calling setpriority(PRIO_PROCESS, 0, 0) in can_fifo() or reading the
baseline priority dynamically would avoid this.

[ ... ]

> +	/* max_lock_depth starts over a thousand threads: keep stacks small. */
> +	pthread_attr_init(&attr);
> +	pthread_attr_setstacksize(&attr, 64 * 1024);
> +	err =3D pthread_create(&t->thread, &attr, pi_thread_fn, t);

[Severity: Low]
Can pthread_attr_setstacksize() silently fail with EINVAL here on systems
where PTHREAD_STACK_MIN exceeds 64 KiB (such as 64K-page arm64 or ppc64le)?

When it fails, attr keeps the default 8 MiB stack size, so max_lock_depth
allocates over 8 GiB of stacks for 1026 threads and can hit ENOMEM under
constrained virtual memory limits.  Clamping the requested size to at least
sysconf(_SC_THREAD_STACK_MIN) would keep stacks small on those targets.

[ ... ]

> +	release_word =3D 0;
> +	pi_thread_init(&a, &l1, NULL, &l2, 0, 2 * NSEC_PER_SEC);
> +	ASSERT_EQ(futex_lock_pi(&l2, NULL, 0, FUTEX_PRIVATE_FLAG), 0);
> +	ASSERT_TRUE(start_pi_thread(&a));

[Severity: Low]
Should this test, and the other seven tests besides max_lock_depth, skip
when futex_lock_pi() fails with ENOSYS?

On kernels built without CONFIG_FUTEX_PI, futex_lock_pi() returns -ENOSYS,
so these tests fail their assertions instead of skipping with a reason
string as kselftest expects for missing kernel config prerequisites.

[ ... ]

> +	fd =3D open("/proc/sys/kernel/max_lock_depth", O_RDONLY);
> +	len =3D fd < 0 ? -1 : read(fd, buf, sizeof(buf) - 1);
> +	if (fd >=3D 0)
> +		close(fd);
> +	if (len > 0)
> +		depth =3D atoi(buf);
> +	if (depth <=3D 0 || depth > MAX_DEPTH)
> +		SKIP(return, "max_lock_depth %s not in 1 to %d", buf, MAX_DEPTH);

[Severity: Low]
Does the trailing newline read from /proc/sys/kernel/max_lock_depth break
TAP output in SKIP()?

kselftest_harness prints the skip reason inline on a single TAP line, so
an unstripped newline in buf splits the result onto an unprefixed second
line whenever max_lock_depth is outside 1 to MAX_DEPTH.  Stripping the
trailing newline from buf (or printing depth with %d) keeps TAP valid.

[ ... ]

> +static bool pick_cpus(int *cpu, int n)
> +{
> +	cpu_set_t set;
> +	int c, i =3D 0;
> +
> +	if (sched_getaffinity(0, sizeof(set), &set))
> +		return false;
> +	for (c =3D 0; c < CPU_SETSIZE && i < n; c++)
> +		if (CPU_ISSET(c, &set))
> +			cpu[i++] =3D c;
> +	return i =3D=3D n;
> +}

[Severity: Low]
Will passing a fixed cpu_set_t to sched_getaffinity() cause pick_cpus() to
fail with EINVAL on systems with nr_cpu_ids > 1024?

sys_sched_getaffinity() returns -EINVAL whenever the mask is smaller than
nr_cpu_ids bits, so timeout_owner_running and signal_owner_running skip
claiming too few CPUs.  pin() has the same 1024-CPU limit; allocating the
masks with CPU_ALLOC() would handle larger systems.

[ ... ]

> +static _Atomic uint64_t handled_ns;
> +static atomic_int waiter_tid, waiter_ret;
> +
> +static void running_handler(int sig)
> +{
> +	atomic_store(&handled_ns, now_ns());
> +}

[Severity: Medium]
Will using a 64-bit _Atomic uint64_t for handled_ns break linking on
32-bit targets without lock-free 8-byte atomics, and violate async-signal
safety inside running_handler()?

The futex Makefile does not link -latomic, so 32-bit targets like RV32 or
MIPS32 will fail to link with undefined references to __atomic_store_8 and
__atomic_load_8.  Even with -latomic, non-lock-free 64-bit atomics use
internal locks and are not async-signal-safe in a signal handler.

Storing the timestamp in a plain static uint64_t published with a 32-bit
atomic_int flag (like chain_buf and chain_read in chain_handler()) avoids
both issues.

[ ... ]

> +		atomic_store(&handled_ns, 0);
> +		t =3D now_ns();
> +		EXPECT_EQ(pthread_kill(w, SIGUSR1), 0);
> +		end =3D t + 2 * NSEC_PER_SEC;
> +		while (!atomic_load(&handled_ns) && now_ns() < end)
> +			usleep(50);
> +		total +=3D (atomic_load(&handled_ns) ? atomic_load(&handled_ns) : end)=
 - t;

[Severity: Low]
Can a delayed SIGUSR1 from a timed-out iteration race with clearing
handled_ns and underflow the unsigned subtraction in total?

If an iteration hits the 2s timeout, its SIGUSR1 remains pending on w:

main (CPU2)                       waiter w (CPU1)
  /* iter i times out, SIGUSR1 still pending */
  atomic_store(&handled_ns, 0)
                                  running_handler()  /* iter i signal */
                                    atomic_store(&handled_ns, now_ns())
  t =3D now_ns()
  pthread_kill(w, SIGUSR1)
  total +=3D handled_ns - t  <-- unsigned underflow

The stale timestamp is smaller than t, so handled_ns - t wraps modulo 2^64
and corrupts the average latency while leaving the new SIGUSR1 pending for
the next iteration.  Also, the total +=3D expression loads handled_ns twice
instead of once into a local variable.

Breaking out of the loop on a 2s timeout (which already exceeds the 5ms
average threshold) or sampling t before clearing handled_ns avoids the
race and underflow.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209165638.5701=
15-1-mathieu.desnoyers@efficios.com?part=3D5
