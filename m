Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796275649;
	b=zN9uxXmdz7qCPq/h/IFI21iZ83Ma+jGTWpqfuZHrTtUnRcjS3hK3Q0puOkkDB7gEtc9O
	 BIs9ZxTvCvR6XDNplQFwc2AZD2okA6JcQfWpmf5uskA7tWerTxAS+eI1tkR/O+kVVlePY
	 CgzJ/1hvSbZSyOpQtEU/5AdrK4CsmwW1WN0xIoXxwAz7zp5d8bWaw11AV503Q41GrQ7pX
	 ZTbep3YXtIXGGKjf/B3usJbHRAHGDkCHL0XjfAjwj80RAuLOEMTPLYIVNKR3GwRhDWf1W
	 HskOZ03t29eLSdd8iu+8jHKoDEarKFWFmNll96oarwhc55aXx52LEdN+dzHpQ3eElQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796275649;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=3oAE/g5lTSCNAO/STdfn2kdRtUI6uMRb7d/xOZwFAq4=;
	b=OnVoEZOhuhZwXKLvjgUAiLWuTQykDuXBzV4A6Y9BiiB9IiAntx50KyWAE3FEt2+VGPKk
	 DniBIDDbm8KxHTT7TGctmBb9yb8/ZdzK9vZ492YtV9hSqhhuI99KMBRVCXmmwb1AkuYBC
	 59japUNzJBK/Opcnm4Yt82f7IOLGc4K1LJ0b2tNH2hcZOTj41oM6oPBcxy1amstP0Pons
	 QskVq8g+QE5IdMZBNO7Csnv8nF3N9hXWdDM9YlvhaEEaHpBryU8JzgS+HBythSEZ00xMr
	 61omT4poUO1y4QVFg6lz4r5ovplO43WrItyQXzIR1BY98kzQkkKTEy9wb5GhZwI7sSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=WHOVaLW2;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 293C9606A32F
	for <linux-rt-devel@lists.linux.dev>; Thu,  3 Dec 2026 05:27:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 293C9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=WHOVaLW2
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-94959217274so1376111885a.0
        for <linux-rt-devel@lists.linux.dev>; Wed, 02 Dec 2026 21:27:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796275648; x=1796880448; darn=lists.linux.dev;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3oAE/g5lTSCNAO/STdfn2kdRtUI6uMRb7d/xOZwFAq4=;
        b=WHOVaLW2lPWE4sWX92KOJYwWO7smxPqtOztHqrWYDqOw7uTFOKTCTVJSoCha6p3LIw
         IUAtx7WWn7MmmS7fs8XtahezhLswXmOlw7/pQ5S+LJzT2DoWfev+QwNx0BXSlKQkvpyz
         VNBHWCgQMT9weZkI7UXBGFfENGRKwGg3kFFvoX9c6xlqyF0ckBbfBT3ZE4e0au+UxRW+
         f37sFOqmk1DZHATqfOulxGC7Jvho+6p2zC4B79sCIpw/IA38uLRezo/4ifNFZEv9mUDa
         UIc3ypC+nvCkJ4c/0JAFx0MkjDrLqyJd9v7Y9BJY7iEviOMHSXGJkgCYZUcsyfPgR1RE
         gyeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796275648; x=1796880448;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3oAE/g5lTSCNAO/STdfn2kdRtUI6uMRb7d/xOZwFAq4=;
        b=nBX+E+avjndwWaLZLj2KFF/bNvw1IWFbEwG3+w/CTLc9/QdAFNqfeTepQ4FwQ6FNJE
         ISn2/R1YZGZ+84dWopQdx/YYT3gJDxHE4qKeE/W2haVk6JyDY4ng+1cyYMJVnjmh2moY
         4KCjzQmtWz+WKvA95szCk6JElGqh0nDF/9FPUPY0zXKB+0gJczXNynvK4bFGAjr6lmkj
         Wg6z8zp1YjchfzNHTsebRBrOD9qWyazyWTOhALVyObfpSo8breQGlsOHeDBtFL+Pb/pD
         avMcs5kuWcP5YBBRGWdSEUW/uh8QT4SazuyB3pT8CscksfkoC2hYWTbZImpFd/Ziu/fQ
         AcMw==
X-Forwarded-Encrypted: i=1; AL+hErEWCwff7GuRlUpReS398yO3QK6VC4gvcNp53q/Hc7y+2ganYK9AoNm5pKr90WdJFx8KgqnwDde36Rdqgi7qMQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z/kxbwHG+Vh+ZsTGxH4eYIYY4Wod9dW/DGb19kuzs6JNH2sceEY
	VwWH/Ynk4gobJiQVkLjeAFdk6sFUwSnBKomnyjWrihjbS+RWqm0xXBKJ4fNtGVDi4Bk=
X-Gm-Gg: AZFdTZebpH27Ke0hPkLd5O45X19RnSPMPv56uIMaOZnYS/4T/7nXcUCy1WvC+ntppMv
	U/wl34IIB52gGAaKvjlSHHnpwOmh11J0B+14kKaKPdFqHuV/Qq7NAOhrvEpc/af1nGGlU4KjZTJ
	p09HxkqR9ywfDk6TwcntS0+SiHP21vatZIguzpnNmqUdlBbmf3wbSZta/DALba09eBB1wJB02Xy
	RVO18pucvEys0MV0TBp/19vODdSlLx37M7Znult3NLFkuzt9UcZBwBawChjo/b8P+59L9W0/6lV
	Uh64cNT5MYRgwOEcqGCfg3Ahz1VEbQqzPGZU8mBKSh7ZJhxehcXuezDVN5Jxg1IcpCUUnbBbC/E
	Ui1eTZmqqoQrcL8RVzIPNYxN0r5mATtUZ82cCt6p7GYKONA1ObpgvpsnaHumP1JBhSTxteUt3q6
	YIlemGFGBrZ3Mw2pY616rPJsGCfK0PjOS8Cp3CV7wPfjN0bBXA6p8n8bRAIEr880RxAoUoqR4Ct
	zJIUYL1sfLpVcmKcM0pAQ0+22T4m0Ioln5hLWrO/VkiMZKW/SK5HNEGVJ1EkZzHwGx5X5RBwPlZ
	bpVHDbs/vcZz/AUh+IGaH0WUunypICcm3+EkfwSrrSD/RkSY9Hvm/KzjyxHdnBAc86/t+KW6pnG
	qAaG156g=
X-Received: by 2002:a05:620a:6494:b0:93e:bdeb:f067 with SMTP id af79cd13be357-949ba9fdbb5mr7335469785a.48.1796275647941;
        Wed, 02 Dec 2026 21:27:27 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a0175c67fsm2250746485a.31.2026.12.02.21.27.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 21:27:27 -0800 (PST)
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
Subject: Re: [PATCH 29/32] mm/ksm: use a migration counter to detect KSM
 folio migration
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
In-Reply-To: <20261129-fixes_core_3-v1-29-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-29-f66094116801@kernel.org>
Date: Thu, 03 Dec 2026 00:27:25 -0500
Message-Id: <179627564549.2841792.13187972375134523049.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:07 +0100, David Hildenbrand (Arm) wrote:
> ksm_get_folio() holds no reference on the folio referenced by
> stable_node->kpfn. If the folio at stable_node->kpfn is no longer our KSM
> folio, it was either freed or migrated. When freed, we can drop the
> stable node; when migrated, we have to look again for the migrated
> folio.
> 
> However, a second migration might have migrated the KSM folio back to
> the very same page in the meantime: stable_node->kpfn would be
> effectively unchanged and the KSM folio is still alive.
> 
> Consequently, we might remove the stable node of a KSM folio that is
> still mapped, resulting in a use-after-free of the stable node, for
> example, in rmap_walk_ksm().
> 
> Let's fix it by storing a migration counter in the upper bits of
> stable_node->kpfn, incremented on each migration of the KSM folio. The
> existing check whether the value changed will then also detect a KSM
> folio that migrated back, and a freed KSM folio will still be detected
> as such.
> 
> As a pfn never needs more than 64 - PAGE_SHIFT bits, convert
> stable_node->kpfn to a u64, and use the remaining PAGE_SHIFT bits (at
> least 12) for the counter. A wrap-around would require 4096 migrations
> of the KSM folio while ksmd is between two reads in ksm_get_folio():
> not relevant in practice, because even two migrations back and forth
> would be hard to hit.
> 
> This change doesn't grow the size of a stable node on 64-bit, which is
> what we care about. We don't care about 32-bit and likely we should make
> KSM 64-bit-only soon.
> 
> Note that on 32-bit, the pfn will always reside in the lower 32 bits,
> and every update changes the upper 32 bits, which hold the counter. So
> even if we read a value torn by a concurrent update (2x32-bit accesses),
> the pfn will be valid, and due to the existing barriers, the value
> cannot look unchanged after a migration.
> 
> Rename stable_node->kpfn to stable_node->kpfn_seq to catch all users,
> and add helpers to access the pfn.
> 
> This has low urgency, as it should be extremely hard to hit in practice.
> As this was not reproducible and wasn't reported so far, and the change
> is not trivial to backport, let's not CC stable.
> 
> Fixes: c8d6553b9580 ("ksm: make KSM page migration possible")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Did finally reproduce the UAF.  It was very convoluted and required
root to get there.

I don't love the new counter but i don't have a better suggestion so
bleugh.

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

