Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796132983;
	b=mwiskOtlMknjuluH/wdTsCW+ZhdGoAbF6yN+yifQISgTv05FpURhryGKyKKx/+wu9NPj
	 49xAO5BvWaDOg7dJLgg/Qs1oEYpR9lRlmr0ZrmpBrZDc7dF0+Heey/wW2qZt5pWo44R1D
	 BGAHdCa86N6ApCOLgodrSCfl22VCGDHV3wZXwQoNvPURNfW78WEfv9zVssqASwj8tQqGo
	 M5p1uWoV2G+ld+CHB2S7kTBS5jeDZaZKtlbB2qvrIhltm4UkP6/fDvzi4j4k1YO1rlLkY
	 AVaAaCpW3RotXUE3GSpdr0y4KDModIKEZ2CY1HSuiL4H+Z0fb5SRlCMEPCR20sy31yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796132983;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=6f6FP4jPvC/+c1Nwfn/nIxtqFlqI8vkXKmMomK7y/4I=;
	b=d0CfdWsmMpsgBWwww5iSjlFPhU+pX5L8CDJawI178kFTrFznbGRodRWuEdYM22zW0wRq
	 LZP95/jjtlVR5drijWKBt9GinCciKpUKj8v92MBLB3cdkVLSEZLPpWsxBOZy+ojlqH9KO
	 jUrcwCoP6PZv+PHU5qhLjf8whNgn4kmUd+PjejkX/SfNI+PDk6m7oqPs4zxeOtkvnc8mb
	 /YT4z7aFT1QrC4m4eEOPrquAQ9OEeW/HJH3AyZI+3OD0uUeFXW/eM7YJUMjVhITRbo63b
	 0l9mLH9J0tnE9cKlArqrICyDT+i9wB/P/p4mempcGzWIRfgtEaMkz7V6QJ4InJ1Ey/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=OUCZPI4o;
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2882606A325
	for <linux-rt-devel@lists.linux.dev>; Tue,  1 Dec 2026 13:49:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2882606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=OUCZPI4o
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-55d846e884eso74281881cf.2
        for <linux-rt-devel@lists.linux.dev>; Tue, 01 Dec 2026 05:49:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796132982; x=1796737782; darn=lists.linux.dev;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6f6FP4jPvC/+c1Nwfn/nIxtqFlqI8vkXKmMomK7y/4I=;
        b=OUCZPI4om6j+YMXo4j6X9bzseELeEuRRC0FzaNUgXVaQlpXMpVx57TR/9tlkByIc/Q
         GlKdi/LogvCoFR+SvBVdFpQxh76n/PFyn7zTHCgOBU6sMs7DUhlteEm2FzNXE1eN90Kn
         1gGl3f/SvpHllwOLdCyQm1CaQxFUrAFfTs3p8Rce4c55r55NUpg6Uwxk0PzZDjJ/i17L
         fX8w6iiKIpbBAEqGnPmPeGPVj7JmbTYzNeCmkUS5cUwBe/oOoXjiLpNnfIMI50teJw16
         qn4zKmAic0mW7jIb6ckItEPw3FzWRGe8Gz6YK72RoJR5Sn0+dDfEF7+Ob2iC3mD/s8w8
         eFig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796132982; x=1796737782;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6f6FP4jPvC/+c1Nwfn/nIxtqFlqI8vkXKmMomK7y/4I=;
        b=IGt/2agTG5SOtq+R2O0+BcH7jDyWrtNeg3+G4FH8GZDwC3FAGMRSCoasgQPwVeoF8o
         5jJ927/h7pUsWo0htkm3UnTT1LSYtrpGjOBFCjLMkVVpxNhRYYkAwMmPBeKFutC8QG98
         nEyvoIDV1ETF4xU4U/38GOnrCB3xyePPXTc9cYBe4xrzvNM72lowEGv0x5Dl/T8MSiGF
         jcvoTIzgrqkPEC0aSG3WlbQUALCB5G9MsueR/UdGXXSxvv30onYDLs1qaS1QhD4RCnoD
         ZycohKnsx8Guc/BImAb+M7qu+Gp6eoD21H+bklvUUDvnPbsR/oGct4HMM5OAtK8nZRYK
         ugag==
X-Forwarded-Encrypted: i=1; AL+hErFokyJ8q/pSuXqh8zVnjwtn0oP9wYwEMneD0/q4R1wrAnTQEG6OMRTGQokvQD/0w3t0zablZfPRROO/K6h6Xg==@lists.linux.dev
X-Gm-Message-State: APuU4Z+5nxhn37yFiVwk60+Siz5FA3jLwyW1rLyMhJGq8Xv9WaXWRb7U
	cZ+Y9a+gByKlZ2GfnpfouoV1xSVL5jLAfvtug9jxDzu9nq+j9f1VLdCOREeBJKTRAW0=
X-Gm-Gg: AZFdTZem1BSpqVlvyOFuYbDtCGHTQGdN8vabaW0M06XZhy1gUaTmyXi0A0COj9T3bxR
	HXtoWOvFraqFxk9xMdoBSqoiULuseIVemp9xwFw/fIiiHYT/Rm7ts1qvDQ//Pzocsyja/R4+Ucx
	Bl1HenTjyn5Em/FKgkyA39JyL7+gvEl6e6YhOqoC/I7Ka4QlW1y+Y1Dh5BJmlEcjMhlRIh9aVGg
	CK0/jElI7E1VCv3GP/upGoYgSOd7BrwLfRCKAm8KW6dnZn1l0oqLNayZUVYUyXYDpiblHDhqVBW
	gF5Zg5jwUh7ZIjPZGLd/IyXonQHKpiJc76JjbJryo3EQLBlrx69k7df5VRWcDAJ2crWpztwxaBY
	6oXW+HeIXfc3QRg5zM6MTgfgcwzV6pNWoSeBFG5jB4DxrTNPxNUtTSlssWb8CgyH4AAfJwrQOlq
	Z//Y83ppBaQXkromjCPdAo81DI9lKL2eDvh4/Z072N5FPp9AUbabSOJ37x8KyBS/SJYuOG+kgbq
	VD4XMjTQRR9QklA19tlKSvH0Adjwn4e8XSS7+jlp4WR6iWXKPRGl6HVIecNeeQkCtro2CmRYxyY
	6/tNGMl+AVzHCrChxCWsPqOVToIXchZU52m0Jtfxll4OIvRL52Uh5R9GtldvV5jspSdO2azA9O2
	vGROSEgw=
X-Received: by 2002:a05:622a:4894:b0:532:9ef1:729e with SMTP id d75a77b69052e-55d7693d3e4mr699960511cf.10.1796132981903;
        Tue, 01 Dec 2026 05:49:41 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7882e2d1sm309556111cf.14.2026.12.01.05.49.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:49:41 -0800 (PST)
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
Subject: Re: [PATCH 03/32] mm/shmem: reject userfaultfd fills during hole
 punch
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
In-Reply-To: <20261129-fixes_core_3-v1-3-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-3-f66094116801@kernel.org>
Date: Tue, 01 Dec 2026 08:49:39 -0500
Message-Id: <179613297931.412063.11723247459504916236.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> While punching a shmem/tmpfs hole, regular page faults in the range wait
> for the hole punch to finish, but UFFDIO_COPY, UFFDIO_ZEROPAGE and
> UFFDIO_CONTINUE keep mapping pages into it. The hole punch must then
> repeatedly walk the file's VMAs to unmap these pages, while holding
> i_rwsem.
> 
> Consequently, punching a hole can become very slow if userfaultfd keeps
> filling the range, blocking other writers. Any user that can read the
> file can trigger that through a MAP_PRIVATE mapping and UFFDIO_CONTINUE.
> 
> Let's fix it by making UFFDIO_COPY, UFFDIO_ZEROPAGE and UFFDIO_CONTINUE
> return -EAGAIN when faults in the range are blocked, so user space can
> retry, instead of waiting in the uffd code.
> 
> Returning -EAGAIN simplifies the implementation. These ioctls already
> return -EAGAIN, including before making any progress: for example,
> UFFDIO_CONTINUE can encounter this when khugepaged removes a shmem page
> table concurrently.
> 
> QEMU, for example, prevents concurrent RAM discards and page placement
> during incoming postcopy entirely. Applications that allow concurrent
> hole punching and do not handle -EAGAIN could be affected, although
> existing races would already require proper -EAGAIN handling.
> 
> The existing uffd code already handles partial progress and wakes
> resolved faults properly.
> 
> Share the range check with shmem_falloc_wait() and preserve -EAGAIN from
> the filesystem in the UFFDIO_CONTINUE path.
> 
> This has medium urgency, as unprivileged users can make a hole punch,
> and writers of the file, stall for minutes.
> 
> Fixes: 4c27fe4c4c84 ("userfaultfd: shmem: add shmem_mcopy_atomic_pte for userfaultfd support")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

