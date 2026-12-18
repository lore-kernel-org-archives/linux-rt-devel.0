Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608910;
	b=mnM6fbpdohShavneGmHTp3LQVpTr3GZNVdF1U6OsXe1z7Zj3FeDdpkb+aX0QT48jMZtX
	 OMOpUrI7PRvYNdGjxfiHCJh9XHpP2+I6IEioQqBnX2WKwEl7UFRstunmovp4Iq+9KUMtl
	 y8lET7w0+f9GoGJdyt8io9Dx/TMRoDiSOd6t/175Rv48JBW6E/Sv5e3V9S/adIWzk6lgX
	 wiUKyWawiTqv5OEq0CBmHi9Mkdp72nmilwlyxQROCCXXhdQxOvAMMQHCbz76cWSRHcGVW
	 H/jL7++HvTM5zfJl16EQ0mDWNUBYCa2u3ZFSAQotiH7nCfjmnqXDLTPKytxI2H95qbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608910;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pjYZYQBDilWJYrwvBYkHN0IF+cErL8bFJdqaF+e5a34=;
	b=A7Gw2tcIS2AiZQB0J4nDnG78mNfXI1DKtcFqglHLcGCBvN0T7LG7exzU9tGrz0Cb4PnI
	 CK8f7SLWSF1xya45xVcXKM6voNUeLDNfI+9ZUvdkXvbtBzoizHtuveLeHnLmiAc6hpA/g
	 ymZaM8Y8CoKmH3fHSPnIzjYTbTrnkbSk5M4Z8hbhc2r4tPEofoqZOoSdK42aqm26EHoKQ
	 J/25cW1trGlZH/na0711S1DXIH1i6O+xlcvU4KSTuObjjtrVFcsXm9jWAicx7yaHcLXEu
	 y43iDqJj2azMLpdtgv4X7Yc+y6QhQ+QwEOigdvUXdH2POqzHPEMXTgmLG6eeZzn/OMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=fevD5Uhf;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78176606A336
	for <linux-rt-devel@lists.linux.dev>; Fri, 18 Dec 2026 15:48:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78176606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=fevD5Uhf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797608901;
	bh=pjYZYQBDilWJYrwvBYkHN0IF+cErL8bFJdqaF+e5a34=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=fevD5UhfigPaW7LE7V2wFrvUxePrfnEvqScu8FngJNY7QM7U9RMw86ei7UGzwccy+
	 v/YrzEyxDlFWt/096XTb89K48SN/7VROKNZvq0v14qf4GoVPreESU9tr/CDKRGKsun
	 Z50vZSYqaOGWEvu0PjIHxvBOzZimVeM9VipHfNg9ASUZSmq8J0lKfJAWON/iAX+Gi/
	 P0GApEMwVfiB1VhbzU0cCqjiwI/Z0De6NMYULn+lsv7qQKCRHatjomLt+PZCv3julo
	 OxirYHGb9ePgFdR1bLh9/YO5PGygjU+BCEl23DOjrj6gzXzfNYEAZxYW3MsIXekM4p
	 hsxP6tMcSolPQ==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrX9x31w1zhZC;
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
Subject: [PATCH v1 10/17] sched/deadline: Leave an active task alone in the inactive timer
Date: Fri, 18 Dec 2026 10:48:11 -0500
Message-ID: <6898033ea2eecc95ab6954df0bc95387f234aae3.1797608828.git.mathieu.desnoyers@efficios.com>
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

inactive_task_timer() runs at the 0-lag time of a deadline task that
blocked. A wakeup cannot cancel the timer once its handler runs. So
task_contending() clears dl_non_contending. The comment there says that
the handler then sees the flag clear, and leaves the active utilization
alone.

But the handler first checks whether the task left the class or is
dying. It checks dl_non_contending after that. For a dying task, this
first branch releases total_bw and clears the parameters, even if the
task woke up in between. switched_to_dl() cannot cancel a running
handler either, so a task that comes back into the class and then dies
takes the same branch.

T is a SCHED_DEADLINE task on CPU 1. It blocked before its 0-lag time,
so dl_non_contending is set and its inactive timer is armed. The timer
fires on CPU 0. CPU 0 is then delayed, for example by a preempted vCPU,
and gets the rq lock of T only after T has exited:

  CPU 0                            CPU 1
  inactive_task_timer() runs
    task_rq_lock(T) waits
                                   T wakes up
                                     task_contending():
                                       dl_non_contending = 0
                                       cannot cancel the timer
                                   T exits
                                     do_task_dead():
                                       T->__state = TASK_DEAD
    gets the lock
    T is TASK_DEAD:
      releases total_bw
      __dl_clear_params()
                                     __schedule()
                                       dequeue_task_dl(T)
                                         task_non_contending():
                                           dl_runtime == 0, returns

The last dequeue of T then leaves its bandwidth in running_bw and in
this_bw of CPU 1. schedutil reads running_bw, so CPU 1 would keep a
raised minimum frequency. GRUB would also reclaim less runtime there.

Fix this by leaving the task alone when it is in the class and
dl_non_contending is clear. Its last dequeue then removes its
bandwidth, as for any task that dies.

The Sashiko AI review found this case by reading. It was
not reproduced.

Fixes: 209a0cbda7a0 ("sched/deadline: Improve the tracking of active utilization")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Reviewed-by: Juri Lelli <juri.lelli@redhat.com>
Cc: stable@vger.kernel.org
---
 kernel/sched/deadline.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index deeafebdafd6..e5a2d30fcbe8 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -2331,6 +2331,16 @@ static enum hrtimer_restart inactive_task_timer(struct hrtimer *timer)
 	if (dl_server(dl_se))
 		goto no_task;
 
+	/*
+	 * Leave a deadline task alone once dl_non_contending is clear, even
+	 * if it is dying. Its last dequeue needs its parameters to remove
+	 * its bandwidth. While this handler waited for the rq lock, a wakeup
+	 * or a change of parameters cleared the flag, or the task came back
+	 * into the class, which it left with the flag clear.
+	 */
+	if (dl_task(p) && !dl_se->dl_non_contending)
+		goto unlock;
+
 	if (!dl_task(p) || READ_ONCE(p->__state) == TASK_DEAD) {
 		struct dl_bw *dl_b = dl_bw_of(task_cpu(p));
 
-- 
2.47.3

