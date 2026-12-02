Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204554;
	b=uqEEtBWYqg8YFXGkuhRH0wBQ4PRGSGgXxjB2ImZ1jL/+cNAp8Gfk2aa7PHqZJvK7t7je
	 o9uXCns6LB6ggzcfcw0JHSEJ5CRt/8/QutYMMteIZigwRVR0X1lRQxJsXsPxzuBmWDpof
	 UfcQDITbJXMF54so+co6XOyu1Jse8nWgzp90zQsYlvvS+1zIiOx2Aw/v/4OimG9oI7Oo3
	 T4Qo5I0+dux1sI3xApX7P1Xfi35LuzMiUUjWHw9g3ZLTaTRulbfkqWTmj3Ge3nDbw401k
	 ts7LXKd7FVhCbcg2yMLlpKdmKzBJ3VH4cwQ8pUg8MNxhi7f+/t16lRuyfOYDn66JgbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204554;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=6x1YPe8o5YcqKC9fFHwZdJR0V2GcLuVx+7FtSHovUnM=;
	b=JS5wRQ++oFwyCrbxo1tFRe92KcJiL7AdSb7cSTlOFxQkVgM85oWnvzconf5l1ygeebha
	 jrsKCZvaYkrb0nOKUtmzF5dKzWZsL90xiORTYJAViyRHqnnMoYKdR1tJcS8mZW/kYGaVg
	 2vGdTjBwDXKXxJ4jYX0aFv1F9cA1hesejU7oImeo3ns6WpHghip02kZMv1uAPKkQz3CJf
	 7jHexMIj/pLNkwJeAIh3lK5NicTz0/CYY1r+iOmxKoOG9IfKTiz/A6UwKHPIUQPdbSYYZ
	 OZt2ue/UD1QWC16vkSV7juS9yxynx3v6RZR3LJMvoZJf03eGjzXwbdp0seCMgMG+njg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=k63O49h3;
	arc=none smtp.remote-ip=115.124.30.118
Received: from out30-118.freemail.mail.aliyun.com (out30-118.freemail.mail.aliyun.com [115.124.30.118])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6A79606A322
	for <linux-rt-devel@lists.linux.dev>; Wed,  2 Dec 2026 09:42:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6A79606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=k63O49h3
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796204548; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=6x1YPe8o5YcqKC9fFHwZdJR0V2GcLuVx+7FtSHovUnM=;
	b=k63O49h3puhowymSP5/HIA0Gj55Fe0In+leY5foFadauqXQfCRXIrbpDl5qX03RzYxmCYRxiAxj83tF1+XRhxPslPW5ecgIn+FVgRcuARvAS2UAuXXHKcy9/eGTZABJEIDzGnHtPDQz3SdM+H7YwiOhgqCccLqtC6JjuaTj+4DQ=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R311e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037026112;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=81;SR=0;TI=SMTPD_---0XG9R0E._1796204540;
Received: from 30.74.144.133(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XG9R0E._1796204540 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 02 Dec 2026 17:42:24 +0800
Message-ID: <c627f633-f922-4b8c-ad90-78e0fcb825fb@linux.alibaba.com>
Date: Wed, 2 Dec 2026 17:42:20 +0800
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 12/32] mm/khugepaged: check PMD support with the folios
 locked
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Hugh Dickins <hughd@google.com>, Andrew Morton <akpm@linux-foundation.org>,
 Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>,
 Michal Hocko <mhocko@suse.com>, Kiryl Shutsemau <kas@kernel.org>,
 Manfred Spraul <manfred@colorfullife.com>,
 Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>,
 Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>,
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>,
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>,
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>,
 Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>,
 David Stevens <stevensd@chromium.org>,
 Kefeng Wang <wangkefeng.wang@huawei.com>, Alex Williamson
 <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>,
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>,
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>,
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>,
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>,
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Dave Airlie
 <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Hagen Paul Pfeifer <hagen@jauu.net>,
 James Bottomley <James.Bottomley@HansenPartnership.com>,
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>,
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>,
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>,
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>,
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>,
 Christoph Lameter <cl@gentwo.org>, Roman Gushchin
 <roman.gushchin@linux.dev>, Sebastian Andrzej Siewior
 <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>,
 Steven Rostedt <rostedt@goodmis.org>, Alexei Starovoitov <ast@kernel.org>,
 Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>,
 Shivank Garg <shivankg@amd.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>,
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-12-f66094116801@kernel.org>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <20261129-fixes_core_3-v1-12-f66094116801@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 11/29/26 6:06 PM, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> A collapse that races with chattr +j on an ext4 file can store a PMD
> folio in a mapping whose maximum folio order no longer allows it, as
> the maximum folio order can change once the page cache is empty.
> 
> ext4_change_inode_journal_flag() empties the page cache and then lowers
> the maximum folio order under the invalidate_lock. But collapsing only
> checks early, in file_thp_enabled() under the mmap_lock, and
> collapse_file() merely has a VM_WARN_ON_ONCE() that the same race
> triggers:
> 
>      madvise_collapse()                ext4_change_inode_journal_flag()
>      ==================                ================================
>      mmap_read_lock()
>      file_thp_enabled()
>      mmap_read_unlock()
>                                        filemap_invalidate_lock()
>                                        truncate_pagecache()
>                                        ext4_set_inode_mapping_order()
>                                        filemap_invalidate_unlock()
>      collapse_file()
>        page_cache_sync_readahead()
>        xas_store(new_folio)
> 
> Consequently, on a nodelalloc mount, a write fault on that PMD folio runs
> out of journal credits, resulting in SIGBUS and an ext4 file system error.
> 
> Let's fix it by checking again once we have the page cache folios locked,
> stabilizing the maximum supported folio order. A MADV_COLLAPSE that loses
> the race now fails with -EINVAL, like one that starts after the chattr.
> 
> This has low urgency, as chattr +j requires CAP_SYS_RESOURCE.
> 
> Fixes: 8a088263a097 ("mm/huge_memory: remove READ_ONLY_THP_FOR_FS from file_thp_enabled()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: rework code; adjust comment and description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---
>   mm/khugepaged.c | 26 ++++++++++++++++----------
>   1 file changed, 16 insertions(+), 10 deletions(-)
> 
> diff --git a/mm/khugepaged.c b/mm/khugepaged.c
> index c25f732f2bf84..091e4136ba037 100644
> --- a/mm/khugepaged.c
> +++ b/mm/khugepaged.c
> @@ -2300,13 +2300,6 @@ static enum scan_result collapse_file(struct mm_struct *mm, unsigned long addr,
>   	bool readahead_done = false;
>   	bool any_non_shmem_dirty = false;
>   
> -	/*
> -	 * MADV_COLLAPSE ignores shmem huge config, so do not check shmem
> -	 *
> -	 * TODO: once shmem always calls mapping_set_large_folios() on its
> -	 * mapping, the shmem check can be removed.
> -	 */
> -	VM_WARN_ON_ONCE(!is_shmem && !mapping_pmd_folio_support(mapping));
>   	VM_WARN_ON_ONCE(start & (HPAGE_PMD_NR - 1));
>   
>   	result = alloc_charge_folio(&new_folio, mm, cc, HPAGE_PMD_ORDER);
> @@ -2542,9 +2535,22 @@ static enum scan_result collapse_file(struct mm_struct *mm, unsigned long addr,
>   	 */
>   	try_to_unmap_flush();
>   
> -	if (result == SCAN_SUCCEED && nr_none &&
> -	    !shmem_charge(mapping->host, nr_none))
> -		result = SCAN_FAIL;
> +	if (result == SCAN_SUCCEED) {
> +		/*
> +		 * A filesystem can lower the maximum folio order only once the
> +		 * page cache is empty. Recheck now that all old folios are
> +		 * locked and still in the page cache.
> +		 *
> +		 * MADV_COLLAPSE ignores shmem huge config, so do not check shmem.
> +		 *
> +		 * TODO: once shmem always calls mapping_set_large_folios() on its
> +		 * mapping, the shmem check can be removed.
> +		 */
> +		if (!is_shmem && !mapping_pmd_folio_support(mapping))
> +			result = SCAN_FAIL;

I sent a patch[1] earlier to clean up the shmem comments. While you are 
touching this part, could you remove those obsolete comments and check 
for shmem?

[1] 
https://lore.kernel.org/all/12bac4614aa4b37490e92051d484f4f2cb215076.1789701677.git.baolin.wang@linux.alibaba.com/
