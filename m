Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795984387;
	b=bIfgpftJpiKnpVGypkPVJrrPLKNdBe7e8P6v32jEIt/98Tc+72flm3Sk//PkKlxSCZ8M
	 jKqB73wDiOM5KLKhKonHa37v4C6Ou3TPd0d61EIdV1THE0r6IsUA+1/377gd3met6TRZf
	 LLWywu/R6I3Y3aVyKWTAWTggsnNZO1Mm3RyaK4/FtmjoAtyuZfFbdWnrEp58ZfU/Mmisq
	 S9PG8kw1mwCnPPK6LkUkP9onVDeAn80y8VrLxBatfhkj4ygJQBrFAzGZz7GKkBNuT1CQz
	 xwiEeYCX6V3v4BA1iPuSWfWvPpFkhulrBrcUR8qmUc2VFQHJNXZ2RcUZwnwEjo/Oo5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795984387;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=4k0uZBXd6h1HrgiDdv3UL7fM8P3iQFAgbzHSgHs7TKg=;
	b=rOyDG+Wn0JzgazaTo0CAraG4HNTmADvOsrI7gf97Zt8dLOjdpmxt17UTjDjOSbsvdE5A
	 szfubTZ6o57G8T21hUm3XjSdCvEou7isl+91BHyjIUe5ugMm1LR39NPLnZeQQGxLcb3bS
	 x16fbz+WZ81uhkUDIMdNa48AIGTO6ljRWfC5OxcBRd7zdEqr/E0Lj9D9onx9kPexgOMZv
	 t0oJfit4rGDkPfsuz+CCiyRWkdF7+aCB4Priy11iAxot/kutoCNtLlOD5cufLoL9XSvaS
	 wQSyLgEBWAtrnhNfH2BTzvNQcK6KlkO+fv7SOcE1LfEIQeDL67MzsCysaGOdWZ18KiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ecTQKmub;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F4FA606A329
	for <linux-rt-devel@lists.linux.dev>; Sun, 29 Nov 2026 20:33:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F4FA606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ecTQKmub
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso4314271f8f.2
        for <linux-rt-devel@lists.linux.dev>; Sun, 29 Nov 2026 12:33:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795984386; x=1796589186; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4k0uZBXd6h1HrgiDdv3UL7fM8P3iQFAgbzHSgHs7TKg=;
        b=ecTQKmubMJax0JX9RjQfwm+dd7Qr3d8EdbUU93OqwO5i9bFcbX+wmt2D8A9HTacaxg
         hYXy7iXbbWCR0Ga3/86TbNUIHOj7Im2ond5qw4ojLmM91/TbMs2dMW6JiTf036XRdWDZ
         Szx8imJLOWWL9enBMNtp7MbzpPWjHOjJUKNbDoeTBUeVdo2rCpN79aqhFK1LtL98GRDd
         BvSWEu/g79r2y6Tl7MkHyRKaZeUraYriqwgtnTYGhWcUmpvOeFywzTPSqtdaXQXZRvez
         JZbBpoO5wLxmMZWftWM9o2D75lMhDCjMa7Du3vFI8AxtaHdetlATc6GMN4iZO4eW1L/t
         zRIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795984386; x=1796589186;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4k0uZBXd6h1HrgiDdv3UL7fM8P3iQFAgbzHSgHs7TKg=;
        b=Us2jThrSePPDWS1nEodRUIEGlJDvvBTR6t1slkh/eztN0EMqveGopsI7SFmUJlSUpW
         BtG/QiAteyaxzqBZjCM2D49TiKN9BMsGJJ93Ipvj6kTDjuSeULq2ViIzrmqrmLJmRBhs
         iWatJHS+0u+X8G0XBm+ebn858WGZJEs0MEUBgbCB4CCgWOD2CDbCnl55Wgktr+rnGjcf
         75YNVKHMBdPiIZsOU+2hiJIpxim/mmQtUOUhxk3ux6TZ1BaPQapE5usnUQhPqVDkPdP0
         IwMWqtqkXS0nHZJiZmRS2ArVSaow52khBalKZ4Qyukt50oBlfSxdymOeV4R+DDzUjRI1
         n2yw==
X-Forwarded-Encrypted: i=1; AL+hErFycVZGCEf5y8tNNbHihZHSUGMeNzOlMXWUjwzPIGNqqrfTeOvWNFO7VFwJCK/7LjmeGQjMFdFqKVcR89U/hw==@lists.linux.dev
X-Gm-Message-State: APuU4Z/Y4gRrVSaVF/TJbQ8IcPeGVz/Z3Q0P95+LmBIMB1u5r5dgqUvb
	BeicrSabOrNgus3a54oXVc7G1t+pJlza3Vi0NZ5X3J0T2zJVjzhY3ld4
X-Gm-Gg: AZFdTZfpzMgDTbMcuhL8gAJac8vhLX4NxRIQ9wNibYYvx29BFIiDJxEhT55vSaytORB
	yr3EczQF4EWfiXRy64ZwImIAxuuQukMxGCUYQf1kWLtPFYu5aTaNdrGitvUhYsO4UmswJrli6GM
	TeQ8sVaVfhX9lapZ7kw6myq0VGfT/zgonjRUY57V9miQy3osTuhrI1097oF2Mer6qcM90W5UmDg
	2cs0nGyF7A2wuvgbenzgj3vsbhkiK7kQZUK8IE5CSB4M+5GYH59Ev5Qfp0XrR8F2u+iM4nXiVWb
	LCEKl9YRefqfl16GXujLBU9DPt5DwWPbVL3GBXgyK/hg4kXqiV+tdXzHNESM9eIv+BeHARkI5rv
	4YOhsK9UaM7Ty/uH0fIWeOiC1ymb44XIwaPd8R1Mi5b+0oXUEZdMqoVQPQSqmDr31hlY8khMx8D
	ooSyB+KXaR4mtJgRAdhqGYbIWLw+uB6m267+02DswrCwEirv7M4JemGmDAGR97LWI4muTgM3fgu
	E7dBzpRNnw4pSsC+OKwtXuoQusCtSjdhqeUUUTVZRORDA198PlUiKoq8HNuD8+ku7foy80Nu0Hn
	F7k6wmGNnP+4QYh85xZOapwl
X-Received: by 2002:a05:6000:2883:b0:4a4:39bb:970d with SMTP id ffacd0b85a97d-4abab02c469mr59645294f8f.2.1795984385748;
        Sun, 29 Nov 2026 12:33:05 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf685asm62177808f8f.20.2026.11.29.12.33.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 12:33:04 -0800 (PST)
Message-ID: <15179680-6b0f-48a4-8100-ba63a0e58927@gmail.com>
Date: Sun, 29 Nov 2026 21:33:00 +0100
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
Subject: Re: [PATCH 14/32] mm/huge_memory: split huge zero PMDs on unshare
 faults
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
 <20261129-fixes_core_3-v1-14-f66094116801@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261129-fixes_core_3-v1-14-f66094116801@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/29/26 11:06 AM, David Hildenbrand (Arm) wrote:
> FAULT_FLAG_UNSHARE breaks COW without making the mapping writable.
> Unlike FAULT_FLAG_WRITE, it must leave write protection in place so
> that a later write still faults.
> 
> A read-only long-term pin can trigger an unshare fault on a huge zero
> PMD. do_huge_zero_wp_pmd() treats it as a write fault: it marks the
> replacement THP dirty, makes it writable if the VMA allows writes, and
> drops any UFFD write protection.
> 
> Consequently, a later write no longer faults, which, for example,
> bypasses UFFD write protection.
> 
> Let's fix it by returning VM_FAULT_FALLBACK for unshare faults, so the
> caller splits the PMD. The PTE fault path already handles unsharing
> while keeping the mapping read-only and preserving UFFD write protection
> and soft-dirty state.
> 
> This has low urgency, as it requires a read-only long-term pin of a huge
> zero PMD. No need to CC stable.
> 
> Fixes: 1ced09e0331f ("mm: allocate THP on hugezeropage wp-fault")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
