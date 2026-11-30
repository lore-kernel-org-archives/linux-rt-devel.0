Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796061961;
	b=HNwrmcwSyk2nxoVW6WN4sxa4A4Ki2CZps66WOKE9/BRIj829HVd1czaFMgplp2U4061r
	 GwSxbHwQopYBqEdMcxaaEVoo0EqdjReOeJYE6LJXRxzMguED4B8Ag+Vkg7MYCsI11bm4H
	 A6Zuy800tpXfGADbUlPgCZcNsYM2HPnP6jo5m7dHGPYLQOsiVdM/00F9CLDj2Rxk1+oUC
	 sNMz1nlPJsgF/M55kLUyJqwPDTkDHXnM8lLmptOOXIO7pSOa8/EktF7AxJdva8944R6rb
	 AvUCf7O85IKUF7raOoDXmcpnOeYAdllOVc83byr2IwxosnxN8bZ1sozKmiv1mV8uFow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796061961;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=sKi6fvpWv87sjPgx/74ObjS0fRKwU9qy1L81lRgIYE8=;
	b=sL9+T59vJ8GSlF6RzUhuCSb9iJmRWPsz/F2vzupjkLSo7I8UcnF91z0WWnXzKMppGXtJ
	 qgyyOvwohjrpGuJDk/A/BspBtT8lPEc3NgF8/xAyqyyw9ny5HXNxpOkai6a1VEqDuJNzF
	 w7hiBlxrLH1ELwuTqxv2TS2dkPqZ9c9P8W0vTyicVB582yh45eE9RqvFO0JbQ8PCb3oIB
	 nv9w1BiQTa+Fe+rPpwo+FM98YDzendDhNz+zuI7a/n4pkYr/tXWBPven0q6wuD2E2i4ms
	 lQdYX5AlgxWTOhkNuBFpaP1ukpxLnt5b7j8zI0Iza+SqLSG+bkKlH5UMSw67e8eF0RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=ZfXStnL6;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36F82606A32A
	for <linux-rt-devel@lists.linux.dev>; Mon, 30 Nov 2026 18:06:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36F82606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=ZfXStnL6
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-5366ae57896so110039981cf.3
        for <linux-rt-devel@lists.linux.dev>; Mon, 30 Nov 2026 10:06:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796061960; x=1796666760; darn=lists.linux.dev;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sKi6fvpWv87sjPgx/74ObjS0fRKwU9qy1L81lRgIYE8=;
        b=ZfXStnL6sB6Mm7n748WVhGHFhb6Y592s5RRcxgVO1dJBQhxmx+0XKmcpvR96/smp+l
         wK3B37v4uhxIaZTAf2T+hIT1BLYQWHAbKbUIDNCderSoeP2pNMYyHhi7HS48d6L6wDT4
         +eiqS/6gj8NJJJeA3VV9mfkvY+pIzG3uX2pqjyXjqQ23kNS0jjgmYhWsP3VOSOo2fWyA
         u/E2HYq0RJwOzRMc4dGYeCBkEyS3uNIljqHlBi/rTKMY4RXbjZob7OAR+40U/0pVmxLG
         S6yeh2cnGDhYRt4I1kfZvump15KGZ7Dz7RIIkZcqe1OVbP93ZCZdluhgX1oZeuJhGgrP
         n87g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796061960; x=1796666760;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sKi6fvpWv87sjPgx/74ObjS0fRKwU9qy1L81lRgIYE8=;
        b=rsGqSOAHRfUdO5tQl8tvGsn+MLoPnNkUCSYIeBWviOfGXfhpJIAX1OehyPa4Z7eYia
         dXCLDkVnPsZei1WAMVbE0gOf4WIpkf61FNPR87F7wCMcLh32iLvpBp7z9D56rZ73Xg8w
         BgbfeC5RvkWCB0JZQ/dobXi/oXgaBZZ9BJeyyxB1KJ7W6/q7ON6JzxUypk5m16Mjfkcn
         bZMr3UINtvLVvTT1dz2ew4DqxbrSAcZbTVK64SIFW29KIKiMT12FSDCW1swjFcXEuVsx
         K2KQOB9rXZJ4DXiMdqO9UGq5Px1GvB2h95/gZL1hkna1yMwaciR/zl9PXqi3D3GoMjZm
         De5g==
X-Forwarded-Encrypted: i=1; AL+hErHusfp6VGJZRjUXFA+e9CQUzWfd39+5evJa1RCoBypR4RNjtpaEB5q67XEuOKmfOsFpKZjh1RN2l7vaEUKs+Q==@lists.linux.dev
X-Gm-Message-State: APuU4Z+vCs9QU1jhiWEa1GjD72130Ly4eZ8gLc9uxANm40FD5aIhZ0z1
	EONpJ+19DjX+1w6TXPVKNlifs8lZOGKsyPhHk64yoNXlKcelt9/3uj9Y3t49/DU8Pkg=
X-Gm-Gg: AZFdTZdqAaC+ieCb9HdXgtby0A20+22ycLqOpP3qQ4BD34fSFw3VmAOFGzxZa/iG06j
	npA1ubosbEJsTY50M1WzaqQDcolMd6NqxL/giDFOyKusRwUt7lZsoAvsYLqZ2q06seMBPk5+sJM
	gViYF5sLzhKeS4moamdAYIW6K44fOC+73v1hIZDF54sNiw2MBHM6ML9iiS4TAzx8wFAOavN0V0R
	vj6IXDsRxtnUm6J2JR8nI1dcWn0p5WGfu37x6DOhslL35t2o//WxmmubfZemAhcmpUYDFB9UCPU
	Wjet9Bot8lAZkJZWjzrpbh+rgTrM7btEcl5SeRdoTxHViOCzU4lUTXh9IzSgs+uWUfuwncNMMWo
	udSvs6thTgyUfoV9ViKx23Mg9FVQxRGJooB1cZlIbqy8eA6zxBES3RY14bJomKimR2E/zDq6dBt
	bqVQtbMF153qEKqnu4Uyq1T8YoW6lb9lB1Eu34wICZP+I2wo7Qz9vG6HILnJdd9zigOY6sPLHze
	pp+JT3k7dh3QUZzolSIfhvdbM0aFMjU+WdxaMiw3s/sW3QzYWf5U5y9AJ3EHskRx22A/qvHsMBq
	u8mv3r1GA+0jkd+YMaEsV2FO+UC8p2S5myJtjYEk8JvIYavgom7BdwExfgWATjMN1r8SbHhuFPY
	rci67dl0=
X-Received: by 2002:ac8:5f90:0:b0:536:65b5:744b with SMTP id d75a77b69052e-55d76ad1899mr701612961cf.63.1796061959965;
        Mon, 30 Nov 2026 10:05:59 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55dbeae112bsm135845151cf.8.2026.11.30.10.05.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:05:59 -0800 (PST)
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
Date: Mon, 30 Nov 2026 13:05:56 -0500
Message-Id: <179606195672.412063.17561164874502119.b4-reply@b4>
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

Acked-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

