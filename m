Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796848264;
	b=CFZYql32Db45Iqd4A1hg4Fmd0axj2tJGwsqCdSXCnfo4x/GzLuCKn0F6KBaIUwSBFAQb
	 Yl9biE5WfXjXS4nLNWssOJkgohFNvYEY+u4YMTn2ClH+nAYwVMYQcgULG3qZK+54sLNJE
	 xeqdF0QvmPgvLcwHhr/+CfD/RGI4kps6KjjWGSos5UYDWhjRiXWx/0XDRePV7p7OTJzAE
	 RsYUnu2PYjQvgRxfSuQiMwE/SHB7B7kJT8EfCb7CjeXermKJdJhPNPvd1I26YNhCmwfml
	 akmt1jjPeduItMwYYv2luQ9RpyYQLvpU0UQ9Erpt5E7KdvPQ3OBRypHwRtSRVbuxoTA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848264;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=aV2Bsvb1LHGAMk5ZdHQBQGzkzKWfZU63B5cUe8N08oM=;
	b=bR2sL6r1XTnBkerEjINipgY913x8njioT7YBiYXxOuJhoYzRZQCXLgw94ycdkDVSKghT
	 JnteZifmDD34YNprCGeEXTiRyXYtEPkVa7bagNCTgSY3xq4psNAiRsTiKPgTKQccf293Q
	 0j+FnTzGhvLbmL/y3zraRaAHKdPly0qV2yat91XRj1UlG/e1sNMnTJI2DErfrb0zS3Ngt
	 0QNZ0bAUeS9bJeeFdmVqQjHaxucZCquvqxxTNI9vBNM4MIV6EifKgHextK8xYVFrjJBJ+
	 VTB4Lc41ueboYdXn4UaiE37TT55BM/BOwYarGUoeH0CDQh+8aSIvxbMViuQI7OQH+YQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=etsalapatis.com;
	spf=pass smtp.mailfrom=etsalapatis.com;
	dkim=pass header.d=etsalapatis.com header.i=@etsalapatis.com header.a=rsa-sha256 header.s=google header.b=bRRoCFBL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAB46606A325
	for <linux-rt-devel@lists.linux.dev>; Wed,  9 Dec 2026 20:31:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAB46606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=etsalapatis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=etsalapatis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=etsalapatis.com header.i=@etsalapatis.com header.a=rsa-sha256 header.s=google header.b=bRRoCFBL
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b4c685c751so13595377b3.1
        for <linux-rt-devel@lists.linux.dev>; Wed, 09 Dec 2026 12:31:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796848262; cv=none;
        d=google.com; s=arc-20260327;
        b=OelwOD3x+MMtw9LXp+C1t332zWOVj2V+c63yNs44orzosfjzGbCZXuz8iGD+YuwyDG
         GzgyvsO1RzOXHJiyYAD2W69urHnLZvBLojWua7/nrc76vMTOFVr//h0NrfaDgjCLv3T+
         7fUA6HdkEXCv7VJfCaCjokGtQHL2Wrf9OumRgiEJASLd9+pf5xc4nyAS2I6pFCcK3MON
         oSk2WKpSpjpp7shicstuE7G9PXua/SpW0lS0tb6+Y/s2wsOXYoSea5Y5muHKpMubQsFG
         Vb9bDA3eZLw/nxQ0v+ZDLNOrRc6NMJ0ifwkYfn0poVWofxbkU3N5NwU1MIAjXDCTceKX
         Z2vg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=aV2Bsvb1LHGAMk5ZdHQBQGzkzKWfZU63B5cUe8N08oM=;
        fh=+FO10OtRYT6jzY5TbzDpVgiiFuqxxyEuWhTWND979As=;
        b=BWxcQobBL/1PhGtl25CjixQy1bkA7t+MvjiTmQ2l71B7Y7H7AbibF0S/rjZ42OjCju
         sFUdfx/NEMCHepzUP8JU5jGTxk07DKhIAI/3u9wmzIWWVWoWXSPXa4x1lEL1uyKVQpby
         to/UB0eT3zqUnjwFcaJ6VNbjEOHK98/n0ZKg3V0oWVdbO4PyMuCVCQYsDCYxNP6HJuug
         j+bHNSPTtMZUp0UxjA0T2OEte3R5huEUKS/lYUrV9vwB/g/4Sigv/WhIHIZVUnUTpoao
         3dYWH5FhEwU2D/KEqNKhnMcQqj5UGKtR0bcm8aF4ZjT0k7FUfOH10R9AgxsMqD+PR8gg
         hZAQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=etsalapatis.com; s=google; t=1796848262; x=1797453062; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aV2Bsvb1LHGAMk5ZdHQBQGzkzKWfZU63B5cUe8N08oM=;
        b=bRRoCFBLvRsGUHQKK2ICn8cOLE+O92qmIQr/nKmEDDIYN2aw4mpI70DzUSxM1N3SSt
         kSZUWlDwYCCkWoLsGRWm/IrhX1DZwu0TD4PjAbY6w70YtAbV4d5D/ACqPXXaluo/SzSK
         +3k+URYfNH1d5JZeF+gC1EF9OSpI8er8eQjZzh61euge+dFzxGlx5YHp4L+P1aW0gI1y
         IVe3LnH0+1i52opm/A2LM2ihyXd91cqSx+YrSa/WXe94noK4fD9PayMbxiT87a/8nnLX
         7ZOsiLEZLJw69hirtI33YuZfmzNI5Q/u/LwzPF5WyAvh6/+YLwdBnt+wAdNcS9ffY887
         23BA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796848262; x=1797453062;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aV2Bsvb1LHGAMk5ZdHQBQGzkzKWfZU63B5cUe8N08oM=;
        b=H893XvluqgjzQhCQ8tX55AkknOP9G7lVpJc0zc6Au84Qguc6EksDJMNFdFRr0b6me/
         pPhH8i/c4KJuqjrArSPtH5BOZoWmcCwohK3qQq4NHckFmRqNCMn5pTtTrxnKd0sGOHyc
         RyhHBzTkSogJWtNrhjUm58dmZ9JNRUT+R3Q9N8zls26mxKushHHLBYv5AOakE+BCmllI
         iBObJfM22dZ9jCtmAW5id+T5y9qisXmceaPC6JZTxAtmCp5ruFcEP2I2whxxnw5qzTtj
         qA6Q1RyRerBue4W/UILkH3yVUhrAQVeAcRU2LG7TXvhMQbiqyNJbqIA3a6aVjsKg7ThF
         EvDQ==
X-Forwarded-Encrypted: i=1; AL+hErE6Vh79AYA/FPMSYuk8mRFsCNF6S/2NgYBo/VcrS3W7PQDwziKcrR1WcTPeGm1fA2hiMNpcO0WvPecKWivhxw==@lists.linux.dev
X-Gm-Message-State: APuU4Z92+WzGO5Lm3MYz1/qi5zQt6yNOrFldW63iLmLSUhTmp0SBmzi7
	Vm3wdNmJrXKdCnx7hHYhAiEHNX5SSf+vQ9p+RCq3pTFZqRbwv0pxQR8hnRg7+kNmqw65kSLqZ2k
	0XA9mTRmXnl2/NlyvqkBsCfN4Gr/GKG4tji1Y+WJ48Q==
X-Gm-Gg: AZFdTZcIgsP82kefSZKhPjyOndJi/JrxNuxR0EeP5XDkpHqKpjHAQE0GaqK20dvZ/d7
	u7sNls5F64GNJRkNP87omoGm6kencxb1FzZXJ0RGa6ra6BtCnFLwgiuZ8o0z7BpNgTsyaVOQnhN
	3pERDqcHhyyPiKQdeGVTNPxpsVSWM3v4nOfvlHa9C3hYVis1jU7RtuiJWGgEiQf6MQWl4qElZTW
	R92vyXNtJ3JUHenSPT7KrV7vW7SGhoDfTZvJR2ww5YWsuh2KVKv2+pyIuTcOeQjTXAKozQFKh0z
	AFwGZDmUgxGpRNfr/Q/DCHhFwB5cqIOh+zAJXmS+GCrff7LZ16KfYsorjcq1osTaNoRfJI0Oe/C
	qapqT96OyXd+bqbDt+HShBZZKx4GM9MK2zPWQ4pQ6JpE/Llav9ZqWLjW8suKw+li2SS81cBzG
X-Received: by 2002:a05:690c:dc8:b0:8b3:a12:2 with SMTP id 00721157ae682-8b735a974e2mr15972197b3.32.1796848262625;
 Wed, 09 Dec 2026 12:31:02 -0800 (PST)
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261124060357.11700-1-emil@etsalapatis.com> <20261124060357.11700-2-emil@etsalapatis.com>
 <DN38HGVL8JHQ.2ZVZQCKFXVA9T@gmail.com> <awWRZ9xCzWLnj_R6@thinkstation>
 <20261125140902.GE2668804@noisy.programming.kicks-ass.net>
 <DN4QLI2XAGO1.2DDIFJ49PNRPS@gmail.com> <20261126094403.GA49833@noisy.programming.kicks-ass.net>
 <aecebb39-47c9-4b0f-a076-ac0ddc7724d9@kernel.org> <DN5FM9P3X2P0.2IFD5DFBRELP1@gmail.com>
 <3a44dbfb-265f-4749-b411-9491a0bcf8c0@kernel.org> <DN5G409Y1VV6.FWWRMP1I8IB1@gmail.com>
In-Reply-To: <DN5G409Y1VV6.FWWRMP1I8IB1@gmail.com>
From: Emil Tsalapatis <emil@etsalapatis.com>
Date: Wed, 9 Dec 2026 20:30:51 +0000
X-Gm-Features: Aa3M54pjOjiUjJe4BJAAUTKsvof9GQIkrEMJuaxndH72o9o8uVPZTw7G2mYRd4A
Message-ID: <CABFh=a5qr40EZaUrkdAVohffRebTEJfzTX-1PB=OBSv9csJDUg@mail.gmail.com>
Subject: Re: [PATCH bpf-next v1 1/4] bpf: Add call for selecting kmalloc or
 kmalloc_nolock at call time
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, Peter Zijlstra <peterz@infradead.org>, Harry Yoo <harry@kernel.org>, 
	bpf@vger.kernel.org, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, 
	daniel@iogearbox.net, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	linux-rt-devel@lists.linux.dev, Vlastimil Babka <vbabka@kernel.org>, 
	Hao Li <hao.li@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Johannes Weiner <hannes@cmpxchg.org>, Zi Yan <ziy@nvidia.com>, 
	linux-mm@kvack.org, Ingo Molnar <mingo@redhat.com>, Will Deacon <will@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Waiman Long <longman@redhat.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 26, 2026 at 9:04=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Thu, Nov 26, 2026 at 12:45 PM David Hildenbrand (Arm) <david@kernel.or=
g> wrote:
> >> Which part?
> >
> > kmalloc_nolock :)
>
> lol. Agree. I guess it is in some ways :)
>
> >> I don't see any new concepts of failure modes vs existing code.
> >
> > I hope we can sort out the rough edges.
>
> 100%
> That's the goal of this diff. It removes one of this rough edges
> for user's of kmalloc_nolock().
> Today it can return NULL when another CPU holds zone->lock
> or n->list_lock. It took long time to debug in production,
> since it didn't look like lock contention at all.
> With this short diff that rouge edge/corner case goes away
> and spurious NULL returns disappear.

Following up on this, should we take in the initial BPF-side
adjustments and look into modifying
kmalloc_nolock later? Avoiding kmalloc_nolock calls whenever possible
and making kmalloc_nolock
more robust are orthogonal. It makes sense to use the least demanding
alloc call possible for a
given BPF call site imo.
