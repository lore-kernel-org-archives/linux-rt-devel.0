Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798212153;
	b=N4EFseWTLVUITzSDWavu7nekMyOwR5E1bfVNHwQFrXeeLOB4OWxX6QS60CPGDyMcYJRN
	 zlHA0r14Biy/UpMYhuJSdpU/IjlcG7heLcj0fhMaRG9ctin1Iuo/wfr8641KT1OyvgJrx
	 iPDKTZcOxZ5rU5aasB9CHaTHdEwJyAkxG2YUXvbUD5SjFJeNGQqlyI3cRWFT5hDecYktz
	 G970xkEw3E8RVpkX/13Ll45PEEFpTv1Kwqnc/HD8T8DKqMhQDuZkO8/MrJ6DzvHpkI4vI
	 88E64o3eldWM1Rm6tDaIj3fy0G+on45ciWPrk40EoqoFOeLKkqbLRwGalL/cnABuYPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798212153;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aUJztgfQ4r5mBBQbt8ENbRFcDxx/FCzOiTI9ZPfaFsA=;
	b=PWIYBrJm/xYSvzfh1crHeIIM7yd8DYKCvzzOA7V7ro/Ir6eTRvCJNCXPoEazfbDqRVwX
	 rq1ULjGbw58kzS7KJ1wYYG6AFRnf4TDOA3mEMRis4YEJlpiqULwY7/d5+SmGelSul2qeR
	 tPT5LL1q6lH9P1N0/EeXqyqz4kqweS3xBWvGbo5uL1Qrch/0HzpxL5X8tDyVciWYmIrud
	 EzRzhKt21dKVpdpxs1UBREYuH62Rrl+Rrt5/q65urDjELcpwqj+wBPXTEndFzm6MtYTgN
	 TgRHaOJZiQ/WgKoo6nuFY89J3qagaZ1g1VEI7p6CF/TlQG9cDV25OOa9TMMuaNuqeLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rshl5P2S;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEC78606A323
	for <linux-rt-devel@lists.linux.dev>; Fri, 25 Dec 2026 15:22:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEC78606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rshl5P2S
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38d03109f4cso1160205eec.0
        for <linux-rt-devel@lists.linux.dev>; Fri, 25 Dec 2026 07:22:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798212152; x=1798816952; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aUJztgfQ4r5mBBQbt8ENbRFcDxx/FCzOiTI9ZPfaFsA=;
        b=rshl5P2S6pmMQ1hDO/Wxo0ii+g5sE3snfZCAgQRmSHXQUO/DLUQS5YNrwfkMCYk6a1
         Se4lbuaq7QXjy2En9tXhf8EzximD9eGL7ivZMTH7s5YAL0hIFqDkxHdFj+4e/dHQnSe4
         RDHCqTl1yu8on0Vl4fZRhL0hFXUwm4jfpfDjW3JF4HgkiN4owOIVIrr8En8HIgfWzNTi
         i+0msxNLQFm8gr87kPbNru21iOq55/jRy/nbRKDL0oVdOz8gTOQyx2u+qoujziJJkCkl
         tXLIORsahCI2yOr7CN8Jb9k1/X9gOGryc23pSJRizzi9A1Nr2k4BQsCD7AH8Cl34Amna
         R1Uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798212152; x=1798816952;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aUJztgfQ4r5mBBQbt8ENbRFcDxx/FCzOiTI9ZPfaFsA=;
        b=aIBPI8ioc2yZ/5+A+89fi3Q0GDXJn9gQc+/eufisjOImSlphfh8+ZA7xGSTm2qS8xo
         7hGyafLYlXtn8GuIYIfcZurFv2M0uE9pDBtR10/bKp/1O3AEEv3BtYaoDpJMaktNa8Z1
         vP/ZuAaODT+iTlnsIN5TJUM5hRZEhL+uQsCYYHbAwcwzVCj5DPXirH+9mWDpOlKXFswd
         clVyiLOPfrrTZvAMND+4WxwihPoG5Ga/TdrSQGPfY7u9R5R1wE42/hnC2lB6Dn3PxI1A
         JWzA9wcvpBT0aHC5KHgnHbJUp4R4xlvkvXQzBfRuCK1+EdlBnfMk2oHa2Mamzc+3jXVu
         ANIA==
X-Forwarded-Encrypted: i=1; AL+hErHTeI3zAVjNplCDi0qBSMp/KSiiw9jsHho0+uSpHdQK/EPYesH1ma+QwtseH6Kz5+fKaU6JZ9aKhiwsKomT5g==@lists.linux.dev
X-Gm-Message-State: AB4q+uHRQTmagHEm2/ilpvbPUiatu0RvG+Zjayw1kqUhY8JUxL3932Sw
	ODeX2PPoTzssGrCJ8abH1NDftB5npyyNaXbgWZbfo2ORyDYh6xJuS472
X-Gm-Gg: AZFdTZecsOfH9VLL8+AEb6Jv/HUXFQj+LfWTcZS+WNammp4yZuaN9JQBgpWe2sbcZNn
	RrlfvKxL57/ZjSyTF1/ot8aBoXAcNVzuidgOhwDCbEixtwHhxBL+L9wgDVsU9/lLtEZU1uHruqs
	O+eFedEgd0IFkgeQJiW4CZlCvf1k54LeZ1CEeow8XcNSqSsOVIFl6IFGymIQpoM56Jn3GKEUBTh
	BArrvcTHbxTCxjzk+vnCAamILXX4fO0AlN/wv1s9lsISZgLmDIPmXXyR+VSzxI7rO91sICqHUE/
	fvaaDqfYaW1tAjOn8lz19tLGC3cQpR/kkAnGret1aMehY2jpw9c+pclxoKvH4ND7sDG34qXtzxO
	aKPqQrC+baUFJpbDS0nHyMMGn9ObQm0EM9BIvDR/gGKH8hYb0JqNR9UK7ccjCq76qnTxUjlaQJy
	4uw5ussI7f5JL8ncH5hqZe2+CuJ0Hl3fTyVfdxlm1BOMdMwna15lb8xeGYrA7e6/PxggvES+Rkh
	W2wG7cOkFjH9Ora5tBfLDJEjS3szuoh4wP9Doj56rm3kRWbo2ya6hn35j/+a9dDO3VIaAqFO/np
	R85kg0FSckSI+/AmeRSR1r+7LoVCTTvnLhXOdjee89+xM7lOdHD8wDJelcIL4ftbPF8259f+Pg1
	8BhKDh4Wiz8FAPFEf0DJy49CyzQBTW9weqg==
X-Received: by 2002:a05:7301:4195:b0:38a:5951:97b7 with SMTP id 5a478bee46e88-38b148088d0mr19124496eec.2.1798212151832;
        Fri, 25 Dec 2026 07:22:31 -0800 (PST)
Received: from localhost (144.34.225.111.16clouds.com. [144.34.225.111])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a363e7csm60939300eec.17.2026.12.25.07.22.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 07:22:31 -0800 (PST)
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
Subject: [PATCH v2 3/3] locking/rtmutex: Remove rt_mutex_wake_q_add_task()
Date: Fri, 25 Dec 2026 23:22:18 +0800
Message-Id: <20261225152218.98595-4-jiangshanlai@gmail.com>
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

Commit 9321f8152d9a ("rtmutex: Wake up the waiters lockless while
dropping the read lock.") split rt_mutex_wake_q_add_task() out of
rt_mutex_wake_q_add() for __rwbase_read_unlock(), which wakes the
writer directly now. That leaves rt_mutex_wake_q_add() as the only
caller.

Fold the helper back into rt_mutex_wake_q_add().

No functional change.

Signed-off-by: Lai Jiangshan <jiangshan.ljs@antgroup.com>
---
 kernel/locking/rtmutex.c | 19 ++++++-------------
 1 file changed, 6 insertions(+), 13 deletions(-)

diff --git a/kernel/locking/rtmutex.c b/kernel/locking/rtmutex.c
index a74b2704dccd..c0915ad2ceb3 100644
--- a/kernel/locking/rtmutex.c
+++ b/kernel/locking/rtmutex.c
@@ -548,26 +548,19 @@ static __always_inline void rt_mutex_adjust_prio(struct rt_mutex_base *lock,
 }
 
 /* RT mutex specific wake_q wrappers */
-static __always_inline void rt_mutex_wake_q_add_task(struct rt_wake_q_head *wqh,
-						     struct task_struct *task,
-						     unsigned int wake_state)
+static __always_inline void rt_mutex_wake_q_add(struct rt_wake_q_head *wqh,
+						struct rt_mutex_waiter *w)
 {
-	if (IS_ENABLED(CONFIG_PREEMPT_RT) && wake_state == TASK_RTLOCK_WAIT) {
+	if (IS_ENABLED(CONFIG_PREEMPT_RT) && w->wake_state == TASK_RTLOCK_WAIT) {
 		if (IS_ENABLED(CONFIG_PROVE_LOCKING))
 			WARN_ON_ONCE(wqh->rtlock_task);
-		get_task_struct(task);
-		wqh->rtlock_task = task;
+		get_task_struct(w->task);
+		wqh->rtlock_task = w->task;
 	} else {
-		wake_q_add(&wqh->head, task);
+		wake_q_add(&wqh->head, w->task);
 	}
 }
 
-static __always_inline void rt_mutex_wake_q_add(struct rt_wake_q_head *wqh,
-						struct rt_mutex_waiter *w)
-{
-	rt_mutex_wake_q_add_task(wqh, w->task, w->wake_state);
-}
-
 static __always_inline void rt_mutex_wake_up_q(struct rt_wake_q_head *wqh)
 {
 	if (IS_ENABLED(CONFIG_PREEMPT_RT) && wqh->rtlock_task) {
-- 
2.56.1

