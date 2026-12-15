Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=207.226.244.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340179;
	b=i8Kks1CA7jun9XsAyqxQ8jMQGHV4HTiF/zc8dR05pKOFhSJrpPeMQuKqXBLfJYkf+alX
	 r08sQhn6mCyQte2+oEPHnKkQVtMYqRfaiWRvIlss51gs36eTFoTXQU4O+2bvAF1b1VWGv
	 F9G4vWEOApx3D1ZW3dy8lYKQMZMP4mVA3/TllLMmVhfWXiIzxGJNzE2Wo8rT+9I8HAWK5
	 1T+U8l5Qy/29DbJbPuaWiq/NLkW4QuAxN8ymkw7qqLCQLRC1pgqVeH3vDrfdcTzCUPJPK
	 TIJZhBPnN6cHSL/i3qONXS3M0Q5hfhoKzGwAg480pz+KUhatCpSx3Hz5d/WEg+D5Qtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340179;
	h=DMARC-Filter:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:From:
	 To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=cKfyTEqs8qVFU+q9AbjEUUEX2D8+lhxVMdxyfxTGhGE=;
	b=OPF822/2HQX/P/6/bCAOqHRj9XLaCP6ku1eAOIQbufMcpEjoTnBL8D3ZoqLsA4aR4joj
	 kF9SYDBMk0r88BW8py8coImgk2aOHVqOugTmjd7pFJAxRgB/wnoM0KwPKh+roGPrsIetM
	 TJ+QhsPm0sLmVLjIxQMz9a2C+LuS/b1aYrdspPpHOrhNt3VE3BbqLzymdpbzHI2lZn/ny
	 J0qVQPeYqshWU1/2udVRgTaAdJvO9JO7fS/S9R32gWGqX0FMxVw5cnyislTbv9cyCC4W/
	 C/iZlEvpO5P24yufcjppcWPHdzcA5nhT2nohWAuJfFeVo2DrfIrVlr9gqYNMjYaml3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=xiaomi.com;
	spf=pass smtp.mailfrom=xiaomi.com;
	arc=none smtp.remote-ip=207.226.244.123
Received: from outboundhk.mxmail.xiaomi.com (outboundhk.mxmail.xiaomi.com [207.226.244.123])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 344BD606A321;
	Tue, 15 Dec 2026 13:09:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 344BD606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=xiaomi.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaomi.com
X-CSE-ConnectionGUID: n+FubUSxTuuX/b2oSKJlqA==
X-CSE-MsgGUID: 41fc/bctQge4A+y3UFWExQ==
X-IronPort-AV: E=Sophos;i="6.29,103,1794844800"; 
   d="scan'208";a="199215118"
From: Hui Dong <donghui@xiaomi.com>
To: <linux-rt-devel@lists.linux.dev>, Matthew Wilcox <willy@infradead.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>
CC: <linux-mm@kvack.org>, Andrew Morton <akpm@linux-foundation.org>,
	<linux-kernel@vger.kernel.org>, <sashiko-bot@kernel.org>,
	<sashiko-reviews@lists.linux.dev>, <tianxiaobin@xiaomi.com>,
	<xiaoyaoli@xiaomi.com>, <ningzuobin@xiaomi.com>, <ningbo1@xiaomi.com>
Subject: [RFC PATCH v4 0/1] mm/filemap: wait for the xarray lock instead of spinning on a frozen folio on PREEMPT_RT
Date: Tue, 15 Dec 2026 21:09:26 +0800
Message-ID: <20261215130927.1586-1-donghui@xiaomi.com>
X-Mailer: git-send-email 2.53.0.windows.2
In-Reply-To: <sashiko-outbox-263293@kernel.org>
References: <20261210114352.2936-1-donghui@xiaomi.com> <sashiko-outbox-263293@kernel.org>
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

This is v4, a single patch.  A review of v3 raised three issues with the
locking approach; I verified each against the tree and they are real.
They all come from the v3 shape, which dropped the preemptible() wrapper
and made might_lock() unconditional: that assumes a lookup loop is never
reached from a non-preemptible context, and the in-tree BPF page cache
readers prove otherwise.  v4 fixes the three points and is posted below.
Here is what changed, why, and what I deliberately left alone.

1) Sleep / self-deadlock in atomic callers (High)

Confirmed.  Two in-tree paths reach filemap_get_entry() in atomic context.
bpf_dynptr_from_file() calls make_file_dynptr() with may_sleep=false, so the
later bpf_dynptr_read()/bpf_dynptr_data() of that dynptr runs in the same
non-sleepable context; build_id_parse_nofault() is called from the BPF
stackmap (bpf_get_stackid) in NMI/IRQ.  Both end up in freader_get_folio()
-> filemap_get_folio() -> filemap_get_entry().

Fixed by gating the wait on exactly the condition that makes sleeping legal:

	static inline void filemap_lock_xa_lock(struct xa_state *xas)
	{
		if (IS_ENABLED(CONFIG_PREEMPT_RT) && preemptible()) {
			xas_lock_irq(xas);
			xas_unlock_irq(xas);
		}
	}

An atomic caller therefore keeps retrying, exactly as it does without this
patch.  I did not make that retry bounded and return NULL on failure: a
frozen folio is either on its way out or about to be replaced by migration,
so returning NULL would turn a transient freeze into a spurious page cache
miss, and sleeping is not an option.  So the atomic case is intentionally
unchanged from the unpatched kernel; only callers that may sleep take the
wait path.

One point I left out of this patch: the tracepoint re-entry self-deadlock (a
probe on mm_filemap_delete_from_page_cache doing another page cache lookup on
the same mapping while xa_lock is held).  On PREEMPT_RT the rt_mutex does not
raise preempt_count, so preemptible() cannot see that the lock is already
held, and there is no cheap "am I holding this lock" test to branch on.  This
is already a self-livelock without this patch -- the probe spins on the same
frozen folio -- so it is not a regression.  My instinct is that it is the probe
author's to avoid rather than something to handle here, and for the same reason
the unconditional might_lock() of v3 could still report recursive locking
there.  But if you think it belongs in this patch, or know of a cheap way to
detect the re-entrancy, I would like to hear your view.

2) IRQ-state splat on non-RT (Medium)

Confirmed: __folio_end_writeback() takes the same xarray lock from bio
completion with interrupts off, so a might_lock() from process context marks
the class used with interrupts enabled and trips the inconsistent-lock-state
check.

Fixed by firing the annotation under exactly the same condition as the lock
above: CONFIG_PREEMPT_RT and preemptible().  On non-RT the lock is compiled
out entirely, so the lookup never takes it and there is no ordering to prove
-- an annotation there would assert a dependency the code never creates, and
as the review shows it would not be harmless either.

I did not take the lock_map_sync() suggestion.  lock_sync() is documented as
an annotation for synchronize_{s,}rcu()-like APIs, used to wait for one or
more existing critical sections; it says "I wait for those sections", not "I
may acquire this lock".  might_lock() (acquire+release) is the right
annotation for the latter, and gating it to when the acquisition actually
happens solves the IRQ-state problem without lying to lockdep about what the
code does.  For comparison, mnt_get_write_access() does use an unconditional
might_lock() on mount_lock, and it does not splat -- because mount_lock is
never taken in IRQ context.  Our xarray lock is.

3) might_lock() per entry inside rcu_read_lock() (Low)

Confirmed and fixed: the annotation moved out of find_get_entry() to its five
callers (find_get_entries(), find_lock_entries(), filemap_get_folios_tag(),
filemap_get_folios_dirty(), mapping_seek_hole_data()), once each and ahead of
rcu_read_lock(), which is also where the other three lookup loops put theirs.

Both helpers fire only where the lock is actually taken -- an atomic caller
never sleeps, and a non-RT build takes no lock and claims none.

v4 in short: two helpers, filemap_lock_xa_lock() for the wait and
filemap_lock_annotate_xa_lock() for the lockdep annotation, both gated on
CONFIG_PREEMPT_RT and preemptible(); four call sites of the wait on the
folio_try_get() failure path; eight call sites of the annotation (three loops
directly plus the five find_get_entry() callers).  Tested with a
deterministic in-kernel reproducer: all four loops take the wait path with no
reader spinning, longest wait 100 us; a 7.4 hour run under continuous reclaim
with no stall and no warning; and a PROVE_LOCKING kernel that took the wait
path several hundred thousand times with no lock-order report.

Hui Dong (1):
  mm/filemap: wait for the xarray lock instead of spinning on a frozen
    folio on PREEMPT_RT

 mm/filemap.c | 64 ++++++++++++++++++++++++++++++++++++++++++++++++----
 1 file changed, 60 insertions(+), 4 deletions(-)

base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
-- 
2.25.1
