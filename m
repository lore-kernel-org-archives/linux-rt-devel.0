Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797859227;
	b=S9Qkdf91WnODklDDijsOFvBmAKTgcabQy4vAGmeHfY+b64uPFGWdrRcTX/mFt4WF8XBV
	 90MuIwHmDFxipmLlroJqNWKgG7C4SslCb6hNf3e6x+MYN8p5TOarxa8J+ZHT0V248fMM2
	 dovGp+AnruUVr6FFKneCF7kj2zTEuzd4z/TDiQ5Qyt0srLuHnDtUsq5Ps0K98XPqFfloB
	 hVmhhGAPoXNRHc4jbM2Rl0G4lQ3pFrknswBswR6qH/qcifR+Abp0IvHZ+VkgNz9GrxtQO
	 b9bCVype2vh244rUM85aW4tmav+aiqQkgqRIdGq5lSq9/sHXsJYfR1Q2AKF5aNqh3Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859227;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=l0svqWx3udy3Q5QcLlcVSseogejeCckkdQ+P6kbqP3Q=;
	b=ouVkym2O/+qh5aVR6d9eKv13Y/eNXTYWrKkUYVEqy4ylpQJyRiFxR+E1tGdJuqF4Hfjh
	 yriD3xxcVOgHJurVykIKc/yWK2rSRUyaIkGsVRB4oCNGfjFQ0ZD33sc/b//4J8QxW8w1m
	 rBo4DbEkc5RAKVJBIRPcZtunwt+QCLtDJ6R6Q56JycHK6Fc+YT5F9W4MkkWo+7PhnBRKt
	 Oltixfcbrw4175HEMt8MRUvUzJw+k4CHdcMngGuWgHsqZ+6yfNOOyNgwyI5kdYbRUXp0l
	 4abORtVOCwjRmC9qqcIWdSwiyjyjrrHGNDszdyp1Jfh5bg4AxsqJFwpDZoX2t3NeEoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cy2+vxz3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ACA1606A31A;
	Mon, 21 Dec 2026 13:20:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cy2+vxz3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19D801F000D9;
	Mon, 21 Dec 2026 13:20:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797859227;
	bh=l0svqWx3udy3Q5QcLlcVSseogejeCckkdQ+P6kbqP3Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Cy2+vxz35OmEik0p7tRnrwQQS4YKo/HozXEXGkI+kifRB0kFY5Ym/xvenbcBL1sw+
	 9lC8ZqeI+mGFwC2bDLZGOIvbd4pz0SnT01IkGe9LJkHoQAhIrsVmH3mXizoUDEq9Gb
	 y9g34K+80Mu+nzMcREbXbWJL9YZ5tT4eFIAZWIRXPqEeKnxaezHyAbC8PJf0dS3Pss
	 ayAN8oKvwZ9Dow+5yG+DGG3tnz7rXrSzzAgJQk5ZR+7NpCv5hIeCxsvS+CkujKKrhg
	 IIsJgso9kxDuNJS/QYOPh5wMdIe+DmynNd+d7xqHzlhbzh4BcYGnJpxu2CwfbLe2Fo
	 45xGtXWpCBqtA==
Message-ID: <sashiko-outbox-281679@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH V3] powerpc: Support for generic TIF bits
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TXVrZXNoIEt1bWFyIENoYXVyYXNpeWEgKElCTSk=?= <mkchauras@gmail.com>, linux-rt-devel@lists.linux.dev
Cc: linux-kernel@vger.kernel.org
In-Reply-To: <20261221125502.609880-1-mkchauras@gmail.com>
References: <20261221125502.609880-1-mkchauras@gmail.com>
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
Date: Mon, 21 Dec 2026 13:20:26 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] powerpc: timer_interrupt() leaves SPRN_DEC negative on deferred
  hrtimer rearm
- [Low] powerpc: commit message lists removed TIF_SYSCALL_RET and
  missing selftest
- [Low] powerpc: omit HAVE_TIF_POLLING_NRFLAG and stale TIF_SYSCALL_RET
  in log
--

commit 3accdc4d0101e8325d1618e2cbc89d273a08bf89
Author: Mukesh Kumar Chaurasiya (IBM) <mkchauras@gmail.com>

powerpc: Support for generic TIF bits

This patch selects HAVE_GENERIC_TIF_BITS on powerpc, includes
asm-generic/thread_info_tif.h in arch/powerpc/include/asm/thread_info.h,
and renumbers the remaining powerpc-private TIF bits starting at bit 16.

> This patch selects HAVE_GENERIC_TIF_BITS and switches powerpc's
> thread_info.h over to include <asm-generic/thread_info_tif.h> for the
> arch-independent bits, using HAVE_TIF_NEED_RESCHED_LAZY to opt in to
> the lazy-preemption flag.  The powerpc-private bits (TIF_RESTORE_TM,
> TIF_SINGLESTEP, TIF_RESTOREALL, TIF_NOERROR, TIF_EMULATE_STACK_STORE,
> TIF_ELF2ABI, TIF_POLLING_NRFLAG, TIF_32BIT, TIF_SYSCALL_RET) are
> renumbered to start at bit 16, which is the reserved range for arch use.

[ ... ]

> The arch-specific bits that do not exist in the generic header retain
> their private numbering in the powerpc-reserved range (bits 16+), so
> no existing powerpc functionality is affected.
>
> Tested on powerpc (POWER11 pSeries CONFIG_RSEQ=3Dy +
> CONFIG_RSEQ_SLICE_EXTENSION=3Dy + CONFIG_HRTIMER_REARM_DEFERRED=3Dy):
>
>   * tools/testing/selftests/rseq/ -- all tests pass (basic_test,
>     param_test, basic_percpu_ops_test, syscall_errors_test,
>     slice_test via run_timeslice_test.sh)
>   * tools/testing/selftests/timers/hrtimer-rearm.sh -- deferred=3D1
>     events observed; no new dmesg warnings

[Severity: Low]
Is the commit message accurate on a few details?

TIF_SYSCALL_RET was already removed by e1d5b0fb8985 ("powerpc/syscall:
Remove TIF_SYSCALL_RET") and does not appear in this diff.  In addition,
tools/testing/selftests/timers/hrtimer-rearm.sh does not exist in the
repository, and TIF_POLLING_NRFLAG does exist in
include/asm-generic/thread_info_tif.h behind HAVE_TIF_POLLING_NRFLAG.

> diff --git a/arch/powerpc/Kconfig b/arch/powerpc/Kconfig
> index 42ae97b0d16d0..b51ad7d479805 100644
> --- a/arch/powerpc/Kconfig
> +++ b/arch/powerpc/Kconfig
> @@ -262,6 +262,7 @@ config PPC
>  	select HAVE_FUNCTION_GRAPH_TRACER
>  	select HAVE_FUNCTION_TRACER		if !COMPILE_TEST && (PPC64 || (PPC32 && CC=
_IS_GCC))
>  	select HAVE_GCC_PLUGINS
> +	select HAVE_GENERIC_TIF_BITS
>  	select HAVE_HARDLOCKUP_DETECTOR_ARCH	if PPC_BOOK3S_64 && SMP
>  	select HAVE_HARDLOCKUP_DETECTOR_PERF	if PERF_EVENTS && HAVE_PERF_EVENTS=
_NMI
>  	select HAVE_HW_BREAKPOINT		if PERF_EVENTS && (PPC_BOOK3S || PPC_8xx)

[Severity: High]
Can selecting HAVE_GENERIC_TIF_BITS leave SPRN_DEC negative after
timer_interrupt() and trigger spurious nested decrementer traps?

Selecting HAVE_GENERIC_TIF_BITS automatically enables
CONFIG_HRTIMER_REARM_DEFERRED and unlocks CONFIG_RSEQ_SLICE_EXTENSION.
With deferred rearming, hrtimer_interrupt() only sets TIF_HRTIMER_REARM
instead of programming the clockevent device.

On Book3S (64-bit and 32-bit) and MPC8xx, SPRN_DEC is level-triggered
whenever it is negative and MSR[EE] is set.  In timer_interrupt(),
set_dec() is only called when should_hard_irq_enable() returns true, which
is false on PPC64 Book3S when no perf counters are active and
unconditionally false on PPC32.  When a timer callback sets
TIF_NEED_RESCHED without raising a softirq (such as every hrtick), neither
irq_exit_rcu() nor hrtimer_rearm_deferred_user_irq() rearms SPRN_DEC:

timer_interrupt()
  should_hard_irq_enable() =3D=3D false (SPRN_DEC stays negative)
  hrtimer_interrupt()
    hrtick() -> resched_curr() (sets TIF_NEED_RESCHED)
    hrtimer_interrupt_rearm()  (sets TIF_HRTIMER_REARM; skips set_dec())
__exit_to_user_mode_loop()
  local_irq_enable()           (MSR[EE]=3D1 with SPRN_DEC < 0)
  <hardirq 0x900>              <-- spurious nested decrementer trap
    irq_enter_rcu() -> hrtimer_rearm_deferred()
    timer_interrupt()          (now < *next_tb; second set_dec())
    irqentry_exit_cond_resched()
      preempt_schedule_irq()   <-- preempts before rseq slice extension

On every rescheduling hrtick (or other softirq-free timer interrupt), this
turns deferred rearming into two hardware exceptions, two cpu_base->lock
acquisitions, and three SPRN_DEC writes.  The same spurious trap also hits
preempt_schedule_irq() on kernel-mode preemption when it enables IRQs.

Under CONFIG_PREEMPTION, the nested trap interrupts
__exit_to_user_mode_loop() with preempt_count() =3D=3D 0 and preempts the t=
ask
out of its RSEQ critical section before rseq_grant_slice_extension() can
run; when the task resumes with stale ti_work, it spuriously grants and
immediately revokes a slice extension.  Disarming SPRN_DEC in
timer_interrupt() whenever hrtimer rearming is deferred would prevent the
nested trap.

> diff --git a/arch/powerpc/include/asm/thread_info.h b/arch/powerpc/includ=
e/asm/thread_info.h
> index 8ea422efcff34..93e9e03a64547 100644
> --- a/arch/powerpc/include/asm/thread_info.h
> +++ b/arch/powerpc/include/asm/thread_info.h
> @@ -93,43 +93,31 @@ void arch_setup_new_exec(void);
> =20
>  #endif /* __ASSEMBLER__ */
> =20
> +#define HAVE_TIF_NEED_RESCHED_LAZY
> +
> +#include <asm-generic/thread_info_tif.h>

[ ... ]

> -#define TIF_POLLING_NRFLAG	19	/* true if poll_idle() is polling TIF_NEED=
_RESCHED */
> -#define TIF_32BIT		20	/* 32 bit binary */
> +#define TIF_POLLING_NRFLAG	22	/* true if poll_idle() is polling TIF_NEED=
_RESCHED */
> +#define TIF_32BIT		23	/* 32 bit binary */
> =20
>  /* as above, but as bit values */
> -#define _TIF_SIGPENDING		(1<<TIF_SIGPENDING)
> -#define _TIF_NEED_RESCHED	(1<<TIF_NEED_RESCHED)
> -#define _TIF_NEED_RESCHED_LAZY	(1<<TIF_NEED_RESCHED_LAZY)
> -#define _TIF_NOTIFY_SIGNAL	(1<<TIF_NOTIFY_SIGNAL)
>  #define _TIF_POLLING_NRFLAG	(1<<TIF_POLLING_NRFLAG)

[Severity: Low]
Should powerpc define HAVE_TIF_POLLING_NRFLAG before including
asm-generic/thread_info_tif.h instead of keeping TIF_POLLING_NRFLAG in
the arch-private range?

include/asm-generic/thread_info_tif.h already provides TIF_POLLING_NRFLAG
(bit 6) and _TIF_POLLING_NRFLAG under HAVE_TIF_POLLING_NRFLAG, as used by
x86 and s390.  Nothing in powerpc requires TIF_POLLING_NRFLAG to sit in
bits 16-31, so opting into the generic definition avoids duplicating the
macros and frees an arch-private TIF bit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221125502.6098=
80-1-mkchauras@gmail.com?part=3D1
