Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796759965;
	b=KMG6NWhzyClKgyIFTR2BVX7X1liRnU2m0Hvn1IbPV+R4TU0G1CI5genZOfjfRD70HLPV
	 wvaQgXlriX6ILCwdEqdUh87ozF3L3mqIDBCDy9Hgr6pVq9OECDvN36uastWZ95LMucBNy
	 E+ESHhPiQYjrXRZM62/A51x5x+LS2k63YDJnr2nsI6ZiTVAERHiUuv0uKIaUYZdEahGOW
	 NYz5gfnRWjwEh/b94mJlO7d6SoKZ7RxD+SaT5ZF088PrEMNBu1hG+RCHWhukJPt4PKg0X
	 QtTpmJh1+z7SgZVwNI3eudCw3WhSszyGcWYaEqbPCLXqEG4VtwvF8V2HclgrPMiBYGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796759965;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mNqRB4MmDtQ1Cvzp7mSNF3Y0Va8nNO/1yBFftKxC28Y=;
	b=afchOzlMzm+od0n9/2NUHLrkAD0ZEVIDYs+GFyozrXO2YsOXrn16ruJIm/ZIwa3KVVM0
	 TE14ULZMP3gWromwfHQOZiSkR6fAXzLJHQgFPrd8nkjexs3CAocN6zEqcM3AXjSt0Fjxl
	 /sxvyEUC/tXTW/NmjrYkB2aDE/l5QoZNZY/dOpTW9DnZ1v+4JywMhkX6iJgwjgCKPyECD
	 0xzHuUMBbgAYif79QFNUiVMpX8ZCCt1AjdOEXWy+MGzMwgCmd/bClY5HMaN+7D3yscRR3
	 9otEZnZ5Nt5WHS2S+BBipTwBYQ1jbK8tM6CxX5Wg4araQSow7tFQpTPzrWaZ6ir1JqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xk+hEsbE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44590606A33F;
	Tue,  8 Dec 2026 19:59:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xk+hEsbE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC3FF1F0092B;
	Tue,  8 Dec 2026 19:59:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796759965;
	bh=mNqRB4MmDtQ1Cvzp7mSNF3Y0Va8nNO/1yBFftKxC28Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Xk+hEsbEokzOtGRtj0lD3sfjLRqcNgphOv2cFUlksZjW+RH6QQhv6UW1Se9OILVjC
	 kbFAEav8OQG9j9Tzg2/l5o5SagnwqdRclW/5BIBmh7dTM+jA1fm9uv3kRDH/RtOspX
	 w0QcmA6YVDwiWXXl/KwoVU2ahBil8zmbY2zmMJ/w8SMZnvBNrD1B+jtxECACNFUqVW
	 V8KhRK7lB+DFj/LrDs5+fY4aWw1xWj9CzRuKUmxM9zqa1IrtE/EbbtUQmeecSbacKc
	 RdHdSPmb/68BWq7m5rw8u8KreX/c1WKHg/Xm21cRS3jEqQkBGFCMj7QMRJpJTeK9TN
	 RFHM3IakNIoeA==
Message-ID: <sashiko-outbox-257372@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] mm/fadvise: drop folios under writeback on
 POSIX_FADV_DONTNEED
Reply-To: sashiko-reviews@lists.linux.dev
To: "Usama Arif" <usama.arif@linux.dev>, "Andrew Morton" <akpm@linux-foundation.org>, willy@infradead.org, jack@suse.cz, david@kernel.org, axboe@kernel.dk, "Christoph
 Hellwig" <hch@lst.de>, hannes@cmpxchg.org, jlayton@kernel.org, brauner@kernel.org, tz2294@columbia.edu, ritesh.list@gmail.com, chentaotao@didiglobal.com, ziy@nvidia.com, bigeasy@linutronix.de, liam@infradead.org, vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com, apopple@nvidia.com, byungchul@sk.com, gourry@gourry.net, joshua.hahnjy@gmail.com, matthew.brost@intel.com, ying.huang@linux.alibaba.com, clrkwllms@kernel.org, rostedt@goodmis.org, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, kas@kernel.org, riel@surriel.com, shakeel.butt@linux.dev, kernel-team@meta.com
Cc: linux-kernel@vger.kernel.org
In-Reply-To: <20261207195856.2262491-4-usama.arif@linux.dev>
References: <20261207195856.2262491-1-usama.arif@linux.dev>
 <20261207195856.2262491-4-usama.arif@linux.dev>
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
Date: Tue, 08 Dec 2026 19:59:23 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] mm/fadvise: dropbehind invalidation can evict unmapped
  DMA-pinned folios
- [Medium] mm/fadvise: stranded PG_dropbehind demotes later mmap
  overwrite bios
- [Medium] mm: 32-bit index wraparound busy-loop in
  fadvise_mark_dropbehind()
- [Low] mm/fadvise: signed shift overflow in folio_next_pos() EOF check
--

commit e817ec20bfed3410084e19d2c892f7c1f5f4ee92
Author: Usama Arif <usama.arif@linux.dev>

mm/fadvise: drop folios under writeback on POSIX_FADV_DONTNEED

This commit marks clean, unmapped regular-file folios under writeback as
PG_dropbehind during POSIX_FADV_DONTNEED on FOP_DONTCACHE filesystems so
that writeback completion drops them from the page cache.

> diff --git a/mm/fadvise.c b/mm/fadvise.c
> index b63fe21416ff2..3cc85731233d1 100644
> --- a/mm/fadvise.c
> +++ b/mm/fadvise.c

[ ... ]

> @@ -28,6 +29,42 @@
>   * deactivate the pages and clear PG_Referenced.
>   */
> =20
> +/*
> + * Folios under writeback cannot be invalidated. Mark the unmapped ones
> + * dropbehind so that writeback completion drops them, as for RWF_DONTCA=
CHE.
> + */
> +static void fadvise_mark_dropbehind(struct address_space *mapping,
> +				    pgoff_t start, pgoff_t end)
> +{
> +	loff_t isize =3D i_size_read(mapping->host);
> +	struct folio_batch fbatch;
> +	pgoff_t index =3D start;
> +	unsigned int i;
> +
> +	folio_batch_init(&fbatch);
> +	while (filemap_get_folios_tag(mapping, &index, end,
> +				      PAGECACHE_TAG_WRITEBACK, &fbatch)) {
> +		for (i =3D 0; i < folio_batch_count(&fbatch); i++) {
> +			struct folio *folio =3D fbatch.folios[i];

[Severity: Medium]
Can this loop busy-spin on 32-bit kernels until writeback completes?

On 32-bit kernels with CONFIG_TRANSPARENT_HUGEPAGE and a large-block-size
XFS or ext4 mount, a multi-page folio near MAX_LFS_FILESIZE can span
ULONG_MAX.  With end =3D=3D (pgoff_t)-1, filemap_get_folios_tag() returns it
and clamps index to (pgoff_t)-1 (or wraps to 0 if fbatch fills on it).

On the next iteration, xas_find_marked() resolves the sibling entry at
(pgoff_t)-1 back to the folio head, which still has
PAGECACHE_TAG_WRITEBACK set.  Since this loop never clears that tag, it
spins until writeback finishes.

For that folio, folio_next_pos() also wraps to 0 on 32-bit, bypassing the
EOF guard below.  Stopping once index wraps or the last folio covers end
would avoid the spin.

> +
> +			/* Don't mark the EOF folio, appenders write it again */
> +			if (folio->index < start ||
> +			    folio_next_index(folio) - 1 > end ||
> +			    folio_next_pos(folio) > isize)
> +				continue;

[Severity: Low]
Does folio_next_pos(folio) overflow signed loff_t for a folio at the end
of a 64-bit file?

On 64-bit XFS and NFS (s_maxbytes =3D=3D LLONG_MAX), a folio in the final
page before 2^63 has folio_next_index(folio) =3D=3D 1UL << (63 - PAGE_SHIFT=
).
folio_next_pos() shifts that left into signed loff_t, triggering a UBSAN
shift overflow and wrapping to LLONG_MIN.

LLONG_MIN > isize then evaluates false, bypassing the EOF guard and
marking the EOF folio PG_dropbehind.  Comparing
(u64)folio_next_index(folio) << PAGE_SHIFT > (u64)isize avoids the signed
overflow.

> +			if (folio_test_dropbehind(folio) ||
> +			    !folio_trylock(folio))
> +				continue;
> +			if (folio->mapping =3D=3D mapping && !folio_mapped(folio) &&
> +			    folio_test_writeback(folio))
> +				filemap_mark_dropbehind(mapping, folio);

[Severity: High]
Can setting PG_dropbehind here evict an unmapped DMA-pinned folio and
silently lose DMA writes?

A folio pinned with FOLL_PIN | FOLL_WRITE (such as an io_uring registered
buffer on a MAP_SHARED file) can be munmap()ed while pinned and under
writeback.  Unlike mapping_evict_folio(), this path does not check
folio_maybe_dma_pinned() or folio_ref_count().

When writeback completes in task context, filemap_end_dropbehind() calls
folio_unmap_invalidate(), which ignores pincount, drops private metadata,
and removes the folio from the page cache.

When DMA finishes, unpin_user_pages_dirty_lock() -> folio_mark_dirty()
then sees folio_mapping(folio) =3D=3D NULL, falls through to
noop_dirty_folio(), and silently loses the DMA-written data.

[ ... ]

> @@ -143,6 +180,11 @@ int generic_fadvise(struct file *file, loff_t offset=
, loff_t len, int advice)
>  		if (end_index >=3D start_index) {
>  			unsigned long nr_failed =3D 0;
> =20
> +			if (S_ISREG(inode->i_mode) &&
> +			    (file->f_op->fop_flags & FOP_DONTCACHE))
> +				fadvise_mark_dropbehind(mapping, start_index,
> +							end_index);

[Severity: Medium]
Does calling fadvise_mark_dropbehind() after filemap_flush_range() leave
PG_dropbehind stranded on cached folios after overwrite writeback?

For overwrites of allocated blocks on XFS and ext4, filemap_flush_range()
submits bios before PG_dropbehind is set, so BIO_COMPLETE_IN_TASK is not
set and completion runs in interrupt context.  folio_end_dropbehind()
then skips both invalidation and clearing PG_dropbehind.

When a later MAP_SHARED fault maps that folio via filemap_map_pages(),
PG_dropbehind is never cleared.  Subsequent normal mapped writes are
misaccounted in WB_DONTCACHE_DIRTY, demoted to BIO_COMPLETE_IN_TASK
workqueue completion, and dropped on completion if unmapped.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207195856.2262=
491-1-usama.arif@linux.dev?part=3D3
