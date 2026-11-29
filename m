Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795985422;
	b=WNPP4lr9Y+/sdqDjgIf8AxM2YTpJA7omDBKik7QFckkxCgC93EICD4u2cQ55d9lG/plK
	 uRETt3iEOi7pXbIp4ySl3GavUiExbsS41K4m8foY0LOKyh+hbkA7AV09JeCUlrgCxR2Y0
	 7e8k2Acpwr9Z5Rd/mvEAu9iCpqFPqBEzGpVYKuhpEhdH4LsddIDRIpYLN/RP62grFE/Ii
	 whtkU9hCE/+tgP9Z4BEewGjimpGT+voeL8qXIzCytI2VAI7BJkCgsmbkYTmp/V0lyJ3o4
	 E3jQKyqHqNxiwjiJSteLSvphBogHERQPJrGJmcCT7En2rGhSKSFt4QwAJFYcOKjJ3uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795985422;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=rIVFcBVWHzmBKjJmlHw4Xft9KMriatAB3nThKox5rgQ=;
	b=uQI22fUCsAVUIL6o2qJ6A1le+2NLBCg3fkCJF5HWYleO+hFFiad2g+FVVVAcGr1SyRVM
	 tJTyCqGUpLmXrtRn2Yt/GFIv4vhJMNze1HDZmo1AhujsMHmS4TIvTC4kHWzpas4J68dif
	 e5T7lSfOEI+Va8W7FcJuJc2pDwaMM9Qy/vHq/+InzTI8kb2SBPriVSirkYYfDJ4rS9qnD
	 bvEsbXuAh3ek4LgDw0jLN3a23wf7lfH9wAXyXgZMKsjmSl2khLyZqOigbPBsrDtizcaUc
	 W4+7s8N+grOfehcuxMPWTTGM1nyDk1oZXWz5rvvFtCZEEPTHCbKTHO1xri9JThjRuew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gFnReXfB;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC2D9606A327
	for <linux-rt-devel@lists.linux.dev>; Sun, 29 Nov 2026 20:50:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC2D9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gFnReXfB
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a357b1c649so5555941f8f.3
        for <linux-rt-devel@lists.linux.dev>; Sun, 29 Nov 2026 12:50:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795985420; x=1796590220; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rIVFcBVWHzmBKjJmlHw4Xft9KMriatAB3nThKox5rgQ=;
        b=gFnReXfBDtXfh8vcs4AiBSVSH2IbZKd6j/b7jg0GOnI8mTl18QDB6Ix67iLBE2R+Mu
         RPQ55HxT7e4RtTNcFCpbmF9cUROHctuI68I17b83OVAs0AxTsyFK/lzzzZcpqenfP0G/
         z0YqGTGK+LEEpobqzP97gZ08+Uv4gFrvOuqJvIuGh/rjxiCgdZbM72pgpBxFh9IG82JS
         gYtUk/f0A+wd29JrHVOxqQ3oxqkDl1qcbZekR9WiB9t9OgpG5s3kUE1tHe4I2o45rIxa
         077GYBKsyV1XOEEkfIScHy0kpuOV93dBK2PNmsdH7pYWwJupF71ia4OP29nMb/O/jdOw
         fK2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795985420; x=1796590220;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rIVFcBVWHzmBKjJmlHw4Xft9KMriatAB3nThKox5rgQ=;
        b=nPsYThYy87xwR+4wCFh1lMGAd57ZGEXiBsPa+cTfXt5MnJcC/T+ZOAlbyNwvyCitPI
         f7ep3Kz+lqdfEo/P+k81LQWMOo/UL33ouy2OtdZhD8VuCs5ioLlugg1ek/y3Uwt+12yp
         M+sJy9WC9IfRF++CTlbnIplh6Mm9qMhK03uBp1hKONPdzvWR2nnq4QG2M6ug744lKJX/
         wx0CU7liXzLSkzahjkwjlnlUPErlEGNwMJ2W4wEns4VspFogFNzsDp9Z1eDBoZUNsZy0
         x4VOYE/hNtzc6ADucxr11SZM0ImhEhr98zSJjUu0UcDhdbaVqh2YCscKNdLp6a/ULZZM
         iH3g==
X-Forwarded-Encrypted: i=1; AL+hErG8WNCKDOJVSP5R/fS6rTWwQGA/yVVMIkzY1NKsce402XCSCPclcBU5UqI+yso84ls0vm4lvl00M87TYMhw5w==@lists.linux.dev
X-Gm-Message-State: APuU4Z+8lMIW6wOtH7Ps1Kq+9z9FU7sOts5h3exaHsHHD+31mtOUWLBv
	DxmLQGCESKOWYP9kQFgMHwHYMkUo9DGXB6oJquI05jhDMlNoYKPnroum
X-Gm-Gg: AZFdTZfeqgRPn5Kz6H5XXSUb95RB1swC0zQhNrWG0oQlhcqswYqN28enRNlP5TBijXz
	u8YnxvTtH0JlV7dZqpwgL3WPwrIYm7YDU9c4Mst/Z7fRAp6ZvgCF2DwRD8c6FEkbUoasNnhtyfm
	2pZFkAft0SeoK4q3iI+S0kLeQ1hAWhlRWUrtpjJ98bx/hntGcjtOdG0JdDuPxvx3dXInXYoDhBj
	4CTOS7WWYoio1PPBShcl6Dbh/g+m20kwFhiLZ8cieE7P2uv/+/+53gRqMkhQHR8xcBIWU5tDzTM
	enY/uqu7HxOeBoT8M2fF0zxW1ApbiaLF2n+MW0f7bmx3YYl0Io6FfW98LDpEKw+0BmnZA5/H4R2
	25zuakgvd4wKOPwmLygq+Mx2Q2kZ55jysxAJf7calMr09qwTQczB5vNNzWTn9Cne+yXeFT/dHjy
	UnwyEgjA6tAHdP5ScXZbdRotdke3gXzVqLeHJC18+5OwKWb0tX0rrY+XB2o26oG+GPhn7EtBO+w
	XXcoGyiadXywcWEYlo4Spe4xq4FSSMGEM4ntx4XSgqBaKjclPU4Pu3ZQ8c/LcTdr1ovtjK03MU5
	sXuZ9uhVq5LdV6vQ+CT9NJ06
X-Received: by 2002:a5d:5e02:0:b0:493:1004:96f7 with SMTP id ffacd0b85a97d-4abb4c7aa66mr50775423f8f.54.1795985420122;
        Sun, 29 Nov 2026 12:50:20 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe48sm55034956f8f.23.2026.11.29.12.50.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 12:50:18 -0800 (PST)
Message-ID: <766c753b-0fe1-4bb6-81c3-0601e59177ea@gmail.com>
Date: Sun, 29 Nov 2026 21:50:14 +0100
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
Subject: Re: [PATCH 17/32] mm/memory: drop the swap device ref before
 do_wp_page()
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
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-17-f66094116801@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261129-fixes_core_3-v1-17-f66094116801@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/29/26 11:06 AM, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> swapoff kills si->users and waits for the last put_swap_device() with
> wait_for_completion(). do_swap_page() currently holds its reference to the
> swap device until it returns to the caller. If it ends up calling into
> do_wp_page() and triggers uffd-wp, we will sleep in handle_userfault()
> until the user space handler has processed the event and woken up the
> thread:
> 
>     do_swap_page()                 swapoff
>     ==============                 =======
>     get_swap_device()
>     set_ptes()
>     folio_unlock()
>     do_wp_page()
>       handle_userfault()
>         schedule()
>                                    try_to_unuse() returns 0
>                                    percpu_ref_kill(&p->users)
>                                    wait_for_completion(&p->comp)
>     put_swap_device()
> 
> Consequently, swapoff hangs until the user space handler resolves the
> fault.
> 
> Let's fix it by dropping the swap device reference before calling
> do_wp_page().
> 
> This has medium urgency, as an unprivileged process can make swapoff hang
> for as long as it likes, using a UFFD_USER_MODE_ONLY userfaultfd.
> 
> Fixes: 2799e77529c2 ("swap: fix do_swap_page() race with swapoff")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: minor code cleanups, adjust comment and description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>


-- 
cheers,
jose a. p-a
