Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646901;
	b=pin5WT/YGLxy4YjvXWwwyVFmqrJYT0ngZgnjovsfV1OUqmO0ajZoUZGEE/3rtZ1AYDZc
	 c+wl6TJISfjUQvEvFVtHVuxZUESUDYLrDJVoQOt0tIeuC3Y1/9iDlkGDakffO70Fd55qn
	 5ShdBlYTf8Eq/+jGRe2rlz3yICFs7Hp+pyz0t5KvBYHiVByV5rxmzhZaSDmioc7gYK3cS
	 kyIgHtSC/AbfepYPTzXDP3VwwLHIieQCNkDzJKTKiSpckgxGSmK/X3MQIE3rGFvXZ67NU
	 27SBkT8Rw+kzxPP75zdwdGfgCEkdJwy2i2fBcF/djgagmesEMipLj6fAMshe3JExZ7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646901;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=b6VYIE6Ec/NkRiBxnz9tbZhgZWGFmdrjRbU0cvy5Yh8=;
	b=c/VWfrRtWzjHHwqG0rYLIyoeaTecu/7T5tVSsu1p6t4QF2wOcdLBHc0fHoTvzMnRhe/b
	 ToJ3jw9ZeeXjVOijn43VAJadORG+ctnUlwfyZJ2luqZsO8xD78zRpAy3/nW0fvUd15AMh
	 K/V9Id6D0szBp5JDgM7rOUnQsYp3gPblsfsgh80BOFkWdMQikJXcyCUCok1SK/cFlfjmT
	 F/HQOC2G1jHWByjZFDKg0CNXTxH3Mpv2hCBaMzoCwNPuuuYNjytiHlHbB9JeteTG3pD+9
	 +4AKdUZpbis5XORuIElCyTOlWueO0UHU97ky9J54g3/23alLHX6yvSBe/70EbnN6uwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rB7jkB7c;
	arc=none smtp.remote-ip=91.218.175.81
Received: from mta0.migadu.com (out-81.mta0.migadu.com [91.218.175.81])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C570606A332
	for <linux-rt-devel@lists.linux.dev>; Mon,  7 Dec 2026 12:34:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C570606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rB7jkB7c
X-Envelope-To: linux-rt-devel@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=flG3tzq2twon4uYdnBd1gZlJfU5IiV9TiSuvexKRxaI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796646897; v=1; x=1797251697;
 b=rB7jkB7cuNFz7fBj5ewoAsT7oKsCstCVhIQlijBu0nVUFyuW9JJEovGTquJHqkbiCP7ujT5x
 g9LyHnsNh/rgKX0uNSYveCvXXWWNxpeVSV50QfRgtpPeXFrvIdfHAlbFlu60BNLOTgljsD7Tj2q
 BDKi4hvXAuGtLLde/JLdCvn8=
X-Envelope-To: linux-rt-devel@lists.linux.dev
Received: by mta11.migadu.com with ESMTPS id c1f4ba4a76de243a;
	Mon, 07 Dec 2026 12:34:56 +0000
X-Mizu-Trace-ID: c1f4ba4a76de243a
X-Migadu-Flow: FLOW_OUT
From: xu.xin@linux.dev
To: david@kernel.org
Cc: Felix.Kuehling@amd.com,
	James.Bottomley@HansenPartnership.com,
	airlied@redhat.com,
	akpm@linux-foundation.org,
	alex.sierra@amd.com,
	alex@shazbot.org,
	apopple@nvidia.com,
	ast@kernel.org,
	axelrasmussen@google.com,
	balbirs@nvidia.com,
	baohua@kernel.org,
	baolin.wang@linux.alibaba.com,
	baoquan.he@linux.dev,
	bigeasy@linutronix.de,
	byungchul@sk.com,
	chengming.zhou@linux.dev,
	cl@gentwo.org,
	clrkwllms@kernel.org,
	dave.jiang@intel.com,
	dave@stgolabs.net,
	dev.jain@arm.com,
	djbw@kernel.org,
	gorcunov@gmail.com,
	gourry@gourry.net,
	hagen@jauu.net,
	hao.li@linux.dev,
	harry@kernel.org,
	hughd@google.com,
	jack@suse.cz,
	jannh@google.com,
	jgg@ziepe.ca,
	jhubbard@nvidia.com,
	joshua.hahnjy@gmail.com,
	kas@kernel.org,
	kasong@tencent.com,
	kraxel@redhat.com,
	lance.yang@linux.dev,
	liam@infradead.org,
	linmiaohe@huawei.com,
	linux-cxl@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-rt-devel@lists.linux.dev,
	ljs@kernel.org,
	manfred@colorfullife.com,
	mason@kernel.org,
	matthew.brost@intel.com,
	mgorman@suse.de,
	mhocko@suse.com,
	muchun.song@linux.dev,
	nico.pache@linux.dev,
	osalvador@suse.de,
	peterx@redhat.com,
	qi.zheng@linux.dev,
	rakie.kim@sk.com,
	riel@surriel.com,
	rientjes@google.com,
	roman.gushchin@linux.dev,
	rostedt@goodmis.org,
	rppt@kernel.org,
	ryan.roberts@arm.com,
	sashiko-reviews@lists.linux.dev,
	shakeel.butt@linux.dev,
	shivankg@amd.com,
	shy828301@gmail.com,
	sj@kernel.org,
	song@kernel.org,
	stevensd@chromium.org,
	surenb@google.com,
	usama.arif@linux.dev,
	vbabka@kernel.org,
	vivek.kasireddy@intel.com,
	wangkefeng.wang@huawei.com,
	weixugc@google.com,
	willy@infradead.org,
	xu.xin@linux.dev,
	ying.huang@linux.alibaba.com,
	yuanchu@google.com,
	ziy@nvidia.com,
	zokeefe@google.com
Subject: Re: [PATCH v2 27/31] mm/ksm: don't convert a shared anon folio into a KSM folio
Date: Mon,  7 Dec 2026 20:34:26 +0800
Message-Id: <20261207123426.258433-1-xu.xin@linux.dev>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <91e3ff73-653b-4485-b007-ac1ae92afab6@kernel.org>
References: <91e3ff73-653b-4485-b007-ac1ae92afab6@kernel.org>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> >> @@ -2359,8 +2384,19 @@ static void cmp_and_merge_page(struct page *page, struct ksm_rmap_item *rmap_ite
> >>  		struct folio *tree_folio;
> >>  		bool split;
> >>  
> >> +		/*
> >> +		 * Try merging in both directions: if one folio is shared but
> >> +		 * the other isn't, one direction will work. Merging will fail
> >> +		 * if both folios are shared.
> >> +		 */
> >>  		kfolio = try_to_merge_two_pages(rmap_item, page,
> >>  						tree_rmap_item, tree_page);
> >> +		if (kfolio == ERR_PTR(-EBUSY))
> >> +			kfolio = try_to_merge_two_pages(tree_rmap_item, tree_page,
> >> +							rmap_item, page);
> >> +		if (IS_ERR(kfolio))
> >> +			kfolio = NULL;
> >> +
> >>  		/* We might have split the folio. */
> >>  		folio = page_folio(page);
> >>  		tree_folio = page_folio(tree_page);
> >> @@ -2375,7 +2411,6 @@ static void cmp_and_merge_page(struct page *page, struct ksm_rmap_item *rmap_ite
> >>  		 * split_huge_page should succeed.
> >>  		 */
> >>  		split = folio == tree_folio;
> >> -		folio_put(tree_folio);
> >>  		if (kfolio) {
> >>  			/*
> >>  			 * The pages were successfully merged: insert new
> >> @@ -2401,7 +2436,9 @@ static void cmp_and_merge_page(struct page *page, struct ksm_rmap_item *rmap_ite
> >>  				break_cow(tree_rmap_item);
> >>  				break_cow(rmap_item);
> >>  			}
> >> -		} else if (split) {
> >> +		}
> >> +		folio_put(tree_folio);
> >> +		if (!kfolio && split) {
> >>  			/*
> >>  			 * We are here if we tried to merge two pages and
> >>  			 * failed because they both belonged to the same
> > 
> > [Severity: Medium]
> > Does flattening ERR_PTR(-EBUSY) to NULL cause cmp_and_merge_page() to split a
> > shared large folio anyway?
> > 
> > When page and tree_page are two identical subpages of the same fork-shared
> > large folio, try_to_merge_one_page() returns -EBUSY early to avoid locking or
> > splitting it.  Overwriting ERR_PTR(-EBUSY) with NULL leaves split set to true
> > (folio == tree_folio), so if (!kfolio && split) still calls split_huge_page().
> > 
> > That breaks up the shared THP across all processes mapping it for no
> > deduplication gain, since the resulting order-0 folios remain shared and
> > still return -EBUSY on later scans.
> > 
> > Retrying try_to_merge_two_pages() in the reverse direction is also redundant
> > when page and tree_page belong to the same folio.
> > 
> > Setting split = !IS_ERR(kfolio) && folio == tree_folio before clearing the
> > error pointer, and skipping the reverse retry when
> > page_folio(page) == page_folio(tree_page), would avoid both.
> 
> We could throw in a
> 
> diff --git a/mm/ksm.c b/mm/ksm.c
> index 33c270aae3285..330b06175d509 100644
> --- a/mm/ksm.c
> +++ b/mm/ksm.c
> @@ -2478,7 +2478,7 @@ static void cmp_and_merge_page(struct page *page, struct ksm_rmap_item *rmap_ite
>                         }
>                 }
>                 folio_put(tree_folio);
> -               if (!kfolio && split) {
> +               if (!kfolio && split && !folio_maybe_mapped_shared(folio)) {
>                         /*
>                          * We are here if we tried to merge two pages and
>                          * failed because they both belonged to the same
> 
> 
> But it raises the question how to handle folios that are "maybe shared" but have some
> unshared pages that we could merge after a split.
> 
> We could also drop the early folio_maybe_mapped_shared() before the split this patch adds.
> 
> But ... I don't think we care about COW-shared folios all that much.

Yeah, I thinks so too.

Reviewed-by: Xu Xin (vivo) <xu.xin@linux.dev>

> 
> So I'll just fold the above check in when applying.
> 
> -- 
> Cheers,
> 
> David
