Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268982;
	b=WHBjvebobjwnnLcX+92ciLn7Nw4YdkKGn4UUJ5emD2lN7dhvpYlXJekkR9F3/vOapfBz
	 G4o/FKwVZe0RgtiO68DJ/CECeCfHUDrzV7sD+oF0amPUe+2GOhtKdEDB0oA4Kvav8DpaJ
	 IF4XJ4xCbHJPOxH3y6raulttF0I+BPmSFSvkWEB27+lCj8gp3sRdgpgfn9gE6V/PFZ0O6
	 Xe+dau6Chvm+vR1CNNFJTfHZD/Mt1cTmUOoQmnjql1ol3PcD2cpwf6Oul5k7zV6Yj+IId
	 j9ft6laWnWUEEThZIAWrAdhQqAaeDAfSy/A4H9BahbufYkzlePW/vlmfz18HablZGLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268982;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9YtXKKATYZkeQFlT7yI708XVgG4qOR8ddXmZPi1JcZ8=;
	b=rnKUIZ9lSIf2D6CUKEqbpza34b3Pgo3kxCZldYJjHfA4dv1wx2YN5j05n7NTCGJrHZEZ
	 nuXw/ruD5jh7edT4EY+7Ow4WOdQPQFh6YaUvs5H33VBWmJtyt9mxCN+F0KkecIGHlToqf
	 WKg4Cepo/jmLx8q18zgbWC4wBOAKlOyh8oeYGfX43d75L53uSZninQHSIPOur5CWRQ9D2
	 nP/kBcbhjFZjYuBa8pSElUjKziCqxp0Y2hmN7r0xXP7u6za7Rb82lhxbpswriQdZVzz2Q
	 I+8e8TLpumv80CoYnvYoYAWDr6Y4i//xH7S7HBFX9hnotblRX17q0JY7DxBbjqbGDAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wb6eFpN+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B1C0606A684;
	Mon, 14 Dec 2026 17:23:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wb6eFpN+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4D761F00936;
	Mon, 14 Dec 2026 17:23:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797268982;
	bh=9YtXKKATYZkeQFlT7yI708XVgG4qOR8ddXmZPi1JcZ8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Wb6eFpN+z+0pHDPTCzJ+4nwwgRp5U9xYohX6uhH3pNkFXUb1KjMJWc+rdVecBKK0x
	 azOpX6JDBe+9hz2CAOYKkGZX1fV/Oe9qRwK46FsHg7e0P2hFSWuPDRTLk0oJMiNxqF
	 kAmP8NnpJW2LXQ5fuujn69hQTRJfSGqj0aS6lS4ChewwPJ+NZ6HITC+lpMuNSkdRsS
	 pn9UozEd2JEM3Bp8MTwo0GUxZ2zYuIh3AGerQSWkyZ60ZVdOz2lFM8+iBoNTxl0k2c
	 7w6B5mxLhRZCFDxyfhUnX2bClI+Rm5idMMzB2Do/c8v0KzGUYuU4HXheooua/3B3p2
	 eTjQhbD46s0cA==
Message-ID: <sashiko-outbox-269140@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 52/58] sched/deadline: Count again a departed task
 that a boost brings back
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <532fa6fdab36b3b7db896ac00e2080fdb815c6fe.1797258820.git.mathieu.desnoyers@efficios.com>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <532fa6fdab36b3b7db896ac00e2080fdb815c6fe.1797258820.git.mathieu.desnoyers@efficios.com>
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
Date: Mon, 14 Dec 2026 17:23:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] sched/deadline: missing acquire/release ordering on dl_bw_gen
  and dl_bw_cpu
--

commit dfcb3f203ccc745efe3495a7efbad99f278a0c14
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

sched/deadline: Count again a departed task that a boost brings back

This commit recounts a departed task's bandwidth in dl_task_undepart() if
a root domain rebuild dropped it while departed, and marks left-out
departed tasks in dl_bw_skip_gen so dl_bw_move_blocked() allows the
recount during the task-list walk.

> diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
> index ee59ec923897a..747d98972cbeb 100644
> --- a/kernel/sched/deadline.c
> +++ b/kernel/sched/deadline.c

[ ... ]

> @@ -4875,6 +4897,14 @@ static void dl_clear_root_domains(void)
>  		 */
>  		dl_record_bw_cpu(dl_se, cpu);
>  		WRITE_ONCE(dl_se->dl_bw_gen, dl_bw_gen);
> +		continue;
> +left_out:
> +		/*
> +		 * The walk counts only the tasks in the class. It can pass
> +		 * this task before a boost brings it back. Mark the task, so
> +		 * that dl_bw_move_blocked() lets the boost count it at once.
> +		 */
> +		WRITE_ONCE(dl_se->dl_bw_skip_gen, dl_bw_gen);
>  	}
>  }

[Severity: Medium]
Can setting dl_bw_skip_gen here expose a torn read of dl_bw_cpu and
dl_bw_gen in dl_task_bw_elsewhere()?

Marking left-out departed tasks in dl_bw_skip_gen makes
dl_bw_move_blocked() return false before the rebuild walk reaches them.
If a boosted departed task has no active CPU in its mask or cpuset,
dl_task_undepart() leaves dl_bw_gen stale while dl_bw_skip_gen matches.

Because writers publish dl_bw_gen with WRITE_ONCE() and
dl_task_bw_elsewhere() loads dl_bw_cpu before dl_bw_gen without acquire
ordering, a remote wakeup can race with dl_add_task_root_domain():

CPU0 (rebuild walk)               CPU1 (remote wakeup)
dl_add_task_root_domain(p)        sched_ttwu_pending()
  lock(&p->pi_lock)                 lock(&rq_c2->lock)
  lock(&dl_departed_lock)           task_woken_dl(rq_c2, p)
                                      dl_task_bw_elsewhere(p, c2)
                                        bw_cpu =3D READ_ONCE(dl_bw_cpu)
                                        /* stale bw_cpu in rd2 */
  dl_record_bw_cpu(&p->dl, c1)
  /* c1 is in rd1 */
  WRITE_ONCE(dl_bw_gen, G)
                                        dl_bw_move_blocked(p) -> false
                                        READ_ONCE(dl_bw_gen) =3D=3D G
                                        rd(bw_cpu) =3D=3D rd(c2)  <-- torn =
read

dl_task_bw_elsewhere() then returns false and skips dl_task_move_bw(),
leaving p running in rd2 while its bandwidth is accounted in rd1.  This
allows temporary bandwidth over-admission or spurious admission
rejections until a later wakeup, migration, or rebuild.

dl_task_bw_rd() has the same gap under p->pi_lock alone: loading
dl_bw_cpu before dl_bw_gen and dl_bw_def against dl_task_release_bw() or
dl_task_move_bw() can return a phantom root domain to
dl_task_leaves_span(), causing spurious -EBUSY on CPU offline.

Publishing p->dl.dl_bw_gen with smp_store_release() after updating
dl_bw_cpu and dl_bw_def, and loading p->dl.dl_bw_gen with
smp_load_acquire() before reading dl_bw_cpu and dl_bw_def in
dl_task_bw_elsewhere() and dl_task_bw_rd(), would prevent these torn
reads.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797258819.gi=
t.mathieu.desnoyers@efficios.com?part=3D52
