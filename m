Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797394689;
	b=G2dBBXeCgEDrcsPqJAUY6sw46qmiPF8/PceCY+oFZ6Az2D32sxJE95oADMqS0ceXBRs3
	 jQPvjqgk8OpbucXvaVcA/mZIx2SU7sfO2zUkC7XHPGfpmBllYUaUsVN+SOru+Rc3+oB1G
	 W2ZUQ/z64mo8cuhogyDJszsjXqM0Kl3Kqb7tx/gDr1zbStMoqGI1W+XfI4WtkRiaZY2/t
	 9R/oKnuZXDvGLSeHRona9TL6lB//qxqg/XRTAZ2VD9O+2EaovFGryB5ValT7IYymeh1V6
	 NDcUZYn+j0VugsP0McckOeck7enr7bk1QL4XYye7cfdYuVX1iezTzAGNTmAQfFtmsNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797394689;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5f9hCRtNiNmHKxL6DAP53nnVeLOLJxdgXzbEqkbUarQ=;
	b=TX3Yp/pmHoiCfVyJoXU/tG5Ess43EqnZVIymshFiFKJpskelrsMh1g2YHgoXfRMSQUtp
	 x9rJpzq2g1OLVEoqq4yKYi9g/+cLZo44ibTrRlDfArqWDLUgm9nqXTCEkhm4hxKcBAd04
	 x0Y26cVtF++fPiwdIghceMWjqG6CuWunLsQdUgfZnljQ9kSf1WjBSP8p3cv9YJ1vLQgp9
	 XKBudCcNRVxVcUEjJ6VpSEOEqtnD/lpgOq7V0POvOKWYNg40FVs/6ISogWftTeXk8JPgg
	 5NJOfQxNboc3PlfK7TTuqVKjXWQ7GsjFOBc7LaVz81F6KkZQffufRNbOlDdjFQjcbig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KggDiVXz;
	arc=none smtp.remote-ip=74.125.227.129
Received: from mail-pj2-f1.google.com (mail-pj2-f1.google.com [74.125.227.129])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BA32606A31D
	for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 04:18:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BA32606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KggDiVXz
Received: by mail-pj2-f1.google.com with SMTP id 98e67ed59e1d1-3b83df6aef6so760875a91.0
        for <linux-rt-devel@lists.linux.dev>; Tue, 15 Dec 2026 20:18:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797394688; x=1797999488; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5f9hCRtNiNmHKxL6DAP53nnVeLOLJxdgXzbEqkbUarQ=;
        b=KggDiVXzxEG/rodcvk5pUHYIfbix68d/FprVAxwRUQhP8kfLRxkB+XJRAr8riY2FZX
         15QHrveyLnOwx2bD8/6weGApoQDtZ4/Z6ojiT0lDJywFweQLF9gKNJo7FnMX8qObuzzJ
         RTOkmui0i8IwGM9ASRmvXd6+/z9Y4wa7HL0HL67uHYApE5OL4llhWl1Rwj1QkQgtwTj+
         cMEXVKTNyHR4en5RyNBAD+Vek5/uZffTfFHBGlkrhM7fYj5ao1HilmWSrMi0ZaAYlDAG
         BzVJibyCUbV32Pp5twNXbbkQhXYIZllfQDoPqUxJIfgttGaXzOE23ZYgv92hkIwpQvbI
         WcuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797394688; x=1797999488;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5f9hCRtNiNmHKxL6DAP53nnVeLOLJxdgXzbEqkbUarQ=;
        b=Wb+wMa7FVDqBOyS2BY+Is8O3f6nIwqJiHor2WdRWGhXLQ7SwDkDh3k4d87LSvpDPZj
         RSGgXhO5D24oOAg5e/rNUploSGw25gFRYJNxpDzPzpsM0gKcijlwSj+sPWll2GQwv6ub
         HHR+0wIdQCbqrn5JOC2W+keowq3XSmEbd0JtMZRzwSY8XS8fGjPWUthCuzkuIKiWa6hJ
         IupOzyBpjkOcS00At6i42kvse2OGkbUgLIP6lROug7R5OckgtIqR0kFGq8N9BH6dU+iw
         1fF04WLFuEDDFBjpb3Uv9/0Nank5Vkr1RO8SxlxR2TyePEo/UxUEafEIDz3wlq4a+OP3
         liXA==
X-Forwarded-Encrypted: i=1; AL+hErETKaZbOcffektgo3yRjOpLyr/UJtnuEKjtsn98uh+XurWmwN6FUjL0JyIhTp+qbZKqNMrrABA2P6GuUGAVsQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGOWuJp28dFNFIwRwwi7ASB4t+2uQcaiFiY9YOygeDLdlEzXf+G
	IcYYnu9TV3PNEn4R8F1oWsjr1gEGqvHdFmNqyqG7XcA415Esl3YxpaBw
X-Gm-Gg: AZFdTZf5mo2giV0EP3jeFE1Qj9fzLt7GJlbVZbrzNO3F48qNQtH/jBVPcqdiRTgPnlE
	22zZzFro4/dNBs47/TAsRPMdJpA7QvnejP8ULBeSLl+DuSARtGvHLywiKsMMeMumvGAKORwk+Qy
	y0V3YOqNhpYhwqLx1mLGTPEatYUaAg1MtQZD94Gzd1oHIfKFjsSsKliAM8w+QajzHS9ppBlv9a/
	aWAysr1BV1X70i3PGHbi0Wdv1YMNHuoX25PQruEn/qiRXgBC20MuEvr8w/RTO8YkpjfHUA9ypWr
	1OpkRCjQrNJKi9Evpr21ztwf2Vd9AIZIt3DRW1jvmirSMm5+aTM3DPhfLNwmzPozGHgNNXn6Hjn
	xnVjZvBCtiuqhm6SGZj4cbIS6WEG1dgTEF+TguaUP4VQlrPJtbULL5aTkU4Lc/qmlK7QXKh/gtj
	6cxt289U4NYkqnwlQ1IGkeebuPT69+GTX0X/bdJHkPun91xGhGy4W7lMG8spKZ4eg/eViDLDc/I
	y5FCWQWVhaxxqFQOzhfeXT3aQofjGd6QDZshvGwwnTrJ0Mls8MXjCZSNmBL8lKZTOdR3Fsam47F
	8zH+eyRjA+QvyNsuM/ad695I0zFurBG2X3mp1e1FdwYUq64FSh6TmQhfZoDQ3AU=
X-Received: by 2002:a17:90b:4e86:b0:3b3:c04e:4b74 with SMTP id 98e67ed59e1d1-3b94c96dda4mr781327a91.15.1797394688475;
        Tue, 15 Dec 2026 20:18:08 -0800 (PST)
Received: from intel.company.local ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b95e36sm7146489a91.4.2026.12.15.20.17.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 20:18:07 -0800 (PST)
From: Wandun Chen <chenwandun1@gmail.com>
To: david@kernel.org,
	vbabka@kernel.org,
	rostedt@goodmis.org,
	hannes@cmpxchg.org,
	akpm@linux-foundation.org,
	ljs@kernel.org,
	bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	hughd@google.com,
	Alexander.Krabler@kuka.com
Cc: liam@infradead.org,
	rppt@kernel.org,
	mhocko@suse.com,
	mingo@redhat.com,
	peterz@infradead.org,
	juri.lelli@redhat.com,
	vincent.guittot@linaro.org,
	dietmar.eggemann@arm.com,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	surenb@google.com,
	brendan.jackman@linux.dev,
	ziy@nvidia.com,
	matthew.brost@intel.com,
	joshua.hahnjy@gmail.com,
	byungchul@sk.com,
	gourry@gourry.net,
	apopple@nvidia.com,
	shakeel.butt@linux.dev,
	pfalcato@suse.de,
	jannh@google.com,
	riel@surriel.com,
	harry@kernel.org,
	lance.yang@linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev
Subject: [PATCH v3 1/3] mm/compaction: prepare a per-task context to detect compaction
Date: Wed, 16 Dec 2026 12:17:23 +0800
Message-ID: <20261216041725.3378564-2-chenwandun1@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216041725.3378564-1-chenwandun1@gmail.com>
References: <20261216041725.3378564-1-chenwandun1@gmail.com>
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

From: Wandun Chen <chenwandun@lixiang.com>

Add a per-task compaction_context field to indicate whether the task is
running compaction. To avoid growing task_struct, it reuses the
capture_control slot and keeps the capture functionality by having struct
compaction_context carry the capture pointer.

A non-NULL task->compaction_context indicates the task is in compaction;
if its capture pointer is non-NULL as well, the task is in direct
compaction.

With compact_unevictable_allowed=0, compaction can still select folios
for migration if they have lost their mlock state while still mapped in
a locked VMA, or if their PG_mlocked flag has not been set yet when
compaction isolates them, so they are mistakenly considered compactable.
A follow-up change skips these folios when compact_unevictable_allowed=0
(the default in RT), and needs to know whether the current task is running
compaction.

The reason why not use MR_COMPACTION is: migrate_pages_batch() can split
large folios during compaction. The split path calls try_to_migrate() to
install migration entries for mapped anonymous folios. Propagating
MR_COMPACTION to that call would couple the split APIs to a
migration-specific parameter.

Signed-off-by: Wandun Chen <chenwandun@lixiang.com>
---
 include/linux/sched.h |  4 ++--
 kernel/sched/core.c   |  2 +-
 mm/compaction.c       |  5 +++++
 mm/internal.h         | 41 ++++++++++++++++++++++++++++++++++-------
 mm/page_alloc.c       | 13 +++++++++----
 5 files changed, 51 insertions(+), 14 deletions(-)

diff --git a/include/linux/sched.h b/include/linux/sched.h
index e4f6323d7855..be65033c638a 100644
--- a/include/linux/sched.h
+++ b/include/linux/sched.h
@@ -62,8 +62,8 @@ struct blk_plug;
 struct bpf_local_storage;
 struct bpf_run_ctx;
 struct bpf_net_context;
-struct capture_control;
 struct cfs_rq;
+struct compaction_context;
 struct fs_struct;
 struct io_context;
 struct io_uring_task;
@@ -1328,7 +1328,7 @@ struct task_struct {
 	struct io_context		*io_context;
 
 #ifdef CONFIG_COMPACTION
-	struct capture_control		*capture_control;
+	struct compaction_context	*compaction_context;
 #endif
 	/* Ptrace state: */
 	unsigned long			ptrace_message;
diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 8f5e15af3c4e..344b14a6e4bb 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -4709,7 +4709,7 @@ static void __sched_fork(u64 clone_flags, struct task_struct *p)
 #endif
 
 #ifdef CONFIG_COMPACTION
-	p->capture_control = NULL;
+	p->compaction_context = NULL;
 #endif
 	init_numa_balancing(clone_flags, p);
 	p->wake_entry.u_flags = CSD_TYPE_TTWU;
diff --git a/mm/compaction.c b/mm/compaction.c
index f1b2060eb201..883d1102057a 100644
--- a/mm/compaction.c
+++ b/mm/compaction.c
@@ -2568,6 +2568,7 @@ compact_zone(struct compact_control *cc, struct capture_control *capc)
 	const bool sync = cc->mode != MIGRATE_ASYNC;
 	bool update_cached;
 	unsigned int nr_succeeded = 0, nr_migratepages;
+	struct compaction_context ctx = {};
 	int order;
 
 	/*
@@ -2594,6 +2595,8 @@ compact_zone(struct compact_control *cc, struct capture_control *capc)
 			return ret;
 	}
 
+	compaction_context_enter(&ctx);
+
 	/*
 	 * Clear pageblock skip if there were failures recently and compaction
 	 * is about to be retried after being deferred.
@@ -2794,6 +2797,8 @@ compact_zone(struct compact_control *cc, struct capture_control *capc)
 
 	VM_BUG_ON(!list_empty(&cc->migratepages));
 
+	compaction_context_exit(&ctx);
+
 	return ret;
 }
 
diff --git a/mm/internal.h b/mm/internal.h
index de48d84ab65c..3cb66ab63bbc 100644
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -897,6 +897,16 @@ struct compact_control {
 	bool alloc_contig;		/* alloc_contig_range allocation */
 };
 
+unsigned long
+isolate_freepages_range(struct compact_control *cc,
+			unsigned long start_pfn, unsigned long end_pfn);
+int
+isolate_migratepages_range(struct compact_control *cc,
+			   unsigned long low_pfn, unsigned long end_pfn);
+
+#endif /* CONFIG_COMPACTION || CONFIG_CMA */
+
+#ifdef CONFIG_COMPACTION
 /*
  * Used in direct compaction when a page should be taken from the freelists
  * immediately when one is created during the free path.
@@ -914,14 +924,31 @@ struct capture_control {
 	struct page *page;
 };
 
-unsigned long
-isolate_freepages_range(struct compact_control *cc,
-			unsigned long start_pfn, unsigned long end_pfn);
-int
-isolate_migratepages_range(struct compact_control *cc,
-			   unsigned long low_pfn, unsigned long end_pfn);
+struct compaction_context {
+	struct capture_control *capture;
+};
 
-#endif /* CONFIG_COMPACTION || CONFIG_CMA */
+static inline void compaction_context_enter(struct compaction_context *ctx)
+{
+	struct compaction_context *cur_ctx = current->compaction_context;
+
+	barrier();
+	if (!cur_ctx)
+		WRITE_ONCE(current->compaction_context, ctx);
+	else if (ctx->capture)
+		WRITE_ONCE(cur_ctx->capture, ctx->capture);
+}
+
+static inline void compaction_context_exit(struct compaction_context *ctx)
+{
+	struct compaction_context *cur_ctx = current->compaction_context;
+
+	if (cur_ctx == ctx)
+		WRITE_ONCE(current->compaction_context, NULL);
+	else if (ctx->capture)
+		WRITE_ONCE(cur_ctx->capture, NULL);
+}
+#endif
 
 struct cma;
 
diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index 2fef4092c913..6e9be6f9fc0d 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -715,7 +715,12 @@ static inline void set_buddy_order(struct page *page, unsigned int order)
 #ifdef CONFIG_COMPACTION
 static inline struct capture_control *task_capc(struct zone *zone)
 {
-	struct capture_control *capc = current->capture_control;
+	struct compaction_context *ctx = current->compaction_context;
+	struct capture_control *capc;
+
+	if (!ctx)
+		return NULL;
+	capc = ctx->capture;
 
 	return unlikely(capc) &&
 		!(current->flags & PF_KTHREAD) &&
@@ -4176,6 +4181,7 @@ __alloc_pages_direct_compact(gfp_t gfp_mask, unsigned int order,
 		.page = NULL,
 	};
 	int compact_order = ac->reclaim_compact_order;
+	struct compaction_context ctx = { .capture = &capc };
 
 	if (!compact_order)
 		return NULL;
@@ -4190,8 +4196,7 @@ __alloc_pages_direct_compact(gfp_t gfp_mask, unsigned int order,
 	 * capture control, in case we are interrupted and the interrupt handler
 	 * frees a page.
 	 */
-	barrier();
-	WRITE_ONCE(current->capture_control, &capc);
+	compaction_context_enter(&ctx);
 
 	*compact_result = try_to_compact_pages(gfp_mask, compact_order,
 					       alloc_flags, ac, prio, &capc);
@@ -4201,7 +4206,7 @@ __alloc_pages_direct_compact(gfp_t gfp_mask, unsigned int order,
 	 * page pointer, otherwise an interrupt could free and capture a page
 	 * and we would leak it.
 	 */
-	WRITE_ONCE(current->capture_control, NULL);
+	compaction_context_exit(&ctx);
 	page = READ_ONCE(capc.page);
 
 	/*
-- 
2.43.0

