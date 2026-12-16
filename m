Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460004;
	b=IMlR2RfagSnDWExfEJkLNIWSHOleDPf2UNH6PmbS9NJTsPT6gnJuQ+3CQyIYyMeuJLyz
	 wxf4OWB3eQlzMMqmjIfidyZB+b1hAA8rHSXNGNd8v3pO+D907b3F8WfYhQ1AtDablQP4U
	 juvfcaKOfXKg3ZEMujcfsEualFhbXSOQ3s2Q6zFuMSMc2Uym/j2YNssypK3bXcYYfi1So
	 X3L6jSRkgP/YLkDCwq7c2HTOjviR/ZISUk4ZGUBBv2GoFNjGkCFuZdoFTgui8YyDiPJlJ
	 1pos2f2KOTiAuAurHW/Kga4dhxAAyL+/eNvaS8B8qdnp6X0KDpkmGV+wBxwojR6Z1aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460004;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Y96WI5+oWIOyC6XvV76DqW66FSPQZ1OCvxvPZAjfqqQ=;
	b=0tm7ZmhYkQPl7BYR1WpRri7ynptrVfnb9MOIQg0HMqftaBGQtNz7onP2JOniN32eP9Gm
	 acc7605xaiDsARp5EnYWVuVX+2Y/ADtsDwj+o69yUztGjOHp3JOgMRrhUotZzYilveAD5
	 EKwAtomaRvOkurL5PX5KWULEIl3GE2xPiwvHkekfIEYh36Q6V/HAw58JE9SzXO/rImTSj
	 Zm6i90bqjU6LxA5QM3I/7sn174rnnhzvFFPaYHvxG94l5B7naYcF3MazNLbw3IFrJA00C
	 o+slmV4UXvqod1HMkgzQUHGQErS5jyHH0i2NLwkseTi+oBsyOVkMmhZ580IZ5huVFEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=rKlcxqXa;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9174760A2601;
	Wed, 16 Dec 2026 22:26:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9174760A2601
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=rKlcxqXa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797459995;
	bh=Y96WI5+oWIOyC6XvV76DqW66FSPQZ1OCvxvPZAjfqqQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=rKlcxqXa3HbrpzUet65GZhwryl24n3ah3Zc75nN+xkj2DmDv5wJwU1Er6FyizXeW4
	 jphKB3h9YxWdi9oZigSi/TKg8+JGffmeoGJhi9rDAXafUzmxU13HlgDUb1XFaqoDSh
	 jk8jNL2Ut0mcGWZTUOxlwCg2XnUSqwGikgAIDJRL+9K6bGuQbEM4xOUUQpMZSFcVZ+
	 IhT/Ay6qD68kEc/3GEIuD4bF136DU9kipajVjqL2iFMkbAy+3xV24/Jm6k6lcpYWPC
	 P0uHoM4yEueU/9U+pDKNeOUsuw+1PGT5ImPfvbrkYfAVpcLBGOAdoTnYyaDxkE8Fu6
	 7asnTd2Sj7n4w==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jqT6M67YkzhMP;
	Wed, 16 Dec 2026 17:26:35 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v16 34/58] cgroup/cpuset: Add the helpers of a deadline check at CPU offline
Date: Wed, 16 Dec 2026 17:26:14 -0500
Message-ID: <20261216222630.904622-20-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-269024@kernel.org>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com> <e01a2684ca3056f83da57cbcf48c72f880e5aec8.1797258820.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-269024@kernel.org>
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

> Can partition_populated_offline() cause unbounded hard-IRQ-off latency
> when called from cpuset_cpus_allowed_without()?

The reply to this question on v15 still holds. The walk visits the
cpusets under one partition root, and skips the valid partitions below
it. It runs only at a CPU offline, with admission control on, for a
deadline task that loses the last CPU of its mask. When the partition
loses its last CPU, partition_child_lost() returns before its own walk,
so the walk runs once. The next version keeps it.

> Does cpuset_cpus_allowed_without() mispredict top_cpuset tasks by
> computing pmask from top_cpuset.effective_cpus and returning true?

Yes, by reading. The reply to this question on v15 was wrong. It said
that such a task loses every CPU of its mask only with the last CPU of
its root domain. The case in the review shows otherwise: the task got
its affinity while its root domain held only that CPU, and the root
domain grew later. cpuset does not change the mask of a task of the top
cpuset. select_fallback_rq() then widens it to top_cpuset.cpus_allowed,
and keeps the task in its root domain. The check predicts the effective
CPUs of the top cpuset instead, and refuses an offline that moves no
deadline task.

In the next version, cpuset_cpus_allowed_without() will return false for
a task of the top cpuset, with the mask that select_fallback_rq() gives
it.

> When partition_populated_offline(from) returns false for a valid
> partition root losing its last active CPU, should this loop break with
> an empty pmask instead of climbing to parent_cs(from)?

The reply to this question on v15 still holds. cpuset has the same gap
in partition_is_populated(). The outcome is a needless refusal of the
offline. The cover letter lists it under Known limits.

> Can the second is_in_v2_mode() check and the unmarked read of
> top_cpuset.cpus_allowed race with cpuset_bind()?

The reply to this question on v15 still holds. cpuset_bind() runs only
when cpuset moves to another hierarchy, and cpuset has no child cpuset
then. KCSAN can report the plain reads. The next version keeps it.

> Does dl_task_in_cpuset() miss departing, dead, and PI-boosted
> former-deadline tasks whose bandwidth is still charged across root
> domain rebuilds?

Yes for a boosted task. A task that left the class keeps its bandwidth
until its 0-lag time. A boost brings it back into the class with another
policy. dl_task_in_cpuset() then skips it, and the offline can move it
to a root domain that did not admit it. The next version will test
dl_task(), not the policy, in dl_task_in_cpuset().

For a departed or dead task, the task does not run in the class. The
rebuild counts its bandwidth in the root domain of its recorded CPU,
with no test for room, until its 0-lag time. The message of patch 12
states this outcome for a cpuset write. An offline that makes a
partition invalid reaches it too. The next version will state it in the
message of "sched/deadline: Keep departing bandwidth across a root
domain rebuild".

> Does cpuset_offline_moves_dl() miss invalid local partitions that
> cpuset_hotplug_update_tasks() will transition back to valid during CPU
> offline?

No. The reply to this question on v15 still holds. The hotplug update
makes such a partition valid through update_parent_effective_cpumask().
From patch 38 on, that path runs dl_tasks_keep_without(). If a
deadline task would leave its root domain, the partition stays invalid.
A parent root domain that shrinks below its admitted bandwidth is the
case of a split. The cover letter asks Juri about it.

> Can cpuset_offline_moves_dl() and dl_offline_order_dependent() avoid
> full hierarchy and task walks when no sub-partitions exist or subtrees
> are empty?

It runs only at a CPU offline, with admission control on, and only when
some task holds deadline bandwidth. The task walks cover only the
cpusets under the partition made invalid. The same offline already walks
every cpuset in cpuset_handle_hotplug(), and the rebuild after it walks
every thread. The next version keeps it.

> Is calling dl_task_holds_bw() from dl_task_in_cpuset() without
> task_rq_lock() or pi_lock a data race?

The reply to this question on v15 still holds. The race with
sched_setattr() is known: the message of patch 35 lists a task made a
deadline task during the offline among the cases the check misses. The
cover letter lists it under Known limits. dl_server is never set for a
task, and dl_bw changes only with the parameters. KCSAN can report the
read of task->policy, in cpuset.c. In the next version it is the read of
task->prio, since dl_task_in_cpuset() tests dl_task(). It does not
report the bitfield word: dl_task_holds_bw() reads it in kernel/sched,
which KCSAN does not instrument. The next version keeps it.

Thanks,

Mathieu
