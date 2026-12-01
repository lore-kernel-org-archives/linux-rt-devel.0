Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133099;
	b=dR5nG6+TB3CqN6OSKGZgq/mwaq4I51uYbCaLvSdwo1UYmaQuhORiWU9jgWEQUz8aew+P
	 085Kj18f2/Xc/cejJr/JTT5T2XQx0AtdS2OwFTEYUolqEZBl4pcp785LAIWdcT2rLLhu7
	 TDukeCB6vnFXrexPJv/r6jBkAJ91iGj+qocnZyHNgVisWRbiF10UNg5L0eveFuZaCnDWH
	 TdlsvUMhvzRSHU7hRILeXrH3Bd9FkTPgQEG1Yx0HYowDBdwqns/HvXZFnPNucRpi0DbdU
	 6iGyaMLvEDQOF1fMPIsM8I8g9D9yPAMRLmeMNVYFD468H62u8F6bHhYOwQ1uAgO4SJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133099;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=7ZSyjDXDYJlS+fU1bTLDgIBEXsmNmL+Ptqq8M1+ebN4=;
	b=cwM8Wt0cRi83++caUtWNHEQ7g4rxHHkO0Zoc3Vlw4rquGJkJTXcHttGYBztRE2TZsCJQ
	 IOQLdBrQgGgBsAc7YCYnDnfKN68gkizSw2Q3nob1P1wJrrDu84Qs/7ynij+PKueKPTxGP
	 l8Su7VXDNqLr5EECa9oA/DQyb3qruT5aSWVQkH+gyd5MujTFoqGWsyKOHyK3Pw5zVoB4z
	 uG8nLH2s1jyNX8WMEydzFuQbNpLPCA95yqmi5s7MzLUKizqpGlc+7ZsxB7Mdfvnij7ZA1
	 Q/M/B9cogGVw4IjOZXyE7rDjvRNhd/2jK3FvwrHCyVUOJ7V9OL4xNN6IVHGIXMako2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=joucUuXT;
	arc=none smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C2AF606A329
	for <linux-rt-devel@lists.linux.dev>; Tue,  1 Dec 2026 13:51:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C2AF606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=joucUuXT
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-9211bbce3abso90479926d6.3
        for <linux-rt-devel@lists.linux.dev>; Tue, 01 Dec 2026 05:51:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796133098; x=1796737898; darn=lists.linux.dev;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7ZSyjDXDYJlS+fU1bTLDgIBEXsmNmL+Ptqq8M1+ebN4=;
        b=joucUuXT7QqnjZI7Y6Lpv2xzxxOI2pyWYKtORaqCmswUSCxVs2hbDIEjDkiSFbIg/h
         5f1Hgw8ZetPZYGVRyf/eX6ZALJOA5IQBkbWn24ma7VTHMpr6dbtvbTKAo8NBUe7G+1WY
         hmeqGeY3zQanDvyRlVSFp+assxsRQq0r8/idXymTxlRVtMofrmLa9uBplOdRk/8o4tMq
         En9xZtY4dmU12EtHf1oJa2wTF7t2judWsUUCCv1evAe78kSA9TqHZp/RyZHBNaN4YWZn
         +3Ujuy+qcu7T2MtEFhQLM1K1G4F27oZ60rHlTVaUItsFwdrVLJ+BGAcwr9IZk8nOKcSl
         ATvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133098; x=1796737898;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7ZSyjDXDYJlS+fU1bTLDgIBEXsmNmL+Ptqq8M1+ebN4=;
        b=DrJJQhuxH0Q0kIvkGv9OannFz86+Besm8W5+PdLK3KBHZAyTdx9v5gjqMMhCZrlUDH
         zO5n3AXhtA2s2/coljtNN0O+IWoEXozRd0b+Twu3T1nfaoRwpEdGsWcfQd0WlBjpaSUg
         AqCVnudrb/rq6xj0Lp/NFJT9/88RlQqn4KNJpVU/9wXap3qx9CANKknN4ZnsIR9lWy48
         R44DLne+tIkbsDUMgaf0K5DwisOP19YfkNjTPVJRPO1B++UKrEgoRyFymVcUV6a24CS/
         Ece6VvgrxMMaYV1DXBUEuzZcIJKySqWGZyZ7pJZHSUCfSDNJkBchBByIGJ/zbpCI5hOe
         E4mw==
X-Forwarded-Encrypted: i=1; AL+hErFWUVIaoH2dJ6BgiIotK6qHE7XvwzYugz+iDsXuKfoWAxBEMnUap/1jIu1jih1xDgNm3xZ49Guk5zXptrUEXQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z8Ymw4HjuXHXz3GQaKX7hP6SBnprmM/HRM36rNmv+buhL1Hw6o7
	U/u81+zSr2w/hOihUdBvSVrqC401LdB9kJyrs7MJmG1rinld9mPH/KPSxiCZP20AMVY=
X-Gm-Gg: AZFdTZc+HlQxs/K45YZD2/nIiTfTgGmpo2e4wQODa8Oz/Gp3LY0/q1d7ITu6DszfMvO
	JDiImOb7G7VvKB3Cqxyf8bU6MN6c74hVOmJaUQNcrZ5C7XPg16Ba1+onBSi3HKlsdBkKFCp/J/S
	Hth4/moVoU3O0lQ2YORBOQBVpo0lxjqNal9HoWN0qAsLSPRj+SsAmQjUEGaNUUVF43ZAzsuoEW6
	pWJP7rmWbCIa8LDXtj8hQcPn97C/YGkylVCz8/hDLFbHN9NdoqYNupWPTAkcco5vz2tCwYtD7q/
	MV1bl3vadjk4ameBHK3cRC3fUj/1Bg7MrGr8GJzgmpI3IqavwHImV+c68mIysHV/DvoN20d5nRj
	aJsTaiy1KwHjC5zMls/1Qem492fWT2GEcEeOwdh5mlVH7ZkKxfwb1ydOaTgUeqn/cyIuGRetstk
	a0xEDLZlNvGf1UKnBjlWD9+6tdchd+Y9rs1ur88D+T0eXLR24DEC42+p6tbXfl/KZs1dEGxcz1V
	k2Wxk1oq1afldvGDztyTvD/0Mro/9Myy33JEsmvuMvFcnXqWozc34tu9S9T16cusqKMIlch4otn
	sAAD5tqb5L8yFo2bSCy4XZrIdpnUXexJrycHn/0gUU7LpLpPZuJ+4EQb6gES6BY+ahHtuj2nGNf
	J5ZxxJfM=
X-Received: by 2002:a05:6214:33c5:b0:921:65e5:5da8 with SMTP id 6a1803df08f44-92165e568e4mr492490846d6.56.1796133098015;
        Tue, 01 Dec 2026 05:51:38 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349f2186sm329255206d6.29.2026.12.01.05.51.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:51:37 -0800 (PST)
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
Subject: Re: [PATCH 14/32] mm/huge_memory: split huge zero PMDs on unshare
 faults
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
In-Reply-To: <20261129-fixes_core_3-v1-14-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-14-f66094116801@kernel.org>
Date: Tue, 01 Dec 2026 08:51:35 -0500
Message-Id: <179613309561.412063.10046964756705914254.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> FAULT_FLAG_UNSHARE breaks COW without making the mapping writable.
> Unlike FAULT_FLAG_WRITE, it must leave write protection in place so
> that a later write still faults.
> 
> A read-only long-term pin can trigger an unshare fault on a huge zero
> PMD. do_huge_zero_wp_pmd() treats it as a write fault: it marks the
> replacement THP dirty, makes it writable if the VMA allows writes, and
> drops any UFFD write protection.
> 
> Consequently, a later write no longer faults, which, for example,
> bypasses UFFD write protection.
> 
> Let's fix it by returning VM_FAULT_FALLBACK for unshare faults, so the
> caller splits the PMD. The PTE fault path already handles unsharing
> while keeping the mapping read-only and preserving UFFD write protection
> and soft-dirty state.
> 
> This has low urgency, as it requires a read-only long-term pin of a huge
> zero PMD. No need to CC stable.
> 
> Fixes: 1ced09e0331f ("mm: allocate THP on hugezeropage wp-fault")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

I continue to think UFFD is the un-gift that keeps on un-giving :[

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

