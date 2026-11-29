Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795981628;
	b=vufyFUzdEerpDpDmO+plAUhFJ/OJugQyw2ZUGlw1D6ajSgwveEjPSAKidr+9ZQy23ZPR
	 xucXarp5sa2XzzqYOO4xrviQFTOu19o2ZLSfObIIvWn8cYwCC0omkc5zNsp6RA/59e6/e
	 BFbqUGeGIEd9u/HaagfemA+OLQIOL3MUjNzY74dFPtPgPRsLpA0OFgCOauJ9lGtm32yta
	 2mXyx4heihPfALUZ5YurhhndyKigThpP7Yri/F6M8Bot6TE8i7YJPkwo3kCXQ9e065n7J
	 QKfxpIep90nWYm2KB2ebWHXxAdELWcC6H2C+zLE4XCKLTPa5VWnjjFKnFkPLmA550kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795981628;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=aHsnc2BjhZGn+bM57eTJQD/5QDT5VlnlJgB6tACww90=;
	b=OD8rVW3o2cgSh1L4UVUO1rdTewffg96jwlnq1HJmXhTF60fyOQIKV7eOx/oB+D7sbnyj
	 knmWkrPrHcwB3ZdUkU4KF3eIM1WyxxO1BLtnDsm6n65Vyc/uVkOL1rSuVxakILuQJ6jOx
	 Vht+EZYlwS1U4kke5cQaEMOGcYtRghx4WRg9sfhWS9WU8ypXBoml+8KuGld4+bg/HdYHu
	 /zB5FBCaIxxjF/bR3dcYkP4nTjO/b9+nxHZCe0KzFhpFA1N/WWQhMqJS1XXvLaNL7AcnB
	 oSA/+jYb4iMwkWbvQOj7EPRuFC50KKtMMLQ/Wwi0gYeXgQwvno3/BLnGmyANhIYGpFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w3f+2BYF;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAD16606A323
	for <linux-rt-devel@lists.linux.dev>; Sun, 29 Nov 2026 19:47:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAD16606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w3f+2BYF
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so94300725e9.3
        for <linux-rt-devel@lists.linux.dev>; Sun, 29 Nov 2026 11:47:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795981626; x=1796586426; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aHsnc2BjhZGn+bM57eTJQD/5QDT5VlnlJgB6tACww90=;
        b=w3f+2BYFYblNY6gRhC7rtBiPfSSYzpbg0UwPKPerRDKOPY9xuJ4QpE80pvlqaNYCRR
         zMZAl+ZYeRzGyLEp9T5kiewRSsYjj2lZ3ZSKpS69jui93r/tdG9CkpxaZ5jjig2FUBFA
         42iPKSaK6e791NUmVxdGZ534oMucugK+syid68fy/R+UX0X5LKyuR5+4yUweYteKgOjx
         HfuFojdIO6OjWnDOKjqPPrr4lJd487ZHJF9O2gYoJOXqBEHaa1wFFdb+AVMwVPwVshRZ
         Zu9FA0V5FaKSwWtXB+PuDI0MGGoTFhzSaP6rSF8Csy3nLhmZrAXQ/8QaJ1eVqnlN7KJ2
         5abw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795981626; x=1796586426;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aHsnc2BjhZGn+bM57eTJQD/5QDT5VlnlJgB6tACww90=;
        b=GX+pHwtUr2doWzTFw3W56HvzgFshJUiiFDwo2tNPIZrYEhl4hLP88blaXYD0IRXjQz
         W0H7jtTIbY31JhrP3ajV+hUW/IOGz4hdXoGgh5NSMxoLBCdoHYOoqf8VllU+tDMHvwWT
         qTR0Y1fyNBaEky2jIV8bIBvwy+NJdrbsEM8CqS8XQtcrSnx6jk1ZKRsQACMxAkYd/YlS
         50gV1TveR5jOpWaD7tNzKvAKWTHyoNlQym/EYrzSlc8Rd+UOKvR1J3+hMyb68EadTqRX
         2pgrKmm6Gy5wuyDaiRQ0WcL7G+eXAUyLYdYq5LHhri5NXkcRx61ZzYpUgRcrGxNpAzqI
         y8kw==
X-Forwarded-Encrypted: i=1; AL+hErHugFaqm8tIFi8CncePqvMPKyyd0cnnT9TFo8gtltSB5GZ1aMYJEWw2v98GgqlmLWv5Th9Iftde714s/Oi0hQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z+l2xmcwJ6zOh2uHszjsWZ6ttcU6UpIabz/H9mglctTf1cZ9yM5
	DwqIcJgmTKY153Q3IEGTNJFxoGyJ4rCbzCZucrBXTDtWRfzK+rOWGCfF
X-Gm-Gg: AZFdTZduNRd6NQcExWAXJ65KRjoI/DHveDQA5R9hVA/f9I8uyAQELa0TRXnQOCoWNUI
	67iarp29Txxj8U238ZWUg2A56ehcMnfRRdGas6NCBtX6O2GwGlG9ZJwJTZ488vNI+361hJCJGJv
	U8x2AecfWMfQnInN/LSW7vXfErqX2PwVS1vZEDt/CO6PxFlqIPByp233ijJnARXEl+gVLvXIpZz
	d/TJfVT3Kq0uMq/UbR5gdt7kBgbnisqb6HmL3VhByVB3RVHulJkqXcO+3xcE+ALcOCNT3yEuCKd
	fLCiKXHsnYyzBzilmV1tJxty1hU7+MGVARqlcsbvi0w6ysKpTqj+f8bZ2uUGSJJNRGnM33a9jav
	D0XvtBQMdI2l3kYbX/tD9lYtviHko5E2NA3tFQDO5PvzHsB8zfVmJtKk5VUKTjXEg/Tj7D0GfaA
	qENh4eXiB9pNte7hbB3oExG/qtRZ9DDAXNcPLm7uvOKv6vwIFJcp/iaK0Tsd3ajqi96gKNeulBz
	BfeiKM105sxJLPGdGrVFLvZzFNsu1gkXbXrxiH37VvDfM5JeF1F0a0r68nr01IuM+8fg2r8LGKd
	R1OE36eVJ2bS8CP0MstwcAPb
X-Received: by 2002:a05:600c:34d0:b0:4bb:6a5a:7839 with SMTP id 5b1f17b1804b1-4bb889428eamr632363045e9.34.1795981626001;
        Sun, 29 Nov 2026 11:47:06 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853b216esm938688665e9.12.2026.11.29.11.47.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 11:47:05 -0800 (PST)
Message-ID: <5172b365-1e9f-45ee-a091-c5692c80b940@gmail.com>
Date: Sun, 29 Nov 2026 20:47:01 +0100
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
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Hugh Dickins <hughd@google.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Andrew Morton <akpm@linux-foundation.org>,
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
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261129-fixes_core_3-v1-3-f66094116801@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/29/26 11:06 AM, David Hildenbrand (Arm) wrote:
> While punching a shmem/tmpfs hole, regular page faults in the range wait
> for the hole punch to finish, but UFFDIO_COPY, UFFDIO_ZEROPAGE and
> UFFDIO_CONTINUE keep mapping pages into it. The hole punch must then
> repeatedly walk the file's VMAs to unmap these pages, while holding
> i_rwsem.
> 
> Consequently, punching a hole can become very slow if userfaultfd keeps
> filling the range, blocking other writers. Any user that can read the
> file can trigger that through a MAP_PRIVATE mapping and UFFDIO_CONTINUE.
> 
> Let's fix it by making UFFDIO_COPY, UFFDIO_ZEROPAGE and UFFDIO_CONTINUE
> return -EAGAIN when faults in the range are blocked, so user space can
> retry, instead of waiting in the uffd code.
> 

the -EAGAIN approach looks good to me.

[snip]

> +/* Disallow placing folios while hole-punch or a pin scan is in progress. */
> +static bool __shmem_faults_blocked(struct inode *inode, pgoff_t pgoff)

to me this reads weird. I would drop the pin scan part, since only the
hole punch sets ->waitq.

otherwise LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
