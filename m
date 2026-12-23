Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798001874;
	b=KH6GBuexzMDY4qA2Ckdm7aaFuE5ZW4OdUhfk/X/Xz+PgZ6GkcAaqLh3wfkZ16jcDrp7h
	 yCq3vVsdkpDxkxOV1hoFmOlNaiGxklFW6exZItu8uDHELTrjMc/YV/+sOJ8SxsCa5POyF
	 V356+1cajgs1wLTOrO8/+C8al1T5ZarZmYNMMVHsSnTxFjrVsDuiQi7VbvrlJK5jQBhZU
	 Ks7AW9mfPFPH4W3+eSu6mg16Z0I8M6h25XI0ICTEeChbZw4IW5kcs8AyiXfqeZr7rXnBh
	 ns5zyAnHOuttIDhghLmbsK81IzPS6LfbTTnrYInXs3SVxatWnx6NSyx+q/2CLyMhvVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798001874;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=vWANn1PDXKIDwMDv0/94NURwRTmKv3O8ZVwrB0ZUAE8=;
	b=NSo5WzXW82YvMslSLCaCFQrFjEqUUuwlpch1eFFVtLPw300SL+z/n2WZoBVgZ6oj8Uo4
	 rZv6tHNZ5Tt+pBrrqBd4euvGLApIqkO4mkyWk/5ydUNhzNbK4h+xbXo4K12qO317x/KOu
	 dWZuYB+sXQECbsMj4Sf++Lv9SlHphnvybgz55kchKf5oi6Uip3oZkMqWt0RrU7HZMyUUV
	 UGnOlpJSg/77r1rdbZRySqj+oRGmktDzDOWh3AekczoeQJnihTvoxGAYWwpcftpK2wyN/
	 A4r46Blgniv6llOdgPuvlALEYgl+13G9CcSA/OV5F/us3DMVtFi0QjUXGGqh7La9svQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uS9qpJrz;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C427C606A333
	for <linux-rt-devel@lists.linux.dev>; Wed, 23 Dec 2026 04:57:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C427C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uS9qpJrz
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce15b24ec2fso584880a12.3
        for <linux-rt-devel@lists.linux.dev>; Tue, 22 Dec 2026 20:57:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798001873; x=1798606673; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vWANn1PDXKIDwMDv0/94NURwRTmKv3O8ZVwrB0ZUAE8=;
        b=uS9qpJrzin8Vqp7faVi0sNEiGSPkJWEakbpA8u/dLkZ27rz423NoabCqnu+sDzdhkJ
         mMFKdFITvuZXn3/GLpDcN4WV0XhTsFh6hV88/tzbRPhkSg/bgTdNEFHqNzGYKNI5xdWg
         ML+SKrMofsm02HOkE6S9qObvkjAqKtMcFJIsrkDVLDCNjjQGa3GIc4XVrRo2R8pOead+
         KFo616FN48Ul4mE7sLEe4h2eP/5V3eHLyB543Q82F0mFVFwdOFgIAJJwkMG6vLqv9ttz
         AEdj1zR3k8WNAQ6+VMqDjw+C+KaJiO+KBLhpdEoVOebn3eRfrR/mEk/yTwNHFIUBufSq
         ySog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798001873; x=1798606673;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vWANn1PDXKIDwMDv0/94NURwRTmKv3O8ZVwrB0ZUAE8=;
        b=ChnmfKswn6hHZS/h8vSeWNZMZhc1IigzW0+3+dg62xrig8MxUHKxBbVppy454Umksd
         xOJGvKOzvYP6bIIUXA+KbtxC+Auy981uth3/bxY9tUJPASPWAJwYAZvh3RMuTL3O1/D5
         mn9hJ6cHLO+rrvGOp5nMvpgm4UX8V2OzAoZNJEe21ARczP+JWOP7vFmHYG0wl9q0foSB
         iltPOsrz9mRbOuotnZK3i/JJ7nS9rC/Y9h1IjzNkRbdjNqI9nGpOumh+6erdkJuyxt+L
         EIh2e6plyWW7sAB8Jy2YMELalwCwhS/GrbopMhcnd5zwdx7zbnF3m4hR8DO+gNo5+/qk
         kcHA==
X-Gm-Message-State: AB4q+uGom3jhH9GPY+M2xpyjf0DwP401v41rQZZo2DYjGg+URIYtyvw8
	n80cfXaqi7oMUPJBFNtf6Qtg2pFgPAAd3Hi2UWDOjZeOIYvIeXbVkfL+
X-Gm-Gg: AZFdTZffDzn9vRToUQyrz9PPJUi63W81SeQzXBeDAP/BM2UYcuB7HTB56IivAgGh1kZ
	ocw4Rg6PFSPoaPBz4W2mo3KYOxfyDDMefgqd3uQstCPXaTCD4c3jzco/QWzEIkLrxJmdAV5DAW9
	OqEXMGtKndpQppliKdUGu0lGdDute0LuhcI7nB6CaPEbj+nsUttAzXpN2RDNgsmEwtuqi/Cn/St
	sqceZ1ZnuBgNTba31VDfcR/18tmoK6NvKy2cIZIlRxG7s+pFNQU2NYm65NxHei8CkZcq+1JVrNd
	T+3p0l4escnpYjOLXcnRIog+tH7f728zKsZYLqBdw8Cn6AAnraAaHKD+zAaVi7tc2IZFHK5ZsqO
	xBOkVrO7CNYaF/WviL6lZqh3GdKO9AmYZC2JHA6NwjsGnBw4qy7UBpoqdZ46iMW2zoTjoGLnXLB
	r5u5L26xK6XxWIygIHDHpj6Pncxlvz5wfDlKzcXHcEe2WsVv2LMb4eIWZmsnrqnVM2YrRyLoz74
	rRRkZsAFtConM96ON8FRpjoyPJAriJcfvd65wWkkK7xft4YbnXpfPtzAeRoI4Gi54lHUrK6jfol
	8EfY2vzRk1CYdy5grXHkbWpLNQ1JjHjUEZyvE3/U37Knl90OSpBbia8WZ5iCkyqL8cg+vmA1fT4
	2UsePcvmQLuDSlI3i2O8OPw==
X-Received: by 2002:a17:90a:6c90:b0:3bb:bc5b:a344 with SMTP id 98e67ed59e1d1-3bbbc6ae7d3mr2558814a91.44.1798001873007;
        Tue, 22 Dec 2026 20:57:53 -0800 (PST)
Received: from li-1a3e774c-28e4-11b2-a85c-acc9f2883e29.ibm.com ([49.207.201.152])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba0b0f367sm10964885a91.4.2026.12.22.20.57.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 20:57:52 -0800 (PST)
Date: Wed, 23 Dec 2026 10:27:49 +0530
From: Mukesh Kumar Chaurasiya <mkchauras@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH V3] powerpc: Support for generic TIF bits
Message-ID: <aytUgqX7QhZ3UHCs@li-1a3e774c-28e4-11b2-a85c-acc9f2883e29.ibm.com>
References: <20261221125502.609880-1-mkchauras@gmail.com>
 <sashiko-outbox-281679@kernel.org>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-281679@kernel.org>

On Mon, Dec 21, 2026 at 01:20:26PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [High] powerpc: timer_interrupt() leaves SPRN_DEC negative on deferred
>   hrtimer rearm
> - [Low] powerpc: commit message lists removed TIF_SYSCALL_RET and
>   missing selftest
> - [Low] powerpc: omit HAVE_TIF_POLLING_NRFLAG and stale TIF_SYSCALL_RET
>   in log
> --
> 
> commit 3accdc4d0101e8325d1618e2cbc89d273a08bf89
> Author: Mukesh Kumar Chaurasiya (IBM) <mkchauras@gmail.com>
> 
> powerpc: Support for generic TIF bits
> 
> This patch selects HAVE_GENERIC_TIF_BITS on powerpc, includes
> asm-generic/thread_info_tif.h in arch/powerpc/include/asm/thread_info.h,
> and renumbers the remaining powerpc-private TIF bits starting at bit 16.
> 
> > This patch selects HAVE_GENERIC_TIF_BITS and switches powerpc's
> > thread_info.h over to include <asm-generic/thread_info_tif.h> for the
> > arch-independent bits, using HAVE_TIF_NEED_RESCHED_LAZY to opt in to
> > the lazy-preemption flag.  The powerpc-private bits (TIF_RESTORE_TM,
> > TIF_SINGLESTEP, TIF_RESTOREALL, TIF_NOERROR, TIF_EMULATE_STACK_STORE,
> > TIF_ELF2ABI, TIF_POLLING_NRFLAG, TIF_32BIT, TIF_SYSCALL_RET) are
> > renumbered to start at bit 16, which is the reserved range for arch use.
> 
> [ ... ]
> 
> > The arch-specific bits that do not exist in the generic header retain
> > their private numbering in the powerpc-reserved range (bits 16+), so
> > no existing powerpc functionality is affected.
> >
> > Tested on powerpc (POWER11 pSeries CONFIG_RSEQ=y +
> > CONFIG_RSEQ_SLICE_EXTENSION=y + CONFIG_HRTIMER_REARM_DEFERRED=y):
> >
> >   * tools/testing/selftests/rseq/ -- all tests pass (basic_test,
> >     param_test, basic_percpu_ops_test, syscall_errors_test,
> >     slice_test via run_timeslice_test.sh)
> >   * tools/testing/selftests/timers/hrtimer-rearm.sh -- deferred=1
> >     events observed; no new dmesg warnings
> 
> [Severity: Low]
> Is the commit message accurate on a few details?
> 
> TIF_SYSCALL_RET was already removed by e1d5b0fb8985 ("powerpc/syscall:
> Remove TIF_SYSCALL_RET") and does not appear in this diff.  In addition,
> tools/testing/selftests/timers/hrtimer-rearm.sh does not exist in the
> repository, and TIF_POLLING_NRFLAG does exist in
> include/asm-generic/thread_info_tif.h behind HAVE_TIF_POLLING_NRFLAG.
> 
I'll update it.

> > diff --git a/arch/powerpc/Kconfig b/arch/powerpc/Kconfig
> > index 42ae97b0d16d0..b51ad7d479805 100644
> > --- a/arch/powerpc/Kconfig
> > +++ b/arch/powerpc/Kconfig
> > @@ -262,6 +262,7 @@ config PPC
> >  	select HAVE_FUNCTION_GRAPH_TRACER
> >  	select HAVE_FUNCTION_TRACER		if !COMPILE_TEST && (PPC64 || (PPC32 && CC_IS_GCC))
> >  	select HAVE_GCC_PLUGINS
> > +	select HAVE_GENERIC_TIF_BITS
> >  	select HAVE_HARDLOCKUP_DETECTOR_ARCH	if PPC_BOOK3S_64 && SMP
> >  	select HAVE_HARDLOCKUP_DETECTOR_PERF	if PERF_EVENTS && HAVE_PERF_EVENTS_NMI
> >  	select HAVE_HW_BREAKPOINT		if PERF_EVENTS && (PPC_BOOK3S || PPC_8xx)
> 
> [Severity: High]
> Can selecting HAVE_GENERIC_TIF_BITS leave SPRN_DEC negative after
> timer_interrupt() and trigger spurious nested decrementer traps?
> 
> Selecting HAVE_GENERIC_TIF_BITS automatically enables
> CONFIG_HRTIMER_REARM_DEFERRED and unlocks CONFIG_RSEQ_SLICE_EXTENSION.
> With deferred rearming, hrtimer_interrupt() only sets TIF_HRTIMER_REARM
> instead of programming the clockevent device.
> 
> On Book3S (64-bit and 32-bit) and MPC8xx, SPRN_DEC is level-triggered
> whenever it is negative and MSR[EE] is set.  In timer_interrupt(),
> set_dec() is only called when should_hard_irq_enable() returns true, which
> is false on PPC64 Book3S when no perf counters are active and
> unconditionally false on PPC32.  When a timer callback sets
> TIF_NEED_RESCHED without raising a softirq (such as every hrtick), neither
> irq_exit_rcu() nor hrtimer_rearm_deferred_user_irq() rearms SPRN_DEC:
> 
> timer_interrupt()
>   should_hard_irq_enable() == false (SPRN_DEC stays negative)
>   hrtimer_interrupt()
>     hrtick() -> resched_curr() (sets TIF_NEED_RESCHED)
>     hrtimer_interrupt_rearm()  (sets TIF_HRTIMER_REARM; skips set_dec())
> __exit_to_user_mode_loop()
>   local_irq_enable()           (MSR[EE]=1 with SPRN_DEC < 0)
>   <hardirq 0x900>              <-- spurious nested decrementer trap
>     irq_enter_rcu() -> hrtimer_rearm_deferred()
>     timer_interrupt()          (now < *next_tb; second set_dec())
>     irqentry_exit_cond_resched()
>       preempt_schedule_irq()   <-- preempts before rseq slice extension
> 
> On every rescheduling hrtick (or other softirq-free timer interrupt), this
> turns deferred rearming into two hardware exceptions, two cpu_base->lock
> acquisitions, and three SPRN_DEC writes.  The same spurious trap also hits
> preempt_schedule_irq() on kernel-mode preemption when it enables IRQs.
> 
> Under CONFIG_PREEMPTION, the nested trap interrupts
> __exit_to_user_mode_loop() with preempt_count() == 0 and preempts the task
> out of its RSEQ critical section before rseq_grant_slice_extension() can
> run; when the task resumes with stale ti_work, it spuriously grants and
> immediately revokes a slice extension.  Disarming SPRN_DEC in
> timer_interrupt() whenever hrtimer rearming is deferred would prevent the
> nested trap.
> 
This is a legitimate issue. I'll fix this in next revision.

> > diff --git a/arch/powerpc/include/asm/thread_info.h b/arch/powerpc/include/asm/thread_info.h
> > index 8ea422efcff34..93e9e03a64547 100644
> > --- a/arch/powerpc/include/asm/thread_info.h
> > +++ b/arch/powerpc/include/asm/thread_info.h
> > @@ -93,43 +93,31 @@ void arch_setup_new_exec(void);
> >  
> >  #endif /* __ASSEMBLER__ */
> >  
> > +#define HAVE_TIF_NEED_RESCHED_LAZY
> > +
> > +#include <asm-generic/thread_info_tif.h>
> 
> [ ... ]
> 
> > -#define TIF_POLLING_NRFLAG	19	/* true if poll_idle() is polling TIF_NEED_RESCHED */
> > -#define TIF_32BIT		20	/* 32 bit binary */
> > +#define TIF_POLLING_NRFLAG	22	/* true if poll_idle() is polling TIF_NEED_RESCHED */
> > +#define TIF_32BIT		23	/* 32 bit binary */
> >  
> >  /* as above, but as bit values */
> > -#define _TIF_SIGPENDING		(1<<TIF_SIGPENDING)
> > -#define _TIF_NEED_RESCHED	(1<<TIF_NEED_RESCHED)
> > -#define _TIF_NEED_RESCHED_LAZY	(1<<TIF_NEED_RESCHED_LAZY)
> > -#define _TIF_NOTIFY_SIGNAL	(1<<TIF_NOTIFY_SIGNAL)
> >  #define _TIF_POLLING_NRFLAG	(1<<TIF_POLLING_NRFLAG)
> 
> [Severity: Low]
> Should powerpc define HAVE_TIF_POLLING_NRFLAG before including
> asm-generic/thread_info_tif.h instead of keeping TIF_POLLING_NRFLAG in
> the arch-private range?
> 
> include/asm-generic/thread_info_tif.h already provides TIF_POLLING_NRFLAG
> (bit 6) and _TIF_POLLING_NRFLAG under HAVE_TIF_POLLING_NRFLAG, as used by
> x86 and s390.  Nothing in powerpc requires TIF_POLLING_NRFLAG to sit in
> bits 16-31, so opting into the generic definition avoids duplicating the
> macros and frees an arch-private TIF bit.
> 
I'll fix this in next patch.
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261221125502.609880-1-mkchauras@gmail.com?part=1
