Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796137025;
	b=JMXMZdnGBqHJlIrQOyoCoofLby0tAKn9uKMNnFczjJwaDIkp6Fb5K8/i5lORfukX5ik8
	 +9znDpDt3NT6LpF6nq8/3jB9pXENssaK6R3hxD2kb8sKFxBZ7ktusiFIPzzoz8DJx88tC
	 JkJRcwZqhB98pwFCWsA/t6mF6Q1FaqImjj74XVcuiQ9t2G8ExmqbLDv5ujAHz976Dt/ZA
	 MUKAwxCfvg5O5Honee73XLEEhkMPvbT4ApdVRHxI2f3LLpwRgmyD8IrhcIK+NdgDTMtC0
	 10cA5gulCoHnwy3lnkvKeKm+6+j+kaITXrgPetpLN5mXhhsucfJv+ZkmJnFwJfb8EjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796137025;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=XEfF+0S01mFizWwmMDSGUtkkqNWT9IjeYcaH6xu72wo=;
	b=C9zgYHgsEhPcxaaxwUKxeRHbIwNv+qJncWoH7rgNreUP4Fjpyc0Mq8CPpRL3/f680uCu
	 FlhcvnGlEdANp5UClmEG57R503uH2drSHa18E3PA4uPpddZTo/T2ZnVOBYOmj/CrmBZWa
	 dck4RFs4JhZAGlIVYrW8DIUVAfSd+C0NQ7SSExZ0I80zjNd8oWmBW+oXWmocBE0oB8USp
	 9vlHQT+gLpDbR2ah7W07tNJHQURVHl1MK3m1AN0JAXyH0a6RNWUKvlyXE78y5AJ/fXX2g
	 lypAIRWcNoNWcGCy3BBB7pizpCSkTzC2PQIWU+KZf7hvVXiC3JBraf4lTrK7uqOGqqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=EWPreHHl;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 799A7606A325
	for <linux-rt-devel@lists.linux.dev>; Tue,  1 Dec 2026 14:57:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 799A7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=EWPreHHl
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-93f22a8515eso1005397285a.2
        for <linux-rt-devel@lists.linux.dev>; Tue, 01 Dec 2026 06:57:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796137024; x=1796741824; darn=lists.linux.dev;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=XEfF+0S01mFizWwmMDSGUtkkqNWT9IjeYcaH6xu72wo=;
        b=EWPreHHl7GNmx/ptTCoUcb/79c5Rt6RfS4lrwpqxm+AaiJPb7d1LdyvvqaK9KvAavF
         eapAHjspPB7lp8nJxucXNW0OlDbBxbkZkl03UUNF+hRvQwmchEvvJn1acXUUjgU0rUD4
         xIgq2iZnk21TroALLJTEs82Ubgpp7B6ch0ZH3UBNtHZezX4zfoZJKsa1pqsmjkN/hY7J
         VPUcddfn0K48TKmgdXvh8BytaQv2BnhLesc7eDGDpwoCpWkOTftZbpBufnFdY26NKdnA
         EV/tlbLIIJuuizyvl1rpr5Sg9voctTAv8MNbVWoONRE6gOhxNWmkAvG6zfwUlw5rBTU9
         HIuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796137024; x=1796741824;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XEfF+0S01mFizWwmMDSGUtkkqNWT9IjeYcaH6xu72wo=;
        b=pTxYmERz3YWKPXd+vaFLc7KZaWhbUmbUA4Ybo1gDf1E1uDNJQK1MJCaYA/c5Q3MSr3
         hQn9GjMcDP1fYW4Utximnv2je8n/WPacgvH2zxs5L/LU+D1cyYvQySd2r8p31X7lAvzx
         puB+YhI3KkmC5SY+ZD9kPLl80mCORtumB1gkTFOxGYqiITaWHZbRkwHnIeq6jfrcTUf8
         wapnZbp49rjAVHk7T42EBOIyxWz306gTs3K/DH01waj7+exARehlSZ12xa9SzxTyxRjy
         gYGLx2Vkf22ph5O43QotXBfnPgAIkC3q/IXCKvYkQTxCDPH3ISxiEzu3ryd+BbKQ4VdP
         e00Q==
X-Forwarded-Encrypted: i=1; AL+hErHcOuJTvNgSnzCcSV3z71FHYyXINTn2bAOtqRvo8yurdsEFH55r5UlwjibzmLyXeOhWo/n1Dl/CLSaULb+9qA==@lists.linux.dev
X-Gm-Message-State: APuU4Z/O0uz/y7QR5eWRkgA87NFqDZJUyPOP5xOaHMei1Fuea2W/zjuK
	u0aa4QGbZfKsmHNGaEevvkhRZv9nsHwcJ+rMaGqSmUsAO9YkYi8sC5TGvwQquNKC8+E=
X-Gm-Gg: AZFdTZdBSQTtlYZ6m4uw2jH4k/f0MLJLAKI5q51gnYM7X837dcRUCS4/9kVwqhDASAI
	hL/zWzYaypP77QTWyIDQKWUWLK1egz68FHNi178YXFMjN1sSorTZt2pizTxpD85GL/GYO7a6ZQV
	ZfiDDV5p80ri4dEvFiYJZDNRJAI2fG9ByJsn6beK1f26HWLA8o7QxSV3KQsg+jtWVapdHTltj+8
	R8Ero2TIsEG4YpPr3xFIX4VC2b/EP+kZNUdHFM8j7H8Alanl7Apr09Oe13BBc7J2htUGo2m9fFG
	NtUVHlIzV7NsD38a+mbdLck5J2tEqtygs2m8LdO4AzMTKjonO0ZfbslAY0SYsCtrOXyTacX4dl8
	2CMDX5gBFINyED+O7PPrqLbPgvwo1xQgUNjZTzMUFiRQRinqFCVVgUJ9DinSHnbsbljV+C/zxM8
	Z3q8ZHSxJTssPxMXrjrP7HbtS5fnksYZ2rvBGIW09Whp7Ayj0SWnihrisz1oXqgad+2x+BBVpQ0
	XSa3Dw3a6Pl0UVpFBmORM/Ui2+yXi4p16rX8eP1BNueMRiyP4t9q1KD4aAEfhNaDEdTAUNEoxvA
	eGRjLnNxBf1ON58RokPacEMlTvrpmZS9zmJhXQRfM2uH97TlxmxXD/OjOZnobiOtlXe1/Cia8Bl
	cnZl94ImJ/2npE3iHlhzGbNHVZyDj
X-Received: by 2002:a05:620a:700e:b0:949:735c:90c4 with SMTP id af79cd13be357-949bab1df97mr6514796685a.70.1796137024391;
        Tue, 01 Dec 2026 06:57:04 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a0175c67fsm1824728485a.31.2026.12.01.06.56.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 06:57:03 -0800 (PST)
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
Subject: Re: [PATCH 27/32] mm/ksm: copy KSM folios at swap-in without
 VM_MERGEABLE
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
In-Reply-To: <20261129-fixes_core_3-v1-27-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-27-f66094116801@kernel.org>
Date: Tue, 01 Dec 2026 09:56:54 -0500
Message-Id: <179613701470.412063.16914787842119276918.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> So far we were under the assumption that only VM_MERGEABLE VMAs may
> contain KSM folios, because we unmerge when clearing VM_MERGEABLE, and
> KSM only merges within VM_MERGEABLE VMAs. Various infrastructure (e.g.,
> rmap walks) relies on related properties: for example that a KSM folio
> is always mapped at rmap_item->address, also in child processes.
> 
> We ignored one scenario: when unmerging, break_ksm() skips swap entries.
> If the KSM folio is still in the swap cache, swapping it in after
> clearing VM_MERGEABLE will map the KSM folio in a VMA without
> VM_MERGEABLE.
> 
> Consequently, rmap walks can miss such folio mappings, resulting in
> the KSM folio no longer being reclaimable or migratable.
> 
> Worse, until ksmd notices that VM_MERGEABLE was cleared and drops the
> rmap_item of the process, rmap walks still look for the KSM folio at the
> old address. If the rmap_item belongs to the parent process instead,
> that will never happen. If the process calls mremap() while the kernel
> is migrating the KSM folio, mremap() moves the migration entry that
> try_to_migrate() installed, and remove_migration_ptes() will not find it
> at its new address. Once migration frees the source folio, the moved PTE
> still holds a migration entry that refers to the freed, and possibly
> already reused, folio: the next access through that PTE will hang, or
> worse.
> 
> Let's fix it by copying KSM folios during swap-in if the VMA lacks
> VM_MERGEABLE, like we already do while KSM_RUN_UNMERGE is set.
> 
> Note that mremap() in a VM_MERGEABLE VMA can similarly move a swap entry
> of a KSM folio, as break_ksm() skips swap entries. But in that case,
> rmap walks will find the KSM folio again once ksmd scanned the new
> address, and we cannot end up with a stale migration entry, so we'll
> leave that for another day.
> 
> This has medium urgency, as an unprivileged process can trigger a
> use-after-free if KSM is enabled.
> 
> Fixes: 5ad6468801d2 ("ksm: let shared pages be swappable")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: code cleanups; clarify comment and description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

I could reproduce a stale KPF_KSM flag through some convoluted
interactions with vmsplice, swap, and toggling ksm.  This patch
does fix that.

In theory this could generate a UAF or the hang as suggested, but
I couldn't find a way to reproduce that.

This otherwise does seem fine.  I am now a little worried that
toggling KSM can generate some other degenerate race conditions
that aren't otherwise covered (haven't looked at the other ksm
patches yet).

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

