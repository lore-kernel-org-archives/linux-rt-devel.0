Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614212;
	b=yELpB9XHo53H5UqBdf9Vwkg8hx59jOMrqxjf/IMU3EhdIsR9Wb+8dMz7O2XvpQhtZMHj
	 //RmQ1qbrE7vIZvuM+PL7eIHlEm9d7M6Q6QM6aQSj9jQtVnrnDbX9L33YDzJ2YmnhkEvk
	 r0yyFPFpZzMDLLnyVXF4k3ErWW1fkz827Qb5hDvqu+EF+pfFdX8e/kIYjTvfq1oUoOAFT
	 qNtf5fZnyoDku1Bq5qVi8BwE3l5fXtuI7xuJrwbQ0hflpaJ77yTU/bLQRAYQHej7f28rz
	 v0/9fCe8CMazuOW2Wt0w/EUnGDLJmmERu2B1C7t7nRomzT2MEfjMJwVycVRvi1QuUZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614212;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lgtYBQkmjNPcyAOoIVREiQKqBaOi2YAL4XGXrOrKXmI=;
	b=OW73l+ndrST3EZCV3dBfPPnIsG1IMHY96VhX8Fu7/nj99cquFNHPujZz+seDQxJiUDr0
	 V7lvgKBUNYnXyWfsCdZdOsHb3pGR4LKFazeVd9Pv6/MsA0CXR7RuS9E6/n1gA9FyJiO7S
	 Fg8ZvR0kLPDHzY1i3knAmtZg6VnsTjSVFNFrGA7a2ltsOo8c8XyEputoQQexgAxO7lYlL
	 CW7RUIh+PR9I1riWspeq3Fy84lJjfqCS+LnQmLITLBnGCC18qHdhS90lZ6Zt+NVmE8akq
	 7hBw78EmRIGzPo0Ku4sg1rCgxEJRem1TlPBA+WrjVMoGuKS4Zehw9KZvjB2Lzi/B1Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b="Eq3IqFN/";
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1007D60A2613
	for <linux-rt-devel@lists.linux.dev>; Fri, 18 Dec 2026 17:16:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1007D60A2613
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=Eq3IqFN/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797614210;
	bh=lgtYBQkmjNPcyAOoIVREiQKqBaOi2YAL4XGXrOrKXmI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Eq3IqFN/VlINRuJo2jOfdXlW6htoiKFoHCkzdU+1Wd+6PGUiATQ1W2/+hNcna7hex
	 UwYeHmCKD+lxjrGdl3IXHEwEEJlDttcABWFmwnFQovbtjZSn8iApbFKvSNxTGplnSB
	 ykeDZDm0zTkB+ry4TtJRcmH1QMzyP1YiAmxIT6FOIZI9tc99cKcXqd79kWNemWXr0H
	 lSfDsPrIScXmdp+6Clb96O+qXv5353fXeoUoRLs6zjpxethMSn5mr8faBch5uRZhGE
	 FNsK2IvKPU+fImkkqIr8opoFz4eS9+uGjnjr8CsCi+op1wfsilpw8pA34KGKuObatm
	 05YlWM1vM7h/w==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrZ822QDHzj6j;
	Fri, 18 Dec 2026 12:16:50 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: juri.lelli@redhat.com,
	peterz@infradead.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	linux-rt-devel@lists.linux.dev
Subject: [RFC PATCH v17 39/51] sched/deadline: Check the new parameters of a task blocked on an rt_mutex
Date: Fri, 18 Dec 2026 12:16:31 -0500
Message-ID: <3f3cbe79c5146726b41bd33ce51e36965df884f5.1797611987.git.mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797611986.git.mathieu.desnoyers@efficios.com>
References: <cover.1797611986.git.mathieu.desnoyers@efficios.com>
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

"sched/deadline: Add a flag to check the runtime at the next enqueue"
adds dl_new_params. It marks a task after a change of parameters. Its
next enqueue then checks its runtime left, as a wakeup does.

A task that sleeps on an rt_mutex is not queued, so its next enqueue
is its wakeup. Until then, its deadline sorts it among the waiters of
the lock. sched_setattr() calls rt_mutex_adjust_pi(), which copies that
deadline into the waiter. That deadline was set before the change. For
a task with no period in progress, it is 0, the earliest of all. The
task could then get the lock before waiters that should go first. As
the top waiter, it would also boost an owner whose deadline comes first.

Add dl_check_blocked_params(). __setscheduler_dl_pi() calls it before
rt_mutex_adjust_pi(), to check a blocked task at once. It leaves the
flag set on three kinds of task:
- A boosted task runs on the reservation of its donor. Its first
  enqueue after the deboost does the check.
- A throttled task waits for its replenishment. Its first enqueue
  after the replenishment does the check.
- A task past its constrained deadline, but before its next period,
  must wait for that period. A check now would start a new period at
  once. Its wakeup throttles it instead.

A deboost while the task stays blocked requeues its waiter with the
unchecked deadline. This limit remains. Before this series, every
blocked task kept an unchecked deadline until its wakeup.

Nothing sets dl_new_params before "sched/deadline: Keep the debt of a
task across a change of parameters": no functional change.

Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
---
 kernel/sched/deadline.c | 58 +++++++++++++++++++++++++++++++++++++++++
 kernel/sched/sched.h    |  2 ++
 kernel/sched/syscalls.c |  6 +++++
 3 files changed, 66 insertions(+)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index d8a9d76428b0..2e34bb30efa0 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -1590,6 +1590,21 @@ static inline u64 dl_next_period(struct sched_dl_entity *dl_se)
 	return dl_se->deadline - dl_se->dl_deadline + dl_se->dl_period;
 }
 
+/*
+ * Return true if @dl_se is in its constrained gap. Its deadline is
+ * constrained, it has started a period, and the rq clock is between its
+ * deadline and its next period. dl_check_constrained_dl() then throttles
+ * it at its enqueue, until that period.
+ */
+static inline bool dl_in_constrained_gap(struct sched_dl_entity *dl_se)
+{
+	u64 now = rq_clock(rq_of_dl_se(dl_se));
+
+	return dl_se->deadline && !dl_is_implicit(dl_se) &&
+	       dl_time_before(dl_se->deadline, now) &&
+	       dl_time_before(now, dl_next_period(dl_se));
+}
+
 /*
  * If the entity depleted all its runtime, and if we want it to sleep
  * while waiting for some new execution time to become available, we
@@ -5289,6 +5304,49 @@ int sched_dl_overflow(struct task_struct *p, int policy,
 	return err;
 }
 
+/* Return true if @p waits on an rt_mutex. The caller holds its pi_lock. */
+static inline bool dl_task_pi_blocked(struct task_struct *p)
+{
+#ifdef CONFIG_RT_MUTEXES
+	return p->pi_blocked_on;
+#else
+	return false;
+#endif
+}
+
+#ifdef CONFIG_RT_MUTEXES
+/*
+ * Check the runtime left of @p now, as a wakeup does, before
+ * rt_mutex_adjust_pi() copies the deadline of @p into the waiter of @p.
+ * __sched_setscheduler() calls rt_mutex_adjust_pi() next. Do it only if
+ * @p waits on an rt_mutex and has dl_new_params set.
+ *
+ * Leave the flag set in three cases. A later event takes the new
+ * parameters into account:
+ * - a boosted task: its first enqueue after the deboost;
+ * - a throttled task: its first enqueue after its replenishment;
+ * - a task in its constrained gap: its wakeup.
+ *
+ * A deboost while @p stays blocked does not call this: its waiter keeps
+ * the unchecked deadline until the wakeup.
+ *
+ * The caller holds the rq lock and the pi_lock of @p, and has updated
+ * the rq clock.
+ */
+void dl_check_blocked_params(struct task_struct *p)
+{
+	struct sched_dl_entity *dl_se = &p->dl;
+
+	if (!dl_task(p) || task_on_rq_queued(p) || !dl_task_pi_blocked(p))
+		return;
+	if (dl_se->dl_new_params && !is_dl_boosted(dl_se) &&
+	    !dl_se->dl_throttled && !dl_in_constrained_gap(dl_se)) {
+		dl_se->dl_new_params = 0;
+		update_dl_entity(dl_se);
+	}
+}
+#endif /* CONFIG_RT_MUTEXES */
+
 /*
  * This function initializes the sched_dl_entity of a newly becoming
  * SCHED_DEADLINE task.
diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
index c9111f7d1341..6220df2941fe 100644
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -432,6 +432,8 @@ static inline struct task_struct *dl_set_donor(struct sched_dl_entity *dl_se,
 	return NULL;
 }
 
+extern void dl_check_blocked_params(struct task_struct *p);
+
 /*
  * Make @dl_se its own donor. The caller holds the rq lock of its task.
  * Return the old donor to put, as dl_replace_donor() does.
diff --git a/kernel/sched/syscalls.c b/kernel/sched/syscalls.c
index 9abc31d74d4e..838508c45681 100644
--- a/kernel/sched/syscalls.c
+++ b/kernel/sched/syscalls.c
@@ -300,6 +300,12 @@ static inline void __setscheduler_dl_pi(int newprio, int policy,
 	 */
 	if (!dl_prio(newprio))
 		*old_donor = dl_clear_donor(&p->dl);
+
+	/*
+	 * Check a blocked task before rt_mutex_adjust_pi() requeues its
+	 * waiter.
+	 */
+	dl_check_blocked_params(p);
 }
 #else /* !CONFIG_RT_MUTEXES */
 static inline void __setscheduler_dl_pi(int newprio, int policy,
-- 
2.47.3

