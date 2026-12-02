Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796246959;
	b=j7drCBpOBxbG17LgNWbtfH+uosbjiUvqCUldEAjK/VdPRxNZLjUC6nQa9Mm48LWF91cm
	 flJfLorUcxppaOclQQ/NDm9DVVkVZgmkefaojoqiFgidcqZkvi4yuRACEkXea27S/djjR
	 mromds2BTkQZ/4UTbobDFUHWSWpxy/Zt+7cZUAEKtdF2L4IV0RHs92npcKHc8HW9A6rcL
	 wKGpkT+nhD9/DrgJAObYtMbPCezgki5LjlEou1Zf2JNCS26z06KSlIeWhl1tbGMUzTSOr
	 DljXlbcUBmmJPyjDE6uQNNto6XCMl+abQGapgxBBCSZ3vP4P22Q4F5b+SW/EtAHpCcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796246959;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=R7l92Q2RZTEDdNTwi9jvRUcTTuCpooX/Nn0bZBc1K5I=;
	b=Pz2vAm6QAbHMND00DnI5IDJuwA+oumY0QdjDq6/aRmE8FiAqZ7vm7jguwvQCvw8E5k0M
	 gXTZgKNGgUFfP1WlREDOG8HX2Ofc6z2oh0w3B9rYGED/nsrI609Gdw/st++2CTxwVFVu6
	 aobMMbzQzCmQWFn2mC7RQIJMvsxws8vTpUmkKG72cxz432Dxflf/yWTCfhT+d2fYgOw0n
	 IGvvWN8XbBA93rYhlg2sC8gXTEsrpIzkMkJUsmvxxj05xj07MQAUOdUpXb4kWidHtcDbi
	 l7F+T/C6gkNg1FPBOVheQyv56fO//zeuMCOj96rVHYxiVEbKxXUHFWKjo3mIHrPB32g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=Yl4qDy8o;
	arc=none smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 848B9606A322
	for <linux-rt-devel@lists.linux.dev>; Wed,  2 Dec 2026 21:29:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 848B9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=Yl4qDy8o
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-9213922de73so130523436d6.1
        for <linux-rt-devel@lists.linux.dev>; Wed, 02 Dec 2026 13:29:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796246957; x=1796851757; darn=lists.linux.dev;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=R7l92Q2RZTEDdNTwi9jvRUcTTuCpooX/Nn0bZBc1K5I=;
        b=Yl4qDy8ohOT1A4rU8ADta8TDpj6uU1BZ60dyZTlFXHFgMiemdaO74h7FHL1uUsZadk
         pT0aH9RQbIpEZtTBBOVyTJJf57PdkXDg3xP6eS45kTlGL7JfuWmcxN29S8qeZkcS7GDH
         CuYuNNjmt3W6e5DZ+tZnvutVstqG1iFCeBTMCR+mMibIEmrZDoEQB9uevY8isY0GwUza
         sexl+/xezolOoxsziicM0GF0utzTBNTIgnn9239ZtuRZpeI1QrxoCeoFuddXih0/K48Q
         xk2NBltwPaQk7l+v3qhT/MkoBytKYlbuVf0pwEQOllbbYUVDUQZvY4roB1c5OkLvKpZT
         RZcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796246957; x=1796851757;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R7l92Q2RZTEDdNTwi9jvRUcTTuCpooX/Nn0bZBc1K5I=;
        b=LxnhyLGBZ6BNi00g18udzoInKYNwIYodFwrCEaAgJ58hs3Q8G4jBYSeHCk+ATIqC0l
         Jw3gUCq1IKq8mFWhB/WC/pbhSVRt1ugTmJFOuOVsrJAlzXns0ru694BSRgtdqZMEX1g0
         SBZ4W6KOD9MtzW/aDQ9QMM0AhBh73MsDu7b5ygDa8YlSL+2ftvwj0PhZRtotmLFpI4AB
         cL10RXWjkAWwgMUMUsRTGM6hV4e5rJ6IRZXpenBA8z47Ix6WUzQBKMG6W1kbKOhiiHlV
         w55oLljid9ROq2tWl+rWNga2OUC+OZqXPiVVopHDcDm7cc75Z7TUhrx+SsEWzear6Viw
         hp8Q==
X-Forwarded-Encrypted: i=1; AL+hErHXZ4srXfeVUk7HBZOM/r1cKJLCmQ+bxmJRFu9nSw/EDBtnqESruN97oLTUb69LnJnCTaEnFF8K1cW6cDJ/jA==@lists.linux.dev
X-Gm-Message-State: APuU4Z+2qaZJBm5n/1xDOvzb9989qQ7Z7ELcHOErVan4E8NrOoc9esRQ
	O+t3kT2ozsL3Druxz7ClJ/k1OAaMTCdd25NB7Qthr6w9zZ2EkN/jkRxUB+pmkM1Xfnc=
X-Gm-Gg: AZFdTZfkFVO5pcZSNyYGMzdyArxOo3rUqc4I0DPep4k2ZDgSKrBsl+mgg/T8cpmjTEn
	VrPUQ3wDIlumjF6L55OH2wNrb+Jh9FLNNYn3lIQ6VdW1Lvy+oe/5Iw1ZxoIW8v0JFFGI0TlL860
	ngnyUp6C0GiUiGeq2bF/FEfReYnmPWEupbCRFcUCsHT1Mlx/boWGnoZsK982apTdeXD6czwI8/H
	KPgu3QkZ3dRdc/PsQuFCbSumBzrH980keYZEDmld+TndhQVMwbVo7ep0W+k0AvbLf6XZd4dnC/a
	YHmTeJm90NGi49FuEzGuL6b1QBZ580rn5M9yaHMWrOaMccm1uGsAd+7poHpDx/A99/D2VM9lCxq
	u6P8dHwry0D4te5NGbGeRwxU5hKVgzF3kdPUEVw0MT7lggwnOzb7RCrkj6dOwhzgdtNPlwBsXaA
	3wJ4Zku1qC29xoLVqjdeqjpzfAh12Qq7sZ1OyMy4x8jUsfYGiN+LH4vYK5d0XIIp6Byc3GF0b5w
	e9z/E2HhLh/NRssDDUy20t1B65FzupFUheby3hcNbFh7A5uLainrwYf7mTmr76Zu1l697wIrdvg
	AbLGbLUJf7ILJhSKN1GI+Qb3eHC7TFSKPRCWWK5x/eTs5Zyje3wPhBjqn91EMf/YeqqcsNdFwg/
	A8JHjbnc=
X-Received: by 2002:a05:6214:41a0:b0:921:b98f:7b7e with SMTP id 6a1803df08f44-921b98f7ba6mr150223306d6.36.1796246957530;
        Wed, 02 Dec 2026 13:29:17 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349f2186sm365958666d6.29.2026.12.02.13.29.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:29:17 -0800 (PST)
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
Subject: Re: [PATCH 05/32] mm/shmem: don't pin inodes with eviction held
 off in the huge shrinker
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
In-Reply-To: <20261129-fixes_core_3-v1-5-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-5-f66094116801@kernel.org>
Date: Wed, 02 Dec 2026 16:29:15 -0500
Message-Id: <179624695522.2841792.15334442200160929358.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> shmem_unuse() disallows eviction of an inode while swapping in its
> pages, and shmem_evict_inode() waits until eviction is allowed again.
> 
> However, swapping in folios will end up allocating memory with __GFP_FS,
> possibly triggering direct reclaim, where the superblock shrinkers can
> drop the last reference to that very inode.
> 
> For example, shmem_unused_huge_shrink() takes and drops an inode reference
> to split large folios beyond i_size:
> 
>     swapoff                             another task
>     =======                             ============
>     shmem_unuse()
>       shmem_disallow_eviction()
>       shmem_swapin_folio()
>         direct reclaim
>           shmem_unused_huge_shrink()
>             igrab()
>                                         unlink(), close()
>             iput()
>               shmem_evict_inode()
>                 waits for eviction to be allowed
> 
> Consequently, swapoff can deadlock against itself.
> 
> Let's fix it by not pinning inodes whose eviction is disallowed in
> shmem_unused_huge_shrink(), effectively skipping them in this reclaim pass.
> Within shmem, shmem_unused_huge_shrink() is the only place where reclaim
> takes and drops a temporary reference to a shmem inode.
> 
> We could also avoid the deadlock by swapping in under NOFS scope in
> shmem_unuse().  However, allocating a lot of folios under NOFS does not
> sound like the right approach.
> 
> This has low urgency, as the race is hard to hit and swapoff is
> privileged.
> 
> Fixes: af53d3e9e040 ("mm: swapoff: shmem_unuse() stop eviction without igrab()")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

I was able to produce the condition where the inode was grabbed / 
eviction stopping - but i could not produce the actual deadlock.

regardless, the change looks reasonable and avoiding the grab seems
correct either way.

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

