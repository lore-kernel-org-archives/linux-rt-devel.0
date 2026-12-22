Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797956598;
	b=1tNGztXoJERvjRpYCe80FBcXs/RyxYgKWiXMGdl0ELdzW+4nYdo1g3FTTuvqqmUN1vt8
	 gYz5jRQAtb5EJeHvkvmfEZH1qXci6Zhm1KnP3r+8lGtQTj2j1oOgDaMFWzTSguvVyBMxP
	 TvAX8TzT4SEduTjaMKqMX++wfEnBv38G+cwYiqAJg4v2Ifx0GTwahM2RFDlqZaTbl8Vj3
	 QtU8GAvdIaLuDRX4LRKA2byDr5JquFLx1Uz+GxotmRbU5frt936dBdzERVKkNN3NxTx/4
	 0QVYqaQIoK1Gs4B9/WMijVUjDxl4t3ViV1vuzYtJu2ocoZ4ot3MYBGOQRhymeAfN+lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797956598;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=+smeT4cHfHuOXcGZ9CUuohB+RipcfThkc1MqipK6zns=;
	b=YhIcMB7kxBx/ACbQcuwcfPyLD9dRXG5ycziASb5riM/LAHo2B79BLapfaX9+8zDJsYfF
	 aeV9Ji36+cB77fESyoQetEaagxrp1Qgcx6O8ETNDt+AFkHaiKS34/utDqF5+YVjPr165J
	 rLXRPdkHhxDTirXurNsbu67iD8iJpfGCLk14Q/9YpcuqQYwTrwchdGaoWgzXl6453avBW
	 x2O2mjU7Ruwsom9rVC/E6BUbn1PxJ1xlaggiRu6oeh78MMf/SJnmsOMIO8UKKgAETsnq1
	 35YimmB4w+WsZxay/zzJH8zRS0usjqkJgWPK4J93JZDcLgG9K/hlJZezu6srD3nMPWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=JITtsDON;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=qWsKxPnj;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E010D606A333;
	Tue, 22 Dec 2026 16:23:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E010D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=JITtsDON;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=qWsKxPnj
Date: Tue, 22 Dec 2026 17:23:14 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797956595;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+smeT4cHfHuOXcGZ9CUuohB+RipcfThkc1MqipK6zns=;
	b=JITtsDONQqNqeZtZH0QgxHEA1yDJQXerrAreeUzPNm6FiQP+40UaO+vvfcQ2JES4NGG1Se
	T/0xUlqHMqCo9H1/ISSgQ7Z/+EnbWTbxQ8xxlq8+4LJjX1ddN2qiiKpTmrM9N+k8dbOzzL
	qhRjEteS9jACktdWUXEYzKi08pl78sDpjw1aiKMTGrSSucHacucSH+P2LTk0TuAdpiwosR
	51tvXFo0qLNUl8FRFK6FZAf+WHHhbmo94sIeDriuttFuKNOexcWPgk+fTUvGsUfyqB0EPF
	lWftZnKnoNOsWeULoUmOZSslnrNvS0grAfh71bQY/3+/XtAPveuO973efAjcKA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797956595;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+smeT4cHfHuOXcGZ9CUuohB+RipcfThkc1MqipK6zns=;
	b=qWsKxPnjB4SK3otmGCYjV0me9otcfi1YWUamvPvW9AUbANvFNPy+g7bCkYeKl2jn2E0lIr
	dfYgmkGjWC2XP6AA==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: sashiko-reviews@lists.linux.dev
Cc: linux-kernel@vger.kernel.org, linux-rt-devel@lists.linux.dev,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	Clark Williams <clrkwllms@kernel.org>,
	Jan Kiszka <jan.kiszka@siemens.com>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Steven Rostedt <rostedt@goodmis.org>,
	Thomas Gleixner <tglx@kernel.org>
Subject: Re: [PATCH] irq_work: Spin until the IRQ-work is released
Message-ID: <20261222162314.CpoUoeAf@linutronix.de>
References: <20261222141211.AD2PhUB4@linutronix.de>
 <sashiko-outbox-284457@kernel.org>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <sashiko-outbox-284457@kernel.org>

On 2026-12-22 14:25:08 [+0000], sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 7 potential
> issues to consider:
=E2=80=A6
> - [Critical] irq_work: concurrent re-claim during IRQ_WORK_LEAVING
>   causes deadlock and UAF
> - [High] irq_work: UAF in irq_work_single() for kfree_rcu() callbacks on
>   PREEMPT_RT
> - [High] irq_work: preemptible ABA UAF in irq_work_single() on
>   PREEMPT_RT
> - [Medium] irq_work: missing acquire barrier in
>   irq_work_not_busy_and_left()
> - [Medium] irq_work: IRQ_WORK_LEAVING leaked set when wake-up branch is
>   skipped
> - [Medium] irq_work: missing IRQ_WORK_LEAVING in flags guarantees failed
>   CAS retry
> - [Low] irq_work: commit message inverts irq_work_not_busy_and_left()
>   return value
> --
>=20
> [Severity: Low]
> This isn't a bug, but the commit message inverts the return value:
> irq_work_not_busy_and_left() returns false when IRQ_WORK_BUSY is set and
> returns true once both IRQ_WORK_BUSY and IRQ_WORK_LEAVING are clear.

I don't see that.

> > diff --git a/include/linux/irq_work.h b/include/linux/irq_work.h
> > index 7184e12739653..c41c47374d29b 100644
> > --- a/include/linux/irq_work.h
> > +++ b/include/linux/irq_work.h
> > @@ -44,6 +44,20 @@ static inline bool irq_work_is_busy(struct irq_work =
*work)
> >  	return atomic_read(&work->node.a_flags) & IRQ_WORK_BUSY;
> >  }
> > =20
> > +static inline bool irq_work_not_busy_and_left(struct irq_work *work)
> > +{
> > +	int flag;
> > +
> > +	for (;;) {
> > +		flag =3D atomic_read(&work->node.a_flags);
> > +		if (flag & IRQ_WORK_BUSY)
> > +			return false;
> > +		if (!(flag & IRQ_WORK_LEAVING))
> > +			return true;
> > +		cpu_relax();
> > +	}
> > +}
>=20
> [Severity: Medium]
> Does irq_work_not_busy_and_left() need atomic_read_acquire() on
> work->node.a_flags?
>=20
> Now that synchronize_rcu() is removed from irq_work_sync(), the non-sleep=
ing
> path through rcuwait_wait_event() only runs finish_rcuwait(), which uses
> rcu_assign_pointer() (a store-release) and __set_current_state().  On
> weakly-ordered architectures, loads after irq_work_sync() returns can be
> reordered before the relaxed atomic_read() and see stale state written by
> work->func(), such as pid_list->lower_list in trace_pid_list_free().

This wouldn't hurt.

> [ ... ]
>=20
> > diff --git a/kernel/irq_work.c b/kernel/irq_work.c
> > index 73eabcbdcd50c..262ee62ca6e86 100644
> > --- a/kernel/irq_work.c
> > +++ b/kernel/irq_work.c
> > @@ -223,13 +223,30 @@ void irq_work_single(void *arg)
> > =20
> >  	/*
> >  	 * Clear the BUSY bit, if set, and return to the free state if no-one
> > -	 * else claimed it meanwhile.
> > +	 * else claimed it meanwhile. The LEAVING bit is set in case a waiter
> > +	 * needs to be woken and stay around with the BUSY bit absent.
> > +	 * Preemption is disabled to ensure the woken up task does not push us
> > +	 * away.
> >  	 */
> > -	(void)atomic_cmpxchg(&work->node.a_flags, flags, flags & ~IRQ_WORK_BU=
SY);
> > +	guard(preempt)();
> > +	if (!atomic_try_cmpxchg(&work->node.a_flags, &flags,
> > +				(flags & ~IRQ_WORK_BUSY) | IRQ_WORK_LEAVING))
> > +		return;
> > =20
> >  	if ((IS_ENABLED(CONFIG_PREEMPT_RT) && !irq_work_is_hard(work)) ||
> > -	    !arch_irq_work_has_interrupt())
> > +	    !arch_irq_work_has_interrupt()) {
>=20
> [Severity: Medium]
> Does this leave IRQ_WORK_LEAVING permanently set whenever the wake-up bra=
nch
> is skipped?
>=20
> On non-PREEMPT_RT systems with arch_irq_work_has_interrupt() or for
> IRQ_WORK_HARD_IRQ items on PREEMPT_RT, the branch below is not taken, so
> IRQ_WORK_LEAVING is never cleared and guard(preempt)() runs unnecessarily=
 in
> hardirq context.  Any caller of the public irq_work_not_busy_and_left()
> helper on such an idle work item would spin forever.  Checking whether a
> wake-up is needed using the local flags snapshot before setting
> IRQ_WORK_LEAVING and entering guard(preempt)() avoids this.

Don't think it matters. The LEAVING bit remains set for
IRQ_WORK_HARD_IRQ only and we don't use irq_work_is_busy() on those.

> > +		/*
> > +		 * First wake the irq_work_sync() waiter. It will spin and wait
> > +		 * for the LEAVING bit cleared.
> > +		 */
> >  		rcuwait_wake_up(&work->irqwait);
> > +		flags &=3D ~IRQ_WORK_BUSY;
> > +		for (;;) {
> > +			if (atomic_try_cmpxchg(&work->node.a_flags, &flags,
> > +					       flags & ~IRQ_WORK_LEAVING))
> > +				return;
> > +		}
> > +	}
>=20
> [Severity: Medium]
> Does the first iteration of this loop always fail atomic_try_cmpxchg()?

I forgot to add LEAVING. Okay.

> [Severity: Critical]
> Can concurrent re-claim while IRQ_WORK_LEAVING is set cause a permanent
> deadlock or a use-after-free?
>=20
> irq_work_claim() only checks IRQ_WORK_PENDING, so another CPU can re-claim
> and re-execute irq_work_single() before IRQ_WORK_LEAVING is cleared:
>=20
> CPU0                              CPU1
> irq_work_single(work)
>   cmpxchg: ~BUSY | LEAVING
>   rcuwait_wake_up(&work->irqwait)
>                                   irq_work_queue(work)
>                                     irq_work_claim() -> PENDING|BUSY|LEAV=
ING
>                                   irq_work_single(work)
>                                     flags =3D atomic_read() // has LEAVING
>                                     atomic_set(flags & ~PENDING)
>   cmpxchg: clear LEAVING
>                                     work->func(work)
>                                     cmpxchg(flags, ...) // LEAVING mismat=
ch
>                                     return;  <-- BUSY stuck set forever
>=20
> Because CPU1's saved flags still has IRQ_WORK_LEAVING set after CPU0 clea=
rs
> it, CPU1's atomic_try_cmpxchg() fails and returns with IRQ_WORK_BUSY
> permanently stuck, causing subsequent irq_work_sync() calls such as
> _free_event() on event->pending_irq to sleep forever in TASK_UNINTERRUPTI=
BLE.
> If CPU0 clears IRQ_WORK_LEAVING between CPU1's atomic_read() and non-atom=
ic
> atomic_set(), CPU1 also resurrects the cleared IRQ_WORK_LEAVING bit.
>=20
> In addition, because IRQ_WORK_LEAVING is a single bit rather than a refer=
ence
> count, if CPU1 finishes and clears IRQ_WORK_LEAVING while CPU0 is still in
> rcuwait_wake_up() or the clearing loop, a third CPU in irq_work_sync() se=
es
> both bits clear and frees the work container (such as bpf_ringbuf_free()
> calling vunmap(rb)), causing a use-after-free on CPU0.

okay, okay.

> > @@ -298,14 +315,13 @@ void irq_work_sync(struct irq_work *work)
> > =20
> >  	if ((IS_ENABLED(CONFIG_PREEMPT_RT) && !irq_work_is_hard(work)) ||
> >  	    !arch_irq_work_has_interrupt()) {
> > -		rcuwait_wait_event(&work->irqwait, !irq_work_is_busy(work),
> > -				   TASK_UNINTERRUPTIBLE);
> >  		/*
> > -		 * Ensure irq_work_single() does not access @work
> > -		 * after removing IRQ_WORK_BUSY. It is always
> > -		 * accessed within a RCU-read section.
> > +		 * Sleep until IRQ_WORK_BUSY is cleared and the IRQ-work is active.
> > +		 * Spin until IRQ_WORK_LEAVING which is after the wake and
> > +		 * irq_work_single() will not touch it anymore.
> >  		 */
> > -		synchronize_rcu();
> > +		rcuwait_wait_event(&work->irqwait, irq_work_not_busy_and_left(work),
> > +				   TASK_UNINTERRUPTIBLE);
> >  		return;
> >  	}
>=20
> [Severity: High]
> Can removing synchronize_rcu() and guard(rcu)() allow a preemptible ABA
> use-after-free in irq_work_single() on PREEMPT_RT?
>=20
> CPU0                     CPU1                     CPU2
> irq_work_single(work)
>   clear PENDING
>   work->func(work)
>   <preempted>
>                          irq_work_queue(work)
>                          irq_work_single(work)
>                            clear PENDING
>                            work->func(work)
>   <resumed>
>   cmpxchg: ~BUSY|LEAVING
>   rcuwait_wake_up()
>   cmpxchg: clear LEAVING
>                                                   irq_work_sync(work)
>                                                     sees !BUSY && !LEAVING
>                                                   vunmap(rb)
>                            ... <-- use-after-free
>=20
> On PREEMPT_RT, irq_work/%u is preemptible between work->func() returning =
and
> guard(preempt)().  When CPU0 resumes, work->node.a_flags matches CPU0's s=
aved
> flags (IRQ_WORK_BUSY | CSD_TYPE_IRQ_WORK), so CPU0 clears both IRQ_WORK_B=
USY
> and IRQ_WORK_LEAVING while CPU1 is still inside work->func().  CPU2 then
> returns from irq_work_sync() and frees the container, such as
> bpf_ringbuf_free() calling vunmap(rb), while CPU1 is still accessing it.

bummer.

> > @@ -316,7 +332,6 @@ EXPORT_SYMBOL_GPL(irq_work_sync);
> > =20
> >  static void run_irq_workd(unsigned int cpu)
> >  {
> > -	guard(rcu)();
> >  	irq_work_run_list(this_cpu_ptr(&lazy_list));
> >  }
>=20
> [Severity: High]
> Does removing guard(rcu)() from run_irq_workd() cause a use-after-free for
> non-hard irq_work callbacks that free their container with kfree_rcu() on
> PREEMPT_RT?
>=20
> On non-PREEMPT_RT kernels, irq_work_single() runs in hardirq context, whi=
ch
> acts as an implicit RCU read-side section until it finishes touching work.
> Without guard(rcu)(), irq_work/%u on PREEMPT_RT is preemptible after
> kfree_rcu() and between work->func() returning and guard(preempt)().  A
> callback such as bpf_task_work_destroy() in kernel/bpf/helpers.c calls
> kfree_rcu(ctx, rcu) without irq_work_sync(), so preemption in that window
> lets an RCU grace period complete and free ctx before irq_work_single()
> accesses work->node.a_flags and work->irqwait.

Sebastian
