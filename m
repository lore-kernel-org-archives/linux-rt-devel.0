Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133362;
	b=ZwydZfdix9Qn5xZ/8epA1ewIVsLli9q1uDs6CEplIQbjFM7rc/cFY8p1j7YsEsPtx1Ld
	 vneQ0XOQOdV1MwPPEJu0ekH7Txf4NCzAZ8xMZ7ccKT/7auxOPR1XpBXNNAS2TQRu72CSO
	 NTP4J7PhMvoeCKLxDVOCd+A7P4XldH9AItDCsTW+VhgGAru2nZKsBv2Dm7PNEv856fUha
	 iQBL8ygapaPpKs7a7r6klDKK7BiREqaO/rgVVJ1sN0XOAAYVUR7ThDlTmXkIdODQX88fI
	 LL/eM0vWBN61txs/UHFyBZjwSDdCHixbCy4uKBzWcTyD4YsZam1L/G7LMuE6LVlud/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133362;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=eXBWzu0e6z8OG7uOvte6aDqb2e3Vuh7OKyGiPCFsrQY=;
	b=tnQcb6cd0OPw0fwq6s+2sOWlx0L6sdJC96ujcUMOxFU8vVAZ3uYHzD2DuuaGKHgWRYbN
	 4PbFugojwY6v8kS0DCREy0kEtsz0uq/Xn0ucRDHGMUIbhoAOWRCgI/hRXTfvG6zSv4WUK
	 +oNLLHArBzKJRk6DA0F4BR9GZm8FaAFriByAjmilEepoKsYhFW974qOBID4iQ5aUd1fx/
	 dOyBYyoWCZ9UOiO+55Vx01nDf5GrSKLO0ixV90GIuMbpC2atIZZoN8qdGMOUv588Faeo7
	 ArBmeJ4Y5v4468wuzPxxEd6z2hmRpaYPrHXkLJwi7Q8BCTCLD8sxs55/NcFZbUN0Ryg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=TdcL6ioH;
	arc=none smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3507606A325
	for <linux-rt-devel@lists.linux.dev>; Tue,  1 Dec 2026 13:56:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3507606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=TdcL6ioH
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-92130d3ee15so104837026d6.3
        for <linux-rt-devel@lists.linux.dev>; Tue, 01 Dec 2026 05:56:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796133360; x=1796738160; darn=lists.linux.dev;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=eXBWzu0e6z8OG7uOvte6aDqb2e3Vuh7OKyGiPCFsrQY=;
        b=TdcL6ioHfq1X7kgb21Et8sjaTrurLnBu+3Jv//Eo0BrGR9UTphTFMOdSgzYlFBJRlS
         e6p99p6KWHArTs3WJOEE/K8jroI5Ug3N3ovOGobsdMvhCS0OXBlzfD2ZgE0+lCl6pD44
         ckQCWbTy4Zb/Hfq2M62gGLwzuOPeItZ1/VEx/EPDB0w/aJ+YXnFKI2faY1IAa60xuXte
         vGPJM+2/eb0k59AYgiCqSQN9eTXz4HFchNVvTdbwzU1p19FSjrjI5GGOBvZnfBpb+Xdb
         jF/v0KoiUifkvzUjvL/H8Ib6P8OcyqRpLkVJRA3d5TsP7ltQ6nGZVMjx/w1FpiLvCEEM
         YDRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133361; x=1796738161;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eXBWzu0e6z8OG7uOvte6aDqb2e3Vuh7OKyGiPCFsrQY=;
        b=JenH96xLOOIU5voJqtR0UWuUhYp0w9xHI2jLnGw4pFHhMamP7CQkmYhCdsUTJyvdTm
         Rr+jAuQCEehScAdlnMJAUPGutJU7+RrFULEG3Q2y3ohrg2Z4A8IJD7ybgYJoVtEeMeNW
         OBmYSmLyztmPf8NXHfYNhwO5S4WtQR5y4iJRYAiOhcILQl4GjJ6+MfLUydcbbgBwGogM
         H/b/QAdZ4Ubrim1QEEGOr4gNQq6/3RLtIdQ8EDHZsdeXOzIpKrftCpg4EdJqHpTOPqNA
         hIjbSZISFU+5VAIq+w4aMyoOLVWvh57EIibivMEY0r95BJYk41gAEeMzdRdJjDQeh31e
         mNAQ==
X-Forwarded-Encrypted: i=1; AL+hErHk8Vgx/f0IlyHLz9oT/CJ62+3j4+FYpYXYBjLV2c9BIim8y3aJJXb7nAu+Zv448h8vXMljEgdOgKj+OxGp8Q==@lists.linux.dev
X-Gm-Message-State: APuU4Z9flOjd4+qLBXSkfEJZOCh0uAKekobf1Y44xfOrfwwOwSiI6ukC
	ZvpzvtIHuMEJ4baSzYpJy/twRixduQcURqCmgme0Ph6RFZoVh7PhPCsDYBkKjPhOb70=
X-Gm-Gg: AZFdTZdHZ4vgN1l9CMG+3mhXOAc7T/rT7GWFUoWsZ4GvZX4pkjOuyV72bgChb7nRoF/
	cjDlkILHk20xPzaQ0SmsX4G9mQYsjmOM7/f4Rr9lVso4jmkrzFl9bAUKkOmH2xCgGYbYHrcqaQv
	x8WO8dafncmqWkjteVeM1YJpVrnZGMslwtkfP6baApAlpQnU3oX4I2qSfm+YbAOLtFHLfGuEr8i
	mDd4GKx35q+VXHhZ7Zh1lyCak81XhHhRen1crdsG5XI5cUfWcb+Stt/JspBDzrBb2km246kjeP5
	9r4kHyy5NVQsU6Yqp7rFTaHSnA8gycC9+X6sQYeRMFM84m7bUNrdvt2Q9Ouw8i5n/gkLR1gyc0I
	Di7llUS7+EzSarmL1d6+3YdwihCgCTfPhgTs+mioFDYagS1axghyZSsvfEfY0EOcyYLi+Wbf3Eq
	BcGRbtXsB2EBeko6wjJ7Vmm/IIbZWUtQcUD4O1ME0d6Ov0M4x9qGA8IkoL77p6ZZlHZxy6rw/tZ
	ZnLT2YPvk9B14iK0dlZWWuvWwPeqqACsAVuq+HhKuuaVvVG4nhcfT6/2AxbfqxYN3cLGLVNDNu7
	4lQq8pZmSqzn5TG0htPVDBTTS3Dzdst1Rj9LbFKaDraAV0pfjuXvOSsk/2H7ZwVA+rPiqjj16wn
	cg7HR3mc=
X-Received: by 2002:a05:6214:1c0c:b0:921:21c4:1d53 with SMTP id 6a1803df08f44-92134b9cd13mr711625106d6.50.1796133360461;
        Tue, 01 Dec 2026 05:56:00 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a08552sm321574406d6.34.2026.12.01.05.55.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:56:00 -0800 (PST)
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
Subject: Re: [PATCH 21/32] mm/migrate_device: mark folios leaving device
 memory dirty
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
In-Reply-To: <20261129-fixes_core_3-v1-21-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-21-f66094116801@kernel.org>
Date: Tue, 01 Dec 2026 08:55:53 -0500
Message-Id: <179613335337.412063.6101109255640231969.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> Device-private page table entries are weird: they are non-present page
> table entries, and the device can write to the memory without the CPU
> noticing or the CPU page tables reflecting it.
> 
> So there is no dirty bit on the PTE we could sync to the folio. And
> usually, nobody cares about the dirty bit for these folios, as these
> folios are not on the LRU. Device-coherent memory has the same problem:
> it is mapped through present PTEs, but the device writes through its own
> page tables and does not set the PTE dirty bit.
> 
> There is one problem, though: when we migrate such a clean folio back
> to system RAM, the new folio will be clean, and will be mapped through
> clean PTEs.
> 
> Consequently, reclaim can discard the data if the folio is lazyfree:
> 
>  (1) MADV_FREE on an ordinary anonymous folio makes the folio lazyfree
>      and clean.
>  (2) We migrate the folio to device memory. The new (device) folio is
>      lazyfree and clean.
>  (3) The device writes to the folio.
>  (4) We migrate the folio back to system RAM. The new folio is still
>      lazyfree, and clean just like the PTE that now maps it.
>  (5) Reclaim discards the folio, and the data the device wrote is lost.
> 
> Similarly, after fork(), a child that shares such a clean folio can call
> MADV_FREE, which does not check a clean folio for other mappings.
> 
> So let's fix it by simply marking folios dirty when migrating them out
> of device memory.
> 
> This has low urgency, as it requires MADV_FREE on memory that is
> migrated to device memory and written by the device.
> 
> Fixes: a5430dda8a3a ("mm/migrate: support un-addressable ZONE_DEVICE page in migration")
> Fixes: 8315ada7f095 ("mm/migrate: allow migrate_vma() to alloc new page on empty entry")
> Fixes: f25cbb7a95a2 ("mm: add zone device coherent type memory support")
> Fixes: a30b48bf1b24 ("mm/migrate_device: implement THP migration of zone device pages")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

