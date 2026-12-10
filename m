Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796889059;
	b=DP8pgMGM+E5VKu4bgq2Tfs/kKZ9PEu08LX1jXpAv/43cRonlZD2M274HX8CNKEL2gRzS
	 t4CHM8cUZ5fi/LXKYwya/c24SxWRGqUsVnf4Q2fra5qoW2g/+uVeJGgjvtsGLhIiPmYqy
	 08llD/3GTl7qc33ru86DIRR67vj14GPzWAoQvAv2rxYrfwh9EgVZpaXUFQ/WBrdkx25j1
	 lqcZeg7dqCN2SG4OKs9vq6vjLUhsv0uh/af4PA8mUFFiWnQsJX+SuztPekl/ALQrcppkY
	 fjmRyAYt/NWojubuAstUKbZh9Qsw3F4wtT0o0Std6h0XNBg79I4Q7/Flc9yPjJYnSTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796889059;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=hK3UEDVC+qmLpd5RgWucQ9+MKufHJhZT4+kuCvyXaRs=;
	b=VthMq3L7CkDQ3vsQi7Tdp5D3C22TexJFv2TCcEm74JPg+wZKOM3NcBRK2UZQDQYsqKiF
	 PMQN7b1JU9EG06bkAjKbrHrO2qVOAlSTciyj8VPcr0JRHtqLspVCxE39QpG/ygouEzOXB
	 Bt7dxz44jdfjB3tvZsFnuDlVrGrkl2/kTTwL+jAj0suETnQPrErTg7evMEpGA4DDd1HZp
	 0imVjoz+ehDBCqQCGNNzQT7OnlC7nwm8eZQaeR1DO4atCFbj15QCTgj5OjE49Pf5shsPr
	 BAL4voqiyUmuDF+PwcGuRrO6A1Dq9NI2uP2iFj/GicB64WL0KkGQ3xU/NILbXyXw1Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=aaV8eT+H;
	arc=none smtp.remote-ip=95.215.58.21
Received: from mta1.migadu.com (out-21.mta1.migadu.com [95.215.58.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71BCE606A327
	for <linux-rt-devel@lists.linux.dev>; Thu, 10 Dec 2026 07:50:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71BCE606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=aaV8eT+H
X-Envelope-To: linux-rt-devel@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=yBkq24ScVplpLG5YV9M5vsNnydg6wdDYiD6lG6r0zFM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796889056; v=1; x=1797493856;
 b=aaV8eT+HiEclTMKB63q5Mgy1q66+OLBTT+XaiEtApr/dcAwNakIJ7PJT1PR7N90gIPYsk53J
 NiziPSNyqVQINaUQKj8UlZKTW3NWJ8rpWPOnlXjZj592YTwJ75ABrvEvPYjuduCQ9uWtFqSfXIF
 ekh34+R4s2EQZLjasRRZBYfA=
X-Envelope-To: linux-rt-devel@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 4f5dd82a3945d9e5;
	Thu, 10 Dec 2026 07:50:49 +0000
X-Mizu-Trace-ID: 4f5dd82a3945d9e5
X-Migadu-Flow: FLOW_OUT
Message-ID: <4563b957-0c3e-4594-b7ef-25d1ae516710@linux.dev>
Date: Thu, 10 Dec 2026 15:50:44 +0800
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
Subject: Re: [PATCH v2 3/3] mm/show_mem: avoid unsafe locking when reporting
 allocation profiling
To: Suren Baghdasaryan <surenb@google.com>
Cc: akpm@linux-foundation.org, david@kernel.org, liam@infradead.org,
 vbabka@kernel.org, hannes@cmpxchg.org, brendan.jackman@linux.dev,
 ziy@nvidia.com, bigeasy@linutronix.de, clrkwllms@kernel.org,
 rostedt@goodmis.org, pasha.tatashin@soleen.com, pyyjason@gmail.com,
 usamaarif642@gmail.com, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev,
 linux-kernel@vger.kernel.org, sashiko-reviews@lists.linux.dev
References: <20261209020219.509452-1-surenb@google.com>
 <20261209020219.509452-4-surenb@google.com>
 <sashiko-outbox-257902@kernel.org>
 <CAJuCfpH2ngdjc_sLtdYzSyb9c8DbkDXcCOD0b=tCfJJnL9VB2w@mail.gmail.com>
Content-Language: en-US
From: Hao Ge <hao.ge@linux.dev>
In-Reply-To: <CAJuCfpH2ngdjc_sLtdYzSyb9c8DbkDXcCOD0b=tCfJJnL9VB2w@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Suren 

On 2026/12/9 11:05, Suren Baghdasaryan wrote:
> On Tue, Dec 8, 2026 at 6:43 PM <sashiko-bot@kernel.org> wrote:
>>
>> Thank you for your contribution! Sashiko AI review found 1 potential
>> issue to consider:
>> - [Medium] mm/show_mem: atomic_cmpxchg() drops RCU guard protecting
>>   module strings
>> --
>>
>> commit 9f7a82c5b0cf4ca92c1acd3974b75c755f0e60e3
>> Author: Suren Baghdasaryan <surenb@google.com>
>>
>> mm/show_mem: avoid unsafe locking when reporting allocation profiling
>>
>> This commit replaces mem_alloc_profiling_spinlock in __show_mem() with an
>> atomic flag and skips trylocking alloc_tag_cttype->mod_lock in contexts
>> where unlocking the rwsem is unsafe.
>>
>>> diff --git a/mm/show_mem.c b/mm/show_mem.c
>>> index b938cbcd774a1..503c94faa0c00 100644
>>> --- a/mm/show_mem.c
>>> +++ b/mm/show_mem.c
>>> @@ -433,9 +433,14 @@ void __show_mem(unsigned int filter, const nodemask_t *nodemask,
>>>       printk("%ld pages hwpoisoned\n", atomic_long_read(&num_poisoned_pages));
>>>  #endif
>>>  #ifdef CONFIG_MEM_ALLOC_PROFILING
>>> -     static DEFINE_SPINLOCK(mem_alloc_profiling_spinlock);
>>> +     /*
>>> +      * Prevents concurrent reports from interleaving. Use an atomic instead
>>> +      * of a lock to keep it valid in any context, including hardirq, NMI,
>>> +      * and on PREEMPT_RT.
>>> +      */
>>> +     static atomic_t mem_alloc_profiling_busy;
>>>
>>> -     if (spin_trylock(&mem_alloc_profiling_spinlock)) {
>>> +     if (!atomic_cmpxchg(&mem_alloc_profiling_busy, 0, 1)) {
>>>               struct codetag_bytes tags[10];
>>>               size_t i, nr;
>>>
>>> @@ -462,7 +467,7 @@ void __show_mem(unsigned int filter, const nodemask_t *nodemask,
>>>                                                 ct->lineno, ct->function);
>>>                       }
>>>               }
>>> -             spin_unlock(&mem_alloc_profiling_spinlock);
>>> +             atomic_set_release(&mem_alloc_profiling_busy, 0);
>>>       }
>>>  #endif
>>>  }
>>
>> [Severity: Medium]
>> Can replacing spin_trylock() with atomic_cmpxchg() here cause a
>> use-after-free of module codetag strings (ct->modname, ct->filename,
>> ct->function)?
>>
>> Previously, spin_trylock() held an RCU read-side critical section across
>> alloc_tag_top_users() and the pr_notice() loop (disabling preemption on
>> non-RT and calling rcu_read_lock() on PREEMPT_RT), blocking free_module()'s
>> synchronize_rcu() until printing finished.
>>
>> With atomic_cmpxchg(), a preemptible __show_mem() caller such as OOM
>> dump_header() has no RCU read-side protection once alloc_tag_top_users()
>> drops alloc_tag_cttype->mod_lock:
>>
>> CPU0 (OOM dump_header)            CPU1 (delete_module)
>> __show_mem()
>>   atomic_cmpxchg(..., 0, 1)
>>   alloc_tag_top_users()
>>     codetag_trylock_module_list()
>>     ... collect module ct ...
>>     codetag_unlock_module_list()
>>                                   free_module(mod)
>>                                     codetag_unload_module(mod)
>>                                     synchronize_rcu()
>>                                     free_mod_mem(mod)
>>   pr_notice(..., ct->filename,
>>             ct->modname,
>>             ct->function)         <-- use-after-free
>>
>> Because those pointers reference string literals in the module's
>> MOD_RODATA section, free_mod_mem() unmaps them even if the module had
>> leaked allocations, causing a kernel paging fault when pr_notice() reads
>> them.
> 
> Huh, looks like the mem_alloc_profiling_spinlock was playing a hidden
> synchronization role here... Let me think how to fix this in a better
> way, so that synchronization is obvious and not hidden.

Yes, I actually have a similar case here as well. Maybe we can combine them
and find an elegant solution?
https://sashiko.dev/#/bug/linux-69756363-bd2b-478b-b5b3-fd6eef91a578

Thanks
Best Regards
Hao

> 
>>
>> --
>> Sashiko AI review · https://sashiko.dev/#/patchset/20261209020219.509452-1-surenb@google.com?part=3
