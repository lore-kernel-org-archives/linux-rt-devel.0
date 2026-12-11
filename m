Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008640;
	b=R+sGRuYSF6GHOQHA9q+2Yrzx1hXK6uJclgVluyGuOI5g1ea8oSWKD8Gof5CI5RqlTxTg
	 EnZdt6fijjztrKMSyC6sQOnuizNDMTBGYVPXX8R6FE+sbJ4P9c5BLXKsY9a7eTnNWJV0q
	 f6DUcvFq6WjMM9WTzD9b5hTsEEx//92Uzv3TLxvYC5hcFJVL5M7EeWCqlxRuKsRBEclXC
	 Ze938UxpWQ2PKQjecfbn6PCt7kRQ5f+GOMfInxb8127xFFV7x0+E1Dh2NNza5aK9hMQsD
	 cE3MOdQSJ8OVPnheoTHZgvQnISssCvoFku/vMhDDkMNdTYUt5Whw3i09hP7el48GFHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008640;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bnfjzVskv4qu3vsmTtnDOueYgO0+0TJaFf/eG88DRpM=;
	b=W5nMpCNXgmeggW1kY0sJMaSBzRSuvnuVpTm5baXuCovpW1xqTnG7NTZjh2Wrtz2st93a
	 11iGNbnMJn2WWn1u5DLB4EpCF1Jq80KsKVT94B6dd9B22NIpCoZpfXcRRyH2hgQwpLWxa
	 HLUIrjApTZIA893Cq3+qxdbTBUEORW+fKgZbUKUatQr+TSNt+VBVQW+bhqQ7KD7irhG1L
	 ClMoK9s+NUFFmnBQ7gHjo1lL4fcHXBIwKGbhUVqfG2x49UtCL7TmG43yhhoxoyZgwM8Zc
	 AjyuK2LjM6cXzNZSeQ5bDCP2tpRWbXX/P5gMPdYuq2nS4iOQLhW7Baen7SJKJrG4Rdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=FglkvotT;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38CE06071F3A
	for <linux-rt-devel@lists.linux.dev>; Fri, 11 Dec 2026 17:04:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38CE06071F3A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=FglkvotT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797008627;
	bh=bnfjzVskv4qu3vsmTtnDOueYgO0+0TJaFf/eG88DRpM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=FglkvotTBuyFeIURdTeyD4a/XB4tX3Qu37gAnsP+fLKZOlca73SK84jC4Skcq8vIj
	 nGo89ByQ7xS9TL8cznhz9Su3mCFGDsq9dsCxfa0bJvrE7PaE0I+32Gh4VDirX2ZhHM
	 m8v1GZTvev6WXT1YBeqNKozMYF8j0fQMN4a1QhI1QQAN8nGMu9Lzzs/+PBce0OptFu
	 rVbGyDoMyr2a5u4pbzdir9+Oj/d7Adzimm0nGBbawEOLAzHizQ8HQ+RH8qdVPcuHoX
	 C71dYyL23jEoAsUys/Rhc/sNgSNkMYp98DBvnW+F79lYXwj5v+2gAAa58ZvFqmZrQd
	 gCGszxvVxVLqQ==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jmGBC15g9zdqH;
	Fri, 11 Dec 2026 12:03:47 -0500 (EST)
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
Subject: [PATCH v15 55/58] sched/deadline: Warn when a runqueue keeps the bandwidth of a task
Date: Fri, 11 Dec 2026 12:03:30 -0500
Message-ID: <1e41ef3f2091f5197f9822e4da2bdab9af5c68ee.1797008330.git.mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797008330.git.mathieu.desnoyers@efficios.com>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com>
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

The this_bw of a runqueue counts the bandwidth of each task whose
dl_bw_oncpu is set. add_rq_bw() sets the flag and sub_rq_bw() clears
it. A task out of the class must not have the flag set: when it leaves
the class, its bandwidth comes off this_bw.

Two states would leave a bandwidth in this_bw for ever:

- A task out of the class still has its flag set, and moves to another
  CPU. Only the deadline class takes the bandwidth off the old
  runqueue: dequeue_task_dl() for a queued task, and
  migrate_task_rq_dl() for a waking one. A task of another class
  calls neither.
- The flag is still set when task_non_contending() or
  inactive_task_timer() releases the total_bw of a task. They then
  call dl_release_params(), which clears both the flag and dl_bw.
  sub_rq_bw() can then no longer remove it from this_bw.

Without a check, a test sees such a leak only later, as a this_bw
which does not return to its starting value. It cannot tell which
path leaked.

Warn about the first state in set_task_cpu(). Warn about the second
in task_non_contending() and inactive_task_timer(), before they call
dl_release_params().

The check in set_task_cpu() runs with CONFIG_PROVE_LOCKING only, as
assert_balance_callbacks_empty() does. It reads p->dl, a cache line
which the migration of a task of another class does not touch
otherwise.

No warning fires in the selftests of this series, run with
CONFIG_PROVE_LOCKING.

A review of the accounting code by an LLM suggested these checks.

Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
---
 kernel/sched/core.c     | 9 +++++++++
 kernel/sched/deadline.c | 4 ++++
 2 files changed, 13 insertions(+)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index ce58277538c6..a6bc78d711cd 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -3534,6 +3534,15 @@ void set_task_cpu(struct task_struct *p, unsigned int new_cpu)
 	 */
 	WARN_ON_ONCE(!cpu_online(new_cpu));
 
+	/*
+	 * Only the deadline class takes a bandwidth off the this_bw of the
+	 * old runqueue. So a task out of the class must not count in it.
+	 * Check it with CONFIG_PROVE_LOCKING only: the migration of a task
+	 * of another class does not read p->dl otherwise.
+	 */
+	WARN_ON_ONCE(IS_ENABLED(CONFIG_PROVE_LOCKING) &&
+		     !dl_task(p) && p->dl.dl_bw_oncpu);
+
 	/*
 	 * Proxy execution can move a blocked task's scheduling context to any
 	 * CPU without moving its migration-disabled execution context. The
diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index f0c169ff7e09..9db9c5170f24 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -963,6 +963,8 @@ static void task_non_contending(struct sched_dl_entity *dl_se, bool dl_task)
 			if (!dl_task || READ_ONCE(p->__state) == TASK_DEAD) {
 				if (dl_task && READ_ONCE(p->__state) == TASK_DEAD)
 					sub_rq_bw(dl_se, &rq->dl);
+				/* this_bw must no longer count dl_bw. */
+				WARN_ON_ONCE(dl_se->dl_bw_oncpu);
 				dl_task_release_bw(p);
 				cancel_replenish_timer(dl_se);
 				dl_release_params(dl_se);
@@ -2883,6 +2885,8 @@ static enum hrtimer_restart inactive_task_timer(struct hrtimer *timer)
 			dl_se->dl_non_contending = 0;
 		}
 
+		/* this_bw must no longer count dl_bw. */
+		WARN_ON_ONCE(dl_se->dl_bw_oncpu);
 		dl_task_release_bw(p);
 		cancel_replenish_timer(dl_se);
 		dl_release_params(dl_se);
-- 
2.47.3

