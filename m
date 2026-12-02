Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796248260;
	b=M+jnmYuKvngL5B7huMPuSSJBLYNDsJqHOpSjCPkVJv3mA2UK5tCfN6npxKwLJ6+tFSmL
	 kruZ/PmQcCnYbPfS9XnSwQ8Jz4RdD7OQtDhw/WrA/2Y6F0yr0K6kjFe+0v561FyEOQquD
	 6LN3NcTXrX9SJgq7yU7Aj6mAkDjHpo/ybfoPeoLEJFSaCeTE4BmVQETmDlt96c80dLDE0
	 3ei7OnMCgiAU6lkvPSZUvwZl0QCTB3RM+XfWOzHHgkzMPY5UjC7zj4qxoiCIjEnXt8fVE
	 ONqYej2AzlAnZzel62d7U4vA+iJfEi+1Z9dnjgmCJQet3UxKmq8iiyiVYaIKhXXAGoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248260;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=0IN4u5/L7Uu348bkajahQo9XFVLsBj8Ts4vo7NScfvs=;
	b=2GUCaRo8E4OUTn5yxp2Cxogxalhbk0w1IibjZQuMAPwgjOVp6WGyuWbckOWTOFx9xz+a
	 cl5cs17yZ7S+laEVk4IWZYecAJSj80jcFyjrCFjwuqQVLKF5+hyzvjqeGVaZoPi3I26EI
	 5tIkgD+HASLJun7c3ojhQN1Qw1eC8GppUdHrrKWAEZxD8PTOdRCJkk6XzEab5Rr7nTIML
	 7c2wm0q2NN7ZNjvbZgRmW/Yn25mQNSPzB3wM0ZS3UrFy6oqSOSGQ7wt7zYJ2HN6ViB1Px
	 w3NcoL//rDGbLwB/oESoz2ZyZVBF4QdzhYPfwvCGWEZEE2OljGbCl8olzRXKp32UFUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=DG+rZbqk;
	arc=none smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71513606A32C
	for <linux-rt-devel@lists.linux.dev>; Wed,  2 Dec 2026 21:50:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71513606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=DG+rZbqk
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-91ebf4cd218so119222166d6.3
        for <linux-rt-devel@lists.linux.dev>; Wed, 02 Dec 2026 13:50:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796248258; x=1796853058; darn=lists.linux.dev;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0IN4u5/L7Uu348bkajahQo9XFVLsBj8Ts4vo7NScfvs=;
        b=DG+rZbqkP/dtJZO/4oYWO1+GPdwmFFs7ayHY0EYIYa5uxaky+7trwdiXEPCuEA4HZQ
         X6gJ3Lk79SasqyekzWB9giKJKEFWUPlmtYtK85vh6hFvRo0mzi6wFCuWjhwfzQv+m2P3
         jg6Cje8WQY70M5GY1ev8cP4NA0MdW8p3BFTpdIYi9QeMcUwW1MLI73cxgwndaLKdgOUx
         O7p2gdZWxaD6+Lg7Qdnx63BaSuZTS6ue2rM+5Au040nuYDqMjnzaJDOIPIbJF6RyiAhZ
         FX07vYVbHccRY5Wpx75upjFXt8LrJV1pRrVKkrywVCdWSDIiGwsHVxuEVChAwcUwrK/3
         4nIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796248258; x=1796853058;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0IN4u5/L7Uu348bkajahQo9XFVLsBj8Ts4vo7NScfvs=;
        b=Hnx6pzwx114kVHG6vyS0P3PFJ+C7F/ZvABDIN4KFxNUxYu6gg3RFETl+/0kn4d2Tvp
         9uuHlWTm0GdEo+pGl+GWtPSitI0c6CnBnccITjGuheav1MwlObFUtzzK2RmBN64Wc8f1
         ZFDIzN9vyRE0G3vwQwgSDjk6+jg73g58a+0z7JP93elKbyUV1eKmWdMMihLyjKO6IiD0
         qpennbOIcPl1KO15/bQV4saBsh5cxStkHaoV1oDmAHKJm7YQr9suKkXs1C74zVGXHuJI
         alMkQQtEZYbp6wZZNMDGuBhfWhn6HddnJjsqmf3tBXdy+XzrqKSDRVHRrbSJS2B1PijF
         eW5A==
X-Forwarded-Encrypted: i=1; AL+hErEtNBD6AQxL724Ng0Jwfy9mBMbyVJeYjPy4rKk86TnadM+T5jHC+LzbkPfwSoDWNOocLpHPS68zirIGDnjXxQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z9hAhrDAUcL3hvjYyhU+0fVekpYjnA/yFBxTc7IasJFGaNWSwaq
	m63ZDuzxKirMEMJHhdQ32yERcr1dFuMTD28pWvDC1a3on2USZeN2FVJNJkW/VhDp3wY=
X-Gm-Gg: AZFdTZcNq1KfBaUSLKczI4UlDJkBP7KSWqmxW19IzTmsWTPkevMeBiG8UhiS8fPdk2l
	SeyAfxjD+uyObenT3TXxOdL0xkYGXDJp0fanh6KEy0YoYosu4VUkVHTvC8fCRZBuZhE1faEjFtp
	XgyvtavtHsZnDha+Pdss4yi6aKCeT8URemg8AJR2nRTJT+yezxRdWKlMiO+UPkKimd/Rto5dQ5E
	7xpqlB0Qs16YXFtquHz/iCSl0KPIb5SX9HxWJeQUcIKVLZ7hGHoSvxkfIE3fLMFFNwxxyGB+WCP
	oTfy7AiBMCzABje3iowqP0ksedLPl9WkpgksbVfzK+vH+RABPnd07eNZef9x33haoJNAX0L7jZD
	DNV5stZ4joPJnpa6zyELOVL/acDRhNja/xhDdp3UnDPopDHRndMKb+OOcvQUXw7ZZmxj2uA+C+p
	55ahlI13iVBXFkEKAM3MArH6cRDMO/rnhM8/a47e+l7GcuCh5bhtVgtY8gAPpS9sOJ4D+SceIil
	oE6aYGDysqwyxdsba65g5DA0/mziAL5gPr9ih3q8x48+9VOnxXcZXM0LVTQ1qUqu+O1LdamIoN2
	bOnUa868bqzA/d33hY8mJMBO8gppJiyYRZu/sNCtdP6iLKQORV0mxIMMQtqFw2pg9CHj6kmQh7c
	M0URZYhg=
X-Received: by 2002:a05:6214:8622:b0:921:7b03:3fa2 with SMTP id 6a1803df08f44-9217b0344e2mr468044586d6.55.1796248258347;
        Wed, 02 Dec 2026 13:50:58 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349b0b10sm364754306d6.10.2026.12.02.13.50.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:50:57 -0800 (PST)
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
Subject: Re: [PATCH 26/32] mm/ksm: look up the folio again in
 cmp_and_merge_page()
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
In-Reply-To: <20261129-fixes_core_3-v1-26-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-26-f66094116801@kernel.org>
Date: Wed, 02 Dec 2026 16:50:56 -0500
Message-Id: <179624825614.2841792.5165852931013364924.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> try_to_merge_two_pages() gets a page (not a folio) passed and can end
> up splitting a large folio in try_to_merge_one_page().
> 
> However, cmp_and_merge_page() does not look up the page's folio again
> after possibly splitting it, but compares the stale folio against
> tree_folio since commit a35d8872dae7 ("mm: remove PageTransCompound()").
> 
> Consequently, we can end up locking a folio we hold no reference on and
> never unlocking it, but unlocking another folio that someone else might
> have locked instead.
> 
> Let's fix it by looking up the folio after calling
> try_to_merge_two_pages().
> 
> This has medium urgency, as ksmd can leave a folio locked.
> 
> Fixes: a35d8872dae7 ("mm: remove PageTransCompound()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: simplify comment and description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

was able to prove and observe the folio changing with a race
and showed this fixed it.

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

