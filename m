Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797481537;
	b=HyS4ewD6/yvcldYO64J51X0CjIdONEkElOP68aYccy0zCWQI1FOYvCPe5VCsPBa5jhxs
	 1+QYTNZ1rnwMluarBZVA0em4HSzYjbaAhOyhYxVAuwinU/8fVO/JQOpGS8jSw+MyymmVS
	 QbTf88rcQnUllEY2slY3Kkp0d0y0GHgYp2XsGwR9Un128NY/p6J0PU6NJbpVfkayX1Qxk
	 iwrNvpRcY/damz35QhRbC8zEV931GysbV/kg8xO15UjPJpX9qoYLTVdVTTGWjygCvkoQq
	 tG2jGMGrO+Vo9jhFJ2kBcqQlpzs+NpFbPKpZVUlrcMN9c2O7QctClnnRqnKHXNGrLpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797481537;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eoGPR6IqM5JCDbxYTrTk4+ZoqgGgwBKfOydtppWWe00=;
	b=JgtM0LRMRc2VSzuhbta7QiJKTUzVWk8jT9K/c4Eg2m3RpZMjj+4n+p1ywKVOeBLABpN/
	 OytjAVSuoEMXNBjBccEMJfUKoS0F8O5e4sYubPtAdt2kFmG3jeW1hPteCuyomz1q+3kZj
	 B879j0565RfnNBRRL3F0AuQmuZSvP2mA+wn7hsKlFRUgBxd/djKbi6qaQfVrlE6ebFnzj
	 lIKEC77plwrpGLmGvVpQGKRkVkFB2WMKhQyIu+LnoIJd1oqtAuG2AziWSRKA0J2DiWXjb
	 UuuN5SQEQFCgd8gA3isJQ0S4tF2EM64z5CNhOyOGj4UqiYDzXKb/lJLFaeVR/zcK3ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M+kKcX24;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E601606A324;
	Thu, 17 Dec 2026 04:25:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M+kKcX24
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51BBF1F01566;
	Thu, 17 Dec 2026 04:25:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797481537;
	bh=eoGPR6IqM5JCDbxYTrTk4+ZoqgGgwBKfOydtppWWe00=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=M+kKcX24m1aH+x/xhmZjDXxIEPkyxDscfDa+6Yp0pG03swuN+2/7bSu60OMjaxuPp
	 MNXLCiEQ/rFu633PIsQu7NerUDNKpJb/r2AkeON9DF7lc/+jVbcmpYElhsMpKsMkw4
	 1FrVc+WX4y9sK6UrM03VUbXt2BxunH6tpJ298OdmJTOZf5f/FDXPZgdOzeXS3puKoj
	 p0uOcO4Ji7VTu3CXyc2+lA3aLa82v6Ah2lv96dlcZbnBwDgxP4Wc2jph5i1V494MOE
	 wOS71rce4etGfOJW54ZadRB2LlKt4fg1v+tCDIdrCHaKUxfSvULm1nGP9VcQFN9dJx
	 A8eA3S+JrsOWg==
Message-ID: <sashiko-outbox-274466@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/3] mm/mlock: wait for migration entries during the
 mlock walk
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wandun Chen" <chenwandun1@gmail.com>, david@kernel.org, vbabka@kernel.org, rostedt@goodmis.org, hannes@cmpxchg.org, akpm@linux-foundation.org, ljs@kernel.org, bigeasy@linutronix.de, clrkwllms@kernel.org, hughd@google.com, Alexander.Krabler@kuka.com
Cc: liam@infradead.org, rppt@kernel.org, mhocko@suse.com, mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com, vincent.guittot@linaro.org, dietmar.eggemann@arm.com, bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com, surenb@google.com, brendan.jackman@linux.dev, ziy@nvidia.com, matthew.brost@intel.com, joshua.hahnjy@gmail.com, byungchul@sk.com, gourry@gourry.net, apopple@nvidia.com, shakeel.butt@linux.dev, pfalcato@suse.de, jannh@google.com, riel@surriel.com, harry@kernel.org, lance.yang@linux.dev, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
In-Reply-To: <20261216042430.3383748-2-chenwandun1@gmail.com>
References: <20261216041725.3378564-1-chenwandun1@gmail.com>
 <20261216042430.3383748-2-chenwandun1@gmail.com>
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
Date: Thu, 17 Dec 2026 04:25:34 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] mm: duplicate pte_is_migration_entry() definition in leafops.h
  breaks build
- [Medium] mm: mlock_pte_range() sleeps uninterruptibly on migration
  under mmap_write_lock
--

commit e4c1e3057d8ee864b1c1c0602d79c898f04b1656
Author: Wandun Chen <chenwandun@lixiang.com>

mm/mlock: wait for migration entries during the mlock walk

This commit updates mlock_pte_range() to wait for PMD and PTE migration
entries during the mlock page-table walk when compact_unevictable_allowed
is disabled, and adds a pte_is_migration_entry() helper in
include/linux/leafops.h.

Link: https://lore.kernel.org/lkml/c8793c0f-7156-4cb7-9e6e-7909397e2fff@ker=
nel.org

> diff --git a/include/linux/leafops.h b/include/linux/leafops.h
> index 50e2f5ae4919a..32452ff4a9982 100644
> --- a/include/linux/leafops.h
> +++ b/include/linux/leafops.h
> @@ -688,6 +688,17 @@ static inline bool pmd_is_migration_entry(pmd_t pmd)
>  	return softleaf_is_migration(softleaf_from_pmd(pmd));
>  }
> =20
> +/**
> + * pte_is_migration_entry() - Does this PTE entry encode a migration ent=
ry?
> + * @pte: PTE entry.
> + *
> + * Returns: true if the PTE encodes a migration entry, otherwise false.
> + */
> +static inline bool pte_is_migration_entry(pte_t pte)
> +{
> +	return softleaf_is_migration(softleaf_from_pte(pte));
> +}

[Severity: High]
Is pte_is_migration_entry() already defined earlier in the same CONFIG_MMU
block of include/linux/leafops.h?  Adding a second definition causes a
redefinition compile error on every CONFIG_MMU build, so this hunk can be
dropped.

[ ... ]

> diff --git a/mm/mlock.c b/mm/mlock.c
> index 0e9d8c1101525..c56e4abd31d91 100644
> --- a/mm/mlock.c
> +++ b/mm/mlock.c

[ ... ]

> @@ -341,6 +342,7 @@ static int mlock_pte_range(pmd_t *pmd, unsigned long =
addr,
>  {
>  	struct vm_area_struct *vma =3D walk->vma;
>  	const bool lock =3D walk->private;
> +	const bool wait_migration =3D lock && !compaction_allow_unevictable();
>  	spinlock_t *ptl;
>  	pte_t *start_pte, *pte;
>  	pte_t ptent;
> @@ -348,13 +350,22 @@ static int mlock_pte_range(pmd_t *pmd, unsigned lon=
g addr,
>  	unsigned int step =3D 1;
>  	unsigned long start =3D addr;
> =20
> +retry:
>  	ptl =3D pmd_trans_huge_lock(pmd, vma);
>  	if (ptl) {
> -		if (!pmd_present(*pmd))
> +		const pmd_t pmdval =3D pmdp_get(pmd);
> +
> +		if (!pmd_present(pmdval)) {
> +			if (wait_migration && pmd_is_migration_entry(pmdval)) {
> +				spin_unlock(ptl);
> +				pmd_migration_entry_wait(vma->vm_mm, pmd);
> +				goto retry;
> +			}
>  			goto out;
> -		if (is_huge_zero_pmd(*pmd))
> +		}
> +		if (is_huge_zero_pmd(pmdval))
>  			goto out;
> -		folio =3D pmd_folio(*pmd);
> +		folio =3D pmd_folio(pmdval);
>  		if (folio_is_zone_device(folio))
>  			goto out;
>  		if (lock)
> @@ -366,14 +377,21 @@ static int mlock_pte_range(pmd_t *pmd, unsigned lon=
g addr,
> =20
>  	start_pte =3D pte_offset_map_lock(vma->vm_mm, pmd, addr, &ptl);
>  	if (!start_pte) {
> -		walk->action =3D ACTION_AGAIN;
> -		return 0;
> +		if (pmd_none(pmdp_get_lockless(pmd)))
> +			return 0;
> +		goto retry;
>  	}
> =20
>  	for (pte =3D start_pte; addr !=3D end; pte++, addr +=3D PAGE_SIZE) {
>  		ptent =3D ptep_get(pte);
> -		if (!pte_present(ptent))
> -			continue;
> +		if (!pte_present(ptent)) {
> +			if (!wait_migration ||
> +			    !pte_is_migration_entry(ptent))
> +				continue;
> +			pte_unmap_unlock(start_pte, ptl);
> +			migration_entry_wait(vma->vm_mm, pmd, addr);
> +			goto retry;
> +		}

[Severity: Medium]
Can calling pmd_migration_entry_wait() and migration_entry_wait() here sleep
in TASK_UNINTERRUPTIBLE while holding exclusive mmap_write_lock and
vma_start_write(vma)?

mlock_vma_pages_range() holds mmap_write_lock and write-locks the VMA across
walk_page_range_vma().  Both wait helpers sleep via io_schedule() in
softleaf_entry_wait_on_locked(), stalling other threads in the mm (such as
concurrent page faults or oom_reaper) and blocking SIGKILL until it finishe=
s.

This also regresses non-ONFAULT mlock() and mlockall(MCL_CURRENT) when
compact_unevictable_allowed is 0, since do_mlock() previously dropped
mmap_write_lock before __mm_populate() waited on migration entries under
mmap_read_lock.

In addition, the goto retry paths bypass cond_resched() at the end of
mlock_pte_range() and do not check fatal_signal_pending(), so repeated
retries when entries clear before sleeping or are installed by non-compacti=
on
migration (such as CMA) can loop without rescheduling.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216041725.3378=
564-1-chenwandun1@gmail.com?part=3D3
