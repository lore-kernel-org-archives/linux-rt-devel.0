Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798027647;
	b=yDj4yVUlHKoIS1zB7jXEsZR5dU0NjMj/QR036JJzMThBJPGonTwtqMrnb1zTUOOpHArJ
	 IFUx6OBRQ3khQyzZk7it+pwWPU/u20cljWLgoGVk3v6tw+PPEqFBTADgjABSon5Z/EFC+
	 NfTNKwM7gpprWU8ZSWucjyWE9S8+IoueO7lb6DKnUfHTc7kHi2w9kezKz0wT52ZWPuxSH
	 BfxhantfFZRDRk0jLswie2HNceBRf+8+TtayLqtZhoMm5Q4YCfG/pczP964v8MPFDzPgD
	 NuOOnb420DyJFxI/56obc4o1qV4eC4+rRANXwCb+s0fxM27fNd1mkvL/y1nkOTdW+uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798027647;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vY1Zd9fWnTYSFW/ivHE24fBXyaVTx/zvm3jXqWN7V04=;
	b=zdiEC3og112n4ZrpOc9MgYwdKbHFVItww23Z8ty8VklvugHfYU2aAUHr2l2HM5bxq5bW
	 7p7YkqMPZqGhDlPhNksOUVQSIfDHl/pFg50CNpxZtBTkcLTK+zQWj73VAix1QYX0wSE0S
	 DetcG6oxKUN8z19VQmK1MyoQlxaCr5VKBYJumtVuuRQgUFjAdiEAaurVZhki6l3FkUCGC
	 i1FmgkgRPsC9PJLovNA87CrGoZuVDFcCEvwEApzVPCVZf2kSbLKuNHKoChIJmSMZRlzqG
	 Is6DAbqKkxtLVrvjKnGPucdejw0eWR7dVrMP2MwW8h5RdQE5c1b42wsQL50KUxRxFHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nfWCP3lE;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46140606A31F
	for <linux-rt-devel@lists.linux.dev>; Wed, 23 Dec 2026 12:07:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46140606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nfWCP3lE
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3bbce259cf9so936652a91.1
        for <linux-rt-devel@lists.linux.dev>; Wed, 23 Dec 2026 04:07:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798027646; x=1798632446; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vY1Zd9fWnTYSFW/ivHE24fBXyaVTx/zvm3jXqWN7V04=;
        b=nfWCP3lEa99YhRCYpn+KvqMslGQDUb5D3UkMC8eDhdAIOLR5/io3Z83fc5Oa/fWbAz
         iLDrYHLZKRKg6cyD6hlVil0SEDhtlLUJpa6nE4mFUuEBmy7YYe6y+N1YL/nQ3eWVTySf
         ruz7EgHjeje50gkDF14un4hQJ4NGtycmn+J8LR2pMF67ZuQRwU9NH96pFpFeTSMzPkJJ
         yYTH0f+0WdUjJ7zeHY/7BTm4v9r5L1ns3WGVGMQkQP0ASQoNlBHAut9pgjFLRwlos5xh
         JJBKIFlUJb/xDs9stWpL4JWVmT5vkYVfQG2vUEhfiF2z7hFqs45SDs+KT54FGh9NxAje
         kPBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798027646; x=1798632446;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=vY1Zd9fWnTYSFW/ivHE24fBXyaVTx/zvm3jXqWN7V04=;
        b=At6zm8uw4yd7swZRtPdXUoENunm4Rp0CBupL+bbeetRwUKZZK0aCMepEWXaCJa0nL0
         W8FYYjaSQp1PW3dpXr2cwCKj9XJisP62r2PlDTntoFzwZV/MCWuFtbfqY7nz17DMdUm6
         JPj4xc9xt14prnKFkx4XuxKIlOw5JJ5IM3b8cdzDt9b744WL/otTR3UctBBkatYbF6o2
         g+Rq+t+lepJii+WkCo6Vz0aOtUxPKzRdD0sTbIHJss/6BWk3gOZ8JDejpYvThPkBvUOv
         m6vy039IBydMEwuFPafvaYwc6854X3PDLJW7Hr+GSRCJouICe64d1Wd9VESUuqhR1Veh
         sSBQ==
X-Forwarded-Encrypted: i=1; AL+hErEBK6uRg6ND0WtrXaX5XS+RseAReT0O6bS/DTQmjvqrIbjYFteG3Ld+BE6fCYDEw7le6L0tu7cMVRilygwvkQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGgFv728CyBOswKJ8qylV77KHcWf6FqcuZzuxnJFjR38Jmfutom
	5ua9fMpZW2WxYYKWs0lsAhSeDTiNiatR97CXAnUJvNmqoNJRBHyYIg9AZ+qhlA==
X-Gm-Gg: AZFdTZcykQmZRXybeSrTpa5tT1rGZNcy8AhJr11cxtjO8tPRW2oknJpVrcfQKvBw8hm
	nEfrVKzNhnjl+1iECNc4pX8ToJrIys/toRTORR4LSxJlXMlGBiq/CcO8Ks1Lgju9iNR126W7XqS
	q7eksCAybcXZwQt3nVluUTKwD849cioLSIz5WNitxFwoSszKGQEMUTCtbVM/4Z0vUpkXEFooj5l
	dVctcfvqevfVWxFHI9/zwMXTSzQHcsl7aKU6aEbFDd3Oczrl9uPPV7Ui22pBovyZxZMXLt+OSH4
	F+YLVySgLQsnv/ndUk+UlM1VGbQNQ17PVDCzKUrwUOcl558GSWA0i4lUf+qTlJ5jGRAFMsdQg6U
	Jyuc3Cs88YXwhiKGbbJ2emnm0DOdEnU7pNIThPMxXh2twkTMBP1SD9HBgihWl8gA+wb0FyFVWHZ
	q5lPk7BfG1W7IJfBQooTT6iuKUvqQ+v0qtsnPWMsyGj/jrOx9IVzcsHbBUhgL4ASGNd1iomicnt
	0XSfwAtrVnaR1sIzYRxwjCdiSFaTmOuim/eqM0HP5ynOIKXDbF8qYz8AZPf+KJUbGsRuTtu1Am5
	4BKAlNT9CYN+KPsj/u5bCgrjkaz4WGMjLlTlmhjNQxNy6Ylc4QDMrqlzpjPFY5odWuKYu0a/w0Z
	i6+FY4HyF8rerN3rtMCt6uIsdzkA=
X-Received: by 2002:a17:90a:10c2:b0:3bb:f56f:e19 with SMTP id 98e67ed59e1d1-3bbf56f143amr334878a91.22.1798027646408;
        Wed, 23 Dec 2026 04:07:26 -0800 (PST)
Received: from li-1a3e774c-28e4-11b2-a85c-acc9f2883e29.ibm.com.com ([49.207.201.152])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb830e7970sm15982865a91.15.2026.12.23.04.07.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:07:25 -0800 (PST)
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
	yeoreum.yun@arm.com,
	renzo@cs.unibo.it,
	mchauras@linux.ibm.com,
	bwiedemann@suse.de,
	agordeev@linux.ibm.com,
	sayalip@linux.ibm.com,
	frederic@kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-rt-devel@lists.linux.dev
Subject: [PATCH V4 1/2] powerpc: Support for generic TIF bits
Date: Wed, 23 Dec 2026 17:37:07 +0530
Message-ID: <20261223120708.1426612-2-mkchauras@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223120708.1426612-1-mkchauras@gmail.com>
References: <20261223120708.1426612-1-mkchauras@gmail.com>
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
TIF_ELF2ABI, TIF_32BIT) are renumbered to start at bit 16, which is
the reserved range for arch use.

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
  * Boot and basic workload testing shows no regression

Signed-off-by: Mukesh Kumar Chaurasiya (IBM) <mkchauras@gmail.com>
---
 arch/powerpc/Kconfig                   |  1 +
 arch/powerpc/include/asm/thread_info.h | 37 +++++++++-----------------
 2 files changed, 14 insertions(+), 24 deletions(-)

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
index 8ea422efcff3..c0cfee663311 100644
--- a/arch/powerpc/include/asm/thread_info.h
+++ b/arch/powerpc/include/asm/thread_info.h
@@ -93,43 +93,32 @@ void arch_setup_new_exec(void);
 
 #endif /* __ASSEMBLER__ */
 
+#define HAVE_TIF_NEED_RESCHED_LAZY
+#define HAVE_TIF_POLLING_NRFLAG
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
+#define TIF_32BIT		22	/* 32 bit binary */
 
 /* as above, but as bit values */
-#define _TIF_SIGPENDING		(1<<TIF_SIGPENDING)
-#define _TIF_NEED_RESCHED	(1<<TIF_NEED_RESCHED)
-#define _TIF_NEED_RESCHED_LAZY	(1<<TIF_NEED_RESCHED_LAZY)
-#define _TIF_NOTIFY_SIGNAL	(1<<TIF_NOTIFY_SIGNAL)
-#define _TIF_POLLING_NRFLAG	(1<<TIF_POLLING_NRFLAG)
 #define _TIF_32BIT		(1<<TIF_32BIT)
 #define _TIF_RESTORE_TM		(1<<TIF_RESTORE_TM)
-#define _TIF_PATCH_PENDING	(1<<TIF_PATCH_PENDING)
+#define _TIF_SYSCALL_AUDIT	(1<<TIF_SYSCALL_AUDIT)
 #define _TIF_SINGLESTEP		(1<<TIF_SINGLESTEP)
 #define _TIF_RESTOREALL		(1<<TIF_RESTOREALL)
 #define _TIF_NOERROR		(1<<TIF_NOERROR)
-#define _TIF_NOTIFY_RESUME	(1<<TIF_NOTIFY_RESUME)
-#define _TIF_UPROBE		(1<<TIF_UPROBE)
+#define _TIF_SYSCALL_TRACEPOINT	(1<<TIF_SYSCALL_TRACEPOINT)
 #define _TIF_EMULATE_STACK_STORE	(1<<TIF_EMULATE_STACK_STORE)
 
 #define _TIF_USER_WORK_MASK	(_TIF_SIGPENDING | _TIF_NEED_RESCHED | \
-- 
2.56.1

