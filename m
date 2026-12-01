Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796132839;
	b=4Wdj6J3Bkkmkfnqs51Fd8j9D3ja7CHjUVZCAEkdSjNoKJC1c33PxKQNcoRU+Va0f5cDH
	 7lSDkF1dnqmWLMK0g0YEOZm+t6iazP6/UCHhX53NWBXxlQT9GeWJDvkf001y8dlhwher0
	 VPEtBm2V2t45N1jHtDCvBfnWKDC8UEpUmlwHViWmspjqkd8Rd5ks6qaSkaXAesqXrki5H
	 oepjrNlLAU8rl0pxsqjDZAdJHAk6rH8nHgkrhsMnif7sOWWLhiEK4kxOmlTsDX6qG3clu
	 DuAxxqxNS18TKeMFgO6JWFKNAaHtYJBPOmbgIbdG4iRcDy39Q0cof+5D9ufidabJwpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796132839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=tGq4fh4pVnfEVeI5Z7NEtf2Px+5Gn3tSBo+nGiJO9HE=;
	b=aHttG4m9MdAqVif5iMDF/E53r99lFSeaA8UQ69JYrCEsfJqEol2QQ+f6RgsdbnCKo1kY
	 Gq5cxfCNMln8xWFKLDhvu3+OKIuMZcs0xRFC4fMb+SVKWmGCR0eua7KZ5F7dPs8zlqJxv
	 5eP+gbr252TPYTNZ/xFYHYgYRAaODHKOhKKDqG6g57+4R4jGShqm2ihwFbUsx6piDKDKG
	 xq9oOb3qNVfHyaxROkDUWrpXd6z8usm5abxh2rlkO5GmSNDVldWakhksS3A92Co17u1n8
	 6A3sBwLvQYBovrGh67VW2LCSueSA2OawSyFEfoz7g7UdPWDGIY1UpGGS0kaUhGz14dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=TftpHnqX;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1B5A606A327
	for <linux-rt-devel@lists.linux.dev>; Tue,  1 Dec 2026 13:47:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1B5A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=TftpHnqX
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-9495c633eb5so664497585a.1
        for <linux-rt-devel@lists.linux.dev>; Tue, 01 Dec 2026 05:47:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796132837; x=1796737637; darn=lists.linux.dev;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tGq4fh4pVnfEVeI5Z7NEtf2Px+5Gn3tSBo+nGiJO9HE=;
        b=TftpHnqXsSXEUG9sXoUBY73aHBxoTXWLRATmSuCbeaUg/ODFG63DwtJQLBR/wg29qM
         PQt0j4NdbzxJdFExj5HT5CD02q84vzCoL8Ywq/A1yOrBbAJMoCQR+iUo5L+5ZJ4kjJJV
         8dqYZ63hymcLNWNYsCh5ahbbXmbOwQG1H/CSsHcbv77pfzCyi8PaRffT73G/jF69L7V/
         Gcb+qUsf405pnhqt5vOfRnJY3bf533/LhphSFWGwBVM41U/cR9bDN5v079NgpIkvdfp1
         Ed7bX4Rg8osgb6hBZFVBjPdZVluegVdMupArISUMNqG5UtTMYu5Naf3/IwfL3b3Mr0BM
         1z0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796132838; x=1796737638;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tGq4fh4pVnfEVeI5Z7NEtf2Px+5Gn3tSBo+nGiJO9HE=;
        b=cuI6ljVXLQtsrUIEOn1Q5nVupLKDlUiDTG4t7HJHTSbJVKTcdt405rZ17GzaWasq6R
         rdJ9LcCIpLdzU/yO1YI+4orp9nnjVb1Rf+G1Y/r54WwFTtXBJigFdyZRNlEBKzJOOp1F
         lOB+konCkfKCeIZCcyy/sMi5HTAJW1sPshhT7l2NYoBrgT4Njmu29z+v8BwBfwO2Einr
         N+mcWtzxnFSAPEzdcizZ1EAbA3vhsH84Q7BGfo2Gkqd4c/bLHL3Vgpq/B70F/mdrAXUS
         W45gsUv8F8l40joW8RI/AVh5CL9JSF2tYOcXkHBjvhXntoxKzfS4rlJ1soJMxHkFMeNs
         s4ow==
X-Forwarded-Encrypted: i=1; AL+hErHphmTNexwznNQt/0FV1UH3xMXFVtMpFXcYkKwKRrSs7w/WWeYFcBkN+ABoMKqRgVg92WCe41A7qqzKR7OhAA==@lists.linux.dev
X-Gm-Message-State: APuU4Z8SLRPr3shhHjDwEz84/g+fyfhpniAC9GHiVQgyHM4XDsrCaqAi
	cmm0Xq+g+Cmo8g1cF2ysWRtR9i3hYVv0xNEed8XtP7z0PvYrd5drRy7CfZKiv3tMrJg=
X-Gm-Gg: AZFdTZfAQq0ScRDzGKN4GipzH+8T7JJWO4IrjhK3tO9roOb8HZx7MqEwx+hfERr5LV7
	e5wQmFKYETcY4vVyn0iGPJGhkYOdn73BqE2X0xOlT12b+xlgxIR15unXQM9y9lTK+PUt2XIRt50
	Np9s8h7jyOD09ixrgBaC5meJl3cS5LwP2KufGMwYle6926i8AakUMDZ2lveDTh42mgD2HdkdtvA
	WnCYuwUxgRZM3cKBP1mYberYyHmbsTbIQReBAQbZ1E0EHYHQ/S/33h3+SWnfPGKMJxkdzxx+ApQ
	+UJ5IFeGUxsKxjDw6+XFQj04c/HTWBv9T8BNgLwLa8nIQXsy6V5pl/5zR9GovB7AlUk1rkwJ+7b
	Xs/KMxK/SakutW3Jx9fl9MGDO4PhAB7Pa3C/8AvpQxd8H3wQ9+Nldv1OwN04LaeINL2sWxg4P20
	AI+bzuJ1QBmXNnCBwVjT/LHEWae5XfNcjcqRSN3fslsN5R1f1Fm8C1b0t3pqMdZgFzCXDzBuH99
	6GuXVaMKlQDbL83pCw1cyH8yYPyFZXDK5Yo3+rb/esHkiAmCpnKs55SlJTf5OOhZh9viOe8TinQ
	ysVmzwBNOJFY6sKCRcpCo3aPh4l0+SvshPjzkLb91VfhKquiD8ZFrpSsvfsvsq2YS1zQKl4oOAD
	zwpuD0pk=
X-Received: by 2002:a05:620a:2310:20b0:94a:ffb:6efe with SMTP id af79cd13be357-94a0ffb70bcmr2642499985a.65.1796132837357;
        Tue, 01 Dec 2026 05:47:17 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb34a8d3sm2842980885a.10.2026.12.01.05.47.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:47:16 -0800 (PST)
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
Subject: Re: [PATCH 01/32] mm/shmem: count only the swapped pages in the
 requested range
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
In-Reply-To: <20261129-fixes_core_3-v1-1-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-1-f66094116801@kernel.org>
Date: Tue, 01 Dec 2026 08:47:14 -0500
Message-Id: <179613283474.412063.4571680469394441258.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> shmem_partial_swap_usage() counts whole swap entries even when only part
> of an entry falls within the requested range. Further, when a walk
> starts inside a large entry, xas_pause() can resume beyond its end and
> skip subsequent entries.
> 
> Consequently, we can overcount "Swap" in /proc/<pid>/smaps and
> smaps_rollup, especially for private writable mappings where the
> function can be called once per empty PTE, but we can also undercount
> it.
> 
> Let's fix it by clamping each entry to the remaining range and advancing
> "start" to avoid counting pages twice, and by using xas_set() to resume
> at the first uncounted index after cond_resched_rcu().
> 
> This has low urgency, as it only affects the "Swap" statistics in
> /proc/<pid>/smaps and smaps_rollup. No need to CC stable.
> 
> Fixes: 50f381eccefd ("mm: shmem: extend shmem_partial_swap_usage() to support large folio swap")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Tested-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

