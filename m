Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460004;
	b=3yti7rkSJjnXcEvGF+qQJ5YGwjKjn5pHxmA/Htzd+/06VNT5q4osDzk3RmQ4eP8gnFm0
	 kgArb/gU+piMc0SfxwMsaAu3cf3u+WukJ3UoJAPUh0ulsGs1B48UYn6c41de9RMLGMGmW
	 dQljtlA3lz+jtJEgeB+9k23wy4/nqc9zuHjJpNR3+6dqlLiHYAtfF+fsyNi6boNmGoZKC
	 vW45J+Rww0a/yaSJU8sjkKHiArZee9dcpGu1yAL8D23MBvRosYx1OQxpHaGXRfW0AmkBx
	 GQMBd6UQ0iG4Pt4LUet7w3UgPI+JS2YQ6MowZTR2Agl5Tn/Dv10crLZbN+tD0WnXrzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460004;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=M5pW2tQbuYJKSAB/P4PBPUIwxy8DLAxQfvaSX4oRG7c=;
	b=o/FSZklRgr1QKJFJ89HlZYqSWLXBbhst2fuGXGIaa6ayxHi6KN1yk2SFHoFJi1wH166x
	 TQZQdVO40XjIYcTOMpkY6YkMJQ5XDDDZqUhzuGLPjlzHG57vxV5VQNmiT1cWWfYiXZpOY
	 WMspMfjnTdcQMMTr5NRu5XDZ3kFikHs1f92pwRFxy0u4vN8h4i7Z24dZi5m1KjIWrmA05
	 yFfr2OPxgrE45pYEet/6I6n0tM1A+KkCgxv5jROytkJJIA7YVnVyHLbf4gL4trq53mDru
	 xAVYqka0LhpeYIBMdHYratZS0WIMgzSaerXc+cT5jUzS++nJc2V5f6SLyfjlMxzcS+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=BNLd80cc;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9179E60A2603;
	Wed, 16 Dec 2026 22:26:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9179E60A2603
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=BNLd80cc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797459996;
	bh=M5pW2tQbuYJKSAB/P4PBPUIwxy8DLAxQfvaSX4oRG7c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=BNLd80ccQX5J6/+0n3nFbDbV1FinZekN4+zPPex2Nws9cEi/vHFdYkmnc1qIRv3wc
	 xLKe9+1tCGhraPJEL0zE9H92Iz700AcE76/WILokJO39nC/YbRK3gDk3IW2SUlcFQW
	 5wWi5Cg/NJarKNNqDWc5IE68kkoNktv6bFnlqJe2y7FnwFmlAeitN1h0JdOQo36ifc
	 9jgLzh0+iPgbPdUMQ/+ZselufPFY26tUddZ7veiXdpdftFwOHvK01J1GpSPGyvlNQ3
	 K+zBOxA+tmW2Rn+iG/5RVSiJZKuB1vF0AdI6SxX2mWrUNqXPgpio3H/x1df7EY/tTg
	 NiB2WnETyCp6g==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jqT6M6wm9zhMQ;
	Wed, 16 Dec 2026 17:26:35 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v16 35/58] sched/deadline: Refuse an offline that moves a task to another root domain
Date: Wed, 16 Dec 2026 17:26:15 -0500
Message-ID: <20261216222630.904622-21-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-269025@kernel.org>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com> <1112c4b5250629a65443e9c3f3e8b430083898d7.1797258820.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-269025@kernel.org>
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

> Is it safe to hold raw p->pi_lock with interrupts disabled across
> cpuset_cpus_allowed_without()?

The reply to this question on v15 still holds. The section is safe, but
it can be long. It runs only at a CPU offline with admission control on,
for each deadline task that loses every CPU of its mask. The cgroup
walks named in the review run only when a partition also loses its last
active CPU. The next version keeps it.

> Can cpuset_cpus_allowed_without() race with cpuset_bind() on
> top_cpuset.cpus_allowed and cpuset_v2_mode?

Yes, and KCSAN can report it. cgroup rebinds the cpuset controller only
when it has no child cpuset, so all tasks are then in the top cpuset. In
the next version, the check gives such a task the mask of
select_fallback_rq(): top_cpuset.cpus_allowed on cgroup v2, else
task_cpu_fallback_mask(). A rebind during the offline can make it read
either one, as select_fallback_rq() can. The next version keeps it.

> What happens on asymmetric CPU systems when
> cpuset_cpus_allowed_without() returns true, before
> cpuset_cpu_inactive() updates task masks?

The task stays in its root domain in this case.
__select_fallback_rq() tests cpumask_subset(span,
task_cpu_possible_mask(p)) only when the wider mask has no active CPU
of the span. After each widening, it first looks for an allowed CPU in
the span and the new mask. The offline was accepted because the cpuset
gives the task a CPU h of the span that the task can run on.
cpuset_cpus_allowed_fallback() gives cs->cpus_allowed, which holds h
when cpuset.cpus lists a CPU of the parent. If that mask is not within
task_cpu_possible_mask(p), the arm64 task_cpu_fallback_mask() comes
next, and it holds h. So the loop picks h, or another CPU of the span.

By reading, one narrow case may remain on arm64 with 32-bit tasks. Its
cpuset.cpus holds no CPU of the effective CPUs of its parent, and its
user affinity holds only the CPU going offline. Its root domain holds a
CPU on which it cannot run. Between balance_push_set() and the cpuset
update, __select_fallback_rq() can then pick a CPU outside the root
domain. The next version will list this with the arm64 limits in the
cover letter.

> Will select_fallback_rq() still force p onto span if p wakes up
> during the sched-domain rebuild?

No. dl_task_bw_span() returns NULL during the rebuild, as the review
says. This window is known. The cover letter asks about it in its
questions: a wakeup during a rebuild can send a housekeeping task to an
isolated CPU, and move its bandwidth there with no test for room. The
trigger is narrower than the review says. cpuset_handle_hotplug()
updates the masks of the tasks before it rebuilds the sched domains. So
during the rebuild, a task whose cpuset gives it CPUs has an active CPU
in its mask, and needs no fallback. The next version does not change
this.

> Does cpuset_offline_moves_dl() miss tasks that still hold deadline
> bandwidth in an invalidated partition?

Yes, for a boosted task. dl_task_in_cpuset() tests the policy. A boost
brings a departed task back into the class, with its bandwidth. The
rebuild after the offline then counts it in the root domain of the
parent, with no test for room. The next version will test dl_task() in
dl_task_in_cpuset(), as dl_task_bw_rd() does.

A departed task that is not boosted does not run in the class. The clear
puts its bandwidth back in the root domain of its recorded CPU. Once the
partition is invalid, that is the root domain of the parent. It then
counts the bandwidth with no test for room, until the 0-lag time. The
message of "sched/deadline: Keep departing bandwidth across a root
domain rebuild" states this outcome for a cpuset write. An offline that
makes a partition invalid reaches it too. The next version will state it
in the message of that patch.

> Is the race window limited to admitting a task in @cpu's root domain
> before @cpu becomes inactive?

No, and this is known. The message of this patch states these cases as
limits: a task that sched_setattr() makes a deadline task during the
offline, and a child that a fork with CLONE_INTO_CGROUP adds during the
offline. The late increment of dl_nr_bw_tasks can miss only such a task
too. The cover letter lists them under Known limits. In the next
version, the comment in dl_cpu_last_of_task() will say that its window
applies only to the walk of the threads.

> Should this check dl_task(p) instead of task_has_dl_policy(p)?

Yes. A departed task that a boost brings back holds its bandwidth, and
its root domain counts it again. dl_cpu_last_of_task() skips it, so an
offline can move it and its bandwidth to another root domain with no
test for room. The next version will test p->dl.dl_bw there, in place of
the policy. dl_task_leaves_span() then asks dl_task_bw_span(), which
tests dl_task(p).

> Are the unlocked reads of p->policy here and of struct
> sched_dl_entity in dl_task_in_cpuset() data races?

The reply to this question on v15 still holds. The reads have no lock.
KCSAN can report only the read in dl_task_in_cpuset(), in cpuset.c:
kernel/sched is not instrumented. In v16 it reads task->policy. In the
next version it reads task->prio, since that function tests dl_task(). A
task made a deadline task during the offline can be missed, and the
message of this patch states that case as a limit. A release during the
walk gives the outcome of a check made just before it. In the next
version, dl_cpu_last_of_task() will read p->dl.dl_bw with READ_ONCE() in
place of the policy, and dl_task_leaves_span() tests the task again
under pi_lock. The next version keeps the rest.

> Can dl_cpu_last_of_task() skip the full cgroup and thread walks in
> the common single-root-domain case?

The reply to this question on v15 still holds. The walks run only at a
CPU offline, with admission control on, while a task holds a deadline
bandwidth. The two early returns look valid, but would save little: the
rebuild of the accounting after the offline walks every thread too. The
next version keeps the walks.

Thanks,

Mathieu
