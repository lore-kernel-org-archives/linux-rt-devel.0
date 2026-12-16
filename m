Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439068;
	b=gaQJmVPzGxAmESrJDUVENTqWBvE2lHZ4pqupwf6hEq/Xi8SSs2b1y5pd1qGG2pN6WAzj
	 mVbjbNWJx4Ppus4gyJwnQnWc560v3y40B0h3IQBwriYOjvPmYz2+LxAyomY84CEyspTLf
	 NptHm4kIxkzPKeMilGJz7B2+esp+TpytXawdrcnvp1GqfUDREDEsf4uQMhBbNbQEAIqxz
	 bWfg6FKBoe157H2As/Tn8we0H8fnCfGjoPrPAxlOKKKfpJiST7iDyzfYyvMwe0O9h4R5J
	 bhkRtN9u9aCkcuBUnyLaMv9V3CtGS/g/isCGQwDmLKwxBS2yMIMHx/Y/dIRZe7J+Z5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439068;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8PQkI34rxjkFGa8mp6gw9aw9HsAYiR94Ejy0szCBh2w=;
	b=dUrOCmz7PMo+NGsqqblBMhEPnbT8wOGCHAEnffgET3cpjNU3Z49YnpLnTBsRCNpjWKKu
	 BMthysA6eJGIvm2shXBEPAE7lRN2xBP+3sWqdEZ1KD4GoVTmwaYFOb3iPXvlwM41HeF5U
	 12pw/XlHomEKDeifFhy1vi6B0BdnuZMmrxCoZaRaWqd+flNtX2iLQ1JyfMPdffU+qxtyU
	 hnsGdexOeTlNS0jSXiU2MpSPCe2ULRtBteKU+iaHM7AJD3oa12M/Zc4sdaACx+VVnTfVI
	 aJSzMlWIVDSg8ua3ZuRik96Pmv2o2D8KG16itNHh37o7XmRqhL/xEa6mUo2zIQsptgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gCXisiCn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53D37606A31D
	for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 16:37:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gCXisiCn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4D8B1F01566
	for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 16:37:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797439067;
	bh=8PQkI34rxjkFGa8mp6gw9aw9HsAYiR94Ejy0szCBh2w=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=gCXisiCnDl+k/zAS0d0KahzFd4fiT1mpoXoamG893XVTz1Z7DGKXgnaXoVqs6HbVL
	 FDfE02yQkkXvQqZT1V8a7tqsjtr6hzJgvT2JYFKOfMb+qaRPW1yaJnct+ytXCBrSXb
	 INMjVgl5KjPViBxbRkeSVHV9X8jXxAIjytpQ5MOXXH/jCfwTgxMX+vCg2XBGbjQg8w
	 ORWWoL8FZAaMZBoiI5fCFSyUYRMiF2yMx7k1S4FnPOZvT6aqc17tDE2EVXA363PlXZ
	 Sh/Z1oKufUWhmTS924xbad0CaIq9X4j729h/y4JL/hjqnkCFPV722StQKn189bkdsk
	 CS5pdP5so5lpg==
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c50aaad19fbso267039466b.0
        for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 08:37:47 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGvj3Q/K/SjbtskJB9TJ7AOtHvD/j5LkjPFgaqVTwkvlbi9yDjsW7Dk/yM49Z8AoYEGS7yxv3uGfjqQqwpwOQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uH9+uR+gIUc7u7m3quUVLkTYu8OeuSFvNjiR3BUU/hNEAClYD0x
	VvhrYSFYhyvd8KiY66DYT18rmAD/bhHGnXQRyELiqQ140KUC0NKxUTmgAVKFwaBfqUP83jFkUme
	cQsuULwE3qL4Uenulc3Bppf6ihK24ZDQ=
X-Received: by 2002:a17:907:2d9e:b0:c56:9055:25d7 with SMTP id
 a640c23a62f3a-c56905527b4mr74736166b.15.1797439066775; Wed, 16 Dec 2026
 08:37:46 -0800 (PST)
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
From: Yosry Ahmed <yosry@kernel.org>
Date: Wed, 16 Dec 2026 08:37:33 -0800
X-Gmail-Original-Message-ID: <CAO9r8zM2iA0x8yHbpW+3=6bO0=E0QQ_Ka2n+uDUU-w68db1hhw@mail.gmail.com>
X-Gm-Features: Aa3M54q6ozjYwSb4dQpgVkC4w1Z27lq5VAQG9wex1u1oTI_sWi9KSeZGnPZLTwc
Message-ID: <CAO9r8zM2iA0x8yHbpW+3=6bO0=E0QQ_Ka2n+uDUU-w68db1hhw@mail.gmail.com>
Subject: Re: [PATCH] mm: don't disable IRQs for swap cache removal in __remove_mapping()
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
	Vlastimil Babka <vbabka@kernel.org>, Kairui Song <kasong@tencent.com>, Nhat Pham <nphamcs@gmail.com>, 
	cgroups@vger.kernel.org, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Meta kernel team <kernel-team@meta.com>, 
	syzbot+8c0d16449ca24f4c9d82@syzkaller.appspotmail.com, 
	Masaharu Noguchi <nogunix@gmail.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 7:45=E2=80=AFAM Shakeel Butt <shakeel.butt@linux.de=
v> wrote:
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

LGTM, thanks:

Reviewed-by: Yosry Ahmed <yosry@kernel.org>

Aside: I also wonder if shmem_replace_folio() should be disabling IRQs
while locking the swap cluster.
