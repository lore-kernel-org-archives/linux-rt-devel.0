Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797395093;
	b=S5KloGN0/10V9L+dNYF+nkC7/50zirpcRYurCUFXIFY8C7Pj87KoaQfERIyzx28qb5w6
	 KR11/+0pOseLggBoDv/gJ5+M5qMqwLI45XG/3HTWUtHp/3xKizAtZhlsaxxzLLCbweyIE
	 3xHTwuFDvKyVaYcBAD8oyF+NBgjUBPThK3032YdIOFStZv9gokEKsLoLTUjYh2Z380GEV
	 Vf5CtWUI4yqxp2dhZlcB/gx4+4p4DVSHzeDPs9a7H1lE6BK1ygpsQI1oVXlR4Xs56t5Zu
	 dpvr0/r5352VfuMVriEo8JlT/csbZM0qLRhfmOJMFZov0ZRZoG9BbFBLqk2J3lyAflA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797395093;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tFHrA4mEKGi9nR4EL5rol/XzRZXikxb7nOZmIxzuOig=;
	b=cM+x7K4GVfRdEQY6atCyWGBsRDgH62z9hCDQf6qwkpjOosXeO56n+A5cVJAiNWg3LDfr
	 nNHS5jF8NpBWKXqxZX8PM+ZQ7X6laBEsg9QQEFz0gSWoDd0WQg0qEvWgXMMR6i3atUqQb
	 NCKAbUyLEBZG4tI1WUCSfqYSknCILfXOGl2T3A50GoP1oeoMO4Cy3VYPc5B/HwK3Kz8df
	 n8X+fWCifhruu57rnKChezAllOEnexqVq7f7GoZxdB8k2arlNoSj2XhfaGweRw1ZMm8YP
	 XqfzXz0gZotV0go6ZjEKg7JFOI4w166uMLKOiZOjToQ0IXX7jWiWNx5+PvmXO/MlEig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RIyepXvv;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41BE4606A33B
	for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 04:24:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41BE4606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RIyepXvv
Received: by mail-pj2-f8.google.com with SMTP id d9443c01a7336-2f47db694b9so6117275ad.0
        for <linux-rt-devel@lists.linux.dev>; Tue, 15 Dec 2026 20:24:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797395092; x=1797999892; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tFHrA4mEKGi9nR4EL5rol/XzRZXikxb7nOZmIxzuOig=;
        b=RIyepXvv/YV25fhwatyojuxj4D1QwiS+R6c4yO/Rzkmpir6Kj+gVedfl2vBkBpvjN6
         NZ+qDDQn/+eMCuRVOyevpmOWMW1pyO5eadFVseVZEZoS4I3E09Vg+XEow2qLAeN6fpoo
         WP6QFikCbj619sG2/wu6L7TxegWMKglydWOFUl4FI+8lSqM1d+CaMcZbpUbE91mmpwfJ
         sARikv1nNApmwln4GlEOXg8BF57IT6MuX/YGnR4Li4DVeADtP7GyDdqoksQc//qcWKSV
         awZwi3uKJMrjFGCWeZ5RbCgeWz16Kf1iH1xnU9leigSzbm+sE3qgMs3rH4/D6EMMAanq
         dkQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797395092; x=1797999892;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tFHrA4mEKGi9nR4EL5rol/XzRZXikxb7nOZmIxzuOig=;
        b=ho5AgA34r9eempQFHUhnfo+i5t05i3f5F1Bupi0tXB+Cg4Y1FUsLD8iPntnESRluP5
         5Z+PYNxCsFU/DCDDwswK3vkDATiCH5jtBBfQfqMQpZQUpM/LrkjjcaT+U0Uw0UCdbLSW
         sP7iN9cOn3BIeKYHeh6vEKeZAZOdqBGoQ3vjz3zOivPIBSssJh8De7vgqYP7dTcLKZTT
         pgD7+gAcc/6MG+X9c+aIftAdg0jwXDFtrVrkmYGrVNAfyrifyuGoFRsDXy9Aob34W0Ep
         y0WSKhSLWyZaV9ebZt5vacJFav5UTlWgWzu4RgRA1W524ynMMfhcA+LlOOS9SVd+Lvj+
         v/QQ==
X-Forwarded-Encrypted: i=1; AL+hErFeF1mq8Whv5QEqcQBQeuto3oNcjz4a6a9j8M1exoLCSYFn5gISR1w9yIrmyjUypmG5uMNxb34BLXy91dAiXg==@lists.linux.dev
X-Gm-Message-State: AB4q+uEpdCHTmU6S5+96wWKUVQ4v5affP6XEc/tMfZNVcfO/QiRnzxdN
	7kMexHrJX4BPsXq6ci7WgKMgWUaxS0b1lXqHSfQDOASSUq2/JME0Putu
X-Gm-Gg: AZFdTZeen6RV5+tEVXe76Va0mQLEW3OXCWe/GagerwE+zdHuu2YHhdxLyf/bWaGZsDB
	ZAodP5o7731AcoVpKu+zuAeWzrPCRrrSMrx13tEHsNt9SUNSOifDdgfaiT8KosjHfNv1uyCVyjc
	ipQwRZMZoXgkzI0RwuFddS8G/B4XB95jRZKmCngY3R+KqsS4jkBBUsDfb23HLWU1waKxCOXKw2P
	AFNuz/WiJNpsx03hzSDo8bqYcvvc6R5iTk8F8UmpkwNIaCzxYaNfq5ycyIy4S4uq/Ragw8rCVAU
	+IwitycVWHprKdpdlQ86c5r8LqQ88GByV0mV7JosIs+jb4bCEGkNHiv9Zy2LtYkz/tp4IGFIC9Y
	Ts18NhcmjVU+z+5tI78SpoZAo0i51querhXSOjfQTTruEajoBLUKhob80tgPcS5rb/aPBxATLbj
	g4bbXaUF9v8eEDrWipdrpBXvrYr8IC+nFPdLz2qDeh1hxmJGjdreh8V3LfosMEVVpahABL1vrDZ
	bBpEb6Z+5TiLVlbXiWEqNP49o+jfG0Pr8X7BepvKEKw47h0CeA9VeqnpeunwQgqngHXj6bRdTxt
	B4hzhrH4dU9VtpI/JPHsb5QIbgt9Pam+0GDUFb/5S6mb9WgFbCmpjhP1dO5jHf8=
X-Received: by 2002:a05:6a00:421b:b0:8e9:395e:9348 with SMTP id d2e1a72fcca58-8f08a4366a5mr857011b3a.1.1797395091490;
        Tue, 15 Dec 2026 20:24:51 -0800 (PST)
Received: from intel.company.local ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7ab74110sm3581472b3a.57.2026.12.15.20.24.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 20:24:50 -0800 (PST)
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
Subject: [PATCH v3 2/3] mm/migrate: skip mlocked folios during compaction migration
Date: Wed, 16 Dec 2026 12:24:29 +0800
Message-ID: <20261216042430.3383748-1-chenwandun1@gmail.com>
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

With compact_unevictable_allowed=0, compaction can still select folios
mapped into VMAs marked with VMA_LOCKED_BIT and install migration entry.
Installing migration entries into such VMAs stalls later accesses on RT
kernels [1].

Cases of compaction selecting PG_mlocked folios:
1. The mlock LRU batch sets PG_unevictable after PG_mlocked. Isolation,
   which checks only PG_unevictable, can select a folio in that window.
   Even if isolation checks both flags, mlock can set PG_mlocked after
   the check [2].

2. Partial munlock() can leave PG_mlocked clear on a large folio while
   other PTEs still map it in locked VMAs.

Check PG_mlocked at isolation, migration setup and before splitting, and
check VMA_LOCKED_MASK under the page table lock before installing migration
entries during compaction.

Link: https://lore.kernel.org/lkml/c372e68f-2bfc-45b6-a431-01bf55717247@gmail.com/ [2]
Reported-by: Alexander Krabler <Alexander.Krabler@kuka.com>
Closes: https://lore.kernel.org/all/DU0PR01MB10385345F7153F334100981888259A@DU0PR01MB10385.eurprd01.prod.exchangelabs.com/ [1]
Signed-off-by: Wandun Chen <chenwandun@lixiang.com>
---
 mm/compaction.c | 11 +++++++++--
 mm/internal.h   | 17 +++++++++++++++++
 mm/migrate.c    | 14 ++++++++++++--
 mm/rmap.c       |  7 +++++++
 4 files changed, 45 insertions(+), 4 deletions(-)

diff --git a/mm/compaction.c b/mm/compaction.c
index 883d1102057a..1c307adf735a 100644
--- a/mm/compaction.c
+++ b/mm/compaction.c
@@ -1116,7 +1116,8 @@ isolate_migratepages_block(struct compact_control *cc, unsigned long low_pfn,
 		is_unevictable = folio_test_unevictable(folio);
 
 		/* Compaction might skip unevictable pages but CMA takes them */
-		if (!(mode & ISOLATE_UNEVICTABLE) && is_unevictable)
+		if (!(mode & ISOLATE_UNEVICTABLE) &&
+		    (is_unevictable || folio_test_mlocked(folio)))
 			goto isolate_fail_put;
 
 		/*
@@ -1928,6 +1929,12 @@ typedef enum {
  * compactable pages.
  */
 static int sysctl_compact_unevictable_allowed __read_mostly = CONFIG_COMPACT_UNEVICTABLE_DEFAULT;
+
+bool compaction_allow_unevictable(void)
+{
+	return READ_ONCE(sysctl_compact_unevictable_allowed);
+}
+
 /*
  * Tunable for proactive compaction. It determines how
  * aggressively the kernel should compact memory in the
@@ -2095,7 +2102,7 @@ static isolate_migrate_t isolate_migratepages(struct compact_control *cc)
 	unsigned long low_pfn;
 	struct page *page;
 	const isolate_mode_t isolate_mode =
-		(sysctl_compact_unevictable_allowed ? ISOLATE_UNEVICTABLE : 0) |
+		(compaction_allow_unevictable() ? ISOLATE_UNEVICTABLE : 0) |
 		(cc->mode != MIGRATE_SYNC ? ISOLATE_ASYNC_MIGRATE : 0);
 	bool fast_find_block;
 
diff --git a/mm/internal.h b/mm/internal.h
index 3cb66ab63bbc..1fcdf119d2bf 100644
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -948,6 +948,23 @@ static inline void compaction_context_exit(struct compaction_context *ctx)
 	else if (ctx->capture)
 		WRITE_ONCE(cur_ctx->capture, NULL);
 }
+
+bool compaction_allow_unevictable(void);
+
+static inline bool should_skip_mlocked(void)
+{
+	return current->compaction_context && !compaction_allow_unevictable();
+}
+#else
+static inline bool compaction_allow_unevictable(void)
+{
+	return true;
+}
+
+static inline bool should_skip_mlocked(void)
+{
+	return false;
+}
 #endif
 
 struct cma;
diff --git a/mm/migrate.c b/mm/migrate.c
index 05372c7ced35..83084d75e529 100644
--- a/mm/migrate.c
+++ b/mm/migrate.c
@@ -1307,8 +1307,14 @@ static int migrate_folio_unmap(struct folio *src, struct folio *dst,
 	if (!migrate_try_lock_folio(src, mode))
 		goto out;
 	locked = true;
-	if (folio_test_mlocked(src))
+	if (folio_test_mlocked(src)) {
+		if (should_skip_mlocked()) {
+			rc = -EBUSY;
+			goto out;
+		}
+
 		old_folio_state |= FOLIO_WAS_MLOCKED;
+	}
 
 	if (folio_test_writeback(src)) {
 		/*
@@ -1643,7 +1649,11 @@ static inline int try_split_folio(struct folio *folio, struct list_head *split_f
 
 	if (!migrate_try_lock_folio(folio, mode))
 		return -EAGAIN;
-	rc = split_folio_to_list(folio, split_folios);
+
+	if (folio_test_mlocked(folio) && should_skip_mlocked())
+		rc = -EBUSY;
+	else
+		rc = split_folio_to_list(folio, split_folios);
 	folio_unlock(folio);
 	if (!rc)
 		list_move_tail(&folio->lru, split_folios);
diff --git a/mm/rmap.c b/mm/rmap.c
index df260924a075..a1161acfea34 100644
--- a/mm/rmap.c
+++ b/mm/rmap.c
@@ -2489,6 +2489,7 @@ static bool try_to_migrate_one(struct folio *folio, struct vm_area_struct *vma,
 {
 	struct mm_struct *mm = vma->vm_mm;
 	DEFINE_FOLIO_VMA_WALK(pvmw, folio, vma, address, 0);
+	const bool skip_mlocked = should_skip_mlocked();
 	bool anon_exclusive, writable, ret = true;
 	pte_t pteval;
 	struct page *subpage;
@@ -2531,6 +2532,12 @@ static bool try_to_migrate_one(struct folio *folio, struct vm_area_struct *vma,
 	mmu_notifier_invalidate_range_start(&range);
 
 	while (page_vma_mapped_walk(&pvmw)) {
+		if (skip_mlocked && vma_test_any_mask(vma, VMA_LOCKED_MASK)) {
+			ret = false;
+			page_vma_mapped_walk_done(&pvmw);
+			break;
+		}
+
 		/* PMD-mapped THP migration entry */
 		if (!pvmw.pte) {
 			__maybe_unused unsigned long pfn;
-- 
2.43.0

