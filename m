Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798212147;
	b=ckRLSMmLZFoVOshjp7iLZOoeiJMmYDT/59lq/p2LxGBREdutoTzXNhd4fmsOUfEYHuIE
	 NalnL+pQphJoe9uRWvbaD2aaWEPVxK6Z1ypW+pmjiE6tAn/NVKxXwMhQ8rRY/EJTBx+G7
	 qtoR442AvwdRe0X7Y5zQffTkKidGjd+nzEI5iWY+mZMxLwfhJr/q4Jyu8YyWtlsL1NSiY
	 fyjME6hCky0yOzA/qFvBlBmZxcZ6ONJEmyyeOO01OFBpo3N6aph2x2B35iVGubK4Rtt4P
	 SbAiwUASpzbru4hrAZWi1xCs9kf1PrdjvgB/6iaSOn82azBgDUvqV2B7SomIRE12zTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798212147;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EfvnxsDKdpHIj0hfi13AlChHL5+GjnrjNguFrYckyBk=;
	b=I+XtNvKkHeQUbQoUCaMXoP/b0sx5Bu4Vd4sXBDoDT/7/H0i0mLAjDKz9dy+swJzCXrDn
	 5XVjJrcPtFcdGbSkWQ0+NIgTzepHrKjGdShvz3bLhUzCYuN/hnh4g2ILvQoyNP5YQSajR
	 qulvQAqMBQmoBHDJKOfMdz1zJ7r6BYKCLk2V1N8uJz+sLB4LKshGpj0ztQKBKuh32l/Kk
	 RG82MPJoTqukZfFpDcFOb5B7sGDFtGFIT76PjZvx3oyjLgz7hN08RG+CeI54bT4+xqD8J
	 YMVIstkEK06SIGPvQM6gLTxdiN15mLnYbbPwCrih5NXDuiJ8ft6AFZnOFFG2bcv0cuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="gOuA/IXj";
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EA4D606A323
	for <linux-rt-devel@lists.linux.dev>; Fri, 25 Dec 2026 15:22:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EA4D606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gOuA/IXj
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1aefd1bf74aso3336104c88.1
        for <linux-rt-devel@lists.linux.dev>; Fri, 25 Dec 2026 07:22:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798212146; x=1798816946; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EfvnxsDKdpHIj0hfi13AlChHL5+GjnrjNguFrYckyBk=;
        b=gOuA/IXjEXlJKJegoOn5QD5V7FgdINt1EqUFMoIQ6c2sq86yPYJJ3fqBpwgC1iQVxn
         uptd1UOFgwnCrxYwUYJRIMjcr8sZKcwY3S5T+jdAezsrFlXActE++vLtQbpBvzdCmspZ
         hLUmL+ZoIBvZqUiGQ4bFX5QvcvuGFTYyRZ9HQBohY3/YsBEJpoOZopQ8mNxxX49oglxb
         oI8Y0P2c4F7HQ0NInJ/BFrJLhrgvXyEZfN9AjSRiKHoZT5ndbTrsPj07fdJzPZPFuvRF
         YlnovAxLdxI3NIkqVV/7oNZowMt5cnr8fD6RAhWzILkZHg4QTPOmEW7jzFLVrUthXHvy
         VYcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798212146; x=1798816946;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EfvnxsDKdpHIj0hfi13AlChHL5+GjnrjNguFrYckyBk=;
        b=n9wdOoteJpoT+jB5GkPIbZvoZ/FqYf3mQG9MIjwXD32K269VxgFQ8s7HX/AOU72Dhs
         Vs3anMuTdyU+9kczGG2lBIGSahMwz5ppOWQGTfcWEhOS6Tw3A/ubS70Gz7EuRYcslQ0/
         BpKSwtyI4bZCKsQQrIooksp3wDi5eaNdFBX7HVlye6H9/J59k0yqC4a4THhLvH9cdG/Y
         T3SbqX4PRPUKB4keQSZ1G0vRrqRjDyugPnccXRUMoDAPEBiVWgPxClgwp51GdfvikAZP
         jZvbFn48SX+Jl3gRwRXsryJHGStygVuESa3ZEeSLR/uCkr+wbRdxPwPdcv1QSEdQcMXX
         I0cg==
X-Forwarded-Encrypted: i=1; AL+hErEBjB8DpzDoPfkuIopi9+9TudZgOSColl4xL6xf2nSmczTiyNE4FC3EeRmVhOwF5Uo54i7dUGqim95zxnjFsg==@lists.linux.dev
X-Gm-Message-State: AB4q+uEaaDf5NwU6fJMHwapDdM14K8HvIM4hrIMft1ppKE7Oh4kA+klt
	x3kUD++HJ4Qhs9dHrW7iS0cG48SDmZMPUP3c61ZwEJCXB8NLKb6sC1hw
X-Gm-Gg: AZFdTZea9rXxJn1RIflraNQhdXHTdpLaUf/+i01R6EpP+C4JavvkWntBBNhk1BVDzv/
	qB2nw1BTDeEghoIuhM80ALNcASuKJsPj3E4O1rfiZB8m9uHMqSpkl3n2eNVGHVulUSNLgEVQFSv
	YvgFNDNbR9XD324DctRdDHdY8nyK0zdo2B5nZDbBJaBbdgNTBhoEONol67T7MxgVv5eLeczX13C
	TonoXYwt9duGW+bGEeE9St8/kyyvf+Pw0U9N5dEuFmNoHh9cqRPD4pM1tG68Z0Uurakka7d+vBM
	bkOwLIIH/CZ1SO7TL2kndjBPsDOKpKtCseqa4nOlcO81goz4KknYvFuQBikMf2TCtaTiIEMR9nx
	q5Huf24YUAgN72uNv2Yc1UCIv/Bn2ime6AmVQKiuRD4gZoegur1EnbbHBugHZCgVEuBTD249Oq6
	/W89nlAJYx5nKyJIECRGdjuErZTSc+IDeoFjVsnZkZbO30dwKfhf7XnMTzuYetIhFYNXKNT6BTq
	EI8w8ILzS9OeA8G2WgINkAL5qgX2WVDk7nnuksYvv521u/o/ez5rBkJoO+5MBrRMErIq/x3rk9i
	VE0hN7iqpDtY0rtW5VnYmSmhKKmLJTmlKdJZZDiya5vdc4nGQsk5V8dEyIbXCYsir15PlxDgykt
	2YJKdYV28Am/PS7I5nZ0RbBipaelwb80Y8Q==
X-Received: by 2002:a05:701a:cbc1:20b0:1b7:81c7:6200 with SMTP id a92af1059eb24-1c8b6996d06mr12708011c88.10.1798212146094;
        Fri, 25 Dec 2026 07:22:26 -0800 (PST)
Received: from localhost (144.34.225.111.16clouds.com. [144.34.225.111])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm48969474c88.4.2026.12.25.07.22.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 07:22:25 -0800 (PST)
From: Lai Jiangshan <jiangshanlai@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Will Deacon <will@kernel.org>,
	Boqun Feng <boqun@kernel.org>
Cc: Waiman Long <longman@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-kernel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	Lai Jiangshan <jiangshan.ljs@antgroup.com>
Subject: [PATCH v2 1/3] locking/rtmutex: Use WRITE_ONCE() for the plain stores to lock->owner
Date: Fri, 25 Dec 2026 23:22:16 +0800
Message-Id: <20261225152218.98595-2-jiangshanlai@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261225152218.98595-1-jiangshanlai@gmail.com>
References: <20261225152218.98595-1-jiangshanlai@gmail.com>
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

From: Lai Jiangshan <jiangshan.ljs@antgroup.com>

rt_mutex_owner() uses READ_ONCE() because lock->owner is also read
without holding lock->wait_lock. Most updates of the field are atomic
or use WRITE_ONCE(), but a few are still plain stores:

  - clear_rt_mutex_waiters()
  - mark_wakeup_next_waiter()
  - __rt_mutex_futex_unlock()
  - the CONFIG_DEBUG_RT_MUTEXES variants of mark_rt_mutex_waiters() and
    unlock_rt_mutex_safe()

So far the lockless users of rt_mutex_owner() only compare the result
or check it for NULL. A lockless user which dereferences the result
has to rely on observing either NULL or a valid task pointer, which a
plain store does not guarantee, because the compiler is allowed to tear
it.

Use WRITE_ONCE() for these stores as well. All of them are done with
lock->wait_lock held, so there is no functional change.

Signed-off-by: Lai Jiangshan <jiangshan.ljs@antgroup.com>
---
 kernel/locking/rtmutex.c     | 12 ++++++------
 kernel/locking/rtmutex_api.c |  2 +-
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/kernel/locking/rtmutex.c b/kernel/locking/rtmutex.c
index 5a9534c715b8..a74b2704dccd 100644
--- a/kernel/locking/rtmutex.c
+++ b/kernel/locking/rtmutex.c
@@ -125,8 +125,8 @@ static __always_inline void rt_mutex_clear_owner(struct rt_mutex_base *lock)
 static __always_inline void clear_rt_mutex_waiters(struct rt_mutex_base *lock)
 	__must_hold(&lock->wait_lock)
 {
-	lock->owner = (struct task_struct *)
-			((unsigned long)lock->owner & ~RT_MUTEX_HAS_WAITERS);
+	WRITE_ONCE(lock->owner, (struct task_struct *)
+		   ((unsigned long)lock->owner & ~RT_MUTEX_HAS_WAITERS));
 }
 
 static __always_inline void
@@ -335,8 +335,8 @@ static __always_inline bool rt_mutex_cmpxchg_release(struct rt_mutex_base *lock,
 static __always_inline void mark_rt_mutex_waiters(struct rt_mutex_base *lock)
 	__must_hold(&lock->wait_lock)
 {
-	lock->owner = (struct task_struct *)
-			((unsigned long)lock->owner | RT_MUTEX_HAS_WAITERS);
+	WRITE_ONCE(lock->owner, (struct task_struct *)
+		   ((unsigned long)lock->owner | RT_MUTEX_HAS_WAITERS));
 }
 
 /*
@@ -346,7 +346,7 @@ static __always_inline bool unlock_rt_mutex_safe(struct rt_mutex_base *lock,
 						 unsigned long flags)
 	__releases(lock->wait_lock)
 {
-	lock->owner = NULL;
+	WRITE_ONCE(lock->owner, NULL);
 	raw_spin_unlock_irqrestore(&lock->wait_lock, flags);
 	return true;
 }
@@ -1350,7 +1350,7 @@ static void __sched mark_wakeup_next_waiter(struct rt_wake_q_head *wqh,
 	 * slow path making sure no task of lower priority than
 	 * the top waiter can steal this lock.
 	 */
-	lock->owner = (void *) RT_MUTEX_HAS_WAITERS;
+	WRITE_ONCE(lock->owner, (void *)RT_MUTEX_HAS_WAITERS);
 
 	/*
 	 * We deboosted before waking the top waiter task such that we don't
diff --git a/kernel/locking/rtmutex_api.c b/kernel/locking/rtmutex_api.c
index eb18b094473c..6f53a9e12ac1 100644
--- a/kernel/locking/rtmutex_api.c
+++ b/kernel/locking/rtmutex_api.c
@@ -212,7 +212,7 @@ bool __sched __rt_mutex_futex_unlock(struct rt_mutex_base *lock,
 	debug_rt_mutex_unlock(lock);
 
 	if (!rt_mutex_has_waiters(lock)) {
-		lock->owner = NULL;
+		WRITE_ONCE(lock->owner, NULL);
 		return false; /* done */
 	}
 
-- 
2.56.1

