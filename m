Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797949509;
	b=QWeJO73WahzT+piiRNJE4sR7yW8c/0eHjtM5ZGV9kDreKGRTHFRL3yfHFQsvxh5lN3yG
	 ceqkGftbwruwJCPBb5mkyVufW7sCHmmoVGmDK+XVFCw97YLf9AGnJCIcz7Kc5rvdWHq3f
	 dV5y6TA9FPnlcrddxJtHXLj9AfHXBlob/SCJy/GLGIWmv/u/5bWWCDW7aZ5XoQLtcHklG
	 WD+LIaLs0UjIX8vWlRJMV9VTvWKr18xFx6JEEfgnuZbdMAIMvH2tSsE+64iwIQ9f/euXx
	 fzsc6NN2xaaJJONA/NfIvDYVdJCfdsKbXTD43GCk3yuP1PqG4AWe1k9RzVdJt1YaksQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797949509;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Mgal1PNsrP2AAl2bUb6gR/QIC0EigxO9ysEJEeVb+DE=;
	b=15H/T5ntJ/QvsfLjyHmVEnHyW9DOUytvXGx5kM7rFrK7V7Ppg9Myh76Hqg1HwxATmg7f
	 xkL5Rqu/RbC9JDmrbqA6gbHFDtrnrC+HgJ6/Y3XlAIrANavbRc/76pvmVRFyA3TZSrbih
	 4AhSI9y5Yfvq0NOcIpL3EaTDVg2emUkQV7sfdsaMN6eyMvazSA4aOogooGAxl18RN1iGX
	 /b4bmNJWOrAda8C8uXmqYrIXXxb59qCeprkBEgiqQuOTwhr9ihHEJCd0lzlvrbpA9xgM9
	 HX9fOiz3uUSpekGNsO+goQJnpmsNFMUVYgYFA7nl5UT6KEjFc6/0jbZpbWi/8fycWlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VXJ4qE+s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43E86606A31A;
	Tue, 22 Dec 2026 14:25:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VXJ4qE+s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C45731F000D9;
	Tue, 22 Dec 2026 14:25:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797949508;
	bh=Mgal1PNsrP2AAl2bUb6gR/QIC0EigxO9ysEJEeVb+DE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VXJ4qE+sMFEYvCn0pCMLMeqQiOnBv1pX4oF9mfarlUl5MXj/czQLFwg2wrX2iE4oB
	 spacagSoF/+6CdAQMrq7BwytpEP+sl1UJCOMnafMlx/rlNPmBZAUbrsw8w9pc/zy4p
	 WiMV79K6jVO++xBRuIDprN0i1sZHAcgjb8ZS4+WHH1qiyiKxA1wyQWyNYk8mwJpkVu
	 NzJS/vCZSvKkO6o9T6QDxMGjhfe6yEvbWGb+rRRQ0+uOm6BwiygOxRpXnnW5spOnKI
	 Ezacva5aGhGaZWsEaVcZ72jtvv9UEo44hjfyz2caoTBzCUqO65lfKHvrTKUtegf1Sn
	 W3DZhKTTzkpRQ==
Message-ID: <sashiko-outbox-284457@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] irq_work: Spin until the IRQ-work is released
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sebastian Andrzej Siewior" <bigeasy@linutronix.de>, linux-rt-devel@lists.linux.dev
Cc: linux-kernel@vger.kernel.org
In-Reply-To: <20261222141211.AD2PhUB4@linutronix.de>
References: <20261222141211.AD2PhUB4@linutronix.de>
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
Date: Tue, 22 Dec 2026 14:25:08 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Critical] irq_work: concurrent re-claim during IRQ_WORK_LEAVING
  causes deadlock and UAF
- [High] irq_work: UAF in irq_work_single() for kfree_rcu() callbacks on
  PREEMPT_RT
- [High] irq_work: preemptible ABA UAF in irq_work_single() on
  PREEMPT_RT
- [Medium] irq_work: missing acquire barrier in
  irq_work_not_busy_and_left()
- [Medium] irq_work: IRQ_WORK_LEAVING leaked set when wake-up branch is
  skipped
- [Medium] irq_work: missing IRQ_WORK_LEAVING in flags guarantees failed
  CAS retry
- [Low] irq_work: commit message inverts irq_work_not_busy_and_left()
  return value
--

commit 4f1e6d5fd07962b35f9c774ca8ea0a13f89046e6
Author: Sebastian Andrzej Siewior <bigeasy@linutronix.de>

irq_work: Spin until the IRQ-work is released

This commit replaces the RCU read-side section in run_irq_workd() and
synchronize_rcu() in irq_work_sync() with an IRQ_WORK_LEAVING flag that
irq_work_sync() spins on until irq_work_single() finishes waking waiters.

> Introduce irq_work_not_busy_and_left() as rcuwait_wait_event() condition
> to return true if BUSY is set, otherwise spinning until LEAVING is
> cleared.

[Severity: Low]
This isn't a bug, but the commit message inverts the return value:
irq_work_not_busy_and_left() returns false when IRQ_WORK_BUSY is set and
returns true once both IRQ_WORK_BUSY and IRQ_WORK_LEAVING are clear.

> diff --git a/include/linux/irq_work.h b/include/linux/irq_work.h
> index 7184e12739653..c41c47374d29b 100644
> --- a/include/linux/irq_work.h
> +++ b/include/linux/irq_work.h
> @@ -44,6 +44,20 @@ static inline bool irq_work_is_busy(struct irq_work *w=
ork)
>  	return atomic_read(&work->node.a_flags) & IRQ_WORK_BUSY;
>  }
> =20
> +static inline bool irq_work_not_busy_and_left(struct irq_work *work)
> +{
> +	int flag;
> +
> +	for (;;) {
> +		flag =3D atomic_read(&work->node.a_flags);
> +		if (flag & IRQ_WORK_BUSY)
> +			return false;
> +		if (!(flag & IRQ_WORK_LEAVING))
> +			return true;
> +		cpu_relax();
> +	}
> +}

[Severity: Medium]
Does irq_work_not_busy_and_left() need atomic_read_acquire() on
work->node.a_flags?

Now that synchronize_rcu() is removed from irq_work_sync(), the non-sleeping
path through rcuwait_wait_event() only runs finish_rcuwait(), which uses
rcu_assign_pointer() (a store-release) and __set_current_state().  On
weakly-ordered architectures, loads after irq_work_sync() returns can be
reordered before the relaxed atomic_read() and see stale state written by
work->func(), such as pid_list->lower_list in trace_pid_list_free().

[ ... ]

> diff --git a/kernel/irq_work.c b/kernel/irq_work.c
> index 73eabcbdcd50c..262ee62ca6e86 100644
> --- a/kernel/irq_work.c
> +++ b/kernel/irq_work.c
> @@ -223,13 +223,30 @@ void irq_work_single(void *arg)
> =20
>  	/*
>  	 * Clear the BUSY bit, if set, and return to the free state if no-one
> -	 * else claimed it meanwhile.
> +	 * else claimed it meanwhile. The LEAVING bit is set in case a waiter
> +	 * needs to be woken and stay around with the BUSY bit absent.
> +	 * Preemption is disabled to ensure the woken up task does not push us
> +	 * away.
>  	 */
> -	(void)atomic_cmpxchg(&work->node.a_flags, flags, flags & ~IRQ_WORK_BUSY=
);
> +	guard(preempt)();
> +	if (!atomic_try_cmpxchg(&work->node.a_flags, &flags,
> +				(flags & ~IRQ_WORK_BUSY) | IRQ_WORK_LEAVING))
> +		return;
> =20
>  	if ((IS_ENABLED(CONFIG_PREEMPT_RT) && !irq_work_is_hard(work)) ||
> -	    !arch_irq_work_has_interrupt())
> +	    !arch_irq_work_has_interrupt()) {

[Severity: Medium]
Does this leave IRQ_WORK_LEAVING permanently set whenever the wake-up branch
is skipped?

On non-PREEMPT_RT systems with arch_irq_work_has_interrupt() or for
IRQ_WORK_HARD_IRQ items on PREEMPT_RT, the branch below is not taken, so
IRQ_WORK_LEAVING is never cleared and guard(preempt)() runs unnecessarily in
hardirq context.  Any caller of the public irq_work_not_busy_and_left()
helper on such an idle work item would spin forever.  Checking whether a
wake-up is needed using the local flags snapshot before setting
IRQ_WORK_LEAVING and entering guard(preempt)() avoids this.

> +		/*
> +		 * First wake the irq_work_sync() waiter. It will spin and wait
> +		 * for the LEAVING bit cleared.
> +		 */
>  		rcuwait_wake_up(&work->irqwait);
> +		flags &=3D ~IRQ_WORK_BUSY;
> +		for (;;) {
> +			if (atomic_try_cmpxchg(&work->node.a_flags, &flags,
> +					       flags & ~IRQ_WORK_LEAVING))
> +				return;
> +		}
> +	}

[Severity: Medium]
Does the first iteration of this loop always fail atomic_try_cmpxchg()?

When the earlier atomic_try_cmpxchg() succeeds, local flags is unchanged and
still has IRQ_WORK_LEAVING clear.  Because flags &=3D ~IRQ_WORK_BUSY does n=
ot
set IRQ_WORK_LEAVING, the first iteration compares against the wrong expect=
ed
value and forces a second full-barrier atomic operation on every uncontended
wake-up.  Setting flags =3D (flags & ~IRQ_WORK_BUSY) | IRQ_WORK_LEAVING, or
using atomic_fetch_andnot_release(), avoids the guaranteed retry.

[Severity: Critical]
Can concurrent re-claim while IRQ_WORK_LEAVING is set cause a permanent
deadlock or a use-after-free?

irq_work_claim() only checks IRQ_WORK_PENDING, so another CPU can re-claim
and re-execute irq_work_single() before IRQ_WORK_LEAVING is cleared:

CPU0                              CPU1
irq_work_single(work)
  cmpxchg: ~BUSY | LEAVING
  rcuwait_wake_up(&work->irqwait)
                                  irq_work_queue(work)
                                    irq_work_claim() -> PENDING|BUSY|LEAVING
                                  irq_work_single(work)
                                    flags =3D atomic_read() // has LEAVING
                                    atomic_set(flags & ~PENDING)
  cmpxchg: clear LEAVING
                                    work->func(work)
                                    cmpxchg(flags, ...) // LEAVING mismatch
                                    return;  <-- BUSY stuck set forever

Because CPU1's saved flags still has IRQ_WORK_LEAVING set after CPU0 clears
it, CPU1's atomic_try_cmpxchg() fails and returns with IRQ_WORK_BUSY
permanently stuck, causing subsequent irq_work_sync() calls such as
_free_event() on event->pending_irq to sleep forever in TASK_UNINTERRUPTIBL=
E.
If CPU0 clears IRQ_WORK_LEAVING between CPU1's atomic_read() and non-atomic
atomic_set(), CPU1 also resurrects the cleared IRQ_WORK_LEAVING bit.

In addition, because IRQ_WORK_LEAVING is a single bit rather than a referen=
ce
count, if CPU1 finishes and clears IRQ_WORK_LEAVING while CPU0 is still in
rcuwait_wake_up() or the clearing loop, a third CPU in irq_work_sync() sees
both bits clear and frees the work container (such as bpf_ringbuf_free()
calling vunmap(rb)), causing a use-after-free on CPU0.

> @@ -298,14 +315,13 @@ void irq_work_sync(struct irq_work *work)
> =20
>  	if ((IS_ENABLED(CONFIG_PREEMPT_RT) && !irq_work_is_hard(work)) ||
>  	    !arch_irq_work_has_interrupt()) {
> -		rcuwait_wait_event(&work->irqwait, !irq_work_is_busy(work),
> -				   TASK_UNINTERRUPTIBLE);
>  		/*
> -		 * Ensure irq_work_single() does not access @work
> -		 * after removing IRQ_WORK_BUSY. It is always
> -		 * accessed within a RCU-read section.
> +		 * Sleep until IRQ_WORK_BUSY is cleared and the IRQ-work is active.
> +		 * Spin until IRQ_WORK_LEAVING which is after the wake and
> +		 * irq_work_single() will not touch it anymore.
>  		 */
> -		synchronize_rcu();
> +		rcuwait_wait_event(&work->irqwait, irq_work_not_busy_and_left(work),
> +				   TASK_UNINTERRUPTIBLE);
>  		return;
>  	}

[Severity: High]
Can removing synchronize_rcu() and guard(rcu)() allow a preemptible ABA
use-after-free in irq_work_single() on PREEMPT_RT?

CPU0                     CPU1                     CPU2
irq_work_single(work)
  clear PENDING
  work->func(work)
  <preempted>
                         irq_work_queue(work)
                         irq_work_single(work)
                           clear PENDING
                           work->func(work)
  <resumed>
  cmpxchg: ~BUSY|LEAVING
  rcuwait_wake_up()
  cmpxchg: clear LEAVING
                                                  irq_work_sync(work)
                                                    sees !BUSY && !LEAVING
                                                  vunmap(rb)
                           ... <-- use-after-free

On PREEMPT_RT, irq_work/%u is preemptible between work->func() returning and
guard(preempt)().  When CPU0 resumes, work->node.a_flags matches CPU0's sav=
ed
flags (IRQ_WORK_BUSY | CSD_TYPE_IRQ_WORK), so CPU0 clears both IRQ_WORK_BUSY
and IRQ_WORK_LEAVING while CPU1 is still inside work->func().  CPU2 then
returns from irq_work_sync() and frees the container, such as
bpf_ringbuf_free() calling vunmap(rb), while CPU1 is still accessing it.

> @@ -316,7 +332,6 @@ EXPORT_SYMBOL_GPL(irq_work_sync);
> =20
>  static void run_irq_workd(unsigned int cpu)
>  {
> -	guard(rcu)();
>  	irq_work_run_list(this_cpu_ptr(&lazy_list));
>  }

[Severity: High]
Does removing guard(rcu)() from run_irq_workd() cause a use-after-free for
non-hard irq_work callbacks that free their container with kfree_rcu() on
PREEMPT_RT?

On non-PREEMPT_RT kernels, irq_work_single() runs in hardirq context, which
acts as an implicit RCU read-side section until it finishes touching work.
Without guard(rcu)(), irq_work/%u on PREEMPT_RT is preemptible after
kfree_rcu() and between work->func() returning and guard(preempt)().  A
callback such as bpf_task_work_destroy() in kernel/bpf/helpers.c calls
kfree_rcu(ctx, rcu) without irq_work_sync(), so preemption in that window
lets an RCU grace period complete and free ctx before irq_work_single()
accesses work->node.a_flags and work->irqwait.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222141211.AD2P=
hUB4@linutronix.de?part=3D1
