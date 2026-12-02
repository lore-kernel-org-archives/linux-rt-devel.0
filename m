Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200329;
	b=0a+DKcRfr+tdeIz7+z3I1VcRxGThGfNxuupHQ+nXNchdDG6xwnNCbrbyF0CN1XLuc65A
	 RSWS+O24z+hZExUstrirs6hmPeEtQMtPWXSa94q9tiy6HR7ijtor1QGGdmS9G09HtaQSN
	 /ee4H9tBfth5tYGepTD8mAQYG7liwQ8/EqvPslZQJmjZHZqn7dXylhjBraOpnM9OzwWis
	 xkAulgUktH5Lx2IY6yC7aDzqImqq0nSTVFfO7cbjDwhHDidYDGuh8sLzJk7bg+1Kekesi
	 Jl6AQ1nZGNCv5HfVSG+bTxKD6Tzdn78Lvvp34dh4ECBCLg37gMEh+btTZ6wYHNb8GqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200329;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=vJF2nULP1HV2KdgZZN4783ExZJRHxtgruPatlGfKziE=;
	b=XiTc85vphROFxvbNbdeGRdaIDFpdSNubzMsD3fwewwokhO9kNiyTpZ/kzkDsuWbYYUXV
	 BGSC9Mlg9enUP3aUy1xOcN2EoaziDoQZMrk1SxsoG6j5p/mjmeNq/yR65IdGB2/531ckO
	 jgRfCICe9BNtd0xISl5tPgPGfwsAn03L2VY5RKVbaWXFtmzNNTZqPk4B3wXZTfMdcwzfv
	 oGAM1Zo31/Qq16b7XxqZ/QNxUfdsErs+qNLbUG6vLQgYYf8pcN4qJCZ9NBUF5rpt5SrDF
	 sRRIttpSoRnUQzV5BUoaA0+lz+gbtxRFX9ahnAfDlIUDnfM6hffo8x3YJduxCGs/vQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=i0UGO+EG;
	arc=none smtp.remote-ip=115.124.30.113
Received: from out30-113.freemail.mail.aliyun.com (out30-113.freemail.mail.aliyun.com [115.124.30.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A90B3606A339
	for <linux-rt-devel@lists.linux.dev>; Wed,  2 Dec 2026 08:32:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A90B3606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=i0UGO+EG
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796200321; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=vJF2nULP1HV2KdgZZN4783ExZJRHxtgruPatlGfKziE=;
	b=i0UGO+EGtAqqHhwqMJOVIaIgnIrOTN73oK1q0N+h62R4YZEdz8ErY56Ie1B9IoewbdEPevfa1jYyj6oeUofFmz4Iwn2mYjZrUs9HGXCUPPXk5ujb8/7JkRk31Lq+zhTVJurJRHQIZ20xn7uTt3J3xOnoKftrNLyi9qTJ5e4L+0E=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R921e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=81;SR=0;TI=SMTPD_---0XG8XEoq_1796200313;
Received: from 30.74.144.133(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XG8XEoq_1796200313 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 02 Dec 2026 16:31:57 +0800
Message-ID: <bd785a68-6240-4649-8ac9-86f7a4c601b0@linux.alibaba.com>
Date: Wed, 2 Dec 2026 16:31:52 +0800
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
Subject: Re: [PATCH 04/32] mm/shmem: fix commit limit bypass with very large
 shmem sizes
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
 stable@vger.kernel.org, Chris Mason <mason@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-4-f66094116801@kernel.org>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <20261129-fixes_core_3-v1-4-f66094116801@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 11/29/26 6:06 PM, David Hildenbrand (Arm) wrote:
> VM_ACCT() uses PAGE_ALIGN() on a loff_t, a signed type, which overflows
> for sizes in the last page up to LLONG_MAX (MAX_LFS_FILESIZE on 64-bit).
> 
> With the default shmmax and shmall, userspace can trigger this through
> shmget(IPC_PRIVATE, LLONG_MAX, IPC_CREAT).
> 
> Consequently, the resulting negative count makes __vm_enough_memory()
> succeed and lowers vm_committed_as such that it will go negative. This
> effectively disables the commit limit with vm.overcommit_memory = 2 for
> as long as the shmem file exists.
> 
> Let's fix it by avoiding PAGE_ALIGN() and just using DIV_ROUND_UP_POW2(),
> which cannot overflow. We now reject such problematic sizes with ENOMEM,
> like any other size above the limit.
> 
> On 32-bit, VM_ACCT() can still return numbers that don't fit into
> the long that __vm_enough_memory() consumes. However, only ftruncate()
> to 8 TiB or more, through an fd obtained via /proc/$PID/map_files for a
> shared anonymous mapping, can trigger that, which requires CAP_SYS_ADMIN
> or CAP_CHECKPOINT_RESTORE. So we'll leave that alone for now.
> 
> This has low urgency, as it only affects systems with
> vm.overcommit_memory = 2.
> 
> Fixes: 09cbfeaf1a5a ("mm, fs: get rid of PAGE_CACHE_* and page_cache_{get,release} macros")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---

LGTM.
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
