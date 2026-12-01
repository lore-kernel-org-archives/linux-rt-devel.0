Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141698;
	b=MHWQ+oW0gtej5fiuas64SSYhutlRKPtGj4mLS89nje8ZlTXxNZ/qX66ALqY3h3/2/mD7
	 4tJZqsE0fYpzPjc7hqB3yyCGYFHOjg6/YPo5BSBKd0qq3ZVM0LyxyoKKIkVzYGpyr6UGx
	 8g07MuYAlvYwBv2aCBzQ+pNK9X9dFJCZhfz4Fqtcmb6ESK83JZmgpg39nlhuq0vrT7e3R
	 s6jOReUj7Pk79TB8eao3YyTt7QzeWpFpCkmOO7CS3e6Coz9g7bNK2X+NIUDwma2qWDHRw
	 /tH1xRwiputWUCQhxIHwXbsSKi4ybefKy+T3lY3hMPiVht/0dO1RZj3D3debIUibPOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141698;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=u+ENqAyHEppXrns/sI8EjtGmPCZCfoJwjT3RgAOS3jY=;
	b=fnXpO7bYVblytmG1nV0sc4TFmPCnGJC+LcSiAdZBuKKmjcf0QYnHozDbH0rvZzKT3hNv
	 InfDeE6IvkXmjnxkhNAEQ/n44unRqQJeNFdt77/IShnwZvSVa+YQfJCNyS52p/eLvW79D
	 XwSSQwX88k4PSsaP5fl3YIipdqqBzLj0QDNXuWiGLNfq8qCf9Pf6wzLJA/CY5IPoh5UjI
	 yTBE2agB9VWrY8m6SgEKN6PNplbTfyIdYzvIGdN2ggZlSdtLv3P/4o3Wm1mUsEOmUgir4
	 eSMw+jZcauSHNgqpK806TGCstVCxBZpZkUqIdg3YG66HiR9Ed9iRs5pOEnsM4fPedMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gEZjWwZr;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03656606A327
	for <linux-rt-devel@lists.linux.dev>; Tue,  1 Dec 2026 16:14:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03656606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gEZjWwZr
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so123555015e9.2
        for <linux-rt-devel@lists.linux.dev>; Tue, 01 Dec 2026 08:14:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796141696; x=1796746496; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=u+ENqAyHEppXrns/sI8EjtGmPCZCfoJwjT3RgAOS3jY=;
        b=gEZjWwZrTUxcjknfZdCyuEn+RQWCeZkeYQLDeDGjtrLdRYVcJF1U+toKz6Yl433Jvy
         BLOgVr1cN513f1adKNd2MHbdZ+D67HljhQWVr9RR4vOYo6podmFbDpX/HIriEUgyKhYi
         qtreJijGNurPhROC5LAzHohA1eSNJPAFyW8y4FiYRaSNvqTVo9nGbgSMaxGiNT0HtXAF
         5l4NQ64wxey4fSTCVnOzM48hIz+xHYK76hJSNgjrkjUs/HQeK2uLMEUkhyuFLkKzAuZ7
         8PGqML5JKYq5XdXJykleFAE7z1cIf8/Zx4x6JY9topYY6V9Bf4N6PNLR7/8AEDCZayLu
         uwng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141696; x=1796746496;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u+ENqAyHEppXrns/sI8EjtGmPCZCfoJwjT3RgAOS3jY=;
        b=C2cy4uvmAMBBm7lrGU/hgOAlNkytUcogKR7YAtVxJSckHREHIdOrU1u5cK6iXBGpa1
         XcDaofKr3UwdiT+qeGg9uyJkJCivWOCzWze/em5A8f7UBezNKbi/3seIZE3bSSSuyt/z
         SO8RZijBXeryGiEhf7h1gmvOwErY/fMfiA7c7orVErST9T7k9S+bbWtFnAZEN99VXBFb
         qYQeGwHUKSfIKm03/ZUoQNrJdJY1e4b9DPy+HR9I800ORAxlj0pb0cyWmXGMKyk9jnIb
         GBUh2WjxP8X9lTc2XTvz90yBJc/xb1ACIPi5YL2X91Fm4sJxUqBvf96FTxh2PAQaOFjO
         hMQQ==
X-Forwarded-Encrypted: i=1; AL+hErF9ZibW6IU3zwFrNOkJb1lpJ88hNVQZlQ9x7dN7mD9BpQwmihgSH/6mmn8fDoz8RjR/NydS8cFBs/JU3INvZA==@lists.linux.dev
X-Gm-Message-State: APuU4Z/3lMSxPTqAw94c9ZDVsnBR3MFPiInARrUbfiFXwE9qFsBmzcUy
	YXTp8BD6L0SDHmYkegxKtrmSlgq4hzNQX0A0va8lH/GHOTpCCUWbApEi
X-Gm-Gg: AZFdTZebK78MFy81mvqj1m1fDhzgiMWaMVrtSpgWHhkcmwS17mMfmcVgbzxyiRPd2yw
	BzkPO1iZinh0YUv1GzFRQMOiV5mdem4HLwuPjcgjU61JEKEcXE0qFBJ2lgK5syi7Sp6gv1QjvT5
	ffqGhjAJpOGV9VDMSyaSumA1ggPMdzpUPy4LChYdkkFV53FGm3/q1lUXwlTyd3zO+o0nZSWF5HD
	jnJJ8mvPva7M3s75XsugXwOQrX/PJC15THOWCNnaBgz33EV/gQVOdZmHRc7SBB5/IveG1no+NWG
	Fp6916c3aYDRcV7xJOFFJ+Fc+A0T7T8cEosQNUKkSuhqSaJftK4b6xYL4O+3emqrRCZEkkai6pK
	enNJf1/W9SDXTYEURmdZTeXLXkjSErsHBpkCsCvivUWlKtc2LE7WuC6PrGR4DPhOxoaROE6CrSV
	3DpqTws3JuqdA5EdtzLLO9q9d+Rq8XQD8wHdmWqCkZWfCvtsVF4fCdS6MNuNg5Om40t/cFzNK6x
	PYU5p+cXBCxGNoUS+dH1aSqG7YDHpD/pFtWHYX30wbqBBrRvmL1/x+B9OEO4kBwlJdJUw7vTZjJ
	QaeY+CKSZkwUHMIr8nWsahpOZx9ZhkzI3S5j080sT96eMNTNnS/VNVqEQtCfjqmD
X-Received: by 2002:a05:600c:1d8c:b0:4a1:c5eb:b445 with SMTP id 5b1f17b1804b1-4bb88820436mr765830105e9.35.1796141696128;
        Tue, 01 Dec 2026 08:14:56 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a12acsm1039192855e9.8.2026.12.01.08.14.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:14:55 -0800 (PST)
Date: Tue, 1 Dec 2026 16:14:54 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: juri.lelli@redhat.com, peterz@infradead.org, mingo@redhat.com,
 vincent.guittot@linaro.org, tglx@kernel.org, will@kernel.org,
 boqun@kernel.org, dietmar.eggemann@arm.com, rostedt@goodmis.org,
 bsegall@google.com, mgorman@suse.de, vschneid@redhat.com,
 kprateek.nayak@amd.com, luca.abeni@santannapisa.it,
 tommaso.cucinotta@gmail.com, mathieu.poirier@linaro.org,
 longman@redhat.com, ridong.chen@linux.dev, tj@kernel.org,
 hannes@cmpxchg.org, mkoutny@suse.com, shuah@kernel.org,
 bigeasy@linutronix.de, clrkwllms@kernel.org, parri.andrea@gmail.com,
 m.szyprowski@samsung.com, kayracizmeci@gmail.com, weihengqiuu@gmail.com,
 linux-kernel@vger.kernel.org, cgroups@vger.kernel.org,
 linux-kselftest@vger.kernel.org, linux-rt-devel@lists.linux.dev,
 stable@vger.kernel.org
Subject: Re: [PATCH v12 20/43] sched/deadline: Do not truncate a bandwidth
 to 32 bits in __dl_add/sub()
Message-ID: <20261201161454.61083505@pumpkin>
In-Reply-To: <f05cca75-04e1-4b54-973d-fa4eb5e9dbaa@efficios.com>
References: <cover.1795771147.git.mathieu.desnoyers@efficios.com>
	<3300daac81b2483e451bca006dfaa2da5b21fced.1795771148.git.mathieu.desnoyers@efficios.com>
	<20261130141225.1e78e5f2@pumpkin>
	<777f6ac1-d7e2-43cf-b9c0-19cd5bebf8a6@efficios.com>
	<20261130181642.23d46e0a@pumpkin>
	<f05cca75-04e1-4b54-973d-fa4eb5e9dbaa@efficios.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 1 Dec 2026 10:11:14 -0500
Mathieu Desnoyers <mathieu.desnoyers@efficios.com> wrote:

> On 2026-11-30 13:16, David Laight wrote:
> >> Two problems with (u32):
> >> - In __dl_add(), -((u32)tsk_bw / cpus) is an unsigned int. The s64
> >>   argument of __dl_update() then gets a large positive value.  
> >
> > Nope, the unsigned int is converted to u64 before being converted to s64.  
> 
> The u64 step does not change the result. The negation is done on 32
> bits: -(u32)x is 2^32 - x, a positive unsigned int. Its conversion to
> s64 keeps that value. Take a task with 10% of a CPU (104857), in a root
> domain of 4 active CPUs. __dl_update() gets 4294941082 instead of
> -26214. I checked this with a small user-space program.

You need to get the casts in the right order.
The quotient needs zero extending to 64bits before being negated.
eg -(s64)((u32)task_by / cpus)
or 0LL - (u32)task_bw / cpus.

Although that is still only right for 4096 cpu.

> 
> > The existing code is doing a signed divide so can generate 'very large
> > positive values'; just changing 'int cpus' to 'unsigned int cpus'
> > would also have the same effect.  
> 
> Not quite. Once the sum passes S32_MAX, the existing code flips the
> sign of the value, as the changelog says. It does not make the value
> large. That is the bug this patch fixes. With an unsigned cpus, the
> division and the negation would be unsigned, as with (u32). So
> __dl_add() would pass 2^32 minus the quotient to __dl_update() for
> every bandwidth, even that of one small task.
> 
> > That probably means that a lot of the '<< 20' should be '<< 19'.  
> 
> BW_SHIFT sets the precision of every bandwidth ratio. With a 64-bit
> divide, a sum needs no smaller shift. I would rather not change it in
> a fix.
> 
> >> Each caller first counts the active CPUs of the root domain, with
> >> dl_bw_cpus().  
> >
> > From the above it seems like that is 'almost constant' so doesn't
> > need recalculating all the time.  
> 
> Right. It changes only at CPU hotplug and at a rebuild of the root
> domains. The root domain could keep it.
> 
> >> Those loops are already in v7.4-rc2, and this patch does not change
> >> them. They run only on the paths listed above.  
> >
> > Indeed - that doesn't mean it is a good idea...  
> 
> Agreed. They are worth a look on large machines. That is outside this
> series.
> 
> > Are you saying that either there is only one rd->span, or that they are
> > all disjoint.
> > Otherwise there can be two updates of the field under different locks.  
> 
> Yes, they are disjoint. Each CPU is in one span only, the span of its
> rq->rd. But partition_sched_domains() moves CPUs between root domains.
> Through cpu_attach_domain(), it calls rq_attach_root(), which moves a
> CPU under its rq lock only.
> 
> rq_attach_root() clears the CPU in the old span, then sets it in the
> new one. The callers of __dl_update() hold the dl_bw lock of their
> root domain, not the rq lock. So two updates can see the moving CPU:
> - task_non_contending(), on another CPU of the old root domain,
>   releases the bandwidth of a task that leaves the class. It read the
>   old span before the clear.
> - rq_attach_root() itself adds the bandwidth of the fair server to the
>   new root domain, with __dl_server_attach_root().
> Both then write the extra_bw of that CPU under different locks, and one
> update could be lost. At its end, partition_sched_domains() rebuilds
> the accounting. dl_clear_root_domain() then sets extra_bw again. So
> the loss lasts only until the end of the rebuild.

There is also the RCU_LOCKDEP check.
rcu is usually used lists (or similar) that are followed often but
relatively rarely modified.
I've not even tried to see what that is about.
If this code is only executed when cpu 'move' then I'd have thought
there would be minimal contention from a single global lock.
This code would then hold the lock.

David

> This is also in v7.4-rc2, and I have only checked it by reading. v13
> does not fix it.
> 
> Thanks,
> 
> Mathieu
> 

