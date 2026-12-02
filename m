Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796247968;
	b=ksdFVlyTP6frQydrxzgPKP1wMXZA27w4wgQvemgQFQaaxpZWbqxRRxQ++/lj+xBPCfbJ
	 f7oHd2pNMfSNrEVZAk8rhFuHvAeE1OnNjbuZ3+d3aWseWdOZyCF0grMZJ1xrSEChRnPBR
	 PylwypPFRWKi0cTDks1ASj14OHQUwJjqNxPQpl2fhdBPeXxwO8TTS4lWisDSgm4OFam3H
	 T9Myw9bvnCo3a6pinaMLrg0nSF+8/wba+ZuUQzPX5OF4u0/5rh2Ci+ISyneixJqgMI+Qz
	 F3e7QpjKSbAfpxs/lVRE0ZjHW04FE3i184fDXxQy++GS+1DsL88dGU8Mi2Sp2cpVI6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796247968;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=A/Lces7IEqJ7arehs5Fc5P0KWk+upxz+uNZBPSu4qZY=;
	b=xB5OZe0ZkOlzTWe+RnutEFB5Cnd+j+iC9YQsCIgPnXqXhCUyoqYB/04JaGRTtIAuZ2aZ
	 futMVcN1qGiV06ToOdrynk3xY+YAM4eUb+viUbUVWJ/BomHjOZmWqB0Xoz47b4EvNsA/+
	 cvWEeLcMGQTg4rDbBKwlqaN08uOYmbH6KkvIHKqSEP2lM0gAoaBLjqrAxfwEt6vEtFBGW
	 MxIeEv5nkM+VJX+3qUQVPudcIpg05GzV2S6szfSoCKlCWSZ94yTaNO8Vp/dmhi7AQN2Cb
	 H/DtkMWf4KAo2wMHG7UizRkBq9Whf36AoYtXvmKWDPEHqAgK6IkQFDTU2mpkkmwL95w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=Lr9DPrnX;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DA88606A32F
	for <linux-rt-devel@lists.linux.dev>; Wed,  2 Dec 2026 21:46:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DA88606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=Lr9DPrnX
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-5365d725440so117147451cf.0
        for <linux-rt-devel@lists.linux.dev>; Wed, 02 Dec 2026 13:46:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796247966; x=1796852766; darn=lists.linux.dev;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=A/Lces7IEqJ7arehs5Fc5P0KWk+upxz+uNZBPSu4qZY=;
        b=Lr9DPrnXE9huCIcPDdxNpjcENfvqV1pCKzKuTik/KljEQTC52SoMcWRF2Enq8Z0dbO
         eRV6HxZkU0YlXuFpYAzlE2hdb2wONOba3ZE4eJiiZCx/qBzvFQWUs/XEgheUtF+ZpLMW
         stA+p0RcUSAZljcsAwWynfr5Uawmg6gX3VubjgmNrJlifDAdZTlhCq5kFd+sVDqe0cuX
         14V8xUjGDw3ySYk4ylkJbnGozogjmloKxK77YWWUByADRIv9yf7XDLMq3CBx5LcdRZw+
         FpX8TXvlm7cw4wz3bT9Ma2ktly0cQqYK1tYZU6yygH7c7juC/kYGIHCQ0+SK5KHk7NYZ
         nHBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796247966; x=1796852766;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A/Lces7IEqJ7arehs5Fc5P0KWk+upxz+uNZBPSu4qZY=;
        b=QvEQ/koXu/aXJp1XGHmbPzEb942sC52f53jK1YB/dzayWc2gcYbBVl0dhWv6ufyMji
         9YniZ/KSjXoN0H/vcDtg8JF60c2wbj8k8CDDE4VLNbjCri95DNCYy02ygcuLGMPNCB/M
         6aJI75vSc8OCSDITZFGskCFkY5ujQhB4wUO+yEc6BcjCSHpqcDWAgx4+gEkrKEw/EPgh
         vPOupEqr2DnNbpi0UC1+cG4A1/3Z9laetQ6QrHtSKCG8YmjCTMleyYLUPwj+yiUgLi29
         9gQQk20BGdLNR9uf4KBWl6xhWubFTpYyPFhmo8craGI+I+FVtJyn5ld+sgvRINC++qXI
         cX0w==
X-Forwarded-Encrypted: i=1; AL+hErErt4CjqXumkmAajp9Wk331uubR9GIOVtLaRaaXELvX5rb6MzmmpZgq/HLge4qLHwgf4r+71NcNjIIHUGRzBQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z/frQrSvzXm1P9P+TYCQ1IMyyvgS30DbR+DxubGdqgTmXPRZ2od
	3iAEj+01Nm5H/KiCy2MgnygKu6cw8VirtADn/E7bfM+rjnOkiuSYbjKpu2mglfEgNvY=
X-Gm-Gg: AZFdTZdk5fwcgz+3MJ7MFvNg/tuO8/N+HqWwze0OIw3uzGIHo7BSgk1uW2Z4tG/bw8L
	kB6mpXbWqqZYrf55Hj8SGXRM0hpoI9AH0a6rCvzJ7SUYA5OGyfHPkvzbL+lvRvqhvrr1v4isVbA
	z9qZs0u90eiDXJ2Xo37AvXyJxpf5GdOAfcTm3XrCyq96SNk6O/IZLdVH1mOQL0kYBNwmSe6LvqL
	VZHGMrGP/bVna1OrnnPERhgs44G+FiFiY/X41zT1tqJPjtHupbrMlvfBkDkBcKKMzqqXQwh784q
	T8G8Kxl05Koz4e6k3JEwN3QPZyiccvhZwOeAJId8wb8HIi8Paw9g3MSh463XajUaLS5PfBZBIi9
	Y07mvOKKR1baBbfOS77w4KnLgfCubxbSwAazJRAlN1Ls91UBAUG6G2MC+xbiH+0SdsTqsv7awle
	KWryjX0BTy7qKxreeHkjB3MEBGBx9zo3s6LdzTbMlcH7rVXiTLtuhLeZRSPr5qbswdbYAimTl47
	fdU3DOP4RGoCF8CxfgNJS0M0UB9ApjJ8HqFtXpleOdQCZBtuYCQY/wdg/nFJ9eq6BbKlKdT55dC
	M3/j1rZ7aAQGyz3UlNCNqP0tbbt926WHcUfeQZAX9QsMoUgQyxPHxCnZlB9ELzCYIEJN2AmUnXt
	xV9IhgnVdGX0qxdYFl0lXcqA1PuNw
X-Received: by 2002:a05:622a:413:b0:55d:3721:873c with SMTP id d75a77b69052e-55d76a65140mr770899481cf.34.1796247966133;
        Wed, 02 Dec 2026 13:46:06 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55dbcddc13csm203336191cf.19.2026.12.02.13.46.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:46:05 -0800 (PST)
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
Subject: Re: [PATCH 18/32] mm: consistently check MMF_UNSTABLE when
 populating in CoW mappings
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
In-Reply-To: <20261129-fixes_core_3-v1-18-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-18-f66094116801@kernel.org>
Date: Wed, 02 Dec 2026 16:46:03 -0500
Message-Id: <179624796382.2841792.15919708104381848890.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> The OOM reaper and process_mrelease() zap private mappings of a target
> MM, including CoW'ed anonymous folios. Re-populating these page table
> entries is bad: it will look like a memory corruption to anybody still
> accessing the MM. For example, a read fault could map a pagecache folio
> where the process previously mapped a CoW'ed anon folio.
> 
> We must consistently disallow populating page table entries in CoW
> mappings if MMF_UNSTABLE is set, and we must check under the page table
> lock.
> 
> We are still missing checks when populating empty page table entries
> in CoW mappings in:
> - filemap_map_pages() (fault-around)
> - do_set_pmd() (fault-around, MADV_COLLAPSE)
> - the vmf_insert_*() helpers (fs DAX, drivers)
> - UFFDIO_COPY, UFFDIO_ZEROPAGE, UFFDIO_CONTINUE and UFFDIO_MOVE
> 
> Let's fix it by adding these checks. To avoid duplicating code, add
> vma_may_populate_pgtable() and document it properly. Also extend the
> documentation of check_stable_address_space().
> 
> Also fix the check in finish_fault(), which must really happen under the
> page table lock to handle races with the OOM reaping correctly.
> 
> After reaping, populating page table entries in CoW mappings now
> consistently fails (e.g., with SIGBUS or -EFAULT).
> 
> At some point we should probably consistently just use
> vma_may_populate_pgtable() when populating; also, we can think about
> checking for the existence of an anon_vma instead of checking for CoW
> mappings. We should also make __oom_reap_task_mm() check for
> vma_is_cow_mapping() instead.
> 
> This has low urgency, as the target MM is about to go away anyway. No
> need to CC stable.
> 
> Fixes: aac453635549 ("mm, oom: introduce oom reaper")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

used uffd + a child locked in inode-lock wait and reproduced
this pretty trivially.

the new hooks everywhere seem regretable, but I don't see an obvious
choice that deals with it - and we're effectively spewing random data
with this bug so bleh...

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

