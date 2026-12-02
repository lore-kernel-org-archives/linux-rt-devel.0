Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796249147;
	b=VsUYtbSm1hLxOIkqgu0iBw33bd4FDiqRCKpEmdY0KwVi1EsUkfN+UoCyj59amMUwX8zk
	 a+mjeNj38082QfS2X8wqq++cP5kjQAWpwFk8aipC5qnrApPBTca2+E1Ui3pKbsmRDQLsq
	 Zs9nCgdvIdS5tlGaTiSRZHX5/YNEu4kJPcfszB7g/h2z9DrJUNc/kL7NYpgaR4jzmAgbi
	 NzZFIRh6sLYnbiKBmDcohXFx0eWgjcZxr4PPLWsFarfUMFDZbfwZTCsnlkK7IX1bQu64/
	 rl/mmpdKZyH2v1XKhl/9n48HF5hpHysyh3wGtcJ2VgK3Jwo3qK6QUVmRQyut/35099g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796249147;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=KzYIxrV4P0riX4vRM3I961GF020sESa0dfaji9Baeis=;
	b=pdDN0sF6PcZYyq96NZVcMpnjO20lKtIr0HSh189OUmkv2mkdjtRZG1JCPpeLvOd7JkVS
	 CmZZ7QuS1lz+k3rZh7cBCCbge51J5v/UvrgHeIymTCAgW6d93rOTw2cxKqJVQt+hO0PR3
	 ioa4xskovIP/tWUyI+6k1Il+1aVS4BwmBlzTUXCz3uZvySs4zdad/5lg/03Cfprt46DXx
	 T41pP1+Bx3iCublRzwmC2ddJQ4/p6HATaCF0a5XpmWImuV0kGMDdbH688dKzhFJjNUJJH
	 Lc/FSYlj7oev47TxDWE3X1UfemHV9G9zA2mxIt18s80vcI3BkFG1c2Zp9TpGcjEq08A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=XI0asJxq;
	arc=none smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 010EA606A32C
	for <linux-rt-devel@lists.linux.dev>; Wed,  2 Dec 2026 22:05:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 010EA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=XI0asJxq
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-92182125ec0so79177196d6.2
        for <linux-rt-devel@lists.linux.dev>; Wed, 02 Dec 2026 14:05:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796249146; x=1796853946; darn=lists.linux.dev;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KzYIxrV4P0riX4vRM3I961GF020sESa0dfaji9Baeis=;
        b=XI0asJxqZfkPnkmhAIbqXrh4EzB1m61gasPIMzutrkeryrQzEtIGU6A2Jyxy48v4fN
         7uW81J36fjFHTCi5GLYUP+mjQdK9V7egJUSg2QMo12GoFfkZZRQUOGzNEHzmeejkD99T
         T/7XND63PfuEIlaoB0YRM/wvRJMtVO1KezDlOlReXSTiU+fENq12x+/q/8NHhpP5cuEK
         1hFN8VId1vJ1kvAD0s+VbvRdqqe94FyZKJJ+7x2cPB9f43YSNP8oS1zjmUVNCKhxwoTI
         0Cf070HiOYReLdpbutk80HMuCVHKdqYDPVQgdzY9EkF4U2qnlJy2SRhzc296BzXQ2fF4
         krZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796249146; x=1796853946;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KzYIxrV4P0riX4vRM3I961GF020sESa0dfaji9Baeis=;
        b=hRU0c46SL0Mi1DEm79fBdyBLJfHR5j7GU5QrD9hni2mq3ftxQAL3gXCjShD5N78WGk
         iRvMq3C2qwt2vmJkdVl7TRZZjzZX8R2v4GmNrIuG4IbmfeWv0Mudm/mSRUsLSL2X5Nx7
         2JDQEQ4MrYTpmxrycxj1Fq1h3ZmjfQVB6hgSyZoTXQ0vqrDnoZWv7+VNwjI56Sav7p+W
         V8qqH1ttvojckn9YRlTK7GKJ8z6/VWmWtWJY2CSly5BK6B/lN1O9s0N7ZintKYbGzbMz
         UVi2TtKoaOsECnGxFaAeNjgWhZe7ubXvIcDJKqOiIMTopkb8FzcNoSMtsLfg5p0y2dN/
         x3qQ==
X-Forwarded-Encrypted: i=1; AL+hErG3nOnUi3f4pPHTdo4V8yRoyrdqhAWE0v5q9HtslO3e93XVrwaH6McG7AInSIP2+yGZMmN4mjczG6NLieWceg==@lists.linux.dev
X-Gm-Message-State: APuU4Z971KAZLG0H0vDUpt2zAiPtcov1ejqauiSddj5T7MBHHwLxxbsP
	VGE/apmbRA9PaVTE7vIunDRKS86Sw1eXLJpxNsRBrjAOE7qFy4Ff/8ApRcyBE1Ovn5M=
X-Gm-Gg: AZFdTZc3u2Eo+D3nburR65bfFfTh2pqhe6t5y7+c8lYYcfdd4tpyLb1S2DBuefCgX5B
	cMpoqdg/g/TED+iWT0bYlu3tOLyUvoUZROFJFFeYfFpbc4kwdZC5VyhABoWkiaMgFY7DMjMU0j1
	IRJ9c2yQyutZjHqYHTHGQsw+JT2jWdGSMnvCo/7SQwc0nBHN/VAeiL+BTIqsCmW0I/szjtUL4E0
	aSdJOZ+vGuOH09/S4gWpq3cm61cICasFYSaqytrvYZUtYqxt8nr1W5qakRPRZkUefn189y7km6d
	uAHB+XaAzORYQ4TW0G0qPvm/HX+LzTwG39gyge+GiiwKegmawsi/ka71SN1UmflmD38tux9T0Np
	j9Cc9ZIRvanhe5LJV5a4kJXlOuVrnrlnexIb/6ggnnolK/T9NIJQlrCQls01dNs1vWsfuWCMNV8
	SF9uOZlvKA/kvaZDP23ckXVl/iAfwHkUdqOg+a4IbvpsrvwrHzV7r+noxC/n8Ovs2P/zYvopfrr
	Ll0dbya0frfL/4oFg/e01gZcTUDQzAvSPdhcftjtdWlMyqmZserQVQXHwrOuSyheNgj1WJqJbpQ
	bbs9RPWNw2IjlE7vrlI9lqWwF6fmFS1uY+R2DpmNCTHUJcY/VCJ8Tbw/EboOyinloDozQhDsBSm
	RI/aF8ZA=
X-Received: by 2002:a05:6214:40c:b0:91c:81c4:e662 with SMTP id 6a1803df08f44-921349d1bacmr779593116d6.8.1796249145707;
        Wed, 02 Dec 2026 14:05:45 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9217c38f19csm214766566d6.26.2026.12.02.14.05.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 14:05:45 -0800 (PST)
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
Subject: Re: [PATCH 11/32] mm/khugepaged: store new folio before adding it
 to LRU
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
In-Reply-To: <20261129-fixes_core_3-v1-11-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-11-f66094116801@kernel.org>
Date: Wed, 02 Dec 2026 17:05:43 -0500
Message-Id: <179624914335.2841792.4127747354008823986.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> collapse_file() adds the new folio to the LRU before adding it to the
> page cache. If SHM_LOCKed, the folio will be added to the unevictable
> LRU. A concurrent SHM_UNLOCK walks the page cache to make all folios
> evictable again, and can miss the new folio:
> 
>     collapse_file()                  SHM_UNLOCK
>     ===============                  ==========
>     folio_add_lru(new_folio)
>       /* unevictable */
>                                      shmem_unlock_mapping()
>                                        /* misses new_folio */
>     xas_store(&xas, new_folio)
> 
> Consequently, if SHM_UNLOCK races with a collapse in a SHM_LOCKed SysV
> shared memory segment, the new folio can get stranded on the unevictable
> LRU.
> 
> Let's improve it by adding the new folio to the LRU only after adding it
> to the page cache.
> 
> There is a more fundamental race that must be sorted out to fix this
> completely: check_move_unevictable_folios() skips folios that are not on
> the LRU without taking the lruvec lock, while lru_add() checks evictability
> before marking the folio as being on the LRU. That affects all folios that
> are added to the LRU, and requires a more generic fix.
> 
> This has low urgency, as it only strands a folio on the unevictable LRU.
> No need to CC stable.
> 
> Fixes: a2e17cc2efc7 ("mm/khugepaged: maintain page cache uptodate flag")
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: simplify description and comment ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>


Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

