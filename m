Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264751;
	b=ZqX+HnnygeT9O/Mnm5dAf2D0lRXH13aMUB8rrdWIj9cH5kacQtfQ0KhU0djuKDU8LVzL
	 /1NuNhIOMk9KHtX+yENdFO49Nyg6O6XDFjr0LpW64y8D2nj90LnnSB0eYnbctboTXO7fZ
	 DVhmsOs1QmmB8kJfDZjhmnJoLSG7FPE88wHd9QMR2zLPU4/BPW5jnd/TlZSe8G77DccOI
	 pwn/USGuCDWLDRDgJshA0Bz0EckQTwDF98iYmU55i22qQKKGCdch6Jk9EqQxNbDJZOcos
	 hHzXC2QdSq5Ndpc6+AE4xmEkJua+Qs1v9103/9plCmBKOUtVOyn7ZzvGHU2OlcVkzGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264751;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=i6ADX1Bh5UeQ6LHKMA0k/VkInVxEGtZlVVcP9wPDJUI=;
	b=zB38x3qRy39YxCjjIugauXBC34ICaYjTtZLnqRbBJHkpPVTckoVWAHVBPjL961/trYLA
	 JeD5tGVdSL7nlcT0QuG1bxTvKpYJXF5u9SiBGuY2tG069mn45Udq+fKPsgO/dhXKHzCJe
	 NMhpOK8B8B8KyDwx7MMDGQ2PTo9IA5P2Ha2R+LfJhWiSu+3q5ASe6EYTcXWpQzUCS9Zsu
	 y9Hg7b7AXM9PvuvDqjeUcLP24VwYE6ZERYBu7Fo9nQdGEvRlbt9yLhiFAzy+vdIfBspYH
	 +sbJTfDqZPsROQx5T5XApJSMsezdQoEBvS4Tk4VzyN41QbG1mfOtixEVdApdhOn/sgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CebYaTCI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9685A606A31D;
	Mon, 14 Dec 2026 16:12:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CebYaTCI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3363D1F00936;
	Mon, 14 Dec 2026 16:12:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797264751;
	bh=i6ADX1Bh5UeQ6LHKMA0k/VkInVxEGtZlVVcP9wPDJUI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CebYaTCI++AiElJPIFUNF46i17Kp8zgEJpXr1+7YCDfq35axawg4+0f45DoZrmF2j
	 FnvfLIBwAZJZOIksLhp6du2kRZYHxWmVU5aivcB4sP6P5jjP9cdQbYIz+hNb3CHaJo
	 9mKmgbOCtqm24h3aoWXpnxN+gu1O+h5U6RhMBzKj6EBu+Q0g7nxtpz2d2TqgsKAqVB
	 yL0sfNSzL2WB5S9X+cI9s8ixcdG7kdas7dWaE8al5jT2lurTFEt/7foSsOGGvtHAoS
	 GPuNC0zfej37fTJFuIqry+weJBJccV4D3hYtMO0mHeU4bvGX7y4VDWiMRoNtwTY2vv
	 E1FnZi3UDyE9g==
Message-ID: <sashiko-outbox-268970@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 29/58] selftests/sched: Test cpuset moves in
 deadline_bw_test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <44849476d460686bb9978e4185db4cba50287744.1797258820.git.mathieu.desnoyers@efficios.com>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <44849476d460686bb9978e4185db4cba50287744.1797258820.git.mathieu.desnoyers@efficios.com>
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
Date: Mon, 14 Dec 2026 16:12:30 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] selftests/sched: move_vs_rebuild() treats rebuilder() -EBUSY
  as KSFT_SKIP
- [Low] selftests/sched: missing 0-lag wait on early exits in
  deadline_bw_test
- [Low] selftests/sched: missing post-reap wait and bw check in affinity
  move cases
- [Low] selftests/sched: became_deadline() silently inverts test variant
  and skips root check
- [Low] selftests/sched: silent skip and bw_of() duplication in
  affinity_moved_asleep()
- [Low] selftests/sched: SIGKILL teardown race on counters in
  server_write_vs_rebuild()
- [Low] selftests/sched: lost SIGUSR1 wakeup race in dl_sleeper_tid()
  during move_died()
- [Low] selftests/sched: repeated O(ncpus) probe() loops risk 600s
  kselftest timeout
--

commit f1312060b63e3c313457df68ce6f751cde99344c
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

selftests/sched: Test cpuset moves in deadline_bw_test

This commit adds 26 test cases to deadline_bw_test covering cpuset moves
of SCHED_DEADLINE tasks (including concurrent rebuilds, policy and
affinity changes, wakeups, deaths, sysrq-n, and isolated CPUs), fair
server writes during rebuilds, and sched_setaffinity() against hotplug
rebuilds.

> diff --git a/tools/testing/selftests/sched/deadline/deadline_bw_test.c b/=
tools/testing/selftests/sched/deadline/deadline_bw_test.c
> index e73c54c7f9811..e62cabd2eab17 100644
> --- a/tools/testing/selftests/sched/deadline/deadline_bw_test.c
> +++ b/tools/testing/selftests/sched/deadline/deadline_bw_test.c

[ ... ]

> @@ -2726,76 +2935,66 @@ static int move_zero_bw(void)

[ ... ]

> +static pid_t rebuilder(int n)
>  {
> +	pid_t pid =3D fork_child("a sysctl writer");
> +
> +	if (!pid) {
> +		char buf[64];
> +
> +		if (read_file("/proc/sys/kernel/sched_rt_runtime_us", buf, sizeof(buf)=
))
> +			_exit(1);
> +		while (n-- > 0) {
> +			if (write_file("/proc/sys/kernel", "sched_rt_runtime_us", buf))
> +				_exit(1);
> +			sleep_ns(5 * NSEC_PER_MSEC);
> +		}
> +		_exit(0);
>  	}
> +	return pid;
>  }

[ ... ]

> @@ -2839,1401 +3034,2649 @@ static pid_t pinned_mover(int threads, int fi=
fo)

[ ... ]

> +		while (!err && (w =3D waitpid(writer, &status, WNOHANG)) =3D=3D 0) {
> +			err =3D enter(cg_p, pid);
> +			if (!err)
> +				err =3D enter(root, pid);
>  		}
> +		if (err) {
> +			ksft_print_msg("%s: a move refused: %s\n", name, strerror(-err));
> +			reap(writer);
>  			ret =3D KSFT_FAIL;
>  			break;
>  		}
> +		if (w < 0 || !WIFEXITED(status) || WEXITSTATUS(status)) {
> +			ksft_print_msg("%s: cannot write sched_rt_runtime_us\n", name);
> +			ret =3D KSFT_SKIP;
> +			break;
> +		}

[Severity: Medium]
Can move_vs_rebuild() mask bandwidth-accounting corruption as KSFT_SKIP
when rebuilder() hits -EBUSY?

When a rebuild races between cpuset_can_attach() and cpuset_attach() of
enter(cg_p, pid) and drops P's reservation, the next enter(root, pid)
underflows P's unsigned dl_b->total_bw in __dl_sub().  On the next write
to sched_rt_runtime_us, sched_rt_handler() -> sched_dl_global_validate()
sees new_bw * cpus < dl_b->total_bw and returns -EBUSY.

Because rebuilder() turns every write_file() error into _exit(1),
move_vs_rebuild() converts that -EBUSY into KSFT_SKIP instead of
KSFT_FAIL.  Distinguishing -EBUSY from environment errors (or verifying
sysctl writability once up front) would avoid masking the bug under test.

[ ... ]

> +static int became_deadline(int thread, int leader, const char *name)
>  {
> +	int base_p, base_r, ret =3D KSFT_PASS, i, raced =3D 0;
> +	int need =3D (2 * thread + leader) / 10, fits;
> +	uint64_t start, len;
>  	pid_t pid;
> =20
> +	base_p =3D probe(cg_p);
> +	base_r =3D probe(root);
> +	if (base_p < 0 || base_r < 0)
> +		return KSFT_FAIL;
> +	fits =3D base_p >=3D need;
> +	if (base_p < 2 * thread / 10) {
> +		ksft_print_msg("%s: P admits %d probe tasks, %d needed\n", name, base_=
p,
> +			       2 * thread / 10);
> +		return KSFT_SKIP;
> +	}

[Severity: Low]
Can became_deadline() silently invert the with-room and no-room variants
under non-default bandwidth settings?

Computing fits from base_p >=3D need means move_became_deadline() (need 7)
runs the no-room path and reports PASS if base_p is 4..6 (for example with
a larger fair server), while move_became_deadline_no_room() (need 10) runs
the with-room path if base_p is 10 (100% RT bandwidth with the fair server
off).  In addition, base_r is never checked against the headroom needed in
root, so insufficient room there fails instead of skipping.  Passing the
expected fits flag and skipping when base_p or base_r does not match would
keep each variant's contract intact.

[ ... ]

> +	} else {
> +		sleep_ns(2 * PERIOD);
> +		if (admits_in(cg_p, with_p, "P, which the thread left") ||
> +		    admits_in(root, with_r, "the root domain of the thread"))
> +			ret =3D KSFT_FAIL;
> +	}
> +	reap(pid);
> +	return ret;
>  }

[Severity: Low]
Should move_affinity_changed() and move_affinity_became_deadline() wait
for the 0-lag time and check bandwidth recovery after reap(pid)?

Unlike the other FROM_OUTSIDE move cases, neither function records
base_p/base_r before spawning pid, sleeps 3 * PERIOD after reap(pid), or
verifies that free bandwidth recovers.  When reap(pid) kills the process,
the deadline thread wakes to exit and can leave departed bandwidth on
dl_departed_list, polluting move_died() right after (and on early error
exits in move_affinity_became_deadline(), pid is still in cg_p).

The later commit "selftests/sched: Test parameter changes in
deadline_bw_test" adds bw_settled() between cases, but it is a no-op
without debugfs and does not verify post-reap recovery.

[ ... ]

> +static void *late_killer(void *arg)
> +{

[ ... ]

> +	mv_state[4] =3D late.kill;
> +	late.ret =3D syscall(SYS_tgkill, late.tgid, late.pid, SIGUSR1) ? -errno=
 : 0;
> +	late.done =3D now_ns();
> +	return arg;
> +}

[ ... ]

> +		pid =3D pinned_mover(2048, 0);
> +		if (pid < 0 || child_up(name, 0)) {
> +			reap(pid);
> +			return mv_state[0] =3D=3D -2 ? KSFT_SKIP : KSFT_FAIL;
> +		}

[Severity: Low]
Can dl_sleeper_tid() miss the SIGUSR1 wakeup from late_killer() in
move_died()?

For iterations i >=3D 1, move_died() does not wait for dl_sleeper_tid() to
reach sleeping state before releasing late_killer().  With SIGUSR1
unblocked between checking mv_state[4] and calling pause(), the signal can
arrive in the window between them:

dl_sleeper_tid()                  late_killer()
  mv_state[0] =3D 1
  while (!mv_state[4])            (true)
                                    mv_state[4] =3D 1
                                    tgkill(..., SIGUSR1)
  no_op(SIGUSR1)
  pause()                         <-- sleeps until reap(pid)

The deadline thread then stays asleep until reap(pid) kills it after
enter(cg_p, pid) completes, silently skipping the death-during-move race
on that iteration.  Blocking SIGUSR1 and using sigsuspend() (or waiting on
a pipe/futex) eliminates the lost wakeup.

[ ... ]

> +		if (ret =3D=3D KSFT_PASS &&
> +		    (admits_in(cg_p, base_p, "P, which the thread left") ||
> +		     admits_in(root, free_r - 3, "the root domain of the thread"))) {

[Severity: Low]
Can the repeated probe(root) loops and 2,048-thread spawns push
deadline_bw_test past the 600s kselftest timeout on large systems?

probe(root) forks a child and serially creates, handshakes, and joins
roughly 9 * (ncpus - 1) deadline threads plus a 300ms sleep.  Calling it
inside loops in move_vs_rebuild() (6 rounds), became_deadline() (30
iterations), move_affinity_changed() (20 iterations), move_died(),
move_normalized(), and woken() (12 iterations each) scales as
O(iterations * ncpus) on 128-256 CPU hosts.

In addition, move_died(), move_normalized(), and woken() spawn a fresh
2,049-thread pinned_mover(2048, 0) per iteration,
move_affinity_became_deadline() spawns 2,048 sleeping threads despite
running sequentially with no concurrent racer, and
server_write_vs_rebuild() runs 300 partition-toggle rebuilds without a
wall-clock cap, while tools/testing/selftests/sched/deadline/settings
stays at timeout=3D600.  Probing root once after each loop (or using
total_bw_of() when debugfs is present), using pinned_mover(0, 0) in
move_affinity_became_deadline(), and time-bounding
server_write_vs_rebuild() would keep runtime bounded.

[ ... ]

> +		if (write_file(cg_p, "cgroup.freeze", "1")) {
> +			ksft_print_msg("P cannot be frozen\n");
> +			reap(pid);
> +			return KSFT_SKIP;
> +		}

[Severity: Low]
Can early exits in frozen_moved_switched(), move_back_cpu_offline(), and
move_isolated() pollute the next test case with lingering 0-lag bandwidth?

A killed deadline task whose 0-lag time is still in the future stays on
dl_departed_list, and dl_clear_root_domains() preserves its bandwidth
across root-domain rebuilds.  Returning right after reap(pid) without
sleep_ns(3 * PERIOD) can lower the baseline probed by the next case and
trigger a cascading failure (for example, frozen_moved_switched() skipping
when cgroup.freeze is unavailable, move_back_cpu_offline() failing before
setaffinity_vs_rebuild(), or move_isolated() failing before
move_isolated_refused()).

The later commit "selftests/sched: Test parameter changes in
deadline_bw_test" adds bw_settled() to run_p_cases(), but it is a no-op
without debugfs, never checks isol[0], and is not called in the hp_cases[]
loop.

[ ... ]

> +	pid =3D fork_child("the server writer");
> +	if (!pid) {
> +		for (i =3D 0; !w->stop; i++) {
> +			err =3D server_put(cpu, "runtime",
> +					 SERVER_RUNTIME + (i & 1) * SERVER_RUNTIME / 100);
> +			w->writes++;
> +			if (err =3D=3D -EBUSY)
> +				w->busy++;
> +			else if (err)
> +				w->other++;
> +		}
> +		_exit(0);
> +	}

[ ... ]

> +	w->stop =3D 1;
> +	reap(pid);
> +	pid =3D 0;
> +	ksft_print_msg("%ld changes of the server, %ld refused with EBUSY, %ld =
failed otherwise\n",
> +		       (long)w->writes, (long)w->busy, (long)w->other);
> +	if (!w->busy && !w->other && w->writes)
> +		ret =3D KSFT_PASS;

[Severity: Low]
Can reap(pid) immediately after w->stop =3D 1 drop an error count on the
final server_put() in server_write_vs_rebuild()?

reap() sends SIGKILL unconditionally without waiting for the child to exit
voluntarily.  If SIGKILL lands between w->writes++ and
w->busy++/w->other++ (or while the final server_put() is returning an
error), that error is lost; if a delayed child is killed before its first
write, the test fails spuriously with w->writes =3D=3D 0.  Waiting briefly
with waitpid(..., WNOHANG) for the child to observe w->stop before falling
back to reap(pid) avoids the race.

[ ... ]

> @@ -5117,258 +7609,527 @@ static pid_t departed_owner(void)

[ ... ]

> +	if (snprintf(cg_h, sizeof(cg_h), "%s/deadline_bw_h", root) >=3D (int)si=
zeof(cg_h))
> +		goto out;

[ ... ]

> +	bw =3D (30 * NSEC_PER_MSEC << 20) / PERIOD;	/* as to_ratio() */

[Severity: Low]
Does the path-length check in affinity_moved_asleep() skip silently
without printing a reason?

ret is initialized to KSFT_SKIP, so jumping to out: returns KSFT_SKIP
without a ksft_print_msg() reason (and runs an unnecessary
sleep_ns(3 * PERIOD) on the way out).  Also, the bandwidth calculation
below duplicates the existing bw_of(30 * NSEC_PER_MSEC, PERIOD) helper.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797258819.gi=
t.mathieu.desnoyers@efficios.com?part=3D29
