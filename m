Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133185;
	b=4lEYfyXldzmB0Y65kipPnnQY1kQtoIW+744oubvn34De9vgHC82AJAZNXnfB0j/PjZ8a
	 MW8uDFxlr7B91WZk8XiJVAdI00iOkL1XH51Jo4CGieGvXAQBplV85yeWWRWIWGErk0OCN
	 CL84Tmqldl36r7OWGYcfS90tOY5HbOQz8ncRJHDUsMuF7zXld1WW0JYI6ocfqaqZBHB8m
	 2pf093qJzm/fIi8g0eoiAW0eB879C2LWx69yLlo0jj9NGVlAtsxK3IypUFdgOw//fkT/3
	 2AbTyvuicSrxyI9G9djMlSk7JbcX5nEHlHO8LVPpvj8eCW7C/fqpwFX6zvLn9fnqJjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133185;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=x4OuzUCzv3vu6Dpm9snTl80aK0E/0wD5Gkc7Xk79ynU=;
	b=0AcuK2KAWFELu3Bs7i4jYAeJ5zWDVU1kJZ29+E0SGuXNt71ET/xtSWs5rpDufL7cSQ62
	 xTfFSogIWs+wkGKoYYRp+nGJc3kE6qqZ4/J+WIXFR+h1OCGYCEC1S5Pzzy+TnLo8fQ83q
	 kDihKn7Q4jUSidq3eFjfF6ZjLp4nc4x8zn3DB+9ZSsc+uJ8qOFRfx+PGv7pr0IhybZ/Oq
	 vv2AgtO7KClO3qBPBCesBeuw2vQ+H+RYQp67vwynWogUd7yfw0sERbIVd509iUPL070FE
	 SU/Lx5hWOztmaECHP7Xl+IsJGOMHbzl2bpqXc99qHt1BxiFpTNXAvDBTTkjszg9BgEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=qvPzzvdw;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36FDB606A329
	for <linux-rt-devel@lists.linux.dev>; Tue,  1 Dec 2026 13:53:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36FDB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=qvPzzvdw
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-55d30c054dfso114058651cf.0
        for <linux-rt-devel@lists.linux.dev>; Tue, 01 Dec 2026 05:53:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796133184; x=1796737984; darn=lists.linux.dev;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=x4OuzUCzv3vu6Dpm9snTl80aK0E/0wD5Gkc7Xk79ynU=;
        b=qvPzzvdwTOt9bUr9p9Mg8WOlDZyCiKWlzFrZus7J5ftjhvqRciTH+RnxdKPY+zG4Ye
         L5m8urMPTvYRuUzT5nQfw2ngsyUUKyMK2JSqRy07/7gjJA27bq9rc2RMAPkTDkJl5sbj
         1O74d1Oc+xziWs7C56oezX6DZutgYBqO7RMec1ezsgmlUu9OjBdHobrH8Ro8793XvZlE
         kpA5Kklh5nxH3ncOlbld+UNlVwJrnk4V/Mv54uugMdTL7xT79EMjpta9N0j0iTG7yIKi
         iThxY/VJ9hp/3Fkf8I5GuMd1DKzRh8fnBVM7tbkWJmcS5bCwI7to4/KQ2DRxfF+E2/yt
         WpQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133184; x=1796737984;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x4OuzUCzv3vu6Dpm9snTl80aK0E/0wD5Gkc7Xk79ynU=;
        b=FObBWnpDNOD97MXrUL55jI6v2eyL0nYoB9A+PIv4ubX1sq9MFLHeF8t/iYbOa7H/P4
         SSZ6YwJAqsB1xwMb90SmPrYVc+goWLS0j3ZlNL/cixZpCXU69euGMvWQ9b99O5hR58Nb
         3gmxaAuuDr1aIyv3vGD5dpvRYl2FW3Olv0tTOKpUpVzKtkn6DpveaFsIfte+trYGrFiQ
         054A+QA8n6xUNpeOnDem+koxjrjUClvAftpU27Ge/kax34o1OQ6VkMoO2kcH1+yamGEa
         pKT9FpApQ9U0csc9LUTtKSnXno/JbbEVvVUsSVIW0rCayrFMS9tSv4B9IgoBqcg+7V9n
         FPEw==
X-Forwarded-Encrypted: i=1; AL+hErHJ/m2G4R2BcHS8TqjeUA4SPf9O9Lk/uV135zGbEwHjZhSapsOrTcJdWyT3CuQjb8t3MqWKEu1xJy/z3joYmA==@lists.linux.dev
X-Gm-Message-State: APuU4Z/6m5DfT0UkIEzGXJPLswURrKUEWbQvMYP9C2/s/3KTpZGMSHDS
	1vjIOIGSumkLQxBa55xFW68/jp6D+pgfvnL/yIWnSTpWa+s38G09VOJ/mx9oUNAD8vk=
X-Gm-Gg: AZFdTZfp5Ia+MHvQQiFJPtRsEp4KjYu3RBwmhJf4DcU8ZBVqciRUQrGY8mE0V35bY0j
	OutF/i31UesoKqMGpN35t5fovpAasBKKTnFwpmEpGhFLt/HCdmAIm+sgRaHv5em9xo0qaEFekfM
	VlWULMA0Qlv54p7uuw/Ul0ndubkqOjRGttH5kisoZWuQ+68RFdUwWdDKs7EXw52uWyxDBhKb0Si
	oj1Qbr5Md01+yQoAf2oMV7GBdhPE3vLe1//VJo3vuMmBQhrOs5dsvcB5xGlsjF1ux8VjfvHCoQ0
	B+KMCdAYNAEsl1OsXb5opkgsjnXRzWTZslbdIsn9Rx09Kw/Bv1BvzLPZrZyhjCgUSIG8cyXRp7n
	XD73ZD7aWmdQVYcTHwLib6eJj4sepVcqbVjcZsRoxAdHGzX8rnmUitd9/LOYiuC9WAtDRfx/SfE
	cjmMUdkgtuPHPHKtgstoQ9lHoSdW3tYE7isqIwDcmvyhWHuFmF9XgSO68rbi8SKIM1Z4HjPRR9G
	R5+WOuANyiin5JG7OKgvldkQmAxLNv5/9k0lS78iWdfbBqj1vcpZMG9HVTKwkFTP4CKTRonxuqQ
	5J901tScGi1w91a/wmKcK1ahJSOHwrLJ3/wxi+KomH0NZVy5C83Zfs14LxHxLthyv30Ionqy7wG
	4V0MY3ky4gg028gfgkTlmNX1GM2vJ
X-Received: by 2002:a05:622a:ab0a:10b0:55d:bd82:16b3 with SMTP id d75a77b69052e-55dbd821b79mr269923321cf.77.1796133171485;
        Tue, 01 Dec 2026 05:52:51 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7889f8absm304792731cf.27.2026.12.01.05.52.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:52:51 -0800 (PST)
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
Subject: Re: [PATCH 17/32] mm/memory: drop the swap device ref before
 do_wp_page()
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
In-Reply-To: <20261129-fixes_core_3-v1-17-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-17-f66094116801@kernel.org>
Date: Tue, 01 Dec 2026 08:52:48 -0500
Message-Id: <179613316879.412063.5173966058931866821.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> swapoff kills si->users and waits for the last put_swap_device() with
> wait_for_completion(). do_swap_page() currently holds its reference to the
> swap device until it returns to the caller. If it ends up calling into
> do_wp_page() and triggers uffd-wp, we will sleep in handle_userfault()
> until the user space handler has processed the event and woken up the
> thread:
> 
>     do_swap_page()                 swapoff
>     ==============                 =======
>     get_swap_device()
>     set_ptes()
>     folio_unlock()
>     do_wp_page()
>       handle_userfault()
>         schedule()
>                                    try_to_unuse() returns 0
>                                    percpu_ref_kill(&p->users)
>                                    wait_for_completion(&p->comp)
>     put_swap_device()
> 
> Consequently, swapoff hangs until the user space handler resolves the
> fault.
> 
> Let's fix it by dropping the swap device reference before calling
> do_wp_page().
> 
> This has medium urgency, as an unprivileged process can make swapoff hang
> for as long as it likes, using a UFFD_USER_MODE_ONLY userfaultfd.
> 
> Fixes: 2799e77529c2 ("swap: fix do_swap_page() race with swapoff")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: minor code cleanups, adjust comment and description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

