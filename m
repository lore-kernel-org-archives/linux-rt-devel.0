Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028773;
	b=GP5mQFev/Y/CxL+siNqbu7fBdnEGzinUJJkadnE8FbUWovPHBpP1cjT3WggtqYuxf4Oj
	 KMSUVx7qD1t8+YD8Yneb/Qa49TGeIArVQufz/fxQuZUnmPjyzN5D3OvFrXowm48piuYAK
	 Au4G8CGsCEo4vCAXNQZ8AQy9h4hlwPcXfFatLwEc7+Q41srMoRiGpz1KMJHYDjqTusWfv
	 4Aqc4x1Z4bOfRkZ9FPt7yFIsu5OseS3m3HRnX4louIDxCdHxmlJzUJr9x4jWk+RMzwYRi
	 ZUcudmdTDZVJHZHVGfW7tNOQCwNCmSdNwiqw0wUgCiW857wjJJgrzhC8PzOgxPnW+iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028773;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vKMHzWofisDOZks9r5J7Gwzr4qDbMZc5xpozHr7/CxI=;
	b=BlYacVM/Zx40G6DyGcb+wXHxdJMxgz7KpStzFiGFH0FkXk7IQVueOWFllc2Gw8TYcZXO
	 coJyjNHkFs2kVikqmWyhrw7NGLjV8Uq/fYBTDlgnmoLZL6qrWj3rFdZgfdc8xMeZEIHzw
	 UgXxWUVNqncxKWNdfXLatGoGe0tEAn50Hr4XngLw4T7dD6bnrPad3GT2eOC7CeF66Yn0J
	 4HB4zuwhW5I6JUX+dTL6IOoME/TBdCFVkQ1FYjQKHrjL9BITRXX5t0SqwpHLjPcSy5b20
	 E5uNf7pnQc31sJDlAcmLyMMYRNdSwxc4w1cwXMZU/FP5qgqYpiM44K3HBlq63VCLjqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RVtu50on;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45435606A31A;
	Wed, 23 Dec 2026 12:26:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RVtu50on
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B02031F000D9;
	Wed, 23 Dec 2026 12:26:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798028772;
	bh=vKMHzWofisDOZks9r5J7Gwzr4qDbMZc5xpozHr7/CxI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RVtu50oncepIjBOq/pN5IbOvf2ICI5gOtjwY2Fzupg0aIv88hYob+2QHbwMB4igBa
	 w2pqFkmJvo9vqbqvlZxJSf19+rcebl2qKEU2PZEpZO3AARROFD22rR4H6lI8v6ulOC
	 unFruBhVZEVdwQOW2svDFyzBdMCjJs8CoXaNORIiaZ/Jv7/iN1iE4NXBm9ZqdvYmVc
	 w0SuMa0KPXcyjFXF7pdUugOn3xPx61kyWQMx3fOlFnCaIHP7gyKqOl8rJBQHB05FbM
	 LKWhzIWbidhH9V13f6wUzS/pro4a4BiKJwq+yB9NBEjoxROmiPg0ByK0t9jYaNi0QP
	 Px5ujKZ9n1VCQ==
Message-ID: <sashiko-outbox-286083@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH V4 1/2] powerpc: Support for generic TIF bits
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TXVrZXNoIEt1bWFyIENoYXVyYXNpeWEgKElCTSk=?= <mkchauras@gmail.com>, linux-rt-devel@lists.linux.dev
Cc: linux-kernel@vger.kernel.org
In-Reply-To: <20261223120708.1426612-2-mkchauras@gmail.com>
References: <20261223120708.1426612-1-mkchauras@gmail.com>
 <20261223120708.1426612-2-mkchauras@gmail.com>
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
Date: Wed, 23 Dec 2026 12:26:12 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] powerpc/kvm: missing hrtimer_rearm_deferred() in
  kvmppc_restart_interrupt()
- [Medium] powerpc: select HAVE_GENERIC_TIF_BITS before
  timer_interrupt() fix
- [Low] powerpc: undefined TIF_SYSCALL_AUDIT and TIF_SYSCALL_TRACEPOINT
  macros
--

commit 447248b63151764551b35b3fd5be8cad88c871f1
Author: Mukesh Kumar Chaurasiya (IBM) <mkchauras@gmail.com>

powerpc: Support for generic TIF bits

This commit selects HAVE_GENERIC_TIF_BITS on powerpc and switches
arch/powerpc/include/asm/thread_info.h to include
<asm-generic/thread_info_tif.h>, renumbering powerpc-specific TIF bits to
start at 16.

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

[Severity: Medium]
Can enabling HAVE_GENERIC_TIF_BITS leave host hrtimers unrearmed when
32-bit BookE KVM re-enters a guest after kvmppc_restart_interrupt()?

Selecting HAVE_GENERIC_TIF_BITS enables CONFIG_HRTIMER_REARM_DEFERRED.  In
kvmppc_handle_exit(), kvmppc_restart_interrupt() runs with MSR_EE clear and
populates synthetic pt_regs via kvmppc_fill_pt_regs() before calling
do_IRQ() or doorbell_exception().  When a tick broadcast IPI invokes
hrtimer_interrupt() without raising a softirq, hrtimer_interrupt_rearm()
sets TIF_HRTIMER_REARM without programming the clockevent hardware.

On CONFIG_PPC32, regs_irqs_disabled(&regs) is true for those synthetic
regs, so irqentry_exit_to_kernel_mode_after_preempt() skips
irqentry_hrtimer_rearm_deferred().  kvmppc_prepare_to_enter() then checks
XFER_TO_GUEST_MODE_WORK, which does not include _TIF_HRTIMER_REARM, and
re-enters the guest with the host hrtimer unrearmed until an unrelated host
interrupt or reschedule occurs.

Calling hrtimer_rearm_deferred() after dispatching the interrupt in
kvmppc_restart_interrupt(), similar to commit 5fcc48d52187 ("x86/kvm/vmx:
Fix VMX vs hrtimer_rearm_deferred()"), would avoid this.

[Severity: Medium]
Does selecting HAVE_GENERIC_TIF_BITS here break bisectability by enabling
CONFIG_HRTIMER_REARM_DEFERRED before timer_interrupt() keeps SPRN_DEC
positive?

At this commit, timer_interrupt() in arch/powerpc/kernel/time.c only resets
SPRN_DEC to a positive value when should_hard_irq_enable(regs) is true,
which is false unconditionally on CONFIG_PPC32 and by default on
CONFIG_PPC_BOOK3S_64 when perf counters are inactive.  When a softirq-free
rescheduling timer interrupt such as hrtick() defers hrtimer rearming,
SPRN_DEC stays negative on Book3S and MPC8xx CPUs.

As soon as __exit_to_user_mode_loop() calls local_irq_enable(), MSR_EE=3D1
with a negative SPRN_DEC immediately triggers a spurious nested decrementer
trap, doubling timer interrupts and under CONFIG_PREEMPTION preempting the
task before rseq_grant_slice_extension() runs.

This is fixed later in the series by commit "powerpc/time: Keep decrementer
positive across deferred hrtimer rearm"; ordering that patch before this
one (or folding it in) would keep the series bisectable.

> diff --git a/arch/powerpc/include/asm/thread_info.h b/arch/powerpc/includ=
e/asm/thread_info.h
> index 8ea422efcff34..c0cfee6633110 100644
> --- a/arch/powerpc/include/asm/thread_info.h
> +++ b/arch/powerpc/include/asm/thread_info.h

[ ... ]

>  /* as above, but as bit values */
> -#define _TIF_SIGPENDING		(1<<TIF_SIGPENDING)
> -#define _TIF_NEED_RESCHED	(1<<TIF_NEED_RESCHED)
> -#define _TIF_NEED_RESCHED_LAZY	(1<<TIF_NEED_RESCHED_LAZY)
> -#define _TIF_NOTIFY_SIGNAL	(1<<TIF_NOTIFY_SIGNAL)
> -#define _TIF_POLLING_NRFLAG	(1<<TIF_POLLING_NRFLAG)
>  #define _TIF_32BIT		(1<<TIF_32BIT)
>  #define _TIF_RESTORE_TM		(1<<TIF_RESTORE_TM)
> -#define _TIF_PATCH_PENDING	(1<<TIF_PATCH_PENDING)
> +#define _TIF_SYSCALL_AUDIT	(1<<TIF_SYSCALL_AUDIT)
>  #define _TIF_SINGLESTEP		(1<<TIF_SINGLESTEP)
>  #define _TIF_RESTOREALL		(1<<TIF_RESTOREALL)
>  #define _TIF_NOERROR		(1<<TIF_NOERROR)
> -#define _TIF_NOTIFY_RESUME	(1<<TIF_NOTIFY_RESUME)
> -#define _TIF_UPROBE		(1<<TIF_UPROBE)
> +#define _TIF_SYSCALL_TRACEPOINT	(1<<TIF_SYSCALL_TRACEPOINT)
>  #define _TIF_EMULATE_STACK_STORE	(1<<TIF_EMULATE_STACK_STORE)

[Severity: Low]
Are _TIF_SYSCALL_AUDIT and _TIF_SYSCALL_TRACEPOINT rebase leftovers?
Neither TIF_SYSCALL_AUDIT nor TIF_SYSCALL_TRACEPOINT is defined in
include/asm-generic/thread_info_tif.h or arch/powerpc (GENERIC_ENTRY uses
SYSCALL_WORK_SYSCALL_AUDIT and SYSCALL_WORK_SYSCALL_TRACEPOINT instead), so
expanding either macro would fail to compile.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223120708.1426=
612-1-mkchauras@gmail.com?part=3D1
