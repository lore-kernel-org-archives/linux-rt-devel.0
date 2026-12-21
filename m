Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797816981;
	b=m93YDhThi2GBTkjyvfEC7up8Ps9jGT3S7WPOvmNzqHAc3fZqMcOOb6JBHR8HtBsobl6v
	 HWolyH4O2UHTcaHa+XqyQFfxQmTIGtuN94VC4vYBuX0DrSUF2QLdc17vWJeuZ/a0XGzxY
	 IVdzKAPCkIl3xTSyggShZ7xtOVjeC5kKUwFWm4jHa26IrohckgM4XV3WRDIOTnZetBRy9
	 SM/ssUwtkIZrrSaz9lZx6g7qGNgr180k1J27dWLu7oG73jW26JPvAYE4XdO0tz+/y5Y5v
	 Zg/d/BIRot8AoKb6nP3zeN/upL4G6pJCeTwlGKT+M55JB9iA2/5LwvIpzMBnLXwRO3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797816981;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=CdT1VEmeGPvVJsKs3ndzmD+4of3Cok32r43D6WbVhJE=;
	b=PIMDEglHyCSNU2o8LzBK7ihMBoQ2JQf+jOp4MIWkOVeXhn+P1K412PpDJeNxoQl4jXPH
	 DPg+swUx4SYfQ6SPnBN4Rf6p13ES2FozsgL3vWhqHElXu1pytR/x8EAlmWRMMOzapEyNo
	 Yc2yzuA8X/ZPh2IrtqGMnlrKEFKkZYH0nmXOGzX8wxTjG/w7WrihWiHs0yYnmVKO7lTUo
	 kweBWMRndEww6Tr27HfBYn/oluUcKtP18qTBNfI/9Jo4N6xmR7S+Y34fKflAdVaZnpurv
	 wpU+5zgyP1IJEqXyFM1MnNfCDKTjufCD2xKuezq2bawu89/POCh+YrxDEg41lyMWgig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LNr8g3eX;
	arc=none smtp.remote-ip=74.125.227.130
Received: from mail-pj2-f2.google.com (mail-pj2-f2.google.com [74.125.227.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C643B606A31A
	for <linux-rt-devel@lists.linux.dev>; Mon, 21 Dec 2026 01:36:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C643B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LNr8g3eX
Received: by mail-pj2-f2.google.com with SMTP id d9443c01a7336-2f56504183eso3082975ad.1
        for <linux-rt-devel@lists.linux.dev>; Sun, 20 Dec 2026 17:36:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797816980; x=1798421780; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CdT1VEmeGPvVJsKs3ndzmD+4of3Cok32r43D6WbVhJE=;
        b=LNr8g3eXh3RpBHn6WoCUKW8VSM3AZVd7b/pV59C70bf9OtFMCJUVz567SFA7GqvQDZ
         51zDGmGXQ10LJhvgppPqvn0gLvRy1zFKttIo4l+C26IyBEle7jk9xkfnV1Zv28IBQS1i
         3AoKlgxcy0Nhve+0D5S1DqUu61Spw7jkQVWBorVmCQe1aksmN/Bt3nK5f87ZRF1+X2QK
         n2NbRjDj9OhNLdvbrFJblvivSIT/stD7AdbBPmlsIW+FGAo+hE5wRSg6XzlMJMEAeSKr
         45388O9zFO7mxp+IzB2lQpxm7YUgUqSOIC7udUCTo1uL+zqk3ZcvuMeNshnH1nZsz2AQ
         v8aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797816980; x=1798421780;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CdT1VEmeGPvVJsKs3ndzmD+4of3Cok32r43D6WbVhJE=;
        b=ZgtQeG4JWG8a4YSbwlQemjdytvCg+vu7kViUBIGpO3SmB9TGzwD7ErePgfst/s2Im9
         vipyZ5bmYxpXg0NT1avL9S7CEBr4fNCFoeSFOVEeJGTgc0qZKoGsEG8pgD/lzWYKUcu4
         qT/xFnoDGDyVGWZJZKdjMh4076QVohTKtBepMBVe2J35Rlc1J8Iz+9cTNFWoRRWBf0Uq
         iWf9BO3gRbL2IDBqJSnGc9SnIEVWXVB1rciQbMiVcBL4Sv+uwU9CdT6QBdbq87lhfGJg
         L3HjlV6tG4SOsabuLe3Ts8EN8tacQLAPVmu234/lZtCHnbnq5E3tl+uNYyvByfry2lAS
         Rw0w==
X-Forwarded-Encrypted: i=1; AL+hErH114NJt3VM8SvdFThy+XENMc9aaknubO2y/AuK+4FbY6k4O3JApubdiWANi0fZ3DkkGFy9ISQKkUQDeRRkVw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHcuEsHUqAPSjvB6X9/4pmQvHJKm6wsEhA678Fqd5UmQg+a1Ffr
	jEApe7tVPH+gWCwEMrDbUON4WQR/yUqHH72X+GeNJK68o6ejbXlHraRY
X-Gm-Gg: AZFdTZelsDQKwLD+jYkoYdoeb4ouxaTbm15e5arsvKL2vGFAF2i2xbgepSBA25GePIB
	G/l7XPZNcQhbAdPfHQfx+63qUSE4jge80MthWLLVe2PFDKidQszPZC0IWBNePaMUzSBbB5EV4az
	lamjFfes72tqeBhs2hyNNeXqGDhje1uu1TCn+DknlaQZZn27Qe+CfuINOc1Vvi4kg5IXeLEHSOW
	/SvmnH7ATAoocglZuPU0HiE3OZ31NCAYfYg1CgwqBCwVDRuu3h0/25Wf6CWn32nU3VTHpvQCqFP
	2VBtFuog69SrBfNf5WPrjEzPGTrrPjmriOAawAEXG5B7LC1NlNbQpJi1X39jKKOZhTXV3/0TXcw
	8jBCoa5ISfuTOpW+44W9fM6WWFrBnt5DwqF5wIvspBfQeONioqMt55YtN95ZDleSngECOPDA1Sg
	tY4VokMZXQpziQIqXqzOpLkn8CsoF+O8HajF1W5HiI7lmUhnQ3Nde0g469KC4ryQOLQ7VmRclij
	x+4fZhESOJkgGru+hziaBJ2Cw4OhHfQzJ3f1zuFNh62uaUOgTI/NwSPVqcSwX49t2ydnbOKRsW4
	/oFhC3ajVw8PnawLcywytErmPAXUdMlhCjMcXIvBAZe3HKVMCg==
X-Received: by 2002:a17:902:f548:b0:2f7:41c2:9dd9 with SMTP id d9443c01a7336-2f741c2a08cmr4760375ad.6.1797816979943;
        Sun, 20 Dec 2026 17:36:19 -0800 (PST)
Received: from PC-Lenovo ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a19dc6bsm32702055ad.10.2026.12.20.17.36.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 17:36:18 -0800 (PST)
Date: Mon, 21 Dec 2026 09:36:01 +0800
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
Message-ID: <ayh_-CoSEzNRYvkN@PC-Lenovo>
References: <20261216041725.3378564-1-chenwandun1@gmail.com>
 <54060580-ec54-41e9-a89e-5c63afdc5fd4@kernel.org>
 <aySOW6bAP9rbm1X_@PC-Lenovo>
 <11e83692-3742-4285-92a9-9d53238a5ce8@kernel.org>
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
In-Reply-To: <11e83692-3742-4285-92a9-9d53238a5ce8@kernel.org>

On Fri, Dec 18, 2026 at 09:57:07AM +0100, David Hildenbrand (Arm) wrote:
> On 12/18/26 03:13, Wandun Chen wrote:
> > On Thu, Dec 17, 2026 at 03:32:04PM +0100, David Hildenbrand (Arm) wrote:
> >> On 12/16/26 05:17, Wandun Chen wrote:
> >>> From: Wandun Chen <chenwandun@lixiang.com>
> >>>
> >>> Real-time applications mlock memory to avoid page faults. If compaction
> >>> installs a migration entry in a locked VMA, a task accessing the page
> >>> can still fault and wait for migration without priority inheritance.
> >>> Alexander Krabler reported stalls of up to 1.1 ms during compaction on
> >>> PREEMPT_RT [1].
> >>>
> >>> Even with compact_unevictable_allowed=0 (the default on PREEMPT_RT),
> >>> compaction can still install migration entries in locked VMAs and
> >>> cause latency spikes on RT kernels. This can happen in the following
> >>> cases.
> >>>
> >>> 1. The mlock LRU batch sets PG_unevictable after PG_mlocked. Isolation,                                                                                                                  
> >>>    which checks only PG_unevictable, can select a folio in that window. 
> >>> 2. Even if compaction also checks PG_mlocked at isolation time, mlock can
> >>>    still set it after the folio has been isolated.
> >>> 3. A partial munlock() can clear PG_mlocked on a large folio while some
> >>>    pages remain mapped in a locked VMA.
> >>>
> >>> The series is organized as follows:
> >>> Patch 1: adds a per-task context so the migration code can detect
> >>>          when the current task is running compaction.
> >>>
> >>> Patch 2: makes compaction skip mlocked folios and check for locked
> >>>          VMAs under the page table lock before installing migration
> >>> 	 entries.
> >>>
> >>> Patch 3: makes the mlock walk wait for migration entries it encounters
> >>>          when compact_unevictable_allowed is 0.
> >>
> >> Why is this so complicated? For try_to_unmap() we already have we already have
> >> TTU_IGNORE_MLOCK to decide whether to refuse unmapping in mlocked VMAs (and to
> >> restore a missed mlock while at it).
> > 
> > Thanks for the review, and happy holidays, David :)
> > 
> > If I understand you correctly, this is basically what I did in v2 [1].
> > 
> > I passed the migration reason to migrate_folio_unmap() to check
> > whether the migration was initiated by compaction. If so, and
> > compact_unevictable_allowed was set to 0, I passed TTU_RESPECT_MLOCK
> > to try_to_migrate() to prevent installing migration entries in
> > mlocked VMAs.
> > 
> > However, after some further analysis, I realized that this approach
> > didn't cover the split path in migrate_pages_batch().
> > 
> > migrate_pages_batch() may call try_split_folio() to split a large
> > folio. For a mapped anonymous folio, the split path also calls
> > try_to_migrate() via unmap_folio(). At this point, we can still
> > check whether the VMA is mlocked in try_to_migrate_one(), but we
> > have no way to tell whether the split was initiated by compaction
> > based on the existing arguments.
> > 
> > I was reluctant to pass the migration reason all the way down
> > through the generic folio splitting APIs, as this would couple
> > them to migration-specific details. That's why I introduced a
> > per-task compaction context in patch 1 of this series (the
> > approach I took in v3 may not be ideal either).
> 
> Then we should look into a way on how to do this cleanly I think. It should be a
> migrate reason.
> 
> Maybe we can derive that from the context somehow, or forward it in a different way.
> 
> But IMHO handling it like try_to_unmap() is the clean approach.

I agree. It would be cleaner if try_to_unmap() and try_to_migrate() could
share some of the mlock handling logic. Thanks for pointing it out.

As for the implementation, I don't have a concrete proposal yet for how
to make the migration reason available in the split path. I'll look into
it further and follow up here to discuss the details.

Sorry to bother you again just before the holidays, David.
Merry Christmas and enjoy your break!

Best regards,
Wandun
> 
> -- 
> Cheers,
> 
> David
