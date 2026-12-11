Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989452;
	b=Gj9SK92pRZiFXx7rpPivyo6T5Jqyr/6GtK/cEvb66mSyvo6Q3p6uDiiE5a3O+iOTZ1Ux
	 r+ZTJ7P4gEEOZabQFe+cC9XYDeJXNgQcU5gyu3ZjiTVZ1LdgIzt+GzTSgL9OAVb63KHbi
	 rA/ldjYZT3VEc7q6uSw5qwwCKESqnEjYz8b96wMW1Rc67AWZC7KWR9pRU10nKJN6vNV69
	 9zbkVn7dLXLPAztHyr4k1nEeJRMnWxh7ExXCVOwXhie2XkS4/sRHEXzb9aJkpKa7ISywH
	 s9JLFMFY/ehdEGeDH3itXtU4k4ORxaOs8gWdh+lGTnpLumtEAC6r6zsHmkbGFU+Mhrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989452;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=py8+T4RrDppjKOU24Ab4tYfLLKNfLr4jDqqyrPDrIZI=;
	b=hhfyEbXmrNmV4ogWblezL6BGD6e9tQZhQTG+CHSukqyckGREQ2DprxLIEn061gg0C3xc
	 x2j3fHieVF5OHw9L5JoiWXWg9XW5gEygQcBQTS9l/D4UClZpabSSjrP7b4q1SdqI27M5W
	 9unXBbhiA00s3w8Hb27Y1H2GhTrVueubk6To9ilQHxldq9hNJH7bf1BscIxJNCrdNFl2q
	 uN+NmKAuslQhDqd74kEzlQRorJ/S5xss/WJTlrwL/E4bp458acR4ieEZU+uovDLpHKY4p
	 UyrFRyMx3YurbmeXPgi5brrJYpU3Nk6EgETizB0+c06oM2HaBcdfFNglKugHfiQWz/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XZ9huxtO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 085F4606A31A;
	Fri, 11 Dec 2026 11:44:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XZ9huxtO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70B591F0092B;
	Fri, 11 Dec 2026 11:44:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796989451;
	bh=py8+T4RrDppjKOU24Ab4tYfLLKNfLr4jDqqyrPDrIZI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XZ9huxtOVn2KheC6n19PwbQttoRj0PlQrEVA+u4EonWGhPBEcZHR16P05DKmU6CUA
	 uIf2Od462dlmkOlzkUtRo1PnqKKE8QxRAknOTRKo29nzjG/pfdBuCwtjNLJtBLxSuy
	 SQc+fgmhk524warlRmOKjukRMs75/XGpnkjjQ4qKpQ3MNOk+tULH34FaY22kZizdHe
	 epW/kGv36scnWuv2/ra0xTMbwPB65pB8hXII9ZrATMwxTq97inMctOY1VQ7i/lOBOJ
	 fqqcbVfGayyGPpt0tubiE3iT9u3GTub1+MoxogD+mKRMMCPRf1sIUSfchBBtuQifQb
	 hzo9BMTbEQIbg==
Message-ID: <sashiko-outbox-263293@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v3] mm/filemap: wait for the xarray lock instead of
 spinning on a frozen folio on PREEMPT_RT
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hui Dong" <donghui@xiaomi.com>, "Matthew Wilcox" <willy@infradead.org>, "Sebastian
 Andrzej Siewior" <bigeasy@linutronix.de>, linux-rt-devel@lists.linux.dev
Cc: linux-mm@kvack.org, "Andrew Morton" <akpm@linux-foundation.org>, tianxiaobin@xiaomi.com, xiaoyaoli@xiaomi.com, ningzuobin@xiaomi.com, ningbo1@xiaomi.com, linux-kernel@vger.kernel.org
In-Reply-To: <20261210114352.2936-1-donghui@xiaomi.com>
References: <20261208101743.Wu0lGvK9@linutronix.de>
 <20261210114352.2936-1-donghui@xiaomi.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 11:44:11 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] mm: filemap_get_entry() can sleep or deadlock in atomic BPF
  callers
- [Medium] mm: filemap might_lock() triggers lockdep IRQ-state splat on
  non-RT
- [Low] mm: find_get_entry() calls might_lock() per entry inside
  rcu_read_lock()
--

commit 4cf36aaf2425509c76dba7a425cf41fb6c097e46
Author: Hui Dong <donghui@xiaomi.com>

mm/filemap: wait for the xarray lock instead of spinning on a frozen folio =
on PREEMPT_RT

This commit adds a helper that acquires and releases the mapping's xarray
lock on PREEMPT_RT when folio_try_get() fails in page cache lookup loops,
and annotates the four lookup paths with might_lock(&xas.xa->xa_lock).

> diff --git a/mm/filemap.c b/mm/filemap.c
> index 5895c9a7bd4ca..9d15f8dec257f 100644
> --- a/mm/filemap.c
> +++ b/mm/filemap.c
> @@ -1913,6 +1913,28 @@ EXPORT_SYMBOL(page_cache_prev_miss);

[ ... ]

> +static inline void filemap_lock_xa_lock(struct xa_state *xas)
> +{
> +	if (IS_ENABLED(CONFIG_PREEMPT_RT)) {
> +		xas_lock_irq(xas);
> +		xas_unlock_irq(xas);
> +	}
> +}

[Severity: High]
Can filemap_get_entry() sleep in atomic context or self-deadlock when called
from in-tree non-sleepable BPF paths?

In-tree BPF programs can reach filemap_get_entry() from NMI, hardirq,
preempt-disabled, raw_spinlock, or xa_lock-held contexts through
freader_get_folio() -> filemap_get_folio() (used by non-sleepable
bpf_dynptr_from_file() readers and BPF stackmap build_id_parse_nofault()).
On PREEMPT_RT, hitting a frozen folio from a preempt-disabled or
raw_spinlock context will try to sleep on the rt_mutex-backed
xas_lock_irq(), and a probe firing while mapping->i_pages.xa_lock is
already held will self-deadlock:

__remove_mapping()
  xa_lock_irq(&mapping->i_pages)
  folio_ref_freeze(folio, ...)
  __filemap_remove_folio()
    trace_mm_filemap_delete_from_page_cache(folio)
      <BPF tracepoint>
        bpf_file_fetch_bytes() -> ... -> filemap_get_entry()
          folio_try_get(folio)          /* fails: folio is frozen */
          filemap_lock_xa_lock(&xas)
            xas_lock_irq(&xas)          <-- self-deadlock

Even without hitting a frozen folio, the unconditional
might_lock(&xas.xa->xa_lock) in filemap_get_entry() triggers lockdep NMI,
invalid wait context, and recursive-locking splats on both RT and non-RT
kernels with CONFIG_PROVE_LOCKING.

[ ... ]

> @@ -1930,6 +1952,7 @@ void *filemap_get_entry(struct address_space *mappi=
ng, pgoff_t index)
>  	XA_STATE(xas, &mapping->i_pages, index);
>  	struct folio *folio;
> =20
> +	might_lock(&xas.xa->xa_lock);
>  	rcu_read_lock();

[Severity: Medium]
Will calling might_lock(&xas.xa->xa_lock) with interrupts enabled trigger a
lockdep inconsistent lock state splat on non-PREEMPT_RT kernels?

On non-PREEMPT_RT kernels with CONFIG_PROVE_LOCKING, mapping->i_pages.xa_lo=
ck
is acquired from hardirq/softirq bio completion in __folio_end_writeback().
Because might_lock() calls lock_acquire() with sync =3D 0 while local hardi=
rqs
and softirqs are enabled, mark_usage() marks the lock class as used with
interrupts enabled, which conflicts with its IRQ-context use and disables
lockdep (or panics with panic_on_warn=3D1) as soon as both a page cache loo=
kup
and a writeback completion occur.  The same applies to the other three
might_lock() sites in find_get_entry(), filemap_get_folios_contig(), and
filemap_get_read_batch().

Using lock_map_sync() (which sets sync =3D 1 so mark_usage() skips the
IRQ-enabled state check while still validating lock ordering) or gating the
annotation appropriately would avoid this.

[ ... ]

> @@ -2109,6 +2134,7 @@ static inline struct folio *find_get_entry(struct x=
a_state *xas, pgoff_t max,
>  {
>  	struct folio *folio;
> =20
> +	might_lock(&xas->xa->xa_lock);
>  retry:

[Severity: Low]
Should this lockdep annotation be hoisted out of find_get_entry() to its
callers ahead of rcu_read_lock()?

All five callers (find_get_entries(), find_lock_entries(),
filemap_get_folios_tag(), filemap_get_folios_dirty(), and
mapping_seek_hole_data()) call find_get_entry() in a loop inside
rcu_read_lock().  Unlike the other three lookup helpers, placing the
annotation here runs a full lock_acquire()/lock_release() check on every
entry visited during gang lookups and file scans when CONFIG_PROVE_LOCKING
is enabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210114352.2936=
-1-donghui@xiaomi.com?part=3D1
