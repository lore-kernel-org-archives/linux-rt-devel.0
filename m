Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796189883;
	b=DDfbJnjH0nUjV90XM9Z/srnguttiVrMXZmhMvrsNf2ybKm3JLMkweMtjSIt0ZmSARUuS
	 YSzONaH346AYEkjtzrZ3eajrU9ksBIR6kCabSGdvAURWiE3PDXrdeYVxDS5Q67VpDsNkM
	 vQfYQndgI4Kd/NJ84mVVAN/Tr1BHXMrxIA8wyu4RdVCSFggeaJO4qpy/T4wZVowU8JUt7
	 MI8/rdfmzDOzF36yuPNco4Ee5nYnqe0OxowFTkW8Z2B7t+9rt9PApCrMPvi7B5Nksj+4K
	 gMDQQhunoYB5JvtY5q60WvnW322humuBWqtI36Hmpj7Siyqd0N9G0Yi+1viV76Db9sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796189883;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=NdGrz8BV2ysyz/qafWUNLswoBXPsnaQxaBGksSSkJic=;
	b=NPZIIZn6gY8MzCwxhwECSwIDUPovLsBBW6n3X48hoI9uFiaLz36KMW0SPOIJmwmqedDN
	 sYNly/UDS/Ul6/uXllxawJ8pdYg0hoL5FkMpbjdBEd7n/3yW2zaPqZv2gKK6QGCgPcb7e
	 stRZfw58qqMMB5QBvV/1mkVhJqLK1+QaZPAVUljRwAxNICoWi526SktTe0CtbI+dZE5a8
	 NhJ3T+1qy2UKALWDhzHqgHKu+6uWO0+EbwE50lW5qk9BdOyWVCDH+wxtTh0+hZ1u9L02A
	 LF0849QdYz94cv00z31XwDZ1GtKgjAGpbIs00qe3IFIWb6+O312zuXpO8ocQz6xpN+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=lTHYWlgP;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE03C606A31A
	for <linux-rt-devel@lists.linux.dev>; Wed,  2 Dec 2026 05:38:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE03C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=lTHYWlgP
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-94961ed97bcso1230011885a.1
        for <linux-rt-devel@lists.linux.dev>; Tue, 01 Dec 2026 21:38:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796189882; x=1796794682; darn=lists.linux.dev;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NdGrz8BV2ysyz/qafWUNLswoBXPsnaQxaBGksSSkJic=;
        b=lTHYWlgPtgm+Te1pPlevBzxHNuQjZ55Mi75AU9OasUVslzWyIXKN691Kbd91onVQdq
         mF76abPg5vCRJ1srAolblraTAkFOJNEqLQxTG33nYlbMmjbVYjEfOD26TF5NuVfdpeEu
         3oTDXRwrISsrE9du4BcTSWxZotGe2IxrpUHDgnDsf45uf0b/+U/jDVTZjFxuyyznnOUA
         EWsYmgFeuFKB3Mo8OChkIA/feQZFY+YKAWyT3ufo0T8vxhrO653ww3bbizBUbeyQPCl8
         bBQWpjqUzCPIwLD4HXfyAmJeKjybKQyizntvMn35dDW0UM/JZqFhvCjY50pxbagLZQ8b
         a72A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796189882; x=1796794682;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NdGrz8BV2ysyz/qafWUNLswoBXPsnaQxaBGksSSkJic=;
        b=hfq1dEyhbl7KCnryqb6KJGYy0z8NJgtvOfJig9aNXFxtnu6HVSOm95T3f2jG7xCKfX
         5UJCG/uCVvospBeZkgQwfHwEROW8Sh144BNnuidn7abyKRoGswQQay7iToYx2qD7aPdN
         9H5a6rBDciAqZ1SAiyAizDeC7F3sWAubwAvJ3Oxy9gxXJ6IFXBwEihzGHlK5eId+ev02
         AG8Ck1V3Rzso8u6gZluGWKLjP7VNIjvi24jSWsGUdb8zt+ZiqFjl/lZ9Vk3A45UjawDU
         +Y91+9MaY0lbLqltN85mdwAkDPz5fLw73z1XRXUy7FTWqteVhoZv1auk8HgC8uekzUfX
         G3Gg==
X-Forwarded-Encrypted: i=1; AL+hErH55tK2jg0K5iupxdPUUg7GmbCdGgNgP0cX91nFdKxGGtco843UXLJ7kGLBVrxMd9CEees3acacMD0tN8qPpQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z8JF2vGsNaTHKkKVxPGi2+X2bv09+8SRzhXUOvjlgMqSqyfwaUR
	3sjAmvQoRN57Ph/tTj1eBUdS13KPggkNMuiSfPAKL6KVRiaq0q6yv5hBK9trMmu7o8M=
X-Gm-Gg: AZFdTZcMf9X0itXPy87mJ/Z3dqimZRd0uDAjZj4P0DxZv/+IcmEXsivQJaU7kYm6OIp
	cb6ZgcOiendax6njf4dD1gNxjg8a3JfqAZ5aKo+4G7Wir4Bvt1kDY7/JQnEBq2tCVTfgM9OxN4Y
	qoxFubkWklL7CzlkPmvMTEFVG7OmEChMWYtZbBje3cxH4RNzOB4sz5/EDuAxrdOOe+3WtGZEEgW
	8WBHmjmTYqTHVAYe+uDpM1HRsBHX4D9knrdp7oLUIYBoJ5rORwp6KW4m1P9dq0xJGBUE0nLi64C
	+XJXE9STEPYU2rYeWJUrV9iVJdjrJ7pSiJurz1Ha96HbKemwUvAgBWhMOc9IAlujOgxLNx6ar7p
	oF5gtw+GBNELMIWZEwFAGlMpyEogjA5jVq8Ke336eSLU2JH804ogfauphquNUFyzjGoj9g0/tXj
	S/2Uw30+Cb/yLCWlvs/twd+Vokyv4XeShu83wCDW3Bb6BhKaOjjYdd/7alb6+ZpP8phvaMAb8C+
	EclX01gueNA5Y03BE4/e6VQKogYji5QahKqAaCTNN44aYAofRARvlXaMsQBv+Zr9P4AieBBRoRi
	+54b2heqO1Xgx4oJoFM+5Iojomwq7uH5gyglml8hKIKxTivjlGc92NjhKbjlQlHHtYYIGqoh2GL
	sczmS1r1rdtLjtzTD/LcgM8KmYtH/
X-Received: by 2002:a05:620a:838a:b0:93f:3120:6c6d with SMTP id af79cd13be357-949ba9fe6fbmr6992320785a.35.1796189881707;
        Tue, 01 Dec 2026 21:38:01 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb35005dsm3001625085a.11.2026.12.01.21.37.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:38:01 -0800 (PST)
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
Subject: Re: [PATCH 13/32] mm/khugepaged: stop MADV_COLLAPSE on a fatal
 signal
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
 Chris Mason <mason@kernel.org>
In-Reply-To: <20261129-fixes_core_3-v1-13-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-13-f66094116801@kernel.org>
Date: Wed, 02 Dec 2026 00:37:59 -0500
Message-Id: <179618987921.1767256.8729691793498955965.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> A task that gets a fatal signal during MADV_COLLAPSE keeps collapsing
> the rest of the range. Consequently, the exit of the task can be delayed
> for a while for a large range.
> 
> Let's fix it by checking for a fatal signal before each PMD, simply
> breaking out of the loop. User space will never see the return value,
> so no need to return -EINTR.
> 
> This has low urgency, as it only delays the exit of the task. No need to
> CC stable.
> 
> Fixes: 7d8faaf15545 ("mm/madvise: introduce MADV_COLLAPSE sync hugepage collapse")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

I enjoyed this test.  mapped 16TB sparse and the collapsed it.

before: 4.5 seconds to exit
after: 86 microseconds

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

