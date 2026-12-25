Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798212150;
	b=pnwGfD1qNaMAy0r63RWT8kKGlzMb0IgA6iB89vAYm70RUWT5/f7bSvoLaR0Ei1HjYDp0
	 40BA1kB+ko2qmd7a34Dq2BMOY1reS5qUgDn6nDh3K3joTbHQ7+bNb+NVE1bcwILsqer0s
	 ykB+3NpNwYTae5UkcUGrxf9LtswiM/ET24vXm4kju1P8mXaDG2BBS1tUGfrlmin0+cV8Z
	 56YCfmaDHudZuQe/MZC2pNu/u+Tab6zQYLIDyTV6HGHYeBgYnkcVnZOAFAmz9+mPYHnJa
	 zZfmJWg6taRDyBzmAAzAPMnBUr8c0xVlF4F5KaOx9zQ0o+lSU6GGFdD8rWLoGOYmbBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798212150;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=T7MEz4kB9x7OQmLmNFGxNKW0vFPxc+QMOoq/waZoaJY=;
	b=zimzVN13KdiZDADELTzKoSMTr53xWm3MnNRCh46BoEouPlzY5eSLiZ0+wUd90CtL8sTb
	 /MsTywKZfbzk17tTPXL9UKaGp9I6Kd1/19bDRr33yGJYo/5MaKqOF4g2eyBnAaGzrkuq8
	 str9YI5YR/r+iFA4/amLZsFSgd9feJqeG44PRok4Bj8QZr+rWN6psQPGoQ10TmC1mpB9Y
	 Q+O8g7UPFy886B2OaZH3Pzg7/r3oioIMJeiiIQtU1rJRT3cCLF2HsgNVGuH7RwsxD1tE1
	 ouFBSYKpP+L2AEbp7WfIloYLj6BRJObriF33XbAZrfPKzEOTkhTPlmtlNFTw+xX+hMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HL9gv78F;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28CD2606A329
	for <linux-rt-devel@lists.linux.dev>; Fri, 25 Dec 2026 15:22:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28CD2606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HL9gv78F
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38431138772so4317170eec.1
        for <linux-rt-devel@lists.linux.dev>; Fri, 25 Dec 2026 07:22:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798212149; x=1798816949; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T7MEz4kB9x7OQmLmNFGxNKW0vFPxc+QMOoq/waZoaJY=;
        b=HL9gv78Fho9d0DuRwgRO2gUKdX/qhuFyGmm5HhkQkfpUFVG4Ql6s1oE4/Me6mCXTWB
         zDDdoOL7a4o/2lyUkx6Izr5VUztCAuNyl8hRyKs5HThs9y9O6QUqHtB2UAXLRhoqHDsE
         qxcJZp8/pJIRTZCqfsp8jZi61S65tZg3ypOzSq6oBINKzfPk+Ifgxa+v/0GrW7VAnt9p
         KU3li76bFv1EX//1BVH2Anzeu0GIrtflgQG5TBKnukf0+A/fAQVV7TjFZqhz6tcNbkQ0
         MrGoMQ0RV+d2kcRUCCeqE04mzhC3PDiDahQM4bVdtxXPjK644tO7dkRU3VPjZy4Braze
         bVOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798212149; x=1798816949;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T7MEz4kB9x7OQmLmNFGxNKW0vFPxc+QMOoq/waZoaJY=;
        b=v2ud2oNXJqulDOlqX3LnvgvuMu/R1HVRPR07eexbBRAl2cH9//Im2q1tB/O/G9tsMd
         t4BzySmP8/G5enT0XOulpiuvGSw865pnu8LPcJa0PTj++mM+3tUZBkj1tU9oWgK7sil0
         AKCj7tFo1O3kNPTV0Cy/6+Qsjqz5A/ROtrLFKWz/K5PXIc2oB1erJarlm/5u1qoQzWnL
         ja1Aeg+o6Gi7ri2igTIpmoFHoskqs3GtUVrk5uIG4dAbsIrFInDvDS0nWfzW0VMMUdd+
         mCnGLGkk5RAF+sq+mLP/+jAlLQIhlRgpRrjwmnnUZFjYkCbVnYDnT2Yr1ZPxO6WCNpO/
         OXqw==
X-Forwarded-Encrypted: i=1; AL+hErFX+3mNngEnwqTf4WZopJpL5CmLw3Q8LvyOtU5hRrA4fBChhqgTEvPoDo5/lRBQCXqAgj1Gy8QZbLjuYgsmRw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGmxbOoN29xm8eR/hiXjjsBEzBg5PCyL0vG2CC4L2J6ZVt7mRMt
	dcr1+NFCEQNT7jVmKeZD7Ttvv8mV1//2K0lxh8Zun2kAk9ffRIHiqy3V
X-Gm-Gg: AZFdTZdlDcY+UYgEEc710UGD/HPOu82RLJqCkyX7bQkITl26GzRJpCWeJgNZnKed261
	8Q5hAe4H922bMOo40hZBf6P/gOnHQloNxJ6JigPdoJgqQR+iykew+9KholWGdKp7v2GAXg4348a
	SZDceeaGvVMIZGveXk4KZKIRW52RaE5O/b5LMAj6zNBkS+tvaF4bI5ubVPvXGPLMbG49h00Fj4y
	3dGJbcN7AfTqRLBsOGZQ3syX1eIFrr4Zr6fL+diS5FN1eeFBwf8ACYuyrvGY+IjcrSB2Caow/sP
	iCycXfLUbYqOJAvLJZGTjKfH4zRaE3Oln8TOdLM2hTcgWsjjSoEPdtnicDlwmK4xX8EHH9t7YtK
	sAa+16lldVeOeoO4o3tPYQkLJRHhiPiHOp8GzACOmu3IAPWHbasNpwEHcszoz0QKzgt1rOrPAXn
	Nx0TFrrXgJxDXk+T+Et7edkNu5JDaWYHY9hVobZCPFoDSyMzRlwcUSuPLvlpBb1wCLEwbnyMDw+
	Mo5z9FIoOEU0vEZn2JoqJMEFgORdlsgRUthneAeLInAEk5Va/hJHXgQJhTCicZCEYI01pqbmSEX
	o7BdtS/f+iytjOd6v6iwwtEDo1WvcY1aB7OLoeICnjDFenI8iz2YUIdz1g5MdpWqJBX98107JQ+
	/ZkD5c5SMTRlcVfZAiPJmQXYtAS/Uy3mVyw==
X-Received: by 2002:a05:7300:dc05:b0:385:5b47:8aad with SMTP id 5a478bee46e88-38b2790945emr14881320eec.19.1798212149169;
        Fri, 25 Dec 2026 07:22:29 -0800 (PST)
Received: from localhost (144.34.225.111.16clouds.com. [144.34.225.111])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm58918010eec.4.2026.12.25.07.22.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 07:22:28 -0800 (PST)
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
Subject: [PATCH v2 2/3] locking/rwbase: Wake the writer without taking wait_lock
Date: Fri, 25 Dec 2026 23:22:17 +0800
Message-Id: <20261225152218.98595-3-jiangshanlai@gmail.com>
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

When the last reader leaves, __rwbase_read_unlock() takes
rtm->wait_lock only to look up the rtmutex owner, which is the writer
waiting for the readers to leave. That contends on wait_lock with the
writers and the readers in the slow path.

The lock is not required:

 - Visibility: The writer acquires the rtmutex before it removes
   READER_BIAS, but atomic_sub() provides no ordering, so a reader
   which observes the subtraction might not observe the owner. Remove
   READER_BIAS with release semantics, which pairs with the fully
   ordered atomic_dec_and_test() of the last reader, so the lockless
   lookup observes the writer.

 - Wakeup: The writer sets its task state before it rechecks
   rwb->readers, and the last reader decrements rwb->readers before it
   issues the wakeup. set_current_state() provides the full barrier
   for rwsems. For rwlocks the state is set under pi_lock, which
   try_to_wake_up() acquires. So the wakeup cannot be lost without
   wait_lock either.

 - Lifetime: The writer can give up due to a signal, release the
   rtmutex and exit. The owner can then also be an unrelated task which
   acquired the rtmutex afterwards. A task_struct is only freed after
   an RCU grace period, which cannot elapse while the last reader has
   preemption disabled. The worst case is a spurious wakeup, which was
   possible before as well.

Commit 9321f8152d9a ("rtmutex: Wake up the waiters lockless while
dropping the read lock.") added a wake queue to move the wakeup out of
the wait_lock held section. That is pointless without the lock, so wake
the owner directly again.

The wakeup was issued with preemption disabled before. Keep that and
extend it over the lookup rather than using rcu_read_lock(), so that a
woken up writer with a higher priority preempts a rwsem reader in
preempt_enable() and not inside of an RCU read side critical section.
rwlock readers are inside of one anyway.

rwbase_write_trylock() is left alone. It never sleeps waiting for the
readers to leave, so the last reader does not have to find it.

Signed-off-by: Lai Jiangshan <jiangshan.ljs@antgroup.com>
---
 kernel/locking/rwbase_rt.c | 46 ++++++++++++++++++++++++++------------
 1 file changed, 32 insertions(+), 14 deletions(-)

diff --git a/kernel/locking/rwbase_rt.c b/kernel/locking/rwbase_rt.c
index 2835c9ef9b3f..9723957c5ed0 100644
--- a/kernel/locking/rwbase_rt.c
+++ b/kernel/locking/rwbase_rt.c
@@ -152,23 +152,37 @@ static void __sched __rwbase_read_unlock(struct rwbase_rt *rwb,
 {
 	struct rt_mutex_base *rtm = &rwb->rtmutex;
 	struct task_struct *owner;
-	DEFINE_RT_WAKE_Q(wqh);
 
-	raw_spin_lock_irq(&rtm->wait_lock);
 	/*
-	 * Wake the writer, i.e. the rtmutex owner. It might release the
-	 * rtmutex concurrently in the fast path (due to a signal), but to
-	 * clean up rwb->readers it needs to acquire rtm->wait_lock. The
-	 * worst case which can happen is a spurious wakeup.
+	 * Wake the writer which waits for the readers to leave, i.e. the
+	 * rtmutex owner. rtm->wait_lock is not required for that:
+	 *
+	 *  - The writer became the rtmutex owner before it removed
+	 *    READER_BIAS with release semantics, which pairs with the fully
+	 *    ordered atomic_dec_and_test() of the last reader. So the owner
+	 *    is visible here.
+	 *
+	 *  - The writer sets its task state before it rechecks rwb->readers,
+	 *    either with a full barrier (rwsem) or under its pi_lock, which
+	 *    the wakeup acquires (rwlock). So the wakeup cannot be lost.
+	 *
+	 * The writer might give up due to a signal and release the rtmutex
+	 * concurrently. The owner can then be NULL or an unrelated task which
+	 * acquired the rtmutex afterwards, and that task might even exit. Its
+	 * task_struct cannot be freed before an RCU grace period, which the
+	 * disabled preemption prevents. The worst case which can happen is a
+	 * spurious wakeup.
+	 *
+	 * Disabling preemption rather than using rcu_read_lock() lets a woken
+	 * up writer with a higher priority preempt a rwsem reader in
+	 * preempt_enable() and not inside of an RCU read side critical
+	 * section. rwlock readers are inside of one anyway.
 	 */
+	preempt_disable();
 	owner = rt_mutex_owner(rtm);
 	if (owner)
-		rt_mutex_wake_q_add_task(&wqh, owner, state);
-
-	/* Pairs with the preempt_enable in rt_mutex_wake_up_q() */
-	preempt_disable();
-	raw_spin_unlock_irq(&rtm->wait_lock);
-	rt_mutex_wake_up_q(&wqh);
+		wake_up_state(owner, state);
+	preempt_enable();
 }
 
 static __always_inline void rwbase_read_unlock(struct rwbase_rt *rwb,
@@ -251,8 +265,12 @@ static int __sched rwbase_write_lock(struct rwbase_rt *rwb,
 	if (rwbase_rtmutex_lock_state(rtm, state))
 		return -EINTR;
 
-	/* Force readers into slow path */
-	atomic_sub(READER_BIAS, &rwb->readers);
+	/*
+	 * Force readers into slow path. _release() orders the store of the
+	 * rtmutex owner before the subtraction, so the last reader can look
+	 * up the owner locklessly in __rwbase_read_unlock().
+	 */
+	(void)atomic_fetch_sub_release(READER_BIAS, &rwb->readers);
 
 	rwbase_pre_schedule();
 
-- 
2.56.1

