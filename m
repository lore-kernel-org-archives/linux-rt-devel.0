Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958053;
	b=B8duqfiTzKWSjAjXsvCjTwBKjQsQ6reQE2EZZ5VUYSKnFgRo+5h4HJLwjUxoCPcjcnsW
	 rGGXT3GInUa61GhDPiYfagFO5SvcqmMEsqgj6iQCkmViJV1DuR03bhTEISIn5CZdp5vdS
	 C1Uts4GYdZz8bgFxhiESN0MTImyiUdsRe+4OdXQOa+3lixkETa0RAgVJtNUXRUN0A5e0u
	 BnarA7elBc+snx4PjNJUkTkRjP0x1X7yvZCraUY5ZtoGPfRg1x/MfyMb38kixLbEXW1Yt
	 qOxLxU29YtkmWskFCFSXt+l50W1CNqP7vQMMXx+3P5GPLvaYDvJh3ePD/1LezvaajQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958053;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=1PKtgwJRUUQ88VJ9fLrM/1ZmF3GmGHBSNFRNxkGkwzk=;
	b=qjwbiGRdcx2EMq81mw5CD12C/yiuzh3CNPyP0xCy8S4fZRpkZ7QerjXxNcw8hTEHucxD
	 /rKgjErBqu4GBlzCmKm47+FfeFxRu21YzpnmM93s+TuqNQpEgqLL6f44fqTCuMcMy8xVt
	 tkjCDZofF1ABs5y01CTBG/vWkRNj5s47d00CQI7gjmesnCz9EVpkWvpv94n0tBz4xijEw
	 9TbwxDAF1k9kDLtNzZOPdBOhcXrHcX0tw7C+MkTU5mYqp3xyUBn0YM/S2BN4A3OzF6PVu
	 vt48uOkHGPTZpxccjAzEGYQzM7c3L3bGqX/CFlqfG91eH/GoUbNyWU2/pmt248VgpPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--surenb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LVrKXxmP;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EFC8606A334
	for <linux-rt-devel@lists.linux.dev>; Fri, 11 Dec 2026 03:00:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EFC8606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--surenb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LVrKXxmP
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3846d5f54c1so453261eec.1
        for <linux-rt-devel@lists.linux.dev>; Thu, 10 Dec 2026 19:00:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796958052; x=1797562852; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1PKtgwJRUUQ88VJ9fLrM/1ZmF3GmGHBSNFRNxkGkwzk=;
        b=LVrKXxmP0Cz6I2Vih1x2uNkZAZa3bAtissYYcydL9iNp4AKJRTnZotrZmPwB3gRTVV
         CQ5zO7DXXpuyxSnWabzKO1A+gvqLaa7CmzU0YozBOMaLzW2BdNE1Y2wm1gr/OOfwmucU
         /L53GwVUVbHIyaTC2S2J/pQ8ElDNpyxOqgvmEQqLUUVcyRafsywYngv9F1R1l1GzXcPH
         +6cs+Df/9O87to3r196qDKNDGXmlq+m+C9K/ZVvTipxj7ZTLn/e+09ieKJGDZ0Dg6gWY
         w9rH1+cE+nXvmEYREerf0CJI4bGFUdA3nNJ3hbzsUEiLvQrHrDwvuMy6pxkzaY7Pq58U
         g+XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796958052; x=1797562852;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1PKtgwJRUUQ88VJ9fLrM/1ZmF3GmGHBSNFRNxkGkwzk=;
        b=E4R+ZXQhrob8NuHKAQeX2bMlKMk0f1hF1P0n3CFU6lcR9GeNE0XZcI+TQT+msvNREJ
         xBx/4mxNipGpM/KtC33OgxBVZHcdGBIKSSBZBsh3VFyTdRS0/HqztHMr7ipXgntJXarL
         OruQ1XFyQBRAW1AUeaqOcnqx3JJcBN46u2Kktu2YY5ARghdRbs25YuEXZFMoj3vBthA7
         rvJmRMeEZ6S3geEl9k7i/zUFoJfW1N6apnvtyOVSn3dP2hcIsnM72qcEsEEXU7mJICaw
         7xRn7qehvOV7XvKN1tOoJT2dA5FhUYMiW9o+HBiKrWwLpCBgw7LXqu+V43oUpi9P+OWH
         6dGg==
X-Forwarded-Encrypted: i=1; AL+hErE9IFC8kmCueBQ+N4xE5d49Rn/1Nbp/PvYIzOEdQzw5AdQy9BrcyVJlgqas4E6KqWUzhrRq53IpUHE5o3uxjQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uEx0wkT4ZkM1lYJTLYnrWKv2LU1RgtYrXfMPUweUTmdqa5VDpHN
	FFdDKtPgyRuru+JPmF6aEvYMVcsIK7/ChrUl0+lSeVM2egq6QeyfCiifqUlcaNZxRPsSXD+W4xy
	ZzCHZbg==
X-Received: from dybmh45.prod.google.com ([2002:a05:7301:f2d:b0:386:2134:b328])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:4312:b0:389:cb97:4b9b
 with SMTP id 5a478bee46e88-389e34ca821mr1226641eec.5.1796958052063; Thu, 10
 Dec 2026 19:00:52 -0800 (PST)
Date: Thu, 10 Dec 2026 19:00:41 -0800
In-Reply-To: <20261211030041.2301648-1-surenb@google.com>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261211030041.2301648-1-surenb@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211030041.2301648-4-surenb@google.com>
Subject: [PATCH v3 3/3] mm/show_mem: avoid unsafe locking when reporting
 allocation profiling
From: Suren Baghdasaryan <surenb@google.com>
To: akpm@linux-foundation.org
Cc: david@kernel.org, hao.ge@linux.dev, liam@infradead.org, vbabka@kernel.org, 
	hannes@cmpxchg.org, brendan.jackman@linux.dev, ziy@nvidia.com, 
	bigeasy@linutronix.de, clrkwllms@kernel.org, rostedt@goodmis.org, 
	pasha.tatashin@soleen.com, pyyjason@gmail.com, usamaarif642@gmail.com, 
	surenb@google.com, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

With CONFIG_MEM_ALLOC_PROFILING=y, __show_mem() reports the top memory
allocation tags. __show_mem() can be reached from any context, including
hardirq, NMI and panic, and the locking used for the report is not safe
in all of them:

1. __show_mem() takes mem_alloc_profiling_spinlock with spin_trylock().
   On PREEMPT_RT spinlock_t is based on rtmutex and must not be acquired,
   even with a trylock, from hardirq or NMI context.

2. alloc_tag_top_users() takes alloc_tag_cttype->mod_lock with
   down_read_trylock() and drops it with up_read(). The trylock never
   blocks, but if a writer (module load/unload) queues up in the
   meantime, up_read() has to take the rwsem's wait_lock and wake the
   writer, which takes scheduler locks. From NMI this can deadlock if
   the NMI interrupted a holder of one of those locks, and during panic
   such a holder might have been stopped on another CPU. On PREEMPT_RT,
   __rwbase_read_unlock() additionally uses raw_spin_lock_irq() and
   raw_spin_unlock_irq(), enabling interrupts for a caller which had
   them disabled.

3. alloc_tag_top_users() drops alloc_tag_cttype->mod_lock before
   returning raw struct codetag pointers to __show_mem(). Once the lock
   is dropped, a concurrent module unload can free and NULL tag->counters
   (and reuse the vm_module_tags slot) before __show_mem() calls
   alloc_tag_read().

Replace alloc_tag_top_users() and the printing loop in __show_mem() with
alloc_tag_show_top_users(), keeping alloc_tag_cttype->mod_lock held
across both tag collection and printing. This prevents concurrent
module unloads until reporting completes.

Replace mem_alloc_profiling_spinlock with an atomic flag, which is safe
in every context.

Skip the report instead of trylocking the alloc_tag_cttype->mod_lock
when dropping the lock would not be safe: in NMI, during panic, and on
PREEMPT_RT in hardirq context or with interrupts disabled.

As a result the "Memory allocations" section is no longer printed by
__show_mem() calls made from those contexts. Reports printed on OOM are
not affected, including with panic_on_oom, since dump_header() runs
before panic().

Fixes: 8147bc15b409 ("mm/show_mem: add trylock while printing alloc info")
Fixes: 1438d349d16b ("lib: add memory allocations report in show_mem()")
Closes: https://sashiko.dev/#/bug/linux-852c758c-0935-4ef7-b76a-6a9c8cd55b2a
Signed-off-by: Suren Baghdasaryan <surenb@google.com>
---
 include/linux/alloc_tag.h |  8 +---
 mm/alloc_tag.c            | 98 ++++++++++++++++++++++++++++++++++-----
 mm/show_mem.c             | 35 +-------------
 3 files changed, 91 insertions(+), 50 deletions(-)

diff --git a/include/linux/alloc_tag.h b/include/linux/alloc_tag.h
index a13104ece95e..16a9c15b9196 100644
--- a/include/linux/alloc_tag.h
+++ b/include/linux/alloc_tag.h
@@ -77,12 +77,7 @@ static inline void set_codetag_empty(union codetag_ref *ref)
 
 #ifdef CONFIG_MEM_ALLOC_PROFILING
 
-struct codetag_bytes {
-	struct codetag *ct;
-	s64 bytes;
-};
-
-size_t alloc_tag_top_users(struct codetag_bytes *tags, size_t count, bool can_sleep);
+void alloc_tag_show_top_users(void);
 
 static inline struct alloc_tag *ct_to_alloc_tag(struct codetag *ct)
 {
@@ -289,6 +284,7 @@ static inline void alloc_tag_sub(union codetag_ref *ref, size_t bytes, const voi
 #else /* CONFIG_MEM_ALLOC_PROFILING */
 
 #define DEFINE_ALLOC_TAG(_alloc_tag)
+static inline void alloc_tag_show_top_users(void) {}
 static inline bool mem_alloc_profiling_enabled(void) { return false; }
 static inline bool mem_alloc_profiling_permanently_disabled(void) { return true; }
 static inline void alloc_tag_add(union codetag_ref *ref, struct alloc_tag *tag,
diff --git a/mm/alloc_tag.c b/mm/alloc_tag.c
index 7c12053445fe..5483b7439cf9 100644
--- a/mm/alloc_tag.c
+++ b/mm/alloc_tag.c
@@ -6,6 +6,8 @@
 #include <linux/kallsyms.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
+#include <linux/panic.h>
+#include <linux/preempt.h>
 #include <linux/compat.h>
 #include <linux/page_ext.h>
 #include <linux/pgalloc_tag.h>
@@ -14,6 +16,7 @@
 #include <linux/seq_buf.h>
 #include <linux/seq_file.h>
 #include <linux/string_choices.h>
+#include <linux/string_helpers.h>
 #include <linux/vmalloc.h>
 #include <linux/kmemleak.h>
 #include <uapi/linux/alloc_tag.h>
@@ -610,27 +613,51 @@ void alloc_tag_trace_mem_free(const void *ptr, struct alloc_tag *tag,
 }
 EXPORT_SYMBOL(alloc_tag_trace_mem_free);
 
-size_t alloc_tag_top_users(struct codetag_bytes *tags, size_t count, bool can_sleep)
+/*
+ * Trylocking the module list never blocks, but unlocking it can: if a writer
+ * queued up after a successful trylock, up_read() has to take the rwsem's
+ * wait_lock to wake the writer.
+ */
+static bool alloc_tag_can_trylock_module_list(void)
+{
+	/*
+	 * Not safe from NMI (might have interrupted the lock holder).
+	 * Not safe during panic (the lock holder might have been stopped
+	 * on another CPU).
+	 */
+	if (in_nmi() || panic_in_progress())
+		return false;
+
+	/*
+	 * On PREEMPT_RT the unlock slow path uses raw_spin_lock_irq() and
+	 * raw_spin_unlock_irq() which would enable interrupts unconditionally.
+	 */
+	if (IS_ENABLED(CONFIG_PREEMPT_RT) && (in_hardirq() || irqs_disabled()))
+		return false;
+
+	return true;
+}
+
+struct codetag_bytes {
+	struct codetag *ct;
+	s64 bytes;
+	u64 calls;
+};
+
+static size_t alloc_tag_top_users(struct codetag_bytes *tags, size_t count)
 {
 	struct codetag_iterator iter;
 	struct codetag *ct;
 	struct codetag_bytes n;
 	unsigned int i, nr = 0;
 
-	if (IS_ERR_OR_NULL(alloc_tag_cttype))
-		return 0;
-
-	if (can_sleep)
-		codetag_lock_module_list(alloc_tag_cttype);
-	else if (!codetag_trylock_module_list(alloc_tag_cttype))
-		return 0;
-
 	iter = codetag_get_ct_iter(alloc_tag_cttype);
 	while ((ct = codetag_next_ct(&iter))) {
 		struct alloc_tag_counters counter = alloc_tag_read(ct_to_alloc_tag(ct));
 
 		n.ct	= ct;
 		n.bytes = counter.bytes;
+		n.calls = counter.calls;
 
 		for (i = 0; i < nr; i++)
 			if (n.bytes > tags[i].bytes)
@@ -646,11 +673,60 @@ size_t alloc_tag_top_users(struct codetag_bytes *tags, size_t count, bool can_sl
 		}
 	}
 
-	codetag_unlock_module_list(alloc_tag_cttype);
-
 	return nr;
 }
 
+void alloc_tag_show_top_users(void)
+{
+	/*
+	 * Prevents concurrent reports from interleaving. Use an atomic instead
+	 * of a lock to keep it valid in any context, including hardirq, NMI,
+	 * and on PREEMPT_RT.
+	 */
+	static atomic_t mem_alloc_profiling_busy;
+	struct codetag_bytes tags[10];
+	size_t i, nr;
+
+	if (IS_ERR_OR_NULL(alloc_tag_cttype))
+		return;
+
+	if (!alloc_tag_can_trylock_module_list())
+		return;
+
+	if (atomic_cmpxchg(&mem_alloc_profiling_busy, 0, 1))
+		return;
+
+	if (!codetag_trylock_module_list(alloc_tag_cttype))
+		goto out;
+
+	nr = alloc_tag_top_users(tags, ARRAY_SIZE(tags));
+	if (nr) {
+		pr_notice("Memory allocations (profiling is currently turned %s):\n",
+			  mem_alloc_profiling_enabled() ? "on" : "off");
+		for (i = 0; i < nr; i++) {
+			struct codetag *ct = tags[i].ct;
+			char bytes[10];
+
+			string_get_size(tags[i].bytes, 1, STRING_UNITS_2,
+					bytes, sizeof(bytes));
+
+			/* Same as alloc_tag_to_text() but w/o intermediate buffer */
+			if (ct->modname)
+				pr_notice("%12s %8llu %s:%u [%s] func:%s\n",
+					  bytes, tags[i].calls, ct->filename,
+					  ct->lineno, ct->modname, ct->function);
+			else
+				pr_notice("%12s %8llu %s:%u func:%s\n",
+					  bytes, tags[i].calls, ct->filename,
+					  ct->lineno, ct->function);
+		}
+	}
+
+	codetag_unlock_module_list(alloc_tag_cttype);
+out:
+	atomic_set_release(&mem_alloc_profiling_busy, 0);
+}
+
 void pgalloc_tag_split(struct folio *folio, int old_order, int new_order)
 {
 	int i;
diff --git a/mm/show_mem.c b/mm/show_mem.c
index b938cbcd774a..ae85ff955b41 100644
--- a/mm/show_mem.c
+++ b/mm/show_mem.c
@@ -5,6 +5,7 @@
  * Copyright (C) 2008 Johannes Weiner <hannes@saeurebad.de>
  */
 
+#include <linux/alloc_tag.h>
 #include <linux/blkdev.h>
 #include <linux/cma.h>
 #include <linux/cpuset.h>
@@ -432,37 +433,5 @@ void __show_mem(unsigned int filter, const nodemask_t *nodemask,
 #ifdef CONFIG_MEMORY_FAILURE
 	printk("%ld pages hwpoisoned\n", atomic_long_read(&num_poisoned_pages));
 #endif
-#ifdef CONFIG_MEM_ALLOC_PROFILING
-	static DEFINE_SPINLOCK(mem_alloc_profiling_spinlock);
-
-	if (spin_trylock(&mem_alloc_profiling_spinlock)) {
-		struct codetag_bytes tags[10];
-		size_t i, nr;
-
-		nr = alloc_tag_top_users(tags, ARRAY_SIZE(tags), false);
-		if (nr) {
-			pr_notice("Memory allocations (profiling is currently turned %s):\n",
-				mem_alloc_profiling_enabled() ? "on" : "off");
-			for (i = 0; i < nr; i++) {
-				struct codetag *ct = tags[i].ct;
-				struct alloc_tag *tag = ct_to_alloc_tag(ct);
-				struct alloc_tag_counters counter = alloc_tag_read(tag);
-				char bytes[10];
-
-				string_get_size(counter.bytes, 1, STRING_UNITS_2, bytes, sizeof(bytes));
-
-				/* Same as alloc_tag_to_text() but w/o intermediate buffer */
-				if (ct->modname)
-					pr_notice("%12s %8llu %s:%u [%s] func:%s\n",
-						  bytes, counter.calls, ct->filename,
-						  ct->lineno, ct->modname, ct->function);
-				else
-					pr_notice("%12s %8llu %s:%u func:%s\n",
-						  bytes, counter.calls, ct->filename,
-						  ct->lineno, ct->function);
-			}
-		}
-		spin_unlock(&mem_alloc_profiling_spinlock);
-	}
-#endif
+	alloc_tag_show_top_users();
 }
-- 
2.56.1.987.g2ec0ab4260-goog

