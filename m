Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796189783;
	b=haiR0llttbATdNAOspkeDKw9t0rwyVrvJjrCzl8Wq5QziWNR5jO8eZ+m6jb/oWnZCdMZ
	 YZuKKT5kiah+mYiqmiXvhi5oUm9iBIFFGehAQnQBT4Jnf36Q5JTrWOZ1qmuOnSY5KqbSR
	 GMT0d8Y9ZFOeQB4YAseeyFugyMXurOYkJeYAUPqGCaQSV0BKgDde9HektOk0E5XDTVdOG
	 fZk/bdMuwcKborchW3lMvOw+JAp8Lo1nQP5dpal9lZ9zJXdMCYvLawodUyWtlbaKQPUSV
	 CFE9dkbEAGoRiK94Enpg0wxIq0aueQwvsZb4ljBTk8/Nd4Dv23dT64CZSdnHC/hs7Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796189783;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=zPqzRGauaqg6OUDSp3QUrid+PnKHr99xxwPoOcqxzO4=;
	b=n7OdFdUkfadju/y9jrIPn+0p5NaPjDP4b51JTuEu4Ba5QC/2rMkbY2xH2lkDGX87sB29
	 uJhdciS8fJQw0DTtdn8mc1YQeI8ZJtwri85In0l6btqYUxyzyEXFyMxNIKoF4g60ZW6vC
	 Z1B/8+edXeS5oQ75AbeAc6s8F0S2OhqKH1mIopvl0qgsaQ1ZkJLZhczbC0kP+8IdxyHTp
	 mhEMOsyQAfFsoxEOuGmNOSNSORU9FtLG8Wl8BiwnkR3P6tqz9o01cByUrq1fnIuzt3rKR
	 p61OCjYxolBsC/CzWW7Cab+nOqZVXlX8X8Wn0rP/8akFvR7yy4e95QZN9yyNZjW60+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=O5pUWc2o;
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B4FE606A322
	for <linux-rt-devel@lists.linux.dev>; Wed,  2 Dec 2026 05:36:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B4FE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=O5pUWc2o
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-55db674106fso78887501cf.1
        for <linux-rt-devel@lists.linux.dev>; Tue, 01 Dec 2026 21:36:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796189781; x=1796794581; darn=lists.linux.dev;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zPqzRGauaqg6OUDSp3QUrid+PnKHr99xxwPoOcqxzO4=;
        b=O5pUWc2oLlTTh70x6e+bgy6uVGZvnHa3fvdvOQAxhm9SVV0B7PIZww8293pYNEZo0W
         7Nd+nfxkNEuhoZmkMfw7sWu5q9oVp9I7ouXZirSraKp4d86h+a66+hl1/NNE4WX+LggF
         9gSF/Re4JUMsLWgmShTNsYEiYD5rnCRcxBAPA9LC9t/sbC+ak8F4pn9KmtwM5C+NB+Jl
         PJWSiCNlg8QZyw+fT2HkqVO2grq6JKggH7YZXPPTUtlN6Nuvq7Uv6M2XI/XvwyDMUQOG
         nNl/xoYkBPb06j6dFYp3Wfjhh9TT3C93wXxGhf/pkFkYLq651Cp+GBe8tBKA5xUwoOTr
         mtsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796189781; x=1796794581;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zPqzRGauaqg6OUDSp3QUrid+PnKHr99xxwPoOcqxzO4=;
        b=NaQXabPsL68tVTcsX+s6bFW5Pgd6o6h4Sj3ucNT2INDvJ4jpMjyNFVT1b9grFlMuB3
         R7OOI81biUZDD2BhJwfkX/CNqhY/DzPxeNXKZhbEVzVjvB8qrZmI2+ij9S2cPVYjU26g
         LJBaRn5u/jXGMCmvdll139tfZrGkAtE9gc2gaebYpCsWYwbrICpocsdtUlBy9EJnrb/Z
         pgfgz9a8J7EhVTBb8Jh52VXkbKsD6fkSc3A2AusaMnCARlIxirjkothwJRnTJMxU/Wnj
         eP4ofWxszBA++2gQ5j1SvdWm65fcWhmOX9uh2kIsIMNfBa3fLI2LQVmzTje9PZowZoBQ
         NOoA==
X-Forwarded-Encrypted: i=1; AL+hErE/bNrqMbyl8FTQ7c6lS0hU++PTIfdlb+hWNUaSnY8mVJ+Jy4VjLfbd9hG0/hvrHE7sbROBkJA6BSCTdmV4Yg==@lists.linux.dev
X-Gm-Message-State: APuU4Z+JcyDrjgRgckvw7c9/dCWjb1uWookYZMZUlHBEJVQy3bj5/sVI
	yJcnwtt3O0FXRJ3EgoXOf5lPYnsayYixpuMsCGhI2NrmSgZdo2BQayEOMwbPtc3Kmj8=
X-Gm-Gg: AZFdTZfJNFL7yIbFzzr22eg2LeB5UKdmECNT/c6Rd4MmL/k/4ifNnjbq29SJ7/zol0v
	3aEXRwIeO8bSf0DyUAE8Fz7Y+6AhflomWdNpqlEu9gO1E86nNjQKhlFb/h+ZiQnM9uvtQj/b+ln
	4u1QufISBdUymlQIuhS+dA21RJqL/UzbcoVuHNBspGzo4ZKjOocKJMJhjdtGc9o/WCiljaCRjC0
	PP+jkgm0qM0NTTqL8MDPB2x5PfK7MQxKsbIPM+sX8bY89Z+S+yb+Xb74LeqXpMMpODKhk6Ud9j4
	0fELiHiXE83D2LpSIrMSQ0MbbxKUwwLR7R8H09Sr8yZbQWd8OpTwckHFAQ9/q7aKE9hwihAzX4S
	YBsZtrdZ57MDZpeCxxXpM/eJBe89UhPXN9PxxZ82jEmXIfHZLDIM6ZyHoAsYZePYKInZtWRtP+L
	yzTJB1BMy/TMJ8xRkQbZHof6NApGIYXVMayn40B68YDEXwtHPzqJ9rO1Zal3DVrPZfbwQm3739i
	jQy6hOgrhSzqvnNrJaf1Nx/B3jZkRpa1kn+my1MCd8yDef5/h2DwyBfPI1DCjYmzzVi2qqYcGAa
	QNr8H1Vy/g+A+bnM9re+MOaidgqSVgLNuFSCVOCmnJVR/IhKPRPkvvnzj3WYG4ci3w/4BEmP9Xr
	oUKL4psg=
X-Received: by 2002:a05:622a:a38e:b0:55d:3576:dfe1 with SMTP id d75a77b69052e-55d6fce27f9mr601919781cf.19.1796189781434;
        Tue, 01 Dec 2026 21:36:21 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921645f50f3sm241148926d6.24.2026.12.01.21.36.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:36:21 -0800 (PST)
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
Subject: Re: [PATCH 09/32] mm/khugepaged: check for uffd outside the
 i_pages lock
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
In-Reply-To: <20261129-fixes_core_3-v1-9-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-9-f66094116801@kernel.org>
Date: Wed, 02 Dec 2026 00:36:18 -0500
Message-Id: <179618977885.1767256.10130010747849968545.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> collapse_file() walks the VMAs mapping a shmem range to check for UFFD
> missing registrations before filling holes. It does this with the
> i_pages lock held and interrupts disabled.
> 
> Consequently, a large number of mappings can cause excessive interrupt
> latency.
> 
> Let's fix it by moving the walk before taking the i_pages lock. Hold
> i_mmap_rwsem for read until the retry entries are stored, and take it for
> write when registering UFFD missing mode on a file-backed VMA. This
> prevents new missing-mode registrations between checking the VMAs and
> installing the retry entries.
> 
> Move hole counting and retry-entry insertion into
> collapse_file_mark_holes().
> 
> Also pass end - 1 to mapping_rmap_tree_foreach(), which takes an
> inclusive last index. Otherwise, a UFFD missing-mode registration
> immediately beyond the collapse range can incorrectly prevent collapse.
> 
> This has medium urgency, as unprivileged users can trigger it.
> 
> Fixes: ac492b9c70ca ("mm/khugepaged: skip shmem with userfaultfd")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Was able to reproduce/validate that adjacent entries in that off-by-one
overlap can now collapse without EBUSY.  Also validated that actual
overlaps can still return EBUSY.

Hammered on the exact conditions dealt with here so decent confidence
this change is correct.

Otherwise seems pretty reasonable to me.

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

