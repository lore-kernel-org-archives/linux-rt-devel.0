Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797532975;
	b=JUMvKV68AWtD4Jfc7ZkaYKGG67DzNFqeRDn5MiQPcusQli9jOxAymdhNv/BWxAhwgBpe
	 ENmqeDT+lso5s7FCBvW/yVM3D3DVupSh6dnOGvYe1QxjtGyx7ftoBG9mGEaaW+FhU5y8r
	 GFjx/2cmwmOJ5Ix9CLU1FvVgYyTpnvmr9+41Hq05uYCqw8C+OnE3RegjtTBXoTPUq4IVl
	 /aJObBprF0uFyK/a6TqnHqc6IySDTI5noUd1dOstmuPVVYs+hIcZwZ6Jpf5XNoidqRqB4
	 TwpAGlkTcgztjDu6I8qq45wcRm+35+oM4dO/cVZxOg20xPStuIJbA37obwcBOT6l9Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532975;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=CnadBjTGijY2tIQxcBwxeMSaySCvOzqBqY+zKvIQ1lU=;
	b=sfl4RzmJW7GRHSYRwEbPBMcpOhqLN+UQMkqyto85nHidq8d+2JQ+gQQNXpn3r3Jl/k8R
	 nfEh20G9shNxCJT5ANr7QjU3h3/KuKqPZUN/0MWBkbPOWWrJp/Yr6KcsLRShNyNeIr8X5
	 6hfEXM1Szjc3CS5ywcktuA4rBQ4fI6n0+gufmlCMqDSvd89UdS/czd47tXuGuNvtXg83P
	 pVja93NxpbY7sujYp0ddTdxNVG6AHoYn148B14P5lGQOo4j7rU3Pv6zqPUsX79lKNGnQ2
	 9KTdIpaxa8UhP+9jKDv/edY6LqYi4LR3zstj0/ZKCsqeR7oSX/9oTPPgV2MqxmsGbCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=o+dMHGNG;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41632606A332
	for <linux-rt-devel@lists.linux.dev>; Thu, 17 Dec 2026 18:42:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41632606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=o+dMHGNG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797532973;
	bh=CnadBjTGijY2tIQxcBwxeMSaySCvOzqBqY+zKvIQ1lU=;
	h=From:To:Cc:Subject:Date:From;
	b=o+dMHGNGjShX8sJP5AByWRVXUHmrlBncgwQ56vlTUG8fZu9iWpX05jydEeYGELgBx
	 LC9NYr2TTW99Ys3NkphgodkzsZH4KWHSX6NxPShPiSXr/Nhj1VTHmk4jF+Psr8KBee
	 3rS1G8s3b7FqTRm9sGFaOnXKA5SYUZlBXQTsJGQls76VMRzdp/qPH/aEXM/3IfMQ+/
	 9RQjS/rnBw+I43Ade+zrEt0lhaDEWYTzI8ozQc/aawQXMUjW+w4dPsQiOlV1T8RUNO
	 /FEDoAeKsqNelAVygbzsWMc3d1ZBNeAyvfgM5tdyI23wa8jH5HmftkZIx04cwL3DQg
	 XGZk1L8t6kTaQ==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jr05n19Wxzgky;
	Thu, 17 Dec 2026 13:42:53 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: peterz@infradead.org,
	tglx@kernel.org,
	mingo@redhat.com
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	will@kernel.org,
	boqun@kernel.org,
	longman@redhat.com,
	rostedt@goodmis.org,
	bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	dvhart@infradead.org,
	dave@stgolabs.net,
	andrealmeid@igalia.com,
	shuah@kernel.org,
	juri.lelli@redhat.com,
	linux-kernel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	linux-kselftest@vger.kernel.org
Subject: [PATCH v4 0/8] locking/rtmutex: priority inheritance fixes and tests
Date: Thu, 17 Dec 2026 13:42:43 -0500
Message-ID: <20261217184253.949709-1-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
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

Hi Peter, Thomas,

This series fixes four rt_mutex bugs and adds tests that catch them.
It also fixes a timing assumption in two futex selftests. A deadline
series on priority inheritance, not posted yet, has a test case that
needs patch 4.

Sebastian, patches 2, 3 and 5 keep your Reviewed-by. Their text
changed, and patch 5 also has the code changes from Sashiko's review
listed below. Please say if the tag no longer holds.

The fixes
=========

 1  Stop spinning on a running owner once the waiter is woken.
    Timeouts, signals and ww_mutex wounds are then no longer delayed.
 2  Initialize the ww_mutex context of a waiter, so that PREEMPT_RT
    reports PI futex deadlocks again.
 3  Clone a waiter's sort keys as it enters pi_waiters, so that the
    owner inherits the right priority.
 4  Continue the chain walk at an owner whose top waiter changed, so
    that the next owner gets the new priority.

The tests
=========

These patches add or fix tests:
- Patch 5 adds futex_lock_pi_inherit to the futex selftests, with
  cases for fixes 1, 2 and 3.
- Patch 6 adds a case for fix 1 to test-ww_mutex: an ABBA with both
  owners running.
- Patch 7 makes the futex_wait and futex_waitv selftests wait for their
  waiter to block. They failed now and then in loaded guests.
- Patch 8 adds two cases for fix 4 to futex_lock_pi_inherit.

Each case for a fix fails without that fix: on v7.4-rc1 for patches 5
and 6, and on v7.4-rc6 for patch 8. The commit messages give the
configuration each case needs. With the series on v7.4-rc6, these
cases pass, with and without PREEMPT_RT. So do the locking API
selftests, locktorture's rtmutex_lock and most futex selftests. These
three tests fail with and without the series:
- Without PREEMPT_RT, futex_requeue_pi times out.
- Without PREEMPT_RT, futex_requeue_pi_signal_restart times out now
  and then, when its output goes to a serial console.
- The stress part of the ww_mutex selftest fails with -35 (-EDEADLK).
  Sebastian traced it to the timeout added by
  commit cfa92b6d5207 ("locking/ww_mutex/test: Make sure we bail out
  instead of livelock").

An LLM coding assistant wrote these patches, the tests and their
messages, under my direction and review. The message of patch 1 is
Sebastian's text from his review of v2.

Changes since v3
================

- Rebased on v7.4-rc6. No conflict.
- Patch 4, from Sebastian's review:
  - The message shows the setup as a graph. L1' is now L3.
  - It says why the walk stops at M.
  - It says that a timeout can hit the same check one owner further up,
    on a longer chain.
- Patch 5, from Sebastian's review: each thread is named after its
  variable, to follow it in a trace.
- Messages and comments reworded after a new read:
  - Patch 2 limits the max_lock_depth claim to a chain of SCHED_OTHER
    tasks.
  - Patch 3 shows its setup as a graph, and says why a waiter has two
    copies of its sort keys.
  - Patches 5 and 8 show the lock setup of their cases as graphs.
  - Patch 6 says why its old ABBA cases miss the bug. Its comment on
    the start of the two threads was wrong, and is fixed.
  - Patch 8 no longer gives run counts.
- Patch 5, from Sashiko's review:
  - It passes with a nonzero nice value.
  - Each case skips without PI futexes.
  - Its thread stacks are at least _SC_THREAD_STACK_MIN, as
    pthread_attr_setstacksize() requires.
  - Its signal handler no longer stores a 64-bit atomic. Such an
    atomic can take a lock on a 32-bit CPU.
  - signal_owner_running stops at the first signal not handled within
    2s. A late handler could count for the next signal.
- Patch 7, from Sashiko's review: futex_wake_blocked() measures its
  timeout with CLOCK_MONOTONIC instead of counting 1ms sleeps.
- Patch 7 has Fixes: tags for the two tests it fixes.
- Patch 8 skips without PI futexes, as patch 5 does. Its new case
  top_waiter_moves_timeout covers the timeout case of patch 4, which
  came up in Sebastian's review.

The v3 cover letter lists the changes since v2.

Based on v7.4-rc6, 292ac9b693fa. It also applies as is to tip
locking/urgent (ba420d5fc5d3), locking/core (98b4d9a1ea9e) and master
(c4a46bcc9cc5), and to mainline db76e4b3b62c (v7.4-rc7+).

v3: https://lore.kernel.org/all/20261209165638.570115-1-mathieu.desnoyers@efficios.com/
v2: https://lore.kernel.org/all/20261108141347.1525532-1-mathieu.desnoyers@efficios.com/
v1: https://lore.kernel.org/lkml/20261106235931.1478800-1-mathieu.desnoyers@efficios.com

Mathieu Desnoyers (8):
  locking/rtmutex: Stop spinning on the owner when the waiter is woken
  locking/rtmutex: Initialize the ww_mutex context of a waiter
  locking/rtmutex: Clone the sort keys in rt_mutex_enqueue_pi()
  locking/rtmutex: Do not stop the chain walk at an owner whose top
    waiter changed
  selftests/futex: Test priority inheritance on PI futexes
  locking/ww_mutex/test: Time an ABBA with both owners running
  selftests/futex: Wait for the waiter to block in futex_wait and
    futex_waitv
  selftests/futex: Test a chain walk past a moved top waiter

 kernel/locking/rtmutex.c                      |  43 +-
 kernel/locking/rtmutex_common.h               |   1 +
 kernel/locking/test-ww_mutex.c                | 248 +++++
 .../selftests/futex/functional/.gitignore     |   1 +
 .../selftests/futex/functional/Makefile       |   3 +-
 .../futex/functional/futex_lock_pi_inherit.c  | 967 ++++++++++++++++++
 .../selftests/futex/functional/futex_wait.c   |  22 +-
 .../selftests/futex/functional/futex_waitv.c  |  21 +-
 .../testing/selftests/futex/functional/run.sh |   3 +
 .../selftests/futex/include/futextest.h       |  29 +
 10 files changed, 1293 insertions(+), 45 deletions(-)
 create mode 100644 tools/testing/selftests/futex/functional/futex_lock_pi_inherit.c


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.47.3

