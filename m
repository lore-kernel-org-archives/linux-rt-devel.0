Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608907;
	b=jG/AYbPORvq301L6+KycF9l1P8eW9lFv1pwpaRtU4PXI3m1L8OR56vLRrxUE9+gkRM4b
	 VnjhUd+DNvjWwwNP1Me+/uJwL77UdrUB4CDqhHjFKTfQZcelbwMuabJA9dxGAH3m3LEzt
	 t6V2Hh7Czr8QDI0W5Wka+lfX83RuZQ/amWVA91Au6qmMoc4+pCTO//DY01PVuDia5US+B
	 DthCQrJhfDQHzYzD0UnGlXDHtJwE4wvCAJCol3YUZVn1S/Iodrf0vz1W2yC8rkJfgvond
	 OT5w1q9iw92vfiu+vlsBRdSO01pscbGF3pvQQOcOz2Otg9wcc4uzFTlCm89rGG97UxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608907;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XNEZZFWWxhdO4KGGZmHfkW3zlVe4lqL/ijIvGoLB724=;
	b=lfBhx5touJQddfYoQgOzQsX4JPa6acbvmXN0PPTRLCmnfrj3A5f3e8KhteCRu6Ax5N/8
	 ENbByxUu+fSgvDQcn+7zHC7hN/1oSt/qeeipaRGyspwcdzqCDxnmaPG0yCYWyDGMaFwT0
	 GN5755yQikyrmQ9lS3INYMBtZUWF6QL15bL2mTVueCoNvHkMmCiVEjrg349B47p1e0Pq+
	 YhDeDByEfDHOXXGjdcK+NrO7i3WIPbCXdXE2sm1tYZs/gBvqdiOBfpLIP87Zm6WS9jXx5
	 Nkby3br5S0pMLKcDqQoZk5fiJd2+2tpxfpx0wVHGj3GBWtw7Bx9mFZke1s/uZwKqiUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=NE6uoT2B;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90687606A68F
	for <linux-rt-devel@lists.linux.dev>; Fri, 18 Dec 2026 15:48:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90687606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=NE6uoT2B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797608900;
	bh=XNEZZFWWxhdO4KGGZmHfkW3zlVe4lqL/ijIvGoLB724=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=NE6uoT2BzEMaheCzFkNTFH+bY2aqc4nw6ih8Iw+PMBbqBDO+JW+BijhSw6jXNmpW/
	 OsjiT9qK42CobK57PtTv6PBQy4rFBqTAaw42TcW+oHcemQr4Blf8ji3OZXjM1oM8xd
	 DtzcZ8b1Yr4gIlXsGHWwVsSVdI2d0HqkjCQmn3OfptxTDOpjCuJVtcK2bTmonZDCUn
	 jAM+26odgdQ1V4NwE2Ti6sDPiqrziqt6SPFbKtne+tDIAoUxa6fWowYcjfB4CqW7+u
	 7hm0uac4FI66wIYCH5sopn+l+FMVzir5kzYLG9agjjG61032212sCJg8JBhu6Tr/ZG
	 JCvdVRMTj8HPA==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrX9v73Pfzj6R;
	Fri, 18 Dec 2026 10:48:19 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: juri.lelli@redhat.com,
	peterz@infradead.org,
	mingo@redhat.com,
	vincent.guittot@linaro.org
Cc: tglx@kernel.org,
	anna-maria@linutronix.de,
	frederic@kernel.org,
	will@kernel.org,
	boqun@kernel.org,
	dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	luca.abeni@santannapisa.it,
	tommaso.cucinotta@gmail.com,
	mathieu.poirier@linaro.org,
	longman@redhat.com,
	ridong.chen@linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	shuah@kernel.org,
	bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	parri.andrea@gmail.com,
	m.szyprowski@samsung.com,
	kayracizmeci@gmail.com,
	weihengqiuu@gmail.com,
	linux-kernel@vger.kernel.org,
	cgroups@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	oleg@redhat.com,
	brauner@kernel.org,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Subject: [PATCH v1 02/17] sched/deadline: Do not refill a boosted owner whose donor did not change
Date: Fri, 18 Dec 2026 10:48:03 -0500
Message-ID: <9d9090f6482a287de607df7b04896ab152b70793.1797608828.git.mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797608828.git.mathieu.desnoyers@efficios.com>
References: <cover.1797608828.git.mathieu.desnoyers@efficios.com>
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

From: Juri Lelli <juri.lelli@redhat.com>

All deadline tasks share one priority value. So rt_mutex_setprio()
never returns early for a deadline task. It re-enqueues the task, with
ENQUEUE_REPLENISH when the task takes the donor of its top waiter. A
task with no deadline parameters of its own then gets the full runtime
of its donor again. The comment of rt_mutex_setprio() says that
callers only call it when the priority of the task changed.

The previous patch, "rtmutex: Do not stop the chain walk early at a
deadline task", changed that. A walk through a deadline-boosted chain
now calls rt_mutex_setprio() at every owner. So each walk refills the
boosted owners, also when their donor did not change.

Any FUTEX_LOCK_PI call on a lock of the chain starts such a walk, and
needs no privilege. A SCHED_OTHER task that loops on timed locks can
keep refilling the owners of the chain.

Fix this by skipping the re-enqueue when the priority and the donor
are both unchanged. dl_donor_unchanged() makes the same choice of
donor as the boost code later in rt_mutex_setprio(), so a change of
donor still takes effect. Update the comment of rt_mutex_setprio() to
match.

Tested on one CPU, with a SCHED_OTHER process taking a timed lock every
50us on a lock of the chain. Without this patch, the owner at the end
of the chain was re-enqueued about 45000 times in 2.5s. With it, the
owner was re-enqueued only at boost and at release, as before the
previous patch. No missed deadline was seen without this patch.

A backport of the previous patch needs this patch too.

Signed-off-by: Juri Lelli <juri.lelli@redhat.com>
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 kernel/sched/core.c | 24 ++++++++++++++++++++++--
 1 file changed, 22 insertions(+), 2 deletions(-)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 4d6353082339..0a240b7e341a 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -7831,6 +7831,22 @@ void rt_mutex_futex_post_schedule(void)
 	lockdep_assert(fetch_and_set(current->sched_rt_mutex, 0));
 }
 
+/*
+ * Would rt_mutex_setprio() leave the donor of the deadline task @p as it
+ * is? It picks the donor of @pi_task when @p has no deadline parameters
+ * of its own, or when @pi_task has the earlier deadline, and @p itself
+ * otherwise.
+ */
+static bool dl_donor_unchanged(struct task_struct *p, struct task_struct *pi_task)
+{
+	if (!dl_prio(p->normal_prio) ||
+	    (pi_task && dl_prio(pi_task->prio) &&
+	     dl_entity_preempt(&pi_task->dl, &p->dl)))
+		return p->dl.pi_se == READ_ONCE(pi_task->dl.pi_se);
+
+	return p->dl.pi_se == &p->dl;
+}
+
 /*
  * rt_mutex_setprio - set the current priority of a task
  * @p: task to boost
@@ -7840,7 +7856,8 @@ void rt_mutex_futex_post_schedule(void)
  * not touch ->normal_prio like __setscheduler().
  *
  * Used by the rt_mutex code to implement priority inheritance
- * logic. Call site only calls if the priority of the task changed.
+ * logic. When the priority of the task, and for a deadline task its
+ * donor, stay the same, it only records @pi_task as the top waiter.
  */
 void rt_mutex_setprio(struct task_struct *p, struct task_struct *pi_task)
 {
@@ -7875,8 +7892,11 @@ void rt_mutex_setprio(struct task_struct *p, struct task_struct *pi_task)
 
 	/*
 	 * For FIFO/RR we only need to set prio, if that matches we're done.
+	 * For DEADLINE the donor must match too. A chain walk calls in here
+	 * at every owner of a deadline-boosted chain, and the re-enqueue
+	 * below would replenish the owner for nothing.
 	 */
-	if (prio == p->prio && !dl_prio(prio))
+	if (prio == p->prio && (!dl_prio(prio) || dl_donor_unchanged(p, pi_task)))
 		goto out_unlock;
 
 	/*
-- 
2.47.3

