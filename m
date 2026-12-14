Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259514;
	b=NYxqMxS8CBZcTjUytxr6NoifTqAqQeV7PwS6/NF30Z+w6nsLAUFlqBGxuMPfNkUhMBx2
	 i9IzACFfd+3uUIsks7mG9wyoP//URuTqPxbWvGuFBNKoseY7Wx1TLk/JCTo7Zs+Ooz02f
	 Xq0d7Lel3LuuFoX4GO+7/H07YKQQqnK9fVAPxGGZkHS8JIBpZAeqqW6rL41aDw1W5Hjge
	 7wq2UYKG7aNm++/cIn6pXdOfmHurLzyNp6NkcnrObH9d4eKz6YgAR7JYNrn/zQ/wLyXo8
	 FPc1ZzVe7pD1u+UPTVrE8lLoVgLVjnTDkT2II3O5o/+mYabU2RXXQP4n/7fnAtDF0aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259514;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rUPeG99Xxd3KyhpyXz2IktqPAbhnNIcdE7/I7uX8U9I=;
	b=JABOrgc0zSvDa99INmqWx2VsWbTDXFRRdTL80ECE4dMlajiVfJ115ff0/nooA9+Qbugb
	 pU1Q96+ysrYAJluCh9Se09tDv+D3EL5hqlwVEXq7ZHWhLoX3M5zOIuP3jAzQBdjY0kV3H
	 MSThAGS9G7bdIk3lEBPui4IbWmkXtivpSjF4/KodChMwTOYTFFCDLB+2QWvN4JoNLn/1z
	 GpPeGx3ht0skOYnep/J39PXQgR3sPxSUEg73MFJ3LgpB97sL730w5rOUa0TzThbpcN0KB
	 n9jUv6yhg6n9wr7ML78CSXADDfDXyO3ZJQWCtDqR9xqqFq/LmJ7zPGkJrTbB9wQRBZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=AOI3PKZm;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 990AB606A6A6
	for <linux-rt-devel@lists.linux.dev>; Mon, 14 Dec 2026 14:45:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 990AB606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=AOI3PKZm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259512;
	bh=rUPeG99Xxd3KyhpyXz2IktqPAbhnNIcdE7/I7uX8U9I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=AOI3PKZmlLDqoH8l4W2NjDqVcQAr+oCktoq0TvmzcdUF9/p6RUETBPlPXAkfH2kiC
	 tCTl1ny6tCX9L9mHLgZcrv1TN5e43MjMfljAisXosHDPDOM8lNEgoDQXZMWyd0YjNa
	 VvyXa0P6V7Qu+on6R2G8a5o2ca1K35v0XLVi3U+3XKOUCf7M5Wdmm6EZte9Dkfe1eS
	 41HckFC0HxWIBzmCEjLt4sRKEum3fcZLrgVvNBF1HX0Tk0gKBEui9cHHVD0Z89xohz
	 KNfCxHEfWqAc1wLxIVzyzlkud836AXJuUQFCc0ZawnzkPvckptkyGfayhE+QbG7aDu
	 v9dRKLtKZkUNg==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2yw1FtQzgWP;
	Mon, 14 Dec 2026 09:45:12 -0500 (EST)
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
Subject: [PATCH v16 07/58] sched/deadline: Admit a returning task without the bandwidth it holds
Date: Mon, 14 Dec 2026 09:44:18 -0500
Message-ID: <3cb41dd95aaf0ff738c39689e3182dd94132c400.1797258820.git.mathieu.desnoyers@efficios.com>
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

A task that leaves SCHED_DEADLINE keeps its bandwidth in total_bw until
its 0-lag time. If it comes back before then, sched_dl_overflow()
removes that old bandwidth and adds the new one. But its admission
check passes 0 as the old bandwidth:

	if (dl_policy(policy) && !task_has_dl_policy(p) &&
	    !__dl_overflow(dl_b, cap, 0, new_bw)) {

So the new bandwidth must fit on top of the old one. The check for a
task that stays in the class does leave the old bandwidth out. When the
root domain has no room for both, sched_setattr() returns EBUSY to a
task that leaves and comes back with the same parameters.

Fix this by passing the old bandwidth to __dl_overflow() when the
inactive timer is active. This is the same condition as the one for
removing it.

The params_return_full case, which "selftests/sched: Test parameter
changes in deadline_bw_test" adds later in this series, tests this.

Fixes: 387e31300b57 ("sched/deadline: Fix the update of the total -deadline utilization")
Reported-by: Juri Lelli <juri.lelli@redhat.com>
Closes: https://lore.kernel.org/all/axAxdNEE1Q2OuxNQ@jlelli-thinkpadt14gen4.remote.csb/
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 kernel/sched/deadline.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index b2b57db2eeb6..83817d707958 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -3968,6 +3968,7 @@ int sched_dl_overflow(struct task_struct *p, int policy,
 	u64 period = attr->sched_period ?: attr->sched_deadline;
 	u64 runtime = attr->sched_runtime;
 	u64 new_bw = dl_policy(policy) ? to_ratio(period, runtime) : 0;
+	u64 old_bw;
 	int cpus, err = -1, cpu = task_cpu(p);
 	struct dl_bw *dl_b = dl_bw_of(cpu);
 	unsigned long cap;
@@ -3988,10 +3989,18 @@ int sched_dl_overflow(struct task_struct *p, int policy,
 	cpus = dl_bw_cpus(cpu);
 	cap = dl_bw_capacity(cpu);
 
+	/*
+	 * A task that comes back before its 0-lag time still holds the
+	 * bandwidth it left with. The new bandwidth replaces it, so leave
+	 * the old one out of the check, as for a task that stays in the
+	 * class.
+	 */
+	old_bw = hrtimer_active(&p->dl.inactive_timer) ? p->dl.dl_bw : 0;
+
 	if (dl_policy(policy) && !task_has_dl_policy(p) &&
-	    !__dl_overflow(dl_b, cap, 0, new_bw)) {
-		if (hrtimer_active(&p->dl.inactive_timer))
-			__dl_sub(dl_b, p->dl.dl_bw, cpus);
+	    !__dl_overflow(dl_b, cap, old_bw, new_bw)) {
+		if (old_bw)
+			__dl_sub(dl_b, old_bw, cpus);
 		__dl_add(dl_b, new_bw, cpus);
 		err = 0;
 	} else if (dl_policy(policy) && task_has_dl_policy(p) &&
-- 
2.47.3

