Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796106462;
	b=rrM7j7QVHbLzgquUA24oIDXuTbrmdXBINZfQxBRz4n8vwdbbezj8QnlfNELUs3PM2KiY
	 CPx5xBWFH8FUmI02z2rYXKJSpmDpng0KrsMpSbwEtZlWJuvqlB+938ylp3FUamwMlpFxr
	 13TJ0Yd20J0S9tWSeXUQmOybGb88OmA6eqwhxqbRbHLiqIeiaipNqHzA94418wpqgWWkh
	 0a1OYAOaIRCNx158Fby39hv8f/J2LwmvcpOchx29IJLrTg4nc63UfP8lLpvVZ41xcwbPM
	 nhjRaD5h5s3C7p9U7XyW/RJGDSwme7CtfZG1eTvVwz553nu2UYWwYii2V2aVK5098Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796106462;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=gzmCaNVoeTXCAqpVLf9rlElBs0SofwMQlQ4J4h97QME=;
	b=aIwqohheBC//KMbsXnJq1L4YQuwY5LHCT/WEkLDUJ06uRKX5exc+8dj1LraoJI0VYf+j
	 WUm6RFY6SYLjEB8Vo4vgGhHeZ6EoDjA51AyxKDRD+GFI8rT5wIrxPQPL1qiQAGrhxunUP
	 CgXx7y6o8XTLHQs0eKeEmttLpKRmpsmbZm8OSPPw+GPdw9s4CYe8qR2XewhYZaG20P+wv
	 fjqU3uTzwX9yT1tnHY7BpC5jKFvDRnN2HfPp0MbGkOP7vHZV/yFogPFzloFuhQqYkSuCJ
	 uvjWYBWSpfRQKTyvhsoBgNTJV9ocOmEtEBxHm8VufCZ5TP6NIlNPD39sV6Yp6YolXgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MpSi3w+4;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5BE4606A332
	for <linux-rt-devel@lists.linux.dev>; Tue,  1 Dec 2026 06:27:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5BE4606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MpSi3w+4
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386a65fca25so10958480eec.0
        for <linux-rt-devel@lists.linux.dev>; Mon, 30 Nov 2026 22:27:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796106461; x=1796711261; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gzmCaNVoeTXCAqpVLf9rlElBs0SofwMQlQ4J4h97QME=;
        b=MpSi3w+4agpQ41YWp0PilTJNXCGE4XWsHfjUZXSt8l8kncLy90spZqFusK7VJW/YZc
         iLnWHugwFHhS1FspvU4ErWKB+D3zSnnn8U/qWmLVT3H+u0Mai1GCe+3m3S+DDm+4okT9
         XVoLxi7E8aFg6sUYwaT2T0tjxuHb0K63noiOuqFmKYzCchp37upWMgBpvpA+ofQRw40P
         haNPCUhmpbihizNqvSVMiaS/SpZ7k/tYNyV5dvlndwCZvDDq85sr8UA1v3dTCPux/oAo
         izCiaRh8uysZmH5EutIf1Cn/RADhbolNOshTPkkS3HJkdd31n+uMcV+Wy8d3K1zNo+T0
         KVfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796106461; x=1796711261;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gzmCaNVoeTXCAqpVLf9rlElBs0SofwMQlQ4J4h97QME=;
        b=fkJz/3PoEugTOH97hLGH8YK8hsRxNpBfl9nhfAR5sW6a0kxaPxdVIKth/pepeI2/7D
         yjWj7JssE9DKSFvYCXHyfN6ODsR7jbzm6JG/mt3a40u2H40liBSgJiyBArwjVU5BKTa2
         hdqXOM9jmLZ9xiy8eEaXBSX5eoykWPTssOfsHbcRd/dCkcV8oZKL+NjfLnBTNVJ6FZkU
         tfdRkbC53W1rmHOaiBO8pHFOZOavjJEbfYWzgB3SyAnUKxH+bg17VZn0CBALF3ISfh4V
         EqE484sNaZdC7ky/HrI/ae4ViCoYxS6N4fHwio3GoTfg2HcWI0b1XW5hPAUnHvRMcBnW
         DSMw==
X-Forwarded-Encrypted: i=1; AL+hErFlwpvwqS37nlFJ/Ray8fZPsATRS0cf/O9bs6rWndjEpgEhWHZ6LEAghQIYeAXDvuTyYEWSARN9icr+7T/boQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z+6mprTLIrhMt6BQL58YD1IbfG+W84Mi6KwItGg2JBkZEWXY38y
	CwrKF5FzLTXF70biEQXSuy+BRfTOnwZjUrQ8TP8q5O2vrWkPO71gOVDvX0dyXWQGb2jer4kW2Nj
	MdW4u0ZpSaTDsVEn0JQ==
X-Received: from dycui22.prod.google.com ([2002:a05:693c:6016:b0:386:9ad3:91d])
 (user=penghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7301:619a:10b0:387:1743:6bb7 with SMTP id 5a478bee46e88-387174371d0mr3190152eec.41.1796106460708;
 Mon, 30 Nov 2026 22:27:40 -0800 (PST)
Date: Mon, 30 Nov 2026 22:27:28 -0800
In-Reply-To: <20261201062738.1047159-1-penghuang@google.com>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261201062738.1047159-1-penghuang@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261201062738.1047159-2-penghuang@google.com>
Subject: [RFC PATCH v2 1/6] locking/rwsem: Track held rwsems per task
From: Peng Huang <penghuang@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Will Deacon <will@kernel.org>, Boqun Feng <boqun@kernel.org>, Juri Lelli <juri.lelli@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>
Cc: Waiman Long <longman@redhat.com>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	John Stultz <jstultz@google.com>, Suren Baghdasaryan <surenb@google.com>, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, Peng Huang <penghuang@google.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, linux-doc@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

An rw_semaphore does not track its readers: sem->owner keeps at most
the last reader as a hint, because tracking all readers in the lock
was considered too expensive.  Nothing can find the tasks holding an
rwsem for read.

Track the other way round: record up to RWSEM_SCHED_BOOST_SLOTS (4)
held rwsems per task in struct rwsem_sched_boost so later patches can
boost preempted holders.

Only current writes held[] and nr_held, adding no atomics to the
fastpath.  Trylocks skip IRQ and irqs_disabled() callers (e.g. BPF
helpers that defer unlock to irq_work).  A blocking reader takes a
slot before queueing, because rwsem_mark_wake() grants the lock before
the reader runs; an interrupted wait drops it under wait_lock.  Slots
are cleared before sem->count is released, so they never outlive their
lock.

down_read_non_owner() drops its slot immediately, and callers handing
a held rwsem to another task must call rwsem_boost_untrack() first.
A v7.4-rc5 audit found one plain rwsem released cross-task (btrfs
io_uring encoded reads, handled next); all *_non_owner() releases
already pair with untracked acquisitions.

Add CONFIG_RWSEM_SCHED_BOOST (default n) and rwsem_sched_boost=.

Signed-off-by: Peng Huang <penghuang@google.com>
---
 .../admin-guide/kernel-parameters.txt         |   5 +
 include/linux/rwsem.h                         |  14 ++
 include/linux/sched.h                         |  25 +++
 kernel/Kconfig.locks                          |  15 ++
 kernel/locking/rwsem.c                        | 179 ++++++++++++++++--
 5 files changed, 222 insertions(+), 16 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 176648941aec..2c5207dd9c53 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -6778,6 +6778,11 @@ Kernel parameters
 
 	rw		[KNL] Mount root device read-write on boot
 
+	rwsem_sched_boost=
+			[KNL] Enable or disable rwsem scheduler priority
+			boosting when CONFIG_RWSEM_SCHED_BOOST=y.
+			Defaults to 1 (enabled). Format: <bool>
+
 	S		[KNL] Run init in single mode
 
 	s390_iommu=	[HW,S390]
diff --git a/include/linux/rwsem.h b/include/linux/rwsem.h
index 6a1a7bae5f81..2df33131bb5f 100644
--- a/include/linux/rwsem.h
+++ b/include/linux/rwsem.h
@@ -327,8 +327,22 @@ extern void up_read_non_owner(struct rw_semaphore *sem) __releases_shared(sem);
 # define down_write_nest_lock(sem, nest_lock)	down_write(sem)
 # define down_write_nested(sem, subclass)	down_write(sem)
 # define down_write_killable_nested(sem, subclass)	down_write_killable(sem)
+#ifdef CONFIG_RWSEM_SCHED_BOOST
+void down_read_non_owner(struct rw_semaphore *sem) __acquires_shared(sem);
+void up_read_non_owner(struct rw_semaphore *sem) __releases_shared(sem);
+#else
 # define down_read_non_owner(sem)		down_read(sem)
 # define up_read_non_owner(sem)			up_read(sem)
 #endif
+#endif
+
+#ifdef CONFIG_RWSEM_SCHED_BOOST
+void rwsem_boost_untrack(struct rw_semaphore *sem);
+bool rwsem_boost_set(bool enable);
+#else
+static inline void rwsem_boost_untrack(struct rw_semaphore *sem)
+{
+}
+#endif
 
 #endif /* _LINUX_RWSEM_H */
diff --git a/include/linux/sched.h b/include/linux/sched.h
index 7cd8df8f463c..a98be7c4537d 100644
--- a/include/linux/sched.h
+++ b/include/linux/sched.h
@@ -78,6 +78,7 @@ struct rcu_node;
 struct reclaim_state;
 struct root_domain;
 struct rq;
+struct rw_semaphore;
 struct sched_attr;
 struct sched_dl_entity;
 struct seq_file;
@@ -833,6 +834,26 @@ struct task_ipi_mask {
 struct task_ipi_mask { };
 #endif
 
+#ifdef CONFIG_RWSEM_SCHED_BOOST
+#define RWSEM_SCHED_BOOST_SLOTS		4
+
+/**
+ * struct rwsem_sched_boost - per-task rw_semaphore boost state
+ * @nr_held:	number of non-NULL entries in @held
+ * @held:	rw_semaphores held, one slot per tracked acquisition
+ *
+ * Only the task itself writes @nr_held and @held, so the lock
+ * fastpaths need no atomics.  A slot is filled before the rwsem can
+ * be granted (a blocking reader fills it before it queues) and cleared
+ * before the rwsem is released or the wait is abandoned, so a
+ * non-NULL slot always names an rwsem the task holds or waits for.
+ */
+struct rwsem_sched_boost {
+	u8				nr_held;
+	struct rw_semaphore		*held[RWSEM_SCHED_BOOST_SLOTS];
+};
+#endif
+
 struct task_struct {
 #ifdef CONFIG_THREAD_INFO_IN_TASK
 	/*
@@ -927,6 +948,10 @@ struct task_struct {
 	struct uclamp_se		uclamp[UCLAMP_CNT];
 #endif
 
+#ifdef CONFIG_RWSEM_SCHED_BOOST
+	struct rwsem_sched_boost	rwsem_boost;
+#endif
+
 	struct sched_statistics         stats;
 
 #ifdef CONFIG_PREEMPT_NOTIFIERS
diff --git a/kernel/Kconfig.locks b/kernel/Kconfig.locks
index 1c6423aafcd4..8e67fe0b6f8d 100644
--- a/kernel/Kconfig.locks
+++ b/kernel/Kconfig.locks
@@ -279,3 +279,18 @@ config ARCH_HAS_MMIOWB
 config MMIOWB
 	def_bool y if ARCH_HAS_MMIOWB
 	depends on SMP
+
+config RWSEM_SCHED_BOOST
+	bool "Scheduler priority boost for contended rw_semaphores"
+	depends on !PREEMPT_RT
+	help
+	  Track held rw_semaphores per task and temporarily raise the load
+	  weight of fair holders that block higher-priority waiters, to
+	  mitigate reader and writer priority inversion.
+
+	  Every rwsem lock and unlock records or clears a per-task slot
+	  (no atomic operations), task_struct grows by 56 bytes and each
+	  runqueue by 16.  Boot with rwsem_sched_boost=0 to turn the
+	  tracking off.
+
+	  If unsure, say N.
diff --git a/kernel/locking/rwsem.c b/kernel/locking/rwsem.c
index b9c180ac1eee..798a8db7636c 100644
--- a/kernel/locking/rwsem.c
+++ b/kernel/locking/rwsem.c
@@ -28,8 +28,131 @@
 #include <linux/rwsem.h>
 #include <linux/atomic.h>
 #include <linux/hung_task.h>
+#include <linux/jump_label.h>
 #include <trace/events/lock.h>
 
+#ifdef CONFIG_RWSEM_SCHED_BOOST
+static DEFINE_STATIC_KEY_TRUE(rwsem_boost_key);
+
+/**
+ * rwsem_boost_set - Enable or disable rwsem holder boosting
+ * @enable: track held rwsems and publish waiter priorities if true
+ *
+ * Return: the previous state.
+ */
+bool rwsem_boost_set(bool enable)
+{
+	bool was_enabled = static_key_enabled(&rwsem_boost_key);
+
+	if (enable)
+		static_branch_enable(&rwsem_boost_key);
+	else
+		static_branch_disable(&rwsem_boost_key);
+	return was_enabled;
+}
+
+static int __init rwsem_boost_cmdline(char *str)
+{
+	bool enable;
+
+	if (kstrtobool(str, &enable) != 0)
+		return 0;
+	rwsem_boost_set(enable);
+	return 1;
+}
+__setup("rwsem_sched_boost=", rwsem_boost_cmdline);
+
+/*
+ * Record @sem in a free held[] slot so the scheduler can find the
+ * holders of a contended rwsem.  Blocking acquisitions call this
+ * directly: might_sleep() guarantees task context.
+ */
+static inline void rwsem_boost_track(struct rw_semaphore *sem)
+{
+	struct rwsem_sched_boost *b = &current->rwsem_boost;
+	int i;
+
+	if (!static_branch_likely(&rwsem_boost_key))
+		return;
+
+	/* rwsems do not recurse; a recursive trylock takes a slot. */
+	for (i = 0; i < RWSEM_SCHED_BOOST_SLOTS; i++) {
+		if (!b->held[i]) {
+			WRITE_ONCE(b->held[i], sem);
+			WRITE_ONCE(b->nr_held, b->nr_held + 1);
+			return;
+		}
+	}
+}
+
+/*
+ * Trylocks can run in IRQ context or with IRQs disabled, e.g. BPF
+ * helpers that defer the unlock to irq_work and release the lock
+ * with up_read_non_owner().  Leave those untracked.
+ */
+static inline void rwsem_boost_track_trylock(struct rw_semaphore *sem)
+{
+	if (unlikely(!in_task()))
+		return;
+	if (unlikely(irqs_disabled()))
+		return;
+	rwsem_boost_track(sem);
+}
+
+/*
+ * Clear @sem from held[] before sem->count is released, so that once
+ * another task can acquire or free @sem, scheduler inspection no
+ * longer finds it.  Unlike tracking, ignore rwsem_boost_key and
+ * irqs_disabled() so no slot outlives its lock; an acquire that was
+ * not tracked can only end tracking early (losing boost).
+ */
+static inline void __rwsem_boost_untrack(struct rw_semaphore *sem)
+{
+	struct rwsem_sched_boost *b = &current->rwsem_boost;
+	u8 nr = b->nr_held;
+	int i;
+
+	if (nr == 0)
+		return;
+	/* IRQ/softirq unlocks pair with untracked trylocks. */
+	if (unlikely(!in_task()))
+		return;
+
+	for (i = 0; i < RWSEM_SCHED_BOOST_SLOTS; i++) {
+		if (b->held[i] == sem) {
+			WRITE_ONCE(b->held[i], NULL);
+			WRITE_ONCE(b->nr_held, nr - 1);
+			return;
+		}
+	}
+}
+
+/**
+ * rwsem_boost_untrack - Stop tracking @sem as held by current
+ * @sem: rwsem that current holds
+ *
+ * Call before another context can release @sem, e.g. an io_uring
+ * completion that runs in a different task.  Task context only.
+ */
+void rwsem_boost_untrack(struct rw_semaphore *sem)
+{
+	__rwsem_boost_untrack(sem);
+}
+EXPORT_SYMBOL_GPL(rwsem_boost_untrack);
+#else
+static inline void rwsem_boost_track(struct rw_semaphore *sem)
+{
+}
+
+static inline void rwsem_boost_track_trylock(struct rw_semaphore *sem)
+{
+}
+
+static inline void __rwsem_boost_untrack(struct rw_semaphore *sem)
+{
+}
+#endif
+
 #ifndef CONFIG_PREEMPT_RT
 #include "lock_events.h"
 
@@ -255,6 +378,7 @@ static inline bool rwsem_read_trylock(struct rw_semaphore *sem, long *cntp)
 
 	if (!(*cntp & RWSEM_READ_FAILED_MASK)) {
 		rwsem_set_reader_owned(sem);
+		rwsem_boost_track(sem);
 		return true;
 	}
 
@@ -1021,6 +1145,12 @@ rwsem_down_read_slowpath(struct rw_semaphore *sem, long count, unsigned int stat
 	struct rwsem_waiter waiter, *first;
 	DEFINE_WAKE_Q(wake_q);
 
+	/*
+	 * Track @sem before queueing, as rwsem_mark_wake() grants the
+	 * lock to queued readers before they run; out_nolock untracks.
+	 */
+	rwsem_boost_track(sem);
+
 	/*
 	 * To prevent a constant stream of readers from starving a sleeping
 	 * writer, don't attempt optimistic lock stealing if the lock is
@@ -1125,6 +1255,8 @@ rwsem_down_read_slowpath(struct rw_semaphore *sem, long count, unsigned int stat
 	return sem;
 
 out_nolock:
+	/* Under wait_lock: drop the slot before @sem may be freed. */
+	__rwsem_boost_untrack(sem);
 	rwsem_del_wake_waiter(sem, &waiter, &wake_q);
 	__set_current_state(TASK_RUNNING);
 	lockevent_inc(rwsem_rlock_fail);
@@ -1327,6 +1459,7 @@ static inline int __down_read_trylock(struct rw_semaphore *sem)
 		if (atomic_long_try_cmpxchg_acquire(&sem->count, &tmp,
 						    tmp + RWSEM_READER_BIAS)) {
 			rwsem_set_reader_owned(sem);
+			rwsem_boost_track_trylock(sem);
 			ret = 1;
 			break;
 		}
@@ -1344,9 +1477,14 @@ static __always_inline int __down_write_common(struct rw_semaphore *sem, int sta
 
 	preempt_disable();
 	if (unlikely(!rwsem_write_trylock(sem))) {
-		if (IS_ERR(rwsem_down_write_slowpath(sem, state)))
+		sem = rwsem_down_write_slowpath(sem, state);
+		if (IS_ERR(sem)) {
 			ret = -EINTR;
+			goto out;
+		}
 	}
+	rwsem_boost_track(sem);
+out:
 	preempt_enable();
 	return ret;
 }
@@ -1368,6 +1506,8 @@ static inline int __down_write_trylock(struct rw_semaphore *sem)
 	preempt_disable();
 	DEBUG_RWSEMS_WARN_ON(sem->magic != sem, sem);
 	ret = rwsem_write_trylock(sem);
+	if (ret == 1)
+		rwsem_boost_track_trylock(sem);
 	preempt_enable();
 
 	return ret;
@@ -1384,6 +1524,7 @@ static inline void __up_read(struct rw_semaphore *sem)
 	DEBUG_RWSEMS_WARN_ON(!is_rwsem_reader_owned(sem), sem);
 
 	preempt_disable();
+	__rwsem_boost_untrack(sem);
 	rwsem_clear_reader_owned(sem);
 	tmp = atomic_long_add_return_release(-RWSEM_READER_BIAS, &sem->count);
 	DEBUG_RWSEMS_WARN_ON(tmp < 0, sem);
@@ -1413,6 +1554,7 @@ static inline void __up_write(struct rw_semaphore *sem)
 			    !rwsem_test_oflags(sem, RWSEM_NONSPINNABLE), sem);
 
 	preempt_disable();
+	__rwsem_boost_untrack(sem);
 	rwsem_clear_owner(sem);
 	tmp = atomic_long_fetch_add_release(-RWSEM_WRITER_LOCKED, &sem->count);
 	if (unlikely(tmp & RWSEM_FLAG_WAITERS)) {
@@ -1735,21 +1877,6 @@ void _down_write_nest_lock(struct rw_semaphore *sem, struct lockdep_map *nest)
 }
 EXPORT_SYMBOL(_down_write_nest_lock);
 
-void down_read_non_owner(struct rw_semaphore *sem)
-	__no_context_analysis
-{
-	might_sleep();
-	__down_read(sem);
-	/*
-	 * The owner value for a reader-owned lock is mostly for debugging
-	 * purpose only and is not critical to the correct functioning of
-	 * rwsem. So it is perfectly fine to set it in a preempt-enabled
-	 * context here.
-	 */
-	__rwsem_set_reader_owned(sem, NULL);
-}
-EXPORT_SYMBOL(down_read_non_owner);
-
 void down_write_nested(struct rw_semaphore *sem, int subclass)
 	__no_context_analysis
 {
@@ -1775,6 +1902,26 @@ int __sched down_write_killable_nested(struct rw_semaphore *sem, int subclass)
 }
 EXPORT_SYMBOL(down_write_killable_nested);
 
+#endif
+
+#if defined(CONFIG_DEBUG_LOCK_ALLOC) || defined(CONFIG_RWSEM_SCHED_BOOST)
+void down_read_non_owner(struct rw_semaphore *sem)
+	__no_context_analysis
+{
+	might_sleep();
+	__down_read(sem);
+	/* Another context releases it: leave no slot behind. */
+	rwsem_boost_untrack(sem);
+	/*
+	 * The owner value for a reader-owned lock is mostly for debugging
+	 * purpose only and is not critical to the correct functioning of
+	 * rwsem. So it is perfectly fine to set it in a preempt-enabled
+	 * context here.
+	 */
+	__rwsem_set_reader_owned(sem, NULL);
+}
+EXPORT_SYMBOL(down_read_non_owner);
+
 void up_read_non_owner(struct rw_semaphore *sem)
 	__no_context_analysis
 {
-- 
2.56.1.839.g22a8290db9-goog

