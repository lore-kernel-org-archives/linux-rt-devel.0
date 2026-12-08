Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796759963;
	b=OzUjWDbSvKlPuLo5xlUriDRTpjxsdvSS4tT7uN6pXVuQwtQXYCcH8XJ/a+XMhomPx05i
	 4cZh/9Q/nffJtjHnv8JRs+7hadHDnkP6kPdgVp+uExqahxIhT97y1/UcU5LA73Zf3gbCw
	 m2hWB3iz75GVooib+trUhPPaJXKyL9281gtypW8Lhj2dsd+ho5LvShYxstQ8ZlYQUUQGK
	 AgkeSGFCYoTotx1mOLV0bYCFClxs+qcimFzQRAFG+OadXu1Bf9uNNxKXUXr5vrbo2++pR
	 oyyQQEsgJuruCKgEPBPWkwPnslTzllH12e/HAGkC5GEBc2+SrK7q1YeQV5NsnnyNVkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796759963;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1N6kP9Auo//7fF9j2dMg0xVjjFTeAEz8IqmORsTQoJM=;
	b=hUx9fV+VzDEshgdD6Z2u1OtLRFCjieOzNpuq3wiZAsELPshP6dRkN9Sv61+lGPPfAwGo
	 82PIWnc74oUCM007XFmhThacvlz71O1MKpm060A6TeJVbeAKoUn1EM5hOnBPdEh3W5n0L
	 SszO1znqBBSbNFGjvAU0ElcaJbmeXyVfrY9sdM/YpLuxNjO66GUkaZwlgD7aOyjMX3dKR
	 yuWxLhmsbLyVi8aXaJmWirGh8QrE2VMeMVW66HVCVc4THOSiNpV6zjnatoTwU3sTQlIRD
	 1nuEYQdLi8u7amVHndE+WzmsmGFAtWFhER1fhuSMGhyRRqgTXHjCuJ6dNpOw1GySjCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H1zOxYux;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6559F606A31D;
	Tue,  8 Dec 2026 19:59:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H1zOxYux
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2D751F0092B;
	Tue,  8 Dec 2026 19:59:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796759963;
	bh=1N6kP9Auo//7fF9j2dMg0xVjjFTeAEz8IqmORsTQoJM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H1zOxYux8DgW7Q+PmE6/vnmmSXeyTdZINcblgt68Lx5vzri91nTytQSpLsGRJl4qj
	 EHoz6nECj1KfzNELBvPBJd52IQtLnvdub9Qlgq7dPCacATu1u9c2OIsIiIEYySjxSi
	 +99TE9A8owFkGM1ctnlZ9LnyLuhXu1IMeb2u3oghZASFXZFSyMvx8QMK85J2xzKhEa
	 tGvM4OQxjl6bpJz8Gcs3jvrMD82SHblFJjZO7lzqP+Bsj7n4WvyBO0NAYswvzOjeka
	 xEC5rY+FtNXWTWzrRVd93gWRwTdSXhMbgbdaBTxnw0bLvV7HWMlah/Lp1WYlSGDk4u
	 f6MCEG7vhSOvA==
Message-ID: <sashiko-outbox-257370@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] mm/filemap: clear PG_dropbehind only on clean
 folios
Reply-To: sashiko-reviews@lists.linux.dev
To: "Usama Arif" <usama.arif@linux.dev>, "Andrew Morton" <akpm@linux-foundation.org>, willy@infradead.org, jack@suse.cz, david@kernel.org, axboe@kernel.dk, "Christoph
 Hellwig" <hch@lst.de>, hannes@cmpxchg.org, jlayton@kernel.org, brauner@kernel.org, tz2294@columbia.edu, ritesh.list@gmail.com, chentaotao@didiglobal.com, ziy@nvidia.com, bigeasy@linutronix.de, liam@infradead.org, vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com, apopple@nvidia.com, byungchul@sk.com, gourry@gourry.net, joshua.hahnjy@gmail.com, matthew.brost@intel.com, ying.huang@linux.alibaba.com, clrkwllms@kernel.org, rostedt@goodmis.org, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, kas@kernel.org, riel@surriel.com, shakeel.butt@linux.dev, kernel-team@meta.com
Cc: linux-kernel@vger.kernel.org
In-Reply-To: <20261207195856.2262491-2-usama.arif@linux.dev>
References: <20261207195856.2262491-1-usama.arif@linux.dev>
 <20261207195856.2262491-2-usama.arif@linux.dev>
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
Date: Tue, 08 Dec 2026 19:59:21 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] mm: filemap_lookup_clear_dropbehind() locks in NMI and atomic
  contexts
- [Medium] mm: filemap_clear_dropbehind() still allows
  WB_DONTCACHE_DIRTY underflow
- [Medium] mm: redundant i_pages lock cycle in filemap_end_dropbehind()
--

commit f269092a5e23487d875e819594d1fe5523a792ce
Author: Usama Arif <usama.arif@linux.dev>

mm/filemap: clear PG_dropbehind only on clean folios

This commit changes PG_dropbehind clearing on filemap lookups and dropbehind
completion to only clear the flag on clean, locked folios under the
mapping->i_pages lock, and removes the direct WB_DONTCACHE_DIRTY decrement
from __filemap_get_folio_mpol().

> diff --git a/mm/filemap.c b/mm/filemap.c
> index b529d7511cbd1..2e8ad06bb271f 100644
> --- a/mm/filemap.c
> +++ b/mm/filemap.c
> @@ -1635,6 +1635,42 @@ int folio_wait_private_2_killable(struct folio *fo=
lio)
>  }
>  EXPORT_SYMBOL(folio_wait_private_2_killable);
> =20
> +/*
> + * PG_dropbehind may only change on a locked folio that is clean under t=
he
> + * i_pages lock. Dirtiers set PG_dirty before taking that lock to count =
the
> + * folio in WB_DONTCACHE_DIRTY, so a dirty folio may not be counted yet.
> + */
> +static bool filemap_clear_dropbehind(struct address_space *mapping,
> +				     struct folio *folio)
> +{
> +	unsigned long flags;
> +	bool cleared =3D false;
> +
> +	VM_WARN_ON_ONCE_FOLIO(!folio_test_locked(folio), folio);
> +
> +	xa_lock_irqsave(&mapping->i_pages, flags);
> +	if (!folio_test_dirty(folio))
> +		cleared =3D folio_test_clear_dropbehind(folio);
> +	xa_unlock_irqrestore(&mapping->i_pages, flags);
> +	return cleared;
> +}

[Severity: Medium]
Can WB_DONTCACHE_DIRTY still drift negative here?

folio_clear_dirty_for_io() (and __folio_cancel_dirty()) clears PG_dirty and
decrements WB_DONTCACHE_DIRTY via unlocked_inode_to_wb_begin() without taki=
ng
mapping->i_pages lock in the common !I_WB_SWITCH case.  On ext4 with
data=3Djournal, a lockless dirtier such as __jbd2_journal_temp_unlink_buffe=
r()
-> mark_buffer_dirty() can set PG_dirty on a folio with PG_dropbehind and
PAGECACHE_TAG_DIRTY set, then pause before taking mapping->i_pages lock:

CPU0                     CPU1                      CPU2
mark_buffer_dirty()
  folio_test_set_dirty()
                         folio_clear_dirty_for_io()
                           folio_test_clear_dirty()
                           WB_DONTCACHE_DIRTY -=3D nr
                                                   filemap_clear_dropbehind=
()
                                                     xa_lock(&i_pages)
                                                     !folio_test_dirty()
                                                     clear PG_dropbehind
                                                     xa_unlock(&i_pages)
  __folio_mark_dirty()
    xa_lock(&i_pages)
    folio_account_dirtied()
      !PG_dropbehind  <-- skips +=3D nr

NR_FILE_DIRTY and WB_RECLAIMABLE rebalance to 0, while WB_DONTCACHE_DIRTY is
left permanently underflowed by -folio_nr_pages(folio).  Because
wb_check_start_dontcache() reads it via percpu_counter_sum_positive(), the
negative deficit clamps to 0 and suppresses expedited RWF_DONTCACHE writeba=
ck
until enough new dirty pages accumulate to cover it.

> +/* A lookup without FGP_DONTCACHE keeps a clean folio cached */
> +static void filemap_lookup_clear_dropbehind(struct address_space *mappin=
g,
> +					    struct folio *folio, fgf_t fgp_flags)
> +{
> +	bool locked =3D fgp_flags & FGP_LOCK;
> +
> +	if ((fgp_flags & FGP_DONTCACHE) || !folio_test_dropbehind(folio) ||
> +	    folio_test_dirty(folio))
> +		return;
> +	if (!locked && !folio_trylock(folio))
> +		return;
> +	filemap_clear_dropbehind(mapping, folio);
> +	if (!locked)
> +		folio_unlock(folio);
> +}

[Severity: High]
Is it safe to acquire folio_trylock(), mapping->i_pages lock, and call
folio_unlock() on unlocked lookups?

filemap_get_folio() (which passes fgp_flags =3D=3D 0) is called from perf N=
MI,
hardirq, and IRQ-disabled BPF contexts via stack_map_get_build_id_offset() =
->
build_id_parse_nofault() -> freader_get_folio() -> filemap_get_folio().
Before this patch, an unlocked lookup on a clean PG_dropbehind folio did on=
ly
a lockless RCU lookup and an atomic bit clear.

In NMI context, taking mapping->i_pages.xa_lock or the folio_wait_table
bucket lock in folio_unlock() -> folio_wake_bit() self-deadlocks if the NMI
interrupted a holder of either lock.  In IRQ-disabled tracing contexts
holding rq_lock, a wakeup from folio_unlock() self-deadlocks on rq_lock, and
on CONFIG_PREEMPT_RT both spinlocks can sleep in atomic context.

> @@ -1643,9 +1679,11 @@ static void filemap_end_dropbehind(struct folio *f=
olio)
> =20
>  	if (folio_test_writeback(folio) || folio_test_dirty(folio))
>  		return;
> -	if (!folio_test_clear_dropbehind(folio))
> +	if (!mapping) {
> +		folio_clear_dropbehind(folio);
>  		return;
> -	if (mapping && !folio_mapped(folio))
> +	}
> +	if (filemap_clear_dropbehind(mapping, folio) && !folio_mapped(folio))
>  		folio_unmap_invalidate(mapping, folio, 0);
>  }

[Severity: Medium]
Does calling filemap_clear_dropbehind() before folio_unmap_invalidate()
introduce an avoidable second mapping->i_pages lock cycle?

On the hot RWF_DONTCACHE read and writeback completion paths,
filemap_clear_dropbehind() acquires and releases mapping->i_pages lock with
IRQ save/restore immediately before folio_unmap_invalidate() takes the same
lock and rechecks folio_test_dirty(folio), doubling i_pages lock acquisitio=
ns
during dropbehind invalidation.  filemap_end_dropbehind() also does not che=
ck
folio_test_dropbehind(folio) under folio_lock, so it still takes i_pages lo=
ck
even when a concurrent lookup already cleared the flag.

Because folio_unmap_invalidate() already verifies !folio_test_dirty(folio)
and detaches folio->mapping under mapping->i_pages lock, this path could
check folio_test_dropbehind(folio) first, invalidate unmapped folios
directly, and clear PG_dropbehind without a second i_pages lock cycle when
invalidation succeeds, falling back to filemap_clear_dropbehind() only if t=
he
folio is mapped or invalidation fails.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207195856.2262=
491-1-usama.arif@linux.dev?part=3D1
