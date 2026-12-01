Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133555;
	b=qkFZ7sbI8qKAW4sMFWiBvt+Hi9l0w1gZQfvob81Hxp0sqY6RieHZZhLVO6azEPT4RCaD
	 VC9iD6G7aKHgHIMGmQw/3KT3o8LwaEEDQna1D3ETz5/XMJC7B4WREqMPjLGJg25wyIv5b
	 REiB6zmdQjCMNa3Bh9w/2BZ2OsrBsAlIq5lKjUTugIbc8sq6FnYbayPC9PrBDjfhWH0vF
	 BEw3+WWy7rHVck+ctlgzwDvjM1puoqkHRP+hRStTxRuM1yFfMKoEWmagNG3S93o4KR7vi
	 EA/0x85k5e//Dv5bYiTiz5zGF+21RCaKaFUaoV6KuJKtr5W1NwiO2t42FdOMoELoYAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=DgEYreYxtvlLxVB52sliEZ9SQLmDHsQxrEOjeI96fuk=;
	b=zzqjZ0U+Q74cOcHcUFwZ8PDdYzXgJVNvPfKTBZZiu+6uiMfRsRoGy72RPDBsXhW0vGSB
	 kx/d3DPDRY/jkiHz2hlIcHACj/cwwN/r//PJYyQdT6reevl5m0D5pIiYVNsWWFkcluONK
	 GrU3EJxTx6FevX/1rw8KIawW8sm1GheuzxjXbBkX8+/j2KKCzoeUg56mMvqRM4GkJ43qo
	 9bXaheTEPntkQPp/Cgz9H5AqWuB/bvC0KmLFqXR1n6vq66flzrPF7pODk83PBKO2mtsmP
	 wTs56i4MsZoHv3z9pOWAVIzAt4ox9IEt5cKnWcn2hVOVt3haQSSC/rU/8iX0Xg0fNSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=o9lJ6MWr;
	arc=none smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0174A606A31A
	for <linux-rt-devel@lists.linux.dev>; Tue,  1 Dec 2026 13:59:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0174A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=o9lJ6MWr
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-920fed989b2so110631706d6.2
        for <linux-rt-devel@lists.linux.dev>; Tue, 01 Dec 2026 05:59:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796133554; x=1796738354; darn=lists.linux.dev;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DgEYreYxtvlLxVB52sliEZ9SQLmDHsQxrEOjeI96fuk=;
        b=o9lJ6MWra6+ektCYzwN9GuQhw00bUJZddr0HJ9zlP+TBSEDskTDjr9zSbYvAx9aSE2
         3ID/HIqxIsxMVoKiRYGdlg5MzFjx4jgPGNmbsplQEnZxBKa9Zte+216sIsv6OUVWC17U
         Xb09oBLQ6xtXUANqYXtlollHU9tJbUy8FcdmrN9jhXMlomasWNsyrKxe2ArrVrT39QJy
         6HUyvXwyS98a5zzkFraWi5CWWvFCj2ikuwZrAggcAG726ZoqPPf8lrjRkLVlYx8JHHho
         CQpn1NmJiBWSHh8H2Fyv4z3/5K/fjTNHnyCTdgPSSPTXsVwVJk8S0bgPYoeD5RwMSJzo
         wffw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133554; x=1796738354;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DgEYreYxtvlLxVB52sliEZ9SQLmDHsQxrEOjeI96fuk=;
        b=l4Zfs8jvlTbLfkzO0oUirR2ZHR/3B8aNBHObMKzuNvGDYX1o9e580Be2kvp8n/PlXA
         QabnfRKCGreBeggtnXVLHf1XTuoRzWbzi05OmNhWm24wf9dL1TcHRNKFhtzJ99XB21HR
         1e7V/LeJyC/8k0I42+IZKLpCSy1SfXsAJ7AiODwgoUTmPlqsYfyLETXVQlXh2QOv4rYs
         a5hLvQRcJJkis+8IYs2FhAYfM8kTyCIztY4x/U/k5gvupJbF6QtD3Vy1M84A9jiey5Qw
         8N8fiTEJGO381oSQ6Nu5BX0qB8zqBxBBZyDywpC18rj87cvZgopwX92e0se1p6QsYHjp
         fz4Q==
X-Forwarded-Encrypted: i=1; AL+hErGguZkND12dTwa8V07owpFUttZnu0cq3HKqSTlbIcrC/cjEiTkG83W0W/tvuJIqwhkGuz0/+RrAepKp3vgAQw==@lists.linux.dev
X-Gm-Message-State: APuU4Z9qYQWLS9u1eUBs2Anq2CUDNmrW/5bMsxQ9+jCWDLFV4cwdI0ou
	2cuujnD5UyBSNs5UPUwTw/FMpyKOtvRY5WM8KGDtV5lOJDEUgstXhcARmLUYGlS0efU=
X-Gm-Gg: AZFdTZedFO8u8e7hFrTwjg77Uqhap6v+s8K35fHpAgS7yVOwD/ba1IAKzE6DDo2VpFi
	bYkuyfd8iPfuxxbeu7XE6QpNNqHNwfXiCu/7oN5nlkaFm0I3rcxE/VdIGJyW2FjsIQzwNBmS4+f
	q0uakmzkl71uV/W0IjCh1vRidYH+PwftE1i28Rv6DjZSw2d+ao6BIHl6ED0/B8xdS8Ruyi1VFpz
	rswI/i1bfju86HHUXUA6k2wP7SABjLGmJ5nJimOPKZUd1h+EVFGvjp7IqKOI8z8lELul142AKlw
	he9qUbPh2ZPQTpjVDB0r9snGuH+i55Pyllr97ql+5eQ6Y5hvwpswlod59hcHG3tlD8OgPEHKIl2
	3cQWFQrOEDKY8RopOx8f/YGKrQMmDewUigVbeV+kXVylyUDfuVpaLy3IrIfyM/cXEq+JmPfz0MB
	veBqb7HP4DIrnMEeISldRC13qrQ9qnZ+NX5Y7Mnt3nR685gp/DKCl+GsM+gkaUe4906d2TCEWtd
	5VshsvdwYN1QaaIvjeza7m2vX60XjVW7m57B+WWvKqboA0sZI8x2RxMO/8lQfrJVM5wY3/AVAj/
	DCXpg8stVS75g0m4UAugUssIVJJiwJtxZUb3HPMI0ZWnjeuNIlSD08nE7c4m7zTtCzOZKdAOYIp
	79G9cGVq0CNuMGKrMmHRJiA6XfPut
X-Received: by 2002:ad4:5d48:0:b0:921:6668:9f4b with SMTP id 6a1803df08f44-9216668ad70mr485119286d6.43.1796133553841;
        Tue, 01 Dec 2026 05:59:13 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a2806dsm319533876d6.45.2026.12.01.05.59.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:59:13 -0800 (PST)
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
Subject: Re: [PATCH 25/32] mm/mempolicy: don't wait for mems_allowed_seq in
 kmalloc_nolock()
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Harry Yoo <harry@kernel.org>
Cc: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, 
 "David Hildenbrand (Arm)" <david@kernel.org>, 
 "Gregory Price (Meta)" <gourry@gourry.net>, Hugh Dickins <hughd@google.com>, 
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
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>, 
 James Bottomley <James.Bottomley@hansenpartnership.com>, 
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
In-Reply-To: <aw7BfOwVJ0ghUIHT@minisforum>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-25-f66094116801@kernel.org>
 <179606232333.412063.9827468608746549903.b4-reply@b4>
 <658d4809-6d38-4c0e-b432-bb9ae8dd0c08@kernel.org>
 <31bb0227-4545-40c0-a6b7-a5a8445eac2b@kernel.org>
 <aw7BfOwVJ0ghUIHT@minisforum>
Date: Tue, 01 Dec 2026 08:59:11 -0500
Message-Id: <179613355111.412063.15718514507935111070.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-01 13:13 +0000, Harry Yoo wrote:
> On Tue, Dec 01, 2026 at 12:44:35PM +0100, Vlastimil Babka (SUSE) wrote:
> > On 12/1/26 10:39 AM, David Hildenbrand (Arm) wrote:> On 11/30/26 19:12,
> > Gregory Price (Meta) wrote:
> > >> On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> > >>> kmalloc_nolock() must not wait for locks, including seqlocks.
> > >>> get_from_any_partial() therefore skips read_mems_allowed_begin() if
> > >>> spinning is not allowed.
> > >>>
> > >>> However, with an MPOL_INTERLEAVE or MPOL_WEIGHTED_INTERLEAVE task policy,
> > >>> mempolicy_slab_node() calls interleave_nodes() or
> > >>> weighted_interleave_nodes(), which both spin on tsk->mems_allowed_seq
> > >>> since commit 274519ed414b ("mm/mempolicy: protect task interleave
> > >>> functions with tsk->mems_allowed_seq"). The same applies to
> > >>> apply_strict_numa_policy() with slab_strict_numa.
> > >>>
> > >>> Consequently, a BPF program that allocates using kmalloc_nolock() within
> > >>> the write section of that seqcount, for example in
> > >>> cpuset_change_task_nodemask(), can deadlock. On PREEMPT_RT, waiting for
> > >>> the seqcount can then even sleep in atomic context.
> > >>>
> > >>> Let's fix it by passing whether spinning is allowed to
> > >>> mempolicy_slab_node(), simply using the local node for interleave
> > >>> policies if disallowed.
> > >>>
> > >>> While not perfect, it shouldn't matter in practice, is in line with
> > >>> !in_task() handling, and slab interleaving is best-effort either way,
> > >>> unless slab_strict_numa is set.
> > >>>
> > >>
> > >> Should we just blanket ignore mempolicy when spinning is not allowed?
> > >> If another mempolicy gets added later we have moles to whack.
> > > 
> > > Yes, that's what we get for merging half-baked things like kmalloc_nolock().
> > >>
> > >> I think then this just becomes a slub.c-only change where we ignore
> > >> mempolicy is spinning isn't allowed and always prefer local.
> > >>
> > >> That also makes the behavior consistent - no-spin = no policy.
> > > 
> > > I'm not sure if that's preferable. @Vlastimil, @Harry what are your thoughts on
> > > this?
> > 
> > I think it's fine. kmalloc_nolock() are usually bpf allocations from
> > tracepoints/probes that do their own thing not related to the main code
> > and its policies.
> 
> I don't have a good answer to "should BPF programs follow the task's
> mempolicy or have their own memplicy".
>

If you want my real opinion - I think we should kill task mempolicies
and instead convert set_mempolicy() to change a task's VMA policies.

I don't think allowing a task-wide mempolicy to drive kernel allocations
is any definition of sane for a variety of reasons.

-- 
~Gregory

