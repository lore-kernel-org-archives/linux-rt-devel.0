Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062449;
	b=T6jkFh4mdavuCJHB2k2BEEPwKki+AyN6a7wWnY6ujQ8VEJ6gld2+lPE4ghgJbEtKyuL/
	 nA6E5H5qn+JS4GXwO20gIC0xxckXWriQdX4h15qgl6lA2WC02MzgZw5rXCI2m7LJQLGaQ
	 KeXHqTCy2AHSkf2DRfPBPTJZK3yzRU8JwT2VXK4pfNa7dszpJirPK/oLx1omwuage+U/Z
	 LtJlNRXxrCxaSO6StaRDdDn8rdcoYPtLXkODB2L+bej1nUudH1bRbsmzNFiefJLEJEimy
	 +pbIA82GAQDUNKPtJqJAczfOE+PgRLh6JMhDBCUjvDSED36gTxz/MaEf5gh7LAVwjjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062449;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=vJIYckdDX3+h/32Lg6ZgofafJlFz0D8myHQvf+tGp8I=;
	b=lns3Y0USOSRadssDJLoF8WwHmc1NPhEIrtHNmrfvuPUuxcRbxQdCeAZuaFRAnIZblA44
	 xz5F3KR4NhM55oblySTXV4EJth3I2D+2woPrzDhnY8NdsptFvysHv32rYxAebVNTKrdxP
	 YSEolKYwbTTCgesOmV0WnymYDxrU4gCgLBOKuq3jCBmpuRlepDBVP1AvMvFg6uq2+eX01
	 2LzLKuIbO6z+byuPCdD09I57WSmZ4U3YmHdU19qZD8GY6sM+f9bAP+66bzA6tJQIWku/L
	 BY47RRGRMMIXCX2kYG/QLn+6QdDRokzqSIIWYs4tMkOUhYaNjq2ETu60FcKusrk6duA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b="t/bkatHi";
	arc=none smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 537F8606A33B
	for <linux-rt-devel@lists.linux.dev>; Mon, 30 Nov 2026 18:14:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 537F8606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=t/bkatHi
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-92125687442so105766716d6.2
        for <linux-rt-devel@lists.linux.dev>; Mon, 30 Nov 2026 10:14:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796062447; x=1796667247; darn=lists.linux.dev;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vJIYckdDX3+h/32Lg6ZgofafJlFz0D8myHQvf+tGp8I=;
        b=t/bkatHipIn02Bk7mCMA9U6tyamgtRz+LFdXgTxgWDkNDNe54e7HE2DR7jOVGd/W3v
         YMT5osuH2YsebW4TR47tERTBWu2b4nBHTha0iNdYzx4nd69RW4muQ7MpdhxntSt5jQNL
         JFtONIjKVMTNXP50kKvaRFASa8gtVwYlPp+mgObkdcYN2jqpeE8QjlzwirQZ8rQJKhMk
         KzXyCf/6DVAn9E9ATBnXwatPJ5f9/wQqrVzeCMzIh/vRA0+idls3C+wE2NCw3LzjA18h
         FVhScmrYlcnB4aAjvfPTIAm5t3pIIL8ZQqY1Wnepb3v+ckb3mKMoMy7bzquwEDDm7T9J
         Jw2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062447; x=1796667247;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vJIYckdDX3+h/32Lg6ZgofafJlFz0D8myHQvf+tGp8I=;
        b=KsmNw+QOlxSxvMOfQNUZOIlRCGRHRlCXyz/PEYrjD1b+dZcpUWr43KDWQQ9aoRe19L
         iGSPZdq2ePCfKxXhdQSboLzCgL4qKck5tvinIak2f4GkpMfia1QKtFHPIWtEzraThElL
         88vPxcpq8UJy1wh7e2PK3RONE814ntSZrqep4r7zF4fB2A/ML3dJEmDM2DfYyDHkuOVD
         gkZj9RplrWMiQCcuJhL8clP6qqJeDvj8BGYc5AhSrm10xYFbFKK6hE92I0359aJu6b+H
         GSeIM2BkagF62fI/VWLcW87li2Q7z7U6kfO04veexp7QlFruvSCXU5/hnGATxM0OqP20
         dJFA==
X-Forwarded-Encrypted: i=1; AL+hErH0OQ+qrHMF2unge/QcCk6/CpxJ0WZu6H5FkN9Ciz7Ej+czS089RDzJ/E/ryxZd4wkFA1hf995y9z0LCyRjpw==@lists.linux.dev
X-Gm-Message-State: APuU4Z+nt0JPuwQJsSoih1weOe8Zy0WVnJvQLEQ4LzKQDYYNkRlkldoc
	YqcWx893UfhUPCgWTy2enEwLlfSS3NFdAMnsS1IlZRHGAOEgu0VFHMc+yA0pPpEvLRo=
X-Gm-Gg: AZFdTZenrsRq2piijewdIWtEQup1mlT9I/gT9L0Jy1YcJxGEYHP2Ev6hMbuwEPujM33
	sq+OVNhnZ5kIsoZ+hte2Gaxx5mJpevEWQ8DnymuTU/lXgLfHaJ/DzT05z15NIPAN2Bbsu03frfg
	QPQxaO8rXoIN+nTaz7AEtAyE1mN2Sdb4dH7NtosFQnJ6dC+wSSaOaPP4Hv2XGPK0REwcjkYIfaB
	M0GwkudhPzpkFPny+KsGHB9qR8IfKhMSzrwaiAdMwurbSg+NCD+GuSWs63PCnJNXRxLRIbiv/bZ
	N6Ir1VNqHp/giwTeRJJ6C8Nr/8lfmogcWgjePn3MGOa81We51GZ+2wG2qD1mYyF8IcJXAqSvlL5
	L8nctpeja1wW4cTlKH/l5TJJBPg+JfhEl8tg2mte08sej77pCrESVRkOK3orB34p2/3h4gY17FC
	2U9EzMu20dXXuwymLnsOj4Ml5g5NQkNC2tZ0QOEm5YIEPx1OHL5szsre0Pz+I2dohf8a7O6nnF0
	otRoBcUVRNzdk31pcn95vt/rbBb2ZDoA89cP4dvUtjyJaWHcI8dunkby08Hx+c8FCBnDjq1Qs7j
	qVlmGftt0MXymrcDHDIPVKfVN75aiAcZr6cgPju8tOjue3LkZ3KQknxuiqkXj3DGkErYQoTJVtA
	ZmymGRTWyYrFh4dCNh5V7PqYzdhGv6Q==
X-Received: by 2002:a05:6214:8622:b0:921:7b03:3fa2 with SMTP id 6a1803df08f44-9217b0344e2mr331996596d6.55.1796062446965;
        Mon, 30 Nov 2026 10:14:06 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134bfe82dsm298696636d6.0.2026.11.30.10.14.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:14:06 -0800 (PST)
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
Subject: Re: [PATCH 23/32] mm/mempolicy: check access under
 exec_update_lock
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
 Chris Mason <mason@kernel.org>, Oleg Nesterov <oleg@redhat.com>
In-Reply-To: <20261129-fixes_core_3-v1-23-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-23-f66094116801@kernel.org>
Date: Mon, 30 Nov 2026 13:14:04 -0500
Message-Id: <179606244459.412063.15223256711330589043.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> The access check in migrate_pages() can race with concurrent execve(): if
> the target task execs a setuid binary, migrate_pages() can migrate the
> pages of the new mm, which the checks would otherwise deny. The impact
> is limited, but we should just handle it consistently.
> 
> kernel_migrate_pages() calls ptrace_may_access() on the target and takes
> its mm with get_task_mm() later, so the credentials that the check sees
> have to belong to that mm. execve() replaces the mm in exec_mmap() and
> the credentials in commit_creds(), and holds signal->exec_update_lock
> for writing across both.
> 
> Let's fix it by holding the target's exec_update_lock for reading until
> we have grabbed the mm, as move_pages() does ever since
> commit 13f77972b94c ("mm/migrate: find_mm_struct: fix race between
> security checks and suid exec").
> 
> Regarding dropping the RCU read lock earlier, as explained by Oleg:
> 
>   "kernel_migrate_pages() calls ptrace_may_access() under rcu_read_lock()
>   for no reason. This is a leftover from before the commit 313674661925
>   ("Unify migrate_pages and move_pages access checks"), where
>   rcu_read_lock() was needed to protect __task_cred(task).
> 
>   So we can drop the RCU lock right after get_task_struct()."
> 
> Waiting for concurrent execve() is not really relevant, and move_pages()
> already does the same.
> 
> This has low urgency, as the impact is limited. No need to CC stable.
> 
> Fixes: 313674661925 ("Unify migrate_pages and move_pages access checks")
> Reported-by: Oleg Nesterov <oleg@redhat.com>
> Closes: https://lore.kernel.org/r/ahMt6xyUNnacZU8-@redhat.com
> Suggested-by: Oleg Nesterov <oleg@redhat.com>
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: simplify description and comment ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Acked-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

