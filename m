Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798115477;
	b=mOXVEBOeFlIU0GAsMpaSLoJe30znZOUsRkCvoKBLTjyi0DqhGXEFEA8lcg/mCqwJSQcl
	 bFv6hwKvwsBgAuKbi0Np2ZcfhioTRSH4Dkixh9CWD7dAnfuRRNSvNH9FZ+uPbQQpI/t3L
	 z4ppGOy+W5lffel4S8Jdlwb4YhDXSABEm3LyRe/XUkjuu9AVYHos6VSI0qPEjfH9PSZ/g
	 tU2bHhT5GOa8bGWmJso45DfkrfEcERLKGNFERmeouctMgK/8nTLEfqNfK/f+me43+n7eh
	 k93WF5aWl0l5OGfyw6PmemAK5cUE64s25yR49t/kFt18We3r1mO3OZoP6aDR8PVDZUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798115477;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uxcM5LAx/n27uR81T5Q8LJwqcow9SHvLcbKeyifHkGs=;
	b=fb8fdqlg8r1Er1fgrLs/FbKqB8wv8fZmoG5I4RTTZqf1YmNSMH4wHkhbJrNSmgWrMYdn
	 Fs9XEAtkHJsV2t/XBR0syF9S3YRk7VR23xdiUbwXI6ODvxDkIgrKHgMmG1kXTORezIPoh
	 hIyelMrBaSvCi2sFHW0/t55XFSU3s4ueL+gSR+slPRU3h+yvoM60YCCvhZwoojruQ+U9H
	 wEtNzpwjcvCGKURtQPWrk5wMxCooR9YAF1ANsj6+Bwd0LwQmZIOH1gYpDDhrP9Xb8oe2D
	 l+wSqsm71qq0Yf7RwfOtKXn1z+GRtybtX4Bsa8YVpawiHwmsJ0BgDCOeSb8XrYtwuhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jDMqX2v2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F637606A31A;
	Thu, 24 Dec 2026 12:31:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jDMqX2v2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 810291F000D9;
	Thu, 24 Dec 2026 12:31:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798115476;
	bh=uxcM5LAx/n27uR81T5Q8LJwqcow9SHvLcbKeyifHkGs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jDMqX2v2IEI7y6UwI/rI6kHxEXIK4ICtxAZX5bb6bahu/t+0umZABkD+b+utemQ8S
	 tNWmdpX7C0j/cshex3R2d++qpVtE/Vs+lYnRbfEA+/dHyjXsOJfCI9uAgrv/5vLsLC
	 9hXqOoGCZ98VtWOOAu0st8kDgrZgQcK5ztfcSUXNJ8g4/vmpUlHjanSaADTeXU6PP9
	 NQv1Ndxx4HlQJhOdic8YzuFa6DrnnMQgAim1Y2Gq4dFzGH1rblbh159C1bPr2si4l1
	 xb6PFuhFsfdSu9ghmaAuSBYr5FkmXzQN0HWpBNrHMGLF1V/yAKVZ1tlvvF9LF/3NY4
	 Ro7f3ZHowxOGg==
Message-ID: <sashiko-outbox-287313@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] locking/rwbase: Wake the writer without taking
 wait_lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lai Jiangshan" <jiangshanlai@gmail.com>
Cc: linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
In-Reply-To: <20261224115859.64364-1-jiangshanlai@gmail.com>
References: <20261224115859.64364-1-jiangshanlai@gmail.com>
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
Date: Thu, 24 Dec 2026 12:31:16 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] locking/rwbase: lockless rt_mutex_owner() dereference races
  with plain stores
- [Medium] locking/rwbase: preemption inside guard(rcu)() in
  __rwbase_read_unlock()
--

commit 6b38d3a59cc27f971cdd830cd9d086e775ca9d79
Author: Lai Jiangshan <jiangshan.ljs@antgroup.com>

locking/rwbase: Wake the writer without taking wait_lock

This commit removes the rtm->wait_lock acquisition from
__rwbase_read_unlock(), reading the rtmutex owner locklessly inside an RCU
read-side critical section and waking it directly with wake_up_state().  It
also switches the READER_BIAS subtraction in rwbase_write_lock() to
atomic_fetch_sub_release().

> diff --git a/kernel/locking/rwbase_rt.c b/kernel/locking/rwbase_rt.c
> index 2835c9ef9b3f3..c2efe1a054b25 100644
> --- a/kernel/locking/rwbase_rt.c
> +++ b/kernel/locking/rwbase_rt.c
> @@ -152,23 +152,31 @@ static void __sched __rwbase_read_unlock(struct rwb=
ase_rt *rwb,
>  {
>  	struct rt_mutex_base *rtm =3D &rwb->rtmutex;
>  	struct task_struct *owner;
> -	DEFINE_RT_WAKE_Q(wqh);
> =20
> -	raw_spin_lock_irq(&rtm->wait_lock);

[ ... ]

> +	guard(rcu)();
>  	owner =3D rt_mutex_owner(rtm);
>  	if (owner)
> -		rt_mutex_wake_q_add_task(&wqh, owner, state);
> -
> -	/* Pairs with the preempt_enable in rt_mutex_wake_up_q() */
> -	preempt_disable();
> -	raw_spin_unlock_irq(&rtm->wait_lock);
> -	rt_mutex_wake_up_q(&wqh);
> +		wake_up_state(owner, state);
>  }

[Severity: Medium]
Can the lockless rt_mutex_owner() dereference in wake_up_state() race with
plain stores to lock->owner?

Four wait_lock-protected writers in kernel/locking/rtmutex.c still assign
lock->owner without WRITE_ONCE(): clear_rt_mutex_waiters(),
mark_wakeup_next_waiter(), and under CONFIG_DEBUG_RT_MUTEXES,
mark_rt_mutex_waiters() and unlock_rt_mutex_safe().

In particular, mark_wakeup_next_waiter() overwrites the full pointer with
(void *)RT_MUTEX_HAS_WAITERS and unlock_rt_mutex_safe() writes NULL.
Without WRITE_ONCE(), a concurrent plain store is a data race that allows
store tearing, causing wake_up_state() to dereference a corrupted owner.

Converting those four stores to WRITE_ONCE(), matching
rt_mutex_clear_owner() and fixup_rt_mutex_waiters(), would close the race.

[Severity: Medium]
Will wake_up_state() inside guard(rcu)() cause wakeup preemption inside an
RCU read-side critical section on rw_semaphore up_read()?

CONFIG_PREEMPT_RT enables CONFIG_PREEMPT_RCU, so guard(rcu)() does not
disable preemption.  When up_read() wakes a higher-priority writer on the
same CPU, try_to_wake_up() sets TIF_NEED_RESCHED and its guard(preempt)()
exit preempts the reader before guard(rcu)() ends:

up_read() -> __rwbase_read_unlock()
  guard(rcu)()
  wake_up_state(owner, state)
    try_to_wake_up()
      guard(preempt)()
      ...  /* sets TIF_NEED_RESCHED */
      preempt_enable() -> __preempt_schedule()
        rcu_note_context_switch()  <-- preempted in RCU read-side section

Before this patch, preempt_disable() deferred preemption until after the
wakeup finished outside RCU.  Preempting with rcu_preempt_depth() > 0 now
forces rcu_note_context_switch() to take the leaf rcu_node raw spinlock and
queue the reader on rnp->blkd_tasks before switching to the writer.

That holds the RCU read-side critical section open while the reader is
preempted, stalling grace periods, and takes the rcu_node lock a second
time in rcu_read_unlock_special() on resume.  Placing guard(preempt)()
outside guard(rcu)() would defer wakeup preemption until after RCU exits.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224115859.6436=
4-1-jiangshanlai@gmail.com?part=3D1
