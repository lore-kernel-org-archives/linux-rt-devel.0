Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795982132;
	b=XtU5erkVGcxQdFM8yGZ4pTBEIk14BKgLN76j2ZKKrByGyGdoVB0rv2z+Nw4fZiRYcpo1
	 lcLTY49+KpnSVvv8XqF9uBXzxNuhJzL8QghFyobGbb2os2mx3rYWti2dsJXiiL+MyvlAW
	 V65KAHIIev2U9LZ2AFs1XcYISkmlH5EcWZEr6SHXTd3bOiIGW8WNr6L2JskbKPw3jGXFc
	 quuJuXstqhrZEsUtIJxHartT7hREn/HBRKMXVZBVhpTvxFx/cXLauHDtsxBYl2RivmFWJ
	 IOvNqxEDecmvwIdzTwsgkN9i01lpXJYSPa1PTck0EGgcuX8aOHkPIifBZB8iZfS1anA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795982132;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=10lIXH+ug9JyJ9Q2jEr15V5UxJ7Xq2lKcnYCfQtSLj0=;
	b=bOXNJcaMvF1aXTSUhKnNlr6a7yYW3QvuQXU4KBSajHgaSwvEtsw8k0tMS8RXg0Qnb53g
	 Qv4Zi/BMs73w5XiGxsXYWtHoXcNa0Dn8tutN0zxc4OdBkdhWWg0DlfCfwdD9CU7+J8WNp
	 87Bcy7+qN6BGhgPIvFcDjw8eKO/MJLn0JivOUMpoxclizj4jKyfwjxyOm/PtrTHK4nhH/
	 zrjAR3bEeuD+4lEF5CdkjqX6AqLH7ZrsZfONJq4VXESKImT6NL14eizZOaDtxIpgI3ito
	 nujqAttkkD/raVSTQBouvZ/0ad98iIGAJffwD4bnjdKeU7IKzatMP3KGwnS/sm5XqoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AwmabtDH;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBD0D606A327
	for <linux-rt-devel@lists.linux.dev>; Sun, 29 Nov 2026 19:55:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBD0D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AwmabtDH
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb55cda775so59369615e9.0
        for <linux-rt-devel@lists.linux.dev>; Sun, 29 Nov 2026 11:55:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795982130; x=1796586930; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=10lIXH+ug9JyJ9Q2jEr15V5UxJ7Xq2lKcnYCfQtSLj0=;
        b=AwmabtDH2b/MhZ06K+2qOoVZvV9dncOqnXylmiLO22rSvGbKG3r0kc1FzK4jGWYdQ2
         Phjp0dCLbjU8gcLIgcXi2eecqnvsVmJgK55c941NRQI5uAlRjrOXn8IuMnwXlfXvCv7b
         pszn9sTP38Dd9lbAN4utUKndajn/vu10H1Rn/Z1u8zAYkEiFA6w5pY29s9kT866kIKqv
         9yVdl7jt+Uq1Nq2LlOfA/tI/6TUugJnD5Mfja3K7C5ayRFoTzxfMyN3lF0e8tLS9Uk++
         TiX9iKF20BLFs9uHiYAzNnaRvrV/9qrMnIY4SpkDPHW0bxDDwJoKTDDojzRhATzENfsd
         Y3jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795982130; x=1796586930;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=10lIXH+ug9JyJ9Q2jEr15V5UxJ7Xq2lKcnYCfQtSLj0=;
        b=tQ+eFFi0i8RPi1MfyEugzggDPVxRhWWm+aW964FIkyder5Riq7rQRkCCUMs8p+1i+A
         2wsgPR+A/xZ4U5c8TaBITrdFQOeB6U8u61S4Yyaa8KS9ijtaMVFrygeF8i89Dr5vXDCX
         ssur+BMj+gX97ZBe+erXx6RMYHm77QDxID9QT+JjauTbji/tlDvOPilXNJICa+vDhZ+D
         Z4woHKQyCYsVwXUplavCLLiJY0A16kCb+NOZYmDUjiL8qZQj9Q9LKdH23/kK0zT9709h
         9omzQ0TGFBTdSzi/je56+J8Q0jOCA8ZU1Uw+XhMZu+/AJgrl7VpP3ZJokxThnL+gX6AQ
         Hheg==
X-Forwarded-Encrypted: i=1; AL+hErHZr9Hmu+gAOtIOHYeLRN7AodkleRIBrTEiVT4QrU65civ8Z77csyoJGoMG2vCIUpZQvyeVF8eH/quaxnE6rA==@lists.linux.dev
X-Gm-Message-State: APuU4Z/NTOiCl14ErPic6Z0Hlr3YsBatguzj98XoJu4eubTCk3e7v6Rm
	t+17vz5Y1M//W4JIb7G448PCYkYHa3Ls+IbUUcoH1DdgmQvyyggFYAWT
X-Gm-Gg: AZFdTZcVh7/EXy/lYIVz3zQMNPjojP5GsMEGqbPvvM6DeEhWquqqgH/N82nusot4P/l
	NKgrnzbvmeQIa/eZz8027O39io4xM8r2BknjMo8Ib5DVG6wyImErGgRNNCkuSrt6kWZqmzfY5ed
	XdGtzL6df8AOj5xWqhXMVOL+g3h4BKuD0A4q00PsFehOQqgBAPFYMhBIKYcpLmqZuodUQePLwe9
	mF/HNZlaw3XuW9vqkPsdkku1u3MA/q6AmkdixdRbWTHivGlHxzyaH4pxeJ5lkRp8/ep9yt2LJkA
	tAXZ3m5sszG5aZjJVZvMruX72wOP0LLFrr6WT+9yr1N4NUN+cQo3pqaXVR666NnI7w27fAO2aRm
	KYJbUe2Oenih0mZVFIzjb6Lu/5z1WJ1NLcSZVlCv7pCFsqqmKfg0AGPHsu06A875fP2S3AE4a4+
	LINQeRy73Wpx01/t+0Zv5ZWNWKTWc8PSTk6S/SL39o2TRBeC59DDVve6NAG5AjzJ8zVFDnaOziY
	k1X3stK5JvEQrbss0J5kWnbHvfTgqjMj2j5HC/lignTUKElSHiFwwDnAA93zMbsQDcsLe9Q6v3H
	1dkXd2+3+oLW9AN7imI1sw0S
X-Received: by 2002:a7b:c5c1:0:b0:4bb:b850:15ba with SMTP id 5b1f17b1804b1-4bbb850174cmr118843285e9.11.1795982129986;
        Sun, 29 Nov 2026 11:55:29 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a68048esm62984965f8f.29.2026.11.29.11.55.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 11:55:28 -0800 (PST)
Message-ID: <99ebb6f3-1647-4067-b6aa-198b54ff556c@gmail.com>
Date: Sun, 29 Nov 2026 20:55:24 +0100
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
Subject: Re: [PATCH 07/32] mm/khugepaged: check the VMA before walking page
 tables when collapsing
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
 stable@vger.kernel.org, Chris Mason <mason@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-7-f66094116801@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261129-fixes_core_3-v1-7-f66094116801@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/29/26 11:06 AM, David Hildenbrand (Arm) wrote:
> MADV_COLLAPSE and khugepaged can end up traversing page tables of a VMA
> through find_pmd_or_thp_or_none() before verifying that the VMA is still
> as expected.
> 
> Calling find_pmd_or_thp_or_none() on a mapping with PUDs
> (hugetlb/dax/PFNMAP) is invalid, as it treats every present PUD entry as
> a pointer to a PMD table.
> 
> Consequently, we can end up interpreting the memory mapped by a PUD leaf
> as a PMD table.
> 
> Let's fix it by performing the thp_vma_allowable_order() check before
> the page table walk.
> 
> Further, let's also make find_pmd_or_thp_or_none() harder to get wrong
> by rejecting any pgd/p4d/pud leaves.
> 
> This has high urgency, as unprivileged users can trigger it, although
> getting relevant PUD mappings (e.g., hugetlb) should be rather uncommon
> in most setups.
> 
> Fixes: 58ac9a8993a1 ("mm/khugepaged: attempt to map file/shmem-backed pte-mapped THPs by pmds")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
