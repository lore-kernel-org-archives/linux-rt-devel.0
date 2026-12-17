Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797524736;
	b=c4Xn4iMs8nN3Rj7vhEBF5mUDYnFZZ1yrlr6V3oiNHr4HPziKWdRLFGN/X5N54R890y5c
	 b08WRFQyOELvLhxFiDPeEwb/pwRAT4s6bMVM4PENLVEMrBqaD46rXTT7XexKQfSKCZ9if
	 hDnF3uxlFP/l8ygAHmh2ZrOybBuwYrg94uO+JkbSdFDQduyTIAYX5Qa3qC37smNROwuxw
	 k+Pln+3L63p3U+nwVs4ozKmPsvYDS6zEn/r7KC25a0sR6Zjg2tqtZZzR7iINeyt6XYyNd
	 DO1IBMoY0CZMOzkZP0fQ5bXgHoFTVyGaqRrtO2sL6EbbazA31pfBjeiZLbN8+ZgeZtg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524736;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=yGtWzFgv3MBTZCqZIzg6EfOJbOrh/H7d8lkjwt9XY7w=;
	b=4wMlxPC5j67tCr/rQOwe16fGYj/vReHBKhGzsSgS8GpcopgK2XInGflXn/kdMn9cmCVm
	 JLdxPqfd//6eD8NzPus6P88/EZ6EG0BkSFpWtTgxDZvL0NDjwfNXJM2B6k4H0CO/xWTc3
	 8btU9iYm2DZt81m8kKCUfZOIphyAUZvW1u4ggUnKLI0UMNuaG4Bgqtp43Y2eoSAUpHDBH
	 h5LN/2Hr+hZPQMhMNEONSsSvo0WPKiwVKcA9rQ/9T55m65Fj2poWiblUoX6Y8RZFWh0Yt
	 6N/t20l0TfMiDyDVkEMCx+bK8Fes76PXrLoYHedasYU4JgJNVNItbAhLTrv3Q3McIig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V03DIq1v;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 084A6606A31D
	for <linux-rt-devel@lists.linux.dev>; Thu, 17 Dec 2026 16:25:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 084A6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V03DIq1v
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b877050391so518986a91.0
        for <linux-rt-devel@lists.linux.dev>; Thu, 17 Dec 2026 08:25:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797524735; cv=none;
        d=google.com; s=arc-20260327;
        b=qdhkJbVEQXumu8vdY3rGa+YmhaV9tIL46ooi1lFtO8BhmbtkTMjdKCdj/TDd4E7y05
         nUtL1QPWG8AZoEBWvsYPzKOztlvqRXyir3uLiuDUcwyLvngBNB+3KPPaAHvRDrbTjF7m
         8ZiTuhd0kysEbZhUQ5WHSmVuBVZUXIg3RaLBvv1LDY2Slh8Gxh7hWKjzzKq40OQGpJC6
         9m6AD98rA5tVh3aSOdLuqm7FeTk772RzdaaIkLE2ywLTP7NWHAqzNaofAH47CWo9RegJ
         UbfjkniGpWxRHjexlyZLrefsITi6Td+qJKSmClfYraBZKv1DDJhWbcjNlsA4vHrT9RvF
         G9gw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yGtWzFgv3MBTZCqZIzg6EfOJbOrh/H7d8lkjwt9XY7w=;
        fh=cB6D/xUNITM3ff7VKQy83hX4CugGY5WZZa+QrXsUyEI=;
        b=k1PPkeuXzWtSOjNsY6ZkTrdv2PnC9vvG4RSE+svT5ZGeCzLb4NHZbT/yLXB8X0TwCf
         z9YIk8fQpZ/A31MDU+M2Z/qQYkT1jRklKTzzL+A0k/12JkgrDwLdMGw8qZSx24O2ecNR
         6MaPklnxVhbgY+lCo96iSj+qYB2MSWMllVoGSMl9h0qxGoboP23bPWKzfZD76nJhFYfx
         NWufIyN4zrryJ6hjAxr0CLBVb0DC7psoCEnKcr+CYJyXgo+Uun670dcB8sfLEaSQrLac
         LMpyxNsjMQ2/t/AIU1i6p3oX7iDDQK1a25MaeHsXfOlmZmu4PD9M/t2FzunRnawBupu0
         H1ig==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797524735; x=1798129535; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yGtWzFgv3MBTZCqZIzg6EfOJbOrh/H7d8lkjwt9XY7w=;
        b=V03DIq1vWGLSGjDzGSkNl4+uYHTrZlFCuGAOMoYb2U2cS/nwawZ2zg8UDfuAH6HrVp
         9RLoS7ExE/A7dAiB00wlWFfKtgITx4yMHy8HRqARFP0ihhl9ECuLoHd2+q+n6dZBxXQV
         XMeO1PRAlBcUyOKEKeTycIQIUg21UR4fkYRYox2DzgqM3Md4Zxghoo+R1CSGBC5hRUmF
         ebYhQFCk4yvx79dn27FUIOhoChCky8rj1ZQqtBwz93s38SFjR7ZDx1pjUeFvteNB5iTb
         OmCEh7Kiqx5Yzx+nH9Ebfqn0fg89nGivoRmCA2XTjBYI38cxIG2rTfKWYnUTJibXtCl/
         euHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797524735; x=1798129535;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yGtWzFgv3MBTZCqZIzg6EfOJbOrh/H7d8lkjwt9XY7w=;
        b=O9rtbx7LQ7jGrFcGnbrPjzmCiboLRiEk4MF/U22b9EGtPVz/0Kqa7XXXmDd3R+8ei7
         dIaiKkd3VrIU0u/xOCBxj8uLtHZ24G7S1qrY2R4NH9NLMRqPaw/O1LkGHBpD+5nNJ54D
         OGJZgRz3SmvS8WMFvobH0+Gi5w38cb9uSQK5zgbAagV75tO9KWdn0o2+KpCOw0qc9AT4
         b6IkOn2vUsq5TUJuGiYUOt+r2vzC3R4RN2qpyfpA9JiLXxdu0akliddBcT6QG2tvsDb3
         a3zsLEXfpNksrXBLhlsp4OSZHvnoeiaCSkCRC2tbtmZDUHslvFSCIac6441DORkHFscx
         mLCg==
X-Forwarded-Encrypted: i=1; AL+hErEefPVRpEw/x/9bzml+4Ba40HucOlO6SznFqtR9DZUnCE4GcNArwCZahG8GUe5i+P8LK5ZtU/HC8mYAu5pC3A==@lists.linux.dev
X-Gm-Message-State: AB4q+uG3HypA4IgkvS7b/mE2CrhmIcytUZRDxbwXZPptvK2tiLrFjHIr
	qUBjT7cZI9sRMxiimAtl1VmRVrkiE9LP1DjT3+KxqiNgsG6hyVKEcUU+tQvzwSqq1LqA16Ms5HW
	KYxHdBbPveUkBrtGisV6hukFPvUs7GJ4=
X-Gm-Gg: AZFdTZfn9qMLlzJEDy2jMqh5012NCWFm9ZJicXija5kSBJw8ggdduGk3croE3L39aWt
	Lc3nQBZTm7OUVZeuPEIfemBf6ha/rSQEOnosp+ES9XE/sCcMGonvIszJ+aSLUTjq42lHY/+Av8v
	O/0KWuFWVdgrtAGfKv1G6zVoYgOneEkihzBqn+pLI7briOVbLBxqsEWXx7CBO3nvfIepFXx/lpm
	ONdnooh6Ex5KJi2RN+5wcBPqrL6mMQCGWlldxGMy88ELY0sc9S1ETUHsrEXQoNMe4bMhncrBJXP
	WRnecj9eSlJ1hFndbb2WsktRyfp+kbNjyAGcHP7YLF66YMwDyTKyewZ/rII+NbXQRU0DRUSPMoz
	7doNm3Nr4Ba6VrSdufbcOI8Efcr9q0ENWA5TxsAX4lJYADXRGlr0XkaEPP4ivIIFn5vTGbzIR1I
	3jjppFJVhilbzamQ==
X-Received: by 2002:a17:90b:2244:b0:3b4:1d3e:3d5b with SMTP id
 98e67ed59e1d1-3b95e5a44abmr2689184a91.28.1797524735230; Thu, 17 Dec 2026
 08:25:35 -0800 (PST)
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261216154455.2928575-1-shakeel.butt@linux.dev>
In-Reply-To: <20261216154455.2928575-1-shakeel.butt@linux.dev>
From: Kairui Song <ryncsn@gmail.com>
Date: Fri, 18 Dec 2026 00:24:53 +0800
X-Gm-Features: Aa3M54qPvHksmQ4xUox2lkujZe8fZx1THhGE0oXWQGXcfKgTuO_jSSw_tb3gysc
Message-ID: <CAMgjq7ATPFh4JNKEj0axiP_kUjbXuthDG5H34agoQEV9ngejQg@mail.gmail.com>
Subject: Re: [PATCH] mm: don't disable IRQs for swap cache removal in __remove_mapping()
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
	Vlastimil Babka <vbabka@kernel.org>, Nhat Pham <nphamcs@gmail.com>, cgroups@vger.kernel.org, 
	linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Meta kernel team <kernel-team@meta.com>, 
	syzbot+8c0d16449ca24f4c9d82@syzkaller.appspotmail.com, 
	Yosry Ahmed <yosry@kernel.org>, Masaharu Noguchi <nogunix@gmail.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 11:45=E2=80=AFPM Shakeel Butt <shakeel.butt@linux.d=
ev> wrote:
>
> syzbot reported a lockdep warning in __zswap_pool_empty(). With IRQs
> disabled, __remove_mapping() can free swap entries through
> __swap_cache_do_del_folio() -> __swap_cluster_free_entries() ->
> zswap_invalidate(). When that drops the last reference to an old zswap
> pool, __zswap_pool_empty() calls xa_erase_bh(), and spin_unlock_bh()
> warns because IRQs are disabled.
>
> __remove_mapping() takes the swap cluster lock with IRQs disabled when
> it removes a swap cache folio. The lock itself doesn't need this, as it
> is never taken from IRQ context. The only reason is __memcg1_swapout(),
> which requires its caller to disable IRQs.
>
> Only one part of __memcg1_swapout() needs IRQs disabled: the update of
> the cgroup v1 per-CPU event counters in memcg1_charge_statistics() and
> memcg1_check_events(). They use non-atomic __this_cpu_*() operations,
> and the uncharge path can update the same counters from IRQ context.
> The rest of the function is safe with IRQs enabled.
>
> So disable IRQs around these updates inside __memcg1_swapout(), as
> memcg1_commit_charge() and memcg1_uncharge_batch() already do. This
> replaces preempt_disable_nested(), which was needed only on PREEMPT_RT
> where spin_lock_irq() does not disable IRQs, and
> VM_WARN_ON_IRQS_ENABLED(), which checked the caller.
>
> Then take the swap cluster lock in __remove_mapping() without disabling
> IRQs, and drop the IRQ requirement from the comments of
> __memcg1_swapout() and __swap_cache_del_folio(). Nothing else under the
> lock needs IRQs disabled. workingset_eviction() only does atomic
> updates, the swap cache stats use the IRQ-safe helpers, and
> swap_cache_del_folio() already calls __swap_cache_del_folio() with IRQs
> enabled. Reclaim now removes a swap cache folio with IRQs enabled,
> apart from the cgroup v1 event counter update.
>
> VM_WARN_ON_IRQS_ENABLED() has no users left. Remove it, together with
> CONFIG_DEBUG_VM_IRQSOFF, which only existed to enable it.
>
> Fixes: 2732acda82c9 ("mm, swap: use swap cache as the swap in synchronize=
 layer")
> Reported-by: syzbot+8c0d16449ca24f4c9d82@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3D8c0d16449ca24f4c9d82
> Suggested-by: Yosry Ahmed <yosry@kernel.org>
> Tested-by: Masaharu Noguchi <nogunix@gmail.com>
> Cc: stable@vger.kernel.org
> Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
> ---
>  include/linux/mmdebug.h |  6 ------
>  lib/Kconfig.debug       |  3 ---
>  mm/memcontrol-v1.c      | 13 ++++++-------
>  mm/swap_state.c         |  3 +--
>  mm/vmscan.c             |  6 +++---
>  5 files changed, 10 insertions(+), 21 deletions(-)
>
> diff --git a/include/linux/mmdebug.h b/include/linux/mmdebug.h
> index ab60ffba08f5..dcfb20564bce 100644
> --- a/include/linux/mmdebug.h
> +++ b/include/linux/mmdebug.h
> @@ -142,12 +142,6 @@ void vma_iter_dump_tree(const struct vma_iterator *v=
mi);
>  #define VM_WARN(cond, format...) BUILD_BUG_ON_INVALID(cond)
>  #endif /* CONFIG_DEBUG_VM */
>
> -#ifdef CONFIG_DEBUG_VM_IRQSOFF
> -#define VM_WARN_ON_IRQS_ENABLED() WARN_ON_ONCE(!irqs_disabled())
> -#else
> -#define VM_WARN_ON_IRQS_ENABLED() do { } while (0)
> -#endif
> -
>  #ifdef CONFIG_DEBUG_VIRTUAL
>  #define VIRTUAL_BUG_ON(cond) BUG_ON(cond)
>  #else
> diff --git a/lib/Kconfig.debug b/lib/Kconfig.debug
> index 2d22638ec13a..f63c89ee7d95 100644
> --- a/lib/Kconfig.debug
> +++ b/lib/Kconfig.debug
> @@ -871,9 +871,6 @@ config DEBUG_VFS
>
>           If unsure, say N.
>
> -config DEBUG_VM_IRQSOFF
> -       def_bool DEBUG_VM && !PREEMPT_RT
> -
>  config DEBUG_VM
>         bool "Debug VM"
>         depends on DEBUG_KERNEL
> diff --git a/mm/memcontrol-v1.c b/mm/memcontrol-v1.c
> index b7f286888507..70d54c712a47 100644
> --- a/mm/memcontrol-v1.c
> +++ b/mm/memcontrol-v1.c
> @@ -264,7 +264,7 @@ void memcg1_commit_charge(struct folio *folio, struct=
 mem_cgroup *memcg)
>   * folio->swap.
>   *
>   * Context: folio must be isolated, unmapped, locked and is just about t=
o
> - * be freed, and caller must disable IRQs and hold the swap cluster lock=
.
> + * be freed, and caller must hold the swap cluster lock.
>   */
>  void __memcg1_swapout(struct folio *folio, struct swap_cluster_info *ci)
>  {
> @@ -272,6 +272,7 @@ void __memcg1_swapout(struct folio *folio, struct swa=
p_cluster_info *ci)
>         struct obj_cgroup *objcg;
>         unsigned int nr_entries;
>         unsigned short private_id;
> +       unsigned long flags;
>
>         VM_WARN_ON_ONCE_FOLIO(!folio_test_swapcache(folio), folio);
>         VM_WARN_ON_ONCE_FOLIO(!folio_test_locked(folio), folio);
> @@ -314,15 +315,13 @@ void __memcg1_swapout(struct folio *folio, struct s=
wap_cluster_info *ci)
>         }
>
>         /*
> -        * The caller must hold the swap cluster lock with IRQ off. It is
> -        * important here to have the interrupts disabled because it is t=
he
> -        * only synchronisation we have for updating the per-CPU variable=
s.
> +        * The uncharge path can update the per-CPU event counters from I=
RQ
> +        * context, so disable IRQs while updating them here.
>          */
> -       preempt_disable_nested();
> -       VM_WARN_ON_IRQS_ENABLED();
> +       local_irq_save(flags);
>         memcg1_charge_statistics(memcg, -folio_nr_pages(folio));
> -       preempt_enable_nested();
>         memcg1_check_events(memcg);
> +       local_irq_restore(flags);
>
>         rcu_read_unlock();
>         obj_cgroup_put(objcg);
> diff --git a/mm/swap_state.c b/mm/swap_state.c
> index 886b58bea86b..3ab1a2e5d8b5 100644
> --- a/mm/swap_state.c
> +++ b/mm/swap_state.c
> @@ -328,8 +328,7 @@ static void __swap_cache_do_del_folio(struct swap_clu=
ster_info *ci,
>   *
>   * Context: Caller must ensure the folio is locked and in the swap cache
>   * using the index of @entry, and lock the cluster that holds the entrie=
s.
> - * If @swapout is set, the folio should be in reclaim path and IRQs
> - * should be disabled.
> + * If @swapout is set, the folio should be in reclaim path.
>   */
>  void __swap_cache_del_folio(struct swap_cluster_info *ci, struct folio *=
folio,
>                             swp_entry_t entry, void *shadow, bool swapout=
)
> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index ca2b39ccb1f3..a395d4c4f061 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -649,7 +649,7 @@ static int __remove_mapping(struct address_space *map=
ping, struct folio *folio,
>         BUG_ON(mapping !=3D folio_mapping(folio));
>
>         if (folio_test_swapcache(folio)) {
> -               ci =3D swap_cluster_get_and_lock_irq(folio);
> +               ci =3D swap_cluster_get_and_lock(folio);
>         } else {
>                 spin_lock(&mapping->host->i_lock);
>                 xa_lock_irq(&mapping->i_pages);
> @@ -695,7 +695,7 @@ static int __remove_mapping(struct address_space *map=
ping, struct folio *folio,
>                 if (reclaimed && !mapping_exiting(mapping))
>                         shadow =3D workingset_eviction(folio, target_memc=
g);
>                 __swap_cache_del_folio(ci, folio, swap, shadow, true);
> -               swap_cluster_unlock_irq(ci);
> +               swap_cluster_unlock(ci);

Thanks!

Reviewed-by: Kairui Song <kasong@tencent.com>
