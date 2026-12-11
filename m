Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011109;
	b=f/EgporSnSoLAl55mcljbuL2paHDIB2Q89TJUVYokU0cZiSMTb3qWASzJCQU8yhJlRQs
	 fULES3qTebVJA/XrsboXtqmAuaRqXnauWaw4QXVLugZC8rE6GT03kEoC5pu1Rbc+GrtGY
	 deYweZSXeLcOESb4LIJpiO3tOxA0MD+87iOJZ35nZXU699fNam6gkWQi7a45bHIoLursV
	 f13xTKHByvntHAUIiv9IRJAOduKMh9h1WMCPTSp/9UqHEbLyi834zKh5slPRmpjPrazMK
	 LSKcITAkvFmhvmEgKn/2zkMzu5he1bBzKB1jb4qmV3Y/Gl3kHXGVEMO6eAUeZO0PawQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011109;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+5ZXYpunjhs+csgdW4JFrn5hisyFO3RCdj026iqZk2Q=;
	b=c5ZVAuaCtZ5g9UOvEb3M0jHMcMmz/Fl2rjphZdOICJC8BUw48YM9e5SwNg38ZElfidbK
	 LnGVBOS/8BHm+kKuSk7zko3PmLXZKXpu0qAZm7jYRRSGthRlmguXGyFJ2iPaXAyyxRYnG
	 nu89qwcn23XCo7pN5qhKGjIuLeMGTdVVPtlXTCu7x7kwfV3DdC3y3fErN3rDGTtfb5NAT
	 4nCm7+ARXWsPUwzGggcpXKH8StIaKAGz/kRl9lM+7Fd9GDkmV7WgNtyNeKSARf0mrTeH5
	 XMqeZMi+7bmSO3IBod8vN3BBv29LZ9nXqIYaCl9wS07bGy53YnYZ/ON49rQbwUqkxdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iTJulcKJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A497606A680;
	Fri, 11 Dec 2026 17:45:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iTJulcKJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CD561F01564;
	Fri, 11 Dec 2026 17:45:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797011108;
	bh=+5ZXYpunjhs+csgdW4JFrn5hisyFO3RCdj026iqZk2Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iTJulcKJ2Tkxoion9Vy++fQFezFjj1f8QhlI/AhAMEXXg6Z8wp4DLxzBOYiuEr8im
	 T+JiP8edvILUziRgXGd8eFvR7wyNqwdPBets9jvNwIZ3r7az8Xr4UpJlrIgU7It5KP
	 70mPBUgjGtFMUABFLndCBI2Jh6HudiMaPZ3D3GQIA8eU6I7FIAh6IRsKWXhNYC+GG0
	 C6D4mbL+BsmQLMAcGC0FnqCyiSxjggCKYeWlS0terSQwY0o9XX7pPK0W9B81taoKHB
	 R3SNsonEhe/I3Rq2IMMHBVwJlVyG8KnMjEy5/u3IxnV2j9wsAiXBw4eMn3h4/kzbcA
	 9KLTXmkUR2TPQ==
Message-ID: <sashiko-outbox-264163@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 29/58] selftests/sched: Test cpuset moves in
 deadline_bw_test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <14545f6a89de5e760658e92838f428dbceef7bf1.1797008330.git.mathieu.desnoyers@efficios.com>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com>
 <14545f6a89de5e760658e92838f428dbceef7bf1.1797008330.git.mathieu.desnoyers@efficios.com>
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
Date: Fri, 11 Dec 2026 17:45:08 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] selftests/sched: unchecked negative probe() returns cause
  silent false passes
- [Low] selftests/sched: random_mix() aliases mix_state[0] onto
  shm_lock_init() flag
- [Low] selftests/sched: move_normalized() triggers sysrq-n for
  DEADLINE_TEST_SYSRQ=3D0
- [Low] selftests/sched: ignored sysctl write errors and exit status in
  rebuilder()
- [Low] selftests/sched: repeated O(ncpus) probe() loops risk 600s
  kselftest timeout
--

commit 43ba5af1674c4686b51d81206d41ea37a092a827
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

selftests/sched: Test cpuset moves in deadline_bw_test

This commit adds 26 test cases to deadline_bw_test covering cpuset moves
of SCHED_DEADLINE tasks (including moves concurrent with sched domain
rebuilds, policy or affinity changes, wakeups, exits, and sysrq-n, as well
as isolated CPUs), plus concurrent fair server writes and
sched_setaffinity() against domain rebuilds.

> diff --git a/tools/testing/selftests/sched/deadline/deadline_bw_test.c b/=
tools/testing/selftests/sched/deadline/deadline_bw_test.c
> index 662907c6d1550..be4a0b7193a90 100644
> --- a/tools/testing/selftests/sched/deadline/deadline_bw_test.c
> +++ b/tools/testing/selftests/sched/deadline/deadline_bw_test.c

[ ... ]

> @@ -2585,6 +2599,69 @@ static pid_t mover(enum mv_mode mode, uint64_t run=
time)
> +static int moves(enum mv_mode mode, const char *name)
> +{
> +	int base_p, base_r, after_p, after_r, ret =3D KSFT_PASS;
> +	pid_t pid;
> +
> +	base_p =3D probe(cg_p);
> +	base_r =3D probe(root);

[ ... ]

> +	after_p =3D probe(cg_p);
> +	after_r =3D probe(root);
> +	if (ret =3D=3D KSFT_PASS && (after_p !=3D base_p || after_r !=3D base_r=
)) {

[Severity: Medium]
Can unchecked negative returns from probe() turn persistent probe failures
into silent KSFT_PASS results here?

probe() returns -1 on errors such as thread creation failure or a timeout.
When both the baseline and post-test calls return -1, after_p !=3D base_p
and after_r !=3D base_r evaluate to false.  The same omission appears in
move_vs_rebuild(), became_deadline(), move_affinity_changed(),
move_affinity_became_deadline(), move_died(), move_normalized(), woken(),
frozen_moved_switched(), and reclaim_moved().

In addition, admits_in() only compares n !=3D want without rejecting n < 0,
and became_deadline() and woken() classify a -1 baseline as KSFT_SKIP
instead of failing.  Checking base_p < 0 || base_r < 0 up front and
rejecting n < 0 in admits_in() would prevent silent false passes.

[ ... ]

> @@ -2726,76 +2933,63 @@ static int move_zero_bw(void)

[ ... ]

> +static pid_t rebuilder(int n)
> +{
> +	pid_t pid =3D fork_child("a sysctl writer");
> +
> +	if (!pid) {
> +		char buf[64];
> +
> +		if (read_file("/proc/sys/kernel/sched_rt_runtime_us", buf, sizeof(buf)=
))
> +			_exit(1);
> +		while (n-- > 0) {
> +			write_file("/proc/sys/kernel", "sched_rt_runtime_us", buf);
> +			sleep_ns(5 * NSEC_PER_MSEC);
> +		}
> +		_exit(0);
> +	}
> +	return pid;
> +}

[ ... ]

> @@ -2839,2262 +3029,4512 @@ static pid_t pinned_mover(int threads, int fi=
fo)

[ ... ]

> +		while (!err && waitpid(writer, &status, WNOHANG) =3D=3D 0) {
> +			err =3D enter(cg_p, pid);
> +			if (!err)
> +				err =3D enter(root, pid);
> +		}

[Severity: Low]
Can move_vs_rebuild() silently report KSFT_PASS without triggering any
sched domain rebuilds?

rebuilder() ignores the return value of write_file(), so if writing
sched_rt_runtime_us fails before reaching the sysctl handler (for example
EROFS in a container with read-only /proc/sys), the child still exits 0.
move_vs_rebuild() also never inspects status after waitpid() reaps writer,
so even a non-zero exit from rebuilder() goes unnoticed.

[ ... ]

> +	for (i =3D 0; i < 30 && ret =3D=3D KSFT_PASS; i++) {

[ ... ]

> +		} else if (!err && !late.ret) {
> +			raced++;
> +			if (admits_in(cg_p, base_p - need, "P, with the three tasks") ||
> +			    admits_in(root, base_r, "the root domain the tasks left"))
> +				ret =3D KSFT_FAIL;

[Severity: Low]
Could calling admits_in(root, ...) inside these multi-iteration loops push
the suite past the 600-second timeout in settings on high-CPU hosts?

Each probe(root) serially creates, admits, and joins roughly 9 * (ncpus - 1)
deadline threads plus a 300ms sleep.  Placing it inside the loops of
became_deadline(), move_affinity_changed(), move_died(), move_normalized(),
woken(), and move_vs_rebuild() raises full-machine probe(root) calls to
over 100 per run, which scales poorly on 128-256 CPU systems.

Two smaller contributors in the same patch: move_affinity_became_deadline()
spawns pinned_mover(2048, 0) even though its steps are sequential with no
concurrent racer, and server_write_vs_rebuild() runs 300 count-bounded
partition toggles without a time bound.  Probing root once after each loop
(or reading total_bw_of()), using pinned_mover(0, 0) in
move_affinity_became_deadline(), and time-bounding server_write_vs_rebuild()
would keep runtime predictable.

[ ... ]

> +static int move_normalized(void)
> +{
> +	int base_p, base_r, ret =3D KSFT_PASS, i;
> +	const char *name =3D "move_normalized";
> +	uint64_t len =3D 0;
> +
> +	if (!getenv("DEADLINE_TEST_SYSRQ")) {
> +		ksft_print_msg("sysrq-n changes the whole system: set DEADLINE_TEST_SY=
SRQ=3D1\n");
> +		return KSFT_SKIP;
> +	}

[Severity: Low]
Will setting DEADLINE_TEST_SYSRQ=3D0 or an empty string still run sysrq-n?

getenv() returns a non-NULL pointer for any defined variable, so passing
DEADLINE_TEST_SYSRQ=3D0 to opt out will still write 'n' to
/proc/sysrq-trigger and demote all non-kernel real-time and deadline tasks
on the system to SCHED_OTHER.  Comparing the value against "1" would match
the documented DEADLINE_TEST_SYSRQ=3D1 opt-in.

[ ... ]

> +	if (shm_lock_init()) {
> +		remove_partition(cg_q);
> +		return KSFT_SKIP;	/* no shared mutex for the workers */
> +	}

[ ... ]

> +	mix_state =3D mv_state + 16;
> +	for (i =3D 0; i <=3D MIX_WORKERS; i++)
> +		mix_state[i] =3D 0;

[Severity: Low]
Does mix_state =3D mv_state + 16 alias onto the initialization flag owned by
shm_lock_init()?

shm_lock_init() stores whether shm_lock is initialized in mv_state[16],
setting it to 1 just before random_mix() zeroes mix_state[0..MIX_WORKERS].
While out: currently restores mix_state[0] =3D 1 and random_mix() runs after
other shm_lock_init() callers, a different test ordering or an early exit
would cause a later shm_lock_init() to skip recovering and destroying an
active robust mutex.  Using a non-overlapping offset such as mv_state + 24
avoids the collision.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797008330.gi=
t.mathieu.desnoyers@efficios.com?part=3D29
