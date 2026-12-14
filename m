Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260609;
	b=VbC042B6crdXe7hZH5UNDJO5M2OJHsJ/iO/BdPqfdLx3nHi2wxm3pwpGN/XIwNf9ChZS
	 79XE7ahDcyu4zJGWutM5ZU2TO2LjJk3pCz2DvPMEyMczBr+EUxEyBaaAHkBsYHJ4L+GSR
	 lTGXSDsPqt1WWOYa/ZN7x7xwdT5VpDAUznycsGz1SgQvJ68l4VpPL7rE2pCnfcV6MCv+u
	 JU09oY8Wj349vM7JPBLRVBZfpwYtYPo26SMTO/vncssu6qD7F+MlftIDZ+Y1s1ZT5Mufu
	 4FDrzpGlLUnuRULgQstj9+1ytWnk7eR+cJo9/Hl+OfESwEHqlLMtU9x94KL4JHxB4dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260609;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uywKpAZzdsaBaF5p3aZqAA/DvrPaePTwSRoVA7z/Zxc=;
	b=SyTD9BicvVpqrRQDwoXawjOEF4tgwnJ0lNSTAstNEfyPq1fxxMKpJZc3zAGaKJ8LWbKN
	 H5clvhmpoFjwcihfPfbKYzkio/MPJ5S6sx5VhI7GA423prao4hLR8NoFw49s56b2rxyup
	 iR82Z1Pk84yLnPoMAaOFU/68mu0k22EWV3y5QmonZNR4AgHgm4yw8CL1wo01qugeEjlxe
	 0XpDcVHCzCHwJtmJvgqYv3WEdy3dLorYgke+STs59d5UERApQo33VQdRH1BGnl7kX9n2O
	 0EPCK9mba3ELf3mrjGIV1B7bz0nxCujPcaRT8R3i1BVctqgcyz4YPLy1s2jVDXOzKLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MmT2TBdB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AC93606A338;
	Mon, 14 Dec 2026 15:03:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MmT2TBdB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF13B1F00936;
	Mon, 14 Dec 2026 15:03:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797260609;
	bh=uywKpAZzdsaBaF5p3aZqAA/DvrPaePTwSRoVA7z/Zxc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MmT2TBdBB25WG9QqD5x1yC16m9AKBiiH9GI9iKoGUhmPEVP4YHCXAz5vzNRC5hLaa
	 sGPTa/V2c4zGIEgaasGBUEFKIl6I0P5/OrlzIJ6n90yvJxHfU6RQRzUNNiAY37ypOp
	 gpjITEt25BadoirhlsVYENhQS7X0wjLiQ02ok+XipZN5yZJ1DF9PHK2YRgTJTvZ02h
	 Ez+zegMnVfkcBYWZhsLuB5Xi5ZU42JrL2tRFzUWGWcrrHlm2ThISC63XiYsG+k0Jb/
	 DmM8TJAftL24UbG+1gyQETlbdmASxhulkpK6VKNoiXHm+DJnVLnWh4DQirahGN+7y6
	 Bws3B7z7U0k/g==
Message-ID: <sashiko-outbox-268803@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 01/58] rtmutex: Pass a deadline donor change down
 the chain
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <fa8684fcfdd77cf35bdf3feb86ac5687a76535e3.1797258820.git.mathieu.desnoyers@efficios.com>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <fa8684fcfdd77cf35bdf3feb86ac5687a76535e3.1797258820.git.mathieu.desnoyers@efficios.com>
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
Date: Mon, 14 Dec 2026 15:03:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] rtmutex: unconditional dl_prio() chain walk in
  rt_mutex_adjust_pi()
--

commit 0abe2fe203d9f0d65d5b98f7b97e762372b2ebae
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

rtmutex: Pass a deadline donor change down the chain

This commit tracks whether a task's SCHED_DEADLINE donor (dl.pi_se)
changed in rt_mutex_adjust_prio() and passes that flag down
rt_mutex_adjust_prio_chain() so donor updates propagate when priority and
deadline stay the same. It also makes rt_mutex_adjust_pi() always walk
the chain for blocked tasks with deadline priority.

> diff --git a/kernel/locking/rtmutex_api.c b/kernel/locking/rtmutex_api.c
> index eb18b094473c9..383b76734b552 100644
> --- a/kernel/locking/rtmutex_api.c
> +++ b/kernel/locking/rtmutex_api.c
> @@ -506,11 +506,21 @@ void __sched rt_mutex_adjust_pi(struct task_struct =
*task)
>  	struct rt_mutex_waiter *waiter;
>  	struct rt_mutex_base *next_lock;
>  	unsigned long flags;
> +	bool dl;
> =20
>  	raw_spin_lock_irqsave(&task->pi_lock, flags);
> =20
> +	/*
> +	 * sched_setscheduler() can change the deadline donor of a boosted
> +	 * task, and keep its priority and its deadline. This function
> +	 * cannot tell whether it did, so walk the chain for any task with
> +	 * a deadline priority. The owners below then get the new donor.
> +	 */
>  	waiter =3D task->pi_blocked_on;
> -	if (!waiter || rt_waiter_node_equal(&waiter->tree, task_to_waiter_node(=
task))) {
> +	dl =3D dl_prio(task->prio);
> +	if (!waiter ||
> +	    (rt_waiter_node_equal(&waiter->tree, task_to_waiter_node(task)) &&
> +	     !dl)) {
>  		raw_spin_unlock_irqrestore(&task->pi_lock, flags);
>  		return;
>  	}
> @@ -521,7 +531,7 @@ void __sched rt_mutex_adjust_pi(struct task_struct *t=
ask)
>  	get_task_struct(task);
> =20
>  	rt_mutex_adjust_prio_chain(task, RT_MUTEX_MIN_CHAINWALK, NULL,
> -				   next_lock, NULL, task);
> +				   next_lock, NULL, task, dl);
>  }

[Severity: Medium]
Can walking the chain unconditionally for any dl_prio() task repeatedly
postpone a runnable lock owner's deadline and refill its CBS runtime?

An unprivileged no-op sched_setscheduler(M, SCHED_OTHER, {0}) on a
blocked, DL-boosted SCHED_OTHER task M bypasses the early exit because
fair_params_changed() returns true for non-fair tasks. That reaches
rt_mutex_adjust_pi(M) under preempt_disable() with dl.pi_se unchanged.

With donor_changed true, rt_mutex_adjust_prio_chain() requeues the waiter
and calls rt_mutex_setprio() on the runnable owner O. Because
rt_mutex_setprio() does not bail early for dl_prio(), it takes O's
rq->lock and re-enqueues O with ENQUEUE_REPLENISH unconditionally.

Because a boosted non-SCHED_DEADLINE owner has dl_se->dl_deadline =3D=3D 0,
replenish_dl_entity() pushes O->dl.deadline forward to
rq_clock(rq) + deadline and refills O->dl.runtime. Repeated calls starve
O and the waiting deadline task while breaking CBS bandwidth isolation.

Also, if an equal-deadline peer waiter with a different donor is queued
on the lock, requeueing the top waiter places it behind the peer (strict
less-than in __waiter_less()) and switches the top waiter, keeping
donor_changed true so the walk continues past one step.

Since __sched_setscheduler() is the only caller of rt_mutex_adjust_pi(),
could it record whether p->dl.pi_se changed under task_rq_lock() and pass
that flag in instead?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797258819.gi=
t.mathieu.desnoyers@efficios.com?part=3D1
