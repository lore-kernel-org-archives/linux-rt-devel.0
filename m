Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798006974;
	b=tMLraQolBVx1hmWc55B5M+WMgv6ToGj1kgFAugekdi+eEr6IzwIq3I8UjnjbIeYSGKH2
	 5u972L4hLHmNUDPJPw0/FUuxu6HgFXBBdsz8wIA3oVe7hlaNwW4tzCSNTXylnd4xhwiih
	 vgD+2PuosQjNrxlkXWKWvP1aRS3BRnwqDtgHNvaZwMPRx48ZfTSyTLvXmUR4FcLMnIcpI
	 2X1EcBDWLUGugwtLKH9NHHA7hbTjTD/oirhIorc3nPbvCER5aMLSG1tmbKcCGm2ck8nDx
	 ONpJdgoH0Z3230TyBhYKJeWdpII6RGBjXCEKMIeCutCqvCWpDYd2g/3oIewySiNqtGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798006974;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=/Ndf29FHPYCB2saBmqIaQTcKzxNOCCFvDUa5ulNoKcs=;
	b=gj3qUq1w2sOEku8IwuPdLYZ7VZz5aAmqaZioO0vcUra36lTo7dPqD8BZYCJS5zlrVRWT
	 RZlVsO8k+gZQOFkevSIsH46gkKyLmzxRyILkV6ZTFvYPBs+4cl9HZpXqdpiQCgtXdoYL0
	 nR1VRS7HGtMj9DZ8AjySzbWxkaUL42aHDT0x2rS439EkjPuskHZyPVF1xi9ymUn324fV7
	 +wq1x/7t9yew95zyN/epQHrpJ1hA3zbE+6j1gumG7H9VRV/yKQ6439oBPkkcak+Z+zyzL
	 gt4bWpHlDqapG1P14LPy3iNP0FBVvrYp81HuXwlwy3686ELQDDHVx/Erh2VMGTaLBZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M7vtkoua;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23565606A31A;
	Wed, 23 Dec 2026 06:22:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M7vtkoua
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D06161F000D9;
	Wed, 23 Dec 2026 06:22:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798006973;
	bh=/Ndf29FHPYCB2saBmqIaQTcKzxNOCCFvDUa5ulNoKcs=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=M7vtkoua3n6/JDeaWdC4LWRWravJsD4qNmJar+/HkHcafEI5JtHZ7zNgJBQFdrY40
	 RO+JrwFyvKiHJo7/nvo2eHiqkkOMz+CktTJfMfAB0bO1aP9gJa6EXiY4zgDYKtDC8i
	 EHBBUeuTSWPL7nXVdZPBwUILcz2A2xQLuhZ7Rp3LeDbGqDbYRUsA7ik1m9l2SZreN8
	 ZfAEufzlECCy8Ml36SHQfRGILspxauaRQRndDrllr1LChI88/H3WqYk/3CoEtBi9QA
	 4oBUPJDJYyQm+XlPF2K8UXXQXULozGVQdXqnf+zuSFpihqeC4fG95JHK3SOR6DE0La
	 cNik390ZV405w==
Message-ID: <8bec511f-0752-4a68-957f-c33081f9cb3b@kernel.org>
Date: Wed, 23 Dec 2026 07:22:44 +0100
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
Subject: Re: [PATCH v3 1/1] mm/vmstat: decay pcp->high of isolated CPUs from
 vmstat_shepherd
To: "Ionut Nechita (Wind River)" <ionut.nechita@windriver.com>,
 Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org
Cc: Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Johannes Weiner <hannes@cmpxchg.org>, Suren Baghdasaryan
 <surenb@google.com>, Brendan Jackman <brendan.jackman@linux.dev>,
 Zi Yan <ziy@nvidia.com>, Harry Yoo <harry@kernel.org>,
 "Liam R . Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>,
 Huang Ying <ying.huang@linux.alibaba.com>,
 Marcelo Tosatti <mtosatti@redhat.com>,
 Frederic Weisbecker <frederic@kernel.org>,
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>,
 linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
 ionut_n2001@yahoo.com, sunlightlinux@gmail.com
References: <20261222170112.32786-1-ionut.nechita@windriver.com>
 <20261222170112.32786-2-ionut.nechita@windriver.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261222170112.32786-2-ionut.nechita@windriver.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/22/26 18:01, Ionut Nechita (Wind River) wrote:
> From: Ionut Nechita <ionut.nechita@windriver.com>
> 
> Since commit be5e015d107d ("vmstat: skip periodic vmstat update for
> isolated CPUs"), vmstat_shepherd() never queues vmstat_update() on CPUs
> for which cpu_is_isolated() is true, and quiet_vmstat() only folds the
> counters with refresh_cpu_vm_stats(false). In current mainline these
> are the CPUs isolated from the scheduler domains (isolcpus=domain or an
> isolated cpuset partition); in older kernels such as 6.12 and 6.18,
> cpu_is_isolated() also covers nohz_full CPUs (HK_TYPE_TICK).
> 
> Commit 51a755c56dc0 ("mm: tune PCP high automatically") later made
> pcp->high grow on demand, up to roughly 1/8 of the zone's managed
> memory spread over the node's CPUs, and relies on decay_pcp_high(),
> called from refresh_cpu_vm_stats(true), to shrink it again and to give
> back the pages cached above it. That path never runs on isolated CPUs.
> 
> As a result, once a workload on an isolated CPU has allocated and freed
> enough to push pcp->high up, both pcp->high and the pages on the pcp
> lists stay there for good, even after the workload is gone. Those pages
> are neither counted in MemFree/MemAvailable nor attributed in
> /proc/allocinfo, so the memory looks lost. Lowering
> vm.percpu_pagelist_high_fraction at run time does not give them back
> either: the new limit is only applied when the isolated CPU itself
> frees a page.
> 
> On a single-node, 64-CPU Sapphire Rapids system (256 GB) running a
> 6.18-rt kernel with the workload CPUs isolated (isolcpus=domain,nohz,
> nohz_full=1-31,33-63) and a containerized telco workload, about 28 GiB
> ended up on the pcp lists of the isolated CPUs (pcp->count close to
> pcp->high_max on most of them) after 8 days of uptime. Only
> drain_all_pages() gave the memory back (MemFree went from 126.5 to
> 154.5 GiB).
> 
> Do the decay remotely: for isolated CPUs, let vmstat_shepherd(), which
> runs on a housekeeping CPU, call decay_pcp_high() on their pagesets.
> decay_pcp_high() now takes pcp->lock while it adjusts pcp->high, as the
> pageset may belong to a remote CPU, and evaluates the excess to drain
> again under the lock before each batch: the remote CPU may allocate from
> or drain its lists while the lock is dropped between batches, and
> draining the amount computed before would take its lists below
> pcp->high. Remote pcp access under pcp->lock is already done by
> drain_pages_zone(). No IPI is sent, and an allocation on the isolated
> CPU that races with the decay does not spin on pcp->lock: it falls back
> to zone->lock through pcp_spin_trylock().
> 
> To keep the interference on isolated CPUs minimal, the remote pcp->lock
> is only taken when pcp->high is above high_min or pcp->count is above
> pcp->high, which is only the case after auto-tuning raised pcp->high or
> after the sysctl lowered it.
> 
> With this change, pcp->high of an isolated CPU is lowered at the same
> rate as on a housekeeping CPU: by 1/8 per vmstat_shepherd() run, and by
> at most batch << CONFIG_PCP_BATCH_SCALE_MAX pages per run. On an AMD
> EPYC 9745 (128 CPUs, 8 nodes, 6.18-rt, 112 isolated CPUs), after an 8G
> allocation burst on an isolated CPU its pcp lists went from 62475 pages
> back to high_min (643) in 50 seconds; without the change they still
> held 64446 pages 300 seconds later.
> 
> Fixes: 51a755c56dc0 ("mm: tune PCP high automatically")
> Signed-off-by: Ionut Nechita <ionut.nechita@windriver.com>

Hi,

please follow up after the holiday season:

https://lore.kernel.org/r/78c81b25-b867-4825-babe-329090390415@kernel.org

-- 
Cheers,

David
