Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260515;
	b=dmOArBXQHFfXnzRtlgVwS8kQS1jnnM+lJZVWyv0shVAkheTc5pNnBeQxtjMo/gTthyE3
	 Gtcp3Tc4xjseJzC6HO16/m/KHGrGpA48kv6OVG9cBr20BcwtnlqrMjRyjuDWos/5sLVlP
	 zBI1fAGqRQelhegx8PYLYcQJQ8+rULn3+oPxt3oNbe+PYa6hK4FqEuGg/AwAnnstjwCtj
	 5dQ9yVhhgcIDPI6+DJNRYr0FHVjlcR6pHj3FTW4oRR2RwZxUFb6dvFCmJAwD/HtwAhFDO
	 5Sy2BIzVfv+8dNNudFFQgq5PsFcQTqL2P20fq53YMjDBNrCvY511cp2o6TiNhHPpbpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260515;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1eebSB4e3LqjPsc4XScEvPr9eiqq8H/9wHvH/LNU7Q4=;
	b=bdbd0Df7MgjezRl+Wvl7kwNn04cwFXgMhUynet7P7Kju62U+WtQcJ0Z6qd/8fGOUUqcb
	 S/h3BXwsEZ7IjfaGppAOJOm9Nrp1HRc6NLCEnRfErYdzAJaP00VQJ6f1+S+MUoVGPGjH3
	 t95Jc0yx5nyegmYNTA7ZsBIBkdE431XkIO8QKAnruGYy6yoSe5CEqJxxVUx/JjnF1vtUN
	 ZPSpbEWmG2xzqTWymv5wFJoHWMLN4CgZ/d6P30ymoTRTQMsyBiPFQDOR6+wI9ThcMPxWY
	 LFC7SaCdaWIQkfPekpMEyjnLagj58TSXcwdD1Gizw/Fr4zUkwiIUIBi/u2FYB8glrUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BECvXarm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09667606A31D;
	Mon, 14 Dec 2026 15:01:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BECvXarm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83E531F00936;
	Mon, 14 Dec 2026 15:01:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797260514;
	bh=1eebSB4e3LqjPsc4XScEvPr9eiqq8H/9wHvH/LNU7Q4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BECvXarmGzJlsgUj7WcN7OhmXERwR0ebgjxvHn2IQVFvqgXvPfmuum2TdswWK3X2d
	 4tuZcURZAa6qbTAIuOcg6ylGmo2/8h12DJYuNS/rTzIAEc9puF9wYG79knZ2fr6hHv
	 d037SdvuTP/JuLvK/PlLQyS1dYQrScLAdgqW6p6zKEcxA6rOl3LccqrdZs7BDvFvMw
	 S15t9jKRhAEfgC1P7XkG3zYuFCVt2YdFYWUm50DsbuyawXQan/WV6l5cMlHPORCWjg
	 JOKp8uIcQiOz8GZGnKG4rIzucbH7y0gP14cQ7X8Cl+8lhB6+GqJcQq2Xc8USN2+9nf
	 aqMcHbqYoOZLg==
Message-ID: <sashiko-outbox-268797@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 02/58] sched/deadline: Hold a reference on the
 deadline donor of a boosted task
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <bc7a9cfb2d6661aac7873435e2377f0f8096603c.1797258820.git.mathieu.desnoyers@efficios.com>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <bc7a9cfb2d6661aac7873435e2377f0f8096603c.1797258820.git.mathieu.desnoyers@efficios.com>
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
Date: Mon, 14 Dec 2026 15:01:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] sched/deadline: dl_set_donor() can leave non-DL task
  unboosted and unqueued
--

commit 4e2d847e9ec1954127fe8864fad30aebf6d667cc
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

sched/deadline: Hold a reference on the deadline donor of a boosted task

This commit takes a task_struct reference on the deadline donor stored in
dl.pi_se for priority-inherited tasks and drops the old donor reference
after releasing the runqueue lock.

> diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
> index c6337416d03d7..0fb0d7c105d74 100644
> --- a/kernel/sched/sched.h
> +++ b/kernel/sched/sched.h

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
Can dl_set_donor() leave a non-SCHED_DEADLINE task unboosted when
pi_task->dl.pi_se points back to dl_se?

When pi_se =3D=3D dl_se, the loop returns early if dl_se->pi_se =3D=3D dl_s=
e or
calls dl_replace_donor(dl_se, dl_se) if dl_se already had another donor,
without checking dl_prio(p->normal_prio).

With a chain P (SCHED_DEADLINE) -> L1 -> M -> L2 -> O -> L3 -> Q where
Q->dl.pi_se =3D=3D &P->dl, a preempted chain walk can hit this without a
deadlock:

CPU0                           CPU1
M times out on L2
  deboosts O
  chain walk to Q preempted
                               P times out on L1
                               P switches to SCHED_OTHER, acquires L4
                               Q blocks on L4
                                 rt_mutex_setprio(P, Q)
                                   dl_set_donor(&P->dl, Q)
                                     pi_se =3D=3D &P->dl  <-- left unboosted

sched_change_begin() has already dequeued P and decremented
rq->nr_running while keeping P->on_rq =3D=3D TASK_ON_RQ_QUEUED.  With
!is_dl_boosted(&P->dl) and !dl_prio(P->normal_prio), enqueue_task_dl()
returns early without queuing P or incrementing rq->nr_running, stranding
a runnable task off all runqueues while holding L4.

When pi_se =3D=3D dl_se and !dl_prio(p->normal_prio), keeping an existing
donor or falling back to &pi_task->dl with get_task_struct(pi_task) would
avoid leaving the task unboosted.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797258819.gi=
t.mathieu.desnoyers@efficios.com?part=3D2
