Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796106461;
	b=kJqdk4HvjcPoJkoqaZt2tYYU9y26s5JRhF/t6Hu6N1p2m6ZwhMHXRwiuzKZLKQOKGNN5
	 ZNtKCboUG+Lt0pNFrvdMNsLGtPK2Ebow6/3/TOA8y6keueKwggaUpxrtcNZfra+f9l4tg
	 Q4ptfafw8MNF2X3Zd5La1AayxEKLz9S64nAeI5z0dYWggbG6UmKeWAcf1OzFDAvkxjiw2
	 KwUvmMJ9rMwMOxSYxa5rQfky5k/KcGUE2zzQFa5ekBNfnmQrqJ7YHeZIw6OThPE3MRvkE
	 9gqtliYMBN5C/zktEsj7Uqv6nzdTUPN4WnIwLLrALWx7541iw2RUD8gc/PjU1o7CyHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796106461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=gaAdMvsQJ+ltnMOeIcImOwzh1HYapS4i4XHJCw+1vQI=;
	b=J/MXA3m8i9/U72l7vzcvDyuRS15NcKJkA+ZfiQe6eSSfNVlvtVrJjg/3N6NIUurH18G3
	 8v593KySs0aCXdShvBX7PdaCsKSJ8IIyjrU175mPRQDZV+UlMTUxUkvwzDCTqwo+YvL1E
	 n0F8+853nMRYzjrxjNd6h3rI2QbPEb/zyKLO/RmWQcZOy84TaazXnFzgO2vk9ctCFDqTf
	 IBNuex35PSWpk5LjY+WlU9SDT8Ow8G7SWMkkJvnSMH69bGZQ0RuLtQs+ZvCAwxBRQFYJY
	 oQ68rhMxFv0VYcuPnNCbzmOQPNdwZQshWxhUpOJgN998Cf4v0j+5VRJWSo/JX4NtSMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iOqYEnox;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54340606A320
	for <linux-rt-devel@lists.linux.dev>; Tue,  1 Dec 2026 06:27:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54340606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iOqYEnox
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-341eff9e381so16641888eec.1
        for <linux-rt-devel@lists.linux.dev>; Mon, 30 Nov 2026 22:27:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796106459; x=1796711259; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gaAdMvsQJ+ltnMOeIcImOwzh1HYapS4i4XHJCw+1vQI=;
        b=iOqYEnoxvxMtBDxyGTZzEYndruoPpk+G7v7jWAaOoLB35MuHtDBpO7fKG89f2r7wZi
         Nth8+c1SgKH8ApU8tSRCqQLtCW5+cnpGFma5oh8fXMdwADjA+2E1QmVl7yjh6nQLsVUG
         d4IO85jqH+jxx1E4PG3BL7pAteNogo5iWPPit1MUK+wehz6woQJc2xf0ZYweX+J8bw+h
         ixnNU8DXJ7NAxi/pspBtRtfsXYm4hj9QsywuezcU/AyvX+G1zDTDvfRgeFLb+cSIN45P
         /obwuuuuIQD66+fMMq9U8ZPEbJ7dKiRKytKP8gdTCWS/sfYpj1oHxRLdnBzwebBrjZHj
         39BQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796106459; x=1796711259;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gaAdMvsQJ+ltnMOeIcImOwzh1HYapS4i4XHJCw+1vQI=;
        b=Yd55vXwQK8GGR19Xzd8Ci+9mvIXqkJtof7xJPlcSyFhlWjXMa9zv4UwCJtkdl15xAw
         8VzoN6jVRFC6Kz9FuRfiChShcziaXm7jXaPU4m6C5cIexBn73fpKrICde7R6eTgI5x3M
         9nSTEIeS7VakMToO5Fbu/6HF2lTUZO4hhG7KO3vofJRAcSYLcYHMb6vHP+efPtyah7/c
         DiMBr1p+YkJvm4uZKLAznWAp7iGQItmmek+rEJFTO0XxNrJYF0U1gL666fc72010OoQT
         /wYGUhIZCCEBcyOYBfbhfYFH0buYRFVAQT70qjhqSMBfC/bT/5B/U+9PwARxccgsezMc
         C3bQ==
X-Forwarded-Encrypted: i=1; AL+hErGcGRgTO5hj4kYWTNK5Yph/ym8nFj7BAK1j5f0kpZSpgKZ1LntFW8+lMlPnKZipOAAhg8xbaFHath4GNMFLcg==@lists.linux.dev
X-Gm-Message-State: APuU4Z+QV5MReNKRyq0PAFw4SMRqa13SthAHGwQ5GUDG5Iftc4KVgcyV
	W8XaTwnjvDatL3xKBn7n3KSOfJYtPNVhgu71qbadzWd5R0PKYqmmERIrgHg0OPdX9EwW4EYNkuT
	L4L3xCXQyXSiorx5CUw==
X-Received: from dlbpv3.prod.google.com ([2002:a05:7023:903:b0:199:f7f6:16f2])
 (user=penghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:701b:2810:b0:192:74cf:1db2 with SMTP id a92af1059eb24-1b5568650b5mr30814912c88.11.1796106458991;
 Mon, 30 Nov 2026 22:27:38 -0800 (PST)
Date: Mon, 30 Nov 2026 22:27:27 -0800
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261201062738.1047159-1-penghuang@google.com>
Subject: [RFC PATCH v2 0/6] rwsem: priority boost for holders blocking
 high-priority waiters
From: Peng Huang <penghuang@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Will Deacon <will@kernel.org>, Boqun Feng <boqun@kernel.org>, Juri Lelli <juri.lelli@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>
Cc: Waiman Long <longman@redhat.com>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	John Stultz <jstultz@google.com>, Suren Baghdasaryan <surenb@google.com>, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, Peng Huang <penghuang@google.com>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, 
	linux-rt-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi,

High-priority threads (e.g. UI/render) can stall for tens to hundreds
of milliseconds on shared rw_semaphores like mmap_lock or i_rwsem when
preempted low-priority or SCHED_IDLE readers block a writer.  Outside
PREEMPT_RT, rwsems have no PI, Proxy Execution covers only mutexes,
and read-owners are anonymous.  This hits both servers (/proc/pid/
cmdline, background MADV_COLD) and phones (nice -10 UI vs. background
MADV_PAGEOUT on small cores, where we found it).

This RFC raises the fair load weight of contended rwsem holders:
- Patches 1-2: per-task tracking of up to 4 held rwsems (no atomics);
  btrfs untracks i_rwsem before cross-task io_uring completion.
- Patch 3: pack top waiter priority into sem->count bits 3..8 (no
  struct rw_semaphore growth).
- Patches 4-5: apply boost in set_load_weight() (p->prio and PI
  untouched); re-check queued holders on enqueue, preemption, and
  tick; drop on unlock.
- Patch 6: KUnit suite (16 cases, 20 tests).

Opt-in via CONFIG_RWSEM_SCHED_BOOST; disable at boot with
rwsem_sched_boost=0.

Questions for this RFC
----------------------
- Is per-task tracking + weight boost acceptable for readers, or
  should this wait for Proxy Execution to cover rwsems?
- Track readers and writers, or readers only (leaving writers to PE)?
- Raw pointer slots (+56 B/task, explicit untrack) or a hash table?
- Reweight via set_load_weight() (stays in cgroup share, moves PELT)
  or a floor on flattened EEVDF weight (crosses cgroups, skips PELT)?

Known limits
------------
- Weight is not PI; only runnable holders benefit (not I/O-blocked).
  Queued holders wait up to one tick; at most 4 rwsems/task tracked.
- Waiter priority is sampled on queue (so rwsem-to-rwsem propagates
  when a boosted holder queues, but not across mutexes or futexes);
  concurrent readers share the boost.
- Under FAIR_GROUP_SCHED, boost stays within the holder's cgroup
  share; a boosted SCHED_IDLE holder still yields to non-idle wakeups.
- Under Proxy Execution, a fair task running for a non-fair donor is
  linked only on its next enqueue or preemption.

Results (mean high-priority waiter latency)
-------------------------------------------
- KUnit (UML, nice +19 reader + 4 nice 0 hogs, nice -10 writer):
  1813 -> 50 ms (-97.2%, median of 3; control 1.77-1.81 s).
- QEMU x86_64 -smp 4 (TCG), mmap_lock, same setup (10 runs):
  445.8 -> 8.7 ms within one image (-98.1%, max 14.9 ms, 0/200 > 16 ms;
  BASE 394.4 ms, TCG shifts up to 20% across images).
- ARM64 phone (older 6.18 backport), mmap_lock, nice -10 vs. 7 hogs:
  46.95 -> 8.89 ms (-81.1%) unpinned, 229.5 -> 19.4 ms (-91.5%) mid.

Costs and non-results
---------------------
- UML uncontended fastpath (boost=0 -> 1, median of 3): read 16.9 ->
  20.2, write 17.1 -> 19.8, nested read 16.9 -> 21.8 ns/op; boosted
  holder cycling an unrelated rwsem: 28.5 ns/op.
- Tick scan: walks up to 16 queued holders per tick under rq->lock
  (round-robin, up to 4 sem->count reads each); not measured alone.
- Waiter prio rescan: O(1) when waiters share priority; losing a sole
  top waiter rescans remaining waiters under wait_lock (O(waiters)).
- QEMU (boost=0 -> 1, 10 runs): madvise +2.4%, mprotect +1.4% (+0.4%
  median); equal-priority contention -4.3% mean, -5.6% median
  (196-240 ms on vs. 195-268 ms off).
- ARM64 (same backport): madvise -2.2%, mprotect +0.2%; boot-time
  hackbench +6.6% and pipe +0.2% (settled -8.7% and -0.7%);
  equal-priority contention -10.6% mid-pinned, -2.8% mean / +12.1%
  median unpinned.
- Browser warm launch from zRAM (same backport, 22 vs. 23 runs):
  +2.4% (p=0.45); holders spent 91-96% of inversion in D state (I/O).
- Reader count loses 1 bit (22 bits on 32-bit, > PID_MAX_LIMIT).
  Memory: +56 B/task_struct, +16 B/rq.

Changes in v2
-------------
- Boost fair load weight only (leave p->prio, static_prio, PI alone).
- Pack waiter prio into sem->count (32 B rwsem); lockless drop check.
- Move all hooks into fair.c; drop idle-balance pull; handle Proxy
  Execution donors and delayed dequeue.
- Split into 6 patches, opt-in Kconfig, fixed 4 slots, 16 KUnit cases.

Based on tip/sched/core (74ce3843347b).
v1: https://lore.kernel.org/all/20261119224954.196990-1-penghuang@google.com/

Tool disclosure (Documentation/process/generated-content.rst): an
LLM-based coding assistant (Gemini, via Google-internal tooling) helped
draft parts of the code, changelogs, KUnit tests, and this letter, and
ran review, refactoring, and test passes.  I reviewed and edited all of
it and take full responsibility for the series.

Peng Huang (6):
  locking/rwsem: Track held rwsems per task
  btrfs: untrack i_rwsem before io_uring encoded read completion
  locking/rwsem: Publish the top waiter priority
  sched: Apply rwsem holder boost to the fair load weight
  sched/fair: Boost rwsem holders with contended high-priority waiters
  locking/rwsem: Add KUnit tests for scheduler priority boost

 .../admin-guide/kernel-parameters.txt         |    5 +
 fs/btrfs/ioctl.c                              |    7 +
 include/linux/rwsem.h                         |   46 +
 include/linux/sched.h                         |   34 +
 init/init_task.c                              |    6 +
 kernel/Kconfig.locks                          |   15 +
 kernel/locking/Makefile                       |    1 +
 kernel/locking/rwsem.c                        |  387 ++++-
 kernel/locking/rwsem_sched_boost_test.c       | 1468 +++++++++++++++++
 kernel/sched/core.c                           |   92 +-
 kernel/sched/fair.c                           |  326 ++++
 kernel/sched/sched.h                          |   59 +
 lib/Kconfig.debug                             |   17 +
 13 files changed, 2442 insertions(+), 21 deletions(-)
 create mode 100644 kernel/locking/rwsem_sched_boost_test.c


base-commit: 74ce3843347b0fe192e9bf29f46e1a266515defa
-- 
2.56.1.839.g22a8290db9-goog

