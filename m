Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797628315;
	b=Fge9pup5VCDgT0cXCFsCeT84i7Yv4nhETvqAH7zFe8PkiI9ihAToeDD8EgD6rEd50mf1
	 dRPQ1JcEKDZ2eDDSxsHBAP+rXkVq0uGTLtjuhWsMjNZd8yZrcQGztRUCDkV5dyT4/sobt
	 hSDJF0utfV/kJzqgsoyF+RZ4QEgg45NhGl5xIi2EcU7S4o2+CyFNVgWo9JDogkmYmkGiY
	 557C2b0dYL9HC0t+3d35uI9mLD5NIurJu61ZOY5bDdWfd+5YCldtTVXeTwrSK1B9nHYyD
	 KT5/KPv/YNd/DTt34e7r3CvGTl9axJhwfZwizXA53/CHlff+YX+IucSHErXXmBGiP/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797628315;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4zJtTx3ksyD3MvTxplJsnSB20m32/BR+doOpJOB2XkQ=;
	b=Tq241x2dD9/IN5i9sBIsmD4H1pcG0/6IMaHn+cS/j3C8LL6V412VrNZXvc04ufVuHNo5
	 t+az3e6XEfr2eHfp6+leLUnMPZ10AkVZ/030zdh0ab9jZiCcbi5Rl8SXORreOB1wJoP63
	 hUPvt5yMgNV/TbifP7lF074AEI6cYlHAho+IUhYdgIUeTdl30ThSIjj/AvN/R3JVDD7M3
	 KKuu/9AEB2EuPIBJ8WJtOPcUyYyHm/QQR/HYp9vRQys6H63of/IsbIb0UO10ZIzHlmk82
	 akxZWtSJng0naNYL/QNN1bLczMnv1WcgQ9TRz4/B6eei/e6M7e6kJdzDzBfQKQl7NOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=oi0kxlwI;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71BAC606A68C
	for <linux-rt-devel@lists.linux.dev>; Fri, 18 Dec 2026 21:11:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71BAC606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=oi0kxlwI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797628313;
	bh=4zJtTx3ksyD3MvTxplJsnSB20m32/BR+doOpJOB2XkQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=oi0kxlwIAL0tLU/+FUel13ECJXh6aqC1DCyzWoCSnBW2JXsWY2QGR6W4LDnGpcKQe
	 tQVlfwY5ZfWCfTyuokBT0KtLP863uGboFgNVArTaja1FjNlNZ+33wkwcpFTiASAxHJ
	 hHhyXT0ohSPmyNpxtcQKRaxvdIuYgymQrrm0uQbECdMwEASu1eT+veandsXq8DwMFA
	 553Z8MoFozNetETavgyjda93NK6FEe7twAg35ioOLdC5P8v690a2tljf75xireE4Iy
	 1A18lg2RFK2fabw0/V12YzJ5cdNy2gjrw3mFtQw50t9c76UyjI/9rppEMzACYlpDzW
	 TPPOXlMnRxDCw==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrgMF59kFzj7Q;
	Fri, 18 Dec 2026 16:11:53 -0500 (EST)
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
Subject: [RFC PATCH 06/14] sched/deadline: Start a period for a task requeued onto an rt_mutex
Date: Fri, 18 Dec 2026 16:11:43 -0500
Message-ID: <140c6ca9a9f25ce60bdd5f7933defa4c97e31dfe.1797623146.git.mathieu.desnoyers@efficios.com>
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

The waiter node of an rt_mutex holds the deadline of its task, as a sort
key. task_blocks_on_rt_mutex() copies it when the task blocks. A task
that blocks by itself is running, so its deadline is a current one.

FUTEX_CMP_REQUEUE_PI is different. It makes a task that sleeps in
FUTEX_WAIT_REQUEUE_PI wait on the rt_mutex of a PI futex, with
rt_mutex_start_proxy_lock(). That task is not running. Its deadline can
be one that it would never run with:
- 0, if sched_setattr() made it SCHED_DEADLINE while it slept.
  switched_to_dl() leaves its deadline to its next wakeup.
- one that has passed, if it slept past it.
- one with more runtime left than its bandwidth allows until then. Its
  wakeup would give it a new period.

The waiter then sorts before the waiters with a current deadline. At the
unlock, it gets the lock before waiters with earlier deadlines. Its
deadline also decides the boost of the owner.

Fix this in __rt_mutex_start_proxy_lock(), before its trylock: the
trylock reads the deadline too. Add dl_proxy_block(), which applies the
wakeup rule of update_dl_entity() to the requeued task:
- A deadline of 0 gets a new period. So does a deadline that has
  passed, or a runtime that overflows it. For a boosted task, it is a
  period of its donor.
- A task past its deadline and before its next period keeps its
  deadline: its wakeup throttles it until that period. A period started
  now would let it run before that next period, which
  dl_check_constrained_dl() prevents at a wakeup. So its waiter still
  sorts first, as on v7.4-rc2.

__rt_mutex_start_proxy_lock() drops the pi_lock of the task after
dl_proxy_block(). sched_setattr() can then make the task a deadline
task, before task_blocks_on_rt_mutex() sets its waiter node. So
task_blocks_on_rt_mutex() calls dl_proxy_block() again, under that
pi_lock. The trylock still runs between the two calls. If
sched_setattr() runs just before it, the task can take a lock with no
owner with a deadline of 0, ahead of the top waiter. The window is a
few instructions.

futex_lock_pi() also calls __rt_mutex_start_proxy_lock(), with the
current task. That task is running, so its deadline is up to date.
dl_proxy_block() is not called for it.

The Sashiko AI review of an earlier version of this patch, in the
deadline series, found this. The case requeue_pi_new_period of
deadline_bw_test, added later in this series, tests the deadline of 0.
It fails without this patch.

Fixes: 2d3d891d3344 ("sched/deadline: Add SCHED_DEADLINE inheritance logic")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 include/linux/sched/deadline.h |  1 +
 kernel/locking/rtmutex.c       |  8 +++++
 kernel/locking/rtmutex_api.c   | 12 +++++++
 kernel/sched/deadline.c        | 61 ++++++++++++++++++++++++++++++++--
 4 files changed, 79 insertions(+), 3 deletions(-)

diff --git a/include/linux/sched/deadline.h b/include/linux/sched/deadline.h
index d5134b01e2ac..5eea0cf814cb 100644
--- a/include/linux/sched/deadline.h
+++ b/include/linux/sched/deadline.h
@@ -61,6 +61,7 @@ extern int dl_task_bw_reserve_cpu(struct task_struct *p,
 				  const struct cpumask *new_mask);
 extern int dl_task_bw_reserved_cpu(struct task_struct *p);
 extern void dl_task_bw_unreserve(struct task_struct *p);
+extern void dl_proxy_block(struct task_struct *p);
 extern bool dl_task_keeps_root_domain(struct task_struct *p,
 				      const struct cpumask *new_mask,
 				      const struct cpumask *pending,
diff --git a/kernel/locking/rtmutex.c b/kernel/locking/rtmutex.c
index 2439533f6831..6da00a3e2e95 100644
--- a/kernel/locking/rtmutex.c
+++ b/kernel/locking/rtmutex.c
@@ -1257,6 +1257,14 @@ static int __sched task_blocks_on_rt_mutex(struct rt_mutex_base *lock,
 		return -EDEADLK;
 
 	raw_spin_lock(&task->pi_lock);
+	/*
+	 * FUTEX_CMP_REQUEUE_PI blocks a task that is not current: see
+	 * __rt_mutex_start_proxy_lock(). sched_setattr() can have made it a
+	 * deadline task since that function called dl_proxy_block(). Update
+	 * its deadline again, before the waiter node takes it.
+	 */
+	if (task != current)
+		dl_proxy_block(task);
 	waiter->task = task;
 	waiter->lock = lock;
 	waiter_update_prio(waiter, task);
diff --git a/kernel/locking/rtmutex_api.c b/kernel/locking/rtmutex_api.c
index 413beac86e2a..1ba8a9811d3f 100644
--- a/kernel/locking/rtmutex_api.c
+++ b/kernel/locking/rtmutex_api.c
@@ -342,6 +342,18 @@ int __sched __rt_mutex_start_proxy_lock(struct rt_mutex_base *lock,
 
 	lockdep_assert_held(&lock->wait_lock);
 
+	/*
+	 * A requeued @task sleeps, so its deadline can be stale. The trylock
+	 * below and the waiter node both read it: update it first.
+	 * futex_lock_pi() passes current, which is running. Its deadline is
+	 * up to date.
+	 */
+	if (task != current) {
+		raw_spin_lock(&task->pi_lock);
+		dl_proxy_block(task);
+		raw_spin_unlock(&task->pi_lock);
+	}
+
 	if (try_to_take_rt_mutex(lock, task, NULL))
 		return 1;
 
diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index 3fe940badb25..a88cf767b0eb 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -2030,6 +2030,61 @@ static inline u64 dl_next_period(struct sched_dl_entity *dl_se)
 	return dl_se->period_start + dl_se->dl_period;
 }
 
+#ifdef CONFIG_RT_MUTEXES
+/*
+ * FUTEX_CMP_REQUEUE_PI makes @p wait on an rt_mutex while @p sleeps.
+ * The waiter node of @p takes its deadline before any wakeup. So apply
+ * the wakeup rule of update_dl_entity() to @p now:
+ * - A deadline of 0, which a task that entered the class asleep has,
+ *   gets a new period.
+ * - A constrained task past its deadline and before its next period
+ *   keeps its deadline. Its wakeup throttles it until that period. Its
+ *   waiter node keeps that passed deadline, and sorts first.
+ * - Any other task gets the check of update_dl_entity(). A deadline
+ *   that has passed gets a new period.
+ *
+ * The caller holds the pi_lock of @p.
+ */
+void dl_proxy_block(struct task_struct *p)
+{
+	struct sched_dl_entity *dl_se = &p->dl;
+	struct rq_flags rf;
+	struct rq *rq;
+
+	if (!dl_task(p))
+		return;
+	rq = __task_rq_lock(p, &rf);
+	update_rq_clock(rq);
+	if (task_on_rq_queued(p) || dl_se->dl_throttled)
+		goto unlock;
+	/*
+	 * A boosted task runs on the parameters of its donor. Start a period
+	 * from them if its deadline is 0 or has passed, or if its runtime
+	 * overflows it, as at a wakeup. A task in the class
+	 * with no runtime of its own is always boosted: the test of
+	 * dl_runtime is only a guard.
+	 */
+	if (is_dl_boosted(dl_se) || !dl_se->dl_runtime) {
+		if (!dl_se->deadline ||
+		    dl_time_before(dl_se->deadline, rq_clock(rq)) ||
+		    dl_entity_overflow(dl_se, rq_clock(rq)))
+			replenish_dl_new_period(dl_se, rq);
+		goto unlock;
+	}
+	if (!dl_se->deadline) {
+		replenish_dl_new_period(dl_se, rq);
+		goto unlock;
+	}
+	if (!dl_is_implicit(dl_se) &&
+	    dl_time_before(dl_se->deadline, rq_clock(rq)) &&
+	    dl_time_before(rq_clock(rq), dl_next_period(dl_se)))
+		goto unlock;
+	update_dl_entity(dl_se);
+unlock:
+	__task_rq_unlock(rq, p, &rf);
+}
+#endif
+
 /*
  * Return true if @dl_se is in its constrained gap. Its deadline is
  * constrained, it has started a period, and the rq clock is between its
@@ -5576,9 +5631,9 @@ static void switched_to_dl(struct rq *rq, struct task_struct *p)
 		 *
 		 * A task that comes back to the class keeps its deadline. For
 		 * a constrained task, that deadline can have passed before its
-		 * next period. As dl_check_constrained_dl() does, leave such a
-		 * task alone unless it is boosted. Its wakeup throttles it
-		 * until its next period.
+		 * next period. As dl_check_constrained_dl() and
+		 * dl_proxy_block() do, leave such a task alone unless it is
+		 * boosted. Its wakeup throttles it until its next period.
 		 */
 		if (dl_task_pi_blocked(p) && !p->dl.dl_throttled &&
 		    dl_time_before(p->dl.deadline, rq_clock(rq)) &&
-- 
2.47.3

