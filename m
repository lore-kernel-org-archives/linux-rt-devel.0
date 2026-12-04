Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796409879;
	b=d591WhSmuIBdKu76K6uAnCGZUvhdzBe8+KQdRUn3Jic7/jiPincv99gL9b3BE3T9PzhP
	 2j5/BNDsLLpvIY2rdfq9hxYUv0+4P7Dkr0NEI1pYsd8N63WSvKXutYG7TcJk520tj2P4Z
	 nIGTzmfTJL3Xs0/eDASaTk3hJPbRNHwRf1DI5Gj4TVXpfRpaVMJQqQSN8rAM3Ewx9oyPX
	 W+/viS61kB46GGcpiEOoMl3CxU2QYeUv00RPHr2ueiEkAHcmJoa06xozU/dOXuF0ww3C5
	 GWmvJqGQEMVxlc3BT/Lx+ZsOs+S+S0AaPqCovUK1EIHXpETl/yJgtoVaU6YQdKIsyPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vEzUFMWWa5cdJvwZY7/uDApCnMlXoC2ND1xJJ+/hx3U=;
	b=PGToMsIvQMU3FE3e+mhjf5uXmpxo1G92wrBxTifuBIYAernstl9BnO5WJVRznLawG6Rp
	 Ln+KihWdC6NM/MPR60N0d0BO5xDhKQ3fN23wJTT0Ruh1hA9wOf/ae0SJznZ4iUPsTN6nO
	 Id9Q1auu4BRptTDVIIPVUt+Zu1BXGXGCOrtjduqLZ2/9l6PZTPLreI1skSD7djJ43y7pm
	 Z5crIL3yruXI++lwW4yrSktuu4nHrBptS+JlBFjY7sFdA60xC17OkkLFXLdLRm3BfM61r
	 3vbPHox0NXkaiZxv7MamKILR4FA/dc+D7oJwr+/BJWbVJinThFn7IXJGqiz4bIXzYFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=klquNJDm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2EA4606A332
	for <linux-rt-devel@lists.linux.dev>; Fri,  4 Dec 2026 18:44:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2EA4606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=klquNJDm
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-55df91cf1e0so19941cf.0
        for <linux-rt-devel@lists.linux.dev>; Fri, 04 Dec 2026 10:44:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796409878; cv=none;
        d=google.com; s=arc-20260327;
        b=Q4kRLvA34ZfXN4DVoU1J3+VLboN1ijNnEN0cdpRgUU9rSDJaAJPw43IJ9s5JZvkHi1
         //ZEwIufN37oc9uqjdiR/j7Uhf67M7uOFnQsvwmMz/5xLShRCZNbDTrKzPXhonUZvqYw
         OngRsQg9nk+TGYveQdJG8zOdd2LVWoQElJZKLofB8FUVe0Wi7YEapxnGr2UkxElF+Qy9
         RLHiTqFBt+8i2Q8zeWRGaeFeXqszOFxnjY8Wk3hINbVqSS4NdSK+tdpUP3I6hvdw7ZIC
         b8EuVYpG+yfR6L3p4ug5H/d7NGAhxltxMQlt6ZLhvxjB4lOUJ83Ye2KPb6fI7QBpUh/s
         oprw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vEzUFMWWa5cdJvwZY7/uDApCnMlXoC2ND1xJJ+/hx3U=;
        fh=zLSMnGW6W3Ofa5DGetWOVnvxZb2NelOkjMoTav4ZlVI=;
        b=cuCt5rfjPbcS0lc4aKm+nVK1Hp5/JyS2iRFNpBBHL+LUoo+7LTY7/xDmYL+ztExox1
         REWwSZLJzdPXMAwUFRKQHx5C3j61UFLlfP3E1yELPDQvPMhWFOIEaH+vZOLUozmhoW2A
         xt814To3mqJX5oBufOm8NpLGE6ZYFqSLFd91+imuRuWkV3Ni7eBwSbsRNFGDvlleXohV
         MFLBVs2Oll09LwLn332yrM7ISabcE24hLSyhfudhS5azE9DNrDVA6ykWh+VfLbdV70e8
         oM4n7EMABm+dZNT0mQpaPaA9Gs2z07nQMZ7BF+kBvsRwUypcPmTl2X+GkTEqpiBsAFNC
         PCsg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796409878; x=1797014678; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vEzUFMWWa5cdJvwZY7/uDApCnMlXoC2ND1xJJ+/hx3U=;
        b=klquNJDmrXD4IjPbjwxC2go2M1gEJHT7+aaBuTkIvFuP+Vdsr6rxlps6I3D7YDKMji
         tpxfL5hywu1QYarNnl0LGG+5ZTIOwcqFHkG9CPNhvTBz3KWmk9zoPNbFOSNno1pMDju9
         t9agWJ5/auoyBbdFaNW25Ro1PgMGZYlPLme97BlBioAcFj6Y8+JTXP+FgxZfzJUjjyB2
         weqVVtRVs6HACUvVKimR6XQSl52Q18LICnOLG61vqjLbzJNlLSZz4gk0VHI7tvezHsfu
         vMR5ul5QCGjrrBjy6POZ0Y/YGo8MSsOANr4/0tAr5jq6EdK75JtifGZ+eWWZL+0aOXC5
         6YZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409878; x=1797014678;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vEzUFMWWa5cdJvwZY7/uDApCnMlXoC2ND1xJJ+/hx3U=;
        b=rgzDhDu61XQbIOH1h8kS5YDpk9+3ZSqFAr8eff/qHO/kSSguf3FD/R3fpSyydAfFU3
         kGZw1uBLafGXKu8IGN5HyLQ/1yVChh2yh/1zmz7zlb8hGHw3rvy5CE4I51vfb+eodJmp
         HwcWrhXyEENvgjZ/K1z9NiZPrMSbV9CDa3OWWV+idRS1Iuf8G2yMFPtQMQdBOQPdaiPG
         NLhcbypwc9E4YZPN0k/J2HWIzbudo9CW7N65bWqzReyjhXba4Vys2HiEZf2Q4b+M7Gjn
         FIvWGoNSsTQoY+NBTnLSFbGI1T1ASjklvmmwVaD6XvtPbspwOaXK9QwrbPt8pA8XI9gP
         lvxw==
X-Forwarded-Encrypted: i=1; AL+hErGk/06bPdCT26fqmgduwITiRiwBco9/q0vgFyRUiFdhtPo1NFmdQMjmGJR768l0oZ2rWafY06sKmBmvQ/Yajg==@lists.linux.dev
X-Gm-Message-State: APuU4Z/099kdLpIMWg4L1EwkWtpv27I7q5BHBKBOS0eNLTOj4A9mMkUr
	ThTReBx2BIAWqksbPLzSrytb1v0GGuV0M3vTuoxZs/fDDz+3C6kViOe5SQsU3i+lG/4JXYsC4Z3
	7sgZ5BxzwhmGbmZwL+R/zLCBxYjZXoZiKLE1X6gko
X-Gm-Gg: AZFdTZdfx56bIVfN6Z8nKcZK9kE4NVTBTjSDmzhyrVXyo/a7IgWDo3qTLC2o2iSk3WG
	bqvgX4fsWf22VM7/PPNL9WegUKi9IvfjpAZODMD1jlttZMONln9NaZr0Rkg9q1R6M5KdgSsZgTB
	rEtZbtHv2xZcZDE85gVC95Nnbsvmu7DaYlqIPYwBvNgoOLNIIoAHw7aTFBlwEOFEc8cbORJ5mi3
	HzV2fRmaK4ZzfEsF2PWUg73lHlMK+JwTSGKUcDYKiUhmrvn58oU15uNFFy7K9H0KnQRYZTLr1by
	A/6rsmQFqYQOTjNlypXswsmUBgK2ZDhh0tIm9/W2thozAW15I2YirMnCo5qQSi6kwjqrheWj70F
	JkCM4/sXacdL9Ja5hN83PcFo4rlOJaDbneyKkUUfKnqIIRD49rejydP4upEBxRKbjKxYk9JE=
X-Received: by 2002:a05:622a:5149:b0:55c:1ea6:e5e7 with SMTP id
 d75a77b69052e-55e47d64fbamr679001cf.13.1796409877134; Fri, 04 Dec 2026
 10:44:37 -0800 (PST)
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261204015630.4095988-1-surenb@google.com> <20261204015630.4095988-4-surenb@google.com>
 <mvkhkf55gdfdd2bqml36h5meyoetwtizpheog7efpsdir2ye4w@3uq6hbydvfwe>
In-Reply-To: <mvkhkf55gdfdd2bqml36h5meyoetwtizpheog7efpsdir2ye4w@3uq6hbydvfwe>
From: Suren Baghdasaryan <surenb@google.com>
Date: Fri, 4 Dec 2026 10:44:26 -0800
X-Gm-Features: Aa3M54ovFtRfoAvuNRUHLPBnGix_J1sAtmQs8sXq9cnX5PyYtQtQ-HahKyBL66U
Message-ID: <CAJuCfpF63+Ns4kQr-DHAvmHckjsmwGcyYLBeRLnoqeb159ufXg@mail.gmail.com>
Subject: Re: [PATCH 3/3] mm/show_mem: avoid unsafe locking when reporting
 allocation profiling
To: "Liam R. Howlett" <liam@infradead.org>
Cc: akpm@linux-foundation.org, david@kernel.org, hao.ge@linux.dev, 
	vbabka@kernel.org, hannes@cmpxchg.org, brendan.jackman@linux.dev, 
	ziy@nvidia.com, bigeasy@linutronix.de, clrkwllms@kernel.org, 
	rostedt@goodmis.org, pasha.tatashin@soleen.com, pyyjason@gmail.com, 
	usamaarif642@gmail.com, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 6:48=E2=80=AFPM Liam R. Howlett <liam@infradead.org>=
 wrote:
>
> On 26/12/03 05:56PM, Suren Baghdasaryan wrote:
> > With CONFIG_MEM_ALLOC_PROFILING=3Dy, __show_mem() reports the top memor=
y
> > allocation tags. __show_mem() can be reached from any context, includin=
g
> > hardirq, NMI and panic, and the locking used for the report is not safe
> > in all of them:
> >
> > 1. __show_mem() takes mem_alloc_profiling_spinlock with spin_trylock().
> >    On PREEMPT_RT spinlock_t is based on rtmutex and must not be acquire=
d,
> >    even with a trylock, from hardirq or NMI context.
> >
> > 2. alloc_tag_top_users() takes alloc_tag_cttype->mod_lock with
> >    down_read_trylock() and drops it with up_read(). The trylock never
> >    blocks, but if a writer (module load/unload) queues up in the
> >    meantime, up_read() has to take the rwsem's wait_lock and wake the
> >    writer, which takes scheduler locks. From NMI this can deadlock if
> >    the NMI interrupted a holder of one of those locks, and during panic
> >    such a holder might have been stopped on another CPU. On PREEMPT_RT,
> >    __rwbase_read_unlock() additionally uses raw_spin_lock_irq() and
> >    raw_spin_unlock_irq(), enabling interrupts for a caller which had
> >    them disabled.
> >
> > Replace mem_alloc_profiling_spinlock with an atomic flag, which is safe
> > in every context.
> >
> > Skip the report instead of trylocking the alloc_tag_cttype->mod_lock
> > when dropping the lock would not be safe: in NMI, during panic, and on
> > PREEMPT_RT in hardirq context or with interrupts disabled.
> >
> > As a result the "Memory allocations" section is no longer printed by
> > __show_mem() calls made from those contexts. Reports printed on OOM are
> > not affected, including with panic_on_oom, since dump_header() runs
> > before panic().
> >
> > Fixes: 8147bc15b409 ("mm/show_mem: add trylock while printing alloc inf=
o")
> > Fixes: 1438d349d16b ("lib: add memory allocations report in show_mem()"=
)
>
> This probably needs to be split, if not now then when it's applied to
> 6.12.

I don't want to split them because each individual patch would fix
only part of the problem, so they would be dependent on each other.
For 6.12 and earlier versions I can prepare backports which have only
the relevant parts.
Which reminds me that I missed CC'ing stable@. Will add that in the
next version. Thanks!

>
> > Closes: https://sashiko.dev/#/bug/linux-852c758c-0935-4ef7-b76a-6a9c8cd=
55b2a
> > Signed-off-by: Suren Baghdasaryan <surenb@google.com>
> > ---
> >  mm/alloc_tag.c | 30 +++++++++++++++++++++++++++++-
> >  mm/show_mem.c  | 11 ++++++++---
> >  2 files changed, 37 insertions(+), 4 deletions(-)
> >
> > diff --git a/mm/alloc_tag.c b/mm/alloc_tag.c
> > index 7c12053445fe..b04c987f15c4 100644
> > --- a/mm/alloc_tag.c
> > +++ b/mm/alloc_tag.c
> > @@ -6,6 +6,8 @@
> >  #include <linux/kallsyms.h>
> >  #include <linux/module.h>
> >  #include <linux/mutex.h>
> > +#include <linux/panic.h>
> > +#include <linux/preempt.h>
> >  #include <linux/compat.h>
> >  #include <linux/page_ext.h>
> >  #include <linux/pgalloc_tag.h>
> > @@ -610,6 +612,31 @@ void alloc_tag_trace_mem_free(const void *ptr, str=
uct alloc_tag *tag,
> >  }
> >  EXPORT_SYMBOL(alloc_tag_trace_mem_free);
> >
> > +/*
> > + * Trylocking the module list never blocks, but unlocking it can: if a=
 writer
> > + * queued up after a successful trylock, up_read() has to take the rws=
em's
> > + * wait_lock to wake the writer.
> > + */
> > +static bool alloc_tag_can_trylock_module_list(void)
> > +{
> > +     /*
> > +      * Not safe from NMI (might have interrupted the lock holder).
> > +      * Not safe during panic (the lock holder might have been stopped
> > +      * on another CPU).
> > +      */
> > +     if (in_nmi() || panic_in_progress())
> > +             return false;
> > +
> > +     /*
> > +      * On PREEMPT_RT the unlock slow path uses raw_spin_lock_irq() an=
d
> > +      * raw_spin_unlock_irq() which would enable interrupts unconditio=
nally.
> > +      */
> > +     if (IS_ENABLED(CONFIG_PREEMPT_RT) && (in_hardirq() || irqs_disabl=
ed()))
> > +             return false;
> > +
> > +     return true;
> > +}
> > +
> >  size_t alloc_tag_top_users(struct codetag_bytes *tags, size_t count, b=
ool can_sleep)
> >  {
> >       struct codetag_iterator iter;
> > @@ -622,7 +649,8 @@ size_t alloc_tag_top_users(struct codetag_bytes *ta=
gs, size_t count, bool can_sl
> >
> >       if (can_sleep)
> >               codetag_lock_module_list(alloc_tag_cttype);
> > -     else if (!codetag_trylock_module_list(alloc_tag_cttype))
> > +     else if (!alloc_tag_can_trylock_module_list() ||
> > +              !codetag_trylock_module_list(alloc_tag_cttype))
> >               return 0;
> >
> >       iter =3D codetag_get_ct_iter(alloc_tag_cttype);
> > diff --git a/mm/show_mem.c b/mm/show_mem.c
> > index b938cbcd774a..1c369c539665 100644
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
> > +             atomic_set(&mem_alloc_profiling_busy, 0);
>
> atomic_set_release(), I think?

Ack. Will fix in the next revision.
Thanks!

>
> >       }
> >  #endif
> >  }
> > --
> > 2.56.1.987.g2ec0ab4260-goog
> >
