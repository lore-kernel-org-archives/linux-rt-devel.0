Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797010192;
	b=z7jUF1P2xFV7oNoNOMxlz8PyGEDrMX46C1BP3gEl4FidTikmP6TLT15hJ0MKaG4vwbmM
	 pbK8Z1gSsU82ZrW5Bmn1CJqwEve2zMA+MsQmiz5NGw7bMM++HByty0MOWlr8gtFVH3rBJ
	 JsFkgCsuZCWTfcC3lIV+5JKxV3m53aO47uoqVtODkxgSdd4DAXRIQkexYlQHcj0P0YmtQ
	 07JiZXq7Go+Y7rdBmEfDLzRgDkzvq8xQYyS9XXXnGmLJWX4uuhTGPOPoIguKG/L2N6+3D
	 8A79eWuUCtzASg0EYszTHtYi2J6QSASDZPYF8F/GLuFspFPtdh/KpCmYPOr0zIcJDeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010192;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=r3SVq6yZO6HUFW2Ngv1mcptxhO75X92jZsTxiqavAXk=;
	b=pYQcPEA6d/M/bV6fBTaSR4DoO9MVeswRCBsaEmm2HTkrGyedDLOf4xMNUtlMCmLD2PJE
	 4nHeOX63fCWNqUTCW3kU7GQuF1wKt7sd8U2Oe9oVHUw+sooBvOh2wqHf2aCoaq5s3tSoI
	 Bgca0Apodvnb1lSCx4YxttmhlRGqKeqeTVdbHzlhyEFko2Y3M6RaXCPYGVsuTXjK0wdDi
	 /bIR+IrhMRiDFulMvHVTwXOtekgp7X5/A7fBauzxkL5Sg+A10pjtMhaESmphdlS31UdPT
	 5dwLn8PWltl0+DYyYCPYh+VoTTiP91rhfH+4t1qM7430nvF0oueQKuLxuHgs/3scsVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VlE0XAlV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74D1D606A327;
	Fri, 11 Dec 2026 17:29:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VlE0XAlV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C04131F01562;
	Fri, 11 Dec 2026 17:29:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797010192;
	bh=r3SVq6yZO6HUFW2Ngv1mcptxhO75X92jZsTxiqavAXk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VlE0XAlVWIy/B+mj0VIYir9Jh/b4KfjDoW+X0Yp89nMgTxh8L6KJk352QNW+OY5u/
	 P+d4huUXhbeSOtS5jqV6wy3gWZNLvAzBY6iCXnWpX+MqLQB9rmvWqWFFDB/HjlcDFX
	 qI6FaOJDgYkxK6SBD3OW2mnXpw8HosxXmX9/NzOa9B+p8ToB7G+UKjRTf1Qn/4+8JX
	 36hvauY33DlfsIkpk/3cx5pmdPESA6s70PDOXWD5UvoWcbE3kNryWBrff3E17/reQl
	 /GnXL2KR1wqzMtUQFt/frj+qCRufVOHFCiUOQdMHpvjHWbVDlPM3zpuOC5iFBTODFC
	 hJiFkp7VI7MKA==
Message-ID: <sashiko-outbox-264129@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 12/58] sched/deadline: Keep departing bandwidth
 across a root domain rebuild
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <bfe267c12f8644130a6287138c29b3e7729e0bb4.1797008330.git.mathieu.desnoyers@efficios.com>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com>
 <bfe267c12f8644130a6287138c29b3e7729e0bb4.1797008330.git.mathieu.desnoyers@efficios.com>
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
Date: Fri, 11 Dec 2026 17:29:51 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] sched/deadline: dl_clear_root_domains() holds global raw
  spinlock over rebuild
- [Medium] sched/deadline: global dl_departed_lock wraps dl_b->lock and
  __dl_update()
--

commit 7a328a3f7289011198bc1ade6d97df17d8b38358
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

sched/deadline: Keep departing bandwidth across a root domain rebuild

This commit tracks tasks that leave SCHED_DEADLINE or exit before their
0-lag time on a global dl_departed_list with a recorded CPU and rebuild
generation counter, so root domain rebuilds preserve their bandwidth and
inactive_task_timer() removes it from the right root domain.

> diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
> index be113278fdb79..5805a30492b4d 100644
> --- a/kernel/sched/deadline.c
> +++ b/kernel/sched/deadline.c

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
Does nesting dl_b->lock and __dl_sub() inside the global dl_departed_lock
break per-root-domain lock isolation across cpuset partitions?

__dl_sub() calls __dl_update(), updating remote cpu_rq(i)->dl.extra_bw
across all active CPUs in rd->span.  Because dl_departed_lock is global, a
slow __dl_update() on a large housekeeping root domain stalls hardirq
inactive_task_timer() and departure paths on unrelated real-time partitions.

sched_dl_overflow() has the same nesting across dl_b->lock,
dl_bw_capacity(), and __dl_add() even when old_bw =3D=3D 0 (departed bandwi=
dth
in another root domain or dropped), even though cpuset_mutex and
task_rq_lock() already exclude rebuilds and concurrent releases on p.

[ ... ]

> @@ -3679,20 +3889,58 @@ void dl_clear_root_domain(struct root_domain *rd)
>  		dl_server_add_bw(rd, i);
>  }
> =20
> -void dl_clear_root_domain_cpu(int cpu)
> -{
> -	dl_clear_root_domain(rcu_dereference_root_domain(cpu_rq(cpu)->rd));
> -}
> -
>  /*
> - * Clear def_root_domain if the rebuild with @cookie found no CPU in it.
> - * The rebuild attaches CPUs to it for a while, and rq_attach_root()
> - * leaves the bandwidth of their servers there.
> + * Clear every root domain before a rebuild of their accounting, and cou=
nt
> + * the rebuild in dl_bw_gen. Put back the bandwidth of their servers. Put
> + * back the bandwidth of the tasks on dl_departed_list, which no cpuset
> + * holds as deadline tasks. Put each in the root domain of the CPU
> + * recorded for it, or drop it if that CPU is not active.
> + * dl_add_task_root_domain() then adds the deadline tasks of the cpusets.
>   */
> -void dl_clear_def_root_domain(u64 cookie)
> +void dl_clear_root_domains(void)
>  {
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
> +	list_for_each_entry(dl_se, &dl_departed_list, dl_departed_node) {

[ ... ]

> +		dl_b =3D dl_bw_of(cpu);
> +		raw_spin_lock(&dl_b->lock);
> +		__dl_add(dl_b, dl_se->dl_bw, dl_bw_cpus(cpu));
> +		raw_spin_unlock(&dl_b->lock);
> +		WRITE_ONCE(dl_se->dl_bw_gen, dl_bw_gen);
> +	}
>  }

[Severity: Medium]
Can holding the global raw spinlock dl_departed_lock with interrupts
disabled across dl_clear_root_domains() cause long stalls on large systems
and unrelated partitions?

For each root domain, dl_clear_root_domain() calls dl_server_add_bw() per
CPU in rd->span, and each call runs __dl_add() -> __dl_update() (twice with
ext_server).  That does O(|rd->span|^2) remote runqueue cacheline writes
per domain, plus O(|rd->span|) per departed task, with interrupts disabled.

Before this change, dl_rebuild_rd_accounting() re-enabled interrupts
between domains and took only each domain's dl_bw.lock.  Now a housekeeping
cpuset change or CPU hotplug blocks preemption even on CONFIG_PREEMPT_RT
and stalls hardirq inactive_task_timer() on unrelated real-time partitions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797008330.gi=
t.mathieu.desnoyers@efficios.com?part=3D12
