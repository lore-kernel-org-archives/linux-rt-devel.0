Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608908;
	b=Iajd3JFfiJUm9dmo341EARR/uhz0nclcXKpYV+EdmvLdFoFsN5uZ040yNJzsZBXF4nXT
	 OpPSpdPh1xxVywlMYXPHmpMM4MRSNC7ja5XvMnrThMdYMwQysnKPY12KqrxXaS+Y1XsBX
	 jdf/nvDL7QhR6x72aqjbwhqSuXFCae5RLYvG7qmA8bvb6Mj+B2FqIDEQwzlpTFMea8bNF
	 k07OSxCuA4WKMD4y/lDV4TBTxt3tOTrY6m+uMHdO4hxIFZSD+F6Zme8coMLpNsUh+sZ6U
	 QLx7EBW52cKY1Pqmpum/K9yJ8/zuXJs2RCkn4S/kVD5WdYRKY3nf5C17sstQjPZGESw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608908;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GFyrupaOTl7XAmWNDsEdbDeuhPJUPxD+FlPk74b2gOw=;
	b=0aOrk6h0o4Qp0lPFvGBryUSY/QxbvKDTzymPpADt57FHHEkMcWXwKSaB02O3/00PXt1/
	 gSAfjUE4C35DvNRpnnaCinVLMIYN7FjEAFqQkAM23oIQHwkG03n7X4SK6zNVvpFa0GyBF
	 IXzhCngpFAWtlJ1Md9lCWmftowTStgrlzdDl0HZjUReyTUUrPRKXB6s1O7UEjfSjXTFB0
	 oIVW+TNSwRgEGCjlabFhl0iZGVr5lG8m+mjZ/Xyq91tPkf6YATQ57VijOrdHgHIUPqq9g
	 Nxdr6xZKQkGb2CsNeEm39WhaIYTJqqRXZj84tqH0mXcwJJbHnAMNgReyONe+Q3jmU+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=QgbedNxG;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C20B7606A69F
	for <linux-rt-devel@lists.linux.dev>; Fri, 18 Dec 2026 15:48:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C20B7606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=QgbedNxG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797608901;
	bh=GFyrupaOTl7XAmWNDsEdbDeuhPJUPxD+FlPk74b2gOw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=QgbedNxGPQ4hREJ+g8KGSyt3ne+DF3PU9LCRAkjS97dadEGYWaFPuyLUozxuPorHq
	 WIQGXsDSJy9z719qECwNINdaVl6PHQKeEsmlu+tFKXiwkq2m2vzqpZ9w0hPloNBZv6
	 b6KtkBDSIyWoi1gyZFeZ8pLcMijEQxHCg/mgl1FB9JzZmUJrvd8xpPnaka6Ox8R+VB
	 0mBO+z/UniyiM9Hm7VhZObH/Gfnd9a3rsZJI5wiZNv6ymY0m43KwkzCPjsvPcg0ug2
	 BVeZSahUxbq8lrNySGRkg/bh0SweUEZlpsDPhOh/bxMaNzTX9ZK2RIVDz4gcnQ6D5m
	 FUikisAa1YITw==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrX9x1kvtzj1r;
	Fri, 18 Dec 2026 10:48:21 -0500 (EST)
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
Subject: [PATCH v1 09/17] sched/deadline: Admit a returning task without the bandwidth it holds
Date: Fri, 18 Dec 2026 10:48:10 -0500
Message-ID: <90edd99c05eaa786d02caec9ddad8aacc91c5f20.1797608828.git.mathieu.desnoyers@efficios.com>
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

params_return_full tests this. "selftests/sched: Test returns and
parameter changes in deadline_bw_test", at the end of this series, adds
it.

Fixes: 387e31300b57 ("sched/deadline: Fix the update of the total -deadline utilization")
Reported-by: Juri Lelli <juri.lelli@redhat.com>
Closes: https://lore.kernel.org/all/axAxdNEE1Q2OuxNQ@jlelli-thinkpadt14gen4.remote.csb/
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Reviewed-by: Juri Lelli <juri.lelli@redhat.com>
Cc: stable@vger.kernel.org
---
 kernel/sched/deadline.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index 11e62e5b10d6..deeafebdafd6 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -3974,6 +3974,7 @@ int sched_dl_overflow(struct task_struct *p, int policy,
 	u64 period = attr->sched_period ?: attr->sched_deadline;
 	u64 runtime = attr->sched_runtime;
 	u64 new_bw = dl_policy(policy) ? to_ratio(period, runtime) : 0;
+	u64 old_bw;
 	int cpus, err = -1, cpu = task_cpu(p);
 	struct dl_bw *dl_b = dl_bw_of(cpu);
 	unsigned long cap;
@@ -3994,10 +3995,18 @@ int sched_dl_overflow(struct task_struct *p, int policy,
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

