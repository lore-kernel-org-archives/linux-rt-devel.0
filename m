Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608909;
	b=O563faS7DRXkoetW9KffR9at/Nkq+CCSJeGygOAcojkvrvgmuYk8IYyPjJkPUW4AWBEo
	 QiyNkNy69HmJqgXZFh7WtlgMu/QZ+VAVfD9U1aWAMXa2RtTpuHva+iWrAN9F05dfCvgU/
	 mM6fPvnyBZwhm8fJIqcdzp+4rt3YigHZlZIv74295iBRDuSe2UfWevJkWi/arOkT8oTMS
	 rbM6cFHatpgYiDuFX3rxYA0aOJOrepQsAFHuN95u4wqMDTkgG4NgN8SLWRJF8Tz3IByz+
	 dS6ZWPfqNVzgWb+X+3OOSx+2xuD+wes1p1ufv9kwLmNOARaxdlkg+GA2/vrBlxmZPQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608909;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mVkIVN9CvKcsjFDbWW5keTZlxbXYKc/3poM8g/mWVh8=;
	b=XSnSrCeTOUM+vz2LLsn8jr4zxGzDRvAKA7P83bnTfHSce2MHBZV6i5fO7ebDvNm6lPrN
	 bxLd6JmS+2uqJHENKYz9jGMzgcI/KVG3Qbvs8kd39oeId4UYfNQ+7w0aVP6TEPt/Rw/gU
	 D4p/LpQ9lUPHJZerrxx70p8p/6/gS+lu8vZFv94yQNkA7aLhtMvIlRBFUj6oD8NlshwFt
	 ihcfxdnzQ6OgzebpTBywTy2PdvVWmn2JksTScD1WPda/aGvtsl1yqyLlid006MqKcvlLI
	 rK8lOozBFV0K7fLRihz89Z+yBBOgT09hg4i4P5EHZXqi0EK45HRPQ+H6wvF7Q0Hu4OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=Emmi72TY;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20C51606A6B3
	for <linux-rt-devel@lists.linux.dev>; Fri, 18 Dec 2026 15:48:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20C51606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=Emmi72TY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797608900;
	bh=mVkIVN9CvKcsjFDbWW5keTZlxbXYKc/3poM8g/mWVh8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Emmi72TYHRbfZCE6oKvWuJI2A0vcBiNtAS4eyJfB1wexQnZLOratUh9UcH1Y9zKxz
	 MOaEx4gD9zPFS3I2GyZ6FBKVMHeUhpDTcCmvEFtbg1I9iXCPY90DXB4QyjY1Jh32x8
	 bs/pO08J3/dY+3RpCwGgaow12wBC0kyLDvNErfePdT0Urcc4HP4b+rmC0FRfORuv6B
	 9FyaP5/4s8+2wOaqkeBJ6GU0KfGeEefZ9yh/vPT92dVX1iq+Snickct4K8hC22Kx0+
	 kxYFgAeuGlCPnAVOuikLGviK02ZmKMGCu8dJpCkqOyF44jyOATxRl8KNdoPvL1946u
	 Acq7V5wUsQVSA==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrX9w3v1Czh62;
	Fri, 18 Dec 2026 10:48:20 -0500 (EST)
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
Subject: [PATCH v1 05/17] sched/deadline: Do not refill a task whose timer was armed again
Date: Fri, 18 Dec 2026 10:48:06 -0500
Message-ID: <ba3172bdd5f8cedbe0dfa9a674bb650b1db5972f.1797608828.git.mathieu.desnoyers@efficios.com>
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

dl_task_timer() can wait for the rq lock while the task it serves runs.
A boosted task can wake up in that time. enqueue_task_dl() lifts its
throttle and tries to cancel the timer. This fails, because the handler
already runs. The task then runs, is deboosted and is throttled
again. That throttle arms the timer again, for the next period of the
task.

The handler then takes the rq lock and finds a throttled task, so it
refills it. The task gets runtime before its next period, and runs more
than its bandwidth.

Fix this by returning early in dl_task_timer() when the timer is queued
again. The new expiry handles the task.

This case was found by reading. No test covers it.

Fixes: feff2e65efd8 ("sched/deadline: Unthrottle PI boosted threads while enqueuing")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 kernel/sched/deadline.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index 17256b5c431a..7a9deb9a755d 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -1346,6 +1346,14 @@ static enum hrtimer_restart dl_task_timer(struct hrtimer *timer)
 	p = dl_task_of(dl_se);
 	rq = task_rq_lock(p, &rf);
 
+	/*
+	 * The timer was armed again while this handler waited for the rq
+	 * lock: the task ran and was throttled again. A refill now would come
+	 * before its next period. Leave the task to the new expiry.
+	 */
+	if (hrtimer_is_queued(timer))
+		goto unlock;
+
 	/*
 	 * The task might have changed its scheduling policy to something
 	 * different than SCHED_DEADLINE (through switched_from_dl()).
@@ -2645,7 +2653,9 @@ static void enqueue_task_dl(struct rq *rq, struct task_struct *p, int flags)
 			/*
 			 * The replenish timer needs to be canceled. No
 			 * problem if it fires concurrently: dl_task_timer()
-			 * ignores a boosted task that is queued.
+			 * ignores a boosted task that is queued, and leaves
+			 * a task whose timer was armed again to the new
+			 * expiry.
 			 */
 			cancel_replenish_timer(dl_se);
 			dl_se->dl_throttled = 0;
-- 
2.47.3

