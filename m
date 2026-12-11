Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011019;
	b=EjpGP/bEvcx2HI+HXE06Ic1H6HQ8grYkPuDnmzWcFgBideTjR9hl7CrO8Y8SG1B4NjZw
	 /lQtdsvG6b8FHtZGw64cQFevoUvG7es99nfyOePTVjnv+i57IXHZHJTpRjKCj8SXduhwh
	 Yjtpl+V91UCPr/2iUkkMwWIpQXWOcjBHAUNYuFjUGzh8HVJNjDO7tJWgCgVDdLyBs8cdj
	 qLM/sd+FekC0YeXx/BuZ0kLiq31Ck9grzMeaAPbPGhKG/06bMWaavazNGauWZJZfI/2Q+
	 q7w/NJeZPHDIJNpnhbz0KZDmxKQtFPZV/02Br5C1seuAYgmx1NsVDr8EYD1NqdL7PJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011019;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=givTEb+01vyS2bdiUCTrUlxVb5NKKwMpWqvK/kBvncY=;
	b=p6WPRXzCQvVcIiJQrrnMDfOU/dP8FRegv5sGlFjZOKqtdwp2r3yxOV2swq7sgtNnwRxf
	 mSsAeKDX8iWZVaYytvDSV/eeYOZBUxsv5DPWg/cT/sHtyZFtr5vibvA+TxetZHT1QmUIO
	 dARISdDOchmE0H7fxWvNt/tOOBIEejcSptgxnZ30s3tw1an7Zm0sRXn46QGPsOZF7AeTB
	 ZvvGsIg8OeLr1gBMc+oj+nDBv7HIF5X+yFvnyPcHMx6ED8ZuKDFPRVv1bzytCOL5UiDEB
	 hGXHtH6DedeTQ130TWHcaxrX594nIxaBnODpLFJ8BRBBTl0cs6MFrLB/+Yq/CT+66mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o1gcq8tS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91FF8606A329;
	Fri, 11 Dec 2026 17:43:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o1gcq8tS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCCB51F01564;
	Fri, 11 Dec 2026 17:43:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797011019;
	bh=givTEb+01vyS2bdiUCTrUlxVb5NKKwMpWqvK/kBvncY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=o1gcq8tS2Dg1KgSlAmcDgglYdKUO9WuLAT5UAxTJcAEob0E9DgGolFJjbkI/I4lms
	 MdQ13A4RMRU5Rb53aFp4OGEquUr7LH6ACdzacB6mqM2ylPEWVZMaaz+HJ5mpOBgQzZ
	 cM+287LV543TxCVZv5ZtS4QPBtSzkM/EOmUzKyvfLbWUJ0xl8kscq4jUDc/Her9n6C
	 peErPRk+Kx5Tc5C/vN/ZIZrrUt/TRcFqHJv0BCD5/uR2gHSxM/b/1CWx2Yqn1OWowc
	 5GIjOraghMOv0AKBwtZUfY2JEn/IsifdGOx/sGPnwXDGABIvDnkRGlR/Ocne8pf2mo
	 mjXSGmsrt3FCQ==
Message-ID: <sashiko-outbox-264161@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 26/58] sched: Make sched_setaffinity() wait for a
 cpuset attach
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <462b59d4bf2dd0d1380d84ad166c0fc2719896c1.1797008330.git.mathieu.desnoyers@efficios.com>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com>
 <462b59d4bf2dd0d1380d84ad166c0fc2719896c1.1797008330.git.mathieu.desnoyers@efficios.com>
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
Date: Fri, 11 Dec 2026 17:43:38 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] sched: unbounded retry loop in sched_setaffinity() on policy
  toggles
- [Medium] sched: unmarked lockless read of p->policy in
  sched_setaffinity()
--

commit 71e3ae8f649a9e76a9f2426657325110e444d2a0
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

sched: Make sched_setaffinity() wait for a cpuset attach

This commit makes sched_setaffinity() wait for any in-progress cpuset
attach before updating the affinity of a SCHED_DEADLINE task, retrying
with cpuset_lock_no_attach() if a lockless policy read races with a
transition to SCHED_DEADLINE.

> diff --git a/kernel/sched/syscalls.c b/kernel/sched/syscalls.c
> index b608b0e588761..2abaf96b46c69 100644
> --- a/kernel/sched/syscalls.c
> +++ b/kernel/sched/syscalls.c

[ ... ]

> @@ -1358,13 +1379,34 @@ long sched_setaffinity(pid_t pid, const struct cp=
umask *in_mask)

[ ... ]

> +	for (;;) {
> +		dl =3D task_has_dl_policy(p);
> +		ac =3D (struct affinity_context){
> +			.new_mask  =3D in_mask,
> +			.user_mask =3D user_mask,
> +			.flags     =3D SCA_USER | (dl ? 0 : SCA_DL_NOWAIT),
> +		};
> +		if (dl) {
> +			retval =3D cpuset_lock_no_attach(true);
> +			if (retval)
> +				break;
> +		}

[Severity: Medium]
Should this lockless read of p->policy use READ_ONCE()?

task_has_dl_policy(p) does a plain load of p->policy while
__setscheduler_params() writes it concurrently, triggering a KCSAN data
race when sched_setaffinity() and sched_setattr() race on the same task.

The compiler can also reload p->policy between ac.flags and if (dl).  If
ac.flags sees SCHED_DEADLINE (omitting SCA_DL_NOWAIT) while if (dl) does
not, __sched_setaffinity() runs on a deadline task without waiting for a
cpuset attach.  The opposite reload leaks -EAGAIN to userspace.

Using dl_policy(READ_ONCE(p->policy)) here, paired with WRITE_ONCE() in
__setscheduler_params(), guarantees a single load and silences KCSAN.

> +		retval =3D __sched_setaffinity(p, &ac);
> +		if (dl)
> +			cpuset_unlock();
> +		if (dl || retval !=3D -EAGAIN)
> +			break;
> +	}

[Severity: Medium]
Can this retry loop livelock if another thread repeatedly toggles p's
policy between SCHED_DEADLINE and another policy?

CPU0                                CPU1
sched_setaffinity(p)
  for (;;) {
    dl =3D task_has_dl_policy(p)
      /* false -> SCA_DL_NOWAIT */
                                    sched_setattr(p, SCHED_DEADLINE)
    __sched_setaffinity(p, &ac)
      -> -EAGAIN
                                    sched_setattr(p, SCHED_OTHER)
    /* next iteration: dl is false again */  <-- unbounded retry

Because dl is re-read at the top of every iteration instead of forced to
true after -EAGAIN, the loop can spin without bound.  The -EAGAIN path
never checks fatal_signal_pending(current) and, without preemption or
CONFIG_CPUMASK_OFFSTACK, has no scheduling point.

Reading dl once before the loop and setting dl =3D true on -EAGAIN bounds
it to at most two iterations and ensures the killable wait is entered,
matching the retry in __sched_setaffinity().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797008330.gi=
t.mathieu.desnoyers@efficios.com?part=3D26
