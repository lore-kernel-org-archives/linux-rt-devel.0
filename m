Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133283;
	b=w9XM+4VZsH7dGIRVU+1ZoKXLqyOzNl/Rz/VdFe5gpcqwoxbcDp07wbFJNzNDyu5d7//C
	 0P6P9I6xMURlq2MjYkgGJQqAyP+OY38qQiu/IDglrust7VeVyrCvyEsRbY+TD7XxJbHSH
	 6FyzdA+e/VjNp2aqcNZXmqN49oKvE+vnXVMURVDQfwRsV3EXF+xTPipbJp6yItEfErSwk
	 zlcFBCB5ylRKvaDMW7pPmEW9klrSE/qcONnTijZKh/eKjcIvlyO7W2GMTUN8L4nmrZbyC
	 3yrkZnLqlTovo94Y9GTFJhm58Bx4bYGX1pJbLlzfpzHIEeItId9sPLZaLo0LolBJGnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=Q76tL/2AaXzotuKPUWO8woY2OJcOaBVsX+sIzjFORwo=;
	b=j1jQiH3XBL3ytP0/0RbZAEOGeEGA4p8S3SrhZFekWeAER2dJQ+L+SGF6NxkwerZTLH9u
	 uwCo/7nYPptjItGLSz02zZcK6DCTbPS3+L/2JyofX+yAJqxwaspR9DQq74oIdQ+gqHGeb
	 566cIm4VX0NXy0R1YnSLTWpMuyONnGtPXoeABWPvti8v5ISzWSpnsb+zDGKKCGQAmMnT/
	 8g8qU7kamDMgMsi1sfbR6WNZ6AM9/opp/2NGAOnWlNMsjPWG/MeblFYmQaCo6E+9sDrBT
	 s2D+vtg1s9b21rVokXdqByoLC/T/ktvd5GmfrlgCU8kc4SxFoR6MZCcOO3mNZL7qbwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=Z17qTfqn;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4B9F606A31A
	for <linux-rt-devel@lists.linux.dev>; Tue,  1 Dec 2026 13:54:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4B9F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=Z17qTfqn
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-9495f083657so1256419085a.0
        for <linux-rt-devel@lists.linux.dev>; Tue, 01 Dec 2026 05:54:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796133282; x=1796738082; darn=lists.linux.dev;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Q76tL/2AaXzotuKPUWO8woY2OJcOaBVsX+sIzjFORwo=;
        b=Z17qTfqnPuQp0LziQtg2LhAlmvWdsdfU9zidO4YYgOZDxLy2VKKvqXE9rS+ab9FIc3
         XRl1FmesgmZkoKm2zP7XWI8nGLPmm+DSDU0pBDDsMPfVrZmUVnWdWzi5wBlAHPfoRw4L
         XVxEdK++NIvdqWGUaeUfaWOyM2zY8kVOBg8lTJLjx8iTx+F4UVUaN1a2J7ZYLYEGkhPR
         gjQYLp0VXDSStSj6MKGGDPuj05djpaNK54kBaFMZZZnyi9g4V3k6CZLZU9w32O/g7Kxm
         7ak6zzLmLYFot89GCduOGrCDaP5gZLekn6HsCjtZvKWi8OGRMF6pncnNeAYVgEhOlGSs
         XMuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133282; x=1796738082;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q76tL/2AaXzotuKPUWO8woY2OJcOaBVsX+sIzjFORwo=;
        b=IeovLon29SpccT4Oxe6wnehjTN6A4xELUt9ZAKT56RktchAQ3fIaBGZBC3Ec8gk3TY
         vNx74vNR0UjR52tKnkTF8LuyW/UFeTLpNxweVbUkoc9slrQvVtZGzZag3LF9zmhn1fH0
         EmoLFWQpuwYwgPdmhtLUkhAAOH6bYro/w97jfXZRhPKazJg7IyGb1FYqGMJiPSyeTZMr
         dH9w7nEmAoCwqO8kEgHxDLxG3REUZ1qizVw10vPjWj9/xR+vcHm0e1fdomr/zQW8+EiY
         CpOKyM7QSonaP0ITsj1Lt6pdui/vIn4MuBaXvWhKlXUFxFO5ABVFBvYiqdXKNwLP9dDh
         MuNg==
X-Forwarded-Encrypted: i=1; AL+hErFqXrjymesHrygMAiDnPRNSXj1obuM1ZTvifT4TwuPJpYKK0zSJIsZ/6RqnW4CSikY0Bqa7r+qmh1GNccI9bQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z9Ni7p6JiR5p1yY4nsiJ+1s2AnXltxu0MAyEVxs19gUgAYZarIC
	s0CzfjDBUHUcK95pKZoL6wuMaKEV4Yrp6ag6Ipgf/Xvo+mH5udUVlGJmvlC7DONY+VY=
X-Gm-Gg: AZFdTZdQ0DYfmPVlx/InOziVi1QthFemaTqy/ZoN722fXeHvsIU1uY5rDONHie5AJLA
	7ejvpE+z93rLcRjYGRM1iHITKNb/IaZGa+EAIX7rPOnbrbkrZW0pnhTrSHIhAMBlgpPMNI/b1Ix
	3Xj4Y7UL5aZIO3zcsAWgHXGBcN0S/VmSNaSOvUtwiReT9EnBn+CRWZRxfuCklavTVAE0ep/IVud
	6FLU/rnY9+OWabgJON6lFBC23X085pBps6x1zu/edR7pgqBs0f0iskVJUpJgtRv2EoJobbCyctJ
	IseMxkni3iDFjURi3d3p1Z2t3ZCQr+1e73DGM7E7b32KYVm+L4irgaVotHuQ7tguEm8qHxCKEY1
	RSRgstnoNLZTT9g1uYIpUtFRFBR2q1q6hWBVVYiYf4D7Vi7fIEQ9zplCFXa99NQC2QrhqQ/+z06
	jTv+ZDpPzzb3nffy+qtbZUsH09jEZJFfeutNMtN1/Sxw7aWek03FARmtVXD/YoV7P9ysqtzkiUz
	u96WGpZ1GLXaC7Gi4MmdidRsR6fAVgEXBi6AouGqCOQ1BKwUlv4K8bkDKpH232IYHM+XcqsPiM2
	GbUEb/j9qMq8CvxUweECPAVYoadpgnFOd4mHjpNWpqv3CPM1ug9Txff9wGRfyd3qb+ve+01wQiZ
	zM8RZI34=
X-Received: by 2002:a05:620a:4591:b0:93e:5060:f929 with SMTP id af79cd13be357-949ba9b64d9mr6709455385a.19.1796133281824;
        Tue, 01 Dec 2026 05:54:41 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb4219c4sm2840947585a.41.2026.12.01.05.54.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:54:41 -0800 (PST)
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
Subject: Re: [PATCH 20/32] mm/migrate_device: don't collect secretmem pages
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
In-Reply-To: <20261129-fixes_core_3-v1-20-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-20-f66094116801@kernel.org>
Date: Tue, 01 Dec 2026 08:54:39 -0500
Message-Id: <179613327963.412063.14270849401121185844.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> secretmem folios are removed from the directmap. GUP refuses secretmem
> VMAs for that reason, but migrate_vma_setup() hands out secretmem folios
> to drivers.
> 
> Consequently, drivers that are not aware of this might access these
> folios through the directmap, resulting in a kernel page fault. For
> example, test_hmm copies the folio content using copy_highpage(), and
> nouveau and amdkfd use dma_map_page(), where swiotlb bounce buffering
> reads the folio through the directmap.
> 
> Note that migrate_vma_pages() refuses to migrate file folios to device
> memory, but only after the driver already copied the folio content.
> 
> Let's fix it by not collecting secretmem folios in migrate_vma_setup(),
> just like GUP refuses them.
> 
> This has low urgency, as it requires a driver to migrate secretmem to
> device memory.
> 
> Fixes: 1507f51255c9 ("mm: introduce memfd_secret system call to create "secret" memory areas")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: adjust description and comment ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

tested with test_hmm.c and produced an Oops - enoent after the fix

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

