Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796352517;
	b=nAiL7uI+umzdefuMc8DdKkK2xnSl26cGqDxnUDsixl/qpkVh1EuhRl/uEyoHS/DXu1xn
	 LXLtXprpsTeK49Fr01rV9pmve3VDQinZ3wHF124lrbGL9retykcmiIuyKsw3is/G75ihi
	 vIQcI1NrCXMCXR1Pd72FjaWtSa6i1egPfc/iDuB10rk6oq0xK0PlnHwJ8Tfze+yOwlUzz
	 y6VyvB2nBilNz/dVJglANTfrR3PJJZXtUp9lxJU26wUdl51TaZvNs8dPj6sZSzgRJdMUJ
	 1GNN0dk1CCRV1Tck2qGOnJtk+12k53p29beLrpHOagDs/N3xDjql8MHcIR+merommFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796352517;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=73VwyTUVz8mbga2XwLqQjWHN8w3Z7AGjeNzzYQiYQRY=;
	b=1qQMqlQbPTeb2KOyZMaZYQov0ESJDmRIQcD+sM5tog4E+izMh6GPJTnpg7J69xDKe90W
	 Pf/f+gKxV/AYNQrfPjoDMOP5X0xQ9D3jkh3vWBYhs9vIPP1m454rk2EDDnjw1lFpnOMfi
	 ip8X0p8dRFZkOBWSkrFiLKQ6e/a30mJmatt3GQzyqujWVzNNGfDTwsX0dg9M5JcrDHPA3
	 VVW2JSZJasg/FBlXhfgTYA9297t69rFY9/CGOHKbrCPa/90+0MR3+bhIo79oS11aigJ3T
	 Dyg11/Ho8dRq3wNCKFUtDo8wCtfgfMt3mBPvyyna8awOpyWlWuS8z65NcsXIwqrrSCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ehw1Aq0n;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D512606A322
	for <linux-rt-devel@lists.linux.dev>; Fri,  4 Dec 2026 02:48:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D512606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ehw1Aq0n
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=73VwyTUVz8mbga2XwLqQjWHN8w3Z7AGjeNzzYQiYQRY=; b=ehw1Aq0nmwnV0qLQxNXEke3oEj
	tm8ZrlU0KK/O+iOb5cABNMvX9RwqwnuvOBJvMq+NKhINrLZ5V/ZdUWQGI5zw3xagtYUhwWwkqo0+2
	cRqyaxR2ZL4h+6wR4DHCk0A8EqhUbcsSAfgb2Ui9ZdV1IkipKd7Z1yYJSZscJ5Zs/F8Ozwpk15qd7
	q4/wzw0dZ3NI4CJdzzH7yHGX4S/hmx6lKqQvX73OsaH1+BcOn2v2MfZcL2S+1RbDHJcOYGpYeCKSb
	iAAtvLPJv/Gr3dWlrtx0X9FYV7teGOxaE54GNVtKJ3C7QVRVUsncJaiswyn0Ot/UF7kNBs1xTjNZp
	kldo00aA==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJLY-0000000GSUW-19I0;
	Fri, 04 Dec 2026 02:48:29 +0000
Date: Thu, 3 Dec 2026 21:48:25 -0500
From: "Liam R. Howlett" <liam@infradead.org>
To: Suren Baghdasaryan <surenb@google.com>
Cc: akpm@linux-foundation.org, david@kernel.org, hao.ge@linux.dev, 
	vbabka@kernel.org, hannes@cmpxchg.org, brendan.jackman@linux.dev, ziy@nvidia.com, 
	bigeasy@linutronix.de, clrkwllms@kernel.org, rostedt@goodmis.org, 
	pasha.tatashin@soleen.com, pyyjason@gmail.com, usamaarif642@gmail.com, linux-mm@kvack.org, 
	linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH 3/3] mm/show_mem: avoid unsafe locking when reporting
 allocation profiling
Message-ID: <mvkhkf55gdfdd2bqml36h5meyoetwtizpheog7efpsdir2ye4w@3uq6hbydvfwe>
References: <20261204015630.4095988-1-surenb@google.com>
 <20261204015630.4095988-4-surenb@google.com>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204015630.4095988-4-surenb@google.com>

On 26/12/03 05:56PM, Suren Baghdasaryan wrote:
> With CONFIG_MEM_ALLOC_PROFILING=y, __show_mem() reports the top memory
> allocation tags. __show_mem() can be reached from any context, including
> hardirq, NMI and panic, and the locking used for the report is not safe
> in all of them:
> 
> 1. __show_mem() takes mem_alloc_profiling_spinlock with spin_trylock().
>    On PREEMPT_RT spinlock_t is based on rtmutex and must not be acquired,
>    even with a trylock, from hardirq or NMI context.
> 
> 2. alloc_tag_top_users() takes alloc_tag_cttype->mod_lock with
>    down_read_trylock() and drops it with up_read(). The trylock never
>    blocks, but if a writer (module load/unload) queues up in the
>    meantime, up_read() has to take the rwsem's wait_lock and wake the
>    writer, which takes scheduler locks. From NMI this can deadlock if
>    the NMI interrupted a holder of one of those locks, and during panic
>    such a holder might have been stopped on another CPU. On PREEMPT_RT,
>    __rwbase_read_unlock() additionally uses raw_spin_lock_irq() and
>    raw_spin_unlock_irq(), enabling interrupts for a caller which had
>    them disabled.
> 
> Replace mem_alloc_profiling_spinlock with an atomic flag, which is safe
> in every context.
> 
> Skip the report instead of trylocking the alloc_tag_cttype->mod_lock
> when dropping the lock would not be safe: in NMI, during panic, and on
> PREEMPT_RT in hardirq context or with interrupts disabled.
> 
> As a result the "Memory allocations" section is no longer printed by
> __show_mem() calls made from those contexts. Reports printed on OOM are
> not affected, including with panic_on_oom, since dump_header() runs
> before panic().
> 
> Fixes: 8147bc15b409 ("mm/show_mem: add trylock while printing alloc info")
> Fixes: 1438d349d16b ("lib: add memory allocations report in show_mem()")

This probably needs to be split, if not now then when it's applied to
6.12.

> Closes: https://sashiko.dev/#/bug/linux-852c758c-0935-4ef7-b76a-6a9c8cd55b2a
> Signed-off-by: Suren Baghdasaryan <surenb@google.com>
> ---
>  mm/alloc_tag.c | 30 +++++++++++++++++++++++++++++-
>  mm/show_mem.c  | 11 ++++++++---
>  2 files changed, 37 insertions(+), 4 deletions(-)
> 
> diff --git a/mm/alloc_tag.c b/mm/alloc_tag.c
> index 7c12053445fe..b04c987f15c4 100644
> --- a/mm/alloc_tag.c
> +++ b/mm/alloc_tag.c
> @@ -6,6 +6,8 @@
>  #include <linux/kallsyms.h>
>  #include <linux/module.h>
>  #include <linux/mutex.h>
> +#include <linux/panic.h>
> +#include <linux/preempt.h>
>  #include <linux/compat.h>
>  #include <linux/page_ext.h>
>  #include <linux/pgalloc_tag.h>
> @@ -610,6 +612,31 @@ void alloc_tag_trace_mem_free(const void *ptr, struct alloc_tag *tag,
>  }
>  EXPORT_SYMBOL(alloc_tag_trace_mem_free);
>  
> +/*
> + * Trylocking the module list never blocks, but unlocking it can: if a writer
> + * queued up after a successful trylock, up_read() has to take the rwsem's
> + * wait_lock to wake the writer.
> + */
> +static bool alloc_tag_can_trylock_module_list(void)
> +{
> +	/*
> +	 * Not safe from NMI (might have interrupted the lock holder).
> +	 * Not safe during panic (the lock holder might have been stopped
> +	 * on another CPU).
> +	 */
> +	if (in_nmi() || panic_in_progress())
> +		return false;
> +
> +	/*
> +	 * On PREEMPT_RT the unlock slow path uses raw_spin_lock_irq() and
> +	 * raw_spin_unlock_irq() which would enable interrupts unconditionally.
> +	 */
> +	if (IS_ENABLED(CONFIG_PREEMPT_RT) && (in_hardirq() || irqs_disabled()))
> +		return false;
> +
> +	return true;
> +}
> +
>  size_t alloc_tag_top_users(struct codetag_bytes *tags, size_t count, bool can_sleep)
>  {
>  	struct codetag_iterator iter;
> @@ -622,7 +649,8 @@ size_t alloc_tag_top_users(struct codetag_bytes *tags, size_t count, bool can_sl
>  
>  	if (can_sleep)
>  		codetag_lock_module_list(alloc_tag_cttype);
> -	else if (!codetag_trylock_module_list(alloc_tag_cttype))
> +	else if (!alloc_tag_can_trylock_module_list() ||
> +		 !codetag_trylock_module_list(alloc_tag_cttype))
>  		return 0;
>  
>  	iter = codetag_get_ct_iter(alloc_tag_cttype);
> diff --git a/mm/show_mem.c b/mm/show_mem.c
> index b938cbcd774a..1c369c539665 100644
> --- a/mm/show_mem.c
> +++ b/mm/show_mem.c
> @@ -433,9 +433,14 @@ void __show_mem(unsigned int filter, const nodemask_t *nodemask,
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
>  
> -	if (spin_trylock(&mem_alloc_profiling_spinlock)) {
> +	if (!atomic_cmpxchg(&mem_alloc_profiling_busy, 0, 1)) {
>  		struct codetag_bytes tags[10];
>  		size_t i, nr;
>  
> @@ -462,7 +467,7 @@ void __show_mem(unsigned int filter, const nodemask_t *nodemask,
>  						  ct->lineno, ct->function);
>  			}
>  		}
> -		spin_unlock(&mem_alloc_profiling_spinlock);
> +		atomic_set(&mem_alloc_profiling_busy, 0);

atomic_set_release(), I think?

>  	}
>  #endif
>  }
> -- 
> 2.56.1.987.g2ec0ab4260-goog
> 
