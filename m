Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797532975;
	b=iKSEdEumuPUDTAILLFo0g+Hi76T5ZP0yPX27m2+gulQ4E+O3DZfHbbdbTI40RbD1Gksq
	 FcaaP/FWy/sQdCi6pXAFsxA09n6/b0T/Z6SH91wUoTVm+f9lyuzCeQ+AMlBZsQfqKgUmD
	 Z7j+zRZItlLeWEoHXXrvbJ4oUUEznbYuAqRcHbQA9dLMk0xqpYnXBabv6ybTgtFBXHmpo
	 mpPiUhmSzjWCh/sLV8+UmEhuwlf6+spZ0+YtCRkANBfOn2H4hM88J/dAqQ5W4j0+6WIBp
	 OWUj8pmhTm0bQgljwoDiGOhPbTitDqkoKCjv4lT6zd64z2ZBPlzUjt29n0izhJVKS0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532975;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yGsuRs3XGEeS9Dr2pJoA4xdbB5IC9NHbW60bbt7wclc=;
	b=btuG+kvW75FqOujf7d2KG/dBx+I+3vICeOc554wczO3FB93GpXnM8bN0QVqoPc4FnWMU
	 p7QOfWKMv6XxDYRx4ce1gontJVi/PaieuY6AV9COfY1n1bc59v14fkZeOi7QPqFHb+JOd
	 +qHv6ugtvFM0VpBzI9Eww7dCAWI2js31f6TA5q/WED/IaDQU1fnDZHB/5Vme7Pywgzb4P
	 tTKk0q3INFpTQvQFSJgAH2qt/V4cvffLpidUKJUNNPXCq99sjW5P7OeBEdH9Z02Ud1fE8
	 l/R9SXTR9tY0QF+h8cmBDO8LslMjwbiSZa3LcCDDSf9DZ9MHtcOhf8k+XexF1scJmPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=pJgZorHb;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4186D606A338
	for <linux-rt-devel@lists.linux.dev>; Thu, 17 Dec 2026 18:42:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4186D606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=pJgZorHb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797532973;
	bh=yGsuRs3XGEeS9Dr2pJoA4xdbB5IC9NHbW60bbt7wclc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=pJgZorHbP4tcJ4WTQbOIyWy2JNh1L//U2LhaN7lsOjVavhfUnXaRp6zAGJmC1Rt6K
	 IASomLxKzr8mfNS0dn4PbRepPsUOowf7JHAK35rQhnwSC/ueJTlGa7L1jhMUXcLsld
	 mvHf5VLRaVfnjAA7GNG2/zuQ2vNxI9zYWSCjIE2Pl/67HVCBBxoXPPw+cHPRWoykgW
	 G/IjQtUtxWJ0N0vXUG/XF2hpH0AQnaY8f5olw+5nMW4M53nqay7Ra4+0kNx9qazV/u
	 yFdG14LJjgXHH3yG3z2e0Y27Rwh2rB1a6ralADpdM+SwHa+DFOiMFktmNAvvJf3DnU
	 2wPATb09feS8g==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jr05n26TwzhdW;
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
Subject: [PATCH v4 1/8] locking/rtmutex: Stop spinning on the owner when the waiter is woken
Date: Thu, 17 Dec 2026 13:42:44 -0500
Message-ID: <20261217184253.949709-2-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217184253.949709-1-mathieu.desnoyers@efficios.com>
References: <20261217184253.949709-1-mathieu.desnoyers@efficios.com>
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

rtmutex_spin_on_owner() does not abort spinning if the task state
returns to TASK_RUNNING. This can happen if the task receives a signal
or timeout. It will continue to spin on the lock as long as the owner is
on the CPU and so delaying the processing of the signal or timeout
condition.

This affects PI futex users in general and ww_mutexes users on
PREEMPT_RT.

Stop spinning when the task state changes to TASK_RUNNING. Return true
to let the caller check condition again instead going to the scheduler.
Skip this in rtlock_slowlock_locked() which can not be interrupted and
always needs to acquire the lock.

Fixes: 992caf7f1724 ("locking/rtmutex: Add adaptive spinwait mechanism")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Reviewed-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: stable@vger.kernel.org
---
 kernel/locking/rtmutex.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/kernel/locking/rtmutex.c b/kernel/locking/rtmutex.c
index 5a9534c715b8..0ea27f442d03 100644
--- a/kernel/locking/rtmutex.c
+++ b/kernel/locking/rtmutex.c
@@ -1494,7 +1494,8 @@ static __always_inline void __rt_mutex_unlock(struct rt_mutex_base *lock)
 #ifdef CONFIG_SMP
 static bool rtmutex_spin_on_owner(struct rt_mutex_base *lock,
 				  struct rt_mutex_waiter *waiter,
-				  struct task_struct *owner)
+				  struct task_struct *owner,
+				  bool check_wakeup)
 {
 	bool res = true;
 
@@ -1510,6 +1511,11 @@ static bool rtmutex_spin_on_owner(struct rt_mutex_base *lock,
 		 * the rcu_read_lock() ensures the memory stays valid.
 		 */
 		barrier();
+		/* If became running, trylock again or abort (signal/
+		 * timeout)
+		 */
+		if (check_wakeup && task_is_running(current))
+			break;
 		/*
 		 * Stop spinning when:
 		 *  - the lock owner has been scheduled out
@@ -1531,7 +1537,8 @@ static bool rtmutex_spin_on_owner(struct rt_mutex_base *lock,
 #else
 static bool rtmutex_spin_on_owner(struct rt_mutex_base *lock,
 				  struct rt_mutex_waiter *waiter,
-				  struct task_struct *owner)
+				  struct task_struct *owner,
+				  bool check_wakeup)
 {
 	return false;
 }
@@ -1665,7 +1672,7 @@ static int __sched rt_mutex_slowlock_block(struct rt_mutex_base *lock,
 			owner = NULL;
 		raw_spin_unlock_irq_wake(&lock->wait_lock, wake_q);
 
-		if (!owner || !rtmutex_spin_on_owner(lock, waiter, owner)) {
+		if (!owner || !rtmutex_spin_on_owner(lock, waiter, owner, true)) {
 			lockevent_inc(rtmutex_slow_sleep);
 			rt_mutex_schedule();
 		}
@@ -1890,7 +1897,7 @@ static void __sched rtlock_slowlock_locked(struct rt_mutex_base *lock,
 			owner = NULL;
 		raw_spin_unlock_irq_wake(&lock->wait_lock, wake_q);
 
-		if (!owner || !rtmutex_spin_on_owner(lock, &waiter, owner)) {
+		if (!owner || !rtmutex_spin_on_owner(lock, &waiter, owner, false)) {
 			lockevent_inc(rtlock_slow_sleep);
 			schedule_rtlock();
 		}
-- 
2.47.3

