Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262166;
	b=YKUACUTE8niYwYaUzJg7Fgrp2/LqKUkvMtdpjbxLW6eR2Eo9iz6AY10h/yhZVsDIEJf6
	 YBJVjMKDvaT1WfHUfiS6fLJkvjBdprgDECkxVFRPlrNLFb2ASeQ6T8eR8V4fX70K4bfOr
	 o1rmkufvBoiu16wjZ0hQC9gK4LydlVDGPd5ReJ7lRmC8Pb1DFmjv4BYRYsxqECQylqmtn
	 hQGlbheJ3xJpzrVTXfg6bLi2lCK9FOMnXzEH65Y1+zr0//Hed0S7Zw9AJbUfBUcULPyrn
	 NXcvIfBPM95PAKUvOMWnQ5dUSzsYKW0279xcPz3bJDNFZT3kiDVfbeNtecoCCr0pxyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262166;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0uCLBXpPcguJCAbh9ay5HZzyWJJW0mjoJkxNYJTXWsE=;
	b=3+VXVTtUZuJ+cnHEhtrbWzmpDRVf6lr562/uqv34fwHHO76NzyNp1/3uIXY8t3PtFCLE
	 Gu0yV+0sAC2LRVrkUIith9NDO5AIvUd6TgaJUxvh0ktYuOd8tFx95wXLUXfpqApA2yBtX
	 PERjOiaP/R1G+Cd4tm6PKlj6fy5Cqi5jIYXvaGEXtgBYlZ5/Ftx7WDh/QuFLXq+q2gGKN
	 2akugrgBudbOndC5htcHLsLKbaIc5zPwwVLl/sFdhxPxbN/VQUs/acoh/zOTxSJvQ8qml
	 bbPmEb01uMaHrixqK7seKwaQ+oEHL0EHrGUT99aXSJR2h5xHkWPcz36oByR7NjKpe1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DL+EZ2ka;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CB21606A31D;
	Mon, 14 Dec 2026 15:29:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DL+EZ2ka
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CC841F00936;
	Mon, 14 Dec 2026 15:29:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797262166;
	bh=0uCLBXpPcguJCAbh9ay5HZzyWJJW0mjoJkxNYJTXWsE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DL+EZ2kaH/Cs05B8DP9hu2khPYmR3rV1QtJAIlur1EVk+Rbh3apjlAJkRVwhFFbkZ
	 mZF0+pSI5GpRB9WxcT/SrsNBM6zfKjh0nenGB3P0oHV70Q/h5gF3Dt+TCSKexDbkzU
	 X8oGxgfB9nov/vhHCLvTuBuhFN6celCoa0Y3ieaV10TRinEBxPhlz+u/lKS619xuOE
	 QNh+1rjWEcpjyK7pjfEDCbWWM5xl++yUvkOvhdbHQC75gNOOm+dqIQ06UdyRYeFbwx
	 AgoU2pBMbrAbVcAXXNAvCQ7F8TN0AZOH+1NMW/Zhxh1uB0BE3m5uPFzzM/sNygsQ5O
	 gJIEDwizXASqw==
Message-ID: <sashiko-outbox-268872@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 12/58] sched/deadline: Keep departing bandwidth
 across a root domain rebuild
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <b17e8d7a15d804119148d5e04c7a7401db5f3150.1797258820.git.mathieu.desnoyers@efficios.com>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <b17e8d7a15d804119148d5e04c7a7401db5f3150.1797258820.git.mathieu.desnoyers@efficios.com>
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
Date: Mon, 14 Dec 2026 15:29:25 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] sched/deadline: global IRQ-off dl_departed_lock held across
  rebuild clear
- [Medium] sched/deadline: global dl_departed_lock wraps dl_b->lock and
  __dl_update()
- [Medium] sched/deadline: dl_clear_root_domains() misattributes
  departed bw on split
--

commit f81c16fe3133083d0be46c1717ce910d5c3625e8
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

sched/deadline: Keep departing bandwidth across a root domain rebuild

This commit tracks departing SCHED_DEADLINE tasks on a global
dl_departed_list with a recorded CPU and rebuild generation counter so their
bandwidth is preserved across root domain rebuilds and released from the
original root domain at 0-lag time.

> diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
> index be113278fdb79..5805a30492b4d 100644
> --- a/kernel/sched/deadline.c
> +++ b/kernel/sched/deadline.c
[ ... ]
> @@ -209,6 +215,166 @@ __dl_overflow(struct dl_bw *dl_b, unsigned long cap=
, u64 old_bw, u64 new_bw)
[ ... ]
> +static LIST_HEAD(dl_departed_list);
> +static DEFINE_RAW_SPINLOCK(dl_departed_lock);
> +static unsigned int dl_bw_gen;
[ ... ]
> +static void dl_task_release_bw(struct task_struct *p, int cpu)
> +{
> +	struct sched_dl_entity *dl_se =3D &p->dl;
> +	struct dl_bw *dl_b;
> +
> +	lockdep_assert_irqs_disabled();
> +	guard(raw_spinlock)(&dl_departed_lock);
> +	if (dl_se->dl_departed_cpu >=3D 0) {
> +		cpu =3D dl_se->dl_departed_cpu;
> +		WRITE_ONCE(dl_se->dl_departed_cpu, -1);
> +		list_del_init(&dl_se->dl_departed_node);
> +	}
> +	if (dl_se->dl_bw_gen =3D=3D dl_bw_gen) {
> +		dl_b =3D dl_bw_of(cpu);
> +		raw_spin_lock(&dl_b->lock);
> +		__dl_sub(dl_b, dl_se->dl_bw, dl_bw_cpus(cpu));
> +		raw_spin_unlock(&dl_b->lock);
> +	}
> +	WRITE_ONCE(dl_se->dl_bw_gen, dl_bw_gen);
> +}

[Severity: Medium]
Does nesting the global raw_spinlock dl_departed_lock outside every
per-root-domain dl_b->lock break lock isolation between independent cpuset
partitions?

In dl_task_release_bw(), dl_add_task_root_domain(), and sched_dl_overflow(),
dl_departed_lock is held across dl_b->lock and __dl_sub()/__dl_add() ->
__dl_update(), which updates remote rq->dl.extra_bw cachelines across all
active CPUs in rd->span.

In sched_dl_overflow(), dl_departed_lock is held across that work even when
old_bw is 0 and then re-acquired in dl_task_release_bw().  dl_task_depart()
and dl_task_undepart() also take it under rq->__lock with interrupts off
where no bandwidth lock was taken before.

Because inactive_task_timer() calls dl_task_release_bw() in hardirq context
with task_rq_lock() held, churn of short-lived or policy-switching
SCHED_DEADLINE tasks on a large housekeeping root domain can stall unrelated
isolated RT partitions.

[ ... ]

> @@ -3679,20 +3889,58 @@ void dl_clear_root_domain(struct root_domain *rd)
[ ... ]
> +void dl_clear_root_domains(void)
> +{
> +	struct sched_dl_entity *dl_se;
> +	u64 cookie =3D ++dl_cookie;
> +	struct dl_bw *dl_b;
> +	int cpu;
> +
> +	guard(raw_spinlock_irqsave)(&dl_departed_lock);
> +	dl_bw_gen++;
> +	for_each_possible_cpu(cpu) {
> +		if (!dl_bw_visited(cpu, cookie))
> +			dl_clear_root_domain(rcu_dereference_root_domain(cpu_rq(cpu)->rd));
> +	}
> +	/*
> +	 * Clear def_root_domain if this rebuild found no CPU in it. The
> +	 * rebuild attaches CPUs to it for a while, and rq_attach_root()
> +	 * leaves the bandwidth of their servers there.
> +	 */
>  	if (def_root_domain.visit_cookie !=3D cookie)
>  		dl_clear_root_domain(&def_root_domain);

[Severity: Medium]
Can holding dl_departed_lock with interrupts disabled across all of
dl_clear_root_domains() cause long IRQ-off stalls on isolated RT partitions?

Each dl_clear_root_domain() calls dl_server_add_bw() per CPU in rd->span,
and each __dl_add() runs __dl_update() across all active CPUs in rd->span.
That causes O(|rd->span|^2) remote rq->dl.extra_bw writes per root domain,
plus a sweep per departed task, all under one raw_spinlock_irqsave section.

dl_bw_rebuild_begin() also adds a global IRQ-off walk over dl_departed_list.
During a housekeeping cpuset rebuild or CPU hotplug, hardirq
inactive_task_timer() on an unrelated isolated partition spins on
dl_departed_lock with task_rq_lock() held, risking deadline misses.

> +	list_for_each_entry(dl_se, &dl_departed_list, dl_departed_node) {
> +		cpu =3D dl_se->dl_departed_cpu;
[ ... ]
> +		if (!cpu_active(cpu))
> +			continue;
> +		dl_b =3D dl_bw_of(cpu);
> +		raw_spin_lock(&dl_b->lock);
> +		__dl_add(dl_b, dl_se->dl_bw, dl_bw_cpus(cpu));
> +		raw_spin_unlock(&dl_b->lock);
> +		WRITE_ONCE(dl_se->dl_bw_gen, dl_bw_gen);
> +	}
>  }

[Severity: Medium]
Does unconditionally charging dl_se->dl_bw to dl_bw_of(dl_departed_cpu)
misattribute departed bandwidth and underflow rq->dl.extra_bw when that CPU
is split into a new cpuset partition?

Suppose two 60% tasks depart on CPU 2 of a 3-CPU root domain, and CPU 2 is
then split into a new 1-CPU partition root before their inactive timers
fire.  dl_bw_rebuild_begin() leaves dl_departed_cpu at 2 because CPU 2 is
active, and dl_clear_root_domains() charges 120% to the new 1-CPU partition.

Until the inactive timers expire, the parent root domain loses that
bandwidth and can over-admit deadline tasks, while the child partition
rejects valid admissions with -EBUSY.

In addition, __dl_update() subtracts the excess from unsigned u64
rq->dl.extra_bw without clamping, wrapping it near U64_MAX so grub_reclaim()
grants maximum GRUB reclamation to SCHED_FLAG_RECLAIM tasks on an
overcommitted CPU.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797258819.gi=
t.mathieu.desnoyers@efficios.com?part=3D12
