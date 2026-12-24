Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798113565;
	b=Mct3+0p+WMpk9xEuuWMxTPZXFdoJajriBNb08bx04iACsfSTW63YOeKdUun/Xi91pGhP
	 HEXTnhonjfDf5hn/kGwkt/7vh1MTR7Qs4+Cje0O6cwY5yoi3n58Dd0/x88aT1hpH9jH+m
	 k5wb5xr4T3F3GLZfAecfuNbZhISmKqdbBIEDdqUF5BU9cbJ4hQGBmhpSreSVfHTsRbxzL
	 HbEVjDS8EWYwA+lUoRVxFkhj8S7omUqyNVX9DEUoVIzVvaklQkHqGndhGHeJLmA8xfGMk
	 XrkYMNAaaDIGm1FPsBUZlGEG7PWFdowhe5VaFJ4ovlV6j6pAQx4mhpxS2hJ6s84yzZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798113565;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JaiFzxHHzOviQcIs91g6wX6absiynzl6ADDSa66H69U=;
	b=FljZSrT05o45CacOZm28DZkrOn+yfimz3MjUy9aD+tU8XSeI+maYHHRRriNcProhBcsY
	 nOYP22wirMX6/dCUG9bDW81SwL8iwRKw8PZ10/mfLMuW1UqABAdlmSmbYGldFh3mxAFT3
	 rNFWHhB9a54FzohkvcBuHZDZRWz0W3RH3LviWJ9sD7g2CWs9xZ5tceDurWUC9iSydiRLI
	 xqKm+iyCMPURjwWcTN48BMcumTKYI4ilQJj+HSc2VWz4PJZ72OhoYtH2lLDBShkGROtf8
	 LTIewFJ7YQrYjifKM1rOFPxZ/lVYX+lA1qxN70UIwyIAgwddtp/BFVV+xXAMkRKAm2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wx89XP6t;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90D42606A31A
	for <linux-rt-devel@lists.linux.dev>; Thu, 24 Dec 2026 11:59:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90D42606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wx89XP6t
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3282db206d3so2179048eec.0
        for <linux-rt-devel@lists.linux.dev>; Thu, 24 Dec 2026 03:59:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798113564; x=1798718364; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JaiFzxHHzOviQcIs91g6wX6absiynzl6ADDSa66H69U=;
        b=wx89XP6tawPR/2ABLuziLX0OttjTjRmTB5usgRqEis4CeNJjW4oqgtSwbgh+FaWtpn
         G2CTjy2mm6ox+mc6YbRBly1Q/GbuaRbS+/t/oVuTkXVAiMIp2dfIjXGUAQboiXp+bWL9
         WL0Us7i8iJfoqMGX6XqUwkZQQED74l5W3jV6QJ9BaYMXL7PpU5k/26CAEvFPgaJDttny
         sOJSkOM98eCb6Cri2tuo5CPHRGWo0bvRV0f474xVrGmTQy+25lfMmmK7TV119qKGG6mi
         fnOpLRdr4pdyURmMhPsCoP99qqPTFfVumRt1B745+CGfsGsZH5xdBdfyy0SRT9mbtgcM
         19aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798113564; x=1798718364;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JaiFzxHHzOviQcIs91g6wX6absiynzl6ADDSa66H69U=;
        b=1QMrHh2t/LsdFeRJx4UyKgSJLAF9lKHeXLj6XhqnRZJ6xcXf737zclrbc+NibSoWPz
         FvddVzq9aehaHivOEafweR7gFpqkSWSfg2TOB4LJW3VTlBxh2pTyjq70cZthFgju3nrw
         IffvplTO2QP+mzFCOnLaLDFgHlW4D/CEwUV1XBdhKTlIZKI+zMN45JzzJsEDE0VkFUtn
         upEnwnROTK3FOBaN1nO+iEr5CETzHpv8Co5trdCgusE/xzMez6aNoDU9Z3JyyTYZm9F+
         O2kTqJmhk2Ir/Rs3OiIjh0PPc+lXEczuOX3igPCo2Js8GMGZuOKoo26XiqT0B7m+W68d
         qPpA==
X-Forwarded-Encrypted: i=1; AL+hErEjhmElCRs7sAMB64ss41Mums7r8zFA2NS1NB/yF9UndLD4qgPM7/NzmC05HVoDLhpt2kWEcpFYiV+1jpt4Mw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFSSzP9qU0gv4sTBamcNTQKPDw8i92ebONI2GZdpdEsmi4S52oj
	Pr/fjzb2rmKGNU0zG9kb5joEHIOT9ObbH7h42irvuK4BlDI2D5kAORPP+wfXWw==
X-Gm-Gg: AZFdTZf8+SeHCFIJk3B/kMD76qXUUgJeNg5K45BfokhYJk0EuL9yMCTT2gB3eSr2R/w
	/Bv53aRQJdqH6GkNv+P4dg/LjeXk98qRehHAVtAdRcsxF7Y7+46hRWPJowpv+PKJO+J8xPsFLr4
	BxhGTgHEKlpJ5yxaL932wmT8NBMDtmpulhMzA0oRHqAnMcCSgDveli4ypsYWzsWbAMD/K5nUapB
	rUHoAjUiD3EyizPNm+afkxVlY8ymdL8PSfvan0BN+FAl1NFfJvMfl/ElKglI9h2ZKw3zODZd6Ef
	zet/z3LJqb2d6SUhX3/7LMQmcviVkUc2w/2cNYwA2WbpqAOogzuOAgDXenq83E7Gp1kpU9JEu50
	CzE8rLGmoS0wOBLWnbRA1hO6q+DfqT6spNNtPn1dSSgaJoQfeZON/G52o3VctdnAQ0aZ9Bb5/n1
	6ZXryJ7FCZ8KL43kZ3fFJTa9EsY7A5AnxF3/ZI1LbDgBccyvrAMWp8JnjejUHgQ8A9f45v/+zj6
	c5g8xxY+7KBkm8PSn+eJEIhs9jQauULYbLoaWmJxq3aRtOJ5O13FsPj27ToTiwru+6DpRd0w6ur
	dzqKySigduk/auHWhcEzHzdbJ4WeswOe2cYowLX5gMHowyhmCR14b46We6MzuH63OZueLoEOTsg
	QoNjhWGL/e2sYb8T5JYZU+CN9LTu+glnfWg==
X-Received: by 2002:a05:7300:434b:b0:38a:7059:7c67 with SMTP id 5a478bee46e88-38b2790a7efmr11869973eec.12.1798113563592;
        Thu, 24 Dec 2026 03:59:23 -0800 (PST)
Received: from localhost (144.34.225.111.16clouds.com. [144.34.225.111])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d267a474csm2066461eec.22.2026.12.24.03.59.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 03:59:23 -0800 (PST)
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
Subject: [PATCH 1/2] locking/rwbase: Wake the writer without taking wait_lock
Date: Thu, 24 Dec 2026 19:58:58 +0800
Message-Id: <20261224115859.64364-1-jiangshanlai@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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
   an RCU grace period, so do the lookup and the wakeup in an RCU read
   side critical section. The worst case is a spurious wakeup, which
   was possible before as well.

Commit 9321f8152d9a ("rtmutex: Wake up the waiters lockless while
dropping the read lock.") added a wake queue to move the wakeup out of
the wait_lock held section. That is pointless without the lock, so wake
the owner directly again.

The plain stores to the owner field under wait_lock only store NULL or
the unchanged task pointer, with or without the waiters bit, which
rt_mutex_owner() masks out.

rwbase_write_trylock() is left alone. It never sleeps waiting for the
readers to leave, so the last reader does not have to find it.

Signed-off-by: Lai Jiangshan <jiangshan.ljs@antgroup.com>
---
 kernel/locking/rwbase_rt.c | 40 +++++++++++++++++++++++++-------------
 1 file changed, 26 insertions(+), 14 deletions(-)

diff --git a/kernel/locking/rwbase_rt.c b/kernel/locking/rwbase_rt.c
index 2835c9ef9b3f..c2efe1a054b2 100644
--- a/kernel/locking/rwbase_rt.c
+++ b/kernel/locking/rwbase_rt.c
@@ -152,23 +152,31 @@ static void __sched __rwbase_read_unlock(struct rwbase_rt *rwb,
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
+	 * task_struct cannot be freed before an RCU grace period, so RCU
+	 * protects it across the lookup and the wakeup. The worst case which
+	 * can happen is a spurious wakeup.
 	 */
+	guard(rcu)();
 	owner = rt_mutex_owner(rtm);
 	if (owner)
-		rt_mutex_wake_q_add_task(&wqh, owner, state);
-
-	/* Pairs with the preempt_enable in rt_mutex_wake_up_q() */
-	preempt_disable();
-	raw_spin_unlock_irq(&rtm->wait_lock);
-	rt_mutex_wake_up_q(&wqh);
+		wake_up_state(owner, state);
 }
 
 static __always_inline void rwbase_read_unlock(struct rwbase_rt *rwb,
@@ -251,8 +259,12 @@ static int __sched rwbase_write_lock(struct rwbase_rt *rwb,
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
 

base-commit: 19ccdec18fd37b0d8444f1eccf231f2e344450a2
-- 
2.56.1

