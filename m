Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=118.143.206.90
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340179;
	b=lUOlaXyugTNLgAQJB2bMfETu6lq/zOBDPlylKoaYblXidJn1vY7cQJoLpEHPAsgxrjtD
	 mtg/0VmE6QbcVxJiEIRs5IwsQ29T4Ww4R2znuPKPdGqh2Ie8ySOgm91LNq7wxjSWnPR8h
	 pL1ha2wrSOkBgTz4C0035R7DRL4yHPUhuEXHFR2cTlmxaT5Q8/Y9ydBynYJK/G3/P8WfZ
	 Fh1Zp9Q8kLI4712VJmwhzXjALHZ/YM7YxETTY4ApTEKWrvRaVxWgdGkE4gTuyhTfHacib
	 SPgGdWHC7SR2pWBmsF3POKGTULo0ALhxVKYiq0DaHNMqJfVXu+RK2bkVTq1RQbIwIAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340179;
	h=DMARC-Filter:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:From:
	 To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=3IucjyJPxDW8fIK4mIm9/GuOfmwFfaGhPRfCfMs3Kgc=;
	b=Uuzz3pN6lkL+/cESvQXUs8Byo4GtcWQrCh9IIiaU2zhNi3la1smsJxloq8XPAv1foVxX
	 /1e0F8bZ2jSWkfTOrDz1W4Zlll7TXdkdACpoDEy1iyOMvkQ2Wq+V3KdHyo+npS3bMHIyz
	 novtsF9CTI2cEhfjxFjCPvWo+2/Ex0ykM+lrJtp5Se4b21iwTEKezLKkK4gSGeSLH5XKa
	 iQvWo25PJmXjLmj9GPrF/gsugLDy1ZMT0kWoApPDkuH1ysQdauwW2w2OMRgGUmHSnyZW4
	 JGziBNVZRM9lj7QUdhqXyvN3xqGshBWE+EwE58pV/4OMSW6aagDETu7ZksEUoClqcXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=xiaomi.com;
	spf=pass smtp.mailfrom=xiaomi.com;
	arc=none smtp.remote-ip=118.143.206.90
Received: from outboundhk.mxmail.xiaomi.com (outboundhk.mxmail.xiaomi.com [118.143.206.90])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CB2CD606A324;
	Tue, 15 Dec 2026 13:09:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB2CD606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=xiaomi.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaomi.com
X-CSE-ConnectionGUID: Z8I9BJ51RlGQfXSt5Sj5oA==
X-CSE-MsgGUID: wBv8PbXtTZyCfqCS8TTqPQ==
X-IronPort-AV: E=Sophos;i="6.29,103,1794844800"; 
   d="scan'208";a="172953695"
From: Hui Dong <donghui@xiaomi.com>
To: <linux-rt-devel@lists.linux.dev>, Matthew Wilcox <willy@infradead.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>
CC: <linux-mm@kvack.org>, Andrew Morton <akpm@linux-foundation.org>,
	<linux-kernel@vger.kernel.org>, <sashiko-bot@kernel.org>,
	<sashiko-reviews@lists.linux.dev>, <tianxiaobin@xiaomi.com>,
	<xiaoyaoli@xiaomi.com>, <ningzuobin@xiaomi.com>, <ningbo1@xiaomi.com>
Subject: [RFC PATCH v4 1/1] mm/filemap: wait for the xarray lock instead of spinning on a frozen folio on PREEMPT_RT
Date: Tue, 15 Dec 2026 21:09:27 +0800
Message-ID: <20261215130927.1586-2-donghui@xiaomi.com>
X-Mailer: git-send-email 2.53.0.windows.2
In-Reply-To: <20261215130927.1586-1-donghui@xiaomi.com>
References: <20261210114352.2936-1-donghui@xiaomi.com> <sashiko-outbox-263293@kernel.org>
 <20261215130927.1586-1-donghui@xiaomi.com>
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
Content-Type: text/plain
X-ClientProxiedBy: bj-mbx09.mioffice.cn (10.237.8.129) To YZ-MBX13.mioffice.cn
 (10.237.88.133)

Reclaim and migration freeze a folio's refcount while it is still in
i_pages, under the xarray lock, until it is deleted or replaced.  Without
PREEMPT_RT that window runs with interrupts disabled, so the lockless
lookups that fail folio_try_get() on the frozen folio retry only a few
times.

On PREEMPT_RT, xa_lock_irq() is an rt_mutex that disables neither
interrupts nor preemption, so the window is preemptible.  A SCHED_FIFO
reader can preempt the SCHED_NORMAL holder (reclaim, kswapd) mid-window and
retry on the frozen folio: it never sleeps, so it never joins the rt_mutex
wait list and priority inheritance cannot see it.  A SCHED_FIFO task on
another CPU blocking on the same xarray lock boosts the holder to the
waiter's FIFO priority; the holder and the spinning reader are then
equal-priority FIFO tasks on the same CPU, and SCHED_FIFO does not
round-robin equal priorities, so the holder never runs again.  The reader
also keeps its RCU read side open, which stalls grace periods.

Make a failed folio_try_get() sync with the xarray lock before retrying: the
reader blocks on the rt_mutex, priority inheritance boosts the holder, and
the retry sees the final state of the slot.  This is the same fallback
mnt_get_write_access() uses for mount_lock.  The lock is taken only on
PREEMPT_RT and only in a preemptible context: an atomic caller such as the
non-sleepable page-cache readers behind bpf_dynptr_from_file() and
build_id_parse_nofault() must not sleep on the rt_mutex, so it keeps
retrying, exactly as it does without this patch.

These four loops are the only ones in mm/filemap.c that go back to the same
index after a failed folio_try_get(): filemap_get_entry(), find_get_entry(),
filemap_get_folios_contig() and filemap_get_read_batch().
next_uptodate_folio() steps to the next entry instead, so it needs no
change, and ksm_get_folio() has no mapping to wait on.

Each loop also tells lockdep up front with filemap_lock_annotate_xa_lock()
that it may take the xarray lock.  The annotation fires under exactly the
same condition as the lock above, CONFIG_PREEMPT_RT and preemptible(), and
that gating matters twice over.  On a non-RT kernel the lock is compiled out,
so the lookup never takes it and there is no ordering to prove: an
annotation there would assert a dependency the code never creates.  And it
would not be harmless either, because might_lock() marks the class as used
with interrupts enabled while the same xarray lock is taken from bio
completion in __folio_end_writeback() with interrupts off, which is exactly
the inconsistent lock state lockdep reports.  find_get_entry() is annotated
by its callers, ahead of rcu_read_lock(), so gang lookups do not re-run the
annotation for every entry.

Tested with a deterministic in-kernel reproducer that forces the race: a
SCHED_FIFO reader is woken inside the freeze -> removal window and looks up
the frozen folio through each of the four loops, while a second SCHED_FIFO
task blocks on the xarray lock and boosts the holder.  Without the patch the
reader spins forever in every loop; with it, every window hit took the wait
path (87k-396k hits per loop), the longest wait was 100 us, and no reader
spun.  A 7.4 hour run under continuous reclaim completed with no stall and
no warning, and a PROVE_LOCKING kernel that took the wait path several
hundred thousand times reported no lock-order problem.

Signed-off-by: Hui Dong <donghui@xiaomi.com>
---
 mm/filemap.c | 64 ++++++++++++++++++++++++++++++++++++++++++++++++----
 1 file changed, 60 insertions(+), 4 deletions(-)

diff --git a/mm/filemap.c b/mm/filemap.c
index 5895c9a7b..7d31857b6 100644
--- a/mm/filemap.c
+++ b/mm/filemap.c
@@ -1913,6 +1913,46 @@ EXPORT_SYMBOL(page_cache_prev_miss);
  * folio_put().
  */
 
+/*
+ * PREEMPT_RT: whoever freezes a page cache folio (step A above) holds the
+ * xarray lock until the folio is deleted or replaced and unfrozen.  Without
+ * PREEMPT_RT that lock disables interrupts, so the lookup loops below that
+ * retry on a frozen folio end quickly.  With PREEMPT_RT the holder can be
+ * preempted by the very task that then retries here, and a retry loop that
+ * never sleeps is invisible to priority inheritance: the holder may never
+ * run again.
+ *
+ * So on PREEMPT_RT, when folio_try_get() fails in a preemptible context,
+ * lock the xarray once before retrying: the reader blocks on the rt_mutex,
+ * priority inheritance boosts the holder, and the retry sees the final
+ * state of the slot.  An atomic caller (for example a non-sleepable BPF
+ * program reading the page cache) must not sleep on the rt_mutex, so it
+ * keeps retrying, exactly as it does without this patch.  The lock is rare,
+ * so the loops tell lockdep up front
+ * with filemap_lock_annotate_xa_lock().
+ */
+static inline void filemap_lock_xa_lock(struct xa_state *xas)
+{
+	if (IS_ENABLED(CONFIG_PREEMPT_RT) && preemptible()) {
+		xas_lock_irq(xas);
+		xas_unlock_irq(xas);
+	}
+}
+
+/*
+ * Tell lockdep up front that a lookup loop below may acquire the xarray
+ * lock on PREEMPT_RT.  Annotate only there and in a preemptible context:
+ * on !PREEMPT_RT the helper above is compiled out, and the xarray lock is
+ * taken with interrupts disabled there, so an unconditional might_lock()
+ * from a process context would trip the IRQ-state usage check.
+ */
+static inline void filemap_lock_annotate_xa_lock(struct xa_state *xas)
+{
+	if (IS_ENABLED(CONFIG_PROVE_LOCKING) &&
+	    IS_ENABLED(CONFIG_PREEMPT_RT) && preemptible())
+		might_lock(&xas->xa->xa_lock);
+}
+
 /*
  * filemap_get_entry - Get a page cache entry.
  * @mapping: the address_space to search
@@ -1930,6 +1970,7 @@ void *filemap_get_entry(struct address_space *mapping, pgoff_t index)
 	XA_STATE(xas, &mapping->i_pages, index);
 	struct folio *folio;
 
+	filemap_lock_annotate_xa_lock(&xas);
 	rcu_read_lock();
 repeat:
 	xas_reset(&xas);
@@ -1943,8 +1984,10 @@ void *filemap_get_entry(struct address_space *mapping, pgoff_t index)
 	if (!folio || xa_is_value(folio))
 		goto out;
 
-	if (!folio_try_get(folio))
+	if (!folio_try_get(folio)) {
+		filemap_lock_xa_lock(&xas);
 		goto repeat;
+	}
 
 	if (unlikely(folio != xas_reload(&xas))) {
 		folio_put(folio);
@@ -2125,8 +2168,10 @@ static inline struct folio *find_get_entry(struct xa_state *xas, pgoff_t max,
 	if (!folio || xa_is_value(folio))
 		return folio;
 
-	if (!folio_try_get(folio))
+	if (!folio_try_get(folio)) {
+		filemap_lock_xa_lock(xas);
 		goto reset;
+	}
 
 	if (unlikely(folio != xas_reload(xas))) {
 		folio_put(folio);
@@ -2165,6 +2210,7 @@ unsigned find_get_entries(struct address_space *mapping, pgoff_t *start,
 	XA_STATE(xas, &mapping->i_pages, *start);
 	struct folio *folio;
 
+	filemap_lock_annotate_xa_lock(&xas);
 	rcu_read_lock();
 	while ((folio = find_get_entry(&xas, end, XA_PRESENT)) != NULL) {
 		indices[fbatch->nr] = xas.xa_index;
@@ -2214,6 +2260,7 @@ unsigned find_lock_entries(struct address_space *mapping, pgoff_t *start,
 	XA_STATE(xas, &mapping->i_pages, *start);
 	struct folio *folio;
 
+	filemap_lock_annotate_xa_lock(&xas);
 	rcu_read_lock();
 	while ((folio = find_get_entry(&xas, end, XA_PRESENT))) {
 		unsigned long base;
@@ -2308,6 +2355,7 @@ unsigned filemap_get_folios_contig(struct address_space *mapping,
 	if (*start > end)
 		return 0;
 
+	filemap_lock_annotate_xa_lock(&xas);
 	rcu_read_lock();
 	for (folio = xas_load(&xas); folio; folio = xas_next(&xas)) {
 		if (xas_retry(&xas, folio))
@@ -2323,8 +2371,10 @@ unsigned filemap_get_folios_contig(struct address_space *mapping,
 		if (xa_is_sibling(folio))
 			break;
 
-		if (!folio_try_get(folio))
+		if (!folio_try_get(folio)) {
+			filemap_lock_xa_lock(&xas);
 			goto retry;
+		}
 
 		if (unlikely(folio != xas_reload(&xas)))
 			goto put_folio;
@@ -2378,6 +2428,7 @@ unsigned filemap_get_folios_tag(struct address_space *mapping, pgoff_t *start,
 	XA_STATE(xas, &mapping->i_pages, *start);
 	struct folio *folio;
 
+	filemap_lock_annotate_xa_lock(&xas);
 	rcu_read_lock();
 	while ((folio = find_get_entry(&xas, end, tag)) != NULL) {
 		/*
@@ -2432,6 +2483,7 @@ unsigned filemap_get_folios_dirty(struct address_space *mapping, pgoff_t *start,
 	XA_STATE(xas, &mapping->i_pages, *start);
 	struct folio *folio;
 
+	filemap_lock_annotate_xa_lock(&xas);
 	rcu_read_lock();
 	while ((folio = find_get_entry(&xas, end, XA_PRESENT)) != NULL) {
 		if (xa_is_value(folio))
@@ -2504,6 +2556,7 @@ static void filemap_get_read_batch(struct address_space *mapping,
 	if (index > max)
 		return;
 
+	filemap_lock_annotate_xa_lock(&xas);
 	rcu_read_lock();
 	for (folio = xas_load(&xas); folio; folio = xas_next(&xas)) {
 		if (xas_retry(&xas, folio))
@@ -2512,8 +2565,10 @@ static void filemap_get_read_batch(struct address_space *mapping,
 			break;
 		if (xa_is_sibling(folio))
 			break;
-		if (!folio_try_get(folio))
+		if (!folio_try_get(folio)) {
+			filemap_lock_xa_lock(&xas);
 			goto retry;
+		}
 
 		if (unlikely(folio != xas_reload(&xas)))
 			goto put_folio;
@@ -3266,6 +3321,7 @@ loff_t mapping_seek_hole_data(struct address_space *mapping, loff_t start,
 	if (end <= start)
 		return -ENXIO;
 
+	filemap_lock_annotate_xa_lock(&xas);
 	rcu_read_lock();
 	while ((folio = find_get_entry(&xas, max, XA_PRESENT))) {
 		loff_t pos = (u64)xas.xa_index << PAGE_SHIFT;
-- 
2.25.1

