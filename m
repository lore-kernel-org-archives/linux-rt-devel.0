Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264427;
	b=P0yJ53p5eH0Lj7/EJBLzA4zILn2e3rEurWdEEL3Wp2oHz9hf7LPt98JsCWKF4qdbgTeL
	 P6fW8jds5xcjkVZ50A15y57Arg7/oBHq4HaxgLmjk8BntPMB/xVblq7LX8P5gbwL7S8C8
	 pRYYDKCOERXHu64Sl+Ixa4SOPUr5LTJDNJJVZY+ZvwzINNb3KutID+tr/TM+D52lL06LO
	 V4fUCMCiQ0XLvj4GLIlrTkyXXWypbLe0/cScleFr8j3EVdkGE7OQkd/fVlwIoafWaAr69
	 FZ3LY/hxdkHRG1/FihrMLQCj6CEoQ41NoeSy3YvWreLugw7vy7cN3M/fTQ7COUfnWWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264427;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OkC93yJm1sXMj4CxELLdn02XZ7lchsT0Gm/pAkIzjp0=;
	b=F3zh0wQn84UGgdodmR6VzNo5QUi8l8Fqq38zvWknwFjU3e9ZDY0S2/Mti0qutnJqk5LB
	 k6e4gYBO7earRstwiLfKVPajJdqR1iIFIDNSosSVNuIOiLJDmKJvmL1iElx89cIY86Ub+
	 igkzXdY+88zXa8zAqg96ykHFg+eRGq3NZWK4ySls59JkuBPSQfPGgqvSIqljl4H3dxfr/
	 ZXRSFAbV7HFSqO8c48Pc5pA2Dl8IOudOthIGchO0CMWE9cAXvhB/NtQgRC5t/c0oWxZW8
	 BWd03uXXU7Yq/j8lgwHOgXp7g1uA1Rrq/n7klMhNkGNYn1Gv2S+opLRWB5XcrPrkPNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="DRgFSm/B";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27F15606A31D;
	Mon, 14 Dec 2026 16:07:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DRgFSm/B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8BA461F01566;
	Mon, 14 Dec 2026 16:07:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797264426;
	bh=OkC93yJm1sXMj4CxELLdn02XZ7lchsT0Gm/pAkIzjp0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DRgFSm/B9VZ0R7ywyJ480pd8RjkDGFCoWhGCEGpUTqXiyQGiN4PuoKqmoN9ok4WHh
	 DATrjsFdTrRKc77xE0K4gENCP71vTxmu7MlOd2YiBEdSKqakr5+CWTIgMmpe6n0Hnb
	 o9R+ls2A6K1EC/zDHJtTrE8N1rJC00ejZASAmlQxmGpBnmFLuAoqgnprdiADzefnGy
	 5aKV6m3O6jZ2d5wriRDhg3fHRhIzOUkJphNXeYokhuCugcdEJJKH+LXblc8GOw2GjF
	 Fshy3Gu9hknSqJT161/39fPle5bNenDgLu3YZkdMgtRzPahS/BT55FmT7PpiQfP7Pe
	 h2uc5o/C1MKVQ==
Message-ID: <sashiko-outbox-268963@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 26/58] sched: Make sched_setaffinity() wait for a
 cpuset attach
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <4da338c9f2a2ea16395a85a4cc84e96743701963.1797258820.git.mathieu.desnoyers@efficios.com>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <4da338c9f2a2ea16395a85a4cc84e96743701963.1797258820.git.mathieu.desnoyers@efficios.com>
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
Date: Mon, 14 Dec 2026 16:07:06 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] sched: policy check in sched_setaffinity() misses PI-boosted
  DL tasks
- [Medium] sched: __sched_setaffinity() rollback restores stale mask on
  deadline task
- [Medium] sched: sched_setaffinity() holds cpuset_mutex across allocs
  and blocking waits
- [Low] sched: lockless READ_ONCE(p->policy) races with unmarked
  p->policy writes
--

commit 7d123cc50de03bda3b5e57d8069230f0e7d87543
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

sched: Make sched_setaffinity() wait for a cpuset attach

This patch makes sched_setaffinity() wait for any in-progress cpuset
attach when changing the affinity of a SCHED_DEADLINE task, and retries
with the wait if the task becomes SCHED_DEADLINE concurrently.

> diff --git a/kernel/sched/core.c b/kernel/sched/core.c
> index ee18a985316ec..bcbfdefb5e1f2 100644
> --- a/kernel/sched/core.c
> +++ b/kernel/sched/core.c
> @@ -3208,6 +3208,18 @@ static int __set_cpus_allowed_ptr_locked(struct ta=
sk_struct *p,
>  		goto out;
>  	}
> =20
> +	/*
> +	 * sched_setaffinity() read the policy with no lock, and did not
> +	 * wait for a cpuset attach. If @p is a deadline task now, return
> +	 * -EAGAIN, so that the caller waits and tries again. Return before
> +	 * the swap of user_cpus_ptr, so that the caller can pass the same
> +	 * user_mask again.
> +	 */
> +	if ((ctx->flags & SCA_DL_NOWAIT) && task_has_dl_policy(p)) {
> +		ret =3D -EAGAIN;
> +		goto out;
> +	}
> +

[Severity: Medium]
Can task_has_dl_policy(p) here and dl_policy(READ_ONCE(p->policy)) in
sched_setaffinity() miss a PI-boosted deadline task that still holds
deadline bandwidth?

If a SCHED_DEADLINE task switches to SCHED_NORMAL before its 0-lag time,
switched_from_dl() arms inactive_timer without clearing p->dl.dl_bw.  If
a PI futex or rt_mutex boosts it back into dl_sched_class before
inactive_timer fires, switched_to_dl() cancels the timer and undeparts
it, leaving dl_task(p) true and p->dl.dl_bw non-zero while p->policy
stays SCHED_NORMAL.

Because cpuset_can_attach() and __dl_task_bw_move_cpu() gate bandwidth
reservation on dl_task(p), the attach still reserves bandwidth using
p->user_cpus_ptr.  Checking task_has_dl_policy(p) bypasses both the
attach wait and the -EAGAIN retry, allowing sched_setaffinity() to
overwrite p->user_cpus_ptr between cpuset_can_attach() and
cpuset_attach() so the task ends up in a root domain that did not admit
its bandwidth.  Should these checks use dl_prio(READ_ONCE(p->prio)) and
dl_task(p) instead?

[ ... ]

> diff --git a/kernel/sched/syscalls.c b/kernel/sched/syscalls.c
> index 69a0e3e8173de..cc51807c5bfde 100644
> --- a/kernel/sched/syscalls.c
> +++ b/kernel/sched/syscalls.c
> @@ -1294,10 +1294,13 @@ int __sched_setaffinity(struct task_struct *p, st=
ruct affinity_context *ctx)
> =20
>  	cpuset_cpus_allowed(p, cpus_allowed);
>  	if (!cpumask_subset(new_mask, cpus_allowed)) {
> +		bool locked =3D false;
> +
>  		/*
>  		 * We must have raced with a concurrent cpuset update.
>  		 * Just reset the cpumask to the cpuset's cpus_allowed.
>  		 */
> +retry:
>  		cpumask_copy(new_mask, cpus_allowed);
> =20
>  		/*
> @@ -1321,7 +1324,24 @@ int __sched_setaffinity(struct task_struct *p, str=
uct affinity_context *ctx)
>  		 * cpuset_update_tasks_cpumask() sets it on a deadline task.
>  		 */
>  		ctx->flags &=3D ~SCA_DL_CHECK;
> -		__set_cpus_allowed_ptr(p, ctx);
> +		/*
> +		 * Keep SCA_DL_NOWAIT, so that a task of another policy does
> +		 * not wait. -EAGAIN means that sched_setattr() made @p a
> +		 * deadline task after the first call. Then wait for a cpuset
> +		 * attach, and try again. The attach can move @p, so read the
> +		 * cpuset mask again. No signal ends the wait: the first call
> +		 * set a mask outside the cpuset, and this call must bring it
> +		 * back.
> +		 */
> +		if (__set_cpus_allowed_ptr(p, ctx) =3D=3D -EAGAIN) {
> +			ctx->flags &=3D ~SCA_DL_NOWAIT;
> +			cpuset_lock_no_attach(false);
> +			locked =3D true;
> +			cpuset_cpus_allowed(p, cpus_allowed);
> +			goto retry;
> +		}
> +		if (locked)
> +			cpuset_unlock();
>  		retval =3D -EINVAL;
>  	}

[Severity: Medium]
Can jumping back to retry: apply a stale pre-deadline user_mask to a
newly-deadline task without admission control?

If the first __set_cpus_allowed_ptr() succeeds while p is non-deadline,
it swaps the previous p->user_cpus_ptr into ctx->user_mask.  When p then
becomes SCHED_DEADLINE and is attached to a new cpuset before the second
cpuset_cpus_allowed(), the -EAGAIN handler waits for the attach,
re-reads cpus_allowed, and jumps back to retry:

CPU0 (__sched_setaffinity)          CPU1 (sched_setattr / cpuset)
__set_cpus_allowed_ptr()
  swaps old mask into user_mask
                                    sched_setattr(p, SCHED_DEADLINE)
                                    cpuset attach moves p to new cpuset
cpuset_cpus_allowed() -> mismatch
ctx->flags &=3D ~SCA_DL_CHECK
__set_cpus_allowed_ptr() -> -EAGAIN
cpuset_lock_no_attach(false)
goto retry
  intersects with stale user_mask
  __set_cpus_allowed_ptr()          <-- bypasses DL check & bw move

At retry:, cpus_allowed is intersected with the stale pre-deadline
ctx->user_mask while SCA_DL_CHECK is cleared and SCA_DL_BW_RESERVED is
unset.  That can pin the deadline task to a strict subset of its root
domain's span, or move it into another root domain without admitting or
accounting its bandwidth, allowing deadline overcommitment.

[ ... ]

> +	for (;;) {
> +		dl =3D dl || dl_policy(READ_ONCE(p->policy));

[Severity: Low]
Does the lockless READ_ONCE(p->policy) here create a KCSAN data race
with writers that update p->policy without WRITE_ONCE()?

__setscheduler_params() in kernel/sched/syscalls.c and scx_enable() in
kernel/sched/ext/ext.c both update p->policy with plain assignments
under task_rq_lock().  Should those writes use WRITE_ONCE() to pair with
this lockless reader?

> +		ac =3D (struct affinity_context){
> +			.new_mask  =3D in_mask,
> +			.user_mask =3D user_mask,
> +			.flags     =3D SCA_USER | (dl ? 0 : SCA_DL_NOWAIT),
> +		};
> +		if (dl) {
> +			retval =3D cpuset_lock_no_attach(true);
> +			if (retval)
> +				break;
> +		}
> +		retval =3D __sched_setaffinity(p, &ac);
> +		if (dl)
> +			cpuset_unlock();

[Severity: Medium]
Should cpuset_mutex be held across the entire __sched_setaffinity()
call, including GFP_KERNEL allocations and affine_move_task() waits?

__sched_setaffinity() performs two alloc_cpumask_var(..., GFP_KERNEL)
allocations (which can enter direct reclaim under
CONFIG_CPUMASK_OFFSTACK) and calls affine_move_task(), which sleeps
uninterruptibly in wait_for_completion(&pending->done).  The -EAGAIN
retry path in __sched_setaffinity() also holds cpuset_mutex across
__set_cpus_allowed_ptr().

If the target task is inside migrate_disable(), migration_cpu_stop()
exits without completing pending->done, leaving global cpuset_mutex held
until migrate_enable().  That stalls unrelated cpuset attaches, cpuset
writes, sched-domain rebuilds, and deadline policy changes system-wide,
and can be triggered by any unprivileged owner of a SCHED_DEADLINE task.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797258819.gi=
t.mathieu.desnoyers@efficios.com?part=3D26
