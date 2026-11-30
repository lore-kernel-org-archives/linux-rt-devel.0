Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062328;
	b=B5GHqZTQsFzvv+Ymp8hcJVQkemNPY1/pvfG3YZFJ+lQ/dqv7KJqoNFkRTN2LYTb/Sbpj
	 qDTKZziDCXgocAd4slb7trAQOtpOVVK4gU5FLEmsvP9syRok1atgkLjn2rACi0mHQthUT
	 JKWAnb5uteCNDDj0SW9nfDoBv1pFHndLLyApUnk6FjcwopdnXNjQs9p5zyu3joPxIOcRV
	 THWbPNVNoDcQXC7XTvR0g2zkbxhEe0MvFNwCZjOhJFjMk8n2tmjpwOfLSecaFYqoT9xFP
	 k93WoSCES/8p/+LQgxZMZOlhrfnm77IM1lEvSxAVlKrfJF9kFNha9adSKN5FMqr6K7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062328;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=cDA9KFxYrkVUtNueBT0ZhF3RHSpVtb9q1qDnDNHyEh4=;
	b=l8/9OGSb0GE0VWXKZhBMBbF456SrBCzFh4kudwmF90Y/wwULfs0Ka7DuEjbvJE3J4fXI
	 GUo47jWv+CBQOb1KbSgfZgwsXAop34PAOmvy7ihB8z4vIeAGM8oofUUwuTqIgz16B8OpF
	 hPfazYPMiWMPRPDdyvgMFaddSL4RcIQkwQDWlOjLsC/3bXgBD5M0kKE0DPSDice8uQJ0l
	 Zv1IYu4aUc4kro/uacgs1Exb/iSxB1PcvbzgfdGwcD9D4ssAo7YcNXLFIRbrIurVi+u5Y
	 8fRc7MvA+G25cS+JrkyHMfh2WtdLGJuPe+eJzwTRtlrwRSvEwZrqpRYCMm724R68WVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=eNp0p6Rf;
	arc=none smtp.remote-ip=209.85.221.173
Received: from mail-vk1-f173.google.com (mail-vk1-f173.google.com [209.85.221.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31F4A606A68B
	for <linux-rt-devel@lists.linux.dev>; Mon, 30 Nov 2026 18:12:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31F4A606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=eNp0p6Rf
Received: by mail-vk1-f173.google.com with SMTP id 71dfb90a1353d-5eaf169fe3dso3767758e0c.3
        for <linux-rt-devel@lists.linux.dev>; Mon, 30 Nov 2026 10:12:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796062327; x=1796667127; darn=lists.linux.dev;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cDA9KFxYrkVUtNueBT0ZhF3RHSpVtb9q1qDnDNHyEh4=;
        b=eNp0p6RfpR8WcGv8l3mrEIPDA1rqpmjkjnu6XecyKwFqlXbIAr9F2XsISL7znuCBoY
         c6KuQG3oCZ3D18bGbsJidkDwaYD1/h28sXwLpvGMnRB4T0s4iY0QQOpeLOhSKk/pD4xJ
         xgmnlA9YJShci7kIvKgqPqGJCStz91MFth/x/hcuHIyTRFG+IZpJGhzasnxbEkBMO5X3
         1rm3GzY6VJL6h3x9uHBMIIT/LWKratBmzcuJvsjWW2WQU7eSKRJuC86iHumswPQ4ybTZ
         QwdJDYHVo3/emF9W3Kw6KzX841mOc1wq9vGeCRy186PfuQ3D//gi2hiIOfoNi0aA3UkY
         Buig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062327; x=1796667127;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cDA9KFxYrkVUtNueBT0ZhF3RHSpVtb9q1qDnDNHyEh4=;
        b=Wb502gjA765eteZnnB9dnDHTVUwyN8+CreU+WCx+Iepq7hDUlKgvGpHp5MNGt+0ObD
         3MJDH4S4JVQEXy62jVQz0x4GbI0qiB0jVZ6bmYcBQuXs6AJil5LLlC7ExmH6evAJnynR
         53PI5i39VWDfP8ZkZmDys8Uc93EUy9EFeOoQP3jx5v41gDi6ewaZU58GTyVQx56VCsNJ
         lkEKFBG1WqOC9UtQprUJUQniejRWMCoxoGWeiQ7bcuYnhun+piu3wU9ZoNyad7+1BKkJ
         cnhEtfWjo1vAFPp1G/LB0f6jo8dJ+zaLfJjGWHyNYGR+3ipuMyLDKXUjYocLy5YVbry/
         Ijhg==
X-Forwarded-Encrypted: i=1; AL+hErEhjVpOH5BnheSJO4MaTxJU4eE9Sc+DqxWuxllyWd578k03Gu4d0F0esag8OlowtLkWCXQTunS//YylaIuGLw==@lists.linux.dev
X-Gm-Message-State: APuU4Z8D9IkcJsEiNS1/9OZSjcPoLoTLbWrsbGOlnb7SfD7SAyr/ZgqT
	HI89W842mc6KUVG0zZIQW59QVseyFi4o9uzunAsLBsnV9AmD7PnU1mSkBTowk8ykSTo=
X-Gm-Gg: AZFdTZfkXWcdz6uKqPxtzQqZFgVbXLuTlOiu2uHZW+zQSRY4tKAWa/WFqN/tORnZnD2
	y7oiGQiKaC77q+5qkuVx7BjyvZDdS3Al7tN/bpoAM6uFvAeS6TtSUbGslnI8D6bA7fCqDvAHSVY
	rH6qcO5vdfGvOhGJyM0LOfIzwqs/mgotFVmoxbmwSdJbfFqutgL4uEgfD9sJYI5LdKSqV2n2azn
	lI/D+DdQmUWds/zH5gGhlH8/rWwxizj01t7KpTvcIQB0hDx/+PZ5p3arqRq36mqypbAhGrp6B7d
	9YCVTpwwFRBJJMRoiaQGVvKDOprExjrnx/kd3mwihWz/kz8cF20wch8HDtdSWCHuLb1FuFmf+9z
	GORoHAk+DLyLm2tvCaHIsez5SBg7U9iur3sDIV1Pdytp56en2f3/afX7BU41nH2025nc2/KhS6t
	UKJhzPZmT/tKPwMcCc+wj2Y6T36EWJbqs4zCLp84TLIF6vAHjT4z6HrVHzRy60HDMw4zdKbp7wA
	gMAVoD3W9s5JAZWdQFXROBLhyEi33Rrn4eTIO5hUceKNKcrSgblplpnR4Sdm12wHYcCmmuF/Xm6
	JM9qjzCpCI55VD9QMeEWGLtDpz03Gcf5PPAX61259egjVWIb9o7RzE+4RjakWMG6vLSuu4cNcoW
	cHX2YHqg=
X-Received: by 2002:a05:6122:552:b0:5ce:d56f:efac with SMTP id 71dfb90a1353d-5ee8af6ef4bmr22545321e0c.21.1796062326379;
        Mon, 30 Nov 2026 10:12:06 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d78880604sm289690801cf.24.2026.11.30.10.12.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:12:05 -0800 (PST)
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
In-Reply-To: <20261129-fixes_core_3-v1-25-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-25-f66094116801@kernel.org>
Date: Mon, 30 Nov 2026 13:12:03 -0500
Message-Id: <179606232333.412063.9827468608746549903.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> kmalloc_nolock() must not wait for locks, including seqlocks.
> get_from_any_partial() therefore skips read_mems_allowed_begin() if
> spinning is not allowed.
> 
> However, with an MPOL_INTERLEAVE or MPOL_WEIGHTED_INTERLEAVE task policy,
> mempolicy_slab_node() calls interleave_nodes() or
> weighted_interleave_nodes(), which both spin on tsk->mems_allowed_seq
> since commit 274519ed414b ("mm/mempolicy: protect task interleave
> functions with tsk->mems_allowed_seq"). The same applies to
> apply_strict_numa_policy() with slab_strict_numa.
> 
> Consequently, a BPF program that allocates using kmalloc_nolock() within
> the write section of that seqcount, for example in
> cpuset_change_task_nodemask(), can deadlock. On PREEMPT_RT, waiting for
> the seqcount can then even sleep in atomic context.
> 
> Let's fix it by passing whether spinning is allowed to
> mempolicy_slab_node(), simply using the local node for interleave
> policies if disallowed.
> 
> While not perfect, it shouldn't matter in practice, is in line with
> !in_task() handling, and slab interleaving is best-effort either way,
> unless slab_strict_numa is set.
>

Should we just blanket ignore mempolicy when spinning is not allowed?
If another mempolicy gets added later we have moles to whack.

I think then this just becomes a slub.c-only change where we ignore
mempolicy is spinning isn't allowed and always prefer local.

That also makes the behavior consistent - no-spin = no policy.

-- 
~Gregory

