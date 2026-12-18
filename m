Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797628322;
	b=Ud3VZvDLwGch2pCwBVgJls9vaXcp2KITk8+Tkym5CfLKZuP2e5ehvy6oqejg/GMrYAgi
	 3zzdVauCIpwuCwtyPvHIYYTOq7TPjDZc5FzluqV60MI5d+ytOalUAteeJ0HHdR5QtQ7sq
	 dRaBfmoPHpcXcw6IeMkn+Vckf54HnnBqkPobI/OmrWWOJgafPzcE0IapwW2suUHnc3mUl
	 yOgQZBW8LbPS/pJ2nLiBg8kpRQrahNRwoTe/g0rAaRsHkuNsgOR+BogkrG/VCY0ouRuLK
	 C/KWDu5koTnzjwRfKiHlS++ddAy+hGu5X8OW3sQbmGOdgHGPcFjgaTozmg7klhj0RkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797628322;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nx4KdT4mtdvsaUkGy5/Q4TYMzreq0oABpRYxt59Tm3k=;
	b=NjygS8q7/aCEEdxXg2HRbLIQGLWJAIuFA9VZm9CbrUFgWnmch/AGNEn67pxMjN2UJ0Il
	 DRZSqUI3SfiW1b7qqi7N1yledVbExPDOt2SDGblrDCTcEiXCeeQPX7RGfMYxd2fzPWx3r
	 0VgE5NrEbVIwVCzGvTM0ECoBNHFFfA63xbMNZeLoOb1IdaIqycdmhXBdlbKqkUL0Z7apK
	 HG5PLk1N9JaLQCQCCKhZ6LkvplOR/mJUIeqLl/YKP2WHZ+5tNc0s+LKvcjSzhhNc5QW8v
	 cItvdxESZuSq79P9O0v5rE6cOKqd2XPccfjz+SbJcPfLnRx67zeti7MRn7riloqXL0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=m6TNgFwR;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41576606A333
	for <linux-rt-devel@lists.linux.dev>; Fri, 18 Dec 2026 21:11:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41576606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=m6TNgFwR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797628314;
	bh=nx4KdT4mtdvsaUkGy5/Q4TYMzreq0oABpRYxt59Tm3k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=m6TNgFwR/pgEtRLoH35PWQ+ZvtU5N4sX659LzmNceb8eyqj/HYnJzPKHToEbAWI/P
	 fD9yxVoUH6OLTYvN/p663vTGRgmAaNZLh7qlpsyrKzBAkud0qTC18CCUhL0r0VMlxH
	 e+SuvW0wpFSeuY1NxbiPhjTPXrItMWNjTD7OpoHENLX60u+ecmEq+krGa2IPE3iEHJ
	 +5uGj29DmwNu1eBmJFi2e/Zhq5ZULpKRdk+dBi8VQi5nfolzXl045mGQNNwkx4J42s
	 QVN6kw3/Lxw8X7qixFteUEH5HgtmfgiLpQP/3zc/64q++oV11GIkN6OwXWCv220BiA
	 941T/QrxLO5Fw==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrgMG25gJzhTC;
	Fri, 18 Dec 2026 16:11:54 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: juri.lelli@redhat.com,
	peterz@infradead.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	mingo@redhat.com,
	will@kernel.org,
	boqun@kernel.org,
	longman@redhat.com,
	bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	linux-rt-devel@lists.linux.dev
Subject: [RFC PATCH 11/14] sched/deadline: Boost an owner throttled after its waiter blocked
Date: Fri, 18 Dec 2026 16:11:48 -0500
Message-ID: <9d5478c8b7357c576166bb32eb6caa1f95ae43c9.1797623146.git.mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797623146.git.mathieu.desnoyers@efficios.com>
References: <cover.1797623146.git.mathieu.desnoyers@efficios.com>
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

"sched/deadline: Boost an owner that cannot run on its own
reservation", earlier in this series, boosts a throttled owner when a
waiter blocks, leaves or changes. But the owner can be throttled after
its waiter blocked:
- its runtime runs out;
- an enqueue throttles it in its constrained gap;
- sched_setattr() throttles it until it repays its debt.
Nothing calls rt_mutex_setprio() then. The waiter waits for the owner's
next period, and can miss its own deadline.

Fix this by asking for a boost at these throttles, with the new
dl_request_owner_boost(). rt_mutex_setprio() needs the owner's
pi_lock, which nests outside the rq lock held there. So
dl_request_owner_boost() queues a hard irq_work. The work calls the new
rt_mutex_adjust_owner(), which boosts the owner from its top waiter
under the pi_lock, if dl_waiter_boosts() says so. A call to
rt_mutex_setprio() that boosts nothing would still dequeue and enqueue
the owner, and that enqueue can throttle it.

The rtmutex code also asks, without the rq lock:
- In try_to_take_rt_mutex(): the tick can throttle a task in the slow
  path of a lock, before it has waiters. It can still take the lock,
  and get waiters.
- Where a task stops waiting on a lock without taking it.
  rt_mutex_adjust_owner() skips an owner that waits on another lock,
  since a new donor would need a chain walk.
A throttle after a yield does not ask: the owner gave up its runtime.

One case stays open. An owner throttled while it waits on another lock
cannot run to take that lock. Its own waiters wait for its next period.

On a CPU going offline, the __balance_callbacks() at the end of
rt_mutex_setprio() runs balance_push(). balance_push() queues the
per-CPU push_work, and expects one call per switch-in. The irq_work can
interrupt the tail of a switch-in, and would queue push_work twice.
balance_push() now returns in hard interrupt context. The next
__schedule() does the push.

dl_owner_boost_work() can drop the last reference on the task that
holds the irq_work, before irq_work_single() is done with it. This is
safe because put_task_struct() frees the task through call_rcu(), since
commit 8671bad873eb ("sched: Do not call __put_task_struct() on rt if
pi_blocked_on is set"), in v6.17. A backport needs that commit.
RT_MUTEXES now selects IRQ_WORK, which is only built by default on SMP.

"selftests/sched: Test more deadline boosts in deadline_bw_test", later
in this series, lists the cases that fail without this patch.

Fixes: 2d3d891d3344 ("sched/deadline: Add SCHED_DEADLINE inheritance logic")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org # 6.16.x and older: 8671bad873eb: sched: Do not call __put_task_struct() on rt if pi_blocked_on is set
Cc: stable@vger.kernel.org
---
 include/linux/sched.h        |  6 +++
 include/linux/sched/rt.h     |  4 ++
 init/Kconfig                 |  1 +
 kernel/locking/rtmutex.c     | 27 ++++++++++
 kernel/locking/rtmutex_api.c | 27 ++++++++++
 kernel/sched/core.c          |  9 ++++
 kernel/sched/deadline.c      | 95 ++++++++++++++++++++++++++++++++++++
 kernel/sched/sched.h         |  5 +-
 8 files changed, 172 insertions(+), 2 deletions(-)

diff --git a/include/linux/sched.h b/include/linux/sched.h
index 51520d723ebb..45c90fed4c89 100644
--- a/include/linux/sched.h
+++ b/include/linux/sched.h
@@ -26,6 +26,7 @@
 #include <linux/mutex_types.h>
 #include <linux/plist_types.h>
 #include <linux/hrtimer_types.h>
+#include <linux/irq_work_types.h>
 #include <linux/timer_types.h>
 #include <linux/seccomp_types.h>
 #include <linux/nodemask_types.h>
@@ -857,6 +858,11 @@ struct sched_dl_entity {
 	 * to (the original one/itself).
 	 */
 	struct sched_dl_entity *pi_se;
+	/*
+	 * Queued when the task, an rt_mutex owner, can no longer run on its
+	 * own reservation: see dl_request_owner_boost().
+	 */
+	struct irq_work			boost_work;
 #endif
 	/* See @dl_bw_def in the comment above @dl_bw_cpu. */
 	bool				dl_bw_def;
diff --git a/include/linux/sched/rt.h b/include/linux/sched/rt.h
index 922935cc3383..7be8f196a2fb 100644
--- a/include/linux/sched/rt.h
+++ b/include/linux/sched/rt.h
@@ -66,6 +66,10 @@ static inline struct task_struct *rt_mutex_get_top_task(struct task_struct *p)
 }
 extern void rt_mutex_setprio(struct task_struct *p, struct task_struct *pi_task);
 extern void rt_mutex_adjust_pi(struct task_struct *p);
+extern void rt_mutex_adjust_owner(struct task_struct *p);
+extern void dl_request_owner_boost(struct task_struct *p);
+extern bool dl_owner_needs_boost(struct task_struct *p,
+				 struct task_struct *pi_task);
 #else
 static inline struct task_struct *rt_mutex_get_top_task(struct task_struct *task)
 {
diff --git a/init/Kconfig b/init/Kconfig
index c8a7cfa60a6e..89a612e11668 100644
--- a/init/Kconfig
+++ b/init/Kconfig
@@ -2116,6 +2116,7 @@ source "arch/Kconfig"
 config RT_MUTEXES
 	bool
 	default y if PREEMPT_RT
+	select IRQ_WORK
 
 config MODULE_SIG_FORMAT
 	def_bool n
diff --git a/kernel/locking/rtmutex.c b/kernel/locking/rtmutex.c
index 6da00a3e2e95..680413414432 100644
--- a/kernel/locking/rtmutex.c
+++ b/kernel/locking/rtmutex.c
@@ -1098,6 +1098,20 @@ static int __sched rt_mutex_adjust_prio_chain(struct task_struct *task,
 	return ret;
 }
 
+/*
+ * Ask for a boost of @task, a deadline task with a deadline top waiter.
+ * @task can be throttled already. Its throttle is only read under the
+ * rq lock, so leave the check to the irq_work of
+ * dl_request_owner_boost(). The caller holds the pi_lock of @task.
+ */
+static __always_inline void rt_mutex_ask_dl_boost(struct task_struct *task)
+{
+	lockdep_assert_held(&task->pi_lock);
+	if (dl_prio(task->normal_prio) && task_has_pi_waiters(task) &&
+	    dl_prio(task_top_pi_waiter(task)->pi_tree.prio))
+		dl_request_owner_boost(task);
+}
+
 /*
  * Try to take an rt-mutex
  *
@@ -1207,6 +1221,13 @@ try_to_take_rt_mutex(struct rt_mutex_base *lock, struct task_struct *task,
 	 */
 	if (rt_mutex_has_waiters(lock))
 		rt_mutex_enqueue_pi(task, rt_mutex_top_waiter(lock));
+	/*
+	 * @task took the lock ahead of the remaining waiters, so none of
+	 * them has a higher priority. A deadline task can still need a
+	 * boost: it can be throttled already. Its throttle found no waiter,
+	 * or it waited on this lock then. Ask for the boost again.
+	 */
+	rt_mutex_ask_dl_boost(task);
 	raw_spin_unlock(&task->pi_lock);
 
 takeit:
@@ -1290,6 +1311,7 @@ static int __sched task_blocks_on_rt_mutex(struct rt_mutex_base *lock,
 			raw_spin_lock(&task->pi_lock);
 			rt_mutex_dequeue(lock, waiter);
 			task->pi_blocked_on = NULL;
+			rt_mutex_ask_dl_boost(task);
 			raw_spin_unlock(&task->pi_lock);
 			return res;
 		}
@@ -1594,6 +1616,11 @@ static void __sched remove_waiter(struct rt_mutex_base *lock,
 	scoped_guard(raw_spinlock, &waiter_task->pi_lock) {
 		rt_mutex_dequeue(lock, waiter);
 		waiter_task->pi_blocked_on = NULL;
+		/*
+		 * The task stops waiting. If it owns a lock with waiters and
+		 * was throttled meanwhile, no boost could reach it then.
+		 */
+		rt_mutex_ask_dl_boost(waiter_task);
 	}
 
 	/*
diff --git a/kernel/locking/rtmutex_api.c b/kernel/locking/rtmutex_api.c
index 1ba8a9811d3f..d5a04ef11f90 100644
--- a/kernel/locking/rtmutex_api.c
+++ b/kernel/locking/rtmutex_api.c
@@ -539,6 +539,33 @@ void __sched rt_mutex_adjust_pi(struct task_struct *task)
 				   next_lock, NULL, task);
 }
 
+/*
+ * Boost @task from its top waiter, as rt_mutex_adjust_prio() does when a
+ * waiter changes. dl_request_owner_boost() queues this call when @task, a
+ * deadline owner, can no longer run on its own reservation. The pi_lock
+ * of @task keeps its pi_waiters, and so its top waiter, in place.
+ *
+ * Leave @task alone if it waits on another lock, with pi_blocked_on set.
+ * A new donor would then need a chain walk from @task, and this runs in
+ * hard interrupt context. The rtmutex code asks again when @task takes
+ * that lock or stops waiting on it. If @task is throttled before then,
+ * it cannot run to take the lock, and its waiters wait for its next
+ * period.
+ */
+void rt_mutex_adjust_owner(struct task_struct *task)
+{
+	unsigned long flags;
+
+	raw_spin_lock_irqsave(&task->pi_lock, flags);
+	if (!task->pi_blocked_on && task_has_pi_waiters(task)) {
+		struct task_struct *pi_task = task_top_pi_waiter(task)->task;
+
+		if (dl_owner_needs_boost(task, pi_task))
+			rt_mutex_setprio(task, pi_task);
+	}
+	raw_spin_unlock_irqrestore(&task->pi_lock, flags);
+}
+
 /*
  * Performs the wakeup of the top-waiter and re-enables preemption.
  */
diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index b5ef8b043d10..9cab0b54c0c2 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -8792,6 +8792,15 @@ static void balance_push(struct rq *rq)
 	if (!cpu_dying(rq->cpu) || rq != this_rq())
 		return;
 
+	/*
+	 * push_work is per CPU: run once per switch-in, from __schedule().
+	 * A hard interrupt can call rt_mutex_setprio() in the tail of that
+	 * switch-in: see dl_request_owner_boost(). Leave the push to the
+	 * next __schedule(), which finds the callback installed above.
+	 */
+	if (in_hardirq())
+		return;
+
 	/*
 	 * Both the cpu-hotplug and stop task are in this case and are
 	 * required to complete the hotplug process.
diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index 3a3d17e4886b..46f394cfd699 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -582,6 +582,82 @@ void dl_boost_check_donor(struct sched_dl_entity *dl_se)
 	dl_se->dl_boost_granted = 1;
 	dl_boost_donor_period(dl_se);
 }
+
+/*
+ * Run as the irq_work that dl_request_owner_boost() queued, and drop the
+ * reference that it took. That can be the last one. irq_work_single()
+ * still writes the work, in the task_struct, after this returns. This is
+ * safe: put_task_struct() frees the task through call_rcu(). A hard
+ * irq_work runs with interrupts off, so no grace period can end before
+ * irq_work_single() returns.
+ */
+static void dl_owner_boost_work(struct irq_work *work)
+{
+	struct task_struct *p = container_of(work, struct task_struct,
+					     dl.boost_work);
+
+	rt_mutex_adjust_owner(p);
+	put_task_struct(p);
+}
+
+/*
+ * Ask for a boost of @p, an rt_mutex owner that was just throttled.
+ * rt_mutex_setprio() did not boost @p when its waiters blocked, because
+ * @p could still run on its own reservation then. It is called again
+ * only when a waiter changes. The rtmutex code also asks, when @p gets
+ * waiters, or stops waiting on another lock: @p can be throttled
+ * already. A throttle after a yield does not ask: the task gave up its
+ * runtime, and waits for its next period with its waiters.
+ *
+ * rt_mutex_setprio() needs the pi_lock of @p, which nests outside the rq
+ * lock that the caller holds. So queue an irq_work, which calls
+ * rt_mutex_adjust_owner() after the rq lock is released. The irq_work is
+ * hard: on PREEMPT_RT, other irq_work runs in a kthread, which the
+ * deadline tasks would delay.
+ */
+void dl_request_owner_boost(struct task_struct *p)
+{
+	if (is_dl_boosted(&p->dl) || !p->dl.dl_runtime)
+		return;
+	/*
+	 * From a throttle, the read of pi_waiters is racy: the work tests it
+	 * again under the pi_lock. A waiter that this test misses is added
+	 * under that pi_lock after it. Its path then asks for a boost, or
+	 * calls rt_mutex_setprio(), and either takes the rq lock that the
+	 * caller holds. Under that lock, the throttle is seen.
+	 */
+	if (data_race(RB_EMPTY_ROOT(&p->pi_waiters.rb_root)))
+		return;
+	get_task_struct(p);
+	if (!irq_work_queue(&p->dl.boost_work))
+		put_task_struct(p);
+}
+
+/*
+ * Return true if the waiter @pi_task must boost @p, an rt_mutex owner.
+ * Return false unless both are deadline tasks and @p is not boosted.
+ * The caller holds the pi_lock of @p, so that rt_mutex_setprio() can
+ * follow with the same top waiter. A call to rt_mutex_setprio() that
+ * boosts nothing would still dequeue and enqueue @p, and its enqueue can
+ * throttle @p. This only filters: rt_mutex_setprio() decides again, with
+ * a newer clock.
+ */
+bool dl_owner_needs_boost(struct task_struct *p, struct task_struct *pi_task)
+{
+	struct rq_flags rf;
+	struct rq *rq;
+	bool ret = false;
+
+	if (!dl_prio(p->normal_prio) || !dl_prio(pi_task->prio))
+		return false;
+	rq = __task_rq_lock(p, &rf);
+	if (!is_dl_boosted(&p->dl)) {
+		update_rq_clock(rq);
+		ret = dl_waiter_boosts(p, pi_task);
+	}
+	__task_rq_unlock(rq, p, &rf);
+	return ret;
+}
 #else /* !CONFIG_RT_MUTEXES: */
 static inline struct sched_dl_entity *pi_of(struct sched_dl_entity *dl_se)
 {
@@ -592,6 +668,10 @@ static inline void dl_note_donor_refill(struct sched_dl_entity *dl_se)
 {
 }
 
+static inline void dl_request_owner_boost(struct task_struct *p)
+{
+}
+
 static inline bool is_dl_boosted(struct sched_dl_entity *dl_se)
 {
 	return false;
@@ -2791,6 +2871,9 @@ static inline void dl_check_constrained_dl(struct sched_dl_entity *dl_se)
 		dl_se->dl_throttled = 1;
 		if (dl_se->runtime > 0)
 			dl_se->runtime = 0;
+		/* A deadline waiter on an rt_mutex may boost it now. */
+		if (!dl_server(dl_se))
+			dl_request_owner_boost(dl_task_of(dl_se));
 	}
 }
 
@@ -2963,6 +3046,12 @@ static void update_curr_dl_se(struct rq *rq, struct sched_dl_entity *dl_se, s64
 		if (!dl_server(dl_se)) {
 			update_stats_dequeue_dl(&rq->dl, dl_se, 0);
 			dequeue_pushable_dl_task(rq, dl_task_of(dl_se));
+			/*
+			 * A deadline waiter on an rt_mutex may boost it now.
+			 * Not after a yield: the task gave up its runtime.
+			 */
+			if (!dl_se->dl_yielded)
+				dl_request_owner_boost(dl_task_of(dl_se));
 		}
 
 		if (unlikely(is_dl_boosted(dl_se) || !start_dl_timer(dl_se))) {
@@ -3957,6 +4046,8 @@ enqueue_dl_entity(struct sched_dl_entity *dl_se, int flags)
 		dl_se->dl_throttled = 1;
 		if (task_current_donor(rq, dl_task_of(dl_se)))
 			resched_curr(rq);
+		/* A deadline waiter on an rt_mutex may boost it now. */
+		dl_request_owner_boost(dl_task_of(dl_se));
 	}
 
 	/*
@@ -6629,6 +6720,9 @@ static bool dl_setattr_period(struct sched_dl_entity *dl_se, u64 old_runtime,
 
 	dl_se->dl_kept_period = 0;
 	dl_fit_period(dl_se, old_runtime, old_deadline, old_period, asleep);
+	/* A deadline waiter on an rt_mutex may boost it now. */
+	if (dl_se->dl_throttled)
+		dl_request_owner_boost(p);
 	return false;
 }
 
@@ -6950,6 +7044,7 @@ void init_dl_entity(struct sched_dl_entity *dl_se)
 #ifdef CONFIG_RT_MUTEXES
 	/* A new task has a copy of its parent's pi_se, without a reference. */
 	dl_se->pi_se = dl_se;
+	dl_se->boost_work = IRQ_WORK_INIT_HARD(dl_owner_boost_work);
 #endif
 	WRITE_ONCE(dl_se->dl_bw_cpu, -1);
 	WRITE_ONCE(dl_se->dl_bw_resv_cpu, -1);
diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
index 9e1539b706b0..3b23be3719b6 100644
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -406,8 +406,9 @@ static inline struct task_struct *dl_replace_donor(struct sched_dl_entity *dl_se
  * stores the new donor first, so if tryget_task_struct() fails, read
  * pi_se again. The old task_struct stays readable: put_task_struct()
  * frees it through call_rcu(). The caller holds the pi_lock of the task
- * of @dl_se with interrupts off, on a CPU that RCU watches: a chain walk
- * or a system call. That holds off the grace period.
+ * of @dl_se with interrupts off, on a CPU that RCU watches: a chain walk,
+ * the irq_work of rt_mutex_adjust_owner(), or a system call. That holds
+ * off the grace period.
  *
  * Interrupts are off, so give up after DL_DONOR_TRIES reads. This is
  * safe: the CPU that changed the donor also walks the chain, and that
-- 
2.47.3

