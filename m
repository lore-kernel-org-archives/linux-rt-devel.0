Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796784192;
	b=V00jPgDnnjaOqn3CwcWz3KhYWXR40Tq7BCLhDjl7liqz8x1Zm8V5xhETPwQZfQ3QJ3K6
	 XX7FQOXnQjHANSHIdgRM7K8hChtKtp2zLqvIPC21w5rDNk0YMUJ3WXeJ6P4h+ka7Bwz0D
	 LhH3gFVrMp8qHYJ1iuW2XN8p/W2DeoeEMyUgB8XKTXHWJvIGBRI4vyiDYNQPz4AQjhjp2
	 BEutA5fmJ08CqrQMz+0Q0BBTYKDykfbdX3nJlTecY7tIOdXSVyf66TDNQhAF/KFpjXMyj
	 lH90OPAwoVM/5GxrRJPzO6eNneiKKcTVjg1VZDMoXtJrYaOTyERBfnfk/7g7w53KrBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796784192;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=I96j+YMcHu2JM7hKAnEg/++nu/rYbbbhYGJx12tXYRc=;
	b=E4eZ0A9UbOrap60btsz9HfVK2O2g0TmNPtgqXLaAqaIuwutS1C/sb7tXsP6S5hjzx5Gu
	 qT/AbYz37XfJHrjXTluMJuz42OV5frK9eeBlkUMDPbCDxBJj3oguyveiVDb8f5n3Lojnq
	 qrlzEu47QN57HMxonJ4xQR1Onu++T2PVFFwQamWy/CwvNgB6+2RfSzt1EJdA6Ipb88FrK
	 S4o/hotVgc0C7pFg7l3Oq8k4bOt1wN7hzfdBqcM98y4o6AS33w8bHyB6oy3lHZ106DtGZ
	 1ROo5WI7vkhl+fe4eM+hgmkuVusKQH3CyEAJLzPYk0ahc30a3BwG+xRWbOVMRdoOCuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FMOOWPYq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71939606A31D;
	Wed,  9 Dec 2026 02:43:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FMOOWPYq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09A931F0092B;
	Wed,  9 Dec 2026 02:43:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796784192;
	bh=I96j+YMcHu2JM7hKAnEg/++nu/rYbbbhYGJx12tXYRc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FMOOWPYq09PYUc7CyEuIadxzgGR+TCB/N8kbMgfx3YlqMsEQth+/OdLt+GLH2qtit
	 8ImvEoQ/xt/0cdof6mUEGzfziiix/Qui+uj1dxnm95W70gDu/WhxebhYdkHgEV0YD1
	 hLWBo36Vccdw7lOheiwpvaGWs4rRRIuwfXVViFV9dBw2RId+NbyuRlHQIQAvdPwStf
	 qeJ6owPif5djV75sydj44haxWYTrLWQUOMKWJQ2QJ4Kh0v/Zkn6YIxZMmyAFEe2O8d
	 iJHESsF4cWjIUSemKGD5rXXkFZdseG/Ooy08oFVgNyoNUtSad+RUEZ9ZDCAEl6XY2z
	 sRbAmCk6ee81w==
Message-ID: <sashiko-outbox-257902@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] mm/show_mem: avoid unsafe locking when reporting
 allocation profiling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Suren Baghdasaryan" <surenb@google.com>, akpm@linux-foundation.org
Cc: david@kernel.org, hao.ge@linux.dev, liam@infradead.org, vbabka@kernel.org, hannes@cmpxchg.org, brendan.jackman@linux.dev, ziy@nvidia.com, bigeasy@linutronix.de, clrkwllms@kernel.org, rostedt@goodmis.org, pasha.tatashin@soleen.com, pyyjason@gmail.com, usamaarif642@gmail.com, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
In-Reply-To: <20261209020219.509452-4-surenb@google.com>
References: <20261209020219.509452-1-surenb@google.com>
 <20261209020219.509452-4-surenb@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 02:43:10 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm/show_mem: atomic_cmpxchg() drops RCU guard protecting
  module strings
--

commit 9f7a82c5b0cf4ca92c1acd3974b75c755f0e60e3
Author: Suren Baghdasaryan <surenb@google.com>

mm/show_mem: avoid unsafe locking when reporting allocation profiling

This commit replaces mem_alloc_profiling_spinlock in __show_mem() with an
atomic flag and skips trylocking alloc_tag_cttype->mod_lock in contexts
where unlocking the rwsem is unsafe.

> diff --git a/mm/show_mem.c b/mm/show_mem.c
> index b938cbcd774a1..503c94faa0c00 100644
> --- a/mm/show_mem.c
> +++ b/mm/show_mem.c
> @@ -433,9 +433,14 @@ void __show_mem(unsigned int filter, const nodemask_=
t *nodemask,
>  	printk("%ld pages hwpoisoned\n", atomic_long_read(&num_poisoned_pages));
>  #endif
>  #ifdef CONFIG_MEM_ALLOC_PROFILING
> -	static DEFINE_SPINLOCK(mem_alloc_profiling_spinlock);
> +	/*
> +	 * Prevents concurrent reports from interleaving. Use an atomic instead
> +	 * of a lock to keep it valid in any context, including hardirq, NMI,
> +	 * and on PREEMPT_RT.
> +	 */
> +	static atomic_t mem_alloc_profiling_busy;
> =20
> -	if (spin_trylock(&mem_alloc_profiling_spinlock)) {
> +	if (!atomic_cmpxchg(&mem_alloc_profiling_busy, 0, 1)) {
>  		struct codetag_bytes tags[10];
>  		size_t i, nr;
> =20
> @@ -462,7 +467,7 @@ void __show_mem(unsigned int filter, const nodemask_t=
 *nodemask,
>  						  ct->lineno, ct->function);
>  			}
>  		}
> -		spin_unlock(&mem_alloc_profiling_spinlock);
> +		atomic_set_release(&mem_alloc_profiling_busy, 0);
>  	}
>  #endif
>  }

[Severity: Medium]
Can replacing spin_trylock() with atomic_cmpxchg() here cause a
use-after-free of module codetag strings (ct->modname, ct->filename,
ct->function)?

Previously, spin_trylock() held an RCU read-side critical section across
alloc_tag_top_users() and the pr_notice() loop (disabling preemption on
non-RT and calling rcu_read_lock() on PREEMPT_RT), blocking free_module()'s
synchronize_rcu() until printing finished.

With atomic_cmpxchg(), a preemptible __show_mem() caller such as OOM
dump_header() has no RCU read-side protection once alloc_tag_top_users()
drops alloc_tag_cttype->mod_lock:

CPU0 (OOM dump_header)            CPU1 (delete_module)
__show_mem()
  atomic_cmpxchg(..., 0, 1)
  alloc_tag_top_users()
    codetag_trylock_module_list()
    ... collect module ct ...
    codetag_unlock_module_list()
                                  free_module(mod)
                                    codetag_unload_module(mod)
                                    synchronize_rcu()
                                    free_mod_mem(mod)
  pr_notice(..., ct->filename,
            ct->modname,
            ct->function)         <-- use-after-free

Because those pointers reference string literals in the module's
MOD_RODATA section, free_mod_mem() unmaps them even if the module had
leaked allocations, causing a kernel paging fault when pr_notice() reads
them.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209020219.5094=
52-1-surenb@google.com?part=3D3
