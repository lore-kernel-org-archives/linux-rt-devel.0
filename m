Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584240;
	b=U17CdkMCdDRJB703wsvMI1APJjQIEViXPaO8aHxV4am5yGaCUuufw49//pHfQbtdsURv
	 2uZRwa5Zwsv5yubYt5RNslZDHYTTOVmnuQTT9J3XTIUBz8Am/o+w1nJdxB0zshog+i5Bz
	 8Bnzmv2OsAKp3q3kpa62GRaztAg8asTpC7si2vdfU5O7sWtkcCNLoyPaf0KqPUDGCKiE9
	 iwRbc7FulR+bQgvDDeXoc/xU8DMAxPzx91isFmGQXElaK2+OkgIkid1gjto13Nx4P79C8
	 qYt9la7N8vSe3++Kq8rv0ahW286d4tOI9s41G6GZDX/pQoXxf9a919Ft90hPqa/MQaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584240;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=t1qim3p2zg0CEOA5NmjlTRiOyW6VUfAV1uF81KN70gY=;
	b=z0UfzT1fTOTxRJidKwe7cgVaoWKZEcE1Z1wununQ3ylO190zzz0ob5R5yxq6yRHHwczC
	 0oKm0XBA9NyWv2OOhJeorWKU4z0sBU0KWpp0c3v1l/m49fC55AkogZ5cnmMlLvVLvfRyT
	 Mb8eDx9twFKpyOE2wtJVFSf5AIySoKuTbWK/ihaLu/d+Ykbt3UM2He6FvbpWTU8SlK+TN
	 u8XV99ZMQRIOSFPw/x+p9sU4ZDwz0f+KBj5+N+hrjZIMfHBu7HyEw7iB2LbeXfXAmJOjW
	 FBAJfFN88bIBudFCWmOsVBToZ/UdlcI9zYoOTMtMtVEqelxp94W0ojYPbW5rA2V/7OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oZkEc7Ku;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40600606A331;
	Fri, 18 Dec 2026 08:57:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oZkEc7Ku
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99AD81F000D9;
	Fri, 18 Dec 2026 08:57:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797584239;
	bh=t1qim3p2zg0CEOA5NmjlTRiOyW6VUfAV1uF81KN70gY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=oZkEc7KuWC5CocVj7apJB068LzFw7wFRxtBJMYoLzNhuQnigs1ps2XN9x7ebibEYI
	 0BgC2vu11uUESZB9Fogkf8auUCrkUOsE4CDjk01YUkkfQne/SQ1MLpGVudURYRAJj6
	 v6zATxihTpU2yC21/W5dfUziF8Gl4GkMpyFZvMWsoJkYSkCjIUuP7UlYwSj4BfnNdJ
	 2mpj6nsMCcBjwoeOIXoxFZX5cvLyOY5LeDkJ7inDWLrPHK4Rg5k+prfcEwLaVucsbH
	 stzfGKhicpTxvhFe1uWP08KsvVq1HabvGv0SteJqqc5BZep2+/vlD3SFXQETfIlWpe
	 7/0PKnkT1YrVA==
Message-ID: <11e83692-3742-4285-92a9-9d53238a5ce8@kernel.org>
Date: Fri, 18 Dec 2026 09:57:07 +0100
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
To: Wandun Chen <chenwandun1@gmail.com>
Cc: vbabka@kernel.org, rostedt@goodmis.org, hannes@cmpxchg.org,
 akpm@linux-foundation.org, ljs@kernel.org, bigeasy@linutronix.de,
 clrkwllms@kernel.org, hughd@google.com, Alexander.Krabler@kuka.com,
 liam@infradead.org, rppt@kernel.org, mhocko@suse.com, mingo@redhat.com,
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
 <54060580-ec54-41e9-a89e-5c63afdc5fd4@kernel.org>
 <aySOW6bAP9rbm1X_@PC-Lenovo>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <aySOW6bAP9rbm1X_@PC-Lenovo>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/18/26 03:13, Wandun Chen wrote:
> On Thu, Dec 17, 2026 at 03:32:04PM +0100, David Hildenbrand (Arm) wrote:
>> On 12/16/26 05:17, Wandun Chen wrote:
>>> From: Wandun Chen <chenwandun@lixiang.com>
>>>
>>> Real-time applications mlock memory to avoid page faults. If compaction
>>> installs a migration entry in a locked VMA, a task accessing the page
>>> can still fault and wait for migration without priority inheritance.
>>> Alexander Krabler reported stalls of up to 1.1 ms during compaction on
>>> PREEMPT_RT [1].
>>>
>>> Even with compact_unevictable_allowed=0 (the default on PREEMPT_RT),
>>> compaction can still install migration entries in locked VMAs and
>>> cause latency spikes on RT kernels. This can happen in the following
>>> cases.
>>>
>>> 1. The mlock LRU batch sets PG_unevictable after PG_mlocked. Isolation,                                                                                                                  
>>>    which checks only PG_unevictable, can select a folio in that window. 
>>> 2. Even if compaction also checks PG_mlocked at isolation time, mlock can
>>>    still set it after the folio has been isolated.
>>> 3. A partial munlock() can clear PG_mlocked on a large folio while some
>>>    pages remain mapped in a locked VMA.
>>>
>>> The series is organized as follows:
>>> Patch 1: adds a per-task context so the migration code can detect
>>>          when the current task is running compaction.
>>>
>>> Patch 2: makes compaction skip mlocked folios and check for locked
>>>          VMAs under the page table lock before installing migration
>>> 	 entries.
>>>
>>> Patch 3: makes the mlock walk wait for migration entries it encounters
>>>          when compact_unevictable_allowed is 0.
>>
>> Why is this so complicated? For try_to_unmap() we already have we already have
>> TTU_IGNORE_MLOCK to decide whether to refuse unmapping in mlocked VMAs (and to
>> restore a missed mlock while at it).
> 
> Thanks for the review, and happy holidays, David :)
> 
> If I understand you correctly, this is basically what I did in v2 [1].
> 
> I passed the migration reason to migrate_folio_unmap() to check
> whether the migration was initiated by compaction. If so, and
> compact_unevictable_allowed was set to 0, I passed TTU_RESPECT_MLOCK
> to try_to_migrate() to prevent installing migration entries in
> mlocked VMAs.
> 
> However, after some further analysis, I realized that this approach
> didn't cover the split path in migrate_pages_batch().
> 
> migrate_pages_batch() may call try_split_folio() to split a large
> folio. For a mapped anonymous folio, the split path also calls
> try_to_migrate() via unmap_folio(). At this point, we can still
> check whether the VMA is mlocked in try_to_migrate_one(), but we
> have no way to tell whether the split was initiated by compaction
> based on the existing arguments.
> 
> I was reluctant to pass the migration reason all the way down
> through the generic folio splitting APIs, as this would couple
> them to migration-specific details. That's why I introduced a
> per-task compaction context in patch 1 of this series (the
> approach I took in v3 may not be ideal either).

Then we should look into a way on how to do this cleanly I think. It should be a
migrate reason.

Maybe we can derive that from the context somehow, or forward it in a different way.

But IMHO handling it like try_to_unmap() is the clean approach.

-- 
Cheers,

David
