Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028421;
	b=lz1DQ/WfjdlAHvjhOG2ZUE+VBMxIbOuSzuEDWD7U/T11Z3ctDLgctZES7y4MFnJ3wQYv
	 Qip6oeNAzix2MWdygrWlTH+HF+TUxDdPyvXrLtCT2HaraX8wK+2+dCgbmHaDESLEKGzBX
	 D1pp2obiRb9CkTJce04ZFGEuD0ajJLG9TQh3TnPWceYqErRBvbpSZojyzBBBElz4vc2bk
	 36fSUEnQ1OrwrwGqHqrs5FmJkP5d1ykvuBzVCCOkI8bGIxaLWyxkj0zuj2OrR1O4uZHw2
	 GQu4BpYQvrj78XefWG1PNJFm12D1GMfvLMHWljsF9KsE48xm9OW6gZHNMOlo5Hjax8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028421;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EAIMwRQF8I6QaQ2e22KwMNYJR+eqsQHW5jOmBirF1bk=;
	b=RKVqZ3ihGMchlIPrMaOYJHwEveq98P3cLqR/ii0931e/WGdReyO9jdh+xxc8KF+Kc5Em
	 5h27gTs/GwerEDakts/LvMolCPSwo8CzLxRfSoBwdDJC1Pa3AD3gqi3LimTfAzfc4KvZq
	 XcP+38ZI3cme6NtkjVWVEOArOnWg2nZv1G8NNB47/zZOY2SCEBKVORpAdU0PwSMgfAgJg
	 ThRXmEtR89c/xLlSO5TItEY/mJv8VJjoNHldTVsI9GnWpktlxrIhRBaKMAsrXTLamWLdn
	 o3lESNTiik8RkDufgWZ/Xjre90loPS6Zfm87UkNCaY/byfXb+UBQmwRIQR+q4eQrxeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="iP5HP0C/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50BD9606A31A;
	Wed, 23 Dec 2026 12:20:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iP5HP0C/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFE851F000DB;
	Wed, 23 Dec 2026 12:20:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798028421;
	bh=EAIMwRQF8I6QaQ2e22KwMNYJR+eqsQHW5jOmBirF1bk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iP5HP0C/wOzKmD10V1JKFpaeLgR40xWIfgBJ2ZJ4u2RhTfIiuOwC8BtnBOnN2VYJo
	 PxHdb2dadkfQhPJpHYsGTeXD9Ab07379c0XZS2lGE5Ulgu29fGk7ESpvDMmptva8Xy
	 hBpQbB7Sp+vT6gAdGuthDTPc7nP5PIrYZu6ot2WOx6LUiZz7rb3m3D/eKnZqfc5hUm
	 azFh3JMGyaCFDcp9qtTFN5/cLt9eD/9ZQ+RqgYSxAZRGmbrE2E6m5VXAeWw+1L2hUo
	 QRicsdX3wzHOeiT1pA/1JvgAtm8qXZCpyNZsIqHlrmdFs1DUOwL36gfK9d36Mgdbe/
	 5EaqJ9wEwUHWw==
Message-ID: <sashiko-outbox-286072@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH V4 2/2] powerpc/time: Keep decrementer positive across
 deferred hrtimer rearm
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TXVrZXNoIEt1bWFyIENoYXVyYXNpeWEgKElCTSk=?= <mkchauras@gmail.com>, linux-rt-devel@lists.linux.dev
Cc: linux-kernel@vger.kernel.org
In-Reply-To: <20261223120708.1426612-3-mkchauras@gmail.com>
References: <20261223120708.1426612-1-mkchauras@gmail.com>
 <20261223120708.1426612-3-mkchauras@gmail.com>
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
Date: Wed, 23 Dec 2026 12:20:20 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] powerpc/kvm: BookE32 kvmppc_restart_interrupt() skips deferred
  hrtimer rearm
- [Medium] powerpc/time: set_dec_positive() clobbers irq_work in
  timer_interrupt()
- [Medium] powerpc/time: set_dec_positive() adds redundant SPRN_DEC
  writes
- [Low] powerpc/time: unresolvable Fixes SHA and broken series
  bisectability ordering
--

commit 97723e6e11bc4b24c291d18678470718416b76eb
Author: Mukesh Kumar Chaurasiya (IBM) <mkchauras@gmail.com>

> powerpc/time: Keep decrementer positive across deferred hrtimer rearm
>
> On Book3S (64-bit and 32-bit) and MPC8xx, SPRN_DEC is level-triggered
> whenever it is negative and MSR[EE] is set.  timer_interrupt() only calls
> set_dec() when should_hard_irq_enable() returns true, which is false on
> PPC64 Book3S when no perf counters are active and unconditionally false on
> PPC32.  So far this was harmless because hrtimer_interrupt() reprogrammed
> the clockevent device, and with it SPRN_DEC, before returning.
>
> With CONFIG_HRTIMER_REARM_DEFERRED, which is enabled once powerpc selects
> HAVE_GENERIC_TIF_BITS, hrtimer_interrupt() only sets TIF_HRTIMER_REARM and
> leaves the clockevent device alone.  If the timer callback sets
> TIF_NEED_RESCHED without raising a softirq (such as every hrtick), neither
> irq_exit_rcu() nor hrtimer_rearm_deferred_user_irq() rearms SPRN_DEC
> before interrupts are enabled again:
>
>   timer_interrupt()
>     should_hard_irq_enable() =3D=3D false  (SPRN_DEC stays negative)
>     hrtimer_interrupt()
>       hrtick() -> resched_curr()       (sets TIF_NEED_RESCHED)
>       hrtimer_interrupt_rearm()        (TIF_HRTIMER_REARM, no set_dec())
>   __exit_to_user_mode_loop()
>     local_irq_enable()                 (MSR[EE]=3D1 with SPRN_DEC < 0)
>     <hardirq 0x900>                    spurious nested decrementer trap
>       irq_enter_rcu() -> hrtimer_rearm_deferred()
>       timer_interrupt()                (now < *next_tb, second set_dec())
>       irqentry_exit_cond_resched()
>         preempt_schedule_irq()         preempts before rseq slice extensi=
on
>
> This turns every rescheduling hrtick, or other softirq-free timer
> interrupt, into two hardware exceptions, two cpu_base->lock acquisitions
> and extra SPRN_DEC writes.  The same spurious trap also hits
> preempt_schedule_irq() on kernel-mode preemption when it enables IRQs.
>
> Under CONFIG_PREEMPTION the nested trap interrupts the exit-to-user loop
> before rseq_grant_slice_extension() can run, so the task can be preempted
> out of its RSEQ critical section and later resume with stale ti_work.
>
> Fix this by writing a positive value to the decrementer in
> timer_interrupt() before invoking the clockevent event handler on the
> expired path, so SPRN_DEC is never left negative.  The deferred hrtimer
> rearm then programs the real expiry later.
>
> Factor the existing PPC_WATCHDOG-aware set_dec() sequence into
> set_dec_positive() and use it for both the hard-enable path and the new
> write.
>
> Fixes: 81a38bdb8890 ("powerpc: Support for generic TIF bits")
> Signed-off-by: Mukesh Kumar Chaurasiya (IBM) <mkchauras@gmail.com>

[Severity: Low]
The Fixes: tag references 81a38bdb8890 ("powerpc: Support for generic TIF
bits"), which does not exist in the repository and appears to point to the
earlier unmerged commit "powerpc: Support for generic TIF bits" in this same
series.

Also, because commit "powerpc: Support for generic TIF bits" selects
HAVE_GENERIC_TIF_BITS and immediately enables CONFIG_HRTIMER_REARM_DEFERRED
before this fix is applied, bisecting onto that commit exposes Book3S and
MPC8xx systems to the spurious nested decrementer traps and RSEQ preemption
failures described above.  Ordering this patch before commit "powerpc:
Support for generic TIF bits" (or folding it in) would preserve bisectabili=
ty
and remove the invalid Fixes: tag.

> diff --git a/arch/powerpc/kernel/time.c b/arch/powerpc/kernel/time.c
> index e00dcda8240b5..4b8090e117213 100644
> --- a/arch/powerpc/kernel/time.c
> +++ b/arch/powerpc/kernel/time.c

[ ... ]

> @@ -581,19 +596,7 @@ DEFINE_INTERRUPT_HANDLER_ASYNC(timer_interrupt)
> =20
>  	/* Conditionally hard-enable interrupts. */
>  	if (should_hard_irq_enable(regs)) {
> -		/*
> -		 * Ensure a positive value is written to the decrementer, or
> -		 * else some CPUs will continue to take decrementer exceptions.
> -		 * When the PPC_WATCHDOG (decrementer based) is configured,
> -		 * keep this at most 31 bits, which is about 4 seconds on most
> -		 * systems, which gives the watchdog a chance of catching timer
> -		 * interrupt hard lockups.
> -		 */
> -		if (IS_ENABLED(CONFIG_PPC_WATCHDOG))
> -			set_dec(0x7fffffff);
> -		else
> -			set_dec(decrementer_max);
> -
> +		set_dec_positive();
>  		do_hard_irq_enable();
>  	}
> =20
> @@ -614,6 +617,16 @@ DEFINE_INTERRUPT_HANDLER_ASYNC(timer_interrupt)
> =20
>  	now =3D get_tb();
>  	if (now >=3D *next_tb) {
> +		/*
> +		 * SPRN_DEC is level-triggered while negative on Book3S and
> +		 * MPC8xx, and should_hard_irq_enable() may have skipped
> +		 * writing it above. With deferred hrtimer rearming, the event
> +		 * handler no longer programs the decrementer, so it could stay
> +		 * negative until interrupts are re-enabled on the exit path and
> +		 * cause a spurious nested decrementer interrupt. Make sure it
> +		 * is positive before running the handler.
> +		 */
> +		set_dec_positive();
>  		evt->event_handler(evt);
>  		inc_irq_stat(LOC_TIMER);
>  	} else {

[Severity: Medium]
Can this set_dec_positive() call clobber newly raised irq_work?

timer_interrupt() drains irq_work earlier via clear_irq_work_pending() and
irq_work_run().  If a callback in irq_work_run() requeues local irq_work, or
an NMI raises irq_work in the window before set_dec_positive(), the raw
set_dec() overwrites the set_dec(1) armed by arch_irq_work_raise():

timer_interrupt()
  clear_irq_work_pending()
  <NMI>
    mce_irq_work_queue()
      arch_irq_work_raise()
        set_dec(1)
  set_dec_positive()  <-- overwrites SPRN_DEC

With deferred hrtimer rearming, evt->event_handler(evt) no longer reprograms
SPRN_DEC, so the pending irq_work will not fire when interrupts are
re-enabled and can stall for up to ~4 seconds (or decrementer_max without
CONFIG_PPC_WATCHDOG) if no later set_dec_or_work() runs.

Using set_dec_or_work() here, like the else branch and other post-irq_work
paths do, would avoid losing the wakeup.

[Severity: Medium]
Does calling set_dec_positive() unconditionally here add redundant SPRN_DEC
writes on the timer interrupt hot path?

When should_hard_irq_enable(regs) is true, timer_interrupt() already called
set_dec_positive() above, so this writes SPRN_DEC twice before the real
expiry is programmed.  It is also unnecessary on CONFIG_BOOKE, which clears
decrementer interrupts via TSR_DIS at entry and does not level-trigger.

When CONFIG_HRTIMER_REARM_DEFERRED is disabled, evt->event_handler(evt) sti=
ll
reprograms SPRN_DEC synchronously, reverting commit c84550203b31
("powerpc/time: avoid programming DEC at the start of the timer interrupt").

Even with deferred rearming enabled, non-rescheduling exits rearm with IRQs
disabled, so an unconditional write doubles SPRN_DEC writes on those
interrupts.

[Severity: High]
Does this stall host hrtimers on 32-bit BookE KVM hosts once
CONFIG_HRTIMER_REARM_DEFERRED is enabled?

On guest exit, kvmppc_handle_exit() runs with MSR_EE clear and calls
kvmppc_restart_interrupt() -> kvmppc_fill_pt_regs(&regs) ->
timer_interrupt(&regs).  Because kvmppc_fill_pt_regs() saves the current MSR
into regs->msr, regs_irqs_disabled(regs) returns true on CONFIG_PPC32.

Inside timer_interrupt(), set_dec_positive() parks SPRN_DEC at 0x7fffffff a=
nd
hrtimer_interrupt() sets TIF_HRTIMER_REARM without reprogramming the timer.
On a softirq-free exit, irqentry_exit_to_kernel_mode_after_preempt() skips
irqentry_hrtimer_rearm_deferred(), and kvmppc_prepare_to_enter() ignores it.

The vCPU then re-enters guest mode with hrtimers unarmed and SPRN_DEC at
0x7fffffff, stalling host hrtimers and guest hrtimer-backed timers for tens
of seconds on typical 50-100 MHz BookE32 timebases until an unrelated exit
occurs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223120708.1426=
612-1-mkchauras@gmail.com?part=3D2
