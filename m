Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796148414;
	b=S9vKPA/2tGIw4zPZ9p9qegMk46dIj9MzYw5L6jeZ+MBHZyd6heyFzNkEl2irUqUcgVeN
	 oVaS3eZ93SOTFF3C45CTeOTRMlvASQb939vHyaZzmUeQ2LUAsVHk+f/V5lRYxlpGUbKJz
	 ytJDe3P2gxlbFJFws+BLAN4QhYT7vbCVB6H6BKWihEvyAF432phWzyjQH1H3ljPB3aaqq
	 zGOUPlbFOuOgCXFIW7/fFo+S/Qy3FMvyvanweMgChH658qF2csO5ER90Nbhjit+r5xczz
	 9KQcvHyvT2q0Z/NI2Kh7s9sOP0/hyol8SqmMSRrurxc2wmpJHzPNU3E3T6cKHcIRdkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796148414;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UvRQQoe13OTzWbIUBS5N/T6Vdg/Mc9ggBt+KmYjAGjs=;
	b=Q5Umbq6edhmBwEn+w8cmXi1KqF/1NNKKxgRkarOJ5+A6fUcvNDwmfPgVuirYUeEmxhOK
	 x0lx6oHB3jEEMOmckRWNNriPhjq3PhwkXnvp8uBFocu2yjxdTQ44vEv3JfxujUcdlfQZP
	 ExbxDy7JwA4GvgFkq1CsTaOnzqLyKXHUJeyywrpNFfRoYzfEDchQUPgQMhvXwwpzAl5vm
	 25FFCTpw73hp20yAiJKAF6GPkgv3nTySiZk6qw2QwnEmsjUaB0t/rKXegRAQ0oGgPHVOx
	 AeX+A8XcJbeQ9ZaW97Q04SOg1Ht8m9LjEnKlnCils6cU3UbVEOynj8NrEOagopoS0/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OOHSCKiY;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B996606A320
	for <linux-rt-devel@lists.linux.dev>; Tue,  1 Dec 2026 18:06:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B996606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OOHSCKiY
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-385d8a00598so20870632eec.1
        for <linux-rt-devel@lists.linux.dev>; Tue, 01 Dec 2026 10:06:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796148412; x=1796753212; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UvRQQoe13OTzWbIUBS5N/T6Vdg/Mc9ggBt+KmYjAGjs=;
        b=OOHSCKiYBYD0zbphMZXzrsfo+1zhLvhkiirntsodKfgR3yNJ641XPGd7A/SNy+pzn/
         DPNeKW8GtcrLxtdN7VQPZIJfzkCiZM65HMOyJyk+5Y5JHNDciFUMCNyVUPXvt9uvRIQj
         b+tJ1VjYqnbbR1W3+0/+g6dT8UmEb2lbPFQozKQ0kXzmi1wDLbUN1oXjJtb9qJdoQ0o3
         Ub/eow+CefOi6nCmKdWxKbCu3pY0jHOScE4BuwRYDtO8vup1AMj+TikrMysFk44fgohG
         4ZdaXL+sgyOqh6DmGZIKdYvt1r6s01aUCOjWVEdu4laagESsi4YJL9POZAFDvXbd5WcL
         +iRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796148412; x=1796753212;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UvRQQoe13OTzWbIUBS5N/T6Vdg/Mc9ggBt+KmYjAGjs=;
        b=TBpPDFx1w77VktkApi0qWmaMUxrG6nhEyjfflSkwjGX2OaJeFjF/RvC4rYMy9dgqLk
         Wor2/go4S9q+ZoVrkW4jyBPXaH1fneIa68KiXofL7K6fKooPYNsBuaXmQgGMcD864sMt
         kv2+uB6g28bJ63/geCzzo4lg7xRWUz4En0UrxIAlFwHgb8Aj/mTStX+otiD/IrVoSZsF
         yj7Xp+m6eCHnXZjR+0LxsH4wV3fL4pxgowS29kl/SfmHoo5J1YloCqm7SVr2/W/dhSXT
         zj5zRsTSN8HTSYc+YtNCKa/ZC3bjU12YFaBJlb9uaHX9j428uF5pelTjRoQNajv2Lba/
         7jNQ==
X-Forwarded-Encrypted: i=1; AL+hErEl74bwAYIFaKw/AMaMRvZlxqkPsS2o1iot2yG3VUIXWAWd3M5Wt4fdUAfUiF+sicAnoUegv00wUOgtGRIKVA==@lists.linux.dev
X-Gm-Message-State: APuU4Z9LEu2GJq8HjLwypAv52yr/fhTn2ooO7yme2LVE3cpZsBvzeyOR
	darwzZbMIi4k1ScSYyZroL+C4ifGYfnaZNnO1yZBfe/Y8++77FXT8BB0
X-Gm-Gg: AZFdTZef2SE/T1RpnpBzt1XVRWLNImFgVbfyGbT38P0+BEHjvJYqi12Erkjl2eCrGjf
	1ukdAQlrPrbpSO3+f+Q4pt+Pcqtdwb86jrSx/t9xTI4JXxazfQzuKsGqzZwpSKkppVPpSKq0Fba
	OL/PhsKUvll3r+IN7j/zFKq2gLXenhnjnlb5Q0HXlJ3hvZRmwQjQGQHvJFbSO9NFF6HmmBHyE4t
	ZYYUyRK5rTvEoy2sdjCZWgZSPg0h+Ibyf3h343NEm1Y99kwjIbJKuPslDmxklxQqry+97nr42VN
	mOLDZD0gh/esLEqn5Byzhokwt//p4HwCAi32lAi1N1KU5d73yxsSyX2f3SoW7xRKIHJSXKBuUtP
	g2i5MLB4ULlSh4jCSspuIfp7vOUU3ER33vQUse092jF96JzlC2FUhLqXp95XPnF8VccdWXmOpWu
	VygvVrMUmcfNXMz4DcPfTVHkGAsFY7pNYzqJDeo2ITr/eHvMGd3Z4v4jp6XrwlPqDauM2xjU+Bw
	G4qDjglo/fL8UTVpbxyXKnXdZohEOw5uMWuIh+E5DeycUWE5HRBt1rNaYPndGQdMsDMf3MhwzQo
	LWUOgSxhpq5fs0EU6vnZgARhyqWX+us=
X-Received: by 2002:a05:7301:4718:b0:369:1401:c5c2 with SMTP id 5a478bee46e88-3857025806bmr38320049eec.26.1796148412146;
        Tue, 01 Dec 2026 10:06:52 -0800 (PST)
Received: from ubuntu24.lan ([2a10:8744:8aa6:f72a:73a9:555f:b311:3e8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm139810520eec.11.2026.12.01.10.06.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 10:06:51 -0800 (PST)
From: Yiyang Chen <cyyzero16@gmail.com>
To: Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Frederic Weisbecker <frederic@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>
Cc: Yiyang Chen <cyyzero16@gmail.com>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	linux-kernel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev
Subject: [PATCH] sched/cputime: Account for softirq preemption on PREEMPT_RT
Date: Wed,  2 Dec 2026 02:06:42 +0800
Message-ID: <61e7928eb0fd6d946528fd3d067e6a0446fd2b78.1796148059.git.cyyzero16@gmail.com>
X-Mailer: git-send-email 2.43.0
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

IRQ time accounting uses a per-CPU timestamp and assumes that a task
serving a softirq cannot be scheduled out. On PREEMPT_RT, softirq
execution is preemptible, so another task can run on the CPU without
an intervening irqtime update.

If the softirq task resumes without an intervening hardirq or softirq,
time spent in the other task is charged to CPUTIME_SOFTIRQ. Conversely,
if a hardirq arrives while the other task runs, IRQ entry sees that the
interrupted task is not serving a softirq and advances the timestamp
without charging CPUTIME_SOFTIRQ, losing the prior softirq time.

Account the elapsed softirq time on entry to __schedule(), before
update_rq_clock() reads the IRQ time total. Advance the timestamp
before local interrupts are re-enabled when resuming a task serving a
softirq. Do this also when the scheduler picks the same task, so that
time spent selecting it is excluded from softirq time.

Fixes: 8b1c04acad08 ("softirq: Make softirq control and processing RT aware")
Signed-off-by: Yiyang Chen <cyyzero16@gmail.com>
---
 include/linux/vtime.h | 17 +++++++++++++++++
 kernel/sched/core.c   |  3 +++
 2 files changed, 20 insertions(+)

diff --git a/include/linux/vtime.h b/include/linux/vtime.h
index 82825e775499..d8fe56bc9af6 100644
--- a/include/linux/vtime.h
+++ b/include/linux/vtime.h
@@ -176,4 +176,21 @@ static inline void account_hardirq_exit(struct task_struct *tsk)
 	irqtime_account_irq(tsk, 0);
 }
 
+#ifdef CONFIG_PREEMPT_RT
+static inline void account_softirq_sched_out(void)
+{
+	if (unlikely(in_serving_softirq()))
+		account_softirq_exit(current);
+}
+
+static inline void account_softirq_sched_in(void)
+{
+	if (unlikely(in_serving_softirq()))
+		account_softirq_enter(current);
+}
+#else
+static inline void account_softirq_sched_out(void) { }
+static inline void account_softirq_sched_in(void) { }
+#endif
+
 #endif /* _LINUX_KERNEL_VTIME_H */
diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 5ed660f099a5..13cf84e7a83d 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -5430,6 +5430,7 @@ static struct rq *finish_task_switch(struct task_struct *prev)
 	perf_event_task_sched_in(prev, current);
 	finish_task(prev);
 	tick_nohz_task_switch();
+	account_softirq_sched_in();
 	finish_lock_switch(rq);
 	finish_arch_post_lock_switch();
 	kcov_finish_switch(current);
@@ -7235,6 +7236,7 @@ static void __sched notrace __schedule(int sched_mode)
 	klp_sched_try_switch(prev);
 
 	local_irq_disable();
+	account_softirq_sched_out();
 	rcu_note_context_switch(preempt);
 	migrate_disable_switch(rq, prev);
 
@@ -7386,6 +7388,7 @@ static void __sched notrace __schedule(int sched_mode)
 		rq = context_switch(rq, prev, next, &rf);
 	} else {
 		rq_unpin_lock(rq, &rf);
+		account_softirq_sched_in();
 		__balance_callbacks(rq, NULL);
 		hrtick_schedule_exit(rq);
 		raw_spin_rq_unlock_irq(rq);
-- 
2.43.0

