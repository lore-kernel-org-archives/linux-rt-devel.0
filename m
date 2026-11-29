Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795984059;
	b=pi6ElcMT0d6OXMomUuItwgnLB9TPRIEhlIVn4178Z6ihrIB/OYafNiZnwuOrytw0l9no
	 mUWvFEVNMDd0Fdi2RJb0JXQU8R8Wd5RkiIq+4l+nWJizvflTgUPTLsBIS8knWL/zIFH34
	 fSx+j4pSmUC9v9zygBxHU/tZwItLDkKTlVY96E2mb6jkkfXyfBObi4RhjXDAU/hhf9mAB
	 qjTZQbcN8tZSNpEo5oae2PaNrtmxOqkPs/oy9f4v1oMvbBJU4wuM7Dxtn83tNU87OrQ8E
	 oE0ZVO7jl2kR4yMMnwSfRhOXMztvQWfNydaqQEO7QlXl29cjXRQecH1JD7xVZuTosyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795984059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=pz0RoovWdgJVNv2mmvUyP0sFoWm9M8dVqjIscbS25F0=;
	b=IjDLm7dzATbTrJJRykyR/MCIiIvuce6MUjFj8HunQmRZlQaOrCOXuC+wBBCEdXum7K3R
	 6azd0UwF7yDz/hVdQbaKRrlvb2JV8b1EI/4OXXzc+FCI7q+6+ljQwvBOmrJOwS4rgKl1G
	 ZF0gPxyK7prGPVqggtenZD9mowOJsvqsRH6ZcyCctNyZG7WwrfAyv5MF/ZpQg9WqKtZJX
	 I1tkK1nks1taaLBx09EOozOR7ezxpSKM0zFWX8txNCeX6BI9+wZHGUKuGrg3e8zTG8dKa
	 5gTilCB+SYleO0Z+JPWUTo2dJuhaYPRnqERfaXe85S3bWTW1X2OUTxu+EsvovZlaApw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zG3+61ux;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFB09606A32C
	for <linux-rt-devel@lists.linux.dev>; Sun, 29 Nov 2026 20:27:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFB09606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zG3+61ux
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso4444613f8f.1
        for <linux-rt-devel@lists.linux.dev>; Sun, 29 Nov 2026 12:27:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795984057; x=1796588857; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pz0RoovWdgJVNv2mmvUyP0sFoWm9M8dVqjIscbS25F0=;
        b=zG3+61uxDO2NnBktKgH4HBYaDr0m4aGg9WNQ0sZdtkSG94x/8YtQmf95sctIJqNhEf
         grOcN9XOUvC6+KdHXtlgEc1ziO2HnbSLt2V/tq2PRkE8GvMfE2sxuYCJEgg0mufRBfE6
         PSZ8zH2/DxGO1w+5xr7GM+gBRWLg3ezwrr5JeN4ZYUbickX4dcwFwdZKVc+gD8A8ZHJG
         i4xZi9j4K+ZnR7nhkHMYyAabpFO/wtsFVSGm5JbPnr7p53CKb5AM5ms2A/2ScdYrxkfu
         qZ/Ocat4JdVGG/hrBifyyAQoFR0rMhbv3iLUNUjcyqL8fhhjJd30cvWwTyRI1+c0fSMo
         iQAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795984057; x=1796588857;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pz0RoovWdgJVNv2mmvUyP0sFoWm9M8dVqjIscbS25F0=;
        b=P/aC+MKjUJXuxhDfj0XBUVp72qNm3hFHlLgQkTnDMmZKn7yy0xA1Sysihg9DWJA7GD
         ci2b8pjpHbMDaoIyIV4ZBlflm5CHT+mS+pqjjaYR6O/H/8tkWSpFjIWr5d73AezMemfM
         lFkYNwpLnnQrQvtvcrYQYfRFh4CeC8Ktn5GjZeFlmFcmcpDwzIBycBuf+TyFZD39f046
         dpplr6y1Pd/ire/1uoaV+drDtYDORno93tCysCy2IN+hJOMFC25L1jr2Cwesx+4UHjP6
         sYmj59MBYHWuaTv+1jZ6VDXglzyNlI3HNhPrpc0cQUBmV5OXMTwC247tT7CMvwCqMie5
         RTSA==
X-Forwarded-Encrypted: i=1; AL+hErHuBMIvsgDeI/oDNM1DNGcRn1e3chTkXuskGfRDnIJ4j9iHHPIYWB1ZfeR0i9fZU/SAIOx/A+CkHHy8GJZQPQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z8evZhcB2VL34OkR7wePCKfcIRjv2krZ+4afkbDT18cvIXcMjh/
	ypBpMUNK98s3IkJSPc+msgj26a62VYJSdyDkopFCqGKykuQPGC13wmxA
X-Gm-Gg: AZFdTZdH0AZ+mrSSoarRw1aclyket40tZmNcMIb9LF+fHtPtrl3Auv6p1Nw4UZYDr2+
	ycV+khdTJzqFrak+ybhOcM6JF0ytgMjA3gMgIKKG3yWfasxyNyX/hWsjdm5mqT6eUsYkhOcPZwO
	/LlyexryJdiFVaB7W4pAoyneAeSeDD7fiG8xpNqTbSWBcqamBA+tktGK6qqVIvNlbvzU78HKXcQ
	U2auAliXvcyfyiiDOtnfOorHl7FifQCgkuIuPJQ9gVthKDR6ML/pfy8V1IKw8Xp4C2aP3ehRmBI
	NQHRPLSZh5CrtwXqI9KXp1fBh+/dZhBHlYfxoFQpyQCO93c6GfVHjZqL+1Mj2tKVlnHqTkqa4TM
	UeJ/tS1hrNwYsRB6bvkfhpm0V6lEBt0wsB5BSaCu23QVY7Ecy+RIHsj+TasVjiEOzZAUmMlm4rh
	H8nKU37xa6oa8s2ypwpS/+255NVLgc8XT6ATnGfRxgb7U2PDCIWUNVuGugpXWeJbCUFF9aIR0B2
	0sPjAsQUsTsjYpTiistndQN1rzrtiAlbHy4wBq+9SKRcyGaq2NNOsGps2KNFPJOde2iMkTcF7lb
	HvRYjTxalnEKypwosR3OGsje5sNN7XS4fUrVooO0bBk8Iw==
X-Received: by 2002:a05:6000:4211:b0:4bf:35cf:ba89 with SMTP id ffacd0b85a97d-4bf35cfbaf0mr15953567f8f.19.1795984056930;
        Sun, 29 Nov 2026 12:27:36 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm69136700f8f.24.2026.11.29.12.27.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 12:27:36 -0800 (PST)
Message-ID: <a3e3424b-194c-40a1-8106-735f3fde16de@gmail.com>
Date: Sun, 29 Nov 2026 21:27:32 +0100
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
 Hugh Dickins <hughd@google.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Andrew Morton <akpm@linux-foundation.org>,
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
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261129-fixes_core_3-v1-12-f66094116801@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/29/26 11:06 AM, David Hildenbrand (Arm) wrote:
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
>     madvise_collapse()                ext4_change_inode_journal_flag()
>     ==================                ================================
>     mmap_read_lock()
>     file_thp_enabled()
>     mmap_read_unlock()
>                                       filemap_invalidate_lock()
>                                       truncate_pagecache()
>                                       ext4_set_inode_mapping_order()
>                                       filemap_invalidate_unlock()
>     collapse_file()
>       page_cache_sync_readahead()
>       xas_store(new_folio)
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

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
