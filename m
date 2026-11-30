Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796078364;
	b=WnZjx+4DGRHKU/bu+hU9cEOlKU5Jl3tjjIOZ3ESHQpbA9DIL84+xPi6Cm0gfgNHmp/Yo
	 eQD+Tg6wPwXNGgxbsQ4BB8GKe/SE4wAUYdz41D9HSMEk+GjbOCd7hUdXmc24UkiXZYvqh
	 amHKxWQ7/odEpBEM825T+EEHq6YCkCFiDLGgAOWOb2hrJiT5Q+ajy3fa7f2FDLEzTNzEy
	 +yjPZVZ1ymu+I1D6Xq7jVP+0jZ/VDVr213w2B3GEipGy8gI5yEAhW84OQ0fzamv5SQAxm
	 jXm7szf6ibGC3obSdO9rKHPax/aKqEx2heFHtL5Uv5C2o+7NSXiWNi6UiJvv+WvhaGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796078364;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=ynDgQ5WT6rrdNz6vxQlu31p8kOxZ+EwMip/fj/jRMWc=;
	b=Z4OcWpprC7+Dhr8pFOgU+DfX8hvG7WiI0a8C5S0ehiFOc8/TTRQv8d0StlyO3PE4m2y7
	 OapKMrLfRsk9UVLz5q5+mrYm1ABemhwSapwBVd/EFVXUrW19tKuUqbMd0YMcrG1rUMvFW
	 DjIR1SFrTJQEQfj8fSWKPse3PIi8HfbKNy+V+rgUGqM24A2IBSFTFMME8bO+wTk4zQHWq
	 rszuCo9CwRNjdssELIH+PSvW1E+tZjPttTptp0wUzqpDvI2ijKfyGJ/w6LFNBdTcVdE+c
	 zVBOv/ezQGl82CzGZoqUi/j+a7BawW/jpJ/hHzEJ0aUqoeWqCfRTskcvYWIZshijaJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=lvdr022U;
	arc=none smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14247606A32C
	for <linux-rt-devel@lists.linux.dev>; Mon, 30 Nov 2026 22:39:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14247606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=lvdr022U
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-9211efaca89so57936296d6.3
        for <linux-rt-devel@lists.linux.dev>; Mon, 30 Nov 2026 14:39:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796078363; x=1796683163; darn=lists.linux.dev;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ynDgQ5WT6rrdNz6vxQlu31p8kOxZ+EwMip/fj/jRMWc=;
        b=lvdr022UlveEHvW1geVoxY8uIowHNwo16Go5D5LAOkW48Zxu58uEMAPyqIDzgftbzX
         ZJADjqyK2VOlOH4tIOeTMFZaO++chJukvgyLjkFDqWzFSeKFdoZCZDsMznp/QMoDI9/s
         bEhZRgcY9SKAJGGDCJL7Myh8Me0YTOtnFsInQ5A1b9o4KDv7SdL1oGBXhjxYTEIRg13d
         LqHuOudp2UEQWVxggkQqKxaxaVFwdRfJrzHtlqbH/D9UNtIItFdMs0nL7VDfK20gD99U
         2EJQPJltTC2pmSRRkGgIDVI7xxAjLCuJOBwvDCJiN07n3kNTvl6amcE1zHDBXqlqM+lR
         lK6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796078363; x=1796683163;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ynDgQ5WT6rrdNz6vxQlu31p8kOxZ+EwMip/fj/jRMWc=;
        b=13no/4bkOTmaKzD/3yG0/VMxRmkriQN4zmNb2RzdKbjrmM2LsSzS5hGrfZtdLiut+Z
         VRFODl5koXW8xfE3KK+gaHq+3F8Qovo+J3ZoXtJ/nrcWjHVqMOO44JD8WIjT359Z1c5u
         lFxxstCtTttxmsS4b4NNouZ9SW43Khw9896xwv+haFLgFOHB+1/39SFjnoEeArh7VqXD
         2xSB48YnJz8i6AFsyP1AcProhlslL0oLlXr1OYvDPx8LWL96du4Cdq1KcenXe/kDoO6H
         GpdIyOX+9xg51LLs83n1p4Oc9Tx3ey/DEIGhlTvLME2spMsBE9cpeeBZyF4LqMhifj7W
         t11g==
X-Forwarded-Encrypted: i=1; AL+hErEzG8xieQnj0gxyDIcF5I1bC3AJRuyI91NrkWJ405DCVE0I/J/yBEpB9L0Y4e5OaPY9if+mFWZYtdAVHCQdkQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z9jOQhrHTExY4668i06IiquatsCbeV2iwwlddJtjSP5UA0Le1/H
	EHLjCQkvKEEwNV/BULse+Gc0QvCQ9+vtqMJ57ubjkUH2v8YMofrw2dSoS8eVa6EH9Qs=
X-Gm-Gg: AZFdTZcelVK0rk2n95z4FdMeUdIZE3FHp7EVSditeLT+6RD3V8CGDHQUyaBK3cRGpMk
	y2yzndSgKUK4IdBKHAwn1OB18ppWoqUdyrGaZMNcDt4G9+fa1j3R3ZwZH5P+gHJ9fqfYdb8iL8K
	BFZmJTgSMWPQ28JjTXo1GVOeVk7YjC5wbSENRciz4x1kP6Gj+EDLkSm/PLamMBHNrA3/DlznaOn
	nAupTUGIw3ANrGHzZTf7ioY2zfwJwWs+U3Fncw2uYyv58COlFZzq6uP2KhBvLO1pgUjRfHu16kT
	8k3kp0Pv2/9r+WY+KsRYLYp6lOvE7YvxT6iyVPNhj366CTvz/MV8gHw0Czl9zlCm5t7nGkJV/G8
	fRUczPGOoB2NqRKdbxwWmErAMB0NYUTagDR9zWUxDwGjspA7hsBx3/TO3B3eQfbBMZz/856o/QB
	qK22Pf4ZmSMQxci3VY7Jhtciiw/4MSlcesS4Srh0Uevhfy9Kw4lHM0ENXuqhM/a6Bxsn9Y5WoxV
	mhbM8waflH8U6qeqMGlhcazbCrVQxW/eESjjDKo/YBe/6bzCd8PzYzziHA4GL6DpPREM8AjcUoY
	dAO4Iu7j4K3DVirrL4S6DR3Lrd/1B2NRDvEutl9jMYKt3Ermnqvn+U8AFkpstvAGola3Y/qeIaC
	dFz525pZMZwOuT16/HryRAtxAVeaT
X-Received: by 2002:a05:6214:8616:b0:91c:7a04:e7d with SMTP id 6a1803df08f44-9213498ae90mr668582796d6.4.1796078362782;
        Mon, 30 Nov 2026 14:39:22 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349d14d1sm308309456d6.18.2026.11.30.14.39.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 14:39:22 -0800 (PST)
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
Subject: Re: [PATCH 04/32] mm/shmem: fix commit limit bypass with very
 large shmem sizes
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
In-Reply-To: <20261129-fixes_core_3-v1-4-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-4-f66094116801@kernel.org>
Date: Mon, 30 Nov 2026 17:39:20 -0500
Message-Id: <179607836008.412063.11366741692063526398.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> VM_ACCT() uses PAGE_ALIGN() on a loff_t, a signed type, which overflows
> for sizes in the last page up to LLONG_MAX (MAX_LFS_FILESIZE on 64-bit).
> 
> With the default shmmax and shmall, userspace can trigger this through
> shmget(IPC_PRIVATE, LLONG_MAX, IPC_CREAT).
> 
> Consequently, the resulting negative count makes __vm_enough_memory()
> succeed and lowers vm_committed_as such that it will go negative. This
> effectively disables the commit limit with vm.overcommit_memory = 2 for
> as long as the shmem file exists.
> 
> Let's fix it by avoiding PAGE_ALIGN() and just using DIV_ROUND_UP_POW2(),
> which cannot overflow. We now reject such problematic sizes with ENOMEM,
> like any other size above the limit.
> 
> On 32-bit, VM_ACCT() can still return numbers that don't fit into
> the long that __vm_enough_memory() consumes. However, only ftruncate()
> to 8 TiB or more, through an fd obtained via /proc/$PID/map_files for a
> shared anonymous mapping, can trigger that, which requires CAP_SYS_ADMIN
> or CAP_CHECKPOINT_RESTORE. So we'll leave that alone for now.
> 
> This has low urgency, as it only affects systems with
> vm.overcommit_memory = 2.
> 
> Fixes: 09cbfeaf1a5a ("mm, fs: get rid of PAGE_CACHE_* and page_cache_{get,release} macros")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

reproduced with overcommit_memory=2 and some crafted shmget()'s

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

