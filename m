Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796190908;
	b=MWjHAH4WEIFMY8BHaC1fVD37X8Kse+RDaLkEOPeHYq4DGftUIAXbdEbrDtKYpUcZvpHC
	 Zb7i9lziGLLskxMXrXGhHS30neIKldZCM92AK2AtYZHvO84xfK5uBtBSfXHxvkYzMtiQl
	 gIpeZzempXtWdszBjFngsb4lwUhdhD07CgvpQFv8trx6MfmqLJandggfLuz4Ki2pInGDn
	 wGi9AQiexPt1cH2r0mgq8lxcphugELaW1RWl5evziF8hXKMhQqbTSvRFdOup08XIjU1s7
	 hIT65cknDMBn2jF+8evKMWIK9OCVVktGdXmgvPWIVIwLt7CjIkqXyct03W5N2FhVPyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796190908;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=h4VLsHrjHvKiOH4gJn8QoYhhEdUPahF7NNhS7tTRSvk=;
	b=p5OfFSFq6gW/mFk/XRtzd6/obSc/T7RjSVps3NboUqZy25oRuejkVyILK06s2IZxdIV1
	 ZlDq7vzlZg7VRcKH8rU4KgPvXKhondt+tA6Wd/7eoaZG/fpJz+PrGfoKTHnx9xuoBwxbH
	 6/nyyhesLxo+JHvWX5/YFnlp6NWm7vTnekbh4h1xLwuSNFyDMxzdklHAjy7CwS5TJFNQj
	 V+bF12ip/5vXozgj1pRt6zqtehryCf+9Va2YUzNf/l5khRmj78lhM1iGHjMlXVjnbnsNn
	 m7j6cZI6AXfA1NR2H17R1VtbRlWzIixKJ9kNiaEaGm8GQPATac4lF6mKqOs0nJfHDiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=l2qAKojC;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44915606A31A
	for <linux-rt-devel@lists.linux.dev>; Wed,  2 Dec 2026 05:55:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44915606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=l2qAKojC
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-949589c1495so1134569985a.3
        for <linux-rt-devel@lists.linux.dev>; Tue, 01 Dec 2026 21:55:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796190907; x=1796795707; darn=lists.linux.dev;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=h4VLsHrjHvKiOH4gJn8QoYhhEdUPahF7NNhS7tTRSvk=;
        b=l2qAKojCZBd+riO3uF6TRDMA/7/ek50pnzSxaM5NwA4Air3vDtwAc876h0/c3PmAFy
         /zy/ANSKtPC7WBjoHKuMYFdEXvEt5SWvEnKcMOJE8jwfOnUWhqQLUu2nhRZgDG8dK7up
         QUANgOwg24eguIX+kO9MrzdyNe/xVD2bOAB9rNMM+1kk4VoQ4by0lOojeCzhXM2jqF/y
         fccAZZvuMPnnOWuBM3HqKrrYcvB8rf7tunQe+MiW5vOAxyIzO8JCE6/RhkodGE5OPrii
         SG++fM52YY0c1FLBrITyrZUlHzo8kL1VCYRQnhdfElXewkCg4uDo15MxwSr9VqPI1e/r
         Y2dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796190907; x=1796795707;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h4VLsHrjHvKiOH4gJn8QoYhhEdUPahF7NNhS7tTRSvk=;
        b=S/VIqQZC61Ui+LtgVNI1AKMdJAop88H/2CvaJ8xJZ3RVmYR4rd9/ER+Z7x/JfUYQbL
         SMpchnG4YOKOJc2F9KEvACHrvdm1bkajCDFPL1kdSJmEZpcv4U5xVvHTVu2fzYnGx8lh
         SDy/y6s+paCA6bHJuj+El86J/J3dw7nef4MXdXYOuFmPVpSBlwhn/7A95O1zirAPOuDK
         gzOsZihEXM/yaYprhxQtw3bYtWAJyKpnotFeu7o0/dsMeeAKdrVvblwVDOwQyduDNXkA
         lwLohi0Rq1tvdVNPlGpYholIAEfCPrQSqiDMk1s+1nFDO19NioiidKe/iVSnmN2NB3ge
         BRvw==
X-Forwarded-Encrypted: i=1; AL+hErEKC8jRLX0sWA6M2g3SkYw6Y4dhvmoC9EIZb/A6Atu6Xc2Aw69qLtHHVap9gsKHtNc0Znc1/FYEKKsAl32CCA==@lists.linux.dev
X-Gm-Message-State: APuU4Z80BcTDEsAkrbmdnOVTjYu+5qRFj/0Tpk3O5vl04Q9Of07Qzkz0
	CPBQbjoY5iYiL/wlubGtYtG3Hm+TvkrCUCUwClmQL6R0mVI+7T43fuJqQYo4/MTHdng=
X-Gm-Gg: AZFdTZcBOvwtkQHah259EelXhZJXQ7/kqMzadJebp50+MEd65HamhhRoBJoVRPGzhQK
	X0LLDsKjeOpVPvZh5qVraGoeVeqrRAe/so2nt59yFKnaHUaR5jgQLnJXT5PlSWVoehVu/1Z9bTe
	QPUD/Kmu0xuzp6Bb416ciwsCgv3mGEQ/aN3AhWZkhyH8CgLk7w/V+xOIrmDEGv4BA/Wor4Ssh1u
	HPw4HIuDWvhnp2OuPHZ813VwJEiCKktUZStzU5pg6AHyN16cc4FmkMH5Q/EFSC8va+vZA11n8y8
	dK5Ml8nSc2zkWrt88R+VL3HdArsvihGQVy/UMNzqCyrxC3M8raEulC2B9u6wC4gWrmmgkqtj8qQ
	Axn+2SGRCLQvzWD6Kdl4zqHNnF1k9JSTcXHbD/uzBzOlBl4QGWZQdqzBAjW9jCFx0+fBJ6npkqE
	JfVc1uMAi4SDEkXfPjsHtqfsm2ti0/C5Ja6NP4jU5Th3Y7Vg2XBVBe71x1VTk3IJi9WgBfbJqvl
	/DBmIF02SuksHkzKdEois6KAWFaSMyS2wIdjxGaM698CaUsxEwS4F08enxdX2veRO/pqJKXPWUe
	BLYBKnUOfEik+HkW16+Spr2c0uxo6LP+3sCkhnNvzAG009SD6W6li8BMH10Z5gKGGDh9f6UY2dZ
	lQVgjaY8=
X-Received: by 2002:a05:620a:1a0e:b0:93f:5754:4eb6 with SMTP id af79cd13be357-949bab0dc04mr7318426585a.49.1796190907214;
        Tue, 01 Dec 2026 21:55:07 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb34ad6dsm3012489485a.12.2026.12.01.21.55.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:55:06 -0800 (PST)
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
Subject: Re: [PATCH 24/32] mm/mempolicy: reject an empty set of allowed
 nodes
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
In-Reply-To: <20261129-fixes_core_3-v1-24-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-24-f66094116801@kernel.org>
Date: Wed, 02 Dec 2026 00:55:04 -0500
Message-Id: <179619090494.1767256.4287449844580326358.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> Installing a mempolicy with MPOL_F_RELATIVE_NODES can trigger a division
> by zero when racing with memory offlining. I managed to reproduce this
> in a small VM with excessive set_mempolicy() calls while offlining
> memory:
> 
>   Oops: divide error: 0000 [#1] SMP
>   RIP: 0010:bitmap_fold+0x43/0x60
>   Call Trace:
>    ? mpol_relative_nodemask+0x26/0x40
>    ? mpol_set_nodemask+0x43/0x90
>    ? do_set_mempolicy+0x5e/0xe0
>    ? __x64_sys_set_mempolicy+0x6c/0x80
> 
> mpol_set_nodemask() intersects current->mems_allowed with N_MEMORY, and
> mpol_relative_nodemask() folds the user's nodemask modulo the weight of
> the result.
> 
> If memory offlining just cleared the task's only allowed node in N_MEMORY,
> but cpuset did not update mems_allowed yet, the intersection is empty and
> nodes_fold() divides by zero.
> 
> do_mbind() and mpol_shared_policy_init() call mpol_set_nodemask() as
> well.
> 
> Let's fix it by failing with -EINVAL early if there is no allowed node
> with memory, just like ->create() would later fail for an empty nodemask.
> 
> The same division by zero was originally reported by syzkaller for
> mpol_rebind_mm() [1]. The discussion of Yury's fix attempt [2] also
> identified this path in mpol_set_nodemask() [3], but only the rebind
> path got fixed, by commit b983c5642638 ("cgroup/cpuset: rebind mm mempolicy
> to effective_mems, not mems_allowed").
> 
> This has low urgency, as it is extremely unlikely to hit in practice.
> 
> Fixes: 8fe23e057172 ("mm: clear node in N_HIGH_MEMORY and stop kswapd when all memory is offlined")
> Cc: stable@vger.kernel.org
> Reported-by: David Hildenbrand (Arm) <david@kernel.org>
> Closes: https://lore.kernel.org/all/fe33c767-ea11-43e2-8732-f752c9c1205c@kernel.org/ [3]
> Link: https://lore.kernel.org/all/CA+0ovCgxbZkXa+OU8w3s84R3KNPNxxRfmsNR-udh+afQBbGNmw@mail.gmail.com/ [1]
> Link: https://lore.kernel.org/all/20260528190337.878027-1-ynorov@nvidia.com/ [2]
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: update description and comment; add reproduction details ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

fwiw also reproduced finally

Tested-by: Gregory Price (Meta) <gourry@gourry.net>

while looking at the test, I wondered whether we could fix alot of these
issues by figuring out how do all this work *BEFORE* dropping the node
bit (N_MEMORY) and having people check something like node_has_memory()
instead - but this seems like it'd be a pretty big lift.

I've been learning that node_state[] walks race bigly with hotplug in
non-obvious ways, and I don't like it.

-- 
~Gregory

