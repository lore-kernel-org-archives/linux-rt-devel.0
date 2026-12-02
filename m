Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.186
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796233927;
	b=SDLveGF9W6ZIK0O4aFZUAJgM0gZoBnFwvIox3b7eVK+eVZaU6pooGIwk4OGJkQOUSXxl
	 PqoScIIGbGF8oYNnNcCTwBOxCrh/XZMB+hphIQDquliEAyF1OXi0QhCoa1fsfMRtolb1s
	 r0tTcd+VFVxvn43sv4QAmHbldK9RB9d6fLZj5euhk0jqBuMfnt6MwH6EEcup2drhYBGnp
	 K1rNt46ppJco6GCwjQZMU07+n03TqeEoXaj1qf/3FyVkO5Pi7q/f6jp0AT/vY5VVLxT1G
	 b4F4zXQ2NQjVO4Vrdv78AhipCjU0t15iz57+Cp1Sk6iJswsbe1R7JpcSx+bgkggr7uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796233927;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Td7bp/YVShqkDlCksouMUVs3CumNTW4gDbLByLqCgu0=;
	b=dMAGtyTTeH43CuMzD4+ah5/YtdL+AiYsem5mEgMLXFQ3lxCOmTEyx7rgX4YYrDTwDcIS
	 TnPZ/aBp0NfhX64OQP4537OL0rD4mjUehR2QGxtm5EHoZmq7/ucpAJ88u/pPKQfnf3J51
	 J3wchR05RYtbBhWlPCP6Xoy0XmHBxv32gmHt2fQK3GAXDr/Z0k00/aRzN8xfyrnL27uIU
	 MCngguys8WyL1lqP3lb9tQMaoftG86dWQc40nFe49Yv+FlyAhV1sBwe9F2QE9ixIaB2m6
	 Mt0Oj2PQ2LriYz3qXPlofvTzgPUuCOUP0Z0D4ZPWICS2HJL9xUsVHdieI6lUGPr32aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Tskh39Gn;
	arc=none smtp.remote-ip=91.218.175.186
Received: from mta0.migadu.com (out-186.mta0.migadu.com [91.218.175.186])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BE82606A32C
	for <linux-rt-devel@lists.linux.dev>; Wed,  2 Dec 2026 17:52:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BE82606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Tskh39Gn
X-Envelope-To: linux-rt-devel@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=9bR774K3TuSmtwEatgh6VG0xKSQEuu7JIU2gj+8Z/zI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796233925; v=1; x=1796838725;
 b=Tskh39Gnjw5i6Q/TnMBTusSKMMeF6vFTsiGIyQU+MuP60lFZjkb8iJr8JgR0lqIyputDpI2v
 bdbvperu0Sxr9AZI23f/cVW528BwnFjpUUkoJIz7XQ6UWCkkxVJjNNQAP28kMyWUQw+We51ZFid
 B+NkWU6oBnfJzn4K9Rr7zl1I=
X-Envelope-To: linux-rt-devel@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 136306b4099eff60;
	Wed, 02 Dec 2026 17:52:04 +0000
X-Mizu-Trace-ID: 136306b4099eff60
X-Migadu-Flow: FLOW_OUT
Message-ID: <97c770b3-877f-47e5-b094-451d10a3c718@linux.dev>
Date: Wed, 2 Dec 2026 17:52:04 +0000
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
Subject: Re: [PATCH 4/4] mm/fadvise: drop folios under writeback on
 POSIX_FADV_DONTNEED
To: Christoph Hellwig <hch@lst.de>
Cc: Andrew Morton <akpm@linux-foundation.org>, willy@infradead.org,
 jack@suse.cz, david@kernel.org, axboe@kernel.dk, hannes@cmpxchg.org,
 jlayton@kernel.org, brauner@kernel.org, tz2294@columbia.edu,
 ritesh.list@gmail.com, chentaotao@didiglobal.com, ziy@nvidia.com,
 bigeasy@linutronix.de, liam@infradead.org, vbabka@kernel.org,
 rppt@kernel.org, mhocko@suse.com, apopple@nvidia.com, byungchul@sk.com,
 gourry@gourry.net, joshua.hahnjy@gmail.com, matthew.brost@intel.com,
 ying.huang@linux.alibaba.com, clrkwllms@kernel.org, rostedt@goodmis.org,
 linux-mm@kvack.org, linux-fsdevel@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, kas@kernel.org, riel@surriel.com,
 shakeel.butt@linux.dev, kernel-team@meta.com
References: <20261202142513.2951661-1-usama.arif@linux.dev>
 <20261202142513.2951661-5-usama.arif@linux.dev>
 <20261202162609.GC4653@lst.de>
Content-Language: en-US
From: Usama Arif <usama.arif@linux.dev>
In-Reply-To: <20261202162609.GC4653@lst.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 02/12/2026 08:26, Christoph Hellwig wrote:
> On Wed, Dec 02, 2026 at 06:24:39AM -0800, Usama Arif wrote:
>> POSIX_FADV_DONTNEED starts writeback on dirty folios but skips folios
>> under writeback when invalidating. With large folios one writeback bio
>> can hold hundreds of megabytes, none of which leaves writeback until all
>> of it completes, so on XFS DONTNEED right after writing a new 256 MiB
> 
> s/XFS/fadvise/ ?

XFS is the filesystem where we see this. "on XFS DONTNEED" reads
badly. I've changed it to "DONTNEED right after writing a new 256 MiB
file on XFS left all of it cached" if there is a v2.

Thanks for the review!
