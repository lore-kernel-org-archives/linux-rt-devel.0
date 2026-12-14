Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259520;
	b=raeMwRvJEruNZjpDyke+efksNGdcH+Ku+Je4gPMFMCTTPLzt7fqa4z8tq9NvI4iQvwp1
	 +Dc+OwjjnRqUUVJGq0PNyoETB8OOk0obtL65LUu1u+mKfNj560O2NcgRZ/S5v9jfHx0eq
	 mVpVZS+AFkihIt39nKAZueaINr95oZnAVV6hiNeg987wXA0TcNQNPEYD72Qt/QGA8ddxl
	 TyidNK+r4xwv5igj0MvaQQ3OdK2Z8Lb+R1kg16/5Gx6P9TFPy3p0+9NBtjVPJ5rj57AHm
	 iRky8PP276kW1lXGGSeLQvr9p51VTwPJWN0yHWTfG66A6Dz9vf+TxWy4QEr/Jxzrlew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259520;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YkujPIrwKLEchSaQu0mTv1Rl9tuXE5RcKK6nxNeo9bg=;
	b=jJ/Ddt2lPYjCMrSunL5T9bp5HSLDsVyIBMW+en0UWyoNOBTqYMIji51XLyvAad7GNTdz
	 UDYPA+S7LLzGD1oLqGKrg47GSDS8Z48TtIxYJZP4/O684vsgaxU478Jw9xqbIshLBGHgg
	 PS7AMMHLmNZzRPjWyMRg3q/vEnv/xr3a1EjHFmJoRc8jqTnfAEi7B4niHdMjMMFM2kyyY
	 buXRspDCF6j3bKLMHRm92+joehDMOAC21WCHRhBYmQbI5zizk8/IiqOIALBRYf3xalmTn
	 7tK4wC/W/9eW4oYxKCcAzPjX8yYPyNN+QlGACdWJilinYBhayJnr5iJDxmPANvEqwiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=d03ZwUNz;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F5C3606AB5E
	for <linux-rt-devel@lists.linux.dev>; Mon, 14 Dec 2026 14:45:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F5C3606AB5E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=d03ZwUNz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259515;
	bh=YkujPIrwKLEchSaQu0mTv1Rl9tuXE5RcKK6nxNeo9bg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=d03ZwUNzikhuCVTWorX1XUAs++3ScorCYb1DgoTaS3kEvDUTyQd6h2aX4PFFcp0sL
	 EZMfA+0LkUitr2b0RXimtDfN5EAiiYKQuo5loF019o/Dit3SM4LjnnZ3P2OYts9Szb
	 fySSZSw5yTqbBn1+Ilngje9KfKxkNKAMXhUdGPZkUdEMR4L/L31loGWBwAWr9jiQsc
	 tyTMG6oDiZR1Jsp13LUW8rKXebBgtZ4s60VxddqfzVRnY231I6JNx5qzkncqV987h2
	 yLIwixx+odtFGdSFXMWO8IGIovO7U1nQfn0YAqkMY4WKWXNls9OuZDNYAwpf8ITDEx
	 T5IKQthrHLbJg==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2yz1tBJzgNP;
	Mon, 14 Dec 2026 09:45:15 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: juri.lelli@redhat.com,
	peterz@infradead.org,
	mingo@redhat.com,
	vincent.guittot@linaro.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	tglx@kernel.org,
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
	brauner@kernel.org
Subject: [PATCH v16 24/58] cgroup/cpuset: Give back the bandwidth an attach did not move
Date: Mon, 14 Dec 2026 09:44:35 -0500
Message-ID: <70616c48fe3ea7b87746ae6ba209f32c19859643.1797258820.git.mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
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

A cpuset attach moves the bandwidth of a deadline task in two steps.
cpuset_can_attach() is the last step where an attach can fail. So it
reserves the bandwidth in the destination root domain. Then
cpuset_attach() moves the task, and set_cpus_allowed_dl() frees its
bandwidth in the root domain it leaves. This split comes from
commit 7f51412a415d ("sched/deadline: Fix bandwidth check/update when
migrating tasks between exclusive cpusets").

This assumes that each task is still a deadline task when it moves.
But a task can leave SCHED_DEADLINE between the two steps. "sched: Make
deadline policy changes wait for a cpuset attach" makes sched_setattr()
wait. sysrq-n cannot wait: normalize_rt_tasks() changes the policies
under tasklist_lock, and cannot sleep. The task then moves as a normal
task, without set_cpus_allowed_dl(). Its part of the reservation stays
in the total_bw of the destination, until the next rebuild of the
accounting. The destination can then refuse deadline tasks that would fit.

Fix this by counting in sum_moved_dl_bw what set_cpus_allowed_dl()
moves, under the rq lock. The dl_task() test of cpuset_attach_task()
does not take that lock, so the task can leave the class after it.
clear_attach_data() frees the rest of the reservation at the end of the
attach.

The move_normalized case of deadline_bw_test writes 'n' to
/proc/sysrq-trigger while a process moves into a one-CPU partition
root. The process has a sleeping deadline thread of 30%. In 2 guests
of 8 CPUs, the case failed without this patch and passed with it. That
run was on an earlier version of this series.

Fixes: 7f51412a415d ("sched/deadline: Fix bandwidth check/update when migrating tasks between exclusive cpusets")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 include/linux/sched.h           |  3 ++-
 kernel/cgroup/cpuset-internal.h |  2 ++
 kernel/cgroup/cpuset.c          | 35 +++++++++++++++++++++++++--------
 kernel/sched/core.c             | 13 ++++++++----
 kernel/sched/deadline.c         |  4 ++++
 kernel/sched/sched.h            |  2 ++
 6 files changed, 46 insertions(+), 13 deletions(-)

diff --git a/include/linux/sched.h b/include/linux/sched.h
index cd511b555b04..e49975eca0d3 100644
--- a/include/linux/sched.h
+++ b/include/linux/sched.h
@@ -1971,7 +1971,8 @@ extern void __set_cpus_allowed_force(struct task_struct *p, const struct cpumask
  */
 extern int set_cpus_allowed_ptr(struct task_struct *p, const struct cpumask *new_mask);
 extern int set_cpus_allowed_bw_reserved(struct task_struct *p,
-					const struct cpumask *new_mask);
+					const struct cpumask *new_mask,
+					u64 *moved);
 extern int dup_user_cpus_ptr(struct task_struct *dst, struct task_struct *src, int node);
 extern void release_user_cpus_ptr(struct task_struct *p);
 extern int dl_task_check_affinity(struct task_struct *p, const struct cpumask *mask);
diff --git a/kernel/cgroup/cpuset-internal.h b/kernel/cgroup/cpuset-internal.h
index bf847953c78d..a15e6b77d764 100644
--- a/kernel/cgroup/cpuset-internal.h
+++ b/kernel/cgroup/cpuset-internal.h
@@ -170,6 +170,8 @@ struct cpuset {
 	int nr_migrate_dl_tasks;
 	/* DL bandwidth that needs destination reservation for this attach. */
 	u64 sum_migrate_dl_bw;
+	/* The part of sum_migrate_dl_bw that the attach moved. */
+	u64 sum_moved_dl_bw;
 	/*
 	 * CPU used for temporary DL bandwidth allocation during attach;
 	 * -1 if no DL bandwidth was allocated in the current attach.
diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index 7fb44094c31f..32df5768fb34 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -3139,9 +3139,9 @@ static int cpuset_reserve_dl_bw(void)
 }
 
 /*
- * Clear the attach related data in the source or destination cpuset. On a
- * cancel (@cancel is true), free the bandwidth that cpuset_reserve_dl_bw()
- * reserved.
+ * Clear the attach related data in the source or destination cpuset.
+ * Free the part of the reservation that the attach did not move: all of
+ * it if @cancel is true.
  */
 static void clear_attach_data(struct llist_head *head, bool cancel)
 {
@@ -3151,10 +3151,23 @@ static void clear_attach_data(struct llist_head *head, bool cancel)
 	llist_for_each_entry_safe(cs, next, lnode, attach_node) {
 		init_llist_node(&cs->attach_node);
 		if (cs->nr_migrate_dl_tasks) {
-			if (cancel && cs->dl_bw_cpu >= 0)
-				dl_bw_free(cs->dl_bw_cpu, cs->sum_migrate_dl_bw);
+			/*
+			 * A task that left SCHED_DEADLINE before the attach
+			 * moved it used no part of the reservation. Free that
+			 * part here. The task releases its bandwidth in the
+			 * source root domain, as any task that leaves the
+			 * class does.
+			 */
+			if (cs->dl_bw_cpu >= 0) {
+				u64 bw = cancel ? cs->sum_migrate_dl_bw :
+					 cs->sum_migrate_dl_bw - cs->sum_moved_dl_bw;
+
+				if (bw)
+					dl_bw_free(cs->dl_bw_cpu, bw);
+			}
 			cs->nr_migrate_dl_tasks = 0;
 			cs->sum_migrate_dl_bw = 0;
+			cs->sum_moved_dl_bw = 0;
 			cs->dl_bw_cpu = -1;
 		}
 	}
@@ -3316,10 +3329,16 @@ static void cpuset_attach_task(struct cpuset *cs, struct task_struct *task)
 	 * can_attach beforehand should guarantee that this doesn't
 	 * fail.  TODO: have a better way to handle failure here
 	 */
-	if (reserved)
-		WARN_ON_ONCE(set_cpus_allowed_bw_reserved(task, cpus_attach));
-	else
+	if (reserved) {
+		u64 moved;
+
+		/* @task may have left SCHED_DEADLINE: count only what moved. */
+		WARN_ON_ONCE(set_cpus_allowed_bw_reserved(task, cpus_attach,
+							  &moved));
+		cs->sum_moved_dl_bw += moved;
+	} else {
 		WARN_ON_ONCE(set_cpus_allowed_ptr(task, cpus_attach));
+	}
 
 	if (cpuset_v2() && !attach_ctx.mems_updated)
 		return;
diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 94c22fc40ad2..ee18a985316e 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -3303,17 +3303,22 @@ EXPORT_SYMBOL_GPL(set_cpus_allowed_ptr);
 /*
  * Set the affinity of @p to @new_mask, as set_cpus_allowed_ptr() does.
  * Also move the deadline bandwidth of @p to the root domain of
- * @new_mask. The caller must have made room for it there. Return 0 on
- * success, or a negative error code.
+ * @new_mask. The caller must have made room for it there. Set @moved
+ * to the bandwidth moved, 0 if none. Return 0 on success, or a negative
+ * error code.
  */
-int set_cpus_allowed_bw_reserved(struct task_struct *p, const struct cpumask *new_mask)
+int set_cpus_allowed_bw_reserved(struct task_struct *p,
+				 const struct cpumask *new_mask, u64 *moved)
 {
 	struct affinity_context ac = {
 		.new_mask  = new_mask,
 		.flags     = SCA_DL_BW_RESERVED,
 	};
+	int ret;
 
-	return __set_cpus_allowed_ptr(p, &ac);
+	ret = __set_cpus_allowed_ptr(p, &ac);
+	*moved = ac.dl_bw_moved;
+	return ret;
 }
 
 /*
diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index 969b4c3ffb9f..35af8fb9ad73 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -3759,6 +3759,9 @@ static void set_cpus_allowed_dl(struct task_struct *p,
 	 * set_cpus_allowed_bw_reserved(). Without SCA_DL_BW_RESERVED, the
 	 * bandwidth stays where it is counted until the next rebuild of
 	 * the accounting.
+	 *
+	 * Report in @ctx the bandwidth moved. cpuset_attach_task() tested
+	 * dl_task() without the rq lock, so it counts only what this reports.
 	 */
 	if ((ctx->flags & SCA_DL_BW_RESERVED) &&
 	    dl_task_needs_bw_move(p, ctx->new_mask)) {
@@ -3788,6 +3791,7 @@ static void set_cpus_allowed_dl(struct task_struct *p,
 		cpu = cpumask_any_and(ctx->new_mask, cpu_active_mask);
 		p->dl.dl_bw_cpu = cpu < nr_cpu_ids ? (int)cpu : -1;
 		WRITE_ONCE(p->dl.dl_bw_gen, dl_bw_gen);
+		ctx->dl_bw_moved = p->dl.dl_bw;
 	}
 
 	set_cpus_allowed_common(p, ctx);
diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
index c492de6ccc3c..464def62b9e5 100644
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -2807,6 +2807,8 @@ extern const u32		sched_prio_to_wmult[40];
 struct affinity_context {
 	const struct cpumask	*new_mask;
 	struct cpumask		*user_mask;
+	/* Out: the deadline bandwidth moved to the new root domain. */
+	u64			dl_bw_moved;
 	unsigned int		flags;
 };
 
-- 
2.47.3

