Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796351374;
	b=HpMkEYLwTMr0Y9UUNI67Qq17rfJoU9xg2jQr1wfYTNzKS4ER453jPm0XNS/aXdSS8hb0
	 93EsLdbGiInO6//Afek/IZXj9l5n6UrlBnqiKXAYFTVp4BlaksGP7Sr0sfzd5hD+Uuxkb
	 Y1A1Hjieptn7Blafu0BAysxZUtoT/BNMeuuJ+6dYXAbfaMvRpGWtVoXKX0DQHgtth4W0x
	 Wrs4d241jOd6DiyOs2WBUCyma0unZtu7mdUkBSETyFIlnhh32l/57OLjzZblBT2LQsl+K
	 f0kHvG/5P91FzzOeUUUk+qCbhKjKYbcgSWDCaqxQCDLACo8Uuxeu3bM0wojIofrrk2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796351374;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=mIvOkr1in5rKZLFVQijvUfqf7AyTXZaEUDOCcmEA3i0=;
	b=b2aNuoKefo2oMSqE6beObtXnxiVPH/HT0MtkNLHiPTzXajBGVPAw98dHWOfzV2FhS3uZ
	 z6VnBLbOgMxsUyHjI77tZCGcHtY8UnUhS4WfxBsU63n41fCU1ZV/xy5iDNt8LQjB1WwcX
	 0jWwhYHCeAxqeMcsRiUCId1Uxxwf6sqNoRXOZzX9dS1EUgd0Z+ntCj9T7dCZWUlvVWk+A
	 T38vJ1LE8ai7XqrGVveFoLfLyD2b3T8QXEjySV/+cpsvwxLZ88BaPaM2JrNYyssfuV+g/
	 wye+FNshBUQfsfGzVFO3CyPHUZDWYdN6eztsmr3w87R70fVCS+OC+y7ywcMX47u+M3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FhQSidL6;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6554E606A322
	for <linux-rt-devel@lists.linux.dev>; Fri,  4 Dec 2026 02:29:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6554E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FhQSidL6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=mIvOkr1in5rKZLFVQijvUfqf7AyTXZaEUDOCcmEA3i0=; b=FhQSidL6EeIU/Qr7LkTl0NQ+qe
	LYMbVJnghpmtV7zPvq05M397m5Wiw0XroVOYpOs3ZkL0fp83JHWf9NCWkUMhP/vHcj5UYTrEID6rn
	zAwmTeCP2Edt82vg34Au5kl8UNeg4k9lpkUQgEEEKrdeLvgTFtiK4s35DZByC5wuUF4P0h1dwNI+Y
	0uBlTx0zBH6nFb/bbKsXP8RBje8GSrltaaO1Ec1q34fkl2ZI2J1PK2GunPaHovqSGqyrEVOjzdlXl
	WNK49Z7qDU64wrlYYkFPfqEV3U8p0FpdYH+021kFJbNHFx/Q8kDj+yrcznVyOhqsWfY8fGHhn0xU5
	LenY7msA==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJ2v-0000000GQPg-2yjS;
	Fri, 04 Dec 2026 02:29:19 +0000
Date: Thu, 3 Dec 2026 21:29:11 -0500
From: "Liam R. Howlett" <liam@infradead.org>
To: Suren Baghdasaryan <surenb@google.com>
Cc: akpm@linux-foundation.org, david@kernel.org, hao.ge@linux.dev, 
	vbabka@kernel.org, hannes@cmpxchg.org, brendan.jackman@linux.dev, ziy@nvidia.com, 
	bigeasy@linutronix.de, clrkwllms@kernel.org, rostedt@goodmis.org, 
	pasha.tatashin@soleen.com, pyyjason@gmail.com, usamaarif642@gmail.com, linux-mm@kvack.org, 
	linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH 2/3] alloc_tag: do not leak module tag areas when
 removing them fails
Message-ID: <2khpoan5dnmkx4iqlefg6ggyzce5rmw4z4k2adonx33auucawn@utrcbxrp6xbf>
References: <20261204015630.4095988-1-surenb@google.com>
 <20261204015630.4095988-3-surenb@google.com>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204015630.4095988-3-surenb@google.com>

On 26/12/03 05:56PM, Suren Baghdasaryan wrote:
> release_module_tags() removes the area of a module, and the padding in
> front of it, from mod_area_mt with mas_store(&mas, NULL). Storing NULL can
> merge the range with its neighbours and rebalance the tree, which needs
> new maple tree node allocations (with GFP_NOWAIT) and therefore can fail.
> If the allocation fails, the area stays in the tree and still points to
> the module that is going away. The maple state is left in the error state,
> so mas_prev_range() returns NULL and the padding is not removed either.
> If the allocation fails when the padding is removed, the padding is
> leaked.
> 
> Use mas_erase() to remove the entries. It retries the allocation with the
> tree lock dropped and cannot fail. Dropping the lock is fine because all
> the changes to mod_area_mt are serialized by codetag_lock. Marking the
> area with unloaded_mod replaces the entry in place using mas_store()
> which does not allocate and therefore can't fail.
> 
> Fixes: 0db6f8d7820a ("alloc_tag: load module tags into separate contiguous memory")
> Closes: https://sashiko.dev/#/bug/linux-55c2bd22-02fc-49f6-9ee7-e43117224340
> Signed-off-by: Suren Baghdasaryan <surenb@google.com>

This works.. but mas_erase() will drop the spinlock and reacquire it.

If you use mas_store_gfp(&mas, used ? &unloaded_mod : NULL, GFP_KERNEL);
then it will retry the allocation with GFP_KERNEL after a GFP_NOWAIT.

The mas_erase() will use __GFP_NOFAIL, so it should always work.

I'm happy with either way.

Reviewed-by: Liam R. Howlett (Google) <liam@infradead.org>

> ---
>  mm/alloc_tag.c | 14 ++++++++++++--
>  1 file changed, 12 insertions(+), 2 deletions(-)
> 
> diff --git a/mm/alloc_tag.c b/mm/alloc_tag.c
> index b4e55bbf57f6..7c12053445fe 100644
> --- a/mm/alloc_tag.c
> +++ b/mm/alloc_tag.c
> @@ -1087,10 +1087,20 @@ static void release_module_tags(struct module *mod, bool used)
>  		used = false;
>  	}
>  release_area:
> -	mas_store(&mas, used ? &unloaded_mod : NULL);
> +	/*
> +	 * Replacing the entry in place does not need new maple tree nodes and
> +	 * cannot fail. Removing it might, and mas_store() allocates them with
> +	 * GFP_NOWAIT. A failure would leave the area reserved forever, with a
> +	 * stale module pointer in it. Use mas_erase(), which does not fail.
> +	 */
> +	if (used)
> +		mas_store(&mas, &unloaded_mod);
> +	else
> +		mas_erase(&mas);
> +
>  	val = mas_prev_range(&mas, 0);
>  	if (val == &prepend_mod)
> -		mas_store(&mas, NULL);
> +		mas_erase(&mas);
>  out:
>  	mas_unlock(&mas);
>  }
> -- 
> 2.56.1.987.g2ec0ab4260-goog
> 
