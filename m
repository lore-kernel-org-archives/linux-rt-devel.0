Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008625;
	b=LA34ryfbWUEZhmLMszkQ3wEjwPZPBTk5kv6DWk2HtEY5MTBFa/o+O7uWu45bulVmolgM
	 oiaQ6fnTygEjimR7NNUCI+1R+LMfeUFu1Y2ARkkNlNvFHNn70scJ150V7jLIU+TpixSUK
	 mDSlt/qnW1mp3PRjRDst4EKihK8lqIW3EWoCYG+3/VsSy2NbtSJJChDDJSPKjkcj4ZX57
	 RtUy9LooM8DHwP1eXIPCbqVKQW3BZaPI91G+sydvQVWby4ucOsFC4HsCMwRIrWD3x7PGa
	 rDvwY1DedptmNgT5Eg2MVGbD0mA7e+vW0VAbaMCMoFBWsrnNfr8VuQO9IuxIItWF/Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008625;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3gfrB3kelQvmHpt3Aez/aV6pI23RpFmOKqnw9unUoE4=;
	b=jQx6hDxy4ExXVvTAfwt0UYmuS9wHmQPPm+ZU2UqJJvEuascOO2gMIFsvoncx0qEfDuxk
	 y9za3HVRXC+TEvwD/WAhd8LVY+tC7lTtxehUeBEAdpx7OvteSHqE+WZLf6ekpm2oBOK36
	 HcusmrBwzWiK+e4mPwJYQgMP60wuARCE1ZBdzMpCeiqhZnRbr0fnCK+f3rJMnjlY6KZiC
	 09e3kHUZpyOKgVLwbS72Dvdkr3RCiM//sdnXodeOQLorSXCwIC6r6b7RD6Sof98q/MT3x
	 NCR13mcfnL+vyqKWrSeFoKIFDad8ZkBdo/12DgIysSnGhwh+9bEWKDCZ/7vHwyIB55w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=bTMCYPsM;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D817A606A6B5
	for <linux-rt-devel@lists.linux.dev>; Fri, 11 Dec 2026 17:03:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D817A606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=bTMCYPsM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797008618;
	bh=3gfrB3kelQvmHpt3Aez/aV6pI23RpFmOKqnw9unUoE4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=bTMCYPsMa2Sp69Os8+2PZMXB1HuChztfujn/JhQ9JvfsvTMyktJOq40r342koIjbL
	 Hl5xjigY9ixcTwf6SIhbtp6J03Fszaxg8ACgSjH2k/sVB9+FdzOU1YZrrHTET7J67k
	 q7KUvXXtVvppSyGQ3iSu5yVCI7FJ2MWafwAvcawkwnjAqVJWiImn4rY1Fm0TQ5WD1m
	 sY1AHJXwqdrkXQV5ROuA0SPHF+2OE0Dv3YgsEgWcfbnMDiOrSQ9Z8Lu9Mfnr4IKAzN
	 7Ym7MSbXRPNp8zfbMpWndYkW2CSINX95fIXanCOBNFbYJP5HuGTIZ2yo6NHFNXLQog
	 aDBfHUzhBBuRA==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jmGB215yKzdRH;
	Fri, 11 Dec 2026 12:03:38 -0500 (EST)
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
Subject: [PATCH v15 11/58] sched: Keep the exec_start of a running task in normalize_rt_tasks()
Date: Fri, 11 Dec 2026 12:02:46 -0500
Message-ID: <f77a2e0195df6b0bce79e5baac9a6d5f0fc9c9a2.1797008330.git.mathieu.desnoyers@efficios.com>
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

sysrq-n calls normalize_rt_tasks(). It sets exec_start to 0 for every
user task. Then it switches real-time and deadline tasks to
SCHED_NORMAL.

Commit dd41f596cda0 ("sched: cfs core code") added this reset. It set
the start times of every task to 0, together with the runqueue clock
and the CFS fair clock. The commit does not say why. It looks like a
restart of the CFS accounting from a clean state. At that time, an
exec_start of 0 matched the runqueue clock.

Commit 3e51f33fcc7f ("sched: add optional support for
CONFIG_HAVE_UNSTABLE_SCHED_CLOCK") made the runqueue clock follow
sched_clock_cpu(), and removed its reset. It kept the reset of
exec_start.

A task which is not running gets a new exec_start when it is next
picked. A running task does not. Its next runtime update charges it the
time since boot.

In testing at about 60s of uptime, sysrq-n had these effects:
- The CPU time of a running SCHED_FIFO task jumped by about 60s.
- A running SCHED_OTHER task at nice 0 got the same charge. It then
  did not run for about 60s, while a busy task on its CPU ran. With a
  cpu.max of 50ms every 100ms, its cgroup was throttled for about twice
  the uptime.
- A running SCHED_DEADLINE task of 100us every 1ms got a 0-lag time ten
  times the uptime ahead. Ten is its period over its runtime. The root
  domain kept the task's bandwidth until then. Found by reading: a new
  deadline task which needs this bandwidth would get EBUSY.

Fix this by leaving exec_start alone. A running task is then charged
only the time it ran.

Fixes: 3e51f33fcc7f ("sched: add optional support for CONFIG_HAVE_UNSTABLE_SCHED_CLOCK")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 kernel/sched/core.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index bd8fdc6d6b07..fb3232adcb24 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -9381,7 +9381,6 @@ void normalize_rt_tasks(void)
 		if (p->flags & PF_KTHREAD)
 			continue;
 
-		p->se.exec_start = 0;
 		schedstat_set(p->stats.wait_start,  0);
 		schedstat_set(p->stats.sleep_start, 0);
 		schedstat_set(p->stats.block_start, 0);
-- 
2.47.3

