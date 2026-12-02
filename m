Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796210763;
	b=UQqpdBbf7y1S9epH3VsTuIQjww8xHcQloTtiuNBtm+YEw1Pdwf/YhFnT4Cj+Mvp/6IKy
	 KDIPJ00ZsrPSJYyZhV0D6TqAxp7bThz+tHSsggQ/xLpu3cFJwXeoeEbgn5+UkkyRKUIJY
	 fBc59GX7aM2mItTmyxQEE8MmqlB3P3gUkC73zAph9sEeVhC1vsoG+2aME3S+jLV7r1yEA
	 T4Ey103kBuTs6l7dNZYDHn/dtx9MuKQo0uLjDsvis/DAfoZE/5nmNMonmGVe1D/lO9FaR
	 he0BE9e5z8FYH/ux/TFU/UDUPMqQ+ulWmpBqfPajligdLg5HkgDuy3rmKOnFTBAhXKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796210763;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=x4baiFFQZ+PMdJLcB/Dp8uFfMRQCVbl8S2ui6Rs/Kxc=;
	b=4NmS9lPWxzyEPeZ4JOnURz6ZXraIweip6scsNp7fLhk3MvZuCHeg2KznpkIJYi9beQpi
	 mfa5OizohwvJLVRTbeaQWUSLolFZWvPXG0ITVWd3McTWzruEZI6X5XU6QhA41z8ElBAen
	 uf0cA/xOcDT8PVJt0k89JlXizseyJcd/ZUcF+zIlBqo9n9ygRyQpcNQJz6MVMOEi2rx+s
	 5Vq1iLDurInsBevQrrfMWE+2ZvGGyAU37eNUJI90iFCefNqSchxOEnlzIzWDdiAIox0Y8
	 7R+mUGVIzfTDVVpc0/6nmsoGymDF6fUaLTkLr8llaLfvFg4iCt9Zp8zmEyhHAThqQgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=oEu+YjRT;
	arc=none smtp.remote-ip=115.124.30.111
Received: from out30-111.freemail.mail.aliyun.com (out30-111.freemail.mail.aliyun.com [115.124.30.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72467606A323
	for <linux-rt-devel@lists.linux.dev>; Wed,  2 Dec 2026 11:26:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72467606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=oEu+YjRT
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796210754; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=x4baiFFQZ+PMdJLcB/Dp8uFfMRQCVbl8S2ui6Rs/Kxc=;
	b=oEu+YjRT3XfUcayWxn+0sbBDDTUw2xsBPNy3oiZKgELVc0dANQgEJTKCFv++eO3ZUS0ZxmlX8gNClGzaitTDJg8DVid8Il0Tl9e5zoiux5WxNr0LCxNhp+fIMroGx0S1O/xuSaleS1Kj1Av73nVN2RRR+BqGDlBftsWDSaC8gFo=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R141e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam011083073210;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=82;SR=0;TI=SMTPD_---0XG9kMbG_1796210747;
Received: from 30.74.144.133(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XG9kMbG_1796210747 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 02 Dec 2026 19:25:50 +0800
Message-ID: <d8254720-b966-48ac-b9f9-3e5c75a609aa@linux.alibaba.com>
Date: Wed, 2 Dec 2026 19:25:47 +0800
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
Subject: Re: [PATCH 03/32] mm/shmem: reject userfaultfd fills during hole
 punch
To: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>,
 "David Hildenbrand (Arm)" <david@kernel.org>, Hugh Dickins
 <hughd@google.com>, Andrew Morton <akpm@linux-foundation.org>,
 Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>,
 Michal Hocko <mhocko@suse.com>, Kiryl Shutsemau <kas@kernel.org>,
 Manfred Spraul <manfred@colorfullife.com>,
 Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>,
 Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>,
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>,
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>,
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>,
 Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>,
 David Stevens <stevensd@chromium.org>,
 Kefeng Wang <wangkefeng.wang@huawei.com>, Alex Williamson
 <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>,
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>,
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>,
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>,
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>,
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Dave Airlie
 <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Hagen Paul Pfeifer <hagen@jauu.net>,
 James Bottomley <James.Bottomley@HansenPartnership.com>,
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>,
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>,
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>,
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>,
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>,
 Christoph Lameter <cl@gentwo.org>, Roman Gushchin
 <roman.gushchin@linux.dev>, Sebastian Andrzej Siewior
 <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>,
 Steven Rostedt <rostedt@goodmis.org>, Alexei Starovoitov <ast@kernel.org>,
 Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>,
 Shivank Garg <shivankg@amd.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>,
 stable@vger.kernel.org, Chris Mason <mason@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-3-f66094116801@kernel.org>
 <5172b365-1e9f-45ee-a091-c5692c80b940@gmail.com>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <5172b365-1e9f-45ee-a091-c5692c80b940@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 11/30/26 3:47 AM, Jose A. Perez de Azpillaga wrote:
> On 11/29/26 11:06 AM, David Hildenbrand (Arm) wrote:
>> While punching a shmem/tmpfs hole, regular page faults in the range wait
>> for the hole punch to finish, but UFFDIO_COPY, UFFDIO_ZEROPAGE and
>> UFFDIO_CONTINUE keep mapping pages into it. The hole punch must then
>> repeatedly walk the file's VMAs to unmap these pages, while holding
>> i_rwsem.
>>
>> Consequently, punching a hole can become very slow if userfaultfd keeps
>> filling the range, blocking other writers. Any user that can read the
>> file can trigger that through a MAP_PRIVATE mapping and UFFDIO_CONTINUE.
>>
>> Let's fix it by making UFFDIO_COPY, UFFDIO_ZEROPAGE and UFFDIO_CONTINUE
>> return -EAGAIN when faults in the range are blocked, so user space can
>> retry, instead of waiting in the uffd code.
>>
> 
> the -EAGAIN approach looks good to me.
> 
> [snip]
> 
>> +/* Disallow placing folios while hole-punch or a pin scan is in progress. */
>> +static bool __shmem_faults_blocked(struct inode *inode, pgoff_t pgoff)
> 
> to me this reads weird. I would drop the pin scan part, since only the
> hole punch sets ->waitq.

+1.

Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>

> otherwise LGTM:
> 
> Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>



