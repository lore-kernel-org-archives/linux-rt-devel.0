Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796874555;
	b=syaIo8WKMiZao/jdpcBUqzM2vbHFdHlXTmBSQVMKkbnz6NrIS1asC2OR6dIw+kRvCKWr
	 rRuArrRH96cV2WmgSHxwm5cecd8Zcu/+RqYgXCkg5xdxQX6yImiib1aRH6pEbw2jD7td7
	 TQzfYLqi/kVB2tJxwWEcH45HRaNakUAmdo4h+UHT0LFx8zTDJ2KDiJxbOYY0RHfLxMzde
	 tJfqciEW+PbNG4Xjk/UAQ9gz5GCAdzsfEnLI0CJpYOapOvkIQqcStaiesqzN3aKqoU1TA
	 K2DLoFgpr663EK+aAoZ7QWxC07WYkL3DJ2KvD5EY+7v4eGSvwvyUApRNEn/qs4A2ZyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796874555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=vnHrUFDzqzYiJi4Ix4BpUIXViK7ykUWLT5LU0273MCM=;
	b=BBK+VCG+EocuHUNpk5OPfBGfGqJPuUwgPchvzQJR2IaQiyFKLRxmqHD5SYLq4CrPUc7N
	 Gtnx0zI3dlnIUAdS0gC32/DAKZ3R6+M6sETvX3EoPDdNsKDGpL1Eicv6mc7gOBZKUywqT
	 dC8gqj1YfNHQU5pKPypBKeiV/FVGQNysqlSVvSuOK0qGSC5cR8xFj39Isfu7bXYGz4ene
	 kaXNhQORsX8mwOK1CzQG7N8ClCCnUrlcRoRBzAUs3dI5KX114Ii9HnARNT4eeW+jm/vbj
	 KOmfnK+SSsW6wvP6zYMHB4NXCKgk5AfBaG7zXQqy/DM2sQVHojCuPn/NDvhbM+bT0jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="VhxN/brO";
	arc=none smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 251B7606A325
	for <linux-rt-devel@lists.linux.dev>; Thu, 10 Dec 2026 03:49:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 251B7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=VhxN/brO
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67dae7d3f7dso1758672d50.2
        for <linux-rt-devel@lists.linux.dev>; Wed, 09 Dec 2026 19:49:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796874554; x=1797479354; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vnHrUFDzqzYiJi4Ix4BpUIXViK7ykUWLT5LU0273MCM=;
        b=VhxN/brOmetKIuVE303BNNBHHEPX7nmzCx7XGBlh3jv1CbBJbsL9qONPgKe8KeKhaz
         KXRZmjRgcO/z91FQLKJPs3rxu6NLDAGJpD4rGTYqFNAEN7V8TodDZaTck8EmpOA7OgqK
         AHTjIBtMNdSw2kWdYPr0x6H1FUI8qr7b8VaN0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796874554; x=1797479354;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vnHrUFDzqzYiJi4Ix4BpUIXViK7ykUWLT5LU0273MCM=;
        b=wHLrZJeMCEAl5sh1EuepvAuYGp+CP6ZN2y/Mh4FhkcfnV242ZkqfMrCV5sO5rFD9p6
         EVh8YX2zs1BNFmLgwJ43EUnpOzp4UURpjAB9eUV55Y0FLQagpKUlUHan11favnXH7+Rt
         Fy+dY5oNf9YcTPmSQA/uSxzgAcSs+6Ty9eztRTvHbVdnw/dX0BI7dBNxDLbbVlauPk/2
         mUmbSVhXwdzquDV0Od0eqtGGMt4E6R2uoeVcT79ybH4VelgWRZcySieEVYYhldjgWoOw
         mIlORlubWXiONvTtxsMYQIZFsD+bHwwc4ek0+VHHWVc6jLtiz/3BsYkdPKyNqwysEase
         mviw==
X-Forwarded-Encrypted: i=1; AL+hErEQqcdqr5OvlZOWWy2tVogTZaIxrbNX9jixnfGh9Zk/Qt9BMDTXoNsHxXg1cBB2U1VoaLjNk4ZX/+/ONRDbJQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z8s6QiDId0xctZdEVkUSyzEOqirFq/gUM9bk6f68kE81f9KDVyq
	r3bx+nRS15T1SzakR4HhXxnFJ8lfvFRihJPxtocCC1p9lkbEUZfSe5BdIMe4GGdblXs=
X-Gm-Gg: AZFdTZcI/S0zF8rxrylBvTqpXg3TsEzvdL78nxb4MjccuwZ4olqoBexqj9ehko0emM0
	ppB8OzzL/vO7vc19HdUqT56Ec+inlszmCtaJSHixe3WsPmdoo/bFgN+jq1AkwRZxWStK8Bqe7mG
	YymsGzucjn54xLd6EfBa5JxkJVhEWDpqO1JwlJ9vBby9N82fpj8fs1ubWKB5BixhOWbyNXJYPrk
	C0A87t87PaSAXzHIqyAeI5Awtrs8bpi9CLsPEzsAoQ2/pHYN+gzUbsAAOQnQQviEVhJepc5MCtQ
	h7RzBjrmyJdKtKkaBIu/m17DsMfKpdu0s9hwspvBHev2JHOW1X9OqKTykezJ1cVBUHf0Y2qnfOb
	F1M3ar5odipjssEi8ZFKZGTVqrqmMeeezzZpVX5lrNhgWBI86yp5vQh6LTjEryX3ma+pIukec36
	PsgE0ny0OzWyBqEnVsJE6Qxkk8W67zLD8C8iPpsxyAokDQYhmQ14VbzxLHRrXpo0L9xUgY5ARGC
	NJ/BOHfhhqv2jtyTiTecNCJG3w7TnSpjx97Mwn/O/DAM490pJ/UhQOcllNQYWOXk4iRGaBaHSGk
	UHAe5uAxZntS4Hsh9TSF/5LsvQRHh2uHUsKuSbKfgJgopF0BDTZ9S+poimr5ePHDfg3np/nxcbG
	PWEP2r/8rQUPlNzHW29beimXzY7DYoNURlrdt+NqODcxL6Na126fqMQRvXWI/Xf2P35/l8P1rux
	609LVNQIzchq38eLHQsitYqU8DOYs74MUKONxP6y0iiVm2l5xIPB3H06BkgkHJZz0pwrC/Y+1DI
	IXZCC+lu0sVdwclVRA=
X-Received: by 2002:a05:690e:4002:b0:67d:b6db:e65e with SMTP id 956f58d0204a3-6802db0e517mr1842367d50.44.1796874554176;
        Wed, 09 Dec 2026 19:49:14 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7364eb5fbsm19260037b3.6.2026.12.09.19.49.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:49:13 -0800 (PST)
Date: Wed, 09 Dec 2026 22:49:10 -0500
From: Chris Down <chris@chrisdown.name>
To: Jan Kara <jack@suse.cz>
Cc: Usama Arif <usama.arif@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>, willy@infradead.org,
 david@kernel.org, axboe@kernel.dk, Christoph Hellwig <hch@lst.de>,
 hannes@cmpxchg.org, jlayton@kernel.org, brauner@kernel.org,
 tz2294@columbia.edu, ritesh.list@gmail.com, chentaotao@didiglobal.com,
 ziy@nvidia.com, bigeasy@linutronix.de, liam@infradead.org, vbabka@kernel.org,
 rppt@kernel.org, mhocko@suse.com, apopple@nvidia.com, byungchul@sk.com,
 gourry@gourry.net, joshua.hahnjy@gmail.com, matthew.brost@intel.com,
 ying.huang@linux.alibaba.com, clrkwllms@kernel.org, rostedt@goodmis.org,
 linux-mm@kvack.org, linux-fsdevel@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, kas@kernel.org, riel@surriel.com,
 shakeel.butt@linux.dev, kernel-team@meta.com, stable@vger.kernel.org
Subject: Re: [PATCH 2/4] mm/filemap: clear PG_dropbehind on lookup under the
 folio lock
In-Reply-To: <wv4ov6hkk2kqb6ebn44dqnocy4bil2rkcz44xd6k2saoxxogxc@ygzb4qhokjf4>
References: <20261202142513.2951661-1-usama.arif@linux.dev>
 <20261202142513.2951661-3-usama.arif@linux.dev>
 <wv4ov6hkk2kqb6ebn44dqnocy4bil2rkcz44xd6k2saoxxogxc@ygzb4qhokjf4>
Message-ID: <axohNmbP1Q7wu6CL@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Jan Kara writes:
>Although I have a nagging feeling I've seen a fix for this somewhere
>already.

I suspect it's probably this one [0], which does something similar.

Chris

[0]: https://lore.kernel.org/all/20261112190911.84702-3-snitzer@kernel.org/
