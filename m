Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264884;
	b=xYynYBz86WsvopPYJpHRQaDe1QgmfzlKKwTg3cgR47HmeZ7S6EpAP3nBOp5+odqsTDny
	 U80SBDLmxyGdjfRwVBquu+CHzOZUG/L0uF6eh1Xq/3RC5FLxJnC0MvP7rsVwFFHsTvPC6
	 zAIix3Rp4EYVr7PLdyzBbcY+di4wcF69PYI+KyfCoYr81ke5kIb0gmewzGOX/O7Pp3CB6
	 zANN9mLzO2Ayi6j9PGXZZC5Jt8SHcdT8gaAhs8Drkic16MYR1ZZEKsrEd3yM46rbh15sA
	 up62iS5AWfqF34PmAoqBza+Dwfoyale+sinwWmBJHtvqW33gW3NVo6ZvoK7Q2dFir1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264884;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=y9Vn8ehY/vm+QWcqzBG8hb+yTLrPGBQevW8glz+wMHA=;
	b=x1qDpQVm7zu1k3dO/1JuG7f/CGaOmGYiML50B3TDc+1t6+jNXN8R5uxIxAqvdnfBHaxB
	 5T2uH/EH9JoYWdcyJB6MWQVPIVsXdtCndsZWeOpTRp1qJ22hHnGlndMWpyAsNKRBBMzgZ
	 yf6L38j06f3iwMcNVKevcbLeyAWQsn9UoWzAGWd+0QqqU8GvjLYnfq/j/h36sZDXsIxkG
	 1z6M94h2GjJPGURPAdO73D++PndDfh9EAMI7Ke2kZ5hHNF64Fy1yasPT7I7QVHjrUYGi7
	 DwNYT8vLbBCGU1KfG52O18zG2Og3LPfN1mwo0PqUB7PlAGDbEEECjAKDlt429P5/msQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ooP7iNBH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D205606A331;
	Mon, 14 Dec 2026 16:14:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ooP7iNBH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFDE01F00936;
	Mon, 14 Dec 2026 16:14:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797264884;
	bh=y9Vn8ehY/vm+QWcqzBG8hb+yTLrPGBQevW8glz+wMHA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ooP7iNBHQRndsSdJRhBOBkth66M5OcQ9ZYIeABiD9CYLOr6QnQTsfX8ECIkzazdlp
	 tsDg7zs2R+neTTKyjUJEqe8TnWtfFEybbu0XN7Ut9hMrd+ZAb8xQ4EtZjNcm1Aue8i
	 uoMOVx0iEkiWeONBeHZauPlyNzRD6Wy8G4WGjdokpsultxxe9VlDuPTuoGAOJuT96l
	 vf3qwpCb7DQIlj9LtP0KE+NIE5X2M8MQcRAgn49XdCiL+Q5ksFz2Bjs0aTv5ESOFm1
	 /g4fhq0wnMoRP4C92dFEvhguDQmIUnzZBx8ztaPA0RXv/JYz7cuvzMHdQkpGzOrnQD
	 i+GQYuCBszUlA==
Message-ID: <sashiko-outbox-268977@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 31/58] sched/deadline: Count a task in the root
 domain it runs in at a rebuild
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <d4636aa30b772dec56ae4487b959fe5ad94920b8.1797258820.git.mathieu.desnoyers@efficios.com>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <d4636aa30b772dec56ae4487b959fe5ad94920b8.1797258820.git.mathieu.desnoyers@efficios.com>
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
Date: Mon, 14 Dec 2026 16:14:43 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] sched/deadline: sched_dl_overflow() skips admission for
  rebuild-omitted tasks
- [Medium] sched/deadline: dl_task_rebuild_cpu() races on unlocked
  task_is_blocked()
- [Low] sched/deadline: remote rq->rd scan in dl_task_rebuild_cpu()
  under tasklist_lock
--

commit 90a96199b63866b33307c52ad00929e70056d7e8
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

sched/deadline: Count a task in the root domain it runs in at a rebuild

This commit updates deadline root-domain accounting rebuilds to pick an
active CPU from the task's mask (or its queued CPU after an offline
migration out of its mask), track whether the task was counted in
def_root_domain via dl_bw_def, and leave out tasks with no active CPU
until a later rebuild, offline migration, or cpuset attach.

> diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
> index ff10b17b34a46..2918151becd59 100644
> --- a/kernel/sched/deadline.c
> +++ b/kernel/sched/deadline.c

[ ... ]

> +static unsigned int dl_task_rebuild_cpu(struct task_struct *p)
> +{
> +	struct cpumask *msk =3D this_cpu_cpumask_var_ptr(local_cpu_mask_dl);
> +	/*
> +	 * Read the record once. The caller holds only the pi_lock. Under the
> +	 * rq lock of @p, the release of a task that died or left the class
> +	 * clears the record. It runs at the last schedule of a dead task, or
> +	 * later in the inactive timer.
> +	 */
> +	int recorded =3D READ_ONCE(p->dl.dl_bw_cpu);
> +	unsigned int cpu;
> +
> +	cpumask_and(msk, &p->cpus_mask, cpu_active_mask);
> +	cpu =3D task_cpu(p);
> +	if (cpu_active(cpu) && task_on_rq_queued(p) && !task_is_blocked(p) &&
> +	    (cpu =3D=3D recorded || !cpumask_test_cpu(cpu, &p->cpus_mask)))
> +		return cpu;

[Severity: Medium]
Under CONFIG_SCHED_PROXY_EXEC, can calling task_is_blocked(p) here race
with proxy-execution wakeup and misaccount a proxy-migrated donor's
bandwidth into a foreign root domain?

__mutex_unlock_slowpath() clears p->blocked_on under p->blocked_lock
without holding p->pi_lock, while p->is_blocked is still 1 and p remains
queued on the mutex owner's CPU outside p->cpus_mask:

CPU0                              CPU1
dl_add_task_root_domain(p)        __mutex_unlock_slowpath()
  raw_spin_lock(&p->pi_lock)        raw_spin_lock(&p->blocked_lock)
                                    __clear_task_blocked_on(p, lock)
                                    raw_spin_unlock(&p->blocked_lock)
                                    wake_up_process(p)
                                      ... waits on p->pi_lock
  dl_task_rebuild_cpu(p)
    !task_is_blocked(p)
    return owner_cpu  <-- counts p in foreign root domain

A similar window exists in find_proxy_task() before proxy_deactivate()
clears p->on_rq.  Once p is counted in the foreign root domain, its
owning root domain can over-admit deadline tasks beyond capacity while
the foreign root domain holds phantom bandwidth.

In addition, task_is_blocked() performs a plain load of p->blocked_on
without p->blocked_lock, racing with the plain stores in
__set_task_blocked_on() and __clear_task_blocked_on().  Checking
!READ_ONCE(p->is_blocked) instead avoids the data race and covers the
full proxy-blocked window until p is dequeued or unblocked.

[ ... ]

> +	if (recorded >=3D 0) {
> +		bool def =3D READ_ONCE(p->dl.dl_bw_def);
> +		unsigned int same;
> +
> +		if (cpumask_test_cpu(cpu, msk) && dl_cpu_in_def(cpu) =3D=3D def)
> +			return cpu;
> +		if (cpumask_test_cpu(recorded, msk) && dl_cpu_in_def(recorded) =3D=3D =
def)
> +			return recorded;
> +		for_each_cpu(same, msk) {
> +			if (dl_cpu_in_def(same) =3D=3D def)
> +				return same;
> +		}
> +	}

[Severity: Low]
Can this for_each_cpu() scan cause avoidable remote cacheline contention
under global tasklist_lock?

dl_rebuild_rd_accounting() holds read_lock(&tasklist_lock) across all
tasks and dl_add_task_root_domain() holds p->pi_lock with IRQs disabled.
dl_cpu_in_def(same) reads cpu_rq(same)->rd, which shares a cacheline with
frequently dirtied fields such as ticks_without_resched and
membarrier_state.  When a partition toggles between isolated and regular
root domains, every affected deadline task misses both fast checks and
pulls remote dirty struct rq cachelines across msk.

Since rq_attach_root() keeps def_root_domain.span in lockstep with
rq->rd =3D=3D &def_root_domain before the accounting rebuild runs, using
def ? cpumask_first_and(msk, def_root_domain.span) :
cpumask_first_andnot(msk, def_root_domain.span) avoids remote runqueue
reads.

[ ... ]

> @@ -3989,12 +4127,20 @@ static void dl_add_task_root_domain(struct task_s=
truct *p)
>  		return;
>  	}
> =20
> -	msk =3D this_cpu_cpumask_var_ptr(local_cpu_mask_dl);
> -	dl_get_task_effective_cpus(p, msk);
> -	cpu =3D cpumask_first_and(cpu_active_mask, msk);
> -	BUG_ON(cpu >=3D nr_cpu_ids);
> -
> +	cpu =3D dl_task_rebuild_cpu(p);
>  	raw_spin_lock(&dl_departed_lock);
> +	if (cpu >=3D nr_cpu_ids && list_empty(&p->dl.dl_departed_node)) {
> +		/*
> +		 * @p has no active CPU. Leave it out of this rebuild. Its
> +		 * dl_bw_gen stays old, so its release removes nothing. A later
> +		 * rebuild counts it again. A cpuset attach of @p and its
> +		 * offline migration to an active CPU count it too. A departed
> +		 * task is not left out: the code below counts it on the CPU
> +		 * recorded, if that CPU is active.
> +		 */
> +		goto unlock;
> +	}

[Severity: Medium]
Can sched_dl_overflow() bypass admission control and leave a
rebuild-omitted task uncounted when sched_setattr() changes its
parameters without changing dl_bw?

Once dl_add_task_root_domain() leaves a live SCHED_DEADLINE task out with
a stale dl_bw_gen (for instance, after all boot-isolated CPUs in its mask
go offline while admission control is disabled), a later sched_setattr()
that keeps the same runtime/period ratio reaches sched_dl_overflow() with
new_bw =3D=3D p->dl.dl_bw:

kernel/sched/deadline.c:sched_dl_overflow() {
    ...
	/* !deadline task may carry old deadline bandwidth */
	if (new_bw =3D=3D p->dl.dl_bw && task_has_dl_policy(p))
		return 0;
    ...
	counted =3D task_has_dl_policy(p) && p->dl.dl_bw_cpu >=3D 0 &&
		  p->dl.dl_bw_gen =3D=3D dl_bw_gen;
    ...
}

Because the early return runs before counted is computed,
sched_dl_overflow() skips __dl_overflow() and __dl_add(), allowing the
call to succeed even on a full or zero-capacity root domain while leaving
the task uncounted.  Computing counted first and returning early only
when new_bw =3D=3D p->dl.dl_bw && counted closes this gap.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797258819.gi=
t.mathieu.desnoyers@efficios.com?part=3D31
