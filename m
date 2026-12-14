Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259529;
	b=14wv37ZVTj9EQ7qB+EgXLQLzNJMAjrARj4LtxeX5HJiFBPn2L0WOXEBgQk0J/V/giNvA
	 BuCWemcCg75LTsZiCNphYDPI2HBgvMLVfBs5z4YnkZ2DdpyIRCo0MrAZpeIG4LJXrEIuB
	 CUj6rc/g8T1WKRzUW8qmglQoTT1fmaCrkaWdPSm+WFA1PrS2RJ+zTjThMbxHXNhemmx0/
	 5tolKfNmtuP1YzsAwn7iPu3k/V3VgNRw3z7luCVU5NC3WWK5WO9OeKi1dwcRgI1Yv2hfY
	 EOQdg1VkAfPIpjhIivjNX+wx1Bqcl1ME1NE6rkYHb/BalKnfBTUMUyER5gIDFgmw34w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259529;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MVjlHm+94LtDuzgxxrusaUURNm6uMKvQ6DgMiA8rKNE=;
	b=jeqzcAwHq8jaUe1tgO2a6GrCXaF2RmBERKtIiIh/8iCbIgY5UyQjFHY43j04+rDZJZm6
	 Bt+gy4m7sxlNd4Bc9gXC227TIzgHvpaU4IzsFMOGkmW/xkdslvYR167pqAt3BbzBIJVfR
	 Ypc85hS2AdRHfUBtrAp7IYmJlRdmUW9DXt+kuQlNzNUMsAi0oFvAWN5+4YdZ34XefEtIW
	 e944B6jB+cq3rEmlUpaZBvgAoZ4QKhBEUBiz5qw1AAlFjcMZ8b04Ts2cAa7UOSATwtnxD
	 8PAbe4KB8MoVk7LApxD1lInoDxTJ0Z6n3DoE7Dj1DFhN6O4CXZv9tSNOM9vjTR95GZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=Rv36RNfF;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAB466072102
	for <linux-rt-devel@lists.linux.dev>; Mon, 14 Dec 2026 14:45:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAB466072102
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=Rv36RNfF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259518;
	bh=MVjlHm+94LtDuzgxxrusaUURNm6uMKvQ6DgMiA8rKNE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Rv36RNfF711ThW5uA0gjL4fSPrcJqc/sxO27zmQxJltwWyieMbFvF05M7kIglad0/
	 7oQr7CANM54chEIuupA3GA/gPbeQmmjSr4SUvk3nOQIqB9mY31m361XNmmDwfnZFAf
	 c2II7I/KQhHZOan2mug7cIcrq4vne1hsM1FASaPgpNI540bOAMWmxfJ4RTDh81e0Wj
	 YkURVdufHYH0uLObt7mK8cJAHnNi0gYX6vpkoVtXVlMMXcDbiCgldnhsXz15RpOcUJ
	 EUHZSaAPowgWw0CHo0aWO5q9x0l10W7PYLtY2HehAfb8PA+7Lqn8PytEIUWnkZOwz0
	 PGWQpX1S4om/w==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2z23SXzzgNR;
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
Subject: [PATCH v16 41/58] sched/deadline: Cancel the replenishment timer with the parameters
Date: Mon, 14 Dec 2026 09:44:52 -0500
Message-ID: <137d95b9231ae392e40b8c1c32763681b6bd442f.1797258820.git.mathieu.desnoyers@efficios.com>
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

A task that leaves SCHED_DEADLINE has its parameters cleared at its
0-lag time. Its replenishment timer can still be armed then. If the
task comes back and throttles before that timer fires, start_dl_timer()
does not restart it, since it is queued. The replenishment would then
come at the period of the reservation the task left. Too early, it would
give the task runtime it has not earned. Too late, it would delay the
task by up to a period.

Commit a649f237db18 ("sched,dl: Fix sched class hopping CBS hole") armed
the replenishment timer when a task leaves the class. The timer then
reset the task if it was still out. Commit 209a0cbda7a0
("sched/deadline: Improve the tracking of active utilization") moved
that reset to the inactive timer, at the 0-lag time. Nothing cancels
the replenishment timer there.

The timer of a throttled task fires at its next period, which can come
after the 0-lag time. A task that yielded is throttled with runtime
left. Its 0-lag time comes before its next period. Before this series,
the 0-lag time of a constrained-deadline task that overran by little
also came before its next period. "sched/deadline: Count the 0-lag time
from the next period", earlier in this series, moves it after the next
period.

Fix this by cancelling the timer where the parameters are cleared.
This includes task_non_contending(). It clears them at once for a task
that leaves the class after its 0-lag time.

The Sashiko AI review of this series found this. It has no reproducer.

Fixes: 209a0cbda7a0 ("sched/deadline: Improve the tracking of active utilization")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Reviewed-by: Juri Lelli <juri.lelli@redhat.com>
Cc: stable@vger.kernel.org
---
 kernel/sched/deadline.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index eb19aa4de2ab..c50139eafa80 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -815,6 +815,7 @@ static void task_non_contending(struct sched_dl_entity *dl_se, bool dl_task)
 				if (dl_task && READ_ONCE(p->__state) == TASK_DEAD)
 					sub_rq_bw(dl_se, &rq->dl);
 				dl_task_release_bw(p);
+				cancel_replenish_timer(dl_se);
 				dl_release_params(dl_se);
 			}
 		}
@@ -2677,6 +2678,7 @@ static enum hrtimer_restart inactive_task_timer(struct hrtimer *timer)
 		}
 
 		dl_task_release_bw(p);
+		cancel_replenish_timer(dl_se);
 		dl_release_params(dl_se);
 
 		goto unlock;
-- 
2.47.3

