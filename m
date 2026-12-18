Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614212;
	b=PMyUtZFWK4cpOyWPAiBVO6GLr/oORCy60EnShB9ixIgnM86tDgtrWMMJpDYgQpRFbCBZ
	 ZYYX8zf3b+HeO7yhWWPZ6x+8hUPlU1oS5CZNjUZWNLUtkt/Q3qdj2YhqM3/i9jJ8j/HAS
	 hxclHWkG2r+BnvfqQZadyapMk9TbOR9wDeoGofjSuRA6dpMrHWrU3H4ZNkxDpCv3lUOen
	 Dg2RUF2x+1lQPIFKdq0xURcV7H68kGxVt3/hGVRMhRPJGgAZNiRfaB1F6JrOQv1W9GV+a
	 ooe/oZgPsGQ/RL6dZP/uScyM7a4LZQlda29ijWxPt5Ta5m8RMVAGl6vY16T0Mw/0S5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614212;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=875B6hnpAO2V+IiQYj4btVtdomjVG6Qsovtw8KO3zDQ=;
	b=DmPKzW9TugzSpu+kl4SobgQHohRJ7bWGwUABb0wJIAKYGWqoTNtPLryjny+aTRRUOMGb
	 7mnLJ+3BIEuz/Vd8EUfW9pBGPrR8TrckGIw++ufV7M+APd2jjpMtu5G4KFXhc9JUOcoYE
	 PuiaMNZbCEp++6aYFpRuXJt9ua5d5OM9UN/XkiVyfxBrvj01wQlCbdww3BC85NEvZXx8q
	 GUKpc3yhDIHymTDPMiR/8ndGP7T+tg1ywOmQJwsK+45Ns/LEX0Cz67/dihsvVXRy3xVW3
	 8G9aNN22/mc90scY41YMk4f1F7dsB3m3tVzkuvhwY6YMEh6fc2phm3v5ud7Efi/fS1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b="rwzl/4Np";
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9889860A2622
	for <linux-rt-devel@lists.linux.dev>; Fri, 18 Dec 2026 17:16:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9889860A2622
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=rwzl/4Np
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797614210;
	bh=875B6hnpAO2V+IiQYj4btVtdomjVG6Qsovtw8KO3zDQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=rwzl/4NpnAPlaAvm722Zu6LlouY5oXuIFBQA87+DXONG60AgUBCkcr15O2lgHOCsU
	 jgtoEcS+OVkrNBSMpELAiWAK/fOmC0QuW+0siEggqZXFSj3CsR92L8UWaeI3fCs000
	 bh7c4lfPWA+/NHlIHwaX9s9n6wmxRdQCNkAjH1M61yaJ5MR/aRXmvSoq3kzZOlx7ZU
	 SmtzAOc8N1qJ4lgbEvddQzHCzd8ajcDrx4KIoSLWk4GSaUjpGAiiR94FP3RIul6FvE
	 bCy0h1oUf7YE9Wh5u/UVhZehcvEMwHChzdsDgkLINoqr4D+FbLOrE9Am0YwgUVd+6B
	 fX12YnHbWhU7g==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrZ826YXzzj1v;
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
Subject: [RFC PATCH v17 44/51] sched/deadline: Count again a departed task that a boost brings back
Date: Fri, 18 Dec 2026 12:16:36 -0500
Message-ID: <a33f3b67c5f7fdf93d927e7534b8c2013139ef98.1797611987.git.mathieu.desnoyers@efficios.com>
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

A task that leaves SCHED_DEADLINE before its 0-lag time is a departed
task. It waits on dl_departed_list, and its root domain keeps its
bandwidth until that time. A rebuild of the root domains' accounting
clears total_bw and puts back the bandwidth of the departed tasks. Then
it walks the task list, and counts the tasks in the class. The departed
list comes from "sched/deadline: Keep departing bandwidth across a root
domain rebuild", earlier in this series. Before that patch, every
rebuild dropped the bandwidth of such a task. A boost back into the
class then left the task uncounted too.

The rebuild puts a departed task back in the root domain of the CPU
recorded with it. If that CPU is not active, dl_bw_rebuild_begin()
records another active CPU of the same root domain. If none is left,
the rebuild drops the bandwidth. The task then keeps an old dl_bw_gen,
the value of the rebuild counter when its bandwidth was last counted.
So its release removes nothing. total_bw misses the bandwidth until
the 0-lag time, and the task does not run in the class meanwhile.

But priority inheritance can boost such a task back into the class
before its 0-lag time. switched_to_dl() cancels the inactive timer, and
takes the task off the departed list. No root domain counts it in
total_bw. sched_setattr() would then admit tasks beyond the capacity of
the root domain. This lasts until the deboost, or until a wakeup, a
move or a rebuild counts the task.

A rebuild drops the bandwidth of a departed task in two cases. The
whole series closes both, but one window may be left in the first:
- No CPU of the root domain is active. dl_bw_manage() refuses to take
  offline the last CPU of a root domain that holds deadline bandwidth.
  But after dl_bw_manage() accepted the offline, sched_setattr() can
  make a task on that CPU a deadline task. "sched/deadline: Keep
  departing bandwidth across a root domain rebuild" names this window.
  If the task departs before the rebuild, the rebuild drops its
  bandwidth. This window was found by reading and not run.
- The task departs while the sched domains are rebuilt, and its
  recorded CPU goes offline. "sched/deadline: Count a task that departs
  as its CPU goes offline", later in this series, counts that task.

Fix this in dl_task_undepart(). If a rebuild dropped the bandwidth,
count it again on the CPU that the walk would pick
(dl_task_count_cpu()). The CPU of the task, task_cpu(), can be wrong.
It can be offline, or out of the mask of the task. If neither the mask
nor the cpuset of the task has an active CPU, count nothing.
dl_task_move_bw() counts the task when it moves to an active CPU.

While the walk runs, dl_bw_move_blocked() returns true for a task with
an old dl_bw_gen: it expects the walk to count the task. But the walk
counts only the tasks in the class. So no one would count a departed
task that the walk passed before the boost. The walk marks the tasks it
leaves out in dl_bw_skip_gen, and dl_bw_move_blocked() returns false
for them. Mark in the same way the departed tasks that
dl_clear_root_domains() and dl_task_depart() leave out.

This was found and checked by reading. The fix covers the window above.
The later patches of this series also build on it. They extend the
count in dl_task_undepart(), and use the marks that this patch puts on
departed tasks. So a stable tree needs this patch to take them.

Fixes: f9a25f776d78 ("cpusets: Rebuild root domain deadline accounting information")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 include/linux/sched.h   |  8 +++---
 kernel/sched/deadline.c | 56 +++++++++++++++++++++++++++++++++--------
 2 files changed, 50 insertions(+), 14 deletions(-)

diff --git a/include/linux/sched.h b/include/linux/sched.h
index a94217fa1cd2..8a07defd1a13 100644
--- a/include/linux/sched.h
+++ b/include/linux/sched.h
@@ -782,10 +782,10 @@ struct sched_dl_entity {
 	 * when the bandwidth was last counted or released. If a rebuild
 	 * dropped the bandwidth since, there is nothing to remove.
 	 *
-	 * @dl_bw_skip_gen is the value of dl_bw_gen when the walk of the
-	 * task list after a rebuild left the task out: it had no active CPU
-	 * to run on (see dl_task_rebuild_cpu()). A move of the task then
-	 * counts the bandwidth, even before the walk ends.
+	 * @dl_bw_skip_gen is the value of dl_bw_gen when a rebuild of the
+	 * accounting left the task out. Before the walk of the task list
+	 * ends, a move of the task can then count the bandwidth. So can a
+	 * boost of a departed task back into the class.
 	 *
 	 * @dl_bw_resv_cpu is a CPU of the root domain where a cpuset attach
 	 * in progress reserved room for the bandwidth, or -1.
diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index 72632fc31d89..da2fe80006d2 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -244,7 +244,8 @@ static unsigned int dl_task_count_cpu(struct task_struct *p);
  *    that was on the list. The walk counts a task in the class, and a dead
  *    task that joined the list after the clear.
  *  - Older: an earlier rebuild dropped the bandwidth. A departed task
- *    stays out. A task in the class is counted again.
+ *    stays out. A task in the class is counted again. So is a departed
+ *    task that a boost brings back into the class.
  *
  * Only equality is compared, so a wrap of the counter is harmless: a stale
  * value would need 2^32 rebuilds to compare equal again.
@@ -316,9 +317,10 @@ static inline bool dl_bw_rebuilding(void)
  * reached yet, so nothing keeps it in the root domain that admitted it. A
  * wakeup or an offline migration could put it on any CPU of its mask, and
  * count it there with no test for room. Leave it to the walk, which counts
- * it on the side that dl_bw_def records: see dl_task_rebuild_cpu(). A task
- * that the walk left out, because it had no active CPU then, can move:
- * nothing else counts it.
+ * it on the side that dl_bw_def records: see dl_task_rebuild_cpu(). While
+ * the walk runs, return false for a task that the rebuild left out, marked
+ * in dl_bw_skip_gen. The walk does not count it, so its move or a boost
+ * back into the class counts it at once.
  *
  * The answer is exact under dl_departed_lock. Without it, the answer is a
  * hint: dl_task_move_bw() tests again under the lock.
@@ -474,6 +476,8 @@ static void dl_task_depart(struct task_struct *p)
 		cpu = dl_task_count_cpu(p);
 		if (cpu < nr_cpu_ids)
 			dl_task_count_bw(p, cpu);
+		else
+			WRITE_ONCE(dl_se->dl_bw_skip_gen, dl_bw_gen);
 	}
 	list_add(&dl_se->dl_departed_node, &dl_departed_list);
 }
@@ -481,8 +485,20 @@ static void dl_task_depart(struct task_struct *p)
 /*
  * Take @p off dl_departed_list, if it is on it. @p comes back to the
  * deadline class. It keeps the CPU recorded with its bandwidth, and
- * releases that bandwidth when it leaves the class again. The caller holds
- * the rq lock of @p.
+ * releases that bandwidth when it leaves the class again.
+ *
+ * A rebuild may have dropped the bandwidth while @p was departed. No root
+ * domain counts it then, while @p runs in the class again. Count it on
+ * the CPU that the walk of the task list would pick. Leave it to others
+ * in three cases:
+ *  - While the sched domains are rebuilt, to the rebuild of the
+ *    accounting that follows.
+ *  - While the walk of the task list runs and has not reached @p, to the
+ *    walk (see dl_bw_move_blocked()).
+ *  - If neither the mask nor the cpuset of @p has an active CPU, to the
+ *    move of @p to an active CPU.
+ *
+ * The caller holds the rq lock of @p.
  */
 static void dl_task_undepart(struct task_struct *p)
 {
@@ -493,6 +509,12 @@ static void dl_task_undepart(struct task_struct *p)
 		return;
 	guard(raw_spinlock)(&dl_departed_lock);
 	list_del_init(&dl_se->dl_departed_node);
+	if (dl_se->dl_bw_gen != dl_bw_gen && !dl_bw_move_blocked(p)) {
+		unsigned int cpu = dl_task_count_cpu(p);
+
+		if (cpu < nr_cpu_ids)
+			dl_task_count_bw(p, cpu);
+	}
 }
 
 /*
@@ -4694,6 +4716,11 @@ static unsigned int dl_task_rebuild_cpu(struct task_struct *p)
  * that of the walk. A new child before cgroup_post_fork() is the
  * exception: it is still in the top cpuset.
  *
+ * Outside the walk, a cpuset change in progress can make this return a
+ * CPU of the old cpuset. The bandwidth of @p then stays in the root
+ * domain of that CPU until its release. If @p stays in the class, a
+ * wakeup, a move or a rebuild can move the bandwidth sooner.
+ *
  * Return nr_cpu_ids if neither the mask nor the cpuset of @p has an
  * active CPU. This happens to a task on isolated CPUs that all went
  * offline. The caller must disable interrupts: the mask is built in the
@@ -4983,16 +5010,16 @@ static void dl_clear_root_domains(void)
 		 * (dl_task_release_bw()).
 		 */
 		if (dl_se->dl_bw_gen != dl_bw_gen - 1)
-			continue;
+			goto left_out;
 		/*
 		 * Drop the bandwidth of a task whose CPU is inactive.
 		 * dl_bw_rebuild_begin() recorded another CPU if the root
 		 * domain that counted the task had an active one left. The
-		 * release then removes nothing. A later rebuild counts the
-		 * bandwidth again only if it finds the task in the class.
+		 * release then removes nothing. A boost of the task back into
+		 * the class counts it again (dl_task_undepart()).
 		 */
 		if (cpu < 0 || !cpu_active(cpu))
-			continue;
+			goto left_out;
 		dl_b = dl_bw_of(cpu);
 		raw_spin_lock(&dl_b->lock);
 		__dl_add(dl_b, dl_se->dl_bw, dl_bw_cpus(cpu));
@@ -5003,6 +5030,15 @@ static void dl_clear_root_domains(void)
 		 */
 		dl_record_bw_cpu(dl_se, cpu);
 		WRITE_ONCE(dl_se->dl_bw_gen, dl_bw_gen);
+		continue;
+left_out:
+		/*
+		 * Mark the task, so that dl_bw_move_blocked() lets a boost
+		 * back into the class count it at once. The walk counts only
+		 * the tasks in the class, so it can pass this task before the
+		 * boost.
+		 */
+		WRITE_ONCE(dl_se->dl_bw_skip_gen, dl_bw_gen);
 	}
 }
 
-- 
2.47.3

