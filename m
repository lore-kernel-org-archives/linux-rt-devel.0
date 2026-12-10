Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796921941;
	b=VVe89JcgCYD8KSMALZlJysFQTpT/Y2UvAEmm540SsK8YLiVaA2XnSzbOPmoROUrxjJLM
	 jJMnJfKPvrBvbywtY0VTKIqIap8iKxUE1BVQbn/b118KdBOqWpi5neERrD1wiBqo6x11z
	 qGZa8veq0yGhOms/tmMAnAEb4SW5sHSbk8GbWWeU05HGQQxQdTW7S6AKw+LkHLASIQWeE
	 U5alY5b7Ys53xTv22qH0GUUz+OigIDiR3jtw4hwAdc2c6yQv+MJV1Zkn/+C6Gzr25Hhka
	 tnMUAFk69ZeT1SALX+DHrEm0ZLQUKSvhXDea4TWUvE2mnQBGcgDdof0MUgvIW3a0LiQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921941;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8UBdr+WJjtyU1WtJATmLt4OoW+AUptufooNhj31mT7s=;
	b=AmKrW7mUiJsKRLPzd/w8ZMQmO+Mc5yBjuZYo0toDsBWIeNtU5R9disUzOhLlzmp29puM
	 V71p2wW6eVSPEqmDARbgyfxoXhYvaiigDZMjU5/uGq6n0XOmHE7+XrnXM7sqVN9R5IYFW
	 FzMUpb+kn1r9fLDdQ059Rs2+KfkZmjwyWVpVxiO+M29x/BpmYZ7b+5QAsxPmKI0LrSp4O
	 zRXJ2ypqNUmiY+8691oor+gm3rNtIOgx8LLd9hK+KHOaoY51sFMisp4tI7Ya0WNhNQq24
	 Iuv6FniNxpL3DJFGwiw2xrfZTG2O+9gNQlmlMEmtinJ1eLc87L62xhkdzZrkQLufg7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=plf4KdPt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C90AB606A686
	for <linux-rt-devel@lists.linux.dev>; Thu, 10 Dec 2026 16:59:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C90AB606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=plf4KdPt
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-55be673e029so325041cf.1
        for <linux-rt-devel@lists.linux.dev>; Thu, 10 Dec 2026 08:59:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796921940; cv=none;
        d=google.com; s=arc-20260327;
        b=Ibhi2HaWMcNSkyH3IPkVafG+tLcnh0UO4pcoUh47FmHUKvVqwEkEb5W3m8BFCf1UbL
         WOoHSsnPaAgmw++MCsysoqlrNEry210UBjYTBD/5bt5fdd1ZynNADiYoAt+BtS6pvwzt
         vYCi9VtYQS/TTA1Bxsz8gaHZYbuvE5lyuh6Lhu9bUbqCcbmu7rvl5OcFdQ325T4T50t+
         45s7Cj/+62t1EccwyO3x3P7nwwgKAy3XOVIjUwtpBBt+myQpSg0gjzBb366pXHp36k6l
         QOcwgXXa9vRlLAFU/z0OEFjZWRwQPXKe32j01tAp7Q8KvO00GoPvb+v7R51FUsFcvJPB
         1Qvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8UBdr+WJjtyU1WtJATmLt4OoW+AUptufooNhj31mT7s=;
        fh=wdCzSkGZx1dUE6E6lGs4Fi8F9I3HrWwn8oa3FPVlX/g=;
        b=Q5IiglpZT0wMZSvovN/WTaFRI74rAWyun60Y9Fx8u7qlvMhNHE7FhJhvoy0Cqdmcyd
         eUDncp6cSFV5gjARFOT9NWCfJdAeU7/6RqT1cjzXT+SYqQ6zM5SCtguUrxvWAAT4h1eo
         lzfsD+IG3xtXK2lDDNUrzl8OA+aOoMn3L82HDOZ0V100nclEYox7ibEMb+hwy8DiSDog
         94ZQ5snAq162Ks7pfX1/60cbCt4pzN+VWD/SdjbttpQwvefsfMtH5E6KBoUwSZAhQcub
         Ouh5Jt2ToE2ZZj0b6SQNhaZ81BFdEgNfi/Fz2dOAGpsqYj3tcqpmaHV925VVdE0Bywh2
         kB7g==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796921940; x=1797526740; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8UBdr+WJjtyU1WtJATmLt4OoW+AUptufooNhj31mT7s=;
        b=plf4KdPtJIREWALzVqmxTX3wRd01BaXZBpf6nr8BoHGiZ76k8A9RcmPFEf5W+TF2eN
         d873YA4FewtpoOnhUq3hMKejFhHOBmhGoBX/uME5lNd+YazgJQV0VHL8ypd71av4OHtq
         ND60lMq4pq+VJzMCPXL6lxyNUjY6addqtZyxr9WYosyHcuRFCczmnrepZ7y/U4CT1fz5
         MDlu7nq1ptzydTITcuH2pMPFQJz5mdhLwDKFXuIpVowPSdRn7H97YwMqArPREGxyBHu5
         xAVClNZrx2YEvBGO3IpY9I0Bfhuvt4+xXvvuXHjHtxE2/8/CUNqfRJcHaPvggrdiEq/Y
         +9lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921940; x=1797526740;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8UBdr+WJjtyU1WtJATmLt4OoW+AUptufooNhj31mT7s=;
        b=BprvPyqW6yVM17Bx6P7AHfzfqe4mlcAljA7XJpGAA5LuwGOt/anhdWbYIl4x34drDz
         JsLLUjiVEhX37/QTR/wfPu0zokMNgKbm8bjKxta8pWWl/TkFlO7ZSW8T1EBP0RxWGbtT
         8A8ouEth/3DD6c8UO/L/eT455DrXgOPUvUA2MLyA39CFcvVWuAtF8tYL/cTlLqhJDud9
         E13rNDFSESSOe0wUPMG0wpOoaHAgDC93V2vDT8/4Xe+hVpy1mt64FfGJwdTHKKIt1KhW
         88eQgQu5hxwEYuofYbJ5980mYFJ3ctk0Wvm+en33RwyJafCvNUEvoiJxKmKSUCaDMB34
         qivw==
X-Forwarded-Encrypted: i=1; AL+hErHrvbQcFZVS/WP3LD1xrwOJGjVHC16TAbOCDbHIkC1Tmbl76cPtp0n5sqonePfmuv5eVvnkMcls4m7wvJWh4A==@lists.linux.dev
X-Gm-Message-State: APuU4Z/EgBMeab1u094NDpUh8Mxpn3GekJquhB2yTaTzJdAZMx7WEQLL
	AUrF1nu8hA86VJKmBkSq6WfMV+IW4xcM6PUSgj+ku36mTnN+/gl8qjhArxOMSJrm8xG8WKrwqgp
	pDbKtkDvbEl8eR8x3DE9cT8MB40eJrJDxqUqhpXtU
X-Gm-Gg: AZFdTZd+UzHzsRcSsuCFvy9i+RY6EIEvmdGqela6MiOmry4cErm1Tev7oUwoGRJsvv9
	lBXxZ4QXhrR1bIQPLZR0ILwqO2uBAeuJDWjfSV0XTOMJDsOVwyRgnzPCPKedK6v8ZvK4QB99ki6
	EyweM7L4HbFzYV2zZReo0gYKxJFZcA4nKw8ETP2seMJWo12XG9cMAFcwAw56BDCPzp94+EBbwwH
	CKcka+T2ahz/6XQK743AMGKj59MM0yVhUhj4nqtw+IuriqIUQBzDX26+DBud5DriGRtUZnDMV4F
	IPkklilCtqCVTOa/Rm+7ngzFAsnIznHYSnZ8sb/C5e5N7BWLSy4zDKCkGTz+UpjcqaafBqasHFr
	fj+YyGd14HT5+II0AeOoCbS9HHKykedhdNII2FPaklQD1bx5135RJ88q7360ozN3qk7GdhwYc0M
	giJdIe0V7oynT1m5hvxQaxRolB2DSI7psyyViw3xsUyFqYNO6d
X-Received: by 2002:a05:622a:a0e:b0:55e:36dc:c49e with SMTP id
 d75a77b69052e-55e8bf4c7b5mr10707871cf.18.1796921938983; Thu, 10 Dec 2026
 08:58:58 -0800 (PST)
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261209020219.509452-1-surenb@google.com> <20261209020219.509452-4-surenb@google.com>
 <sashiko-outbox-257902@kernel.org> <CAJuCfpH2ngdjc_sLtdYzSyb9c8DbkDXcCOD0b=tCfJJnL9VB2w@mail.gmail.com>
 <4563b957-0c3e-4594-b7ef-25d1ae516710@linux.dev>
In-Reply-To: <4563b957-0c3e-4594-b7ef-25d1ae516710@linux.dev>
From: Suren Baghdasaryan <surenb@google.com>
Date: Thu, 10 Dec 2026 08:58:47 -0800
X-Gm-Features: Aa3M54qo8VZdibfZJldKbEIQUU33QO1rBZ1FP1wMs4PBbWk0d15nZmHeFzry0-w
Message-ID: <CAJuCfpEB1Gxd1=Qx_yeeaPKdyPxZn1q-dROXDwowSDDoTaErdQ@mail.gmail.com>
Subject: Re: [PATCH v2 3/3] mm/show_mem: avoid unsafe locking when reporting
 allocation profiling
To: Hao Ge <hao.ge@linux.dev>
Cc: akpm@linux-foundation.org, david@kernel.org, liam@infradead.org, 
	vbabka@kernel.org, hannes@cmpxchg.org, brendan.jackman@linux.dev, 
	ziy@nvidia.com, bigeasy@linutronix.de, clrkwllms@kernel.org, 
	rostedt@goodmis.org, pasha.tatashin@soleen.com, pyyjason@gmail.com, 
	usamaarif642@gmail.com, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, 
	linux-kernel@vger.kernel.org, sashiko-reviews@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 11:50=E2=80=AFPM Hao Ge <hao.ge@linux.dev> wrote:
>
> Hi Suren
>
> On 2026/12/9 11:05, Suren Baghdasaryan wrote:
> > On Tue, Dec 8, 2026 at 6:43=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
> >>
> >> Thank you for your contribution! Sashiko AI review found 1 potential
> >> issue to consider:
> >> - [Medium] mm/show_mem: atomic_cmpxchg() drops RCU guard protecting
> >>   module strings
> >> --
> >>
> >> commit 9f7a82c5b0cf4ca92c1acd3974b75c755f0e60e3
> >> Author: Suren Baghdasaryan <surenb@google.com>
> >>
> >> mm/show_mem: avoid unsafe locking when reporting allocation profiling
> >>
> >> This commit replaces mem_alloc_profiling_spinlock in __show_mem() with=
 an
> >> atomic flag and skips trylocking alloc_tag_cttype->mod_lock in context=
s
> >> where unlocking the rwsem is unsafe.
> >>
> >>> diff --git a/mm/show_mem.c b/mm/show_mem.c
> >>> index b938cbcd774a1..503c94faa0c00 100644
> >>> --- a/mm/show_mem.c
> >>> +++ b/mm/show_mem.c
> >>> @@ -433,9 +433,14 @@ void __show_mem(unsigned int filter, const nodem=
ask_t *nodemask,
> >>>       printk("%ld pages hwpoisoned\n", atomic_long_read(&num_poisoned=
_pages));
> >>>  #endif
> >>>  #ifdef CONFIG_MEM_ALLOC_PROFILING
> >>> -     static DEFINE_SPINLOCK(mem_alloc_profiling_spinlock);
> >>> +     /*
> >>> +      * Prevents concurrent reports from interleaving. Use an atomic=
 instead
> >>> +      * of a lock to keep it valid in any context, including hardirq=
, NMI,
> >>> +      * and on PREEMPT_RT.
> >>> +      */
> >>> +     static atomic_t mem_alloc_profiling_busy;
> >>>
> >>> -     if (spin_trylock(&mem_alloc_profiling_spinlock)) {
> >>> +     if (!atomic_cmpxchg(&mem_alloc_profiling_busy, 0, 1)) {
> >>>               struct codetag_bytes tags[10];
> >>>               size_t i, nr;
> >>>
> >>> @@ -462,7 +467,7 @@ void __show_mem(unsigned int filter, const nodema=
sk_t *nodemask,
> >>>                                                 ct->lineno, ct->funct=
ion);
> >>>                       }
> >>>               }
> >>> -             spin_unlock(&mem_alloc_profiling_spinlock);
> >>> +             atomic_set_release(&mem_alloc_profiling_busy, 0);
> >>>       }
> >>>  #endif
> >>>  }
> >>
> >> [Severity: Medium]
> >> Can replacing spin_trylock() with atomic_cmpxchg() here cause a
> >> use-after-free of module codetag strings (ct->modname, ct->filename,
> >> ct->function)?
> >>
> >> Previously, spin_trylock() held an RCU read-side critical section acro=
ss
> >> alloc_tag_top_users() and the pr_notice() loop (disabling preemption o=
n
> >> non-RT and calling rcu_read_lock() on PREEMPT_RT), blocking free_modul=
e()'s
> >> synchronize_rcu() until printing finished.
> >>
> >> With atomic_cmpxchg(), a preemptible __show_mem() caller such as OOM
> >> dump_header() has no RCU read-side protection once alloc_tag_top_users=
()
> >> drops alloc_tag_cttype->mod_lock:
> >>
> >> CPU0 (OOM dump_header)            CPU1 (delete_module)
> >> __show_mem()
> >>   atomic_cmpxchg(..., 0, 1)
> >>   alloc_tag_top_users()
> >>     codetag_trylock_module_list()
> >>     ... collect module ct ...
> >>     codetag_unlock_module_list()
> >>                                   free_module(mod)
> >>                                     codetag_unload_module(mod)
> >>                                     synchronize_rcu()
> >>                                     free_mod_mem(mod)
> >>   pr_notice(..., ct->filename,
> >>             ct->modname,
> >>             ct->function)         <-- use-after-free
> >>
> >> Because those pointers reference string literals in the module's
> >> MOD_RODATA section, free_mod_mem() unmaps them even if the module had
> >> leaked allocations, causing a kernel paging fault when pr_notice() rea=
ds
> >> them.
> >
> > Huh, looks like the mem_alloc_profiling_spinlock was playing a hidden
> > synchronization role here... Let me think how to fix this in a better
> > way, so that synchronization is obvious and not hidden.
>
> Yes, I actually have a similar case here as well. Maybe we can combine th=
em
> and find an elegant solution?
> https://sashiko.dev/#/bug/linux-69756363-bd2b-478b-b5b3-fd6eef91a578

Yes, I'll refactor alloc_tag_top_users() to be run under
alloc_tag_cttype->mod_lock. That would be the cleanest way I think.
Will post it today evening.

>
> Thanks
> Best Regards
> Hao
>
> >
> >>
> >> --
> >> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209020219=
.509452-1-surenb@google.com?part=3D3
