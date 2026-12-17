Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797478129;
	b=Mv0AG8f8DvGr6K7An6tA4G/wwIUbBzvZTE/NqgJyALVUuo+bCH+xotjFSJZKT9YkQyqV
	 +4/t7egvjaFsSzFtxgvHBm61fShvOxYm2/FkH9wraZUqTLTnyHHTZFcZjNgs/f1LWQ+yn
	 9JLf+2QVgcrpDlH+w8keSQKmzG65/GHHx8oL/4vc2eTw34nMENHWe8/nbBgJVIUi0wSSA
	 aWAsh4A6xyNgv3xDPJpuPYPZIypNYh3IXy/Y76Zq1k1cakQ0ZqYPODYcD4GLdhCUCoh5S
	 XC7NXYfx7HmXztDKfkvUOS8DA5IUE6B/OQf7zmzbIlNs6KZNzjAjdJStfJxHeq+t8fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797478129;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=jQnQIswc9tNDcTTqp+yTy94Prv50jrQQbYVG8ctewsc=;
	b=lljz5sPo37b31mJ90sgANjVdhctclRNS4VZpcxZx2CSfPbQSBE2I9ltIoq4iwB7ChoKP
	 9wugafkOFU7OrawZfzPmtw2qqz4FvoTQhPFP/TqrjJjFfyj8tFdzFnsTFyhVSz8Xog0wh
	 TbuxaQrwrEg7569ZzXCNLwANM5ZYVRaQTH1OunKqMN8Tem4V7kHNBmh5RdyKlcfoWs8Gj
	 ValD2T6u3e/lADKyJMNYhCCls3r3l/5UOK5Fv0zPBQW6+ks0SWrl3/Qoyjfv/u9TEPqrZ
	 /UygwuKV4JK23WKuDxgPrgqadTpF/OxGlywaAO+4GrR1+wZYJXX6iFgiEMFJthspy2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dylanbhatch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OBXt2msx;
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A0DD606A688
	for <linux-rt-devel@lists.linux.dev>; Thu, 17 Dec 2026 03:28:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A0DD606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dylanbhatch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OBXt2msx
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b456fee3b2so292428a91.1
        for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 19:28:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797478128; x=1798082928; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jQnQIswc9tNDcTTqp+yTy94Prv50jrQQbYVG8ctewsc=;
        b=OBXt2msxBVE23I8FFBGlGbOPKO15JFUbwTd9e+j+y+Y0obgcIj8vriwFImTfLJHtxu
         98fW5d4IIcYWEg8zu5oYDN2ZelaT9sIfBKjKWx5xvZZGillyPbpd5BL+N8p0NL593t3f
         uWaXJIXijn/RGyTiTUfi8wSxmipzjdU3B26/pTSLdb3xgksFg29Wcgp6RXjh4ZYWK7ZL
         zpylmGrInHfEHeJ50GjJLEvkNafBXQdyaWSxFw5UgmpquE2/vJ7+xSJWK4kTaRNDv982
         tWUr/+/1jMZrC4WqvQnKOxEI8a+YkTyzCKmrI7Zjfd1A/lPbbeRkqrkhlljDzbcBWfEk
         nsAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797478128; x=1798082928;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jQnQIswc9tNDcTTqp+yTy94Prv50jrQQbYVG8ctewsc=;
        b=MrVwHeKeBuISJtG/HuZf1emiTwCtGzh8nU/lxfjr4yTWFBPPu79MHzuX2AiFmcR0m6
         uy/wapy5xczJl/J77cCxDbTozpoAg2pYFw4yjnOELATCK/wWS7FzD5Pa1Wrtrdua+ISv
         gfJ0vp/hxU6EkWJ5XXRSs0zrMvxR9G21kALgRTuwgwK3LLxw1o2z0+8HEhlMtSLTBaIa
         UpuEklPY84hHSztC/gSEiF9UxGGMWltei7gQc6hpNedbcuPPS255sz2PMA6nsqGq6RTq
         +UIFm7JRW1irXlPzYSwcFvimGMDphSXKQZo1jp4Fa15E+iw05Ireu5UJaQO8U+SonumE
         Tl3Q==
X-Forwarded-Encrypted: i=1; AL+hErEsteTkxUWgkone0mha8xmwLmzk3MncpZ5HuS4sA1sReBEgDDHL0jSjE4gsprddKDAtHd4vAMftvC1BSp7cmg==@lists.linux.dev
X-Gm-Message-State: AB4q+uFfGuXDDWbT0CUImNEMCrYntD0+XoCV6kSTtJUgmOGTanqlMyYg
	E+aX97ezjCB8P+HqEALgxjRy1s8INXPMJ4Gh+JDTmgNPIpajzArbHsYG67l+0Xl4hZviyUT3/rk
	1/k7Seym3Pu+etMXyoSXV66uxqw==
X-Received: from pjbds3.prod.google.com ([2002:a17:90b:8c3:b0:3b4:f94e:f40b])
 (user=dylanbhatch job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:224e:b0:3b8:4e7c:ad79 with SMTP id 98e67ed59e1d1-3b96ff98010mr304675a91.37.1797478127479;
 Wed, 16 Dec 2026 19:28:47 -0800 (PST)
Date: Thu, 17 Dec 2026 03:28:32 +0000
In-Reply-To: <20261217032833.1541166-1-dylanbhatch@google.com>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261217032833.1541166-1-dylanbhatch@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217032833.1541166-5-dylanbhatch@google.com>
Subject: [PATCH v3 4/5] freezer, livepatch: Try livepatch switch in freezer
 entry points
From: Dylan Hatch <dylanbhatch@google.com>
To: Josh Poimboeuf <jpoimboe@kernel.org>, Miroslav Benes <mbenes@suse.cz>, Petr Mladek <pmladek@suse.com>, 
	Joe Lawrence <joe.lawrence@redhat.com>, Song Liu <song@kernel.org>, 
	Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Shuah Khan <shuah@kernel.org>, "Rafael J . Wysocki" <rafael@kernel.org>
Cc: Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Thomas Gleixner <tglx@kernel.org>, 
	Clark Williams <clrkwllms@kernel.org>, Pavel Machek <pavel@kernel.org>, Len Brown <lenb@kernel.org>, 
	Jiri Kosina <jikos@kernel.org>, Ian Rogers <irogers@google.com>, live-patching@vger.kernel.org, 
	linux-pm@vger.kernel.org, linux-rt-devel@lists.linux.dev, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Dylan Hatch <dylanbhatch@google.com>
Content-Type: text/plain; charset="UTF-8"

Freezable kthreads and tasks checking for freezing call try_to_freeze()
or kthread_freezable_should_stop() at voluntary, well-defined points in
their loops. When no freeze is in progress, these helpers return without
entering __schedule(), missing a clean opportunity to transition the
task for a pending livepatch.

Add klp_try_to_freeze() and invoke it from try_to_freeze() and
kthread_freezable_should_stop(). Because these sites run in normal
process context without an in-kernel interrupt pt_regs frame on the
stack, they complement klp_sched_try_switch() by allowing freezable
kthreads and kthread workers to switch reliably even on architectures or
configurations where arch_stack_walk_reliable() rejects in-kernel
exception frames.

Keep the fast path gated inline on klp_sched_try_switch_key and
TIF_PATCH_PENDING, and disable preemption out-of-line in
__klp_try_to_freeze() (re-checking klp_sched_try_switch_key under
preempt disable so a task preempted past the inline gate cannot enter
__klp_sched_try_switch() before klp_resched_enable() in a subsequent
transition). Because try_to_freeze() is an inline helper called from
loadable modules, export both klp_sched_try_switch_key and
__klp_try_to_freeze with EXPORT_SYMBOL().

Suggested-by: Peter Zijlstra <peterz@infradead.org>
Signed-off-by: Dylan Hatch <dylanbhatch@google.com>
---
 include/linux/freezer.h         |  8 +++++++-
 include/linux/livepatch_sched.h | 10 ++++++++++
 kernel/kthread.c                |  3 +++
 kernel/livepatch/transition.c   | 25 ++++++++++++++++++++-----
 4 files changed, 40 insertions(+), 6 deletions(-)

diff --git a/include/linux/freezer.h b/include/linux/freezer.h
index 0a8c6c4d1a829..479e35b4f2cf6 100644
--- a/include/linux/freezer.h
+++ b/include/linux/freezer.h
@@ -9,6 +9,7 @@
 #include <linux/wait.h>
 #include <linux/atomic.h>
 #include <linux/jump_label.h>
+#include <linux/livepatch_sched.h>
 
 #ifdef CONFIG_FREEZER
 DECLARE_STATIC_KEY_FALSE(freezer_active);
@@ -56,6 +57,7 @@ extern void thaw_process(struct task_struct *p);
 static inline bool try_to_freeze(void)
 {
 	might_sleep();
+	klp_try_to_freeze();
 	if (likely(!freezing(current)))
 		return false;
 	if (!(current->flags & PF_NOFREEZE))
@@ -87,7 +89,11 @@ static inline void thaw_processes(void) {}
 static inline void thaw_kernel_threads(void) {}
 static inline void thaw_process(struct task_struct *p) {}
 
-static inline bool try_to_freeze(void) { return false; }
+static inline bool try_to_freeze(void)
+{
+	klp_try_to_freeze();
+	return false;
+}
 
 static inline void set_freezable(void) {}
 
diff --git a/include/linux/livepatch_sched.h b/include/linux/livepatch_sched.h
index 2ab45b090e3f0..e4e63c898311a 100644
--- a/include/linux/livepatch_sched.h
+++ b/include/linux/livepatch_sched.h
@@ -8,6 +8,7 @@
 #ifdef CONFIG_LIVEPATCH
 
 void __klp_sched_try_switch(void);
+void __klp_try_to_freeze(void);
 
 DECLARE_STATIC_KEY_FALSE(klp_sched_try_switch_key);
 
@@ -20,9 +21,18 @@ static __always_inline void klp_sched_try_switch(struct task_struct *curr,
 		__klp_sched_try_switch();
 }
 
+/* Try a livepatch transition at voluntary freezer entry points. */
+static __always_inline void klp_try_to_freeze(void)
+{
+	if (static_branch_unlikely(&klp_sched_try_switch_key) &&
+	    unlikely(test_thread_flag(TIF_PATCH_PENDING)))
+		__klp_try_to_freeze();
+}
+
 #else /* !CONFIG_LIVEPATCH */
 static inline void klp_sched_try_switch(struct task_struct *curr,
 					bool try_switch) {}
+static inline void klp_try_to_freeze(void) {}
 #endif /* CONFIG_LIVEPATCH */
 
 #endif /* _LINUX_LIVEPATCH_SCHED_H_ */
diff --git a/kernel/kthread.c b/kernel/kthread.c
index f8a7df2d2825f..642333be9631f 100644
--- a/kernel/kthread.c
+++ b/kernel/kthread.c
@@ -24,6 +24,7 @@
 #include <linux/mutex.h>
 #include <linux/slab.h>
 #include <linux/freezer.h>
+#include <linux/livepatch_sched.h>
 #include <linux/ptrace.h>
 #include <linux/uaccess.h>
 #include <linux/numa.h>
@@ -198,6 +199,8 @@ bool kthread_freezable_should_stop(bool *was_frozen)
 
 	might_sleep();
 
+	klp_try_to_freeze();
+
 	if (unlikely(freezing(current)))
 		frozen = __refrigerator(true);
 
diff --git a/kernel/livepatch/transition.c b/kernel/livepatch/transition.c
index 2616afe650a3c..e6a761915e1f4 100644
--- a/kernel/livepatch/transition.c
+++ b/kernel/livepatch/transition.c
@@ -8,6 +8,7 @@
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 
 #include <linux/cpu.h>
+#include <linux/export.h>
 #include <linux/stacktrace.h>
 #include <linux/static_call.h>
 #include "core.h"
@@ -29,10 +30,12 @@ static unsigned int klp_signals_cnt;
 
 /*
  * When a livepatch is in progress, enable klp stack checking in
- * schedule().  This helps CPU-bound kthreads get patched.
+ * schedule() and freezer entry points.  This helps CPU-bound kthreads
+ * get patched.
  */
 
 DEFINE_STATIC_KEY_FALSE(klp_sched_try_switch_key);
+EXPORT_SYMBOL(klp_sched_try_switch_key);
 
 static void klp_resched_enable(void)
 {
@@ -411,12 +414,11 @@ static bool klp_try_switch_task(struct task_struct *task)
 void __klp_sched_try_switch(void)
 {
 	/*
-	 * This function is called from __schedule() while a context switch is
-	 * about to happen. Preemption is already disabled and klp_mutex
-	 * can't be acquired.
+	 * This function is called from __schedule() and __klp_try_to_freeze()
+	 * with preemption disabled, where klp_mutex can't be acquired.
 	 * Disabled preemption is used to prevent racing with other callers of
 	 * klp_try_switch_task(). Thanks to task_call_func() they won't be
-	 * able to switch to this task while it's running.
+	 * able to switch this task while it's running.
 	 */
 	lockdep_assert_preemption_disabled();
 
@@ -444,6 +446,19 @@ void __klp_sched_try_switch(void)
 	klp_try_switch_task(current);
 }
 
+void __klp_try_to_freeze(void)
+{
+	guard(preempt)();
+	/*
+	 * Re-check after disabling preemption in case this task was preempted
+	 * past the inline static branch during a previous transition and
+	 * resumed before klp_resched_enable() in a subsequent one.
+	 */
+	if (static_branch_unlikely(&klp_sched_try_switch_key))
+		__klp_sched_try_switch();
+}
+EXPORT_SYMBOL(__klp_try_to_freeze);
+
 /*
  * Sends a fake signal to all non-kthread tasks with TIF_PATCH_PENDING set,
  * wakes up kthreads sleeping interruptibly, and forces still-running tasks
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

