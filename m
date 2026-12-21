Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797857714;
	b=Mov0PRRyhLyM4GFJzhcbeVeMsp4jK2VO3UNMjhJpz9+15W9TdfqeUyb6Gr/eyYJc215/
	 V34Qfw3eSM+6H0vnTwpTqJNRebGVlBBzTMQMMb4Z6dARe76Z0WbnnqK8rMHLQ92eNOEEs
	 nPhMrVRjmZGld/A8/DNFvnh0lH3CsAi77KxAK01dfaSUodhNJct3o5WAGWgJeORXZLanu
	 49MPWP1tcku4XZkLvb6TlopYbGeacf6EW3VQ9mOtSoRhxd+NH5Q7H/j+wC5GfC3X9O4wW
	 wHUHBncmQsdVxQq2h93dcnd90bkgNki8NZR+JyUJmp9siDwU3R+vFSAPvJ8rqkTF+PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797857714;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YRRv4tuss8m2Nx5h3gWBhh49zRC/zg5YmYrtnlF1Y8Q=;
	b=BMQbggsLp8EI6jVP7Wk8fFg7sbOEt9jdskV4ZNaN6unHgyE3pAdq89oMuTffVNcEL4xK
	 oW78E+uH29hONWs9/SaAFpjY5Q0QTg9+1Kwg9QwxT+GSyJzhGu3SsujOxL7wH2uOKeSwb
	 hCrPfgoHoU76Gmur5Q98m6LAhimBjEYwrfL2NGgVIYpA8y3GLM4a6m/Jfet0g3k0ksVK2
	 QMyjMqxMZTeVPhZHKQiD7UILSSJ4vwE5323PI3lWW7mKYT+tWBErSHIVHCpJxlWyrN+8X
	 Nlc7v3bb7FrOnAJermDe3SQ1knf8xHx3V38md97zkhZ1yUrxK92iIrj9QsKcr2uCgCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="wD6tE/VA";
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DDF0606A31A
	for <linux-rt-devel@lists.linux.dev>; Mon, 21 Dec 2026 12:55:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DDF0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wD6tE/VA
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-386bd881d39so8860938eec.1
        for <linux-rt-devel@lists.linux.dev>; Mon, 21 Dec 2026 04:55:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797857713; x=1798462513; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YRRv4tuss8m2Nx5h3gWBhh49zRC/zg5YmYrtnlF1Y8Q=;
        b=wD6tE/VAvlj86y9NB9pgw4fJVha378GDm892C/p4ChQiD3Qkzts1Fau5Ml9j6cl1eC
         FLh21vNsMmJLrw0pchSDEgA/Cfebi3nadoz/JL1K/dAMJulMY6Oj3x+SmxWRA5luigMG
         l4KkzvEZjs41YobZTEK+nAeEdykCtd5wlqGoeNdrcnhPsjdpMCVuxdEM2WbOryrSOmFz
         cq/CTGxb0ejqgjPRUlL/RMgmIxYfU0qInkNC7fqujZs6dIg4uR1c3mYHXWiPwiRqHEZL
         hGdj+fyriWbUaeG4Q/Qrb5Rs2Lgx0tUREdiOoYheqY/XIutYRjmQumDR4tn4kORwjdIz
         weyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797857713; x=1798462513;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YRRv4tuss8m2Nx5h3gWBhh49zRC/zg5YmYrtnlF1Y8Q=;
        b=h2nv+mgHVVxc1CWWzRpzJ1jhAuTaEllHriiQp/bn1zVT1Pvgf2qatZSBuTtJtalicC
         hLPMtbGBSeZ2TogXdS2eGtXYon6w+tOYJJMoojm884SyH9V6EERIb6Agcz6Aza7MzDVn
         PIONQB+8Of/s9+g8LzNmxT85wvTnJj8Dqpq4TdGHjxGhwlYl5lsbYd30RxLTmx0qMFR8
         JyyfWEQ2rPrNCp/3/C+eVDRt4v+HvJ4fncDptRpQ3RWrWlONuEfBIrn+3JIWOnuM8pki
         pc8kEIEPmAFMQiAwXkOYYY448vdiB7CjOdFcMHB3vNH8VHXNI00LMam4C1lnW1TOmFh3
         SdIw==
X-Forwarded-Encrypted: i=1; AL+hErEJgZVM7IjHg+5+bX4YTXReYvasqi52lp6IxCYLsqcJzUbxEvipmgk2q963/7tEWtlpnSGSmyE3XTKmcn6dtw==@lists.linux.dev
X-Gm-Message-State: AB4q+uEsKDWMkW+uAho2eHaPy1uoQGIRjonhTx0u5m5WiAlD++/uD6DZ
	ZpJOLlp7Mxlhtuyj2T2fsx+1nAuqBAlF1OV1HP6Ew0ZYWJ1mjYs3JFLk
X-Gm-Gg: AZFdTZek4SyPu/jWYmIINz5jnF1rI5mBK/xZNh1nPheMlAOQLzi7DymG/GE1W1sE9wF
	yfE2BB+YnebFVFDHwRDFY0rGA0uE6xscehFC/yHUK7i3w4ByuzoKIWdYKfEtATyVU+6GXQKiOQI
	0fN/9u0dnLmYGRvydyYTjucQTTA0NizaAsqSeaYwZaMEEVTMgFr3K8Pm3JM4KkuCwmMvKveyKJr
	lCPX15fnWuyDUE+19qb3RK+695PREiqOFVDgBD5N6EjIRLuzF8+UFfNyZA2EKeS0Y5RcNWsQ+bD
	4FK9cVzAcf9P6KApoQQNlVZU3da6HXNLhp3mL0Q9sFgTppEcg4xxk4BuMVNeFBQKeWLrlG569GE
	HNz+XznFXlsHZumJyPJqWLyN/Ter5l326IPuroIe6WhMb5BtSDbA0hKXo/+8HAG15idH82BA3FE
	tef1D0p8JPGKIShgM2DJLGzWbITtLcJBBgjzlA+GPvIWQXiPNAMNqYWn59dztDJwcBP9J/Dknvy
	O5ongz6kllXcK9FR5MYhlGILxUPX86OgBS1D9bNweUqloUDCwtUCYBdvQCsUbFeVAD/gI6A8qnV
	yFHc/wUoTWC6LARaiV4KxgFGG7QfebG9YAkbor+t5wlL8Ruy6Nd4hkMvtCvZcL3Dknyz3dqgW/A
	//039k6eHXOFPmE1Z1fUl8kQssD4X0BxyLmi9mbU5fEQ=
X-Received: by 2002:a05:7300:220b:b0:386:bb1a:bd09 with SMTP id 5a478bee46e88-38a9cf769fcmr10430089eec.12.1797857712802;
        Mon, 21 Dec 2026 04:55:12 -0800 (PST)
Received: from li-1a3e774c-28e4-11b2-a85c-acc9f2883e29.ibm.com ([49.207.201.152])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3c46ccsm24271304eec.28.2026.12.21.04.55.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 04:55:12 -0800 (PST)
From: "Mukesh Kumar Chaurasiya (IBM)" <mkchauras@gmail.com>
To: maddy@linux.ibm.com,
	mpe@ellerman.id.au,
	npiggin@gmail.com,
	chleroy@kernel.org,
	ritesh.list@gmail.com,
	sshegde@linux.ibm.com,
	bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	mkchauras@gmail.com,
	msuchanek@suse.de,
	atrajeev@linux.ibm.com,
	renzo@cs.unibo.it,
	agordeev@linux.ibm.com,
	bwiedemann@suse.de,
	mchauras@linux.ibm.com,
	linuxppc-dev@lists.ozlabs.org,
	linux-rt-devel@lists.linux.dev
Subject: [PATCH V3] powerpc: Support for generic TIF bits
Date: Mon, 21 Dec 2026 18:25:02 +0530
Message-ID: <20261221125502.609880-1-mkchauras@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

powerpc already uses GENERIC_ENTRY for the irq entry/exit path.  That
means the generic entry code handles all the arch-independent
thread_info flags (TIF_SIGPENDING, TIF_NOTIFY_RESUME, TIF_NOTIFY_SIGNAL,
TIF_NEED_RESCHED, TIF_NEED_RESCHED_LAZY, TIF_UPROBE, TIF_PATCH_PENDING,
TIF_MEMDIE, TIF_RSEQ, TIF_HRTIMER_REARM, TIF_USER_RETURN_NOTIFY) on
behalf of the arch.  The only remaining blocker was that powerpc defined
its own bit numbers for those flags, which conflicted with the layout
required by the common header include/asm-generic/thread_info_tif.h.

This patch selects HAVE_GENERIC_TIF_BITS and switches powerpc's
thread_info.h over to include <asm-generic/thread_info_tif.h> for the
arch-independent bits, using HAVE_TIF_NEED_RESCHED_LAZY to opt in to
the lazy-preemption flag.  The powerpc-private bits (TIF_RESTORE_TM,
TIF_SINGLESTEP, TIF_RESTOREALL, TIF_NOERROR, TIF_EMULATE_STACK_STORE,
TIF_ELF2ABI, TIF_POLLING_NRFLAG, TIF_32BIT, TIF_SYSCALL_RET) are
renumbered to start at bit 16, which is the reserved range for arch use.

Enabling HAVE_GENERIC_TIF_BITS unlocks the following features that were
previously unavailable on powerpc because their Kconfig dependencies
could not be satisfied:

  1. RSEQ_SLICE_EXTENSION (CONFIG_RSEQ_SLICE_EXTENSION)
     Allows userspace to register an RSEQ critical section and request
     a limited time-slice extension when the task is about to be
     preempted.  The kernel grants the extension (via the RSEQ shared
     data ABI) so the critical section can complete, avoiding the
     thundering-herd problem where many threads spin on the same
     lock/resource after a preemption.  This feature requires a
     dedicated TIF_RSEQ bit, which only exists when HAVE_GENERIC_TIF_BITS
     is set.  Depends on: RSEQ && HIGH_RES_TIMERS && GENERIC_ENTRY &&
     HAVE_GENERIC_TIF_BITS.

  2. HRTIMER_REARM_DEFERRED (CONFIG_HRTIMER_REARM_DEFERRED)
     Defers re-arming of the hrtimer interrupt to the return-to-user
     path, using the dedicated TIF_HRTIMER_REARM bit.  This avoids
     redundant hrtimer_interrupt() invocations within the same tick
     period and reduces latency jitter for high-resolution timer users
     (e.g., PREEMPT_RT workloads, audio, real-time tasks).  Depends on:
     GENERIC_ENTRY && HAVE_GENERIC_TIF_BITS && HIGH_RES_TIMERS &&
     SCHED_HRTICK.

  3. Dedicated TIF_RSEQ flag (fast-path RSEQ handling)
     Without HAVE_GENERIC_TIF_BITS, TIF_RSEQ falls back to aliasing
     TIF_NOTIFY_RESUME, forcing the generic entry slow-path to run on
     every return-to-user for all RSEQ-registered threads.  With the
     dedicated bit, the fast path can skip RSEQ work unless the flag
     is actually set, reducing overhead in the common case.

  4. TIF_USER_RETURN_NOTIFY
     The generic bit for the user-return-notifier subsystem
     (kernel/user-return-notifier.c).  Used by KVM on x86 to lazily
     restore guest MSRs; having the generic bit available means future
     powerpc KVM work can use the same infrastructure.

The arch-specific bits that do not exist in the generic header retain
their private numbering in the powerpc-reserved range (bits 16+), so
no existing powerpc functionality is affected.

Tested on powerpc (POWER11 pSeries CONFIG_RSEQ=y +
CONFIG_RSEQ_SLICE_EXTENSION=y + CONFIG_HRTIMER_REARM_DEFERRED=y):

  * tools/testing/selftests/rseq/ -- all tests pass (basic_test,
    param_test, basic_percpu_ops_test, syscall_errors_test,
    slice_test via run_timeslice_test.sh)
  * tools/testing/selftests/timers/hrtimer-rearm.sh -- deferred=1
    events observed; no new dmesg warnings
  * Boot and basic workload testing shows no regression

Signed-off-by: Mukesh Kumar Chaurasiya (IBM) <mkchauras@gmail.com>
---
This patch is applicabe on powerpc/next-test

Changelog:
V2 -> V3:
 - Rebased to latest powerpc/next-test
V2: https://lore.kernel.org/all/20261027074710.129819-1-mkchauras@gmail.com/

V1 -> V2:
 - Commit message updated
V1: https://lore.kernel.org/all/20261021144453.232372-2-mkchauras@gmail.com/

 arch/powerpc/Kconfig                   |  1 +
 arch/powerpc/include/asm/thread_info.h | 34 +++++++++-----------------
 2 files changed, 12 insertions(+), 23 deletions(-)

diff --git a/arch/powerpc/Kconfig b/arch/powerpc/Kconfig
index c3b6cd655606..46e4b8398aa4 100644
--- a/arch/powerpc/Kconfig
+++ b/arch/powerpc/Kconfig
@@ -255,6 +255,7 @@ config PPC
 	select HAVE_FUNCTION_GRAPH_TRACER
 	select HAVE_FUNCTION_TRACER		if !COMPILE_TEST && (PPC64 || (PPC32 && CC_IS_GCC))
 	select HAVE_GCC_PLUGINS
+	select HAVE_GENERIC_TIF_BITS
 	select HAVE_HARDLOCKUP_DETECTOR_ARCH	if PPC_BOOK3S_64 && SMP
 	select HAVE_HARDLOCKUP_DETECTOR_PERF	if PERF_EVENTS && HAVE_PERF_EVENTS_NMI
 	select HAVE_HW_BREAKPOINT		if PERF_EVENTS && (PPC_BOOK3S || PPC_8xx)
diff --git a/arch/powerpc/include/asm/thread_info.h b/arch/powerpc/include/asm/thread_info.h
index 8ea422efcff3..93e9e03a6454 100644
--- a/arch/powerpc/include/asm/thread_info.h
+++ b/arch/powerpc/include/asm/thread_info.h
@@ -93,43 +93,31 @@ void arch_setup_new_exec(void);
 
 #endif /* __ASSEMBLER__ */
 
+#define HAVE_TIF_NEED_RESCHED_LAZY
+
+#include <asm-generic/thread_info_tif.h>
 /*
  * thread information flag bit numbers
  */
-#define TIF_SIGPENDING		1	/* signal pending */
-#define TIF_NEED_RESCHED	2	/* rescheduling necessary */
-#define TIF_NOTIFY_SIGNAL	3	/* signal notifications exist */
-#define TIF_RESTORE_TM		5	/* need to restore TM FP/VEC/VSX */
-#define TIF_PATCH_PENDING	6	/* pending live patching update */
-#define TIF_SINGLESTEP		8	/* singlestepping active */
-#define TIF_NEED_RESCHED_LAZY	9       /* Scheduler driven lazy preemption */
-#define TIF_RESTOREALL		11	/* Restore all regs (implies NOERROR) */
-#define TIF_NOERROR		12	/* Force successful syscall return */
-#define TIF_NOTIFY_RESUME	13	/* callback before returning to user */
-#define TIF_UPROBE		14	/* breakpointed or single-stepping */
-#define TIF_EMULATE_STACK_STORE	16	/* Is an instruction emulation
+#define TIF_RESTORE_TM		16	/* need to restore TM FP/VEC/VSX */
+#define TIF_SINGLESTEP		17	/* singlestepping active */
+#define TIF_RESTOREALL		18	/* Restore all regs (implies NOERROR) */
+#define TIF_NOERROR		19	/* Force successful syscall return */
+#define TIF_EMULATE_STACK_STORE	20	/* Is an instruction emulation
 						for stack store? */
-#define TIF_MEMDIE		17	/* is terminating due to OOM killer */
 #if defined(CONFIG_PPC64)
-#define TIF_ELF2ABI		18	/* function descriptors must die! */
+#define TIF_ELF2ABI		21	/* function descriptors must die! */
 #endif
-#define TIF_POLLING_NRFLAG	19	/* true if poll_idle() is polling TIF_NEED_RESCHED */
-#define TIF_32BIT		20	/* 32 bit binary */
+#define TIF_POLLING_NRFLAG	22	/* true if poll_idle() is polling TIF_NEED_RESCHED */
+#define TIF_32BIT		23	/* 32 bit binary */
 
 /* as above, but as bit values */
-#define _TIF_SIGPENDING		(1<<TIF_SIGPENDING)
-#define _TIF_NEED_RESCHED	(1<<TIF_NEED_RESCHED)
-#define _TIF_NEED_RESCHED_LAZY	(1<<TIF_NEED_RESCHED_LAZY)
-#define _TIF_NOTIFY_SIGNAL	(1<<TIF_NOTIFY_SIGNAL)
 #define _TIF_POLLING_NRFLAG	(1<<TIF_POLLING_NRFLAG)
 #define _TIF_32BIT		(1<<TIF_32BIT)
 #define _TIF_RESTORE_TM		(1<<TIF_RESTORE_TM)
-#define _TIF_PATCH_PENDING	(1<<TIF_PATCH_PENDING)
 #define _TIF_SINGLESTEP		(1<<TIF_SINGLESTEP)
 #define _TIF_RESTOREALL		(1<<TIF_RESTOREALL)
 #define _TIF_NOERROR		(1<<TIF_NOERROR)
-#define _TIF_NOTIFY_RESUME	(1<<TIF_NOTIFY_RESUME)
-#define _TIF_UPROBE		(1<<TIF_UPROBE)
 #define _TIF_EMULATE_STACK_STORE	(1<<TIF_EMULATE_STACK_STORE)
 
 #define _TIF_USER_WORK_MASK	(_TIF_SIGPENDING | _TIF_NEED_RESCHED | \
-- 
2.56.1

