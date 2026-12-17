Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527333;
	b=5n87D3Pmh22qCOhj6v66WpxlDDiyfh/J9w4rvh570aphm9mHMjxvMUtW4l+t7Ig/VcdV
	 q5Fg5XTwJTuQ4lfb5Hh3wib0KOSqAlj9pkATOpWGYhpUOYYMi7pL3OawAZcfm1ZWhaJTA
	 K0nzkzf9KP7p1wl+i2v+DvjXnlYbKYp3KpO1saRjdWVSZx46Db0xPn7yljgMZ3v1/NYFb
	 sAioW7WUtaNgYIgNynx6cze0Ec0USD3j3wL4FFJ8JSL5WkvpuV7lw8BoMsocC6F+x7LY6
	 VVN20wBC+XrqQRNKNFwwiXQtW3Z5PFbo+7/9SjuSr8tfnDpH3wqLGRseUhfqB3gbifg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527333;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=LFhF0HGn7K3hLiGiB4uT8JhclXQ0jOVzBzpQYD+BeuM=;
	b=LMmwXneZlXIr9rpCwN85Knxv3h1VP6BHdpTPkE2hybZS48n3ANr6K9Jvfzj0n9i8U7VS
	 enuamZHsTELhJo/H0jmUrULhg3XBMzYx+eYYLFAhV2uq4Y2acs736X/mRJ/CCHyeOn0zx
	 12cSOwl9E4EqoOqF79WO0qoZII//uopP1v7Xk/foFBqBH6D8ZzXkWN+cZW7cF2ku2cJMQ
	 HRn6cOhw1hHY5NlhkU9q1gx7NSRMHXVhw+v7K0mbWakx9Emcl0RjAdp5ksVAoPGMYtCTE
	 dJmUgzNTQp2CQXUXmHM/JbQxk8Y4z8Hp1hk/yhFpZXPpG6KrRnEGaXnVEh9CThaktSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ym2MUYeI;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4D5A606A329
	for <linux-rt-devel@lists.linux.dev>; Thu, 17 Dec 2026 17:08:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4D5A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ym2MUYeI
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4c734afb8deso1168287b6e.1
        for <linux-rt-devel@lists.linux.dev>; Thu, 17 Dec 2026 09:08:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797527332; x=1798132132; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LFhF0HGn7K3hLiGiB4uT8JhclXQ0jOVzBzpQYD+BeuM=;
        b=Ym2MUYeIWfekI1Eby1g4lEEAOh4yd3Z3q+SWlPpK3Cb8iaTnZDHJxH3/C6e4Y04BA3
         D3FFLXNmA4HW9EHLOzAMcVroW3x8+GbHAlzjUwGEM1dFj3Y7AW/38+gRDnhR9SRdMA/G
         c7OC1+hgGJU3N1DjOupuNxgMQm541YXgqNLJc9YMYqbuprscVKVFGG2Am9JtzbWKVSEi
         vVOsDihCHAmyMhLLZObwQmkoh1atrS/WPMpNVhZ/OkHwdnRJ33IJ9UCvbTDlpL/nJtnD
         I9qJ2nQ4oM/231UI1mWrYRtdh9sv8UMOj+UV8rjYO8FyiVw3kEjHEeKTKAkkPKaEtfcQ
         /grg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527332; x=1798132132;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LFhF0HGn7K3hLiGiB4uT8JhclXQ0jOVzBzpQYD+BeuM=;
        b=QXSGlpUVZHMFnhrlHBZI1BRUwa/fgsl+CpyV5mbnoxzbxpxiJaDbtRyNmVSPEC/y4+
         1bmDSWlGY2qurSrxS3QZo6qw0VAAdZfoCN7XBUlQLC2OSxM4R0pZfuMWa3XeDQhpAy1+
         Xf1EfR3WYy8kHQipWMfZyO+n/9EmJ/mCcyOYZI/EGtBnOa7yix2MnDvbDvDFhKKYHiFl
         Hez4TGtc8gmK3pmId9wf8C7AueaWMPhVRGoN4yekJwxBuRzSJeN/0SrQiMNwZMDpkGjO
         49LBTcO6+SQHxJUPXbECJXmcxEzGc6k7h/kDhJKZzBQV9TTlf/ZU3FvpStW3XSu/sfDC
         Hrsg==
X-Forwarded-Encrypted: i=1; AL+hErFgnz+YRoSipIHG85nhbNs01N/CAwYFfuXFqXZafFLVzk76hLCtTNcAefvP9vEbj3HaPz7NVFkd2rq2kxpDew==@lists.linux.dev
X-Gm-Message-State: AB4q+uH5jKw/aWYdERdfTmK0CJb/84rYhhRX6Hu1cTRa7m7iVc5RyKB5
	47BaPBWrvZVrE5X3W67E58grLlrWQPd+eMdWvXXAOTNHrD4IF+mu1MhxF4dsBRK/5k+LNAH5j3H
	9OyDP/thRNPD1LFCiMw==
X-Received: from iocrb22-n2.prod.google.com ([2002:a05:6602:a596:20b0:9c4:2037:88e2])
 (user=penghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:1481:b0:576:4595:982e with SMTP id 5614622812f47-58272b9cb7dmr1846280b6e.34.1797527331310;
 Thu, 17 Dec 2026 09:08:51 -0800 (PST)
Date: Thu, 17 Dec 2026 09:08:39 -0800
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217170850.3003141-1-penghuang@google.com>
Subject: [RFC PATCH v3 0/6] rwsem: priority boost for holders blocking
 high-priority waiters
From: Peng Huang <penghuang@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Will Deacon <will@kernel.org>, Boqun Feng <boqun@kernel.org>, Juri Lelli <juri.lelli@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>
Cc: Waiman Long <longman@redhat.com>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	John Stultz <jstultz@google.com>, Suren Baghdasaryan <surenb@google.com>, 
	Christoph Hellwig <hch@infradead.org>, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-btrfs@vger.kernel.org, Peng Huang <penghuang@google.com>, 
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
- Patches 1-2: per-task tracking of up to 4 held rwsems (no atomics)
  plus rwsem_disown_read()/rwsem_own_read() for cross-task read
  handoff, used by btrfs io_uring encoded reads.
- Patch 3: pack top waiter priority into sem->count bits 3..8 (no
  struct rw_semaphore growth).
- Patches 4-5: apply boost in set_load_weight() (p->prio and PI
  untouched); re-check queued holders on enqueue, preemption, and
  tick; drop on unlock.
- Patch 6: KUnit suite (16 cases, 20 tests).

Opt-in via CONFIG_RWSEM_SCHED_BOOST; disable at boot with
rwsem_sched_boost=0 (sticky static key keeps CFS hotpaths untouched).

Questions for this RFC
----------------------
- Is per-task tracking + weight boost acceptable for readers, or
  should this wait for Proxy Execution to cover rwsems?
- Track readers and writers, or readers only (leaving writers to PE)?
- Raw pointer slots (+64 B/task cacheline-aligned, disown/own) or a
  hash table?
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

Results (mean high-priority waiter latency, measured on v2)
-----------------------------------------------------------
- KUnit (UML, nice +19 reader + 4 nice 0 hogs, nice -10 writer):
  1813 -> 50 ms (-97.2%, median of 3; control 1.77-1.81 s).
- QEMU x86_64 -smp 4 (TCG), mmap_lock, same setup (10 runs):
  445.8 -> 8.7 ms within one image (-98.1%, max 14.9 ms, 0/200 > 16 ms;
  BASE 394.4 ms, TCG shifts up to 20% across images).
- ARM64 phone (older 6.18 backport), mmap_lock, nice -10 vs. 7 hogs:
  46.95 -> 8.89 ms (-81.1%) unpinned, 229.5 -> 19.4 ms (-91.5%) mid.

Costs and non-results
---------------------
- UML uncontended fastpath (v2, boost=0 -> 1, median of 3): read
  16.9 -> 20.2, write 17.1 -> 19.8, nested read 16.9 -> 21.8 ns/op;
  boosted holder cycling an unrelated rwsem: 28.5 ns/op (v3 skips
  recomputation on unrelated inner unlocks via cached boost_slot).
- Tick scan: walks up to 16 queued holders per tick under rq->lock
  (round-robin, up to 4 sem->count reads each); not measured alone.
- Waiter prio rescan: O(1) when waiters share priority; losing a sole
  top waiter rescans at most 64 remaining waiters under wait_lock.
- QEMU (v2, boost=0 -> 1, 10 runs): madvise +2.4%, mprotect +1.4%
  (+0.4% median); equal-priority contention -4.3% mean, -5.6% median
  (196-240 ms on vs. 195-268 ms off).
- ARM64 (same backport): madvise -2.2%, mprotect +0.2%; boot-time
  hackbench +6.6% and pipe +0.2% (settled -8.7% and -0.7%);
  equal-priority contention -10.6% mid-pinned, -2.8% mean / +12.1%
  median unpinned.
- Browser warm launch from zRAM (same backport, 22 vs. 23 runs):
  +2.4% (p=0.45); holders spent 91-96% of inversion in D state (I/O).
- Reader count loses 1 bit (22 bits on 32-bit, > PID_MAX_LIMIT).
  Memory: +64 B/task_struct (cacheline-aligned), +0 B/rq
  (rwsem_holders fits in existing alignment padding in struct cfs_rq).

Changes in v3
-------------
- Add rwsem_disown_read()/rwsem_own_read() combining lockdep and boost
  slot handoff per Christoph Hellwig's review; convert btrfs io_uring
  encoded reads and drop btrfs_lockdep_inode_{release,acquire}().
- Cacheline-align struct rwsem_sched_boost (+64 B/task_struct); add a
  sticky rwsem_boost_used_key (serialized by rwsem_boost_lock) so
  rwsem_sched_boost=0 keeps CFS hotpaths untouched; move rwsem_holders
  into existing cfs_rq alignment padding (+0 B/rq, hot cacheline).
- Cap rwsem_waiter_prio_recalc_delta() at 64 waiters (lowering to
  prefix max on cap and O(1)-checking first_waiter when top_bits==0);
  coalesce waiter prio publishing in rwsem_down_write_slowpath() and
  rwsem_mark_wake(); set owner before __rwsem_del_waiter() in
  rwsem_try_write_lock().
- Cache boost_slot to skip unrelated inner unlocks; share
  calc_load_weight() for a single cgroup hierarchy walk and single
  reweight_eevdf() call; rescale load_avg when last_update_time==0 in
  rwsem_boost_clear_fair(); handle sched_delayed sleepers in
  rwsem_boost_should_resched_fair(); unlink on pick and reweight
  before __enqueue_entity() in put_prev_task_fair(); compare h_load
  weight in rwsem_boost_should_preempt_fair().
- Harden KUnit tests (disown/own coverage, tear-free 32-bit reads,
  KCSAN-clean helpers, Proxy Execution blocked-donor test, HZ=100
  margin, clean rwsem_sched_boost=0 skip) and document
  rwsem_sched_boost_test.benchmark= in kernel-parameters.txt.

Changes in v2
-------------
- Boost fair load weight only (leave p->prio, static_prio, PI alone).
- Pack waiter prio into sem->count (32 B rwsem); lockless drop check.
- Move all hooks into fair.c; drop idle-balance pull; handle Proxy
  Execution donors and delayed dequeue.
- Split into 6 patches, opt-in Kconfig, fixed 4 slots, 16 KUnit cases.

Based on tip/sched/core (74ce3843347b).
v2: https://lore.kernel.org/all/20261201062738.1047159-1-penghuang@google.com/
v1: https://lore.kernel.org/all/20261119224954.196990-1-penghuang@google.com/

Tool disclosure (Documentation/process/generated-content.rst): an
LLM-based coding assistant (Gemini, via Google-internal tooling) helped
draft parts of the code, changelogs, KUnit tests, and this letter, and
ran review, refactoring, and test passes.  I reviewed and edited all of
it and take full responsibility for the series.


Peng Huang (6):
  locking/rwsem: Track held rwsems per task
  btrfs: Use rwsem_disown_read()/rwsem_own_read() for io_uring reads
  locking/rwsem: Publish the top waiter priority
  sched: Apply rwsem holder boost to the fair load weight
  sched/fair: Boost rwsem holders with contended high-priority waiters
  locking/rwsem: Add KUnit tests for scheduler priority boost

 .../admin-guide/kernel-parameters.txt         |   11 +
 fs/btrfs/ioctl.c                              |   21 +-
 fs/btrfs/locking.h                            |   10 -
 include/linux/rwsem.h                         |   84 +
 include/linux/sched.h                         |   36 +
 init/init_task.c                              |    7 +
 kernel/Kconfig.locks                          |   15 +
 kernel/locking/Makefile                       |    1 +
 kernel/locking/rwsem.c                        |  546 +++++-
 kernel/locking/rwsem_sched_boost_test.c       | 1619 +++++++++++++++++
 kernel/sched/core.c                           |  114 +-
 kernel/sched/fair.c                           |  405 +++++
 kernel/sched/sched.h                          |   65 +
 lib/Kconfig.debug                             |   17 +
 14 files changed, 2890 insertions(+), 61 deletions(-)
 create mode 100644 kernel/locking/rwsem_sched_boost_test.c


base-commit: 74ce3843347b0fe192e9bf29f46e1a266515defa
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

