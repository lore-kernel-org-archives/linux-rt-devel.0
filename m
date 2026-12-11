Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981758;
	b=1lBwT4NYXi4mBQOS4ZNCr2bVr0NFjq2wm4gWSnMr+qx3a/ZdAA98or9SElNbertpEYti
	 wXFnZYLfNT/2uYjKaxib1uhQBytCbZ4eXsgiKT3qq43dCZXAC3211r46PTamiXdZfc3l9
	 4lTz0xTojNoX0UiymjANqyBa1BWr+xv0z/GwAB544NSXh5p2iUln7TZ+LYdgqk+A0ij0U
	 vSYe8juA/OOP7lPOuESteFJiPMurDEaO3WerQvBsWSXBwlS4E0mgzAZlEtMua8geio4Km
	 anObUJjDWyAE03S6qmCj5g4qsFtig1Ob/UQ7HWn7B/xcd7RdO1kfdoKReJRdvOATbsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+/v67tzG8TfD2t1mPI9dJZX0J6fdJNr7EYP5zu2/nno=;
	b=2irR/C2L/7bkrWSeZ2phvxO2ORtUWk8Y1CMRi0TSAk2zeFjPkccD2rHhDdQ21vJQRtmQ
	 xl5G7JRbvabBn162nrQLufUBvJeK+xlxYiNdeXgiO1qFvbkAWps77q3Kqz724y+wqJt5O
	 tX7r3cm+UQIAZ4LXeJ9Jreb6i5W8tKfBm7/xRamNQsc65u3LbrSDZZBeTWqp/ROnzUnSr
	 u25VrMcCxvzPhn2+iVlZ22++RxFzUJeo1hofc2X9R5Bt3bm8cOzOAZNbY+CTybFp5mBKL
	 MzYEY/iXqxp5heEz5Q7McYkYpn5e595FX6dO7mq8MDftE0f/v/ecIXxj4qujdQ6jecQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OPqjRSC1;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C23B1606A325
	for <linux-rt-devel@lists.linux.dev>; Fri, 11 Dec 2026 09:35:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C23B1606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OPqjRSC1
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc2d6c2339so2181175e9.3
        for <linux-rt-devel@lists.linux.dev>; Fri, 11 Dec 2026 01:35:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796981756; x=1797586556; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+/v67tzG8TfD2t1mPI9dJZX0J6fdJNr7EYP5zu2/nno=;
        b=OPqjRSC1VLt4JGNUGrkH0t+vgGyMOuDnlLdI2IZ92naLRe17rhQuUOVHpQaXSzSCnn
         sffUOvoG2ud3014PMJMnFpkmVrYpsy/8WY9hs+cQtLS7JWyC/5jl81QUFZWjPsdi9bht
         rRc16PzFK/hEw8+9QSMCVx8TiJQDJEL6Xj1lsxI3uo4+wz0RNkdVbKY5P45G8MvZ+Lhh
         ZSUj6pjs7Aimdd46TS3pCMFSXp4u74/BUwpY4n6mve8R64LumqpfWlnfh0viWm+MKuxL
         nagV/4x6GRmdqbhc7riFKvJBgD7xr3//mFmitvJbcGhzL2+sGO9iZhJXaER/5MYgfp8K
         xmpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796981756; x=1797586556;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+/v67tzG8TfD2t1mPI9dJZX0J6fdJNr7EYP5zu2/nno=;
        b=Vx8+p90j2P3MGZ7o3JRtO9l3cx9gtZJDOoE4JqR/YzrLm2XtenFqI431wv9d5QhAW6
         1DUOlh7IgYQFvGDk27jGTtw83GgfxBXKMNIQN5JBU+Q2gdpg+D2BQ1y5+xcgjoKEjWly
         Uhgb8Kncbk95m+zavCNcqFRRl4w3oZ5g4iH0nwTSKj5RAASlDzWL0InTpcg2dlaofUAg
         n2D+mtIBE+/BD2rnBbwU4EKN/fLZHkG5wc9pz3h1gB1pqWJv4LxT9vzeV6BYR+g1TfKq
         7413nkKjbvyknBHFetD+yctCtoO1+yD0qYtQXu6tfuADllVJ5DWb4Kkje3b9KMBpGnqE
         6+Kg==
X-Forwarded-Encrypted: i=1; AL+hErEfsLDLFcYsfcAgKLlXLJdorlddIfU9RvkUPn5+CVBMTRsT0K0V+OBBRdirAiJq2kxUXXVJFqajRaAvpi2nbA==@lists.linux.dev
X-Gm-Message-State: APuU4Z+nYvqqTEGRA8nZqcChv50ihPywd54BhhlvNvjJTDl2levMZTCA
	kc+9TT97gwq6o2r4keVd054XHQXVSCWSjgQq0WHWN3jrjMqbLIzP6B13iflbfg==
X-Gm-Gg: AZFdTZejJ7U4Xpx/402NC7c3jerQgtbIYyZDbZisdWOD6wrwg7Ow1kpw811jNbVsa5o
	wleMyCQPAfVu8QcLHMEQcdTqCYGIQ6Hxm//Mt0zST2PX00WhebgOdjgYPojzikaYywPNq8SSgVw
	AbZxLlCiZgR/pD8Qj+RDHLDV+8HJ95eA0W7Dj8elQSGUf8JDGVPcl8hoip5TioBSczMskJZBFjO
	SiECgFN0ii1qx8uakzo5Ui3UIiONf0gOYrDLSkM7DU1Cwsqde/uSQqzhNgAGMXAIjC/NYVmsz1I
	uOpQA9779eWB4OgZWPDYR3XsNLisSbSdEb6G4XedFO0RgSX5cFpor2bck89OYS74jUZeM3Im5b0
	0QdzeUvEiaDy5PFMGkfTXHfqiENM8m1EmUpkFZlTA7aBvPe+WhIqgt5lJkxAfeXMCvikJdJx3Ll
	JRtcUkP9a2LX39iN+xR9QKfGXrxZNcx8DUYIB2mJVOhGmK2BUf/s7FInZvRCHhz77HeYpNcR2s9
	gY7gWHRQbNS6bpw4kkfrDfvnBGv9eImfX8FXLldUNdsSw1zAAK7r9TGEVUOJRtYFBzzLSYBkHA5
	/9pnSNuGRXOCCb/8DJce+1JhPyfhMAF+KpBVWeyInoYxodfSart7cI7nCmxCg5H7zmU82Py1MmM
	bX4yLzDrxg1z6yGwc+xmmzoiSRqAfOv3ZD7JgF/Hm6xAIZUzrYzDgbcXXNSF09zbAj9ephOw4IT
	6MOsIEr9abtRE+P9Sp9c38w79LbxWhpUXKdjm/Nn9QnYfFunCfYWtUiWUUpEo=
X-Received: by 2002:a05:600c:8715:b0:4a2:e0c:2b0a with SMTP id 5b1f17b1804b1-4bc27a152f5mr38942315e9.16.1796981755808;
        Fri, 11 Dec 2026 01:35:55 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a02-3100-a836-1e01-34cb-171c-1459-9527.310.pool.telefonica.de. [2a02:3100:a836:1e01:34cb:171c:1459:9527])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28ae4e83sm55836145e9.3.2026.12.11.01.35.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 01:35:55 -0800 (PST)
From: Karl Mehltretter <kmehltretter@gmail.com>
To: Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>
Cc: Karl Mehltretter <kmehltretter@gmail.com>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	linux-rt-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH] sched/rt: Fix lost RT group entity on ENQUEUE_RESTORE
Date: Fri, 11 Dec 2026 10:35:40 +0100
Message-Id: <20261211093540.14512-1-kmehltretter@gmail.com>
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

With CONFIG_RT_GROUP_SCHED, requeueing a PI-boosted task in a throttled
group without DEQUEUE_MOVE can leave the group entity queued but off its
parent's priority list. Dequeue drops rt_nr_boosted to zero and delists
the throttled group. Enqueue raises rt_nr_boosted again, but
ENQUEUE_RESTORE without ENQUEUE_MOVE does not relist it.

The next pick can find an empty bitmap and hit the BUG_ON in
pick_next_rt_entity(). set_user_nice(), migrate_disable_switch() and
__sched_setscheduler() can trigger this.

Relist an entity whose on_list is clear. Empty and throttled groups
return before this point.

Fixes: ff77e4685359 ("sched/rt: Fix PI handling vs. sched_setscheduler()")
Signed-off-by: Karl Mehltretter <kmehltretter@gmail.com>
---
Found during locking analysis, not from a production report.

Assisted by an LLM.

RT_GROUP_SCHED may soon be marked BROKEN [1]. HCBS removes this code
[2]. Still, this may be useful for existing users until the code is
removed.

Reproducer:

  https://github.com/kmehltretter82/linux-locking-formal/blob/rtg-pick-repro-20261211/kernel/sched/rt-group-pick/repro/rtg_pi_requeue.c

On arm64 QEMU TCG, each tested trigger crashed in 5/5 boots before the
patch and passed in 5/5 after. This covered v7.4-rc6 and sched/core
af472be82873, with PREEMPT and PREEMPT_RT. migrate_disable_switch() was
tested only with PREEMPT_RT.

Only delisting on DEQUEUE_MOVE still crashed in 9/10
sched_setscheduler() boots.

[1] https://lore.kernel.org/all/20261209-sched_dl-v5-1-2a3fa8558f35@linutronix.de/
[2] https://lore.kernel.org/all/20261109163616.195264-1-yurand2000@gmail.com/

diff --git a/kernel/sched/rt.c b/kernel/sched/rt.c
index 81a71aa5f09..263014eca34 100644
--- a/kernel/sched/rt.c
+++ b/kernel/sched/rt.c
@@ -1354,7 +1354,7 @@ static void __enqueue_rt_entity(struct sched_rt_entity *rt_se, unsigned int flag
 		return;
 	}
 
-	if (move_entity(flags)) {
+	if (move_entity(flags) || !rt_se->on_list) {
 		WARN_ON_ONCE(rt_se->on_list);
 		if (flags & ENQUEUE_HEAD)
 			list_add(&rt_se->run_list, queue);

base-commit: af472be82873f9e0f184a44ec22aabb3a88c9577
