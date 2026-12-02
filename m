Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796248541;
	b=3BKC7q1LuY3PRs67nUk6t+M1lLPYQ0RfEkXrH34IbLj7Zi2zXmO8Sa1OW9vhr9+HLaje
	 5FE9cAvnSpnksbCbec5yUVHO+yR0r8qhvBEqFHlP7OWFB1uQX1jdFmQRRTVz7yC1nJP9s
	 RlLgvC4jLk3fTi2v20uxyWZXLv+dQNuMO4dY9ebgrPT8heDapbgOAg+J0+Hq2acvc42Ax
	 AtDSMnXnA+Dj+t0rTeiEevTmvMZzntYDD5Cy5jps1JBUi/XW70F/ygTm4yIK93B5iG+9E
	 LvI6EQ20qIOQS9s9nH4MMh5YFg9smtiIAMWglPZAdby8Klj6SYoFziObRfAzrPRRE5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248541;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=0WuFIoaBrk/w5XMoxNVYnhTHgukuZO1X5H0KiqlEgmE=;
	b=vhIzwHUQvMV4t+L5K+1Y5S7BJopx3uF3oxt8WnWdoXH5PmFCmGSyohntTGk89N4H83+h
	 qmywHUU9FTAdx0t+yJ1lJ55YiwOC01v8OxgSek0PIUH2HyrnDCnt8n9nHNazCVkpZNwNP
	 58rZRl6jFxT53KSWLtD4Jp2mVGE14V0BptLWr1RkXSFb+GyfwYm/qirGNyLXeejr+hmAs
	 tNo0Y8ywRfJ0nj1nJn5mQ7zdYjwF1U/FW3rEMBfuqAGDLwH/DRH2LP3lYEuHgfxb6Ek3h
	 WJphtH4QY3J3KL+ZHnoj6iWPesuUea+xAPdN6Pcy981iMsNh2oy7Z5Q1qajU68HCIdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=jTgsIFp7;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D225606A33A
	for <linux-rt-devel@lists.linux.dev>; Wed,  2 Dec 2026 21:55:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D225606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=jTgsIFp7
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-94960131b30so1220298385a.0
        for <linux-rt-devel@lists.linux.dev>; Wed, 02 Dec 2026 13:55:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796248540; x=1796853340; darn=lists.linux.dev;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0WuFIoaBrk/w5XMoxNVYnhTHgukuZO1X5H0KiqlEgmE=;
        b=jTgsIFp72b9V72CuXazmQaI9cL1waG1q0JoEZdY8/oiz5oj427HTdx8isHTGIDI1E9
         FACzlp0f+A6tKAXF1YjV0ShR6y21AXqyc9rxYdYrG0SU4doWMoLFxwscxuOkU5jwZpem
         pTHN284+cM8YhQMkFp5nZmZVgTbqtgHQtX+UOg97VjxDJqSEgCSVAfPHLq51FFqni8DD
         sj6MuQmP79RohF9IEFSkUXV9Ytsi6vOsfjFyu5hi0ZVtecUFSkw/QM0n3L/TeZS9653a
         GFeYpXMcAr7sdvMq/tlVn4OKhUFEUUdRWorWAs+rz+EpT+fbt+MneBvtctOBbn3eE6HQ
         eTiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796248540; x=1796853340;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0WuFIoaBrk/w5XMoxNVYnhTHgukuZO1X5H0KiqlEgmE=;
        b=TV1/apqPb+dVu4b5bsKL7/Wcpg3vevEE4l8a5+MPDcS4c/jmFdLSq3ZIt/bTa72F5x
         49SiTsJP0Wh+xcLSOWXFWCkG1trHRPt6MTcwycEN1Kd0QlkHskG7wKghXH3rbzPhbhym
         nxw3S3+DEXKMTaSPtloqrVIhSK8YFCiXkse3nVywW17+JUkavOWOPXEUHD4ASQNH0btM
         iLIrHK5JBDx72QUNe9laJ0bfh1/fhkzbWkn+IHlz1UzUGNE54j3L5woypWOvwUhMQn7b
         kNre4GHVlMS+6qRolpwXorDf3JrHS4W2onKNLBOrpJ3NhjQUYDQTMtApOYTOApk3d9uf
         1xcg==
X-Forwarded-Encrypted: i=1; AL+hErEO4rvq9wKZ5CXTzhpGYY1PZRFbgIKoUpCuihXjsi8XOLl1hRTbl71WgHzG1iULkFd3BeSl76AHbyeZLz4EnQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z+EWkzGPqseG+dRApX1Qs/Gslruu6K93IqXF+xwITE2WR331Yxt
	rKxKGyWxTEZRg1UZ/0NZQiKY2BgrH4Cl2fZfGtw6LSu6nRVzK6Hmi9gqbuLWDZDBUyg=
X-Gm-Gg: AZFdTZcwEBSuzZSr9LDeB3WxC0GKd/VU1MfuryD5Bf6+mGN3gsj8ZuDTzzDvHDEEyP2
	6cHFPbOsnxxhpNx1/Zx6Y1cTBaJY9IKn+/6xW3f8RICaZiAIxjEEOJ8Wh7HzDzN5BE9LKvXK7VP
	L9cGX1gzVt40uOyv/DtUcrAa9Dd/xd/y5m9Doy2Mxa6Dgmk0mSXV9v+Q0k9cRYeT9smqeLgr9oT
	zu3SQ7OotH/ijVkRd+xnhKN18BchGkWZxdUsRHKZZ2SK/HzyImk+ba3wC3avQp3UULo83DBMD7R
	wMmaCoHGnEZpU57Q8B1MZ60F38HZ0Qe4Yr6DqB6rk5zfq0FS6YrcWCFOpMRVw6oiPngrBX7dYmG
	WpfkTIcMDYGlQ9G8Efj3gEeAcXbYllhbYNPDbc351RB7XsQ1YgeyvHRKc4mqXhfR+U4KntI7PYW
	ICU8m/ehOZdfhpxUMq9fbTYJj7DCVCD6CzIdt2eRpr6pz9K8xP0xwYafmOMG6G/Ch9FrLZvHuwe
	8ANi1R5PyiXFqgaVSuPakBl4w72MI1rJV6CfjNZfx+QvHimwU9pxAnX6I4CPDyU7gOlEeEUca5l
	loc+X9tHTQlwB8kRGTpL7NWgPXdcCl2TgNTx+OBF8/yyk62ml2QE4Ni6kCR46lB9B6xN9NoNhr+
	ntklNh0g=
X-Received: by 2002:a05:620a:199b:b0:947:1d0a:c8b2 with SMTP id af79cd13be357-949ba9a9672mr7660985485a.45.1796248539406;
        Wed, 02 Dec 2026 13:55:39 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb34ae74sm3175677985a.8.2026.12.02.13.55.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:55:39 -0800 (PST)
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
Subject: Re: [PATCH 31/32] mm/migrate_device: don't collect KSM folios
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
In-Reply-To: <20261129-fixes_core_3-v1-31-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-31-f66094116801@kernel.org>
Date: Wed, 02 Dec 2026 16:55:37 -0500
Message-Id: <179624853710.2841792.14507225594659927444.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:07 +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> KSM can add page table mappings to a KSM folio without holding the folio
> lock, and only makes them visible to rmap walks afterwards, when adding
> the rmap_item to the stable node in stable_tree_append().
> 
> migrate_vma_collect_pmd() finds such a fresh mapping through its page
> table walk, locks the folio and replaces the PTE by a migration entry.
> 
> But when restoring the migration entries, remove_migration_ptes() relies
> on an rmap walk, and rmap_walk_ksm() might not yet find that PTE:
> 
>     ksmd                            migrate_vma_setup()
>     ====                            ===================
>     try_to_merge_with_ksm_page()
>       replace_page()
>         PTE maps kfolio
>                                     migrate_vma_collect_pmd()
>                                       folio_trylock(kfolio)
>                                       PTE = migration entry
>                                     migrate_device_unmap()
>                                       remove_migration_ptes()
>                                         rmap_walk_ksm() misses it
>                                       folio_unlock(kfolio)
>     folio_lock(kfolio)
>     stable_tree_append()
> 
> Consequently, we can leave a stale migration entry behind. If migration
> succeeded, the migration entry will refer to the freed source folio, and
> waiting on that migration entry will trigger a use-after-free.
> 
> Let's fix it by not collecting KSM folios in migrate_vma_collect_pmd().
> 
> This has medium urgency, as it can result in a use-after-free, but might
> be hard to trigger in practice.
> 
> Fixes: 8c3328f1f36a ("mm/migrate: migrate_vma() unmap page from vma while collecting pages")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: clarify comment; simplify and clarify description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

I could not reproduce a UAF, but i could trigger the stale migration
entry and this just seems reasonably correct either way.

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

