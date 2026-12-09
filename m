Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796839024;
	b=JE/DgszmIUgH+CEYK1Gc8codKzxP/lOlpvkckArfiooGisxtTQjz6mRZmFSJyDlV1gRF
	 finO1Hn8rSwJPHYE1EiFaglV0BQKa+PEdsVEfDJPTTrwYUZ9v1d6QZje2aT2zEOELUPfr
	 RGBf4D/S94J4P4yW8fyxTQJnqek1KjzFFmzRWzOPhFDrM7rWZBJUUglC+satVR8BZY3wg
	 EfhIseLK5VeYy1dGuMb43UY26dSe3MZ4LdJ76Ra/Ugtq2uT3XURo20EqCT7Fg+k+CSFPx
	 /wcjQQPhKB4Om8rLmfXVvWnNObTzNPuDlxE/3WVfac4+gjhfKYRl/kYlT8LnvwVWEoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796839024;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/fZACueW+xnu74OhVtYYECqkApDplScEviKSTw8INPY=;
	b=n/bV8av7z7HwWmp9Mc1rPZRsBk06c++g1EjV/vTN2s7rk1WVa4RGoWKdl51QNETlwYxk
	 VLRrpHWp8qP8dEJkeJS6bHPrHghgTpf/00+t/QdmHYrbbbr/yyIBEq5AUExM9kQjRr8u+
	 FpMLtf9XDTcDBkYmWgYbTUNlEsbWQx4Y8vOQHuPAc4Nho+waTUFrJUPjAnXFxDmZIi1kF
	 tk0AIpWY/pzBwQnp81t6OvBdlNsL+4g3vtzLABFHFkJHGTuL/7XaHPRjqod45HNZ1OCca
	 Gd3YBEq8ymjKiwbJaYjrZtH9PlqDUTrO79JFUdd3+Lrgi8PZVWMHEpzGXQPhsPle+SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PiZpxT5B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5242C606A31A;
	Wed,  9 Dec 2026 17:57:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PiZpxT5B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF3471F0092B;
	Wed,  9 Dec 2026 17:57:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796839023;
	bh=/fZACueW+xnu74OhVtYYECqkApDplScEviKSTw8INPY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PiZpxT5BAHg6sa1F/nNPQuheyU2RtU8Fmx5Ku4syjCs9YWdkFv9JqwXuiUvR/mAAN
	 Jm11cBYOAyOONSr1xRFoQoZzTE22FcXy7q0AiBo7EwcF+6fPNR4mJOodK/WQqECnw8
	 ZHcM0SQjEPBJADRCQqIR1WRC7hdpMbalya1eV99pmgelL5n9/hvN122Oq7Q/FSmJdO
	 uk43mGlar9qUD9AVSxoa1l8WMHqxqIUUZtkHbClIE69b0Ij09HxD/QyKiyzviFQ8Dt
	 b1iAHU7kntGVCvhPBaB4FhB7ITvEPJUFWdKsubLpnFCM2dIBmKxillKNOdqNm6009y
	 x9UNXJdwG5VBg==
Message-ID: <sashiko-outbox-259319@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 7/8] selftests/futex: Wait for the waiter to block in
 futex_wait and futex_waitv
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
In-Reply-To: <20261209165638.570115-8-mathieu.desnoyers@efficios.com>
References: <20261209165638.570115-1-mathieu.desnoyers@efficios.com>
 <20261209165638.570115-8-mathieu.desnoyers@efficios.com>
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
Date: Wed, 09 Dec 2026 17:57:03 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] selftests/futex: missing Fixes trailers for wait and waitv race
  fixes
- [Low] selftests/futex: futex_wake_blocked() counts sleeps instead of
  monotonic time
--

commit 823acd4bab38e5e6e7a771fc4310e229ac6973c8
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

> selftests/futex: Wait for the waiter to block in futex_wait and futex_wai=
tv
>
> The futex_wait and futex_waitv tests start a waiter thread, sleep 10ms,
> and call futex_wake() once. They expect it to wake one task.
>
> But nothing tells the waker that the waiter is blocked. If the thread
> takes more than 10ms to start and to block, futex_wake() finds no task
> and returns 0, and the case fails. In futex_wait the waiter also gives
> up after 30ms. So a waker that sleeps longer than that finds no task
> either.
>
> In testing, three cases failed now and then: private_futex, anon_page
> and private_waitv. This was on PREEMPT_RT QEMU guests of 8 vCPUs with
> locktorture running, on v7.4-rc1 with and without the rtmutex fixes. A
> probe measured both delays there. A new thread took more than 10ms to
> start in 0.5% of the tries. usleep(10ms) slept more than 30ms in 2% of
> them. Run as SCHED_IDLE tasks on a CPU shared with four busy loops,
> futex_waitv failed in 5 runs of 15.
>
> Fix this by calling futex_wake() every millisecond until it wakes a
> task, for up to 5 seconds. Add futex_wake_blocked() for that. Give the
> waiter a timeout of 10 seconds, so that it outlasts the waker. A waiter
> that never blocks still fails the case, after 5 seconds.
>
> Also join the waiter thread in the two futex_waitv cases. They returned
> while it could still run. The harness then ends the test process, and
> the check which the waiter makes could be lost.
>
> With this patch, futex_waitv passed 15 runs of 15 in the SCHED_IDLE
> setup.
>
> Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

[Severity: Low]
This fixes concrete test races in futex_wait and futex_waitv.  Should
this include:

  Fixes: c3d128581f64 ("selftests: futex: Add futex wait test")
  Fixes: 5e59c1d1c78c ("selftests: futex: Add sys_futex_waitv() test")

[ ... ]

> diff --git a/tools/testing/selftests/futex/include/futextest.h b/tools/te=
sting/selftests/futex/include/futextest.h
> index df33f31d69940..25a8d591c5b9b 100644
> --- a/tools/testing/selftests/futex/include/futextest.h
> +++ b/tools/testing/selftests/futex/include/futextest.h
> @@ -118,6 +118,27 @@ futex_wake(futex_t *uaddr, int nr_wake, int opflags)
>  	return futex(uaddr, FUTEX_WAKE, nr_wake, NULL, NULL, 0, opflags);
>  }
> =20
> +/**
> + * futex_wake_blocked() - wake one task once it is blocked on uaddr
> + * @timeout_ms:	how long to wait for a task to block, in milliseconds
> + *
> + * A thread that was just started may not be blocked on uaddr yet. Call
> + * futex_wake() every millisecond until it wakes a task, or until
> + * @timeout_ms have passed. Return what the last futex_wake() returned.
> + */
> +static inline int
> +futex_wake_blocked(futex_t *uaddr, int opflags, int timeout_ms)
> +{
> +	int res;
> +
> +	for (;;) {
> +		res =3D futex_wake(uaddr, 1, opflags);
> +		if (res || timeout_ms-- <=3D 0)
> +			return res;
> +		usleep(1000);
> +	}
> +}

[Severity: Low]
Can counting usleep(1000) iterations here overshoot the 5-second timeout
and exceed both WAIT_TIMEOUT_S and the harness timeout?

Under scheduling contention or coarse HZ ticks, each usleep(1000) can
sleep well over 1 ms, and multiplying that across 5000 iterations breaks
the invariant that WAIT_TIMEOUT_S (10 s) outlasts WAKE_TIMEOUT_MS.  If
each sleep averages more than 6 ms, the loop exceeds
TEST_TIMEOUT_DEFAULT (30 s) in kselftest_harness.h and __wait_for_test()
kills the test with SIGKILL before EXPECT_EQ diagnostics or cleanup run.

Conversely, because usleep(1000) does not handle EINTR, signals can burn
through iterations early.  Checking a CLOCK_MONOTONIC deadline with
clock_gettime() would enforce the intended wall-clock timeout.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209165638.5701=
15-1-mathieu.desnoyers@efficios.com?part=3D7
