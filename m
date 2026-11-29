Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795985912;
	b=ePYPK4vqTZ3bQw7sw+wFRCrEBizeCGGHUnJxsO8UNaKj3joJy21T93Q7e2ZHv5PZRIbF
	 z6TPRTzxg/qTbDNAT2QdgXC9xxLd5ipGSf2m00QVtCczw41+14bCxmtOWoCoGaxPgpDBK
	 5rI7Fap1uHmnhBa2baHWgQRJXgW7CkyhMhfnM3GdzbeRDi8HidEeQzeOaJn1/MKrMgXDC
	 d4rcc1D9+D/MsRaaOpbLOYryczg0DclbzTkEj14CMQGe7Gk0qZxKahGuoNOHR6fY2Uw3D
	 DX2gPtl5mhnjKG29kOh6rfgfcOF0DLjJlRCUhKqN3cnYQY7Gvr7RjPfXzuGbZU/qX7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795985912;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=EtOP1vdwfxryVb/tJEfCPKft4mqde4nAMMOSFL6/wvw=;
	b=CtGe8uoKPgFtzduV2FFc/Dfr1G4g1BvHBW0N3DB2H/Zm1fMYicEASeAyuc6DN2vIA0D7
	 sJrDgsSUB747+dsYrFkxWGm4sKUYG2Rs5KCZwgk8trHx1itCBge27n670Xg+dTaIcaeUe
	 w6YjYCj2R9hizkz0vrsfprztIIcaI64/XbJjawXBjPUbgT0s7q64ks0h/YeRGkSYqh3oz
	 t5+EY+j2awZstX8OR4eRFePPNbSeHE4maSsyRkt/6kzuqs+Z6XIt1TnKMpYDsv9rPC98g
	 PoHRKlP0+NTKQmYwkwY5jnLps15eZ9J/Jz1eB55f/w7J3NGvL3EB6YSjfvE8VjrokNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eUh8UpYZ;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 421E1606A325
	for <linux-rt-devel@lists.linux.dev>; Sun, 29 Nov 2026 20:58:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 421E1606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eUh8UpYZ
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-498f5fa5103so5730662f8f.2
        for <linux-rt-devel@lists.linux.dev>; Sun, 29 Nov 2026 12:58:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795985910; x=1796590710; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EtOP1vdwfxryVb/tJEfCPKft4mqde4nAMMOSFL6/wvw=;
        b=eUh8UpYZTD+FjP0ozixEzFC7R7V2P6KcM8/tWjMN7yx/WLdvcmCeD+LrDe7ZyUBgnB
         Q1PLh/dHR7TZ1k7Ob+8GVv9p/w7Nzc462lbXXvvqyNSXDCRfd8CLMtVxlXF/XxEvQtIy
         Z3WzXWUqQbKap83Jo3At0AraA42uyz11ZNyriTEdlCyp0EfmFOf31Or8+9obeSH/941b
         i2o94SvFtFE1VbxZdC5JLnmGGdiEAy/Mk93teK+d8VKF9fQBm1xZYQE7GvraXOTuptTc
         c24ikcC2NTZF32ysCCHXMtbX79Jc1o85/kJPXb9+PxQQx/Q80zbURP2OuwLChfowudmQ
         0NSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795985910; x=1796590710;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EtOP1vdwfxryVb/tJEfCPKft4mqde4nAMMOSFL6/wvw=;
        b=NGnSGupva59NNbO9wsS0qY73b85qfKPwuTgaiXdr+qy7HOmaJt/N/HBR1Pz73ZojAd
         X7Zlg4kCWdDUA1kW7iRC1ysFhArmsCNTlzTpwYRlVP5GUUOyErH+9Uz0JFgLjKtBYrXJ
         ByfXRLKnMwt6/X2UIgwelwj3Jw3S8HU4sNMDmfwcl7iSXhZemWSojDFTgDyZiVYnIPea
         MyUuRqTVqsitILKNMvuuPbiG6OTRzndmZr+9iLlG8HhL3U25Qj1DD8K12XxUpKCYR7pf
         RLkewUcP0WO8TiCbY20evNYqT0IcVoObnzm2r6+Pwy1Woxt/AOvseMo1uruqc34U/718
         jJbw==
X-Forwarded-Encrypted: i=1; AL+hErEk9zacgtKOAxbwBr6C49yxyMs9hksQXuHm2rWdElV65Cu/Tx2PYqa4vEIWJ2PVCUgyzx6cTF3N0iRFKpAZHw==@lists.linux.dev
X-Gm-Message-State: APuU4Z/mPQM5nBGBGpZ3H9CJH5SOdUutpLwlX02GLb4Oo++5b9JXnva+
	K0L4fg/3wsiiLfRa69eBqmMfMQSG/v80E34sVpJcZlcYIC/AI3c1u4hM
X-Gm-Gg: AZFdTZdyN4A+oOunlMj5XkGEpNCRpSY7HFBp22GC0iGxIa4qzno34Sz387vbFqJT03Q
	wBy575uMBMGlZ7FUBXvgJjWLFQ5H0cpmTadt8h9TxxlnWyFkF4sF2MKW/haO6wa2d85AC/jap/p
	2RL7Rsqd6igXIXK/8SukUnUNn0TlWeCXg3LM7x06iln0KP/xP/KNB4GCdYmmJd19M1F3tF7B3D0
	SG+VFU0XbSkF7Bq/EBMPK0wvBcsalGiCGo+XZMJIxmu2T4TUS4m3/vJb+8EUwuLqdbOnvm+dlrg
	TlHAqRIWdyrFj0lhtwai949cMi5YXnzOjqSuc3JxzLo8w1qcVpfWDQ/8lIPZHVUlRfeNZjYDVJx
	m5zjaUVO/a80PP/Jez30AQGq4MjV+cDB9M/BJW3giA1+ilQVSy0fpwknwNbK/sSFDl2XaOv361M
	0+kZNLdODKnOCKanv8WbEuorzCg7bFSj9WLhcZjqLkdhFBw84job4U1V1Ff9BQRZKBcG/Ed/kjh
	nNsuxU2YpHSMm5ioJ2EoxKHaDp8YpWrsKTK52mSN2fKniZG6WRSdBVOy7EvwNfWnQwnWv68cDk5
	wy2rhAXU6PzlXki23b6DvUFV
X-Received: by 2002:a5d:5f52:0:b0:4b7:adf9:409f with SMTP id ffacd0b85a97d-4b9384f26cemr29868229f8f.49.1795985909477;
        Sun, 29 Nov 2026 12:58:29 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6bb989e3sm61751180f8f.52.2026.11.29.12.58.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 12:58:28 -0800 (PST)
Message-ID: <3593414a-266e-452d-9725-f7699f6976e3@gmail.com>
Date: Sun, 29 Nov 2026 21:58:25 +0100
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 18/32] mm: consistently check MMF_UNSTABLE when populating
 in CoW mappings
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Hugh Dickins <hughd@google.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Andrew Morton <akpm@linux-foundation.org>,
 Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>,
 Michal Hocko <mhocko@suse.com>, Kiryl Shutsemau <kas@kernel.org>,
 Manfred Spraul <manfred@colorfullife.com>,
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
 Kefeng Wang <wangkefeng.wang@huawei.com>, Alex Williamson
 <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>,
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>,
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>,
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>,
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>,
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Dave Airlie
 <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Hagen Paul Pfeifer <hagen@jauu.net>,
 James Bottomley <James.Bottomley@HansenPartnership.com>,
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>,
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>,
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>,
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>,
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>,
 Christoph Lameter <cl@gentwo.org>, Roman Gushchin
 <roman.gushchin@linux.dev>, Sebastian Andrzej Siewior
 <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>,
 Steven Rostedt <rostedt@goodmis.org>, Alexei Starovoitov <ast@kernel.org>,
 Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>,
 Shivank Garg <shivankg@amd.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>,
 Chris Mason <mason@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-18-f66094116801@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261129-fixes_core_3-v1-18-f66094116801@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/29/26 11:06 AM, David Hildenbrand (Arm) wrote:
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

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
