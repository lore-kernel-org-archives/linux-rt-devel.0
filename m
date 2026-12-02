Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796246723;
	b=dtezEb1bDrTcbauuKkR388fvuNKTATmi79vl3yBAGMn4wgWBFg91Hvo7TEjnGi4B1u3c
	 WXMRx8piFm8pooQEYv8kPvgolytDmIdvIjIJ5nkDmeBwZ7RVsujVCx/v41CI6opRG5j0x
	 rKZZk5OiTp6UcB1epufGcUj2P8+vtM4V7ydFG7xo9rB4NEyqz8QyzM65ma7/sm8WVSZAO
	 7NtA9wx84JwZjY6jdDtex/5hxalelVMasTdkrJRFi2BIG4ggyPw+gxBG0p4T4FCYAvMAB
	 7wNzQVPnFijakrsRlfQSM/okKIspQtY35g3pi5bhpaDX74fcjddA+oTjnGE9TnwwOqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796246723;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=vfTz6eRwh95YC1DecOjJBrF5GDVP5Vjx4glc9jlK/jc=;
	b=zbxBioELQPDH1xbFkw+/IWLK4nN8kK/N7wy8GtfVcAb03Qc7bYiaHh0FJ8cdC4PLgODa
	 gxXqlAmDV5o2B5wrOoPcTl3pHdN6pb8LX60A2zrFm6v6jRaJ82iTkZzsd1YcAAg2FSbP2
	 nCHuKtSalRwmLpP3vS3aQbBxqhAIR+A9ZHwmU31M7XaBAmCvFChWGHoAUtQU+GTXgfe8o
	 RlnRY8as/cDsxtPbyPcWuevx6rvIo2YN1LT0UFu3uTgB0YW0SF8I0T9LQamTB+wWl3R60
	 2MQbke/uu52q939fDNH59O2eVtU1zAX9y6Vsk8HLUqy52HO3DJdzymFAvT0dEK78vEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=MZsiirK1;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E46D606A330
	for <linux-rt-devel@lists.linux.dev>; Wed,  2 Dec 2026 21:25:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E46D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=MZsiirK1
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-5363316fa0cso142216451cf.3
        for <linux-rt-devel@lists.linux.dev>; Wed, 02 Dec 2026 13:25:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796246721; x=1796851521; darn=lists.linux.dev;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vfTz6eRwh95YC1DecOjJBrF5GDVP5Vjx4glc9jlK/jc=;
        b=MZsiirK14sfLQOEiX1FmZbae0/aURCbRxkyMHQtH4RP+X+vBfmtTeMG2+PXPA6DGhY
         awOcwzcK5yWNj+NwOj/HCpNU8Iqf/61Bvkop8dkn4BvcRvtIM96c9UiAAE3iyPc3MMOT
         5TiXZ0LjjSaZ82n6kwwbBd7q/WZH5wtwcMfJ8rq7/9Ot+1BeE1CDXah5tKqytp1VAp1M
         JANSg0M1e3wfdXXcBel0cb33ad5PfVmnQeUNxXJXxlINpKpt57dZPL0blTwQM9qtNSWA
         awRH9XIxAh/eo0OeARPhzs0d3lac4wddVMHYfqqPtafagqemYLwIHlge7kVXB1Bw/YLP
         JEyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796246721; x=1796851521;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vfTz6eRwh95YC1DecOjJBrF5GDVP5Vjx4glc9jlK/jc=;
        b=fWV8zkVnMgL2nd1ZtqH/ZqsBzR0Da3xlffLpmMDbw5djt/awCabkQWGoHRaYxXVcSm
         yHucHcr6SPuCkHD12sMU0JjzbfvRA10U/ZD6r4TANIHHkpGHQJWWEfJ15dCzzGGNSC8E
         QE66IO1KnW9gktc54weKgQXpPNP/iGBTyZp3zZ6DUh/aTgcrXKTd03rq/S9q43n24Jhr
         8v3jqNmsoMxi1eoeDG6nWUwl/bf7t7lpgiU1QrGwPT4slm10ml+cpsj3/VPza+6j6AMO
         Em/Omt1f+Rcy5v0Yl4UtYIw4MFi9gQmseyFVBHasHANnQJTjly6X1zlXliW97/WRmk3y
         Sd3A==
X-Forwarded-Encrypted: i=1; AL+hErHf2zJorjXRzrzt6IsWo+S+nF4xIElwJc4qxH9bnu7bOSEYUEBbVh0fg2U5u/cC4CSMjiBBnY7x6MZIIKCSsw==@lists.linux.dev
X-Gm-Message-State: APuU4Z/hP1UdrQAIg54Fv0mC/KbdSGlDsGk5KQ/dBMOfi17yMS0Do/tr
	/jqHsgwu17oukUx8TYIyRGv0CKS4ARkw6AUc7ddFXdOKeZq4I78jjQe8WRAMpYOv/To=
X-Gm-Gg: AZFdTZfo7IWyN7lP2muj16TmheODPQLQkuv2oaOHxH94ygE/6U69ntiV89zZJpiadqO
	GNbv66pcQuGDcLUm4sph9GVf0gGa8cO952etWT1annEg2k9MA6dmbu2rf06KtWDFgl9QYA9Ubb1
	KGdrLwzY8q4Nz2bjVDfKLC442mxnncGMZsZogbAEMgj/alU9o/Tv5Xmzpsiamr4qgnUmDWiJ04L
	rClk70kettu+9iPVOH6T5k5Ec30JKis1JoaFxw8EcTtX+fsST3GgVNj0E5yRxlfMyypkhnQE/2C
	EqdiJaNgbF8EV+fRuP7BdJ+5+F6SYRNivjXytnp90YBdto1da2lZEuOl7FYsDKI8eqpjtCOUkq3
	50GG2ogk0wat02beWbbDaWAV+XzDQoc+vGEp1QeaHrUlqwdx6v8g/WXV7B+ajSeo0w23zn7+Kax
	IysKbqt5fn58yqITRwiqu8R3vjAmU1/UEnBPkC/8u3aQo4Th4ipU1X+hII03cuBmMzT3rtyzrvh
	KjHs+jlQ7gFQpazgzI1/1wy6Wx5QZfZWn4ZqS5wJC6Enme/KT19V0O6WJ1gjPe1JrX3Z/mJkfZn
	HshhT77/uVPiDQbRf+yp1Bvye6vGHcJfi8RDHzEzOomOdHsSjZV7aMWZgkxaHGkDST71ZXHMMFf
	c4Ms/f6qguCihW5+AHnfCgseKS22R
X-Received: by 2002:a05:622a:4d97:b0:532:abc9:8f4f with SMTP id d75a77b69052e-55d76a1fc19mr763773071cf.37.1796246720621;
        Wed, 02 Dec 2026 13:25:20 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921cf1e78ebsm9347406d6.16.2026.12.02.13.25.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:25:20 -0800 (PST)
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
Subject: Re: [PATCH 02/32] mm/shmem: don't skip parts of a split swap entry
 when punching holes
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
In-Reply-To: <20261129-fixes_core_3-v1-2-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-2-f66094116801@kernel.org>
Date: Wed, 02 Dec 2026 16:25:17 -0500
Message-Id: <179624671795.2841792.9232720270890845730.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> The final loop in shmem_undo_range() looks up a batch of entries and
> calls shmem_free_swap() for each swap entry. Concurrently swapping in a
> folio that is smaller than the swap entry splits the entry. The first
> piece keeps the value of the original entry, so shmem_free_swap() only
> frees that piece and reports success. The loop then continues with the
> next entry of the batch, skipping the remaining pieces:
> 
>     hole punch                        read()
>     ==========                        ======
>     find_get_entries()
>       index 192: swap, order 6
>       index 256: swap, order 6
>                                       shmem_swapin_folio(), index 200
>                                         shmem_split_large_entry()
>     shmem_free_swap(), index 192
>       order 0 by now: frees 1 page
>     shmem_free_swap(), index 256
>       /* 193 to 255 are left behind */
> 
> While truncate scans again until nothing is left, a hole punch only
> makes a single pass and does not revisit these entries.
> 
> Consequently, punching a hole into a shmem/tmpfs file with large swap
> entries can leave old data behind if it races with a read of that range:
> fallocate() succeeds, but later reads return the old data instead of
> zeroes, and the swap space stays in use.
> 
> Let's fix it by letting shmem_free_swap() return the number of pages the
> swap entry covered, and looking up the remaining entries again starting
> at the first index that was not freed.
> 
> As the first loop in shmem_undo_range() already frees all swap entries
> within the range, these additional lookups are rare.
> 
> This has low urgency, as the race is hard to hit.
> 
> Fixes: 809bc86517cc ("mm: shmem: support large folio swap out")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

race is indeed hard to hit, i could not actually prove that i could
hit it even with the normal tricks.  I did at least validate the
behavior looks otherwise unchanged and the return value is a nice
improvement.

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

