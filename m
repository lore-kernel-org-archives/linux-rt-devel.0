Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608908;
	b=jBzAxeuhXysT2GFBeETnrR2Qt9Qx7/lTkmp2NXajDuElvvhUHU0Fzh50Zv9N9icTDkn3
	 N+4uNt0cZrGXKQ4bWgKdLOqLu2PJ1FvB5lxFrAF55vPK+rsHVbh/BDAqQCaEywCrlsFJy
	 tA8EpAIVDasvniGhcZ7ouiXRbe36I/GAr53jX/nHsl/a1vHlwh6ScrQvt+EWAPcbsLH55
	 zRQggn+3NaJsbwG3zP2HSV6qZj2y27xGNDJqSNfU4A2PgvPQGhruQbttXhyS0w4wNCOtA
	 Vq2W0icKryfb2gb2fA/vm1BGtpRyt5Tz/0o7BCAENaq5PwY8KXf892Xb3SsBUyDsYfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608908;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nfnmMScs52uZ02n/8lcVpO/kSkoY+QTjdjkIC9suS9U=;
	b=coOewdKNdBMPnD8RiOFz3iv1KXzaqIZedrVpUUK/FHLah7fYjHkIdsO8CXBh8mugeZQ0
	 Zj7C650PQEwCu5RmKoiYDUsX9rbxD7nXIsGiDV+a+YLACTqDPlsI6YZP1gvcuw5JkYu6G
	 xPyA6jIOllh4hbPtFJhElK/6+Heq4rGAOO0ltvJUHJKjIXPHzoOIybeR0fIRNTpqBJbb2
	 x48oPbyXN7a3PjVeNFkLFE6mggCGRr709dI86XWMs55VqECUv/K9r0li0vtapeqGAZKOf
	 Rx3+VF3UV1yO/hD0icqTVmCWI+OTG10wKIxOEe9EOtQaEXmksKzyfcMxicaFudcy5QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=phqbSZt2;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B77BD606A33F
	for <linux-rt-devel@lists.linux.dev>; Fri, 18 Dec 2026 15:48:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B77BD606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=phqbSZt2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797608902;
	bh=nfnmMScs52uZ02n/8lcVpO/kSkoY+QTjdjkIC9suS9U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=phqbSZt2ohDjeUofMuJRn8GKOfwtvokBTp76K5TA/a1AziJ0bD837yuALWcir+O9M
	 HZr8OW4aOvA/8/8/7wKKBGvwJEWPzmsgZbXcpmjDikrgx9+QU7ZdkD007WUAYFFpzY
	 0YFV8CiSQQ03N8OSoinHypYQPHcbtior6L9sLxFCA50ziWrPTo5KFV/hOma+g90vxf
	 3j4J1KP9lVNBjpibisAIPL4vCEVrQdWgucnZuw06LL9uKDLHT47XHFqnQcESht2Qgf
	 rvLeDp1ubSk4DBvVaHNJYtr1BLSTXCMesHnmyy7+s44CufPXAzaNH1+UfDtgw5XYZa
	 XHMeFglasvqyA==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrX9y0yKLzjBV;
	Fri, 18 Dec 2026 10:48:22 -0500 (EST)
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
Subject: [PATCH v1 14/17] sched/deadline: Check the runtime of a task that comes back runnable
Date: Fri, 18 Dec 2026 10:48:15 -0500
Message-ID: <a096ad68b36d5c4863535432167329c458fcc474.1797608828.git.mathieu.desnoyers@efficios.com>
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

Commit a649f237db18 ("sched,dl: Fix sched class hopping CBS hole")
keeps the runtime and the deadline of a task that leaves
SCHED_DEADLINE. A task that comes back before its deadline goes on with
them. So leaving the class and coming back gives no new runtime.

But the task can come back with new parameters. If it is asleep, its
wakeup checks the runtime left against them, with dl_entity_overflow().
If it is runnable, enqueue_dl_entity() starts a new period only if the
deadline has passed. The runtime left is not checked.

So a task can come back with a smaller runtime, and still run on the
old one. Admission control counts only the new one. Juri Lelli found
this case. On v7.4-rc2, a task of 50ms every 100ms came back through
SCHED_OTHER with 10ms every 100ms. It ran 39ms of the next 100ms.

Fix this by applying the wakeup rule to a task that enters the class
runnable, with update_dl_entity(). It starts a new period, or reduces
the runtime of a constrained task, if the runtime left does not fit the
new parameters. The task gets no more than a wakeup would give it.

The return_running_new_params case, added to deadline_bw_test at the
end of this series, tests this. It fails on v7.4-rc2 and passes with this
patch. The return_asleep_new_params case tests the wakeup, and passes on
both.

Before v6.19, trees do not have commit 637b0682821b ("sched: Fold
sched_class::switch{ing,ed}_{to,from}() into the change pattern"). They
have no ENQUEUE_CLASS. There, enqueue_dl_entity() cannot tell a task
that enters the class runnable from a change within the class. A
backport needs the check in switched_to_dl() instead. switched_to_dl()
runs after the enqueue. So the task must be dequeued and enqueued
again around update_dl_entity(), as its deadline can change.

Fixes: a649f237db18 ("sched,dl: Fix sched class hopping CBS hole")
Reported-by: Juri Lelli <juri.lelli@redhat.com>
Closes: https://lore.kernel.org/all/avHvPjz4dL0zNyGb@jlelli-thinkpadt14gen4.remote.csb/
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Reviewed-by: Juri Lelli <juri.lelli@redhat.com>
Cc: stable@vger.kernel.org
---
 kernel/sched/deadline.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index 673d62daf727..77a5e2eaa60b 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -2621,6 +2621,14 @@ enqueue_dl_entity(struct sched_dl_entity *dl_se, int flags)
 		update_dl_entity(dl_se);
 	} else if (flags & ENQUEUE_REPLENISH) {
 		replenish_dl_entity(dl_se);
+	} else if ((flags & ENQUEUE_CLASS) && !is_dl_boosted(dl_se)) {
+		/*
+		 * Check the runtime left against the new parameters, as a
+		 * wakeup does. The task enters the class runnable. It may come
+		 * back before its deadline, with the runtime left from older
+		 * parameters.
+		 */
+		update_dl_entity(dl_se);
 	} else if ((flags & ENQUEUE_MOVE) &&
 		   !is_dl_boosted(dl_se) &&
 		   dl_time_before(dl_se->deadline, rq_clock(rq_of_dl_se(dl_se)))) {
-- 
2.47.3

