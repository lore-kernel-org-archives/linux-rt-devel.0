Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796785559;
	b=xTJrqCZkXktxHGeO8BIs+YKsVb+v0YDEd6Pxk7TdrkKxTHU7fOGhLD0ynSxlSg1g3EJk
	 RMD8Yy2QmjLjQMoFWCZThAm9QmiHlj9WUTj8LXvRg325YiiuKE+gha85PHJ0zST9RCAy4
	 IjdvIumA4SRhIsEcfWLcjQUB7ROAiGPz6bfvt31PYES5SxQ3b1jcJySQ/BieCj1VHgzS4
	 +rHirbYFf55Esivqb1XQZJM+VPj6183kbOndX/kRcEVRYqC4z6Du/Fxri5EXxiNV4638j
	 siNQtAFtWWcQfLcht4SfhHe4dbJwtO06pv3sSiuOzAtjW8IzAHn1FhKXZkFvcullVpQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=qqJTLcVcDTxeTOoGpx2+JcFK8cNantRV/L82Bv7YyNQ=;
	b=45JXTluKCL2X28MyHgutSDWb6vy1YCmaISuR4YcjZ8yLQEKsdHp7GAU4n20Mngmc0xq8
	 z/kn0refJonJGCkDDhZpCijKjRshT9IUEst6i2BWBT539WltIsm5G3dbkcZ2kQHrGWrrI
	 4TY0L3w1wPzin0gdgyBfeNW0SajnEPpkB1RhdxDPA6OvPRlTazgiKL+qKgtfDsxiifGbf
	 kYCZLRzGeZhHVirSpX6WX4of9dMeV5rEb8cyW8kmQE93vZDb6oIhqgI+vwsEb1GsBByQ5
	 C3TGkSPnB8kcmNCBWXAT1XyuinNampCID0uzAin5r3z+k0fJxkKH015bJdBmX6Gz2cw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eam81JmG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00EA9606A320
	for <linux-rt-devel@lists.linux.dev>; Wed,  9 Dec 2026 03:05:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00EA9606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eam81JmG
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55c7445cf85so94951cf.1
        for <linux-rt-devel@lists.linux.dev>; Tue, 08 Dec 2026 19:05:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796785558; cv=none;
        d=google.com; s=arc-20260327;
        b=LlBAiZvgjNiOFTORadkZNfC24JEBZ0hv0/xFIS548tJtQTif/l/aPYWo1Mj8DJ5GfW
         9W+WKPBC0Icr/p0SDnJktor6RRXeHQeZkGKUmXGp55ZId5seEw6H3BznJzWSyEJ5XDMn
         30DLeRh1+594xfq53qvInfxWJ8cRC0wSm2MTGvzRDfGfiuuXLdz3PsfEbxzsQJc7CeM3
         IU+eboMHPrfOHvmRrIDb52ZDY9VKUlZext5FKg3omBNtErtYvWhe8a0OQT/tV0BaGvTW
         +v1RYLeEGHprazORzgjKsN/C3wwS+723PKdJiWSUKcqgsxGOTltvsgdzhs/1eoMXj7tL
         33Ng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qqJTLcVcDTxeTOoGpx2+JcFK8cNantRV/L82Bv7YyNQ=;
        fh=4zfEQFqPYIUvNcEGoED92N/SGgS8F2XcjTOHZjH2LRI=;
        b=N1rV9QLLiEGki30cl9KqM0xqwTnN209dqff4RJEPtePl/vCmRFuYcyzRLaUZIeZ/E4
         FPQDTf6MxTy+wb1skZ/CenJ/6PA90zNHguWGhMK2yMyeek8M79ZTTKsXkcVONiW5Fbr0
         mtCd0qGOl1YQzG5OPdubpvgYzb7Dur+hkSdiP5hnc5WrxayZh2AkEcNy/u5ZzzYEeSnm
         nFkcFUYikOH0K/XkBcur3zofU0MGQZ61H5N4eMQCbr2czyG0HptxoSywuBwqIvCk6PlF
         WUH0BZ37dGWR2BLykhvKZ3gH4xDT41lN0oqScoZRDZDYrGx2gz0SlKMrZVPOQ/dPbUwk
         C2vQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796785558; x=1797390358; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qqJTLcVcDTxeTOoGpx2+JcFK8cNantRV/L82Bv7YyNQ=;
        b=eam81JmGKJqFSl/HjSGZCMZuCinKoQ0IvyXpkTPhd6buznamU+xhq60Glf3iOOSEtS
         FKn8BmDEuBmi3nL9X9iHLKigsdXaJ1oZZvhFxCaHE+BFznpVWCeD1H43HnGf9DJSAkzP
         AIQmJ1LzUfOBxQl+2/+VQJOS0g/BS4DwGwZ2KncLr0vqhiFm6YTyaYbaxC3HJMNM9jrS
         2u7SQZIvSAzzlV5neDH2v+jyYIYk7UzxPj1ELSaCdiFeWVUhv/AxzIOuxI8Bu3gvn5yY
         LxcoF1pcFM8Yv2aAEgtvXLpWT68fyXT3y0O9B5CSXaNf8jPppyxL5Y5/gNON/syrTLw1
         hb7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785558; x=1797390358;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qqJTLcVcDTxeTOoGpx2+JcFK8cNantRV/L82Bv7YyNQ=;
        b=dMIQDkfHsMK2YcTKOpB/y3cBxaDDgbPlye2zKHlz49zYa8Lo6pszF301pCVofg9PGr
         aXol+J8Z7nzjp6AXjpSNUbn/9pc+ZJYN2hiG2GhvQoSrjQs1Q89uf6q0n0/+gqhuN17E
         AWQ9kAX5yfm1lZotqD0Ako9mJQAa69GtnTp0jH/ca2jeTPG+JmxpqPGMlFiOHPUfIU1l
         jUCaIsTRZIKdJTcTUqIvsvSOM0tyXQE7PDDJkuQ4iyCOF5b20EF0euejMopELf1GxWyg
         PMal3+gIcNYkeBaRB78nkEdSD0R4uFyPMdm2C5i758xccA7WnioLDs1X7d20n2HZV1Zi
         57dA==
X-Forwarded-Encrypted: i=1; AL+hErHR/vzslTLdlUuMDJLlRv1gEEytpCNCeGG1H1lZaSV6flVzGe3/qt4kYI1zUNk18fxWDATpuC3MMwOiqlizGg==@lists.linux.dev
X-Gm-Message-State: APuU4Z9ARSLUBEoX8cjyK6RBndFrxWcppg6YbfN2gmp6ild3uLiBDU6B
	56JghqL6jnl3G1XilhYVj9/M6Y0X69wuVFMdDZEPv5BGcCpoXXGw9Vbh/cG0RSNl1mPLbXBOdE+
	EVp5IFOu9eUkqWNT0qwa1Dy1t1N+B87QWOkDy9OvK
X-Gm-Gg: AZFdTZdpLRMxre64xpR97sHW2tEmhclNE8ljU4oAWZ8ixQquFKjqPQ6CNTxJifynLJS
	l5Hz2qVACodP/eraM7Z0kB/wzrZraQbVTBl+5ey6vj+PkX2ickmFWJ65+wgrl8qx5fR70BwLk/6
	0KfLqsowASSe3dlmsF19nq2Rd1qRZlH9fX4R0oIa4irr8UKmM5XM5fJjqcgyc81HahucJMiJu4c
	IjInRoUcBH4deC7OzZiGc4iFeMc3ekt5MskPQiZKHeVQRV0qeKm/ZLGhG7qEuhlTJXV0Iq+kUv0
	KqTLP/uSZ8zdYt1rTscEZ/758XyRuCfNijPDGjYTEzzusd+iCLq23tz9P5WngAk3iQ1bBbIgXJQ
	Oa7OnPQ/7RGB9MKM3cjP/SMvVCU74R1pVk7t29+ncqOvc7FsRfP7iztuO6nJKQXsBKgeVblIlA2
	Xt6nuasqVWA6INhriUq6zHPZpMdBZapQA8yGLcqw==
X-Received: by 2002:a05:622a:1e99:b0:55e:36d6:d6b9 with SMTP id
 d75a77b69052e-55e806e7f5bmr2403501cf.19.1796785557364; Tue, 08 Dec 2026
 19:05:57 -0800 (PST)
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
 <sashiko-outbox-257902@kernel.org>
In-Reply-To: <sashiko-outbox-257902@kernel.org>
From: Suren Baghdasaryan <surenb@google.com>
Date: Tue, 8 Dec 2026 19:05:46 -0800
X-Gm-Features: Aa3M54pkCzcTpz1M5niUp2HMaCV25dj4jAB_HYdnaAbJcaDzNO-EYIio5Wu4tv4
Message-ID: <CAJuCfpH2ngdjc_sLtdYzSyb9c8DbkDXcCOD0b=tCfJJnL9VB2w@mail.gmail.com>
Subject: Re: [PATCH v2 3/3] mm/show_mem: avoid unsafe locking when reporting
 allocation profiling
To: sashiko-reviews@lists.linux.dev
Cc: akpm@linux-foundation.org, david@kernel.org, hao.ge@linux.dev, 
	liam@infradead.org, vbabka@kernel.org, hannes@cmpxchg.org, 
	brendan.jackman@linux.dev, ziy@nvidia.com, bigeasy@linutronix.de, 
	clrkwllms@kernel.org, rostedt@goodmis.org, pasha.tatashin@soleen.com, 
	pyyjason@gmail.com, usamaarif642@gmail.com, linux-mm@kvack.org, 
	linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 6:43=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm/show_mem: atomic_cmpxchg() drops RCU guard protecting
>   module strings
> --
>
> commit 9f7a82c5b0cf4ca92c1acd3974b75c755f0e60e3
> Author: Suren Baghdasaryan <surenb@google.com>
>
> mm/show_mem: avoid unsafe locking when reporting allocation profiling
>
> This commit replaces mem_alloc_profiling_spinlock in __show_mem() with an
> atomic flag and skips trylocking alloc_tag_cttype->mod_lock in contexts
> where unlocking the rwsem is unsafe.
>
> > diff --git a/mm/show_mem.c b/mm/show_mem.c
> > index b938cbcd774a1..503c94faa0c00 100644
> > --- a/mm/show_mem.c
> > +++ b/mm/show_mem.c
> > @@ -433,9 +433,14 @@ void __show_mem(unsigned int filter, const nodemas=
k_t *nodemask,
> >       printk("%ld pages hwpoisoned\n", atomic_long_read(&num_poisoned_p=
ages));
> >  #endif
> >  #ifdef CONFIG_MEM_ALLOC_PROFILING
> > -     static DEFINE_SPINLOCK(mem_alloc_profiling_spinlock);
> > +     /*
> > +      * Prevents concurrent reports from interleaving. Use an atomic i=
nstead
> > +      * of a lock to keep it valid in any context, including hardirq, =
NMI,
> > +      * and on PREEMPT_RT.
> > +      */
> > +     static atomic_t mem_alloc_profiling_busy;
> >
> > -     if (spin_trylock(&mem_alloc_profiling_spinlock)) {
> > +     if (!atomic_cmpxchg(&mem_alloc_profiling_busy, 0, 1)) {
> >               struct codetag_bytes tags[10];
> >               size_t i, nr;
> >
> > @@ -462,7 +467,7 @@ void __show_mem(unsigned int filter, const nodemask=
_t *nodemask,
> >                                                 ct->lineno, ct->functio=
n);
> >                       }
> >               }
> > -             spin_unlock(&mem_alloc_profiling_spinlock);
> > +             atomic_set_release(&mem_alloc_profiling_busy, 0);
> >       }
> >  #endif
> >  }
>
> [Severity: Medium]
> Can replacing spin_trylock() with atomic_cmpxchg() here cause a
> use-after-free of module codetag strings (ct->modname, ct->filename,
> ct->function)?
>
> Previously, spin_trylock() held an RCU read-side critical section across
> alloc_tag_top_users() and the pr_notice() loop (disabling preemption on
> non-RT and calling rcu_read_lock() on PREEMPT_RT), blocking free_module()=
's
> synchronize_rcu() until printing finished.
>
> With atomic_cmpxchg(), a preemptible __show_mem() caller such as OOM
> dump_header() has no RCU read-side protection once alloc_tag_top_users()
> drops alloc_tag_cttype->mod_lock:
>
> CPU0 (OOM dump_header)            CPU1 (delete_module)
> __show_mem()
>   atomic_cmpxchg(..., 0, 1)
>   alloc_tag_top_users()
>     codetag_trylock_module_list()
>     ... collect module ct ...
>     codetag_unlock_module_list()
>                                   free_module(mod)
>                                     codetag_unload_module(mod)
>                                     synchronize_rcu()
>                                     free_mod_mem(mod)
>   pr_notice(..., ct->filename,
>             ct->modname,
>             ct->function)         <-- use-after-free
>
> Because those pointers reference string literals in the module's
> MOD_RODATA section, free_mod_mem() unmaps them even if the module had
> leaked allocations, causing a kernel paging fault when pr_notice() reads
> them.

Huh, looks like the mem_alloc_profiling_spinlock was playing a hidden
synchronization role here... Let me think how to fix this in a better
way, so that synchronization is obvious and not hidden.

>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209020219.50=
9452-1-surenb@google.com?part=3D3
