Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262182;
	b=RND4mvLW+0+iwoX6lh90a6u19ScE+IUekRvP8OyAyrEUqWXAdcdNiQ6diQc7YNoBI51Y
	 qNM5aiQq5Da1REEZd14NptrocTZjB74K3tN9VBLpjZTJSR9TBxGwLATtD9hb3AMR4+2zY
	 h31wdR/xqdxe+u/0COEXuOCv4zg68x47ZAb7Ym1YpohXFRYN4Tt3lOIUsctp1EyUZn3WS
	 8C/1lLon70jk7449v2YjiBVcWjOT/7s37lcL/60gzGbmvzMcMHt/p/yndbYUOeKYG9vHh
	 TYyJUhrBgrI9j+6TL/Z8ep1AuYW0Q11IfdIe3grzHrcPKAkUXY9jqctt/6GT+jayIKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262182;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=K53G7hoI228rlxfeukYIEM+/BNTMgHeuzQRyXyWseP0=;
	b=wUX8903wgocnpGppZR3N6apatxdh+PUcAIE45sa7B6SsiQrBYk1Uap07/vO8HyVUIGDT
	 el3LnF4kQP1aPhkMrCN9B8gXUs9LWHUtr1bZC0j88qmazDSLFT2RgRQfWqiKbCfYM3ISa
	 KHwY2087+bZlUBaAMVH2hiQ0LqXZhWuHC8tI+NW7Q7jsRqWsm3LI8MUxDy49BtO4D42an
	 m6IWEbSnFnfUu5d4AiD6o8zKFoxDakaBjo7CmeO/4xcWzlZ0G5Z999rtVqX4X2y5FfFFr
	 1ypZj81EwhgvWVvfakkBhC8CHdUrOG+nMy1ubX6cD7EMhyCc9bFWyAVZzugMAVs8KQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e05IC39+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AB4E606A31D;
	Mon, 14 Dec 2026 15:29:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e05IC39+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA0D71F00936;
	Mon, 14 Dec 2026 15:29:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797262182;
	bh=K53G7hoI228rlxfeukYIEM+/BNTMgHeuzQRyXyWseP0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=e05IC39+/PtkoNKLZbWIauL8f8NSs0T8335A96QlZrHvriyMAmWG7p5dAWjdTxYZS
	 Cqfh2Ickcpk9jAFM9D9XKtvHWq3Qx6ZhUVNodnVY0HRUgZCuUee2a1AN7E5hJ+kqsc
	 TgkOsFKnqE0J0RP3ojUkt12eS0J2XStI7BnwAYh6cz/ebzo3o5mxekanoGPC8rQJrF
	 mE2whXbRu6qNlIlrjfuQ6906tmymCklICRW9x9mef32yW6VbJ+qVC9fn4lQRc/CfGw
	 +/aadBnAwJMk+1Aw8pAZdc6vz4OwdzfuhMy+rjGjNG4RWUhOw/+Wrk2pw9IrS0OF23
	 9rxh6SROYPaQQ==
Message-ID: <sashiko-outbox-268874@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 15/58] sched/deadline: Record the root domain
 holding a task's bandwidth
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <4e05b077c46f449b7d7cc219e67aa080284b8d94.1797258820.git.mathieu.desnoyers@efficios.com>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <4e05b077c46f449b7d7cc219e67aa080284b8d94.1797258820.git.mathieu.desnoyers@efficios.com>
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
Date: Mon, 14 Dec 2026 15:29:41 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] sched/deadline: unlocked plain read of dl_bw_gen in
  sched_dl_overflow()
--

commit 75b53620d707266449c49e73825da7a09da6c63d
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

sched/deadline: Record the root domain holding a task's bandwidth

This patch replaces dl_departed_cpu with dl_bw_cpu to record a CPU of the
root domain currently accounting for a deadline task's bandwidth, and
updates bandwidth moves, releases, rebuilds, and sched_dl_overflow() to use
it.

Link: https://lore.kernel.org/all/20261103-b4-sched-dl-bw-fixes-v1-1-dd761f=
e005b4@redhat.com/

> diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
> index 137a8509cfe1e..0f57169bf5143 100644
> --- a/kernel/sched/deadline.c
> +++ b/kernel/sched/deadline.c

[ ... ]

> @@ -4365,20 +4424,33 @@ int sched_dl_overflow(struct task_struct *p, int =
policy,
>  	if (new_bw =3D=3D p->dl.dl_bw && task_has_dl_policy(p))
>  		return 0;
> =20
> +	/*
> +	 * counted tells that @p is a deadline task now, and that the root
> +	 * domain of the CPU recorded with it counts its bandwidth. It is
> +	 * false when no CPU is recorded, or when a rebuild dropped that
> +	 * bandwidth. A task that enters the class is handled below. The new
> +	 * bandwidth goes to the root domain of the CPU that dl_task_admit_cpu()
> +	 * returns. That is the recorded CPU when a bandwidth is counted there.
> +	 */
> +	counted =3D task_has_dl_policy(p) && p->dl.dl_bw_cpu >=3D 0 &&
> +		  p->dl.dl_bw_gen =3D=3D dl_bw_gen;
> +	cpu =3D dl_task_admit_cpu(p);
> +	dl_b =3D dl_bw_of(cpu);

[Severity: Low]
Can these unlocked plain reads of dl_bw_gen race with
dl_clear_root_domains()?

normalize_rt_tasks() (via SysRq-N) calls __sched_setscheduler(p, &attr,
false, false) with policy =3D SCHED_NORMAL.  Because pi is false,
__sched_setscheduler() skips cpuset_lock() and dl_accounting_lock(), yet
still calls sched_dl_overflow() for SCHED_DEADLINE tasks.

CPU0                                   CPU1
normalize_rt_tasks()                   dl_rebuild_rd_accounting()
  __sched_setscheduler(..., false)       dl_clear_root_domains()
    sched_dl_overflow()                    lock(&dl_departed_lock)
      p->dl.dl_bw_gen =3D=3D dl_bw_gen         dl_bw_gen++;  <-- data race
      dl_task_admit_cpu(p)

On this path sched_dl_overflow() takes the !dl_policy(policy) &&
task_has_dl_policy(p) branch and never uses counted or cpu, so this
manifests as a KCSAN data race rather than accounting corruption.  Returning
0 early when !dl_policy(policy) && task_has_dl_policy(p), or using
READ_ONCE(dl_bw_gen) paired with WRITE_ONCE() in dl_clear_root_domains(),
avoids the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797258819.gi=
t.mathieu.desnoyers@efficios.com?part=3D15
