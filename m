Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269673;
	b=qxmszjuqYTaaDhOwSiCZbsYyRZMbB/QLE0OhFdPSE3Z1toKQaPUMRfbEo8zGpcZ1XWR7
	 2FwBlqBtbRTwpLCASuwJYI9yK5iHdw/Nj0ANC/hdV7DLv4IwOLYlf9ylfCIz+zFLqK/+c
	 0neDfS9crW4zghdXQAIDVtEjsiCKTJ9NonbpxIGDPrSM6vF3ltevyooyy2W7GpHMjd0iv
	 0hAS6TW9nSdf79tF7uTXPp5NjtUsnEBb0oYyTlIhK30dLtiCisfS8u2mfzSSefrmSzP4H
	 pKfu3LTmfwYlYixn0TCHgqw1Hxjus0LjxRtoBfevxUJATu+eItMM7UZhowHR8LEQMsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269673;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YPI3J+aUPrDPLBshVC6rr4ABTnJr1XdsBQiW+AMZomc=;
	b=t8Lhb88TMRWFQgs4PtFLc7O81iuA2GHchy3SguX6FeeF+Dpmo96OlIAX9+OZr/7My2iQ
	 1Y3822aY4fg43J6R/u1aHqXWxvZwB+4EbumfM9oU11sPiVS8I0cIe20HH8IyE3iBemG4U
	 0RhQghas2yXxOnGztv22tIx7K5FZvPEnkZo0MkPkTEdjFrOkGw59ms62gb9bXw9azQQVa
	 COSh/R20wVVyTEumAHzPciVKsuJMpp+UnaCUhxqiW/GAQpjUvkwQIKuPUz1BxyWzd5pYM
	 U0n19V6tVhIHKmooMW6bsWekHnvNpXZX7b9CQLhm3p0+mMB3iKlu2x4rp1KhYZOfgZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RvFhcO8a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEE66606A31D;
	Mon, 14 Dec 2026 17:34:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RvFhcO8a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48DA21F01564;
	Mon, 14 Dec 2026 17:34:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797269673;
	bh=YPI3J+aUPrDPLBshVC6rr4ABTnJr1XdsBQiW+AMZomc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RvFhcO8asWQVXG9UDae5rxZekJ6iPQglCcN5KJuSkpGekjuMIi/YrjjKtaFG3OFJS
	 hMqrGry/7mp58hEHxZdTmZuOeVaxn9DkpTwDhH10/fPR0hjsO891E+qAAGuoPYIicK
	 Z5Ghaf28LIZF4D7qcjrJfcpBAtVH5vTCTBXykxqGO11FlzDbktqeL5cEeoeVe8ymv6
	 pgE8L0d8SxJJYb7Z8BDA41B91jhEn3WuOZetdhtQz6GGhii2eVXsHhksu0ksUxBloa
	 wCGyQuGAQR1CdiN88FJAPGdvHqAWQV4gARCzEeUD2tEmd0LUBFbkIYYwxgHHeVZdo3
	 RuUHxFxF9Suzg==
Message-ID: <sashiko-outbox-269168@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 56/58] selftests/sched: Test a deboost during a
 rebuild in deadline_bw_test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <c3c7d0d0087493527cdf0cea36f09e543727c770.1797258820.git.mathieu.desnoyers@efficios.com>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <c3c7d0d0087493527cdf0cea36f09e543727c770.1797258820.git.mathieu.desnoyers@efficios.com>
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
Date: Mon, 14 Dec 2026 17:34:32 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] selftests/sched: unscaled spin_ns() breaks 0-lag assumption
  in race_t()
- [Low] selftests/sched: unbounded dmax latches stalls in
  pi_deboost_during_rebuild()
--

commit 3ff13f93fb7f5c9b05ef00fd745a6807dbe7edcf
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

selftests/sched: Test a deboost during a rebuild in deadline_bw_test

This commit adds the pi_deboost_during_rebuild test case to
deadline_bw_test to verify that a root domain retains a departing task's
bandwidth until its 0-lag time when a PI deboost races with a cpuset
accounting rebuild.

> diff --git a/tools/testing/selftests/sched/deadline/deadline_bw_test.c b/=
tools/testing/selftests/sched/deadline/deadline_bw_test.c
> index 40d9b9e451e9d..a0f8dedf6956e 100644
> --- a/tools/testing/selftests/sched/deadline/deadline_bw_test.c
> +++ b/tools/testing/selftests/sched/deadline/deadline_bw_test.c

[ ... ]

> @@ -13362,6 +13362,417 @@ static int affinity_vs_setattr(void)
>  	return ret;
>  }

[ ... ]

> +			if (set_deadline(0, RACE_T_RUNTIME, RACE_T_PERIOD)) {
> +				set_flag(&rs->t_ready, -i);
> +				continue;
> +			}
> +			/* 2ms left: the 0-lag time is 20ms before the deadline. */
> +			spin_ns(RACE_T_RUNTIME - 2 * NSEC_PER_MSEC);
> +			set_flag(&rs->t_ready, i);

[Severity: Medium]
Can spin_ns() leave more than 2ms of scaled dl_se->runtime on systems with
frequency or CPU capacity scaling?

dl_scaled_delta_exec() scales non-reclaiming SCHED_DEADLINE execution by
arch_scale_freq_capacity() and arch_scale_cpu_capacity(), while spin_ns()
uses unscaled CLOCK_THREAD_CPUTIME_ID.  On bare-metal CPUs running below
full frequency or capacity, 18ms of spinning leaves extra scaled runtime.

dl_time_to_zerolag() then places T's 0-lag time proportionally earlier than
the hardcoded t_go + 180ms skip guard in pi_deboost_during_rebuild().  If R
legitimately drops T before total_bw_of() finishes, the guard evaluates
false and the test reports a false "T is missing" failure.

Since this case already requires CONFIG_SCHED_DEBUG, could it use
dl_runtime_left() to compute T's actual 0-lag bound?

[ ... ]

> +		/* Leave W 20ms to block, then aim its timeout at the write. */
> +		lead =3D (int64_t)((double)rand() / RAND_MAX * 1.2 * dmax);
> +		abs =3D realtime_ns() + 20 * NSEC_PER_MSEC + dmax;
> +		rs->w_abs =3D abs;

[ ... ]

> +		d =3D now_ns() - m0;
> +		if (d > dmax)
> +			dmax =3D d;

[Severity: Low]
Should dmax be capped or decayed so a single slow toggle_q() call does not
poison the rest of the 25s run?

Both the warmup and main loops monotonically latch the maximum write
duration into dmax.  If one cpuset.cpus.partition write stalls (for
instance from VM preemption or a slow RCU grace period during
rebuild_sched_domains()), dmax stays inflated for all remaining rounds.

Once dmax reaches around 142ms, abs lands past T's 180ms 0-lag time and
every remaining round is skipped, leaving the race untested.  Above 100ms,
lead can also exceed 20ms + dmax, putting abs - lead in the past so
toggle_q() runs and finishes before W's timeout.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797258819.gi=
t.mathieu.desnoyers@efficios.com?part=3D56
