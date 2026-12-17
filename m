Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797478120;
	b=JG5mMvc5NF4ljUyskUKCnZr9QK0opPHPfW7ezUcM8Nw7l5qcgdDvUuh/NR+eFbdZpQKF
	 vfWNACbyOvmMkKc/0z3ib5dL3a9oqtXUe77rvWjRQK+b43HCQxqsRW6zdnrebD0Utyv62
	 ywVz641R1ABMzmIuiujC772EMcUBq170nywfexVxIejUt/WpkKrhhlLZxnrR4Ir/j71me
	 LTs5zOZjJONmwhv4T4c8JLzNYkSBog9Ex8uSxt7g/5fobTvOVrZ+FpIfJBRdT9/mPDU/Y
	 vvMIk/kuJLU+NHmv67MzpxhRv/7SLi4TlROatdFQbUDPXvKIvq0S4y/4CFMTt0ILpug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797478120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=uJuBj6NXgNdOEqKpI/nyTsOv4148vUIGvzK9fipzoMU=;
	b=VJLR9QrG2slUvCyNRhePVgOxdRgw0V0WABQ3OiznUSdd/0D5ews2Y0pNWmkgREzaDQMe
	 Doss+U7vDQo187MznOJlOylqKhPRUrDFczCtq/DJ6O9REIxGwk7m01xYluL4Mw4Pi5QUt
	 dhmz+xDYa9ImgBjgqk2sn7I6hcpEorNWGT/OgOxSHWaPfCP0i2ay8S+IlZ7hiZJsqLzEw
	 EXmZ4xFuLfckv0lmuN3kYl6VS8tlh2qjxzNWcRKO30nueB/vCg5n5QFlGdx4waZxtHMt9
	 /et3KtaGycI8IfsGSLop/7kspMgO/ibMuUrElr49eFzAEtTcEPbzxY8j7PyKwIro6Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dylanbhatch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MisEPfbN;
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E21A606A320
	for <linux-rt-devel@lists.linux.dev>; Thu, 17 Dec 2026 03:28:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E21A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dylanbhatch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MisEPfbN
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b60de2726bso347206a91.3
        for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 19:28:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797478119; x=1798082919; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uJuBj6NXgNdOEqKpI/nyTsOv4148vUIGvzK9fipzoMU=;
        b=MisEPfbNSXB5SoeSToGtd1un/YIYxDcABBwdZ20TO4ndxpNCkCb3pngMdnJyLScWZi
         TF554iRK0TPvBUX1gR98g/z+RmJyef3aYXTrCH7IlDYdLnMs4xmB8ah9cXqPJoKUxmZa
         fX4f0UvWgIrPG8wPZYV0V4+LldUWRdarCN/5umSOFUNaQW3506CiL78ifUxSTuvAduhA
         2fMQ8i+dpy68PG6qhw3Gu5xi4SZaxnxb4Ml7WmKFymVNUc3yGxLsBJG8fN0+gX5h6e0x
         x7UceAGJkTfdcWEqs9OOHi6gH4olznYcsfuZMvF6xolE5hmsMTuGvnRK6znfZIMiJmjn
         uZJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797478119; x=1798082919;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uJuBj6NXgNdOEqKpI/nyTsOv4148vUIGvzK9fipzoMU=;
        b=tcVjAuDDmTuiuHy+qVFUabZ/Dje8MXiUOKwxFQ3HYVg6zl3jcg4SYyVEEh5ATLgj6y
         E/Xj+2csIVe/3yTDWHiowtKxBoHsB4BTePnO2G3Lc/Z5QJl8RUe8s8Ig+VYhGlvxbYml
         rUnGiQ2QV5VCE/zLlPSn2LnekzmVBlIiOI6STWtlb942+E5gYnOen4b/iYQVc7IlOTEa
         DsCJf9f4BlqvDLRE/mf6ihPUeLyy5bTdJsB0HMYgX7YCQmbtU/2lB/fTwWfYpW5LON/z
         HZ1QxdsTWztKzog3vYYulQTkMHW51Ee2i2flP5N9gOdpNBDpNb3t8nx12/skLmp+SnED
         Jgww==
X-Forwarded-Encrypted: i=1; AL+hErHBoL3MKvg/nqpgTga1XXUdlFtTQJVskvx67ZI3ushQcPruDec1PoKZyrbgPQuWqQ/U2G/kA/PXolSgSpBTkw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFMli5a2VKVdxui1W8mBzoEwuSxsl2R783r/xWQZTAW+tr0FG68
	F51W3F3qrGbsM4dheATqQpHwDUDk2ii9Jaz/o8B59AqAtT4n/fQ9yI5N7PWJfwTdseaTPzS+8Pu
	Q1vNOUWNYvyvelK/N5FUSgqIXNg==
X-Received: from pjbev9.prod.google.com ([2002:a17:90a:eac9:b0:3b0:97c3:9009])
 (user=dylanbhatch job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:39ab:b0:3ab:3384:1a44 with SMTP id 98e67ed59e1d1-3b9701cc36dmr357238a91.12.1797478118499;
 Wed, 16 Dec 2026 19:28:38 -0800 (PST)
Date: Thu, 17 Dec 2026 03:28:28 +0000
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
Message-ID: <20261217032833.1541166-1-dylanbhatch@google.com>
Subject: [PATCH v3 0/5] sched, livepatch: Fix transition stall for CPU-bound tasks
From: Dylan Hatch <dylanbhatch@google.com>
To: Josh Poimboeuf <jpoimboe@kernel.org>, Miroslav Benes <mbenes@suse.cz>, Petr Mladek <pmladek@suse.com>, 
	Joe Lawrence <joe.lawrence@redhat.com>, Song Liu <song@kernel.org>, 
	Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Shuah Khan <shuah@kernel.org>, "Rafael J . Wysocki" <rafael@kernel.org>
Cc: Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Thomas Gleixner <tglx@kernel.org>, 
	Clark Williams <clrkwllms@kernel.org>, Pavel Machek <pavel@kernel.org>, Len Brown <lenb@kernel.org>, 
	Jiri Kosina <jikos@kernel.org>, Ian Rogers <irogers@google.com>, live-patching@vger.kernel.org, 
	linux-pm@vger.kernel.org, linux-rt-devel@lists.linux.dev, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Dylan Hatch <dylanbhatch@google.com>
Content-Type: text/plain; charset="UTF-8"

Commit 676e8cf70cb0 ("sched,livepatch: Untangle cond_resched() and
live-patching") moved klp_sched_try_switch() from cond_resched() into
__schedule() and gated it on READ_ONCE(curr->__state) & TASK_FREEZABLE.
This causes livepatch transitions to stall when CPU-bound kthreads,
PF_USER_WORKER threads (such as vhost-<pid> or io_uring SQPOLL), or user
tasks in long kernel loops spin with cond_resched():

1. Even when __schedule() is entered via preemption or an unfreezable
   sleep (such as PF_NOFREEZE kthreads or PF_USER_WORKER threads
   sleeping in TASK_INTERRUPTIBLE), curr->__state does not have
   TASK_FREEZABLE set, so klp_sched_try_switch() skips the task.
2. A sole runnable task spinning in the kernel never gets
   TIF_NEED_RESCHED set during sched_tick(). In klp_send_signals(),
   wake_up_state(task, TASK_INTERRUPTIBLE) is a no-op for a
   TASK_RUNNING task, and set_notify_signal() sets TIF_NOTIFY_SIGNAL
   without TIF_NEED_RESCHED, so the resulting reschedule IPI returns to
   kernel mode without entering __schedule().

During v2 review, it was asked whether aligning livepatch transitions
strictly with freezer points (keeping TASK_FREEZABLE in
klp_sched_try_switch() and adding hooks in try_to_freeze() /
kthread_freezable_should_stop()) would be sufficient. Freezer and
livepatch requirements diverge in several cases:
- PF_NOFREEZE kthreads (the default for kthreads, including kworkers)
  are skipped by the freezer but still must be livepatched.
- PF_USER_WORKER threads (e.g. io_uring SQPOLL) wake on
  TIF_NOTIFY_SIGNAL and return from get_signal() before reaching
  try_to_freeze(), while still freezing cleanly on suspend.
- Kthreads and user tasks spinning in cond_resched() loops while holding
  locks cannot call try_to_freeze(), whereas livepatch only requires
  that none of the patched functions are on the task's stack.

At the same time, hooking try_to_freeze() and
kthread_freezable_should_stop() is a useful complement because those
sites switch tasks synchronously in normal process context without an
in-kernel interrupt pt_regs frame on the stack.

Patch 1 fixes a race in klp_check_stack_func() (pre-existing for tasks
preempted off-CPU and widened when klp_sched_try_switch() runs on
in-kernel preemption) where a task preempted inside klp_ftrace_handler()
or ftrace_caller still has func->old_func on its stack after ftrace_regs
has been redirected to func->new_func or prev->new_func.

Patch 2 fixes a race between lockless __klp_sched_try_switch() readers
and module load/unload (klp_module_coming() / klp_module_going()) by
initializing ops->func_stack before linking ops onto klp_ops in
klp_patch_func(), lazily pausing/synchronizing klp_sched_try_switch()
under klp_mutex when loading or unloading a module targeted by an active
patch, and ordering prior updates with smp_wmb() in klp_resched_enable()
for !CONFIG_JUMP_LABEL builds.

Patch 3 fixes the transition stalls by replacing the TASK_FREEZABLE
check in klp_sched_try_switch() with TIF_PATCH_PENDING and restricting
it to SM_NONE / SM_PREEMPT (skipping SM_IDLE and SM_RTLOCK_WAIT),
kicking still-running unmigrated tasks via resched_cpu() in
klp_send_signals(), skipping exiting tasks (current->exit_state != 0)
in __klp_sched_try_switch() alongside a klp_synchronize_transition()
barrier after klp_resched_disable() when unpatching/replacing, and
adding explicit preemption guards in klp_copy_process() and
klp_try_switch_task(current) for CONFIG_PREEMPT_RT.

Patch 4 adds klp_try_to_freeze() to try_to_freeze() and
kthread_freezable_should_stop() so freezable kthreads and kthread
workers also get clean, exception-free transition points even when no
freeze is active.

Patch 5 adds a livepatch kselftest (test-cond-resched.sh) covering both
the klp_try_to_freeze() path (try_to_freeze() and
kthread_freezable_should_stop() freezable kthreads) and the
klp_send_signals() reschedule path (CPU-bound kthreads and user tasks
spinning in kernel cond_resched() loops).

Note on reliable stacktraces across exception boundaries:
The try_to_freeze and kthread_freezable subtests switch in normal
process context without an in-kernel interrupt frame and pass on all
architectures with reliable stacktraces. For the cond_resched()
subtests, because _cond_resched() is a no-op under CONFIG_PREEMPTION=y,
a sole runnable spinning task enters __schedule(SM_PREEMPT) from
preempt_schedule_irq() with an in-kernel interrupt pt_regs frame on the
stack. Switching the task in klp_sched_try_switch() therefore requires
arch_stack_walk_reliable() to support unwinding across in-kernel
exception frames. This works on x86_64 with CONFIG_UNWINDER_ORC=y, where
all subtests of test-cond-resched.sh pass with this series.

On architectures or configurations where arch_stack_walk_reliable()
currently rejects in-kernel exception frames (arm64, powerpc, s390, or
x86 with CONFIG_FRAME_POINTER=y), the kthread and usertask subtests
expose this limitation and will fail until exception-boundary unwinding
is supported. On arm64, they pass when combined with the proposed kernel
SFrame unwinder series [1]; an in-kernel Minimal DWARF CFI (.eh_frame)
unwinder has also been proposed [2].

This series is also available on github [3].

Ref:
[1]: https://lore.kernel.org/all/20261117020648.323464-1-dylanbhatch@google.com/
[2]: https://lore.kernel.org/all/20261125061523.1540234-1-irogers@google.com/
[3]: https://github.com/dylanbhatch/linux/tree/stall-v3

---
Changes since v2:
https://lore.kernel.org/all/20261125041900.3243569-1-dylanbhatch@google.com/

 - (Sashiko) Add prep patch 1 checking func->old_func in
   klp_check_stack_func() so a task preempted inside klp_ftrace_handler()
   or ftrace_caller before the stack return address is updated cannot be
   transitioned while ftrace_regs still points at func->new_func or
   prev->new_func.
 - (Sashiko) Add prep patch 2 initializing ops->func_stack before
   linking onto klp_ops, pausing/synchronizing klp_sched_try_switch()
   during klp_module_coming() / klp_module_going(), and adding smp_wmb()
   in klp_resched_enable() so lockless readers cannot race with module
   load/unload mutations on klp_ops or obj->patched.
 - (Sashiko) Restrict klp_sched_try_switch() in __schedule() to SM_NONE
   and SM_PREEMPT (skipping SM_IDLE and SM_RTLOCK_WAIT), skip exiting
   tasks (current->exit_state != 0) in __klp_sched_try_switch(), and
   synchronize after klp_resched_disable() before unpatching/replacing
   in klp_complete_transition().
 - (Sashiko) Keep resched_cpu() private (declared in
   kernel/livepatch/transition.h like kernel/rcu/rcu.h) and avoid
   duplicate kick_process() + resched_cpu() IPIs in klp_send_signals().
 - Keep PF_USER_WORKER tasks on the TIF_NOTIFY_SIGNAL path in
   klp_send_signals() so sleeping io-wq workers still break out of
   interruptible waits inside livepatched functions, while running
   workers fall through to resched_cpu().
 - Guard klp_copy_process() and klp_try_switch_task(current) against
   preemption under CONFIG_PREEMPT_RT where tasklist_lock is preemptible.
 - (Peter) Add patch 4 introducing klp_try_to_freeze() in
   try_to_freeze() and kthread_freezable_should_stop() (with inline
   TIF_PATCH_PENDING gating, static-key re-check under preempt disable,
   and exported symbols for modular callers) as a complement to patch 3.
 - Extend test-cond-resched.sh / test_klp_cond_resched with
   try_to_freeze and kthread_freezable subtests covering patch 4, and
   harden the test harness (watchdog handling, PREEMPT_RT/threadirqs/
   rcutree.use_softirq skips, housekeeping/non-contiguous CPU selection,
   cpus_read_lock(), signal/refcnt/RV-reactor/O_APPEND cleanup, and
   klp_patch_pending() + patch_state/deadline loop exit).

Changes since v1:
https://lore.kernel.org/all/20261117045254.1048298-1-dylanbhatch@google.com/

 - (Josh) Drop the sched_tick() hook and instead force still-running
   tasks through __schedule() from klp_send_signals(), avoiding per-tick
   preemption and reliable stack-walk overhead on unpatched tasks.
 - Use resched_cpu() rather than set_tsk_need_resched() + kick_process()
   when kicking remote tasks in klp_send_signals(), and apply it to all
   still-running tasks (including user tasks spinning in kernel mode).
 - Update test-cond-resched.sh to deterministically exercise the
   klp_send_signals() reschedule path for both kthreads and user tasks
   spinning in kernel mode.
 - (Sashiko) Bounds-check target_cpu against nr_cpu_ids before calling
   cpu_online() in test_klp_cond_resched.

Dylan Hatch (5):
  livepatch: Check old_func in klp_check_stack_func()
  livepatch: Synchronize klp_sched_try_switch() with module load/unload
  sched, livepatch: Fix transition stall for CPU-bound tasks
  freezer, livepatch: Try livepatch switch in freezer entry points
  selftests/livepatch: Add cond_resched() and freezer transition tests

 include/linux/freezer.h                       |   8 +-
 include/linux/livepatch_sched.h               |  19 +-
 kernel/kthread.c                              |   3 +
 kernel/livepatch/core.c                       |  15 +
 kernel/livepatch/patch.c                      |   3 +-
 kernel/livepatch/transition.c                 | 167 ++++++--
 kernel/livepatch/transition.h                 |   9 +
 kernel/sched/core.c                           |   3 +-
 tools/testing/selftests/livepatch/Makefile    |   3 +-
 .../selftests/livepatch/test-cond-resched.sh  | 387 ++++++++++++++++++
 .../selftests/livepatch/test_modules/Makefile |   1 +
 .../test_modules/test_klp_cond_resched.c      | 235 +++++++++++
 12 files changed, 816 insertions(+), 37 deletions(-)
 create mode 100755 tools/testing/selftests/livepatch/test-cond-resched.sh
 create mode 100644 tools/testing/selftests/livepatch/test_modules/test_klp_cond_resched.c


base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

