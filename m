Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796190742;
	b=vLco3HHzz4er3/taLydmvGyVNdPUaL8Y29m17Mm10p0aX2kOggkqhWXESW5lAa+T9tD5
	 SzRlKikeaK6JcpjBw7wEjMe/mugglz/g3NojZfaZeoO0C8CS5Ofj7weRcFb87sIP3wths
	 CT1LTW3OPIqRqJo776MFmdXHytK0hU13v74YHR/0pThWft7BUMfwEBh9+ePTcYHghI5yg
	 cw9et4RZJ5Z/Enhh2IaLdGqgcmxEaffO0JTELTkmI8eArBKMuPpbOfhSJ20UMjkKCDk2c
	 arYQvdMoASW46Nm3YleZ6yqmMQBLc7Spp8/Z3fsvW4J4x4/PeAGCjynOe8/MMJ/+0aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796190742;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=D/3iPfUBJ9Rx0Z7IQs5t98wpsQCkB0muBdCTGnjJDZE=;
	b=bbWC1C82AOgeLXCugmQ5PEJ/0j9WQgq74aj2xrE1UndvVrx8lF5T+KlC4NUrWVfKE5xA
	 J44gFupKaVqyDQwjRsp8tCdhgl8q8zqjuKHqPpmIhSmjbq1dOu5+XsSdQnjOlDSB3ZBdG
	 VdCHT851+CYSYSzwrEJHqRf/RxpSlH1jHf8wpVZ/SZAjQAerCOlN+NgZu92uQXHlFa/Wt
	 Uotvz3egHfDOBHSFc0lRnCGC0FgrmQlYbxNPUcrJcqU58r2PK0ipu0nCcdtoMb2yEbgnQ
	 ytimekbuqtqOk8dzpiB/6nGFbWRus6EpGodrgjsxlqLAtJu97aIvCUCCy6NDJHrX59Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=TKfFGAOf;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46AEB606A323
	for <linux-rt-devel@lists.linux.dev>; Wed,  2 Dec 2026 05:52:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46AEB606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=TKfFGAOf
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-53664b4860bso135759241cf.1
        for <linux-rt-devel@lists.linux.dev>; Tue, 01 Dec 2026 21:52:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796190740; x=1796795540; darn=lists.linux.dev;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=D/3iPfUBJ9Rx0Z7IQs5t98wpsQCkB0muBdCTGnjJDZE=;
        b=TKfFGAOfa6JUR0hA6O1HAAam0PiJdBGigB2cXbq8n1CrMORuzxje6Y/M5Roe1Rhce9
         JkFTTylerJZtl/XcZqPCkAfmzRt29uqHrvHwu/fywLJKjklcRDG64ZbKsWgnwssB7Vtc
         re5xEtnMy74WCmlYVRWcT+3/TkOEtpLfj9g4m0s1sImU4Vf8m/HIFoRbmRNsRFkDeLZ0
         1R0agxANEvU86GplygmJLWp0rdoPTas8SXoT9q8zg5ExE9ym+vZOp2gWCOTwtTSbGO8P
         tOglmSG1YSbkDdVYT4dBYLapJdU3Jk8+9FfMDMbwjxAtvrMdYXaR07dmo/T2MYB07v6Y
         jJ0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796190740; x=1796795540;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D/3iPfUBJ9Rx0Z7IQs5t98wpsQCkB0muBdCTGnjJDZE=;
        b=Xmeudkl1zeCk//2jcGyZl5PAqGnEsVFNRrj1snxoOpT0MljBnRadJz8+HvL3m2wNrk
         bmHpPu1XvCx0NL4R60UnxJeS5h0NXsSM78wvmoCjbtPnMbnUq8h8fQGeNbgiqxWdiVnr
         V3gAu/bJN4a5eHssLqC0KchsVuQOk3mIPWjWqhq2zdQFwnzHMLL4FJibkjEb8UjOBmPn
         tKCfGd3ZyvQDPu1brJfR9VhTTLV0e3AWESqCmuB/J10gHii6pvu1eow+fi4JcZUKqXtO
         0ZYYeVC4Y9FLKTI5a54ogv7bAzbsYsx+0vr7/DcvtQjrEYvAUaDUe9RVrGWS/W5Fucby
         4jew==
X-Forwarded-Encrypted: i=1; AL+hErFNK54dv6gI9NLb6Qpjcr9nj4NI/b9peL7L/ortRd5Y7ws4v0NazMsgd//WcIrRiwMeF6d+wZakf39phvTsEA==@lists.linux.dev
X-Gm-Message-State: APuU4Z/7ciV6zgRgu+gtintvZb/1qLkGunTmisWt1lBuOHURl/dCPW0N
	lB/6n7/pMIi1dQhcExBL5l+P1z5ZfEz5lOLKAsdNzmDAlqm5rewB5TU012N7iHgzDno=
X-Gm-Gg: AZFdTZeZyA9SyNaSkbZPjnlq94LqhXK+tog06mRibztUyDIQnP+JMw84rTlbT000g0A
	wEOVaq+PLdVg/etG5LThRJXmBmBaOx95ZCqqLlZtw9p+pSzMmjQnH+HnRlGvBDVtBFppzpyLB+r
	jxYoxDjfhL18nOwbxrPmsg6ThHhBCBsPUytYrQYv1nHIeE2C3nd45FzJYoxNFLekmeN5ABpVbau
	Mi1veHljGE7nRSNefngop2JCcumnjUsfe8co3WUGcKT9v82uw9sl91tMQATjksAjBTADAGL7Js5
	+6cOFGd/jcmpe3cxt7ySLzWRf+U6lQD7MdZyGBbfM4hhdrQc9kMbnJIeukCPtq5dXR2iViNB9Oi
	8olATN4I2J45dU+DtOhQsBVYOCI1hJw6Ypp9ndbt1vu3akQpz6nTt2xWDZiyk7qK1dhPDWFWrzW
	yVS5HGtV68y1WzUJbYrxkpFpILhMQr41ROobDTWK/meSHh6UP2XSoy+MdHhwryrMEuNwe104g1w
	SYEY5syd428Skwmov1dxMNggVoqo84HtnEqp9CXMfPMgQsMiXwx3bEee5P1auuGaXrW6rcUgebi
	gVqtWLUi5z1ZPOAoXqAyT2/o0wnmELvZPn6AIyuWfPTEPgVXzgUhltapgU+HrhyG5tDwpGSsnDB
	PFiYXE1M=
X-Received: by 2002:a05:622a:22a9:b0:55d:2b01:4047 with SMTP id d75a77b69052e-55d76aa9838mr760721041cf.59.1796190740296;
        Tue, 01 Dec 2026 21:52:20 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7889ea4csm327952981cf.26.2026.12.01.21.52.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:52:19 -0800 (PST)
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
Subject: Re: [PATCH 19/32] mm/gup: check for fatal signals in
 memfd_pin_folios()
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Hugh Dickins <hughd@google.com>, 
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
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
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
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>, 
 James Bottomley <James.Bottomley@HansenPartnership.com>, 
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
In-Reply-To: <20261129-fixes_core_3-v1-19-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-19-f66094116801@kernel.org>
Date: Wed, 02 Dec 2026 00:52:17 -0500
Message-Id: <179619073763.1767256.8999634988260104802.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> memfd_pin_folios() retries on -EAGAIN until it can isolate all folios
> that are not longterm pinnable, which can take an unbounded time.
> 
> Consequently, as it never checks for fatal signals, UDMABUF_CREATE, for
> example, cannot be killed while it holds the inode lock of the memfd,
> blocking a fallocate() of the file.
> 
> Let's fix it by checking for fatal signals before each attempt, like
> __get_user_pages() does for __gup_longterm_locked().
> 
> This has medium urgency, as permanently failing isolation, as recently
> seen with hugetlb, makes the task hang forever.
> 
> Fixes: 89c1905d9c14 ("mm/gup: introduce memfd_pin_folios() for pinning memfd folios")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

