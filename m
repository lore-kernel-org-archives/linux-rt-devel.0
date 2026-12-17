Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517937;
	b=ph0rVeI5uA5HyHxRo54OSQcxY8YId9/OkKKq5Q7imV9ehbRS2ApmrKYINfEz6jdUm7ja
	 4AN5yjG4dPtJkzQMaGf+1WN5IjV1toij2qTPxrBKVjbBihq9/6vyTU5xlbVb99zBdn/f9
	 QMk0tsqcPXjdQ9CKPk7yF/5ldtUDfhZtsXOfmsHlW/zgtGIW9vvlUsRLyM7jZq2IjU5V0
	 ZzhXn+/h2Lsz7ZS+GH4E/RtwRyVtuJzy1NayWQv9Ue1GjQajBAChChbmXOeOrAvK6KhPx
	 cMzP1CpKpmTRBgqDB40c5IVmqbgSdPrqzEejZ3i4SJkA77+rmBWyVq7qXTIjU7+Eccg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517937;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=oZa6vg1hSfFhrgS15Hrz0lA9FHDukGbRnJP8KA4a8nc=;
	b=xPofSqRHCIm+nEFMHgtsQgA6OLLtgqih8/bTBDdxymmnrh7VkYLB34Qd99SsTniHY9Sw
	 o2sVUlVf4LaZ+eBJu2Fx2cqA8HfkpRx+EKQwNr0IkpFv6Avo7jQM/tVRHsKg1ow+/mC0d
	 6VY16M9znfKDN7Oc3yrwe+aj/Y6OaRq1pxknBqL/dhorGnlcKtUBWo/+XQFKidHhILPzM
	 WNXs+Jz3nSq65dpxAbhkJ82cPvXmpcWEfU7Flum+VIlEQAuzRK3xKijpOKdKMGDcVnJF2
	 8LfezLwEc5rhRKKWHtM+PkCa//fpLpe/635P+GJNlofqMO4vfJ0IBuJIfVZ2Y2fCBbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hu5PE038;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE4F6606A31D;
	Thu, 17 Dec 2026 14:32:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hu5PE038
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29E2F1F00936;
	Thu, 17 Dec 2026 14:32:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797517937;
	bh=oZa6vg1hSfFhrgS15Hrz0lA9FHDukGbRnJP8KA4a8nc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=hu5PE038+nWTo3kIOTwyn7Mzpq5hQ/Rh/8qD5YmSGSlhwVCoPwnYeh42ttXXENL60
	 VS9DrJPJ2piNAXJrBxG2f5Z+nR3V4LZfOTW7kjrKXgW6XX71/qBhNYFzceMAFmqklE
	 BFs1OF5VpudeKsndxigSqonm/WA9BZPuuArBkOWIAYpB1ZjZ6nV1iIIuJF+YbksC6S
	 lycb2oov9JklRAVZJ9u5hf6S906LpaG+NYfUf2zy8jMimgKJFtj4Rdpo8op3FcYIWJ
	 RlYZumOBrakwhOCl96MZKHj6OAZ2xBD+JEOghCjfhNpSXhNkebSWspw/cDIsPridq9
	 dJGP/Iao7wFGw==
Message-ID: <54060580-ec54-41e9-a89e-5c63afdc5fd4@kernel.org>
Date: Thu, 17 Dec 2026 15:32:04 +0100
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
Subject: Re: [PATCH v3 0/3] mm: avoid migration stalls when accessing mlocked
 memory
To: Wandun Chen <chenwandun1@gmail.com>, vbabka@kernel.org,
 rostedt@goodmis.org, hannes@cmpxchg.org, akpm@linux-foundation.org,
 ljs@kernel.org, bigeasy@linutronix.de, clrkwllms@kernel.org,
 hughd@google.com, Alexander.Krabler@kuka.com
Cc: liam@infradead.org, rppt@kernel.org, mhocko@suse.com, mingo@redhat.com,
 peterz@infradead.org, juri.lelli@redhat.com, vincent.guittot@linaro.org,
 dietmar.eggemann@arm.com, bsegall@google.com, mgorman@suse.de,
 vschneid@redhat.com, kprateek.nayak@amd.com, surenb@google.com,
 brendan.jackman@linux.dev, ziy@nvidia.com, matthew.brost@intel.com,
 joshua.hahnjy@gmail.com, byungchul@sk.com, gourry@gourry.net,
 apopple@nvidia.com, shakeel.butt@linux.dev, pfalcato@suse.de,
 jannh@google.com, riel@surriel.com, harry@kernel.org, lance.yang@linux.dev,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 linux-rt-devel@lists.linux.dev
References: <20261216041725.3378564-1-chenwandun1@gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261216041725.3378564-1-chenwandun1@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/16/26 05:17, Wandun Chen wrote:
> From: Wandun Chen <chenwandun@lixiang.com>
> 
> Real-time applications mlock memory to avoid page faults. If compaction
> installs a migration entry in a locked VMA, a task accessing the page
> can still fault and wait for migration without priority inheritance.
> Alexander Krabler reported stalls of up to 1.1 ms during compaction on
> PREEMPT_RT [1].
> 
> Even with compact_unevictable_allowed=0 (the default on PREEMPT_RT),
> compaction can still install migration entries in locked VMAs and
> cause latency spikes on RT kernels. This can happen in the following
> cases.
> 
> 1. The mlock LRU batch sets PG_unevictable after PG_mlocked. Isolation,                                                                                                                  
>    which checks only PG_unevictable, can select a folio in that window. 
> 2. Even if compaction also checks PG_mlocked at isolation time, mlock can
>    still set it after the folio has been isolated.
> 3. A partial munlock() can clear PG_mlocked on a large folio while some
>    pages remain mapped in a locked VMA.
> 
> The series is organized as follows:
> Patch 1: adds a per-task context so the migration code can detect
>          when the current task is running compaction.
> 
> Patch 2: makes compaction skip mlocked folios and check for locked
>          VMAs under the page table lock before installing migration
> 	 entries.
> 
> Patch 3: makes the mlock walk wait for migration entries it encounters
>          when compact_unevictable_allowed is 0.

Why is this so complicated? For try_to_unmap() we already have we already have
TTU_IGNORE_MLOCK to decide whether to refuse unmapping in mlocked VMAs (and to
restore a missed mlock while at it).

Can't we just mirror that for try_to_migrate(), and fail to unmap / install
migration entry when walking the VMAs+page tables?

-- 
Cheers,

David
