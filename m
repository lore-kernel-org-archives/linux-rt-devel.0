Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797610745;
	b=Le55O4/FZX/Mt75U6QYkYpx97910ke2dojZhHUUe46/pX0aX/h//5df+WYFSnc95elsR
	 O2foWZgSJgkmGT4z41DbwvDvtojMB387xwHgNWSw9Ql1ndtrbWgMw1SB0/eVFr7roC3qG
	 xAyQa908lSm7Gb0URx2RzvOJpLattm1hYB4OniKOyZWhf1E1EhTV+M1Q3uqpHdPsUHNET
	 v5PzWDuJKmvKe4dRv+juPmKtaajbzYYsMiH7cN/oh7dZ5T2wNkZ3HYXBQmwcBuTzHC/tu
	 deNKPK/STpX8PhsylH+m2/bbfCYwHv644047mO1b4BGshcyTuczg75rJ7e5DE20q0HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610745;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zp5i5IFzFXwn10RNAI93F/OkkRbYGfPfwh5mKosWum4=;
	b=MQRqxBceaEn6PkE3xmDTaewUBUKNX7nNYgelTgeZdPlkjFwCKZ1h024ZxIN3iSug5J5D
	 sHwEZPrkraCqwhbLx0aFv3g6ZH0GdTwJuH0WBzeRduQb1zxQCiZPnC9yAYoBVj1bCRavh
	 84XJkq6WwG95BHymgkx6cMTlILnjyN/H9NfAjrMOe4uIawpW1xBbCcQyeNj+zhFgn0Hki
	 cn9g0pf8jA3tDNUMTaps0h1z3KptAHD9uURlyz8cB0LP0YOmOUWNdEXCec7612J+wVFIn
	 VoAZ6pvBrA0clcFvA/IE5cJJgtqI2mWkguoxmGkId0kphBk3aZLKa2hbbRUHOpW5yJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fk0GHlUG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D02CB606A32D;
	Fri, 18 Dec 2026 16:19:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fk0GHlUG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7025A1F000DB;
	Fri, 18 Dec 2026 16:19:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797610745;
	bh=zp5i5IFzFXwn10RNAI93F/OkkRbYGfPfwh5mKosWum4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fk0GHlUGYwVwXwK1ghmCiUBHhLQvhBUJMGdsOMWxvlR/wgUbkOFHT8r4kkx7Y/oCE
	 eyJ8UVJdvbiJ3D9U17wFMCf2HeCxaEzhI7DQEMvD4G3vkw9lZ+x8/CxIU3Tt8tyDmi
	 BHsl/1pcrgk/9Fk/MCtC4YseqNJoBvliGssdymeTNW4nTQSne8iGiwYOfhauXKFpme
	 WoKAYyoVI9lmblObGxD8POL8PsgABWuBA7oP7WAzw/7oNai5t6Lt1/af+cbTQEfkBJ
	 1z6Ij6MEmgQCzr5geykCNpkbqZPDswmFg1B/ryaKiFl9eHVM0lQkTHgIHJ77lQ5oy9
	 G1xst0M43xM6g==
Message-ID: <sashiko-outbox-278163@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 15/17] selftests/sched: Test returns and parameter
 changes in deadline_bw_test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <8562865a3cf2350272f9d384f87b02ef45c615a2.1797608828.git.mathieu.desnoyers@efficios.com>
References: <cover.1797608828.git.mathieu.desnoyers@efficios.com>
 <8562865a3cf2350272f9d384f87b02ef45c615a2.1797608828.git.mathieu.desnoyers@efficios.com>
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
Date: Fri, 18 Dec 2026 16:19:05 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] selftests/sched: params_return_full() masks lost bandwidth as
  KSFT_SKIP
- [Medium] selftests/sched: proc_state_of() remaps zero wchan to R
  unconditionally
- [Low] selftests/sched: broken CONFIG_FUTEX_PI check and error wait in
  rb2_t()
- [Low] selftests/sched: server_write_vs_rebuild() races SIGKILL with
  counters
- [Low] selftests/sched: reenter_runnable_case() runs set_other() on
  dead/zero TID
--

commit 4b493df2da684ce020d57350d0c32ab52b1f7490
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

selftests/sched: Test returns and parameter changes in deadline_bw_test

This commit adds nine test cases to deadline_bw_test covering
SCHED_DEADLINE task returns, parameter changes, and fair server writes
during sched-domain rebuilds, and updates proc_state_of() to also check
/proc/<pid>/wchan.

> diff --git a/tools/testing/selftests/sched/deadline/deadline_bw_test.c b/=
tools/testing/selftests/sched/deadline/deadline_bw_test.c
> index 6ff9da9644030..ffdd8918f1b08 100644
> --- a/tools/testing/selftests/sched/deadline/deadline_bw_test.c
> +++ b/tools/testing/selftests/sched/deadline/deadline_bw_test.c

[ ... ]

> @@ -450,7 +472,12 @@ static char proc_state_of(pid_t pid)
>  	p =3D strrchr(buf, ')');
>  	if (!p || p[1] !=3D ' ')
>  		return 0;
> -	return p[2];
> +	if (p[2] !=3D 'S')
> +		return p[2];
> +	snprintf(path, sizeof(path), "/proc/%d/wchan", pid);
> +	if (read_file(path, buf, sizeof(buf)))
> +		return 'S';
> +	return strcmp(buf, "0") ? 'S' : 'R';
>  }

[Severity: Medium]
Can proc_state_of() report 'R' indefinitely for a sleeping task when
/proc/<pid>/wchan exists under CONFIG_KALLSYMS=3Dy?

proc_pid_wchan() in fs/proc/base.c prints "0" not only for tasks still on
a runqueue, but also whenever __get_wchan() returns 0 (for example on
architectures with a stub __get_wchan() such as OpenRISC) or when an LSM
denies ptrace_may_access() for a separate child process as in
move_zero_bw().  In those environments read_file() succeeds with "0", so
waits for proc_state_of() =3D=3D 'S' time out and fail across both new and
existing tests.

[ ... ]

> +	if (ret =3D=3D KSFT_PASS) {
> +		int n =3D probe(NULL);
> +
> +		if (n < 0) {
> +			ret =3D KSFT_FAIL;
> +		} else if (n >=3D 6) {
> +			ksft_print_msg("P has room for two tasks of 60%%\n");
> +			ret =3D KSFT_SKIP;
> +		}
> +	}
> +out:
> +	stop_sleeper(t);
> +	return ret;
> +}

[Severity: Medium]
Does probing after T returns mask lost bandwidth as KSFT_SKIP?

P is a 1-CPU partition root, so if a kernel regression on the return path
drops or double-releases T's 60% reservation, probe(NULL) admits six or
more 10% tasks and params_return_full() returns KSFT_SKIP instead of
failing.  Because measured() only runs its after !=3D before check when
ret =3D=3D KSFT_PASS, returning KSFT_SKIP also bypasses the post-case
accounting verification.

Checking partition capacity with probe(NULL) before starting T, as
params_refused() does, would avoid conflating excess capacity with lost
bandwidth.

[ ... ]

> +	spin_ns(2 * NSEC_PER_MSEC);
> +	rb2_t_locking =3D 1;
> +	if (syscall(SYS_futex, &rb2_pi, FUTEX_LOCK_PI | FUTEX_PRIVATE_FLAG,
> +		    0, NULL, NULL, 0)) {
> +		ksft_print_msg("FUTEX_LOCK_PI: %s\n", strerror(errno));
> +		set_other(0);
> +		return (void *)1;
> +	}

[ ... ]

> +	err =3D pthread_mutexattr_init(&a);
> +	if (!err) {
> +		err =3D pthread_mutexattr_setprotocol(&a, PTHREAD_PRIO_INHERIT);
> +		if (!err)
> +			err =3D pthread_mutex_init(&m, &a);
> +		if (!err)
> +			pthread_mutex_destroy(&m);
> +		pthread_mutexattr_destroy(&a);
> +	}
> +	if (err) {
> +		ksft_print_msg("no priority inheritance mutex: %s\n", strerror(err));
> +		return KSFT_SKIP;
> +	}

[Severity: Low]
Does pthread_mutex_init() with PTHREAD_PRIO_INHERIT actually detect
kernels built without CONFIG_FUTEX_PI?

On modern glibc, pthread_mutex_init() initializes the userspace mutex
without issuing a futex syscall and returns 0 even when CONFIG_FUTEX_PI=3Dn
(when CONFIG_RT_MUTEXES=3Dn), so rb2_t() then fails FUTEX_LOCK_PI with
ENOSYS and the test reports KSFT_FAIL instead of KSFT_SKIP.

Also, when FUTEX_LOCK_PI fails in rb2_t(), rb2_t_locking stays 1 instead
of being set to -1, so the main thread's wait_for() loop spins until its
1-second timeout expires.  Probing SYS_futex directly for ENOSYS and
setting rb2_t_locking =3D -1 on error would handle both.

[ ... ]

> +	if (wait_for(1000, rr_t_ready) || rr_t_ready < 0) {
> +		ksft_print_msg("T never started\n");
> +		goto out;
> +	}

[ ... ]

> +out:
> +	set_other(rr_t_tid);
> +	rr_stop =3D 1;
> +	if (pthread_join(t, &t_ret) || t_ret)
> +		ret =3D KSFT_FAIL;

[Severity: Low]
Can out: call set_other() on a dead or zero TID?

When set_constrained() fails in rr_t(), the thread sets rr_t_ready =3D -1
and returns immediately.  Because untraced non-leader threads autoreap in
exit_notify(), rr_t_tid is released before pthread_join(), so
set_other(rr_t_tid) runs sched_setattr() as root on a freed TID that
could already be reused (or on TID 0 if wait_for() timed out before
rr_t_tid was written).

Guarding set_other(rr_t_tid) with if (rr_t_ready > 0) ensures rr_t() is
still alive in its loop before rr_stop =3D 1.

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
Does calling reap(pid) right after w->stop =3D 1 race SIGKILL against the
child's counter updates?

reap() sends SIGKILL unconditionally before waitpid(), so it can kill the
writer child mid-iteration:

Parent                            Child
w->stop =3D 1
                                  server_put() -> -EBUSY
                                  w->writes++
reap(pid)
  kill(pid, SIGKILL)              <-- killed before w->busy++

That drops the error count on the last iteration, or kills the child
before its first w->writes++ and fails the !w->writes check.  Waiting
with waitpid() on the normal completion path and keeping reap() for error
paths would let the child finish its iteration cleanly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797608828.gi=
t.mathieu.desnoyers@efficios.com?part=3D15
