Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796147082;
	b=KFhU70LsimCyqXsXtdoLb4idRFjQHdq5h0iAINOaGamWFaa2wJ0UHge9Fd1eAwP35JSx
	 kcTSuQC9jmJwL/uu4ofNZB3PM+wpMf35B5LROeeBEsvJ9nD2Xj0EVQDyVGpH5Az/+269G
	 LTGwbRrMrVuJgi0c6DRE6sXm3es1c6iPPp5e22EprWXsJF0ECvlXknzUsGDzYkGYZwb6N
	 o4rznlF2ZYIvCpvj8Koml1V2kigKsi1D0yX0+uHwvs2sOHSnV1hZZnf0Nvw0xKqgvkwjq
	 Pwm4lOCG483ffBDCZVCOJofzkaY6ofVbdVVGEEuYqB/2my8gteKaz/Iy7Y4VlzWoy6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796147082;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=P4o+AiVj5tYbyk+Mh0S/lUt6CLpWfBLkM5m7ILysVig=;
	b=iJcoBKgki3xYY9WVA8yKuBB/4R6fgIf8I2ZegAR50i5XBN9VpCr2qcrLLOx3m09B0+rw
	 qb23kSaEDB5mbZ4eSP7QxdYiQ4Thd3RoHCf27z6zfMp2CyogZkL99uHeWaYUmNapqCgAD
	 00624lbtA4cuJ/9ZxcjpzO6CiQWwGMfYjsGpb2W01h2vb3xvVMkIkcPZz2o+5kL3KcD+7
	 b7gOay7DsyMMijHZBMioEcsCM9/OAQcJJavWVvL0PdPw64L8VW2OuGs+huuaMY1pEd6rt
	 B3QVwzJZqnGbkOG1brnQHKX4X6C3wotw4/PP5vuxHlDYP88O7xTl/pI/g7L9NSK5XfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=oFqHxpKJ;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71D6860A5BDA
	for <linux-rt-devel@lists.linux.dev>; Tue,  1 Dec 2026 17:44:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71D6860A5BDA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=oFqHxpKJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1796147078;
	bh=P4o+AiVj5tYbyk+Mh0S/lUt6CLpWfBLkM5m7ILysVig=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=oFqHxpKJe0doZfqS+RC+NHAOAWVvHHNPk2Yht60KZRlry4fdTu2MlJYNaFrPWtlgs
	 oNBBmRh/PoEfBoXo3j/Nn+nxIgqbsUd1BdtFbI8CTZXlhCaT2nM3+chGCpPylLMwHt
	 akhsL8JQ/b62eW9vKVigis2VCprVGV5b00N1FLfWhh7z6QrWox7oBY+PNISHO2QMmq
	 7OTPT0l+ZP741DHQqfK3Eld1sYd1q+zjIBfD9/RHm4zKC5rC/QDVFckktJPC+ZTRkF
	 R/a8hS4Z7IC+DYgEyPlmvgNoEFyGY6+G8Jx+BB9WgYK3u85R0Ge5UPTEWgt8+ytmza
	 51n0rMZfej0dQ==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jf7Yy13dzzZ4N;
	Tue, 01 Dec 2026 12:44:38 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: juri.lelli@redhat.com,
	peterz@infradead.org,
	mingo@redhat.com,
	vincent.guittot@linaro.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	tglx@kernel.org,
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
	stable@vger.kernel.org
Subject: [PATCH v13 27/36] sched/deadline: Check the runtime of a task that comes back runnable
Date: Tue,  1 Dec 2026 12:44:21 -0500
Message-ID: <d468f98038964c1ab40882b3e25b3bb1051c7089.1796146461.git.mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796146461.git.mathieu.desnoyers@efficios.com>
References: <cover.1796146461.git.mathieu.desnoyers@efficios.com>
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

The return_running_new_params case, added to deadline_bw_test later in
this series, tests this. It fails on v7.4-rc2 and passes with this
patch. The return_asleep_new_params case tests the wakeup, and passes on
both.

Fixes: a649f237db18 ("sched,dl: Fix sched class hopping CBS hole")
Reported-by: Juri Lelli <juri.lelli@redhat.com>
Closes: https://lore.kernel.org/all/avHvPjz4dL0zNyGb@jlelli-thinkpadt14gen4.remote.csb/
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 kernel/sched/deadline.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index b65e5bfec2f4..9754b72af895 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -2969,6 +2969,14 @@ enqueue_dl_entity(struct sched_dl_entity *dl_se, int flags)
 		update_dl_entity(dl_se);
 	} else if (flags & ENQUEUE_REPLENISH) {
 		replenish_dl_entity(dl_se);
+	} else if ((flags & ENQUEUE_CLASS) && !is_dl_boosted(dl_se)) {
+		/*
+		 * The task enters the class runnable. It may come back before
+		 * its deadline, with the runtime left from older parameters.
+		 * Check that runtime against the new parameters, as a wakeup
+		 * does.
+		 */
+		update_dl_entity(dl_se);
 	} else if ((flags & ENQUEUE_MOVE) &&
 		   !is_dl_boosted(dl_se) &&
 		   dl_time_before(dl_se->deadline, rq_clock(rq_of_dl_se(dl_se)))) {
-- 
2.47.3

