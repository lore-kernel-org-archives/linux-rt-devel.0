Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796189358;
	b=nfLb1ykP7rcay5cQoZs6aVHTzlHxmMjBid09PPLl8kagcVpJNK9pmBIVPwcBJCMwbVpI
	 4hL/3jzVsLG9fyLFtDWcd/5yhp/R1KREn1LqS5MF+AEpaNB2orT+DN8lcJpvGKHFpBXKv
	 5oUpf0jU416cv49Sgozh/l3Jqb9iWCkd8OqEYbhiFBepjQ+2Sxq/aXR40VKRzU9OQaDSz
	 oRkGf2uhYb7Mg/kxmguLPFViu4rjUwphwwE8OETGe7TvuS33+aszxdfyjAb+qOLRu6Xha
	 84MDwGgcfXLsmatfiKWQgTrAZ7VYZg2Uk+csPibuAA/srD7g79yGwxB1dNHBT0A5MwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796189358;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=/gLsXwCO88v6gH2I+qPhRjcAak97AysThcGLeY7TIos=;
	b=QE43Asd0EFsCRJme2W1V3o8JGH4/4T1Wt1CksHXrx3emoCSQVEQON04LNjFgIe3zqyVU
	 unwFhoitwy+lLfM4FTEIcg2wL8HZSqtMipRAjTrSjRj16EOrN4sydkHpgIqS9F/ow7pVq
	 hNT2JKKmU5+JK2UabQz8r0b8MBs4J02lGxdvnkHREi/3hE2SH2qu4eppfT0DbqjjPRhYz
	 ABKOp1GurproikhyWDMwA3Yn39oXVq/3hp5tjzrNUR7aR8ki0VVL7cLGDk8x2d7zbE+V9
	 0mKpPzpep3iTPT3w/CDNSwLciw74jXljrXCroUqDqX18YTVcq06DYCAArhaCQPihNBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=ENopZOxV;
	arc=none smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 551F3606A325
	for <linux-rt-devel@lists.linux.dev>; Wed,  2 Dec 2026 05:29:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 551F3606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=ENopZOxV
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-91e7af9a67fso77008596d6.2
        for <linux-rt-devel@lists.linux.dev>; Tue, 01 Dec 2026 21:29:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796189356; x=1796794156; darn=lists.linux.dev;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/gLsXwCO88v6gH2I+qPhRjcAak97AysThcGLeY7TIos=;
        b=ENopZOxVA67VrwVKb/Oqtny5f53zX2qJ8/Ich36UzpJ+DRptul6hzJeYTVqvttf5tB
         IXfxxyW1y35O+A8DMA39fSUhRus0pGXimpwM7Upp4JdPImtIXhktZn7v/rKyq8YXZ3Xj
         rxRzIKFP79i0eL36+iUPHmrAl4W981RScgRGlsS1FEo6CpgWjE8VaGTJ2MwNzbvBJWoF
         +X1POt+/hjNOHZv/gh6OWMkcMeYOSVbRBqu28hHIul4sJaFMQ1ofirmtT0fVS0eo+grE
         U03pzfEkiO6DmKyUvaCcT8oT6oxJ8mh+N5ledC+CIJX9MKOOLMb+iuYLpwMJL1PB9MKy
         FY2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796189356; x=1796794156;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/gLsXwCO88v6gH2I+qPhRjcAak97AysThcGLeY7TIos=;
        b=WhzsJWS6S4egps/gP7vrT0Vho0zH+ioqYXBQfipTKrcDugns+ctJZpIGyvYYLK3ntx
         JYB051vPy2piw4D6D99sVOu7KCinoqt18+bQJpBKfDaCI97Cflli49/w1PQf4eHJvcB+
         y1+aQEcLrtArAD4BKDAi9hwA5Jf5v0Mjrp6yTTnkwpjaq0ZQakcBjVssMEIwbiuANWc5
         KalWZiKj9rDokRvWT0ggsq79vpVJdNVTEBbk6ox+WFAHVnOVsS2NRETVuMOrNMdZk4lD
         MUhovek0I81s0L2rN5txKCfEqUjVOPpVqvaUbht6xuvKywbVyyc0TAhl6Wm05cIfD2qk
         HT4w==
X-Forwarded-Encrypted: i=1; AL+hErFutIb2cW+PBry+SonzqgcYAItFGWFzq/Xc9Y64kOB5anpQuA9RXxY+TtIca2ato8jyL3Ji9FL85aSf+UeVhQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z/YYz7ZXPAIszF5ephRDorE5k+a21/Mb/ucq9IJI293/2CFi+Xn
	pUEROHmsGV5KWP32st0CdwJuFPJY/onHHqmdd6rSyabPx9w5Bv7FMDeO/+v5n0P5gLo=
X-Gm-Gg: AZFdTZdjw2fddyjwkTQYDVFi01GANg3owUJZe96rQF5hpS1aScF5DRF+n5DXGxislyA
	DYnrWHdLY3qhVNVw+38RQAdmbbd4PjvndFfsfxYDzysJO5pV8/574vTHbSgKBP3L9gYaRMcefRA
	W7T2slKIU4h29RcaNMTO+odGbPuOwnJkJJqY9s59Pg5d42xWulCCZhVYmA/ibykp3Ggu2F1/Qqs
	hl3VN8d6Z5+CxkRlv8b4qwWuad3Lv4/1c123qWIMV68NMbhbKuHpCf2VWlj2VUilXw3TYn3vO34
	7uTEBdQcuzlxOcsOvYiDHX5jjU5XdWMBVOSYJqM0tZYrbQI/t6QOhxaBD21PLaINeKMXqZ/JXwC
	/NqSjn97EmUBDBqYlaEYsZbZXR65wkss56ToJYnlIVRqGcHqEHeDgposviIr9LDHgRlgbjWaT/9
	0tJaVX5HWSXF8IzXJkS+WpmyQ8It9Fa8IsVL/IYXm4G5P05nhI/n5L64rt6tuM6pyN+GM6CcBGI
	LTC/Ugi2qFo94fXGPo+Rr+TFW3UwUo9eHnCLXbsAnenmC/A7WzECvdW7b4HQonIzwFTh0EUTa6d
	UlsSnOiHGYdzLTXt7nGitgqFD3kR4X5vmrZiaeR6vHGCPtYF8wAkFWXh4kW+h/oX5Uj+OF4RaYj
	wjCF6EtW+2GQylvC9A9Tqyo650uWg
X-Received: by 2002:a05:6214:301a:b0:921:7f88:9ae9 with SMTP id 6a1803df08f44-9217f889d14mr429145356d6.3.1796189356059;
        Tue, 01 Dec 2026 21:29:16 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921645f50f3sm241010036d6.24.2026.12.01.21.29.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:29:15 -0800 (PST)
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
Subject: Re: [PATCH 07/32] mm/khugepaged: check the VMA before walking page
 tables when collapsing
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
 stable@vger.kernel.org, Chris Mason <mason@kernel.org>
In-Reply-To: <20261129-fixes_core_3-v1-7-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-7-f66094116801@kernel.org>
Date: Wed, 02 Dec 2026 00:29:13 -0500
Message-Id: <179618935317.1767256.9826095834122728683.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> MADV_COLLAPSE and khugepaged can end up traversing page tables of a VMA
> through find_pmd_or_thp_or_none() before verifying that the VMA is still
> as expected.
> 
> Calling find_pmd_or_thp_or_none() on a mapping with PUDs
> (hugetlb/dax/PFNMAP) is invalid, as it treats every present PUD entry as
> a pointer to a PMD table.
> 
> Consequently, we can end up interpreting the memory mapped by a PUD leaf
> as a PMD table.
> 
> Let's fix it by performing the thp_vma_allowable_order() check before
> the page table walk.
> 
> Further, let's also make find_pmd_or_thp_or_none() harder to get wrong
> by rejecting any pgd/p4d/pud leaves.
> 
> This has high urgency, as unprivileged users can trigger it, although
> getting relevant PUD mappings (e.g., hugetlb) should be rather uncommon
> in most setups.
> 
> Fixes: 58ac9a8993a1 ("mm/khugepaged: attempt to map file/shmem-backed pte-mapped THPs by pmds")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

reproduced and validated the fix

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

