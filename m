Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797012984;
	b=HoBuUPtpHeahN6BJSR2Aw5AhRUYUboZfuizL97Wh1TYhddNOkywQTF8vNxwVEVGC+BPk
	 jQjYMs4GIX1xQEJK3uxc43CRpwtuR2U9bUQ7MbZGYcb/LBK7hoxaA5+bMjHtazqh6pm5H
	 1puBs+gSSC2M0FLk/gh1aKtetLIEfkamlCvvhav+ij3XGoHD5+cxZ2JJkzGFfkWWCuV/J
	 daxkWIlFEPWNzeop+FfHZMtAo0vhpnOTcwyPGgozdwQfyyBrtUuqq55wqZzlrggc8+0ho
	 XfJRSXc50B745M+a9N9zXMyHpXgGQ0jtYG6FXuWBFnhxuVCszHKeMDkM67tfsCzZfBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012984;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wkjOvxKbYIaqlJhZRx7K2nINGdZckooNWcfRyivYhKc=;
	b=EwKCnZ5XM0U704kGn7z/xWngb5aRMU7+f/+jly8udNe9ln5+jGi21+7ROyRXHauOaa4l
	 ORyzQXxYXtSYozGoBZAFdYhVqZWQqBVfUPlEOTKtGk/1KaMxiymzx+9YHfr9+/UmRjkRp
	 p0pIvrJ7tRRQ2lhTwnnOpSWzLuoPRjlobusiMNNDYZ3uEMEYj021djY5eks7+A3GFBqH7
	 cduoFWWermOTz8WQYiogI+fy8tAH3Zo8nkROnftAGtaM++guu9K2wYu2Md1G2xiXpXfDg
	 GeRBK5Pp7RIBkSlrjOabwpjdGeVQ/UqkuMNTHMVEJTC8NpNdDzWcNN2LJZKL5JaXNIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WOL8CcL2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 887D4606A31A;
	Fri, 11 Dec 2026 18:16:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WOL8CcL2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E49DB1F01563;
	Fri, 11 Dec 2026 18:16:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797012984;
	bh=wkjOvxKbYIaqlJhZRx7K2nINGdZckooNWcfRyivYhKc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WOL8CcL2liyXKEHfVveuFKX8FXbTcUZ2K0hZBpw9OAtW5yqBchc5ZJoluUtkYc1F2
	 lmG2iVNkAe+qniU/uue10yrScNt2QX7/NlD6uQmkjANwZAQppMydhMC36C5nYZ+e/0
	 wqE9zhQzNP2MSM9wTNpnz0ImFbzRRmi3Rd9VFD05tkB6/uhV4FsK5GkfgWftXMwa0j
	 xVQemdomM25NDPQt+/z7Ix0KymIZwu28J4cm9BB1WlzoFDXvmLnlKyVix6XIHV6ZKt
	 s73pXFz2rJhgqodbc1rqjHdmyd1SZMNHInaqkxvZZcHweGjWRxWYYEwf0pYjSfh/Gu
	 6seW1h9u3Ct3Q==
Message-ID: <sashiko-outbox-264253@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 52/58] sched/deadline: Count again a departed task
 that a boost brings back
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <bca41527f3b44f2909e574ab6fbaf67ac9d38f65.1797008330.git.mathieu.desnoyers@efficios.com>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com>
 <bca41527f3b44f2909e574ab6fbaf67ac9d38f65.1797008330.git.mathieu.desnoyers@efficios.com>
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
Date: Fri, 11 Dec 2026 18:16:23 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] sched/deadline: missing acquire/release ordering on dl_bw_gen
  and dl_bw_cpu
--

commit ba3ced85f1143701add65a4e812c090997efaab2
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

sched/deadline: Count again a departed task that a boost brings back

This commit recounts a departed task's bandwidth in dl_task_undepart()
when priority inheritance boosts it back into SCHED_DEADLINE after a
root-domain rebuild dropped its bandwidth.  It also marks left-out
departed tasks in dl_bw_skip_gen so dl_bw_move_blocked() does not block
recounting them while the rebuild task-list walk is in progress.

> diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
> index 6934522f869de..75bdc36ed6d38 100644
> --- a/kernel/sched/deadline.c
> +++ b/kernel/sched/deadline.c
[ ... ]
> @@ -4851,6 +4873,14 @@ static void dl_clear_root_domains(void)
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
Can marking dl_bw_skip_gen here expose a torn read of dl_bw_cpu and
dl_bw_gen without acquire/release ordering?

Setting dl_bw_skip_gen on a left-out departed task makes
dl_bw_move_blocked(p) false before the rebuild walk visits p.  If
priority inheritance boosts p back into SCHED_DEADLINE while it has no
active CPU, dl_task_undepart() leaves dl_bw_gen stale.  A subsequent
remote wakeup on c2 in rd2 can then run dl_task_bw_elsewhere() under
only rq->lock while dl_add_task_root_domain() updates p under p->pi_lock
and dl_departed_lock:

CPU0 (rebuild walk)                CPU1 (remote wakeup)
dl_add_task_root_domain(p)         sched_ttwu_pending()
  lock(p->pi_lock)                   lock(rq_c2->lock)
  lock(dl_departed_lock)             task_woken_dl(rq_c2, p)
                                       dl_task_bw_elsewhere(p, c2)
                                         bw_cpu =3D READ_ONCE(dl_bw_cpu)
                                           /* stale CPU in rd2 */
  dl_record_bw_cpu(&p->dl, c1)
    /* c1 is in rd1 */
  WRITE_ONCE(dl_bw_gen, G)
                                         READ_ONCE(dl_bw_gen) =3D=3D G
                                         rd(bw_cpu) =3D=3D rd(c2)
                                           <-- skips dl_task_move_bw()

Because dl_task_bw_elsewhere() reads dl_bw_cpu before dl_bw_gen without
acquire ordering, it pairs the stale dl_bw_cpu in rd2 with the newly
written dl_bw_gen for rd1 and skips dl_task_move_bw().  The task then
runs in rd2 while its bandwidth is accounted in rd1, allowing temporary
bandwidth over-admission or spurious admission failures until a later
migration, wakeup, or rebuild.

The same missing ordering affects dl_task_bw_rd(), which runs under
p->pi_lock alone in dl_task_leaves_span() and
dl_task_keeps_root_domain().  Racing with dl_task_release_bw() (from
task_non_contending() on TASK_DEAD) or dl_task_move_bw() under rq->lock
and dl_departed_lock can pair a stale dl_bw_cpu with the new dl_bw_gen
and return a phantom root domain, causing spurious -EBUSY rejections on
CPU offline or cpuset updates.

Publishing dl_bw_gen with smp_store_release() after updating dl_bw_cpu
and dl_bw_def (or setting dl_bw_cpu to -1), and loading dl_bw_gen with
smp_load_acquire() before reading dl_bw_cpu and dl_bw_def in
dl_task_bw_elsewhere() and dl_task_bw_rd(), would prevent these torn
observations.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797008330.gi=
t.mathieu.desnoyers@efficios.com?part=3D52
