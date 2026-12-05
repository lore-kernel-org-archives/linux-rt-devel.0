Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796460508;
	b=LJLHjwIl4iOLt5StA/ikIsimz6opv+PPm5BFAaE2eyxZFCsDW4ZDPwJJCFI3FE0XvfLr
	 xXxfg1RvXeTcYY4CnVOJPn8jE3CqkbQEG67WNJbJZeoFNQUqStNlJ0enp+SNadyQsuT+N
	 oebh6qcHPQ8FqMVPLV2iWK4RA8DgUmSa8Bx06m620groBoeV6jCacSrgqrrpvWfbuAcRt
	 pRlmws9R+e2QtmIS700wOWh79Pl/YTLmdWLW6qtllmfp08IdI51ox3qBCRIFo5zARJ41v
	 YJY5D+IARMovaJ6Fy6u9PtaWm36pjV6qOinZc14wYUJ1c9Xlb3Rt1I33lbbLeIG8dqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796460508;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IqAU0zPBmx4lTGPw3xl2k4CdQjDhlSgTHNzkUpQQp2c=;
	b=qg7PtGKeKYx1hdtAwgyqTX+TpB9HFGN/fSaBCbMX1lOqb3I7n/gBkCst7Bo3uDKNBMqP
	 rw3SLAUi/XD1pJ0RSb0XC1DPGU1tIvExQJ6/QTV6sAyHsZG58MM3HP3ruud+Pfl0mgv8A
	 xlXv4patUgbf+rvIHxSIFY2Lvbx9R0f7oWabFBj2DPp8oG70KTyMMCh/2/6cY5d+A3ku/
	 AQ5gFNfc1oYGQwcabzlvbrVAboysSnJ45e4YMKqZgoTzXtt4IRzWgZrkG5S9S13JpSjUi
	 YFEivCDdKZDlHh6c44UAySo1ZQydRj4mYQ9+JYTsWC6qU6KUaw3VOMQE12wyzlIIyBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sUFihMhU;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8313E606A32F
	for <linux-rt-devel@lists.linux.dev>; Sat,  5 Dec 2026 08:48:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8313E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sUFihMhU
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so1008403f8f.1
        for <linux-rt-devel@lists.linux.dev>; Sat, 05 Dec 2026 00:48:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796460507; x=1797065307; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IqAU0zPBmx4lTGPw3xl2k4CdQjDhlSgTHNzkUpQQp2c=;
        b=sUFihMhU/lxaxgnVIqfv9gUrLKm7Utzb1FhOE+0QkZq2zxh7yTVajgTBCW7EmdGaae
         CyPmriN5NJ7LZKqAup9VaevmV73WGAWRpJ9WGtTthpKwr9RT/E2V+BQl4NCjQjsCkiTT
         yxTApl7cTrxtkW5Y8qmYoksHl7LcqVWVLo7KBcVuxJtFBJMf9+Jr5A2I+nFfQT1f4MWv
         IC+VJPLQFN0tV/uPuYyncDs6GtX79LMn3Xenf6pVIOrx1xVAjH9fpJysUH8xdbY3Mg8v
         ALzsfjPhKxzDAy7rQ3ZGHdmU79n0kn8Eb7deQpQ+vfDKMiqQUqo/bu7IRkcrzDBSVZd3
         0Vrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796460507; x=1797065307;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IqAU0zPBmx4lTGPw3xl2k4CdQjDhlSgTHNzkUpQQp2c=;
        b=KlCkqY5rDm7G5wcOO0SLWcryllTU/ZcgZID9RzixFdOzGnEKx4KY/KLxTJ9AnOAOwH
         ygLKaH1jQEHDl0GPdNi94564/BoLwIuRTYIZ7zos8CgN7kV3XWCkMbBnrfY7XrI3OaxX
         krecu5TWgwhszRM/GInvdzM2hvupNFLyw+msJOS5Y3vqB6rP++sN6jhztyryE7Ishqg9
         bKBpRxJHPBRTlAzT5SS/IEehg03ZlXrlQExUTwSfE5SJd08ynLYCKoVmpjoLb9RjLLGq
         GFf7ZVhl8BG/2N1lsrhLYoNE6AVUtAE+E/mw64HhM77vf5EmbraWcnQAC/j+2DTU3Uzl
         py3w==
X-Forwarded-Encrypted: i=1; AL+hErFAVIrFgRw4HH5/ka0NFL5HT5KM1lV5B5mj4g4cbjJjBzEEQsM/a4qH79UK7Uc6mqAz+Imrw/YEgT6QmclNoA==@lists.linux.dev
X-Gm-Message-State: APuU4Z9oxzGTj1kQlOz3eJvQGqDtO6IsNk+i3QfVCRkReMdeqYby+2yZ
	WA8QwZBQwflT9WnbAKuDXAPoXPa7+dlrzBmQXdzc+LiiClEiO0Otzz0x
X-Gm-Gg: AZFdTZdIaweMVOIJ9D/7YUln1hCTw5MvOu6zC+dzTDj3ULyLS/KYf53YI4CdQEyz/51
	tj36I+sA+HYtuY0cFFUsGx8gWge3OMvBxRW5G8ny2wX46opsEd+ULnFOinsJC58WlYspqsy3r6v
	EUPaq9Hjh3EBgPOayp2lwYCdnLZHDTzP4eWRcODd6dkMzXKOp2kCE3m+RMbsJct849f8TA72Z9F
	4HBdNsxcr+9/+SC7DGyM34JaidklwYJlzd4Q1cs+9o8q/tj5jkNKuJXhPMs1p/uBAXq8yasDBta
	Wt01RQPyyrzorrRG+gIAA3dvCd6mtDYLXq4Qo6DZBXNQQeZWdECY5E/nEfzyRD0FdIQznE5NYal
	eU3wmuFEPY4bZjc8pCiRxDdJambXFYmOO1IVt0THk3pAT+JA0kp4J6WmfE5aQfaSEa74fp3qA34
	llq5E5UXi1dTFyKVl8z+BAXm/w4lbgyIk76g7VFooPJu/EATgL/tTWlOHqlDISl4UGwWBcL6mp+
	D92yoLE5xpCq4AyY/tdvyxNFRSt/2c2PX5AIXoDh73Xm4ygva3HVbzOa3W4TvPPocNEz+SDxGYY
	LKwz57R0YmSiP+wkRF9ow5+HS2iAZMo8oswQ6nfrC74xs272wwu2Gj+jowpro/tmOKOAD/rBpF3
	V0dPH+NpJwlvbkJGcQAW/NmZa7WhVGvZc
X-Received: by 2002:a05:600c:310b:b0:4bb:872a:f500 with SMTP id 5b1f17b1804b1-4bbeb6ed14amr80171545e9.3.1796460506748;
        Sat, 05 Dec 2026 00:48:26 -0800 (PST)
Received: from localhost.suse.org (apn-31-0-1-176.dynamic.gprs.plus.pl. [31.0.1.176])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea25cd84sm109198295e9.3.2026.12.05.00.48.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 00:48:26 -0800 (PST)
From: Sebastian Chlad <sebastianchlad@gmail.com>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Will Deacon <will@kernel.org>,
	Boqun Feng <boqun@kernel.org>
Cc: Thomas Gleixner <tglx@kernel.org>,
	Waiman Long <longman@redhat.com>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Jiri Wiesner <jwiesner@suse.com>,
	linux-kernel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	Sebastian Chlad <sebastianchlad@gmail.com>
Subject: [PATCH] rtmutex: Initialize waiter::ww_ctx in rt_mutex_init_waiter()
Date: Sat,  5 Dec 2026 09:48:13 +0100
Message-ID: <20261205084813.31396-1-sebastianchlad@gmail.com>
X-Mailer: git-send-email 2.51.0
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

rt_mutex_init_waiter() does not initialize waiter::ww_ctx. Only
__rt_mutex_slowlock_locked() sets it after initializing the waiter. The
futex PI code uses on-stack waiters in futex_lock_pi() and
futex_wait_requeue_pi(), which are set up by rt_mutex_init_waiter()
alone, so their ww_ctx holds stale stack contents.

On PREEMPT_RT, rt_mutex_adjust_prio_chain() relies on ww_ctx in two
places:

  - [3] disables deadlock detection when the waiter the walked task is
    blocked on has a ww_ctx,
  - [6] converts a detected -EDEADLK into 0 when the original waiter has
    a ww_ctx.

With a stale non-NULL ww_ctx the futex PI deadlock detection, which is
enforced with RT_MUTEX_FULL_CHAINWALK, silently fails. The caller gets
success instead of -EDEADLK and both tasks stay blocked forever.

This was observed with the LTP ghostlock test (CVE-2026-43499) on a
PREEMPT_RT kernel. It sets up a 2-task cycle and requeues the waiter
with FUTEX_CMP_REQUEUE_PI onto a PI futex whose owner is blocked on a
PI futex held by the waiter. The syscall returns 1 instead of -EDEADLK.

In this case [3] clears detect_deadlock due to the stale ww_ctx and,
as both tasks have the same priority, the walk terminates at the
following equal priority check before it can reach the deadlock
detection. [6] reads the same stale field and is affected in the same
way.

Initialize ww_ctx to NULL in rt_mutex_init_waiter(). The ww_mutex slow
path keeps setting it after the initialization, so its behaviour does
not change.

Fixes: 6467822b8cc9 ("locking/rtmutex: Prevent spurious EDEADLK return caused by ww_mutexes")
Fixes: a055fcc132d4 ("locking/rtmutex: Return success on deadlock for ww_mutex waiters")
Signed-off-by: Sebastian Chlad <sebastianchlad@gmail.com>
---
 kernel/locking/rtmutex_common.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/kernel/locking/rtmutex_common.h b/kernel/locking/rtmutex_common.h
index c38b7bdea7b3..1f56d40c3e66 100644
--- a/kernel/locking/rtmutex_common.h
+++ b/kernel/locking/rtmutex_common.h
@@ -218,6 +218,7 @@ static inline void rt_mutex_init_waiter(struct rt_mutex_waiter *waiter)
 	RB_CLEAR_NODE(&waiter->tree.entry);
 	waiter->wake_state = TASK_NORMAL;
 	waiter->task = NULL;
+	waiter->ww_ctx = NULL;
 }
 
 static inline void rt_mutex_init_rtlock_waiter(struct rt_mutex_waiter *waiter)
-- 
2.51.0

