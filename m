Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009956;
	b=jFzTMNyhd7Mr6ztUqsnD54HQTJI4WRabyUxSKjIVgrXrz+cL+gq4+5Ji9FmE/bUsMIUG
	 UVZ7hT7zXFaJeYPAjcmq8+a/Ycog1OGlYPtj1xSVo9lub+m41vyae1cTJuY5blRjvvVWN
	 gRi54j0zqPkE6Ry9uhpHjpCl3FjfY6SLko+mGrgCXhv61lZSMEr+hKHs1N1IkAmdmodxT
	 tN7TWlJ3o50LcvduSZDLybrZs7wHRmNM4pqKnVpd2TIK2S8HRv98DtGWppTAwqN9v3iYy
	 LAliJnXV3a9ytuNHfJ7wjjNwF89BnRyjtplNIfbkT6KfknTeFH9cBxfk6w3PGcrxdaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009956;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=R/QM9DJV4Y1EZxT6dGtOn4+fhtUeHUPPWyFZFVd/xco=;
	b=f39pOFLq3id0iDTtgA0GyqZus41j/04LEt0PtNfcu0twzm3fLwk0ZkHI7MqJoRBvJhzd
	 5cvU15UNG5OHyhBHqG9W01WfVCtagFLBfMpvj24y4SDYewxJNtC8DbXnPGsdDApk0p+Wc
	 Ifwrr206NMStG8NSbiZR0sXtihEV+yCQysNRclsoKd6n6E9wFByfb1qm3G6+t2GwSRju8
	 PWECx6NRKaVO6LTOxx3Hefcs88fjmqviaOhklQSR3i/zLMlBFHfb5t8D26105hNYG/5Qg
	 m+SiwzuizQefkv6ybcTrhIzUR7qkVmAFifVrI6FGA/Pw0E5jmdo31S2Ldx+O/CCrMGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="k/N17EQi";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF2AC606A325;
	Fri, 11 Dec 2026 17:25:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k/N17EQi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68DD01F01562;
	Fri, 11 Dec 2026 17:25:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797009955;
	bh=R/QM9DJV4Y1EZxT6dGtOn4+fhtUeHUPPWyFZFVd/xco=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=k/N17EQi44o/pK/e7o1eZ1iPWWflCOP4aplgBVNaqKBC9C8qS258voHUTgDk+nI9E
	 5jjZos74Mj5xiUGEwRpf/swotFeuecSBIJyhcZFchQIpEwAFGNacuP4vEEBCMmlUiS
	 fzFhWMcZ9embWVH6fkpZdWTA9UNiI4aRJ1XDYWsnuPkXY6T9wil5xmo4m9xAEBeuIc
	 jmtE754hId5ekIfVam8IjQ41CgAJm6caRhLYWracT6YceOMDHku4NT49juZ6ldnJ/5
	 bJFEIGMU4M7nUpD90LwHdhmBonhzEZA4RDfvo8xxherRETDNH6/k/AYZeHigYsNWe/
	 vKUjnnZIZymEQ==
Message-ID: <sashiko-outbox-264111@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 02/58] sched/deadline: Hold a reference on the
 deadline donor of a boosted task
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <76e70e9d1ade105c3d65bce68ac3f2891f58a0fe.1797008330.git.mathieu.desnoyers@efficios.com>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com>
 <76e70e9d1ade105c3d65bce68ac3f2891f58a0fe.1797008330.git.mathieu.desnoyers@efficios.com>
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
Date: Fri, 11 Dec 2026 17:25:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] sched/deadline: dl_set_donor() can leave non-DL task
  unboosted and unqueued
--

commit 790d4a95438356b6e9af062ebc93873f05ef7435
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

sched/deadline: Hold a reference on the deadline donor of a boosted task

This commit holds a task_struct reference on the deadline donor of each
boosted task and introduces dl_set_donor(), dl_clear_donor(), and
dl_replace_donor() to manage pi_se updates across lockless reads.

> diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
> index c6337416d03d7..0fb0d7c105d74 100644
> --- a/kernel/sched/sched.h
> +++ b/kernel/sched/sched.h
> @@ -356,6 +356,96 @@ extern int  sched_dl_global_validate(void);

[ ... ]

> +static inline struct task_struct *dl_set_donor(struct sched_dl_entity *d=
l_se,
> +					       struct task_struct *pi_task)
> +{
> +	struct sched_dl_entity *pi_se;
> +	int tries;
> +
> +	for (tries =3D 0; tries < DL_DONOR_TRIES; tries++) {
> +		pi_se =3D READ_ONCE(pi_task->dl.pi_se);
> +		if (pi_se =3D=3D dl_se->pi_se)
> +			return NULL;
> +		if (pi_se =3D=3D dl_se ||
> +		    tryget_task_struct(container_of(pi_se, struct task_struct, dl)))
> +			return dl_replace_donor(dl_se, pi_se);
> +		/* Pairs with the release in refcount_dec_and_test(). */
> +		smp_rmb();
> +	}
> +	if (dl_se->pi_se =3D=3D dl_se) {
> +		get_task_struct(pi_task);
> +		return dl_replace_donor(dl_se, &pi_task->dl);
> +	}
> +	return NULL;
> +}

[Severity: Medium]
Can dl_set_donor() leave a non-deadline task in dl_sched_class with
dl_se->pi_se pointing to itself?

When pi_task->dl.pi_se equals dl_se, the loop either returns NULL if
dl_se is not yet boosted, or overwrites dl_se->pi_se with dl_se and drops
its existing donor.

With the new DL_DONOR_TRIES fallback, a non-deadline waiter p can become
the donor of an unboosted non-deadline owner O.  If O then locks a mutex
held by p, task_blocks_on_rt_mutex() calls rt_mutex_setprio(p, O) ->
dl_set_donor(&p->dl, O) before deadlock detection, clearing p's boost.

Because p has !dl_prio(p->normal_prio) and !is_dl_boosted(&p->dl),
enqueue_task_dl() returns early without calling enqueue_dl_entity().
sched_change_begin() already dequeued p while keeping p->on_rq set, so p
is stranded off all runqueues until a later PI walk deboosts its waiter.

When pi_se =3D=3D dl_se and !dl_prio(p->normal_prio), dl_set_donor() should
not accept dl_se as its own donor and instead fall back to keeping any
existing donor or using pi_task as the donor.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797008330.gi=
t.mathieu.desnoyers@efficios.com?part=3D2
