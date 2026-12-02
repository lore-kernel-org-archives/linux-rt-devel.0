Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796248667;
	b=D23DYP6G9BR2ZgenE4QtZkIOQvPQYvyGO2YGkWKZBbaXSvD8TZSD2h12GFbA/GDYlOk+
	 cVkaPFSkGG+1vvHPGqJoQv3vg9S6QnyoWjW6BAOUchlh1fG+avuOpfJoRELLqk9xwr7Rr
	 pyzli5usKSeJuauZV4DNxYw3zuUDBHcZmt8Mk/mUCnsnMEQ7qbTutQf7/4jwhqnax6vbn
	 tTr0MOPxk9Vg1UKnaMHEIZdGzosMoOHyXuIiOl9LoG+WWsNFQtKT3METN0cMVBo/52uG6
	 5lJvLJuhpfoz/c9eocfYHe66NdFzRnD9hClRyYJEm2KN2SLi/dl2qp7HQx8FOO1QTcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=vppkdE5DGCdW5wk5JBG039iEPa93ujG3mtkrdG8nGYU=;
	b=sg9Z5s8RfOHhfhhHZRra8cEtBEr6BvoZQU/S3lcYqs06+z6/ap3ZFV+Bi/IZnyEw/Xia
	 RkfeH/jFAH4VcNqVF/Z1FVhwyexm235QDmziftUZ7MPkzqTVvIUkod/jD7KSozLhyFtIe
	 XnTsKRm+U2SsXG6IUHxKXyLdiZBtfErhu4WmNfhSt6ldROgwhlAqScPD6FqhzWBGob119
	 b+tlcldHX1vVYyhjynWe7/S/K+BZ6tqJA+AGsjjmNBmVA7f+RNrsZFenuJUoIsQnCIE2A
	 n0jh2NpFf0wuStUEFIAvdnJwsMfkr8MONUv1ppWMubrQ4jEz4Nnzrk8HmmXVjsy3NTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=iZSmM4ET;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AE40606A330
	for <linux-rt-devel@lists.linux.dev>; Wed,  2 Dec 2026 21:57:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AE40606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=iZSmM4ET
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-55b8cd4e2abso137317941cf.1
        for <linux-rt-devel@lists.linux.dev>; Wed, 02 Dec 2026 13:57:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796248666; x=1796853466; darn=lists.linux.dev;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vppkdE5DGCdW5wk5JBG039iEPa93ujG3mtkrdG8nGYU=;
        b=iZSmM4ET331ICbtw4HgkAMBCeHTM7kO/ukxkt0ZSa4mkbT6amENQzXFryQkzVLj12n
         hoFYfnjKxOGR6Xx9/ny5xtolKrn/bwHZQU3WyLZxFOsBLKq1la0wUK20vFRaeo7FhFRE
         /zMyLRsiFspt3f9v6PfSPj4ZzoueaH//tEASr+jWksrS6pEoKSsE2G8E/e5MbpPuXkA1
         VFZ6Zfm9DB5p/20V7tNYmP6bVO2jDC4q/Q3kG7L9LxHz9TSv2fZuIjagE+1U3VKrPr/k
         gEud/OREe3KVimIWIuFgRc+HTD/0ZgFoZXhlCsH1wNxlSjwOtHLmD5tyLYs9ZPFK2PM6
         /grQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796248666; x=1796853466;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vppkdE5DGCdW5wk5JBG039iEPa93ujG3mtkrdG8nGYU=;
        b=ysdt3fp24N1XMvOdVGAfW7/M+lVgokul4sb2AEdCROKs2DDbBkkOmP5PreOIrOoECf
         YkYSX2OfwYaZCuariz6bASuf5faP/2gs+BWxm/sr19QdpU6VdkWwYumLsq5d+TChvj/p
         oDGvzr/MDBXS0PYTiLuR4SILr3arGrpKMotGkrjcroNLtqSxJDWq9ZkU8Lzx5+vIcf2F
         /sE4o0Lr4Ciz+VIGsTuKMmzbjBaLs7KPDE42VVbn0OnCYUXuzUVwGiqkAaDMBnQNudy/
         Y9Jluk5y4fd0Pqok/VhqvuAq6iBgnlFr+79OIoFF7413K+QzlBh0qtOrb5wFOG17KEel
         Mbig==
X-Forwarded-Encrypted: i=1; AL+hErE126aaYGmXCT9KblevxYyBlxKDiblRtdrnJQ8/z7QTIMovY1/H04Ko92/BAAKrd1jWNksF2eX/vppkRjPvNQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z8b/cBsiAvHM9RxrE1aGJDMQj6b5WntjmZR+4Pkm6DqJ8dMJFG7
	qO5o5A7Aq/dTr+VVSbGamODgQaMmPnWdXHL64Vy6Yh+vwUcEXCcab4noXVCW+FsNVGo=
X-Gm-Gg: AZFdTZcbCjbL4AbTxGhv5T6w676fTqtKqeNOQA6P2F1b2cX/i4AIv4FtJRfEP2T1ocw
	mLQ8lLq784UuWOMkUfigHL3RipN5tIiI5hZM/M8R0+JRH1scHSVG3+w1Ss/A9NfKMeACppLcTrr
	6l+qNaFol8Tc84yfkGeAgLZPXRfu9HF0iPEEafrMQc6jp9n84F02hn6z53jaYU+GF4CitDkkOcI
	+KjefgfGnpeZv2eQPkLXkHnf/mZudZzJBgH277VwvZ5aJQ3Ah2C0IZvnK5CTLk6GEXkyFwahy7U
	tggEq3FX50T/QGvpUh2aA3dopjPC0ldgBswx0BQ471YnDOBGqq7VCDQJqyGFW9W4KZx50JzSMUN
	VHRu4aa0s3iwpr1STKLd8GV8om9lS7VczS3H3AixOV6L2VYzXmF4nfNqm1QmKQBhfRSYVJW7bdq
	ayBN6b2/Fq8mT32XRddvm65biiejQdgNg9/hXiUeqB+Fi/axWDdgV1TNj6YDswVYyFQD+XyFVv3
	k9bYQve7bADBNsFONdKAnC17Ig6VLxJa6yLPt8G9fa1uDc05zMKGs7WghZ2pegzkEGMHUxLDXJX
	8VbcNrzp68/lDTP2vM2Yx9hn7OB74mE69XekEHnS9J6cVKWxi/dhFCkhDM5IZTFU41gKa/O1gQt
	4wRTo1T4=
X-Received: by 2002:a05:620a:1310:b0:949:7270:b96 with SMTP id af79cd13be357-949ba9a3d0cmr7322744785a.36.1796248666041;
        Wed, 02 Dec 2026 13:57:46 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a0175c67fsm2178783285a.31.2026.12.02.13.57.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:57:45 -0800 (PST)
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
Subject: Re: [PATCH 10/32] mm/khugepaged: don't wait for userfaultfd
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
In-Reply-To: <20261129-fixes_core_3-v1-10-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-10-f66094116801@kernel.org>
Date: Wed, 02 Dec 2026 16:57:43 -0500
Message-Id: <179624866372.2841792.16383095983733005960.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> khugepaged and MADV_COLLAPSE can end up triggering userfaultfd faults if
> MADV_DONTNEED + UFFDIO_WRITEPROTECT races with collapse. The fault flags
> are FAULT_FLAG_ALLOW_RETRY alone, so handle_userfault() sleeps in
> TASK_UNINTERRUPTIBLE.
> 
> Consequently, khugepaged or the MADV_COLLAPSE caller can sleep forever,
> if user space never resolves the fault.
> 
> Let's fix it by rejecting anything non-present that is uffd related by
> checking pte_swp_uffd_any(), just like in collapse_scan_anon().
> 
> This has medium urgency, as unprivileged users can make khugepaged sleep
> forever.
> 
> Fixes: 2bad466cc9d9 ("mm/uffd: UFFD_FEATURE_WP_UNPOPULATED")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

I couldn't reproduce the actual hang, but I did reproduce the
bad condition that can lead to it.  Seems pretty difficult to
hit unless you're really trying.

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

