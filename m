Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259529;
	b=iuhkZQbgnBttDGyh2MHFpscu+u0JOqX4+XxUPFoWuUnLFmu22anIMTE2YLLXGwVONqq6
	 6tGLJRUg3o+tZxRAqB3tvvWuIIvEFLrE9EdRWSE9Ouc90FrnaGhG194jNHacXPENd2eYF
	 GVfBmIpvUOkoZilZHvdnUsU1uUor3MsA4zOEXFgW9gEsN4FiwPhewgz55ywdFt7JF2rqy
	 dyrdLDS+zwsQJ9ndKdjXOpFRWNnMn85dHA5XsMrE/dYYB225qmRQSBrAQgsk6Bs0qZesM
	 sxgNI40G9FtQWa7HQhMQUxGt34kqbWbbuEbGKtm7ZuHIA3/xzzdWfBr0IKRPPkuUh3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259529;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8zSclWsVptuG3TNw8owrrFwj/qymbO1Q1t/Ngjj7CZ4=;
	b=Gtc3+ag/ngyUVialP8UyUgAxn+b8+2nihIgIgl99CP/mS4wS7dfUJo6gwCz2awM1gvYU
	 OFj4kshd4MBV0jctrZUL8CVWyjJojnYHfMATh6PAriWp25LtXZHRkgA+NtlMBLn3ZmYG0
	 JFCBvHi1F/zpHMjX7sA9gH+7xWgZMB8IhKLYvpGeJs+9W+7JCeYaXqcWB20G8juM4tkVd
	 N6E5JhvWag4Jh1XLjyD0l8bBBrM3Cf8nikgiHF6LH4KZxvExbyApQX1XhqVvDCz7wRcOI
	 3zgkfdujqeK3ena2ElWAVcq1AH9Y4Wfa1BgI/xe9SV+Ex/5tylpiAUk2uCFqoPtQrww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=R9wrlrQV;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8326C60712F4
	for <linux-rt-devel@lists.linux.dev>; Mon, 14 Dec 2026 14:45:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8326C60712F4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=R9wrlrQV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259518;
	bh=8zSclWsVptuG3TNw8owrrFwj/qymbO1Q1t/Ngjj7CZ4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=R9wrlrQVrwN1Nwz824/+iqyvmEzCP0FK4su2M9yjnH/X+a1hjO32/6IscpP+kaU6t
	 v3Vs3fKnGBqxdrKZtAehf7Pk3DvojPNMKkewsitdmwrAM1WeOPACO3V9LxPMAuRzCw
	 2U3Mp1TOF4zHwVk972EGwxBlZwbtynLvl+L1g5BiVWfdnZdwq7M+3oIN+c1EoLUYqC
	 1fhRpl/tye8tpPldR6uWL/oEGG7hh0K7ZQzkOEUoH5St3qwE/ZOcZ5zdBYKpR3D+de
	 LOWwnK8ZEA1fuc4BggpQIvoOvjYaZ/xrH4kFuN774o1Rw1lvX6V7m8NLV8sEJyWQ4n
	 Ggb64eu86Y5fA==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2z22BNNzgNQ;
	Mon, 14 Dec 2026 09:45:18 -0500 (EST)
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
Subject: [PATCH v16 40/58] sched/deadline: Count only active CPUs when spreading extra_bw
Date: Mon, 14 Dec 2026 09:44:51 -0500
Message-ID: <73b0a9c6ba12aecdd5fa52c9834178c7d4b33b1f.1797258820.git.mathieu.desnoyers@efficios.com>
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

__dl_add() and __dl_sub() change the total_bw of a root domain. They
also spread the change over the extra_bw of its active CPUs, which
GRUB uses for SCHED_FLAG_RECLAIM tasks. So their cpus argument must
count the active CPUs. Most callers pass dl_bw_cpus(), which does.

Two callers pass cpumask_weight(rd->span) instead. That also counts
the CPUs of the span which are not active. Each active CPU then gets
a smaller share of the change than it should. The error grows with
the number of these CPUs. A later change made with dl_bw_cpus() does
not undo it exactly.

A CPU which is not online is in the span of def_root_domain. This
holds from boot, and after the rebuild which follows an offline.
Until that rebuild, a CPU that goes offline stays in the span of its
root domain. This affects:
- dl_task_offline_migration(), which moves a throttled task away from
  a CPU that went offline. The error lasts until the next rebuild
  resets extra_bw.
- dl_add_task_root_domain(), which counts each task at a rebuild.
  With isolcpus=domain or an isolated cpuset partition, the isolated
  CPUs and their deadline tasks are in def_root_domain. Each rebuild
  then makes the error again, as long as one possible CPU is not
  online. Without isolated CPUs, def_root_domain has no active CPU,
  and nothing is spread.

SCHED_FLAG_RECLAIM tasks would then reclaim more than their share
after an add, and less after a removal. A rebuild only adds. This was
found by reading.

Fix this by passing dl_bw_cpus() of the CPU whose root domain changes.

Fixes: 59d06cea1198 ("sched/deadline: Fix bandwidth accounting at all levels after offline migration")
Fixes: f9a25f776d78 ("cpusets: Rebuild root domain deadline accounting information")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 kernel/sched/deadline.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index 5be16a5f04a2..eb19aa4de2ab 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -1126,7 +1126,7 @@ static struct rq *dl_task_offline_migration(struct rq *rq, struct task_struct *p
 			dl_b = &rcu_dereference_root_domain(src_rq->rd)->dl_bw;
 			raw_spin_lock(&dl_b->lock);
 			__dl_sub(dl_b, p->dl.dl_bw,
-				 cpumask_weight(rcu_dereference_root_domain(src_rq->rd)->span));
+				 dl_bw_cpus(cpu_of(src_rq)));
 			raw_spin_unlock(&dl_b->lock);
 		}
 		/*
@@ -1138,7 +1138,7 @@ static struct rq *dl_task_offline_migration(struct rq *rq, struct task_struct *p
 		dl_b = &rcu_dereference_root_domain(later_rq->rd)->dl_bw;
 		raw_spin_lock(&dl_b->lock);
 		__dl_add(dl_b, p->dl.dl_bw,
-			 cpumask_weight(rcu_dereference_root_domain(later_rq->rd)->span));
+			 dl_bw_cpus(cpu_of(later_rq)));
 		raw_spin_unlock(&dl_b->lock);
 		dl_record_bw_cpu(&p->dl, later_rq->cpu);
 		WRITE_ONCE(p->dl.dl_bw_gen, dl_bw_gen);
@@ -4491,7 +4491,7 @@ static void dl_add_task_root_domain(struct task_struct *p)
 	dl_b = &rcu_dereference_root_domain(rq->rd)->dl_bw;
 
 	raw_spin_lock(&dl_b->lock);
-	__dl_add(dl_b, p->dl.dl_bw, cpumask_weight(rcu_dereference_root_domain(rq->rd)->span));
+	__dl_add(dl_b, p->dl.dl_bw, dl_bw_cpus(cpu));
 	raw_spin_unlock(&dl_b->lock);
 	dl_record_bw_cpu(&p->dl, cpu);
 	WRITE_ONCE(p->dl.dl_bw_gen, dl_bw_gen);
-- 
2.47.3

