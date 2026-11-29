Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795983744;
	b=AOI4EdFPSFoQmb6UgX79cY1SLdBSSeAFlxsP0Sgh16TIuY/Nkk1ubHU5aVD/hIN9rO/j
	 74KhkAOvT1TKF62T/j/PmgXBpCg8+x5JleLEPAFzjV2TgfR1D1Y0F3ZyX7UBjl15UWHKK
	 yo5i3andOryirt5cNlMhRk3rlcvf4mJWFtac3Wd+tPvLt7+v4wJrzR9YtbT3CsPrhJWxH
	 GDR+jlTzeMG+YdUAOBjoGmFQi/lr7gGxXS7XBQY36VljeRwfFgObz6T18a179YbaIKYNe
	 lI+E1LAERy+wtuYGXNHBVeL1Mj9hCm6G+SQUuqUNFzgW6NlW0A+DRa7SV1tVTKUmC0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795983744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Hsdfxd/0c1+6MLhJ4rlSqjJbMFtePqVxCWpgSrABWWM=;
	b=I/QAE8M2wK9bLXyc+GnXqpWA0xK5pSoE7ZdVaWRzTB264wW7wGR9ufwbDIQgglTZ81RL
	 esM0gMvALGrRPofnxCD7USuolSRwjO09GUMX1EpoJQei5J4gGoFX1gcqE6nDocmSnLgfe
	 u2XJQRDKGT70+Uipwxq0e7GETfoETFqUUCEeK2eqDZLFQcwgCDphWBY7KslJ5k8duhaEX
	 QwLQwUH3PtxBRVvy18UzfplWuaiKultXQFjM9QUVG37Fgds01egF2JYRik8poz4ZW2Dbk
	 0bM8tAdISQ0wvTepxfDa7/We8Xxq6kJUe2tmex52+2OkjDclfC9kPImIGm47wNWpDQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vpJoCumy;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F37F606A32A
	for <linux-rt-devel@lists.linux.dev>; Sun, 29 Nov 2026 20:22:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F37F606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vpJoCumy
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-492f0a1b685so7042668f8f.0
        for <linux-rt-devel@lists.linux.dev>; Sun, 29 Nov 2026 12:22:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795983742; x=1796588542; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hsdfxd/0c1+6MLhJ4rlSqjJbMFtePqVxCWpgSrABWWM=;
        b=vpJoCumy0RhvzuJ427T9o/fklObV7b6QOHzk7QQ+wrb9Aat/QmosjQ9SqtLhnih8T7
         f59HMsJKrOLsVX9I++7srE04Vjz2sJ5jxvX1ufZHPFKcHDZG99U6+Ra8ZECeV5nnX/JQ
         lleZKwfvVr2rgN2q7ScjhiLZasNXXSU8GkxXOShubuuv9tAXjDUQ1KApC/qAQwJShadd
         v/Ntr3NG9CQKvZV7EHbqLIJugEXCVXqvOtZigNI5iGpYWg9sGeWz/CcbZOq/LV10BNib
         dgso8hm++2nrOwMfh4jlG85HDTXjhmjPek9qTmzS7hu6PVdEF9HAD2PFnM9WN5dXN3/p
         D61A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795983742; x=1796588542;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hsdfxd/0c1+6MLhJ4rlSqjJbMFtePqVxCWpgSrABWWM=;
        b=2aGXc2zpSNxMG2hALA1YZpuOklu87SaE7Cgmb3sGqidQmUWbgxRDjU82lZcE4p5bWs
         kb2c644rXwjpsLbUDz+ztQ+bjZwNvechV7/WtUf15hStm0PJwtpbLbhB+jw8LwPQvyQS
         RxRaOqUeSD6Ssve4oT1jdiUE1u7Eq3HxyZZ1n3XGJN/hcPwtm7FYJ0iNKoMvTd7O1bY0
         EOt7O/PDZ4ujjff8nOI3NBDYIMPkv+utNZEhVWppdgv24EoQJCsDoFMwvlafCmPDJPZl
         lZVq+jduP7XpekKFLTJ9XeVGz4nS6oBQHmXOQByC/THE3eAGEbinT1JuiLZf0j/KgFaL
         l/fA==
X-Forwarded-Encrypted: i=1; AL+hErGVJmy+V9x1kumZspBfwSqpGjnfASBlNjwW94DDHymyac6+BC0riAJqfWYcZnSxuZjFxJtio85ufwOPY5yTDA==@lists.linux.dev
X-Gm-Message-State: APuU4Z/qSCeiDgbFQPND8jsniPQip0ivkm+3w/Qy3Cy5QuoHuw95N06h
	JiXFshmT4m70qChfkDvimBcvVjniRiEKdpm3c7uZ7YXI/xmYYjNxHlX3
X-Gm-Gg: AZFdTZcS7cFq7u6it1W6qYoZoX6TPeuBYEV/Njf0zr20zI5frqLCEMl6UXUc0lov/an
	q2lx3Xntv9gbZXDqomu6O3XT7Cb4NZjX6ra+7VZFNLamKL26bGJUk2PE4+mVgvEX8maP8hYKEdQ
	UaFmelm6wSUQSRETIAOAP+MKKgqCstcIo16xZNBWko13bv5y3A6A3qoYPjzYTNsFTnPs4TExDh+
	6MfummKv33w6SuhFl7H89C2dX00y2cJ4b4S4ViAIaxM8IJsNm+RtHbaXlzKwz6ordzJzZ3p/pmi
	dg6TtMNGTif0JYDQvJU8bR4sGoSlU+3IX6uagBMvoV+0dvEfnnn6CG6DwqpTwoY4AXGe/hkASB0
	ZCuh0fJp3q9hgggmKqpb9Hn/CNW8BjJx1aJ1Fa9PTljGaNx+aDHWOQ6JD6JubwGW5a2/qxg8ryp
	zgZrS54AG8fszuVtjEA8J/M+t64y2kTsDaN/YiXMKV/hziZMYH6vY3NVTyGC/GvK+dMOev/iM2c
	Qz3ItjNnckBO35c3jpZ+Loe8Gt1Ev7kmvk0/Cor7HR6RiZCafKoBbIhfqrPxWoGnwamabRHR+ZH
	zbTuEmWwP4mht16GeOG3nt1t
X-Received: by 2002:a05:6000:2c13:b0:4a5:b0ea:3f5c with SMTP id ffacd0b85a97d-4abaac57beamr61789745f8f.2.1795983741738;
        Sun, 29 Nov 2026 12:22:21 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6ae2dd55sm58790707f8f.30.2026.11.29.12.22.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 12:22:21 -0800 (PST)
Message-ID: <b3e07f61-017e-4aec-bf96-68129a401bdc@gmail.com>
Date: Sun, 29 Nov 2026 21:22:17 +0100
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
Subject: Re: [PATCH 11/32] mm/khugepaged: store new folio before adding it to
 LRU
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
 <20261129-fixes_core_3-v1-11-f66094116801@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261129-fixes_core_3-v1-11-f66094116801@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/29/26 11:06 AM, David Hildenbrand (Arm) wrote:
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

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
