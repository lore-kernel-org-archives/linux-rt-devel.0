Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796247674;
	b=UCniBMH2LVw2wzLyhf19SimTv/KwDlPLLIjr4nNOAo87GTTQ7uVbW3uEcsy1EKwowBeP
	 Ltl2GuXPUDtNKJXSLvg4mYz51zOCSH1xmFP9QvFqZmRlqbg+6ERyLsnio0R8mbwIU3AoA
	 cYoCnXh+idXABpZ+X4ajJRtNJ9YUN1bsD53UxTTKaMjsJ7i3kMdd8wbLyqf42XdX/KwtB
	 ac+xFQ8aYo1B6l5v33glgI/7Nxzh7l6hJweP82c+6gR333F8zKK153EZf8lJcXZcB60kq
	 VnwC5BWMGruMyJbfijwNnCaYKzZkbfnbiLLpcPOqB6i6GuTDlC1Rw9DGcrTMcWj0jNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796247674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=hSaQpShxk9EjCSZ2FBbLHl2g/kWDCJGAwav2ziMcQ1E=;
	b=pktQVQUcxPb/r1wdHAXM8IF1onIKSFeX1+kjDJvXwTXEcjpurk+63wuYiwZTZauMcuyp
	 NYu2t0fRl5l73dewjfpkPoQ3l5TRbz8+j5+xmFTJzgJp4+EKUJ8tmcTVYbyWPGRKm7VT8
	 V6THtxj+EHvzXwAMussYmSYEsBC+1eitGZVh70Ii4aMN02MsbllrgKs0JO6jdX/o/2Pjm
	 8sbKn68VparU7AD9noAK/NxvxBwiQ95pq0n40QsPtkx9CMK9hw7AAgA531vRT18UooisB
	 d6LcnUEyhjC947OLYRjhN7e3lJ0Lsugv1O4+eEQPWP+NUqcKL3stPbkMipepVk6+Q7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b="gQz8bx/M";
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48ED1606A339
	for <linux-rt-devel@lists.linux.dev>; Wed,  2 Dec 2026 21:41:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48ED1606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=gQz8bx/M
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-94962d80d34so757157385a.2
        for <linux-rt-devel@lists.linux.dev>; Wed, 02 Dec 2026 13:41:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796247673; x=1796852473; darn=lists.linux.dev;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hSaQpShxk9EjCSZ2FBbLHl2g/kWDCJGAwav2ziMcQ1E=;
        b=gQz8bx/MFPoe3pGjB8EwUchDXZEkTgHbcgrCedHcvRmSz9IQ4r4Rft63HBKzK2dO2W
         KKbOm3T2sQAXPh9RZY+AbM7aekiHLtxKfOoKikGBgxkDD4dBgHOhxSLEkM3nN7CDgiDC
         oqmLc0Fw7mdWNz+Syaby7OBzaRcgFdDZocsULx2eigQd2XuVqj+u83IT6M7HHMOV+2ki
         HEOyOhVmlSvsF26hqiq8VjTC3AUxJuQMKVtng8ExNbIuIK6IFcwNqiwjQ4rh9ZyIBJNn
         Cx4GcIWXUoRaPIJF2K/R/vB6Wxyf7Zhp+QCf4Z9fk/WNCLa/HR12lL0q0JmMU/pkzXVd
         A+3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796247673; x=1796852473;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hSaQpShxk9EjCSZ2FBbLHl2g/kWDCJGAwav2ziMcQ1E=;
        b=cmd3xwx0XPgvEr6Vp7OLjCmWmFX47+gye97N1IFPRiDpurvHSeKuWdIjgG6NIFbrFA
         I0SN5lvMNGD3MyVXhYFu5TxrimU8f069ISgRjDPGLp9c0T81tJzvHH78eAYYqOM3ufav
         AgWN+vEBvsINy14Jb0fSMAfGGs3JQxk9xxx1T9JS5cxpjXgHJEIfQe07nJBnu6jN01xM
         uI4ux5y3cswMAZbtJdTjyxBxme2+4et0MTA+P742jFpMTGTeNAB0xDXOW1QsQDgiekFj
         9G9fjUBqiJDACNBM7Xa4xIb8l0LHSH3EucHLR4WFrUJptUL7IWun8bEPi4x/lKj7QOVt
         M/6w==
X-Forwarded-Encrypted: i=1; AL+hErE8qd4VvG60rGNYkpwBaOr4jTUGvV9UC4drtFfs2EREHb/lQcI+d+jbf2CvhHosPlycbvCmNI4GMe3XGOTYRw==@lists.linux.dev
X-Gm-Message-State: APuU4Z/hwTrn+MpFyya/94BiHfg12Mq9Bq/s4waubYlDbQbacuQ1FKkq
	tXzhvDImtwsCOsnfllI1Xl8DbJ33wP3o8T+d31f+NMdfFj3wFrkLo9mfEqOy9P4Ak5c=
X-Gm-Gg: AZFdTZfF85PgEVGjr/cccvchYl/IF1psa+O+CtWtXaaptfzQ7aZJcMUA1MZysf8a84E
	nJ0fT0MLvZPyh5KCaSTqNBZY7ruKPe6RrD5TNXW6e+uhWsf0nl3rdg5Xto29RLw8TneRa6TRfrD
	R8cn2eL7G/WNlGB93T3z3G3IMswWNcSBRkDp5fZxKMKoFGNpUNlSNHOrAjcw8hH293sfMMwXiC7
	UBTUt852anX3tMXyWgwS6vGsdohOKWZgXdlueN8Oa9zKZyvc0xtW7MiiqZ8unKyNwMsXVtteZ09
	7U30stg1IG45AyEmBnhFiItYgNcLaDnIP7OunsJN+/uX8MfWOqcLS+EWvwrX5buLgqrImOAhRo2
	zEDh8WVJ0xYZeRvtsg3WBYB71QXumDAeHtjqfkgPb17oOJTGRNQcCiFAVuRVhkCWwxN1TC/tEjU
	xJ9hpevs+CxGdgTfW215pQY6I3r0kzAgWDZuq6/1Atm+jo3MGgGQTv6dI/aGtqR8vNBucvBf30a
	Q5ITCjcsdZITi1dgXigHrQBsg+Pgf7EvYdSzreuD7/0mLMpCa4WfJEDTbT0zl53s8DRD8EMMz6B
	mwhZccBFtMH4lYIIB6on7pWQf0nwrE/bbFh37MhZdN79R4W4VDaNZPrYuPsuyaFuVI9Zw7v1cxv
	o7FVY86lo
X-Received: by 2002:a05:620a:2b9a:b0:93c:62c4:e2e2 with SMTP id af79cd13be357-949ba8246e2mr7380654085a.12.1796247673001;
        Wed, 02 Dec 2026 13:41:13 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb3bec3dsm3193207585a.23.2026.12.02.13.41.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:41:12 -0800 (PST)
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 12/32] mm/khugepaged: check PMD support with the folios
 locked
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Hugh Dickins <hughd@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, 
 Kiryl Shutsemau <kas@kernel.org>, Manfred Spraul <manfred@colorfullife.com>, 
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
 Kefeng Wang <wangkefeng.wang@huawei.com>, 
 Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, 
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>, 
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>, 
 James Bottomley <James.Bottomley@HansenPartnership.com>, 
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>, 
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, 
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>, 
 Christoph Lameter <cl@gentwo.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, 
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
In-Reply-To: <20261129-fixes_core_3-v1-12-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-12-f66094116801@kernel.org>
Date: Wed, 02 Dec 2026 16:41:10 -0500
Message-Id: <179624767073.2841792.12585377635940907983.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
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

reproduced the warn, stopped short of the SIGBUS but looks straight
forward either way

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

