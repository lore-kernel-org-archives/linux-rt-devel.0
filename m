Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796247129;
	b=hbNkxjoIowhbpyV5QEGRqb1hZnDdus+4jgSYO3HPkXBbP7B/vZIk/COsMDT02m/jFg+E
	 Siy3NFyLKwt+fqKH0NwcAaNEmdibWf50a5TOiJxYJ3SJ73BntlQXGHzEKX4vbbgK2rxGT
	 Cz/MRiEo1GWv1Xus07nNyAFS1+lhYuSJ5gnLSCggJMwqsXcwm1Lcf/PlZ3vV5pvb+8W/Q
	 /uqdf0u0oEhkH+yOx7bpQt4ABAP/PJOhUZDKpuzJSHzBrdJlOxenvq1VoGyI2rdPMakMj
	 CrWHzIUpWmzGQOsAV4JIW+hCxv2v/8AVJ2j+WGCtXK0bkZzIgR/3x4PI/ClVT1AsTIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796247129;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=myfzqZ2seXR6+ItJ2FJ1MJOVvVVGEz3glby39JXdR7o=;
	b=tvrWrFUqw7pCNrjb6UF0YP7hQMMncGf0ff2GIG/IF1g6lPK497G4qxfz/cwo8oH4vTND
	 o3h5160zTbrdsuXMqsH90ZXwkEFz5cTmp4WDqbqG8B78ysoSRpkYyIR/7H+N8air1ZVHX
	 qwrf2QevqsAzkTk43mlmxZ4eqUTDnLC0MnnuYWsUE4bLwkDQ1u7pX1qwdBrCps9YhA/KF
	 eFIwdrghx5INp0ESzrNo0FDSuF1VE8R0w94q74ZUzeAH4JmuFn6d7NqCyTWlR9uc4a7Qt
	 tZO8JIIBElLH9xz4hZsyTAFWN7BK/9QVyGlT5ofZRNBbUkbA3gJx31Oqk594LAiWyrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b="ZVl/88lj";
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D68B606A6A0
	for <linux-rt-devel@lists.linux.dev>; Wed,  2 Dec 2026 21:32:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D68B606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=ZVl/88lj
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-55c5b6584ceso97876451cf.2
        for <linux-rt-devel@lists.linux.dev>; Wed, 02 Dec 2026 13:32:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796247128; x=1796851928; darn=lists.linux.dev;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=myfzqZ2seXR6+ItJ2FJ1MJOVvVVGEz3glby39JXdR7o=;
        b=ZVl/88ljWjhb3mEas9WsbDYursiAzWom//Ax4Gy8DWYtutZNjk/97CBE1SPVQEHzNB
         EKua6CWD38roBA0kmaa4niKterxaWIPisoEpuIP7MiJzOmvbrqKJLllTels751HqKd4F
         3GyegvE0QbV47cIFbhoptvtjk2bNO6NzNMEJv8dp4Wjbyx1qZ9hXlRXzQLasuRy8CZaZ
         M/BZowioL3tLWUawT9W1WDc/tCIXirOW4MZ0vEcCttOestmIn0eBD7rKhAtH0Xo94JJp
         GyNgb5AuLw8QKA5uJVJSSsJ6QZr0ZjkHm56EgTLQIFomfDEDzruyGWGHoQdNPRNMxvog
         bFXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796247128; x=1796851928;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=myfzqZ2seXR6+ItJ2FJ1MJOVvVVGEz3glby39JXdR7o=;
        b=FYOapanMXOWYO2oXUl79FqliQcn6ridTAiVUhXW2EB+2EmkCNxtvk/uicBzHTMEXfL
         7AaSF4ZLRvLmh3u0/QHbJONAFSeh+OCK6BRgr//ZvXv1WnsdUaG8gnY9Llcowrrr6/Hs
         wlE2ghy7TvUT2p5uS5+Jn21wBz21rIHTwZfD9W3gClnrRaoLgXXZR+vkLzTJbUIlY/3m
         8V1YtEFxeb3Ogyv/gduLLXgm4TmKyH99OLI57wdH2k3XN3qZP/kWx/J/j/m/B9OILkHJ
         BiLtXz3YEaPSBH/I9aMuFJRMm9h22FGtLC8/JmIU622xLoDvDVsDuJneJISTLsuePsAr
         hwPw==
X-Forwarded-Encrypted: i=1; AL+hErGB1dBPurneyOpOCAEPQOiKm1KybILtK1e5kqwC4L0+C/bOLw+tPO/vZAMhDPH19jfxjH1usijD8LBo5s5MWA==@lists.linux.dev
X-Gm-Message-State: APuU4Z8r6avvh1N9gSN032RRo7ACQJtDTE8uYxDqF6u1jAy+QDivlqTq
	Cyt8gx7pglJ0GRjie3WnaVmPnC8+sQS2AvSfgoLy3OPfXraCRSwiBLOU1ZXaPZuO+C4=
X-Gm-Gg: AZFdTZfwrz+0zAbnohfzU4qNbXBindw+Xf8Og98ZYcZ5aSIMXPy2zlrF1eR4U71Mpst
	JQyU2Opum9QpWL6o8brS6XeXIYrMOTjdN5AfSvQAFYUR4tgAcOrqlh2q14yUiIrirslJ4X6ImMm
	XxGwBryDblCYgk8KfaAc8GdNF7apkeBotr5skTj2bhpCFDWpNbDPcW1hvoTEjtLrYMXDIN61Nur
	WaTX3g5YuHEUMGZ0xI2orZ1oz3xF+MQlBgCpG5LpR+ObCXY1l735YdI/HPs6/oqOXcfd8W3NhVD
	hx602Q3CKULG+SKcVwSnw76QGfZNNuMLhuoQVt8CfFBACTYIDLSa6Ph3gdN2wCjsxB27o/fcGcE
	okk5u/N9yRhG6TdURdA10rFdRYRtiyH1bMaNh35n7sHwljUQCWzZHsYBaGUbclIHh8zBzJyUGY9
	IJVWpAS9WNyrg5ze6Ahb+WoyuQ3qpauSgXSG9GN+KMbnPW0rd3EiLjVw+reb80CryfePWLCpa/6
	OdK4CTnToNl4YUlNAucj7ecNW9IGcJb5iJbp1zxlexecKO6F+pzNU3snLmtz7Sm4MbhHbjAuOz0
	svTUyU/PKHwDGUSHxGS6JUg3OF1A87ROwBz01EVimXNFtUI7LiXwWE66Lof39jrTBD6F3MEb6rh
	m+c+FmB4=
X-Received: by 2002:a05:622a:178b:b0:532:f0a2:ef4 with SMTP id d75a77b69052e-55d769b8ec2mr873495081cf.26.1796247128102;
        Wed, 02 Dec 2026 13:32:08 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7888fb27sm341828301cf.25.2026.12.02.13.32.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:32:07 -0800 (PST)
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
Subject: Re: [PATCH 08/32] mm/khugepaged: flush file after unlocking folios
 in collapse_file()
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
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
In-Reply-To: <20261129-fixes_core_3-v1-8-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-8-f66094116801@kernel.org>
Date: Wed, 02 Dec 2026 16:32:05 -0500
Message-Id: <179624712584.2841792.3669492131184045443.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> collapse_file() calls filemap_flush() when it encounters a dirty folio in
> a file that is not open for writing. At that point, source folios earlier
> in the range are still locked. The writable-open check is racy: a writer
> can open the file after the check.
> 
> On ext4, the flush may need a journal handle, while EXT4_IOC_MOVE_EXT
> takes a journal handle before locking folios, and a journal commit blocks
> new handles while waiting for existing handles to be released.
> 
> Consequently, we can deadlock: collapse_file() waits for a handle, the
> commit waits for extent movement to finish, and extent movement waits for
> a source folio lock.
> 
> Let's fix it by deferring filemap_flush() until rollback has unlocked all
> source folios.
> 
> This has medium urgency, as it can deadlock ext4 in some scenarios.
> 
> Fixes: 75f360696ce9 ("mm/thp: flush file for !is_shmem PageDirty() case in collapse_file()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: rework code; simplify comments and description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

I wasn't actually able to reproduce this deadlock, but i was able to
confirm the dangerous ordering in a contrived test at least.  Were you
able to produce the deadlock yourself?

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

