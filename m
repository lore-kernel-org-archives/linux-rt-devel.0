Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797560024;
	b=oc+tF+GbUR76Nly1OTtEdTquVOkbqNlWNk6FI8iowLzEjcgASY4dJwnYIk8mJIACJTJq
	 WA7C7aPE7X1eOdqtn63zOKRpfpW5vimQLhzyG96Pg9gqJkr64NrY23m9PNbvW0glcoTYH
	 n1BfogYl/L3NRu19XrVV7HEFH5Ya0+xucR39s6I+DuTwKIcnO5cKEldkMQ51pAtZ3RoX2
	 Gj2fDs+SZa/bi02B8Gs41ShP8uQHLEitrjLHzo4H4dGpU+eHTV4mqJjrXtSiPdO6QJsHV
	 BqeAxCK/Xw8OvvGDYYrA4AHKSvihEmhjIlClE4c+5xvZ81Gk+adqqCEC8NF6MMIrGjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797560024;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=2vjoIZuwnNxGIWFhleFhJiwpwUj1eIdbOhahhG25EPQ=;
	b=rRYVaSmCsV4zMrHjoP0dlWMw6HHknfEsoQ+UrX5rcqdjSrIBloBybfEFfKolGM902noC
	 cr8VwUp6lIVtKoIoGk+QhkyAuM5KvSEnJOPUXhLFC9SERrDeUysl2jamCXcLVoy83dPev
	 cQLN5qx5MjFE/nN7z4k/jI43+fbEUd04bhdythj1g+H6C6yYN4rCQAn6RHKCr4GXhX1E1
	 oSzfIk37Tcx/JH/WiCdhhHHPmXKGIkCl7joJi813K1eAVrbwvMmEEIY8bSPCsP+gwqXwm
	 PBUPRkYboIzA/1BG6jBz3dzeGu9jDb+r+GMQlSFwEb5EUqh9l4N0tc0veuxmA8PQZxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PyDfwUbr;
	arc=none smtp.remote-ip=74.125.227.129
Received: from mail-pj2-f1.google.com (mail-pj2-f1.google.com [74.125.227.129])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5634D606A31D
	for <linux-rt-devel@lists.linux.dev>; Fri, 18 Dec 2026 02:13:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5634D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PyDfwUbr
Received: by mail-pj2-f1.google.com with SMTP id 98e67ed59e1d1-3b863a0a63cso830728a91.1
        for <linux-rt-devel@lists.linux.dev>; Thu, 17 Dec 2026 18:13:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797560024; x=1798164824; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2vjoIZuwnNxGIWFhleFhJiwpwUj1eIdbOhahhG25EPQ=;
        b=PyDfwUbrSUyo93CH5jG8DHfGjT0qwLVStwQ1bIFmozONdCSLGQWyzl/G7rmEp8p1gB
         9IkTgqMIZMscLo6VNa9cN/kwSbRtpC1OZKVEHo6pvUKcbOv2WXz39vL6wXgFqQlskiw2
         VC3ii87jSmVQFPLC3Ms9lXaKsifaYSRgnJzYuKiFmAP408ggVyVIB9JIJu5pKlSKRVD/
         MCahowWIFTQlofFmPOeB2smT7PwOwdGr8hHvqccoh7WoBkFdbl45xOCj18j+qzDtP+X6
         G1ViotOSAcDdbrcKBWROyKlbPeg6kehh1IlfThlwfkdA8/OgmceDvLpMP4pCZIczmAC0
         g9ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797560024; x=1798164824;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2vjoIZuwnNxGIWFhleFhJiwpwUj1eIdbOhahhG25EPQ=;
        b=UEXSa2Br2UXpTrG7EZ6BHyq/nZIHJSz7cJKsdQDrzBhgYIHPaqHZtAdcYw1YpH5CpC
         6PluPnVtNruI2ZiuSdAfhRJSxSOTvzUZqh2qhEfb+QHmW12x8hHkd2JeojVGQm2G3da+
         ruabODd5+h5rptFobZW1bGyoBlEC4ceCjO9Sxe98zDAMwie75dliWJ3oNDD1/eAKdfKU
         vo664C7KIeKZFAb6kVGDwAFvDuKvNjoXxDhrJsYhdlK4BncqkidxlPukemB7WvrMcoW6
         mO8bJAoFZoRkqCnabtqdBg8zcqjY4wU3zBSa8MkutuBQKMVF12DJyWaLqrAMDaUzx2rB
         nfow==
X-Forwarded-Encrypted: i=1; AL+hErEoLN7UF5PsABznkvgqnivXVt8LzyGRhWRZC5fPGhtBO5Q/vIN4EJqrhnyG5Qly3c+X0bJi8jhAe8vPmysdCw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFWT0dbY3a49ljC9PdnBwnUBwXDirY+yTsFlMVRMeTm6Eq0ptYY
	SbnBK7rjTdZbpCSm0/dn80GT9/JWT9A8ye/KrxXtF8N9/RhHpSwbjkjC
X-Gm-Gg: AZFdTZf9P2o9kmcuU8IYgefkuOaEbNX5BArUdqaY5od/cFvX0QOkPvXUQPsZq/elFSY
	MpsrfEpSX5IMy68XLv8b0XoI7mGQIWP+eRU05vfDmqV6ESopK2+oRimpitvcGsOQlAbB/V3n/pL
	Ac8NAZXoZ8ZAEXiiut0FZWMAptnPW0cPZxqMRvNNtT//GrHPW1uxM7cBs/iknBY/C1N+xXjBfQh
	0tgvaEdmE4Gf/6IrcH2X8re2kqPfP1W0EuTSAEQarAnNypYkd2eiKTvovV7k6HUd5rQlThTcDp+
	d1ZdaU+52x2TZDkBnedi2U2EAXbStCVPXR+MSIFee+c9T3TdNm7pdFeFOk7ddXjWpDOryj3RlXN
	usvThJ4qKBrcvRGM3IDbe2141EgeTXamU/2uiwM2pM7AceZyhbZcKo+UJ1yezh5909lRvjukwh9
	HYR3wO+SD3LEj6wI+5neoq9b1ifm4sdOFWnsJ9Xk25eTrGxgB1WnGTfcgBCPjfMuirp+K4YJJ1a
	z2TplUAm52ZrPDvzZgBwKZuejtpmRJ10Cva38dTiGhpNtXtQwGX7Nlij3zAat2xUXjGnqUNcFyB
	QSLP6P67rGk+EX3e31fqPL39JNG4RSoQzh62I4sLSOci1NwQFok=
X-Received: by 2002:a17:90b:4d08:b0:3a8:c0cd:57fb with SMTP id 98e67ed59e1d1-3b970257538mr2933352a91.42.1797560023580;
        Thu, 17 Dec 2026 18:13:43 -0800 (PST)
Received: from PC-Lenovo ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b93531d3d9sm18392871a91.17.2026.12.17.18.13.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 18:13:41 -0800 (PST)
Date: Fri, 18 Dec 2026 10:13:25 +0800
From: Wandun Chen <chenwandun1@gmail.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: vbabka@kernel.org, rostedt@goodmis.org, hannes@cmpxchg.org, 
	akpm@linux-foundation.org, ljs@kernel.org, bigeasy@linutronix.de, clrkwllms@kernel.org, 
	hughd@google.com, Alexander.Krabler@kuka.com, liam@infradead.org, rppt@kernel.org, 
	mhocko@suse.com, mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com, 
	vincent.guittot@linaro.org, dietmar.eggemann@arm.com, bsegall@google.com, mgorman@suse.de, 
	vschneid@redhat.com, kprateek.nayak@amd.com, surenb@google.com, 
	brendan.jackman@linux.dev, ziy@nvidia.com, matthew.brost@intel.com, joshua.hahnjy@gmail.com, 
	byungchul@sk.com, gourry@gourry.net, apopple@nvidia.com, shakeel.butt@linux.dev, 
	pfalcato@suse.de, jannh@google.com, riel@surriel.com, harry@kernel.org, 
	lance.yang@linux.dev, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH v3 0/3] mm: avoid migration stalls when accessing mlocked
 memory
Message-ID: <aySOW6bAP9rbm1X_@PC-Lenovo>
References: <20261216041725.3378564-1-chenwandun1@gmail.com>
 <54060580-ec54-41e9-a89e-5c63afdc5fd4@kernel.org>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <54060580-ec54-41e9-a89e-5c63afdc5fd4@kernel.org>

On Thu, Dec 17, 2026 at 03:32:04PM +0100, David Hildenbrand (Arm) wrote:
> On 12/16/26 05:17, Wandun Chen wrote:
> > From: Wandun Chen <chenwandun@lixiang.com>
> > 
> > Real-time applications mlock memory to avoid page faults. If compaction
> > installs a migration entry in a locked VMA, a task accessing the page
> > can still fault and wait for migration without priority inheritance.
> > Alexander Krabler reported stalls of up to 1.1 ms during compaction on
> > PREEMPT_RT [1].
> > 
> > Even with compact_unevictable_allowed=0 (the default on PREEMPT_RT),
> > compaction can still install migration entries in locked VMAs and
> > cause latency spikes on RT kernels. This can happen in the following
> > cases.
> > 
> > 1. The mlock LRU batch sets PG_unevictable after PG_mlocked. Isolation,                                                                                                                  
> >    which checks only PG_unevictable, can select a folio in that window. 
> > 2. Even if compaction also checks PG_mlocked at isolation time, mlock can
> >    still set it after the folio has been isolated.
> > 3. A partial munlock() can clear PG_mlocked on a large folio while some
> >    pages remain mapped in a locked VMA.
> > 
> > The series is organized as follows:
> > Patch 1: adds a per-task context so the migration code can detect
> >          when the current task is running compaction.
> > 
> > Patch 2: makes compaction skip mlocked folios and check for locked
> >          VMAs under the page table lock before installing migration
> > 	 entries.
> > 
> > Patch 3: makes the mlock walk wait for migration entries it encounters
> >          when compact_unevictable_allowed is 0.
> 
> Why is this so complicated? For try_to_unmap() we already have we already have
> TTU_IGNORE_MLOCK to decide whether to refuse unmapping in mlocked VMAs (and to
> restore a missed mlock while at it).

Thanks for the review, and happy holidays, David :)

If I understand you correctly, this is basically what I did in v2 [1].

I passed the migration reason to migrate_folio_unmap() to check
whether the migration was initiated by compaction. If so, and
compact_unevictable_allowed was set to 0, I passed TTU_RESPECT_MLOCK
to try_to_migrate() to prevent installing migration entries in
mlocked VMAs.

However, after some further analysis, I realized that this approach
didn't cover the split path in migrate_pages_batch().

migrate_pages_batch() may call try_split_folio() to split a large
folio. For a mapped anonymous folio, the split path also calls
try_to_migrate() via unmap_folio(). At this point, we can still
check whether the VMA is mlocked in try_to_migrate_one(), but we
have no way to tell whether the split was initiated by compaction
based on the existing arguments.

I was reluctant to pass the migration reason all the way down
through the generic folio splitting APIs, as this would couple
them to migration-specific details. That's why I introduced a
per-task compaction context in patch 1 of this series (the
approach I took in v3 may not be ideal either).

[1] https://lore.kernel.org/lkml/20260707125925.3725177-2-chenwandun1@gmail.com/

Thanks,
Wandun

> 
> Can't we just mirror that for try_to_migrate(), and fail to unmap / install
> migration entry when walking the VMAs+page tables?
> 
> -- 
> Cheers,
> 
> David
