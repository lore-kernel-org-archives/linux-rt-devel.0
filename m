Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796623257;
	b=sagzfXwjS5GEv9g9Xov5/RMbjahUK4mMfWQ3f6Ap7YKk/dX64Yr4bBhZFAXRMcgapjyn
	 WNhtCraAI7RP0eezfUps2KAFGu0TEhePSDRqiFGTXmpV38KpNclajkMgj6scxvwd97CHl
	 8gdB1AH8kjO0Ey3WQWcmAZtOO/9S0WJ5ObLAVlJS6tD/Ud4dw2+quIAp/UEKvOllXW22o
	 aqNmLUJMmDRdS7su3laR+UNvmejxD4xHnM/G145o/aNQGW00Egf9ujA+0jCFEaOoRcL0K
	 /1L52pfrC5Mmls0k1hlqdolW5DEFUrsnxnypavdvr93+2FHJd/zxvVc6KbmTHikSvJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796623257;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=R5h443m9htFyNnluq05rDW5sp3XorBBdgcvTA+YMlFE=;
	b=tAnqhFrch2qRJX0GW/Bdys+4Y61ag2Hu/fjA+jy6144ZweBWcM0YZVOAmcJPt9K3I20v
	 p361Ixol8/m9dLdV1n6VT+jocBufQbxITv+ZWMIlIkEW99BCsNVHQICf6rp8HjK4+2La6
	 +NIflV+eixhDccLbus/6/pV9cryCQL+HBa7tvzjfKjns+HjyManTyMSag9S1fal/rZbGh
	 6wdjQncBztTeYB6HXr0cUx55zg8M0ggmQa8XRi9L/60mQt2g+T20ew3cTxLXacd9HMK4Q
	 EOP5bJfi6xGLlvzxpD55B7UtDZqsQug+P4PhSdHvvDepX5mQkp4O0ggTXVYAjyrZdiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=oxHjBj4D;
	arc=none smtp.remote-ip=115.124.30.133
Received: from out30-133.freemail.mail.aliyun.com (out30-133.freemail.mail.aliyun.com [115.124.30.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9CAD606A321
	for <linux-rt-devel@lists.linux.dev>; Mon,  7 Dec 2026 06:00:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9CAD606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=oxHjBj4D
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796623245; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=R5h443m9htFyNnluq05rDW5sp3XorBBdgcvTA+YMlFE=;
	b=oxHjBj4DZqdnUySsER7bv73ADrMzf6JD1I2Sy/ghxUJGUHs0nXXmRrTh/9L5RKU5nuoJHtuxdasPYrO2pJoEvaO/mjCjsx2EGX58VaqvdMztQLlMJaP2B4Gy0qrdRHLnrQB5BJ7U1ZX/nxcENMEsEh05ictZ01TbGzApEimavAU=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R661e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037026112;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=82;SR=0;TI=SMTPD_---0XGOyQBW_1796623235;
Received: from 30.74.144.138(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGOyQBW_1796623235 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 07 Dec 2026 14:00:41 +0800
Message-ID: <9a082986-860c-4b46-9f87-00b04cd670e7@linux.alibaba.com>
Date: Mon, 7 Dec 2026 14:00:34 +0800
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
Subject: Re: [PATCH v2 12/31] mm/khugepaged: check PMD support with the folios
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
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org,
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
References: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
 <20261204-fixes_core_3-v2-12-9aad65727632@kernel.org>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <20261204-fixes_core_3-v2-12-9aad65727632@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/4/26 8:50 PM, David Hildenbrand (Arm) wrote:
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
> While at it, drop the shmem related TODO+comment and just check shmem
> as well, as proposed by [1]. This change was made possible by
> commit eb92d97f7e6a ("Revert "tmpfs: don't enable large folios if not
> supported""), which went into 7.2 along with the commit we are fixing.

Thanks for the cleanup. :)

> 
> This has low urgency, as chattr +j requires CAP_SYS_RESOURCE.
> 
> Link: https://lore.kernel.org/all/12bac4614aa4b37490e92051d484f4f2cb215076.1789701677.git.baolin.wang@linux.alibaba.com [1]
> Fixes: 8a088263a097 ("mm/huge_memory: remove READ_ONLY_THP_FOR_FS from file_thp_enabled()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: rework code; adjust comment and description ]
> Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
> Reviewed-by: Zi Yan <ziy@nvidia.com>
> Tested-by: Gregory Price (Meta) <gourry@gourry.net>
> Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---

LGTM.
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
