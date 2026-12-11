Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797010807;
	b=ReltPFoF+v//CFoewjOskz+guMu2y/fD/tylU2YcChCeshRSP+qwpQyFCwXcqukJt2Fq
	 7e8ZN4SB9o4VIAneGNbA1vkhaKMnnRpsxXWjNK7vUcJE2LCqf4M43yaAbwfVfEkMTBio5
	 fpfd1q+trRFi6hppF5+KbAsEN6JrvQMS3tfTbbzRLKqWQj9A/nx7lKjhgEtEiLynw00cU
	 mpWnGsjkKje2gITOAHw4vW9e1e96HsdTk57gRKdMzCI3wloiGgPY9KZJTfOU9vNvgkIFh
	 HP5za6SejKS8mal+tNNOdgZNL/tqzBYvTYWtLFrPqskWCK7xYX/xhUlLF3OIXo7no/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010807;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=I+pOzaYBGnz3JYyLDlrug9tG7ztVTnMXH6+hbJIgjnk=;
	b=GwneRB5wtwE0w8842w1ul4yyaPucJa+DEGT9MNBLfsQ73uJ5TPCoUgSmbgbmZm1EfZU7
	 HJMUS6g42QbUoCE9ATNsD+lHH2AmeiSb+kZKq8P7+j/zIbVLB1vzwlQve+f+gIsGCNJ27
	 JLky+XZlZDMWrS1olj59Bzrt1l0B4sCCEBhoBKlCR4zBolEfP2puxmH6nIL5eHnKP1cvl
	 IWOPjUfqUc9afF5NRqRu2pxtsSOUmgr9iw3UrTICEs0icFE64WU389/p4WvPFUqh6R4FR
	 oy3GEZE1Ub4denx9o9IEEfeJNid2V3CDy4yPvhzYJQ7ZMGeQ8MDqmTD/lJu+7MyXbnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FFEsLRf1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5133606A31A;
	Fri, 11 Dec 2026 17:40:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FFEsLRf1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 171331F01564;
	Fri, 11 Dec 2026 17:40:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797010807;
	bh=I+pOzaYBGnz3JYyLDlrug9tG7ztVTnMXH6+hbJIgjnk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FFEsLRf1UjO80tgHq4IAcO0aX+pgC0CrR3cH/P8hQR4jJHu2EWKmvdd0c4FJjKFbc
	 kc9PO+6k+wWQEKu1l67agK0O3gnLvunUQnIuofzvHetHBI7glpaKxI0y5R2NQs66VA
	 FO3VCtQ8smBBYP+/EG/b14ikwi4aC4bhF3VDa7ZwaMZ6Aa4Krdj0U7JGvR70xsia3+
	 ihqpLtIEL70QqKWADkEVV6suvl3BdwwM0IvyXURnMbpv6n2xmwhAJb+U8BxWkUk54U
	 GApJv2/NU0XKZkvirv411AYMla6Ub9oUGFFusRs3mTBQ7v3yDq0AFZJsrVMGv70ujh
	 WE1fqyig1hcZw==
Message-ID: <sashiko-outbox-264155@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 23/58] sched: Make deadline policy changes wait for
 a cpuset attach
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <96699cce20b0dbbce7ac8752235445e8637329b9.1797008330.git.mathieu.desnoyers@efficios.com>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com>
 <96699cce20b0dbbce7ac8752235445e8637329b9.1797008330.git.mathieu.desnoyers@efficios.com>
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
Date: Fri, 11 Dec 2026 17:40:06 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] cgroup/cpuset: data race on attach_ctx.in_progress in
  cpuset_lock_no_attach()
- [Low] cgroup/cpuset: duplicated wait loop in cpuset_lock_no_attach()
--

commit d95b41aa012e512ddf6a5ac39b970924ddbc763c
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

sched: Make deadline policy changes wait for a cpuset attach

This commit adds cpuset_lock_no_attach() and uses it in
__sched_setscheduler() so deadline policy changes wait for any
in-progress cpuset attach to finish before acquiring cpuset_mutex.

> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
> index e5176ec7091f7..7fb44094c31f4 100644
> --- a/kernel/cgroup/cpuset.c
> +++ b/kernel/cgroup/cpuset.c
> @@ -379,6 +379,34 @@ static void wait_attach_done_lock(void)
>  	}
>  }
> =20
[ ... ]
> +int cpuset_lock_no_attach(bool killable)
> +{
> +	if (!killable) {
> +		wait_attach_done_lock();
> +		return 0;
> +	}
> +	for (;;) {
> +		mutex_lock(&cpuset_mutex);
> +		if (!attach_ctx.in_progress)
> +			return 0;
> +		mutex_unlock(&cpuset_mutex);
> +		if (wait_event_killable(cpuset_attach_wq,
> +					attach_ctx.in_progress =3D=3D 0))
> +			return -EINTR;

[Severity: Low]
Is this a data race on attach_ctx.in_progress?  wait_event_killable()
reads attach_ctx.in_progress outside cpuset_mutex without READ_ONCE(),
while cpuset_can_attach() and dec_attach_in_progress_locked() update it
with plain increments and decrements under cpuset_mutex.

This will trigger KCSAN warnings when a deadline policy change waits on
an active cpuset attach.  Using READ_ONCE() for the lockless wait checks
and WRITE_ONCE() for the updates (or converting attach_ctx.in_progress to
atomic_t) would eliminate the race.

> +	}
> +}

[Severity: Low]
Could cpuset_lock_no_attach() and wait_attach_done_lock() share a single
wait loop?  Right now cpuset_lock_no_attach() duplicates the
lock-check-unlock-wait loop from wait_attach_done_lock() right above it,
risking future divergence between the killable and unkillable paths.

Implementing the loop once in cpuset_lock_no_attach() and having
wait_attach_done_lock() call cpuset_lock_no_attach(false) would avoid the
duplication.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797008330.gi=
t.mathieu.desnoyers@efficios.com?part=3D23
