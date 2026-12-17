Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533705;
	b=awZ3M1/U88bG0kKjS2ilRNyMZXnC5j6xP/qarJNuxfDjYTqyIJ7Bb20NRl8kxoK1JLxT
	 Q1sMta2KI+jYUXve3tQPSnuL7kXa5AuYtENF+b/ER2TuXxGzzSbMk+eFXVMZtUc8Tty+2
	 s2T+0ownegWN6Rj6cnj73yvtCtGBo2yX+cyJGsGPqXSf3dxJ1ETXJQpvqEe3/MJBpqw+T
	 /HiiZZj7mW0lMGQ6j7C0nCiWhhqs9KPoPyObYJHX8vJmkCjhZrWUGrVbTtrqf5jZNxvBf
	 Pl0/GDDuCAMu8ISnpRGDYBpXPNLLFpIHE3d87kS6e68FN9YtWhD4zmibqRn0XcWsOpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533705;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=64ofwr8DMzl/s1ba1UJnJqawHH0y/s3tIS2VRXYiaj8=;
	b=fpPT/5UkZlud3keZk3gYEtikgYO7Ab5YfTc0W29gHau2su8VfYaXwfyLVfmRm7CXJshK
	 T5LagJ8MLJbSQVcKGdHhFWIJXu3KUbLshw0+xL6LyMJrMxynSKEb0kqaAbfjuuEnfJ/ZE
	 LTrjI0tTUmpHNsh0LTBfyTnUJCBXGsRqMX/IuaNqkhM2U6QuwqVVopPq+tCA63vnJX1v7
	 vHcl4PtUOpHYuQDSKEB7s82umGLitWZzrYoFwiyusC0vy7xSvRA5+yFHKfwjV6f2abJiP
	 +4RJllW+xe2XDMtpze+jq+P5AylLGUpRPVcnh3EFfPHqZGP/XMq5GlN5kRoit4DYAiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YYcUleAk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFE76606A31D;
	Thu, 17 Dec 2026 18:55:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YYcUleAk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A11C11F000DA;
	Thu, 17 Dec 2026 18:55:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797533705;
	bh=64ofwr8DMzl/s1ba1UJnJqawHH0y/s3tIS2VRXYiaj8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YYcUleAkDp8x3nHMqryBxWES3rWmGbcp64pDa6F3Ln1PxB8Bwk6QCK0qpaLQqC3Jq
	 43t62lzXsSy7GsHmAEBdEA5vZIr3atIfNncabNts1HvO0tGXy0koBVCewmFPMXZZ1R
	 ngMCQJVWTlPUS40KmjInfAe2Q+RjHLOn3X0qYdW9Z1u+xRA0ugNN/xLea7b02Gk3wv
	 5WDzGla5u1t5nied+e8xzpd7rBuJQ9x5BcTUnEmbyXvwSKTgt3/jXeu+dDUh+5qBQj
	 zHCmJuwGQuKZzqsPpOmi2POzMh3KKERsYguX60+C92ZNYxFZ4+e/pFEj8BOLdOzpea
	 /1LaLK+ZZkg5g==
Message-ID: <sashiko-outbox-275959@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 5/8] selftests/futex: Test priority inheritance on PI
 futexes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
In-Reply-To: <20261217184253.949709-6-mathieu.desnoyers@efficios.com>
References: <20261217184253.949709-1-mathieu.desnoyers@efficios.com>
 <20261217184253.949709-6-mathieu.desnoyers@efficios.com>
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
Date: Thu, 17 Dec 2026 18:55:05 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] selftests/futex: SKIP() overwrites KSFT_FAIL in max_lock_depth()
- [Low] selftests/futex: fixed cpu_set_t in pick_cpus() fails on
  >1024-CPU systems
- [Low] selftests/futex: max_lock_depth 1ms polling and O(depth^2) walks
  risk timeout
--

commit 1456263dafd07083a206a27ec8fab8490bb7c6e1
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

selftests/futex: Test priority inheritance on PI futexes

This commit adds the futex_lock_pi_inherit selftest to verify priority
inheritance, deadlock and max_lock_depth detection, and timeout or signal
delivery behind a running owner on PI futexes.

> diff --git a/tools/testing/selftests/futex/functional/futex_lock_pi_inher=
it.c b/tools/testing/selftests/futex/functional/futex_lock_pi_inherit.c
> new file mode 100644
> index 0000000000000..f1068d76d8113
> --- /dev/null
> +++ b/tools/testing/selftests/futex/functional/futex_lock_pi_inherit.c
> @@ -0,0 +1,859 @@

[ ... ]

> +	for (i =3D 0; i < depth + 2; i++) {
> +		char name[16];
> +
> +		depth_l[i] =3D FUTEX_INITIALIZER;
> +		pi_thread_init(&depth_t[i], &depth_l[i], NULL, i ? &depth_l[i - 1] : N=
ULL, 0, 0);
> +		snprintf(name, sizeof(name), "depth_t%d", i);
> +		if (!start_pi_thread(&depth_t[i], name))
> +			break;
> +	}

[Severity: Low]
Can building the chain sequentially here hit the 30s kselftest_harness
timeout or push run.sh past the 45s default kselftest timeout on slow or
debug kernels?

Because FUTEX_LOCK_PI uses RT_MUTEX_FULL_CHAINWALK,
rt_mutex_adjust_prio_chain() walks all i - 1 blocked owners on each step
(~525k hops at depth=3D1024, ~8.4M at MAX_DEPTH=3D4096).  On top of that,
start_pi_thread() sleeps via usleep(1000) on nearly every thread.

Using a shorter initial poll backoff in start_pi_thread() and building
the chain in reverse order would reduce the chain walks to O(depth).

[ ... ]

> +	release_all();
> +	for (i =3D 0; i < n; i++)
> +		EXPECT_EQ(join(&depth_t[i]), 0);
> +	if (!created)
> +		SKIP(return, "%d threads of the chain could not be created", depth + 2=
);

[Severity: Low]
Does SKIP() here overwrite a KSFT_FAIL recorded by EXPECT_EQ(join(...))?

When thread creation fails partway through, EXPECT_EQ() records any join
or futex_unlock_pi() error in _metadata->exit_code and continues, then
SKIP() unconditionally resets it to KSFT_SKIP and masks the failure.

Only invoking SKIP() when _metadata->exit_code !=3D KSFT_FAIL would
preserve teardown failures.

[ ... ]

> +static int pin(int cpu)
> +{
> +	cpu_set_t set;
> +
> +	CPU_ZERO(&set);
> +	CPU_SET(cpu, &set);
> +	return sched_setaffinity(0, sizeof(set), &set) ? errno : 0;
> +}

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
Will pick_cpus() fail with EINVAL on systems where nr_cpu_ids exceeds
1024?

sys_sched_getaffinity() returns -EINVAL whenever the userspace mask is
smaller than nr_cpu_ids, so a fixed 1024-bit cpu_set_t makes
timeout_owner_running and signal_owner_running spuriously skip.  pin()
likewise uses a fixed cpu_set_t and cannot target CPU IDs >=3D 1024.

Allocating the masks dynamically with CPU_ALLOC() and using CPU_SET_S() /
CPU_ISSET_S() would handle larger systems.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217184253.9497=
09-1-mathieu.desnoyers@efficios.com?part=3D5
