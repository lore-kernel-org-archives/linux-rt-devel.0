Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796053604;
	b=emKYEr0EQjm64kvnBB8kaYeH2otZki5w3rGoalMI1zh26/EtJHNzuoQUj/jaCdPtwi5p
	 ctqgJF771H1X33QfR6VfGKPYBloAxLYbk7dqeOWvDFx8qqxgLkvTRJo6tBkhx4GCrkl1L
	 L38BwF4sVKq8h2JctkNGcdurjgRi82p535w2360ju5QYsEeHh+4/MfVuPKIwJ18fZentW
	 ry7e4DFfSsRhNA3jLoYwmRytkvHUYY8lzFQJJPJRJlhV8z2UcLAby9PDCnenAExbT47LE
	 pSXHi0XlWkpW+uBsZTQYX/sfY3eC88HSf7aOgGGlUBXNeSw+dQ3JYwd8kcjdNOrNkKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ob3Oibo0VXohLyuh/Gwt7SYScMXtP/VlvpJiqod7hpg=;
	b=RdX8BbiM3kp6xxqYZre07wjj000rRAKgyiA1TJaVOdJDwJg4f+HGmeY3bPKa8BCbZFqv
	 0qkAFaOTTJe/Q7zsCqj2XssA3DS1ojfHsvGU/alilOPSjBIdNYKNoYtrneUYUJn9UlNFk
	 yn9EWSNiNu+N3JOjPJWpvUudErsagwoC4i9a2mSLD9JQTVfe96BzuUuROyoXvoEhFEgeh
	 IIL9LnFFh/xK6NZDB2RhpABBbPztuO6kJzrKUzGhkFXL8EFT1BiTCEMAClL0c9yhIkDNJ
	 3gr2snkshF7ZaVQNBTX8siU2aMtFDlB95wl/UEufnOA+S1Gp1KzZvZ13H37CgXpNodA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sbYsOi5V;
	arc=none smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC634606A68E
	for <linux-rt-devel@lists.linux.dev>; Mon, 30 Nov 2026 15:46:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC634606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sbYsOi5V
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-716c0217635so12645561eaf.0
        for <linux-rt-devel@lists.linux.dev>; Mon, 30 Nov 2026 07:46:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796053603; x=1796658403; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ob3Oibo0VXohLyuh/Gwt7SYScMXtP/VlvpJiqod7hpg=;
        b=sbYsOi5VGmXJo7icNvQD9bcxiYQWTnfBX+t4Di9R9D8sTLt53If5qCW6ROkK1xcwvH
         yCCcYVhYqKdQzdU3c1UAfYWnqM4ldeMuZEHBQaYB4wiqIhpogqEEDkIaSuzj1AYd+hCB
         byX5gxcaQt9ari6n0WiBm3hSdcjtMCkWd1nKEcGnV9TSP14X540JAHBIdRSlatQ1Kvlf
         qna+sz1X35SdgffuqRAvvtIGiXly4BigYgjWShSjn/aTtSOUpMhtVI52Y9fR7UpraNwY
         vMDx4vd33J2e+KHm09VBN6Z3Sfpbsfuq1SPGP82CjsJLUDcKYDbjv4osGCakFI5lN5Iv
         RJVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796053603; x=1796658403;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ob3Oibo0VXohLyuh/Gwt7SYScMXtP/VlvpJiqod7hpg=;
        b=NUZ4mRt3XStpXuX2Kgf2N6sHaEmaNPNMAiniC36MvpIUHkXW+PK45dSh2kdzA6Mria
         tre8nFlX2U0U+E12jJ6JJnwdgjsyPa2E8WhD35SDxj+YmQTJvoPLoqFZtw8+1HZJZIjL
         +VG9TtktjonAJEMk2sKniYyfTN0DWlzZXcvRmLw+zi9kU23Ry1pf5dfXn02gQhT9hP3Q
         C+NYfxaAtcQfoTsM4J6VKAfZXQ5qUWFW8ctUFxwUpI98Jr5iPGKfhs87z9tkar8YWWXe
         TqpeefMQoOx0UzxaXreFDr7oiR7hM1Ac77gtn8+cHIbyTXhVxfy5t2L+rL0G+KhKUi3A
         EEPQ==
X-Forwarded-Encrypted: i=1; AL+hErEcPMiCS1NnOUbY/WFYcpbQK+foWZ5YJFKPBGdWJNxmzlZmXH78UpFyPXG1ps2BfOBEJqmTcg84nrXK4FlrEA==@lists.linux.dev
X-Gm-Message-State: APuU4Z8Vm/rQUeKGPjPXUmveSWkkUHFjZiVtNubqRYFmw1E9vuGPwP67
	N/VebocmwsGjVCG2lIYeZ9JeKpjGwJVPs9Fkdb0tHIZK9EomRkNUgTbI
X-Gm-Gg: AZFdTZcfUGr3psmUQCjEOkHmAAEHJJS+0nGxU0QDVjsTr+Pb+zlSjYl7vqcjGXOv8xG
	fWwOEuWBysNlGh2VgIQh8VxFrKqBTXMrXkc0LUumy2DdgveLGqIdfMhv6I/cG9AU66eZmLaQRD0
	mVaAxHnJHoF+7tBvO6aC/D33kJQaIOJvzrOqyBuFpxeCnE5G3iw8mpr/kvsw1Lmeseni5f7471E
	0RJ0FO/MxC2w7HzSZyIWus91LBKwVouC7itstDWCJUXDDi4taX+d8me6IeNCF0rwQbOYeoM+Q69
	ybjCLCSpgDPQ196Y81RJyoyz2VWqcLPt84S4bPpVGdZjI28QLll7M5YKkjB7QpHuA7bh7kRBPSG
	15lTa/C4loIYcfkel7sC74DA6orVSDYZIdd/rvYBJMGUgSmgxsrnjl/JBkabFSHapTQBmX5vF5E
	DirO5ElGt/ebDCjn7EK4deWIrQJmwMgOTLd0F2US8yjyRWuijGmCZjHVJQKq6D0Cn2BgZUgsedw
	dqXkBo1vmSWW4SScFqCLBJ0fmXD5tyLWprEAwXvzdjKvJLahuv/6F96RSzS+kKCthdNne9xUIp1
	875FV9MPeY9KjC85dGgA3XcWu9cGKDbILCnCi5YJEHERK7oUNF6orFcJ6FLUwnvscA479qj2m3D
	Au46SIA==
X-Received: by 2002:a05:6820:4dc2:b0:6f5:a844:b12 with SMTP id 006d021491bc7-71b327c8826mr24013192eaf.57.1796053602669;
        Mon, 30 Nov 2026 07:46:42 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:13::])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc60491337sm28183537fac.12.2026.11.30.07.46.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:46:42 -0800 (PST)
Date: Mon, 30 Nov 2026 07:46:41 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, 
	Kiryl Shutsemau <kas@kernel.org>, Manfred Spraul <manfred@colorfullife.com>, 
	Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>, Zi Yan <ziy@nvidia.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
	Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>, 
	Yang Shi <shy828301@gmail.com>, Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>, 
	David Stevens <stevensd@chromium.org>, Kefeng Wang <wangkefeng.wang@huawei.com>, 
	Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
	Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
	Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, Mel Gorman <mgorman@suse.de>, 
	Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
	Gerd Hoffmann <kraxel@redhat.com>, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
	Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
	Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>, 
	Hagen Paul Pfeifer <hagen@jauu.net>, James Bottomley <James.Bottomley@hansenpartnership.com>, 
	Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
	Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, Rakie Kim <rakie.kim@sk.com>, 
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, Chris Mason <mason@kernel.org>, 
	stable@vger.kernel.org
Subject: Re: [PATCH 24/32] mm/mempolicy: reject an empty set of allowed nodes
Message-ID: <aw2Z1UxMeHfx-BKb@devbig011.atn3.facebook.com>
Mail-Followup-To: "David Hildenbrand (Arm)" <david@kernel.org>, 
	Hugh Dickins <hughd@google.com>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, 
	Michal Hocko <mhocko@suse.com>, Kiryl Shutsemau <kas@kernel.org>, 
	Manfred Spraul <manfred@colorfullife.com>, Davidlohr Bueso <dave@stgolabs.net>, 
	Cyrill Gorcunov <gorcunov@gmail.com>, Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>, 
	Rik van Riel <riel@surriel.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
	Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>, 
	David Stevens <stevensd@chromium.org>, Kefeng Wang <wangkefeng.wang@huawei.com>, 
	Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
	Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
	Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, Mel Gorman <mgorman@suse.de>, 
	Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
	Gerd Hoffmann <kraxel@redhat.com>, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
	Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
	Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>, 
	Hagen Paul Pfeifer <hagen@jauu.net>, James Bottomley <James.Bottomley@hansenpartnership.com>, 
	Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
	Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, Rakie Kim <rakie.kim@sk.com>, 
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, Chris Mason <mason@kernel.org>, 
	stable@vger.kernel.org
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-24-f66094116801@kernel.org>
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
In-Reply-To: <20261129-fixes_core_3-v1-24-f66094116801@kernel.org>

On Sun, Nov 29, 2026 at 11:06:55AM +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> Installing a mempolicy with MPOL_F_RELATIVE_NODES can trigger a division
> by zero when racing with memory offlining. I managed to reproduce this
> in a small VM with excessive set_mempolicy() calls while offlining
> memory:
> 
>   Oops: divide error: 0000 [#1] SMP
>   RIP: 0010:bitmap_fold+0x43/0x60
>   Call Trace:
>    ? mpol_relative_nodemask+0x26/0x40
>    ? mpol_set_nodemask+0x43/0x90
>    ? do_set_mempolicy+0x5e/0xe0
>    ? __x64_sys_set_mempolicy+0x6c/0x80
> 
> mpol_set_nodemask() intersects current->mems_allowed with N_MEMORY, and
> mpol_relative_nodemask() folds the user's nodemask modulo the weight of
> the result.
> 
> If memory offlining just cleared the task's only allowed node in N_MEMORY,
> but cpuset did not update mems_allowed yet, the intersection is empty and
> nodes_fold() divides by zero.
> 
> do_mbind() and mpol_shared_policy_init() call mpol_set_nodemask() as
> well.
> 
> Let's fix it by failing with -EINVAL early if there is no allowed node
> with memory, just like ->create() would later fail for an empty nodemask.

Hi David, LGTM!

Reviewed-by: Joshua Hahn <joshua.hahnjy@gmail.com>

> The same division by zero was originally reported by syzkaller for
> mpol_rebind_mm() [1]. The discussion of Yury's fix attempt [2] also
> identified this path in mpol_set_nodemask() [3], but only the rebind
> path got fixed, by commit b983c5642638 ("cgroup/cpuset: rebind mm mempolicy
> to effective_mems, not mems_allowed").
> 
> This has low urgency, as it is extremely unlikely to hit in practice.
> 
> Fixes: 8fe23e057172 ("mm: clear node in N_HIGH_MEMORY and stop kswapd when all memory is offlined")
> Cc: stable@vger.kernel.org
> Reported-by: David Hildenbrand (Arm) <david@kernel.org>
> Closes: https://lore.kernel.org/all/fe33c767-ea11-43e2-8732-f752c9c1205c@kernel.org/ [3]
> Link: https://lore.kernel.org/all/CA+0ovCgxbZkXa+OU8w3s84R3KNPNxxRfmsNR-udh+afQBbGNmw@mail.gmail.com/ [1]
> Link: https://lore.kernel.org/all/20260528190337.878027-1-ynorov@nvidia.com/ [2]
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: update description and comment; add reproduction details ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---
>  mm/mempolicy.c | 10 +++++++---
>  1 file changed, 7 insertions(+), 3 deletions(-)
> 
> diff --git a/mm/mempolicy.c b/mm/mempolicy.c
> index 1f68a463b3bc7..746fd0a137515 100644
> --- a/mm/mempolicy.c
> +++ b/mm/mempolicy.c
> @@ -491,9 +491,13 @@ static int mpol_set_nodemask(struct mempolicy *pol,
>  	if (!pol || pol->mode == MPOL_LOCAL)
>  		return 0;
>  
> -	/* Check N_MEMORY */
> -	nodes_and(nsc->mask1,
> -		  cpuset_current_mems_allowed, node_states[N_MEMORY]);
> +	/*
> +	 * If we just offlined the last memory on a node, it might be gone from
> +	 * N_MEMORY before cpuset updates mems_allowed. Just fail in that case.
> +	 */
> +	if (!nodes_and(nsc->mask1,
> +		       cpuset_current_mems_allowed, node_states[N_MEMORY]))
> +		return -EINVAL;
>  
>  	VM_BUG_ON(!nodes);
>  
> 
> -- 
> 2.56.1
> 
