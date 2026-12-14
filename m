Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263617;
	b=yusHplkofhKIZ/yBMz0oj6DNUNCv5yYEedvUh6celyj/FU69aJpN4YooOe+/XRxxn+mQ
	 HI0wQcVUtEBHZEq3EJwNeosnuQASpfQuS+2uI6ACSauOeisg7ra9xWGGHg+/AfUtrBB+J
	 W6mPFBFG32/6y1brABOkEoffRL0jlVKvCTJhkeef0riOqGnWikbW6XDv0CQ7a14A9iISP
	 TPNc8rmBGEAsTCkOz5MKKSRM7YIcJnlwRVJLz+LuXzHCqII3HXt5Utzt1OT1YgbBDUYQk
	 K8usSSb5oHlL7DFqAjySrkOgbbLKdPxlKOmMq2nRlzV0OQyCLd+gbuACJpXlcXTe0wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263617;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jTV97+GQwnblARyuklbUyxMbCwYTlKa2EMlZwDjb7pY=;
	b=rfDrQ2XvDdJfTLOm8T5DMa/uR88TJ/DjRrGUc58a5MNYIxqxo3tq32kXUeqnO10TleEe
	 05fpSFs3Yqhe4L4QK2ihNVfhJI2p3G1u4T1LZHVZUE+A1ewl1Hs6IVk5IPwoebvOxr/8d
	 CKrWItf6MHFZGC2tslS57dYQ8/uE4QJhZAmWDZ5YvFnaT9kqAn8l0lUv736cthEeWrClv
	 1RU2lkFinDZEmfLvBQ4sAMaA9jsaicShT+MAYPRiel7wMkNbjvmCANrDNrgiLy4lBO/mC
	 ZQFT+S3jYyBOYseCeLcM5OC21/7pVN5++6polmtLxp4NjhZM1DbFYhMhd77h/hRqhcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="I1kpLI/d";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ADC0606A31D;
	Mon, 14 Dec 2026 15:53:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I1kpLI/d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED06E1F00936;
	Mon, 14 Dec 2026 15:53:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797263617;
	bh=jTV97+GQwnblARyuklbUyxMbCwYTlKa2EMlZwDjb7pY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I1kpLI/dVUlY6oyHnP4or0CosjGKzCZ4MmHkyVyw5Rnnv3WIJSWQ9hA0gzB90PaZM
	 4B+SDMbTd/AcBZcAUnCyTwNXZs/uPjtPHHn0qno2Dcb+63t3xoc0QI2ZT1iid7xSb4
	 mWbvuwYT9mbwyqV6eKGvddfLJGlUfMzbHvB/ui4riL9dJnt9YHpqURnMfGmUaR7JBI
	 wn6WQ8mj5dSSOoIQUzWHpRxL653VbqOmSYhxTJqmsFhW/1Sy7Y/f1wV84tyti63cL5
	 wZEqAdjUKKfVn4G5E4D5AIjPNnXS99L37reICVOfwNXU13sMy+RJPmVLsPxT1YoCMT
	 IdlIbTXFtR/Rg==
Message-ID: <sashiko-outbox-268935@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 23/58] sched: Make deadline policy changes wait for
 a cpuset attach
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <65065a9b13bd7cb5fe89a117d354fc55a993b387.1797258820.git.mathieu.desnoyers@efficios.com>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <65065a9b13bd7cb5fe89a117d354fc55a993b387.1797258820.git.mathieu.desnoyers@efficios.com>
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
Date: Mon, 14 Dec 2026 15:53:36 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] cgroup/cpuset: data race on attach_ctx.in_progress in
  cpuset_lock_no_attach()
--

commit 397a347529700fa296fae25f63cda55c62c110ed
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

sched: Make deadline policy changes wait for a cpuset attach

This commit adds cpuset_lock_no_attach() and uses it in
__sched_setscheduler() so SCHED_DEADLINE policy changes wait for any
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
Does this wait_event_killable() condition introduce a data race on
attach_ctx.in_progress?

cpuset_lock_no_attach() drops cpuset_mutex before reading
attach_ctx.in_progress without READ_ONCE() or data_race(), while
cpuset_can_attach() and dec_attach_in_progress_locked() modify it with plain
increments and decrements under cpuset_mutex.

When a SCHED_DEADLINE policy change waits on a concurrent cpuset attach und=
er
CONFIG_KCSAN, this triggers a KCSAN data-race report, even though the loop
re-checks the counter after re-acquiring cpuset_mutex.

Wrapping the lockless hint read in data_race(), or using READ_ONCE() here
with WRITE_ONCE() on the locked updates, would avoid the KCSAN warning.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797258819.gi=
t.mathieu.desnoyers@efficios.com?part=3D23
