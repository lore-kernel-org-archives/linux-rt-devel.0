Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797012670;
	b=Juc+Y5ckT2NT2qPLLmGEUPLKpVjqdRt9CGSgLJTd0zaMb0rnB/rbXbXDSAHKX9OxXTGr
	 wjBap14fFXywlPirXVSiGkk6tGYwvp3dX9XLTVwdXowPj6HEwc9JCJXypWqbfgYohnzBV
	 vZf/41xeviqya4LHombJsuI+aUIb7ov8jSk9k7+gCQJaDlJHkY9RCOo6vxGUSuwS4ITMh
	 beRzs6WN+olce3elSeTSqHCfjhI//PhtrZmZ0EQhgdWwp2U0f7l2Z9xkogoTJWzC88qD6
	 QyW51ARJKWMsGtfiKOh6wnqi4Nemr7wrLQDqHJjfP0FUhCv942QSvLdkcCTVLUOp7EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012670;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mbYDzM+cPYY+w6Ol9e/bTzqyBv/BHrfGYsx85tIZunc=;
	b=bdGvAd90IeTTEObVYPEuH5CqPZLOOvKlXqD+lSQg5qTQZkScEGJxP29vrLn4dgwE/94s
	 1PKrZwh1FbGBDRWjDQkxPbS3E46PemSXZVsD1jbBGqjCooM5NMCcXvm1WP1zeqebjFeZx
	 g4xlDipyju22JKte9ouzA8VW/uC7hij4wJgJLvOmgZQ4Nlq3TqcumSYgpkqghu+aLeJgi
	 jacEhRopvBINBaYV74YVAr7jmRI7jpZpy3nw5Vo8VArU8946pLS8jzBTVmravOIDge1ru
	 alH111kUf1RI28pMRZ7SiPPEudL7I0UiPe2qCnt3lbABTqo0mqS5XTyMspWjwNpHykg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YMSLmC+k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D10C606A31A;
	Fri, 11 Dec 2026 18:11:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YMSLmC+k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B19091F01562;
	Fri, 11 Dec 2026 18:11:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797012670;
	bh=mbYDzM+cPYY+w6Ol9e/bTzqyBv/BHrfGYsx85tIZunc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YMSLmC+kUJ76nG4PwJQr0jY0FtVZgEBFTJILRfcaWatj6+QDtWRt9stKaTA0fLEpI
	 +Xu5PV1Qy4QNrhPEXMhJylP6FnBe7AfapLSNBL0eYtAKlw2s3VwdT/Wz5mqOKxE3MI
	 +NASJYfO4nUEoMQDv2vPOHJvf1rhpDQdQE+hUq4u8w/meeoetGfguVMUJQwhpsCCPT
	 Qpz3nuFTPokF/u6H1MbCUYjIptwME/rvCsRpRC8lgv4qG4UxUjXqdZaLjueqfmM+L0
	 BKeCVA7oOfUZWwJR+ZIjnsNK8JGMEJRhrZudVEcUdTZxUYDCbFpqdNa1bM/mGtIOuH
	 OZNSt7d5T8Akw==
Message-ID: <sashiko-outbox-264228@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 56/58] selftests/sched: Test a deboost during a
 rebuild in deadline_bw_test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <b9c987af104f331077d8dfc83a2fdd11943e6849.1797008330.git.mathieu.desnoyers@efficios.com>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com>
 <b9c987af104f331077d8dfc83a2fdd11943e6849.1797008330.git.mathieu.desnoyers@efficios.com>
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
Date: Fri, 11 Dec 2026 18:11:09 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] selftests/sched: CLOCK_REALTIME delta wraps dmax in
  pi_deboost_during_rebuild()
- [Medium] selftests/sched: unscaled spin_ns() breaks 0-lag assumption
  in race_t()
- [Low] selftests/sched: unbounded dmax latches stalls in
  pi_deboost_during_rebuild()
- [Low] selftests/sched: rs->w_done check races with kernel PI deboost
  in race_w()
- [Low] selftests/sched: missing rs->w_err check masks mutex failures in
  race_w()
--

commit 44691946d350b540341d7cd4e7595d8bde623a32
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

selftests/sched: Test a deboost during a rebuild in deadline_bw_test

This commit adds the pi_deboost_during_rebuild test case to deadline_bw_test
to verify that a root domain's total_bw continues accounting for a
SCHED_DEADLINE task when a priority-inheritance deboost removes it from the
class during a cpuset partition rebuild.

> diff --git a/tools/testing/selftests/sched/deadline/deadline_bw_test.c b/=
tools/testing/selftests/sched/deadline/deadline_bw_test.c
> index f5542a8e1753c..402dbe4e8f465 100644
> --- a/tools/testing/selftests/sched/deadline/deadline_bw_test.c
> +++ b/tools/testing/selftests/sched/deadline/deadline_bw_test.c

[ ... ]

> @@ -13274,6 +13274,401 @@ static int affinity_vs_setattr(void)

[ ... ]

> +			/* 2ms left: the 0-lag time is 20ms before the deadline. */
> +			spin_ns(RACE_T_RUNTIME - 2 * NSEC_PER_MSEC);
> +			set_flag(&rs->t_ready, i);

[Severity: Medium]
Can spin_ns() leave T with much more than 2ms of remaining deadline runtime
on systems with frequency or CPU capacity scaling?

spin_ns() measures unscaled CLOCK_THREAD_CPUTIME_ID, whereas
kernel/sched/deadline.c:dl_scaled_delta_exec() scales non-reclaiming
deadline runtime by both arch_scale_freq_capacity() and
arch_scale_cpu_capacity().  When a bare-metal CPU runs below full capacity
or max frequency, 18ms of spinning consumes less than 18ms of dl.runtime,
bringing T's real 0-lag time earlier than t_go + 180ms.

If T's 0-lag time passes before total_bw_of(cpu[0]) runs, the skip check
(now_ns() > t_go + 180 * NSEC_PER_MSEC) in pi_deboost_during_rebuild() does
not trigger, and the test reports a false "T is missing" failure on a fixed
kernel.  Querying T's remaining runtime with dl_runtime_left() would let the
test compute the actual 0-lag bound.

[ ... ]

> +		if (prio_of(rs->t_tid) !=3D DL_TASK_PRIO) {
> +			/*
> +			 * If W timed out already, the case was late. Skip the
> +			 * round, and wait past the 0-lag time of T.
> +			 */
> +			if (rs->w_done =3D=3D i) {
> +				sleep_ns(2 * RACE_T_PERIOD);
> +				continue;
> +			}
> +			ksft_print_msg("round %d: W does not boost T\n", i);
> +			goto out;
> +		}

[Severity: Low]
Can this one-shot rs->w_done =3D=3D i check race with W's timeout return pa=
th
and spuriously fail with "W does not boost T"?

When pthread_mutex_timedlock() times out, the kernel deboosts T before the
futex syscall returns to userspace, while race_w() only sets rs->w_done
after calling realtime_ns() and checking err:

parent                              W (race_w)
                                    pthread_mutex_timedlock(&race_m, &ts)
                                      futex_lock_pi() times out
                                      deboosts T in kernel
prio_of(rs->t_tid) !=3D DL_TASK_PRIO
rs->w_done =3D=3D i  <-- sees i - 1
                                    rs->w_ret =3D realtime_ns()
                                    set_flag(&rs->w_done, i)

On a late round, the parent can observe T already deboosted in that window
and fail the test instead of skipping the round.  Waiting briefly with
wait_for_step() for rs->w_done =3D=3D i (or checking realtime_ns() >=3D abs=
) would
avoid the race.

[Severity: Low]
Does skipping on rs->w_done =3D=3D i without checking !rs->w_err mask mutex
errors in race_w()?

If pthread_mutex_timedlock() unexpectedly acquires race_m or fails with a
non-ETIMEDOUT error, race_w() records rs->w_err, still sets rs->w_done =3D =
i,
and returns to wait_change() in state S.  The parent then sees T unboosted
and rs->w_done =3D=3D i, so it skips the round instead of failing; if the e=
rror
persists, checked stays 0 and the test returns KSFT_SKIP instead of
KSFT_FAIL.

> +		ts.tv_sec =3D (abs - lead) / NSEC_PER_SEC;
> +		ts.tv_nsec =3D (abs - lead) % NSEC_PER_SEC;
> +		while (clock_nanosleep(CLOCK_REALTIME, TIMER_ABSTIME, &ts, NULL) =3D=
=3D EINTR)
> +			;
> +		w0 =3D realtime_ns();
> +		if (toggle_q(&q_root)) {
> +			ksft_print_msg("round %d: Q cannot change between root and member\n",=
 i);
> +			goto out;
> +		}
> +		d =3D realtime_ns() - w0;
> +		if (d > dmax)
> +			dmax =3D d;
> +		if (wait_for_step(1000, 100 * NSEC_PER_USEC, rs->w_done =3D=3D i) || r=
s->w_err) {
> +			ksft_print_msg("round %d: the wait of W did not time out\n", i);
> +			goto out;
> +		}

[Severity: Medium]
Can a backward CLOCK_REALTIME step during toggle_q() wrap d and permanently
poison dmax?

Because d is an unsigned uint64_t, a negative realtime_ns() - w0 wraps near
UINT64_MAX and latches into dmax.  On the next round, abs wraps while
abs - lead becomes negative; dividing that negative int64_t by unsigned
NSEC_PER_SEC produces a far-future ts.tv_sec, hanging clock_nanosleep()
until the kselftest runner kills the test binary.  (A forward wall-clock
step similarly inflates dmax.)  Measuring d with monotonic now_ns() as in
the warmup loop, while keeping w0 only for the diagnostic print, avoids
this.

[Severity: Low]
Even with a monotonic clock, can a single transient stall in toggle_q()
permanently latch an unbounded dmax for the rest of the 25s loop?

A one-off stall over ~142ms pushes abs past T's ~180ms 0-lag time on every
remaining round so all later rounds are skipped, and a stall over ~834ms
(making 1.2 * dmax > 1000ms) can leave abs more than 1000ms away after a
normal toggle_q(), causing the fixed 1000ms wait_for_step() to fail with
"the wait of W did not time out".  Capping or decaying dmax would prevent
one outlier from breaking subsequent rounds.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797008330.gi=
t.mathieu.desnoyers@efficios.com?part=3D56
