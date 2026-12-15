Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341277;
	b=GxGQfoqy9a2NsYNsUbsX2x9uPl7L7uxVWp+o4zyWVAB0QKzYDJccdXPESOBpC/jAxNXm
	 TOUmqX1iqZ6Qs20SZfOI6pUTLIexknCXBhChA3olcoZRwSOlMMkf9/FYySDrsqX3c2yqm
	 g3uNvKXUpgsEhC6TpaDnG6zAhLrH5gnWJNA924injOhW2z5AHNVMf4nwUoFHGXrXbM2ny
	 kwEDXLgeRMFwpPgUKD11PPTx5C8uGIBNv3wAwXX9pAz5WAS2m6yuq9XwvMDtPHe58v1MG
	 nJFI0CGZaBPEVFDEryLuoghqjGCHvCMxaT7Ys4b+kAxgUg4y6ZoMIrCyKSamggHy2yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341277;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=4e4ZaOQp4oBSO5/Wa25G5iHlgQlcWIA3LS/Pf+bY14Y=;
	b=ErHunvDdX325REnZXijBvsBdakPucZnCUtPOWQrgk/hwoMugV7/mHPROn5K0pDiEbbnq
	 Jn0wbvn+0cRJ5su1xfhGtSLrmGsIwwqhddtcq9kZzpVV3R8zOXP5qiIDvETreUaNJkrEs
	 ORggWriunOEFzPzF4/KkqiIanSJFnfD90quP0DBHonM7BxkRF1sxOQHOhoch8FN5HN0w9
	 VHIbObp5kv0d4FX6y9M8RyKHV1DUr4cO+kyEn5xc1xWOVG7fbfvmDDN5STTi5eviWeemN
	 xnPzDCdf8PS5fFup9diwjfhNmcWleNMKM6iAkYLpKCkb/r0bhuvz+3xihOZGU8gOJ/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JfkMka2J;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B14F606A6A7
	for <linux-rt-devel@lists.linux.dev>; Tue, 15 Dec 2026 13:27:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B14F606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JfkMka2J
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797341275;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=4e4ZaOQp4oBSO5/Wa25G5iHlgQlcWIA3LS/Pf+bY14Y=;
	b=JfkMka2JsYdxZ8FK+N69C/lx0RFvSWhrEOycCIhoy9Ba880oWfWL6hNOQOk4VfZDn3Keij
	Wu5CueQSF4NxTn98Qp36HK2H8mF9r2Sop1izE6Mmi27TUlrF6CO6t14K7ceX1RBDKk3Hp2
	eh4gAgDpKalsWOPbK7A84AruPmLAkfE=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-677-YU9td8YVOaayyvmqxPXdgw-1; Tue, 15 Dec 2026 13:27:53 +0000
X-MC-Unique: YU9td8YVOaayyvmqxPXdgw-1
X-Mimecast-MFC-AGG-ID: YU9td8YVOaayyvmqxPXdgw_1797341272
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4a16dc2323cso6193725e9.3
        for <linux-rt-devel@lists.linux.dev>; Tue, 15 Dec 2026 05:27:53 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341272; x=1797946072;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4e4ZaOQp4oBSO5/Wa25G5iHlgQlcWIA3LS/Pf+bY14Y=;
        b=uJjBTqIEbbJ8aAYHTPLz5stg1/c5luFk7wrq5+nSf+lDImkumk35RYUY8lUld4vSU8
         KISAWCtSt5vQ9pgUxy+8Uey1D2D4ftMRb+lsr/IIvnGi/LF2QBWjQ6cVuYfOr5K5yiEJ
         YoEoASbSXD9J9GLquII5IuZ3+myHpAbITGTBmSpYHt2ITCX0I7YI9c0/wpFkhRGh19x5
         yGznooRWKZM6qw1EmHsdbKJK3ES92dU3UEKxp0Hql5UE7QpaHzQRe+1wRE2IK55lFu0j
         wTaSXST3lwwkF0fgRrRKU3CjbM4VZ6OQVWe/GMjnLQ7ARExIhF6WamENaIoNbDywtvKX
         wbhg==
X-Forwarded-Encrypted: i=1; AL+hErE1aX5i2Lls0tV8RsSwwH4x/ypybXENXNqyv0kmWYi/BbffV5/kMh+vm5VEgR09yVvbarDexaS65ACXno6e+A==@lists.linux.dev
X-Gm-Message-State: AB4q+uG81Ngqf4fCpqoPc3oR+LWEC94lzXnp/3sDwJWmkBD1Es3a1fzq
	a2kUwlRpOA85OyGj2MiS7+gs1wI/80Ub+VUthQ9wwDsUzMAWELoAkizcWh5XzMyn+Foe9I8toZi
	9kC4h9ucLqGwxnsFRtxvPRn5qSDViAQ18fF+pHQkrrXKm8NkCZEgCAkyC/i8laImTmRt3
X-Gm-Gg: AZFdTZc2qdMTxbrAd13z82j0gnSBNWWFzH2v0Z46g5Bo+se+uyQ030F8U/B63KtTMWO
	TmXQMnHsU4zRaaHOT/ywv0M+ggBtXpYBz9J/gQ/9LgHe5NrfdTRhtPDB7CKrAsE41GsVC3Omuzu
	1ogVJZJbuNC4zg54/NH76PrHilQykTtehrEdM2oaHN0phk1HJ9E2knoEM6LHeuVLIQYcMWhnXUe
	DrIaFp1TlK9c0s/Ac97tB1L8TmuVUjGpTS8Lwk94REawk6NQLMjVsZgqLzJT3p0MTSlN2krivg5
	NXaKdlO3YM5Jl0ON6spFXRmAHhjAKCUah4GK6azBiKbyX5cpsf9tQZXNJxs400t8qmDjOtzETPi
	MsRacXmDKLK3DucNr5urcglXfP8B5zeUxsZ8pOyDTkxqHFy1a0N0fiVmrg3di0TqrtekOi2CDOt
	tQdlhTiMEnp3BpXw==
X-Received: by 2002:a05:600c:1d06:b0:4a3:5991:718 with SMTP id 5b1f17b1804b1-4bd8c2d96acmr41398555e9.16.1797341272100;
        Tue, 15 Dec 2026 05:27:52 -0800 (PST)
X-Received: by 2002:a05:600c:1d06:b0:4a3:5991:718 with SMTP id 5b1f17b1804b1-4bd8c2d96acmr41398245e9.16.1797341271718;
        Tue, 15 Dec 2026 05:27:51 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897903dasm75677365e9.6.2026.12.15.05.27.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:27:51 -0800 (PST)
Date: Tue, 15 Dec 2026 14:27:48 +0100
From: Juri Lelli <juri.lelli@redhat.com>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: peterz@infradead.org, mingo@redhat.com, vincent.guittot@linaro.org,
	tglx@kernel.org, anna-maria@linutronix.de, frederic@kernel.org,
	will@kernel.org, boqun@kernel.org, dietmar.eggemann@arm.com,
	rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de,
	vschneid@redhat.com, kprateek.nayak@amd.com,
	luca.abeni@santannapisa.it, tommaso.cucinotta@gmail.com,
	mathieu.poirier@linaro.org, longman@redhat.com,
	ridong.chen@linux.dev, tj@kernel.org, hannes@cmpxchg.org,
	mkoutny@suse.com, shuah@kernel.org, bigeasy@linutronix.de,
	clrkwllms@kernel.org, parri.andrea@gmail.com,
	m.szyprowski@samsung.com, kayracizmeci@gmail.com,
	weihengqiuu@gmail.com, linux-kernel@vger.kernel.org,
	cgroups@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-rt-devel@lists.linux.dev, oleg@redhat.com, brauner@kernel.org
Subject: Re: [PATCH v16 01/58] rtmutex: Pass a deadline donor change down the
 chain
Message-ID: <ayFAVM6krV5w6oDw@jlelli-thinkpadt14gen4.remote.csb>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <fa8684fcfdd77cf35bdf3feb86ac5687a76535e3.1797258820.git.mathieu.desnoyers@efficios.com>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <fa8684fcfdd77cf35bdf3feb86ac5687a76535e3.1797258820.git.mathieu.desnoyers@efficios.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: eukFREFD61f1mmaUWICk4dotmr4010bFGoxnhrSawR0_1797341272
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hello,

On 14/12/26 09:44, Mathieu Desnoyers wrote:

...

> For example, O and M are SCHED_OTHER tasks, and A and B are
> SCHED_DEADLINE tasks. A task points to the lock it waits on, and a lock
> points to its owner:
> 
>     A --> L1 --> M --> L2 --> O
>                  ^
>                  |
>     B --> L1b ---+
> 
> A has the earlier deadline, so M and O run on the parameters of A. Two
> events give M the donor B, and leave O with the donor A:
> - The wait of A on L1 times out. The walk from M stops at the first
>   check.
> - Another task switches A to SCHED_OTHER. The walk from A stops at M
>   at the second check: A is no longer the top waiter of M.

...

> Fix this by passing a donor change down the chain.
> rt_mutex_adjust_prio() now returns whether the donor of the owner
> changed. If it did, the walk goes past both checks at that owner.

Thanks for the detailed analysis, the problem is real. I wrote a small
reproducer following the changelog (A/B/M/O chain on PI futexes, A's
wait times out, then A switches to SCHED_OTHER or exits, a third
deadline task runs while O holds L2) and got both outcomes on tip:
the third task misses all its deadlines, and KASAN reports a use after
free in replenish_dl_entity().

I wonder, though, if we can get away with something simpler here. With
proxy execution, the whole pi_se donor business should (hopefully) go
away, so I'd rather not add new plumbing to the chain walk that we'll
need to remove soon after. What about simply not stopping the walk
early at a task with a deadline priority? Something like (untested
beyond what is below, against tip/sched/core):

--->8---
diff --git a/kernel/locking/rtmutex.c b/kernel/locking/rtmutex.c
--- a/kernel/locking/rtmutex.c
+++ b/kernel/locking/rtmutex.c
@@ -692,6 +692,7 @@ static int __sched rt_mutex_adjust_prio_chain(struct task_struct *task,
 {
 	struct rt_mutex_waiter *waiter, *top_waiter = orig_waiter;
 	struct rt_mutex_waiter *prerequeue_top_waiter;
+	bool dl_walk;
 	int ret = 0, depth = 0;
 	struct rt_mutex_base *lock;
 	bool detect_deadlock;
@@ -800,12 +801,22 @@ static int __sched rt_mutex_adjust_prio_chain(struct task_struct *task,
 	if (IS_ENABLED(CONFIG_PREEMPT_RT) && waiter->ww_ctx && detect_deadlock)
 		detect_deadlock = false;
 
+	/*
+	 * A task boosted by a deadline task runs on the parameters of its
+	 * donor, dl.pi_se, and passes that donor down the chain. The donor
+	 * can change while the priority and the deadline of the task stay
+	 * the same, and the checks below cannot see it. Until deadline
+	 * inheritance is reworked, do not stop the walk early at a task
+	 * with a deadline priority: walk to the end of the chain.
+	 */
+	dl_walk = dl_prio(task->prio);
+
 	/*
 	 * Drop out, when the task has no waiters. Note,
 	 * top_waiter can be NULL, when we are in the deboosting
 	 * mode!
 	 */
-	if (top_waiter) {
+	if (top_waiter && !dl_walk) {
 		if (!task_has_pi_waiters(task))
 			goto out_unlock_pi;
 		/*
@@ -829,7 +840,8 @@ static int __sched rt_mutex_adjust_prio_chain(struct task_struct *task,
 	 * enabled we continue, but stop the requeueing in the chain
 	 * walk.
 	 */
-	if (rt_waiter_node_equal(&waiter->tree, task_to_waiter_node(task))) {
+	if (rt_waiter_node_equal(&waiter->tree, task_to_waiter_node(task)) &&
+	    !dl_walk) {
 		if (!detect_deadlock)
 			goto out_unlock_pi;
 		else
diff --git a/kernel/locking/rtmutex_api.c b/kernel/locking/rtmutex_api.c
--- a/kernel/locking/rtmutex_api.c
+++ b/kernel/locking/rtmutex_api.c
@@ -509,8 +509,11 @@ void __sched rt_mutex_adjust_pi(struct task_struct *task)
 
 	raw_spin_lock_irqsave(&task->pi_lock, flags);
 
+	/* See dl_walk in rt_mutex_adjust_prio_chain(). */
 	waiter = task->pi_blocked_on;
-	if (!waiter || rt_waiter_node_equal(&waiter->tree, task_to_waiter_node(task))) {
+	if (!waiter ||
+	    (rt_waiter_node_equal(&waiter->tree, task_to_waiter_node(task)) &&
+	     !dl_prio(task->prio))) {
 		raw_spin_unlock_irqrestore(&task->pi_lock, flags);
 		return;
 	}
---8<---

It is the same rule you already apply in rt_mutex_adjust_pi(), applied
to the walk too. The donor only matters while the task has a deadline
priority. If it loses it, its priority changed and the existing checks
continue anyway. The cost is that a walk through a deadline-boosted
chain always goes to the end, instead of stopping at the first owner
where nothing changed. Such chains should be rare and short, and the
walk is still bounded by max_lock_depth.

With this, the reproducer passes (no missed deadlines, KASAN quiet),
with or without 02/58, same as with 01+02. Happy to share it.

If we want the bare minimum for now, we could take only 02/58, which
fixes the use after free, and keep the stale donor as a known open
issue. With 02/58 alone the reproducer is KASAN clean, but the
boosted owner still runs with a deadline of now after the old donor
leaves the class, and the third task misses its deadlines, until the
owner releases the lock.

The downside is that, as your changelog says, only setting up the
deadline tasks needs CAP_SYS_NICE: timing out a PI futex wait and
switching one's own task to SCHED_OTHER need no privilege. So the
open issue would stay reachable by an unprivileged task, once the
deadline tasks are in place.

More in general, this might be just my impression, so I'd like to hear
what Peter and Thomas think. Since proper proxy execution should
eventually replace the pi_se machinery, I think we should fix what can
be fixed for now (and for stable) with as little new machinery as
possible in the deadline PI paths, rather than adding more of it that
we'll then have to rip out. Stable won't probably get proxy execution,
so it needs a real fix too; but a small, self-contained one is what
stable wants anyway, which is one more reason to prefer the walk change
over new plumbing. Does that sound reasonable?

Thanks,
Juri
