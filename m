Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796078519;
	b=A91M4RPiDB+uugoCS6CwkB8rb3uzMeQXgqgyy74am1wzQKKgwUxxXJ5Pl9t/nlt0f3qD
	 1me2/nyfBKnIViPJFqqRrb3d8WT3s7AY2fa4A2iYHry0mtDY0fXPYZqPYImCP/ZNkE3He
	 BUj2cZhCLKCVEUE16wt8Ctt5gawNBN38J4e7chPsfTl5gWAMhuPYv+r/ZdLaxCsVH8hs9
	 xTHnL8EA7Dr6PXzwpHd9oQMTs7GT2oAV5sR0kzxVAFBPEhllmqmyX4P2/Iex7ofj0QI5O
	 w55QUzDLGRhIGwpDhC98k29mJtbPBAuXufzOAJI1PAAb/ItZNGYqw2xoPRpZ3wyEOkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796078519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=2Ti4oC34FwT9UyrsVvfSJW0F8NguvOmdJxqFC8bZEq0=;
	b=SfR5F0x2+RTsY2jkHrcgEfpcRTNKBURNwfkjQawbDqGmee43P6QZ3odQkfJjC4Q04ClX
	 3/CCSIB9bOodD8xuxM+72jUtoR97uwoku4yp3pTsqb0fW9CXjLMwDDhESFqXJmtoQOLJJ
	 VU/E+GqQVZHGGRj7QWz/7QbINM48S2K1CVqXZeF7YMnDdsEhx1df49c7fLAbqz/Nl5UiQ
	 66WsxpeblS0mJ+KPtBd6rlVUE9CyP9p7BrjwMBW06DYea3Hu6rz9OYOuqk9MoTYQX+Qm/
	 RdPTrkzwcDbYggDOnsYeseoWWaMcutkThYmgKOZUfckzffP/C99HOViOwaxiCxOvfDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b="iyuWHH8/";
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3CAD606A327
	for <linux-rt-devel@lists.linux.dev>; Mon, 30 Nov 2026 22:41:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3CAD606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=iyuWHH8/
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-949657a20d7so989588985a.1
        for <linux-rt-devel@lists.linux.dev>; Mon, 30 Nov 2026 14:41:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796078518; x=1796683318; darn=lists.linux.dev;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2Ti4oC34FwT9UyrsVvfSJW0F8NguvOmdJxqFC8bZEq0=;
        b=iyuWHH8/Nus4CWFd3srvZ2bYm0SyNz2cLRWy71zKtiOeSsrkBvqJqceHKVzcxH7HGd
         pfqO6N91agAE0RMmzqo/0TYzk9NOHwgMmnjbE8dq0El9iTEe1jo7HsnvxZ6ar3QJbJsh
         DdRmit5ZdxffFlghi3iUrvDBxtWB2RmRvXMGw0GzdLsLqDV+ZvPXyVgFeEeITge+eSDA
         gaHVS1vuTqz984F2wpHq7nZDihlHUWlZIpSga9NxWwec6GyvISfsY3r8RpmbODh+9wPF
         JzI9RkF9zPUKla79Z30Af4dAhK766tvkCLJLKf9nDquIFiSYhHcIdiAJ6aPysoUR3YdN
         7cHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796078518; x=1796683318;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2Ti4oC34FwT9UyrsVvfSJW0F8NguvOmdJxqFC8bZEq0=;
        b=zYXUpnUf1XiyOoSz3No6PQgzRqts+GxfwYqZqIY9eo349Wu5E6pJZAjFhUORanQGh/
         3Nny/onDO+Epe/WNK7CMapUemHdXTQRSmOP4fKKRBs4tEUGgdg43LIpX8fQbH3gIkitB
         wPfDMHWoCVBMNVLKJLcd/njItvX1/rU4Xdb3FZSbv4xzDx1pOxGZfFVTDKb5zhnI3swJ
         PKsdlE+pSW8Lqp/hR45x0xdAUPXj6y2sh5Fxvg6TAhj1fCnKqE1hvUA7IQew4ecmZUGj
         OthA8CAoWq1kuBnNuvMqBakNvfMP0y4MhnHf4YXAA15o2OAK2io7sY+I1/8YB4SDmWqN
         8fbg==
X-Forwarded-Encrypted: i=1; AL+hErHqaNl37joxZvETLwUI0D4hoWu9LdOBNRC9cFj1MKn+nU6j0J7+V3Z23tdV2yxGQoRHGnudBFKnI66eLkPzMg==@lists.linux.dev
X-Gm-Message-State: APuU4Z9+1w/LveAaCKSR291uVqBuDDhXH4N97a5oeosQE6oLOxKNHyn5
	4STQ0fMvpzBXL/u4I7/+tLO6yEHRR8qjFlDZTRwZb4KReiVAGuZKA8aOPGCYN7o2+Qc=
X-Gm-Gg: AZFdTZdifHkHVJFav17YPi6jHM0xXg5GGP2U3a3fXVJ0mJMcCLgFBDFj/JXDeF+nb8H
	LrgSPWZdgm9IXKprfy8FloUSL2CwIiQhHNpppi7fZBMU4yyd8emXGjW2JIADLaXT+vpDR9GmDcg
	Yyvp17aGnijx70QrAKD3z/2Wb5D4VneTCq6gGtLq0yIVuQHGcjw0P6epGutS/VHA5iSNus7oHZZ
	yQDcikOwKe135Dkxape8K62TqlEaKU1GYv/DGKHofYfogPeRQWyH0chV2cL90RNT8juOGbisvfM
	lkutE22IOoC7CxTLK1FmtoKJa2WI3iHfi+z7GAvsaH+z4hj33vMysPc299xmmxQmUfks+VEitI5
	ZE4TRTp7IqVWndYt4aphKsMyj+xMGse6+eQcD81bTKIy7BPVliV3r1n3OL7//bdnM0I+sXKz3XU
	IFNe9JWjWf7rTljKdZhZMP4BXnrgtY5iapjlBp5vgyzyvdJnc24pP0hSGn0In7WLxg+pe2H8oQw
	n6NYO0eer7t5g5o1NiJQ9WskaE0RNewasLmq1ou62VEvZqj1dkois0KRlG7Pnb6H/XCaoLyyoan
	Xh4k0AKtozD+nEv3iCXxwbbdZuAHt5C+IsboySYFvhoFzVSoRYw4uViD4VXleB6KAMh5wGoWbel
	GZ5lCNWfMBAOx92mXYiGULa51LTO+
X-Received: by 2002:a05:620a:27ce:b0:949:9388:41db with SMTP id af79cd13be357-949ba9f1bcbmr6728232885a.58.1796078517821;
        Mon, 30 Nov 2026 14:41:57 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949ca6a0693sm2422051385a.20.2026.11.30.14.41.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 14:41:57 -0800 (PST)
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
Subject: Re: [PATCH 06/32] mm/shmem: seal the size of SysV and shared anon
 files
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
In-Reply-To: <20261129-fixes_core_3-v1-6-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-6-f66094116801@kernel.org>
Date: Mon, 30 Nov 2026 17:41:55 -0500
Message-Id: <179607851565.412063.2683253406086915180.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> A process can resize the underlying shmem file of a SysV shm segment or of
> a shared anonymous mapping through /proc/<pid>/map_files.
> 
> We account these files by their size when creating them and unaccount
> them by their size when destroying them, so resizing them can underflow
> vm_committed_as and the RLIMIT_MEMLOCK count of SHM_LOCK, and add pages
> that are charged to neither.
> 
> Consequently, an underflowed vm_committed_as lets the whole system commit
> memory beyond the limit of vm.overcommit_memory=2, and the RLIMIT_MEMLOCK
> underflow triggers a WARN_ON_ONCE().
> 
> Since commit 77142517990f ("shmem: update memory reservation on truncate")
> we adjust the commit charge on truncation, but not when writing or
> fallocating beyond EOF, and we never adjust the RLIMIT_MEMLOCK count.
> 
> Let's fix it by sealing these files against growing and shrinking when
> creating them instead, similar to what is being done for SysV segments on
> hugetlbfs [1].
> 
> Truncating such files and writing or fallocating to them beyond EOF will
> now fail with EPERM, and F_GET_SEALS will now report these two seals.
> As udmabuf requires F_SEAL_SHRINK, it will now accept these files, which
> shouldn't matter, as obtaining an fd for them requires
> CAP_CHECKPOINT_RESTORE.
> 
> It's highly unlikely that any user would rely on this: e.g., CRIU only
> maps and reads these files through /proc/<pid>/map_files, and only
> resizes memfds. A search didn't reveal any other relevant cases.
> 
> This has low urgency, as it requires CAP_CHECKPOINT_RESTORE.
> 
> [1] https://lore.kernel.org/all/20261125-hugetlb_fixes_2-v1-17-db27fd2f71a8@kernel.org/
> 
> Fixes: 640708a2cff7 ("procfs: introduce the /proc/<pid>/map_files/ directory")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

reproduced the wrong seal reporting and that previously successful
operations now fail with EPERM

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

