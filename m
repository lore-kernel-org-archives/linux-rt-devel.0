Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795987666;
	b=VeUcDU1ooqYzkcYYbTkvjYoNGxyY6/H9kfIQJE13LBySndZ34HpSxtFEaWfJdO6TLL/r
	 bRh4L47E9khRLYECmxIhU4VW+5Vst6w3X9o5ceQDiSwHUk+T5LftkrNrONkpDt90xeE8e
	 NuutYAiSYej5TQUS5dW3CmYWzkwnJ0Ra/zdMCzQZIfjvgMi2JVyikOHGSD/Pc9Z5WVxvK
	 TwTS09Ac9dgI6PixmbZpc9OUOb8Tam15SEnJChHPTan9IZzpPO+UX2/7VFtG2OtsEmw4U
	 NT0VOpDewrL5d+7TmIpG6E47AiupamT/JC5DEOdyG9SAVdJZFDSyAPM/rjG7+pTV+xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795987666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=o/t/0vOTfQke3VZjGdsG5gFXl3A1Ci3/GF7SQb4B+j4=;
	b=P3H+K7F/MWu7nJhkhcy5kE2AjPWP3ZhuMq6MkbroqhAMBWNUDRSFzzax2tXCgByksHJH
	 uemxpCdw5JcVX87uhb9aC9qX0NVMwsYC2yHKhAyN6uV5W+mDmt//RAZ+/tWkLBCSLf7G8
	 xhTMVzDb35LEQdeu2tKMW10g8c7N/pgzC33OBm20wu6SleLIxz8q1KjqwjmzZa0XD4XMr
	 w0zg7tAgWLf3x02ug3RqKvpsMBb6Nb/nNZp8ZATBmywT23cspaw/4MClSQk2wUdUtlPJb
	 entzXB+a026pz0MBNzhUUqeyjWXskWASgGYOHl/gYAe8vL92XwibKnM6lrCdyMyakXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AjvbHKjO;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A03E606A33D
	for <linux-rt-devel@lists.linux.dev>; Sun, 29 Nov 2026 21:27:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A03E606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AjvbHKjO
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so6160545f8f.2
        for <linux-rt-devel@lists.linux.dev>; Sun, 29 Nov 2026 13:27:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795987664; x=1796592464; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o/t/0vOTfQke3VZjGdsG5gFXl3A1Ci3/GF7SQb4B+j4=;
        b=AjvbHKjOAaGRWAngykx0dv0Sex7LZ0GV9xPTvXv95F/Ckk5gLYFH3qpQROkIXmoe7R
         LmB2NGL6I8aeC9cgn40TpSEDywmDGVcSplnOopZ1N3LGbSE+ALrJatpUfI/pIiz5Sve9
         bFjn3wXOv/tRJEYvdCZde9Fl1hlFKLU3/cAeHF80iINtKvmNG5+Pa/XgRbelNCfuWW15
         pXRiPLpuCKCDMVp0wC6UDGaocCsDUEAqlpmjlrtA4honuz+8zGan3aKjPugrbViVf9iN
         e8giwqatHkzovIioxqL7bn0pDq11VzsSEBiFaVJBjC3TdgusLlS3DyElG8cgA6SZrocE
         sV8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795987664; x=1796592464;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o/t/0vOTfQke3VZjGdsG5gFXl3A1Ci3/GF7SQb4B+j4=;
        b=JoUPbakNrPMzS20e/sKoumjgKc48qUti8HQVq+Wp/W1TWyU9A0K3KdZ4Nxaf0rmKbQ
         CR1ehMaUMwWcwuHq8cz17O1rbl74R0o62DAksdy+Qb673149ewOPw4Rv8b97cJGTJ7OZ
         /MGGtO0dVYv/uLpYv/wrL5/3pxDrBIj4sVnQEEKZuPdD2Sj+f+3vVIA84M1vypom6xfA
         CifluGJJLw+j2K0QRe5IwS9crbGoHrrW2bsQUyLL+6jy/UJqiHH2ADnWwrcyn+yaAIkt
         YXePFMev+TV+AsO6QaggV/5lDDta79sG+xHdDm1k3ZhUCu89Oy4faKoyqhKt6cLLVqy9
         6Abg==
X-Forwarded-Encrypted: i=1; AL+hErHg2pqIinzMacFSovkdur0sjloPbZqNUeHLDwyy5nqD8E8BxJHE15P3pV5It01GSfbMA/lUWONgFboaxEdXdA==@lists.linux.dev
X-Gm-Message-State: APuU4Z9pEKlOCh6Qcob1tXIjmd4Zy6o8/FgkwNrNZQkxt6qAExwGYNz2
	rQPLw4+4jAEZXuon2oxb0p8dd7Glc3rHECZCRkdbHLBcL5QB16ApSnBj
X-Gm-Gg: AZFdTZfINiQVmksw5In+EuKbWcLOjxga2Lj2ZV/wAagOk9ozQ8RxlG1kvjO5lGmUw2A
	EFkDqpgYJIA6/sVVL2Y4ujcCCgdOs/pSanMr6iIryKPdpqfwlK+u4e3syWoeMyzT4Zwui7ewba5
	G25e87HquzxNEF+1f96Prljv78nTnh+pdR9aXi/XcF7ib6j8gBmsuBpSnoQcGKdlaGvUaMsfEYg
	rjDsGFM8PtFTHj7/oHSTkmFlEVgOcBHpCAA5lYXGCyH8MhNplv2JvCrfhu5uBtSR5jhBQdsxj07
	++0Ntd2o9bsesPy59FKhKylqVGcZOtjIeXG4DFF0IPdY1YW8nPWBXvoHhkupHflN0Cp/SrxltJQ
	M454PzM9jLLAAHRhkzwjxND4/sN8YoLPTj3pMvcbqNGafybpRUPibX6LBrnrqpLw+MjT9KjSPZc
	igmgbXNrDZEGva3FRLQO6QNT3qsYtadIcpazl0rKTik/dZh06k5b/WE8K7hCu4+eBCzuPFsOZ8h
	bWZER9BNJl7KVGVMSZqSMVb4rgV8t82yCJ1q7Z/5PguWFAbfW517XsfvCDIzdjYt7+B69LOSW9G
	cksXRLTeaqJxuryWmsoBM5pm
X-Received: by 2002:a05:6000:26ca:b0:4a7:1fca:e52b with SMTP id ffacd0b85a97d-4abb0e469damr64381801f8f.19.1795987663566;
        Sun, 29 Nov 2026 13:27:43 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm69370543f8f.24.2026.11.29.13.27.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 13:27:43 -0800 (PST)
Message-ID: <2057c2e3-a564-4703-ab24-f3b90c5ce3a6@gmail.com>
Date: Sun, 29 Nov 2026 22:27:39 +0100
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
Subject: Re: [PATCH 25/32] mm/mempolicy: don't wait for mems_allowed_seq in
 kmalloc_nolock()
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
 <20261129-fixes_core_3-v1-25-f66094116801@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261129-fixes_core_3-v1-25-f66094116801@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/29/26 11:06 AM, David Hildenbrand (Arm) wrote:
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
> This has low urgency, as it requires a BPF program to allocate with
> kmalloc_nolock() while the task's mems_allowed are being updated.
> 
> Fixes: af92793e52c3 ("slab: Introduce kmalloc_nolock() and kfree_nolock().")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
