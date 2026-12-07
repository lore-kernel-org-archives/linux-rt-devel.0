Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796660524;
	b=zdHO+FaHrHMIHY1WWJkOfKYmukVL3jW2vKtVJShIJ7FAWf8QLUoInVcip+S5uDfrCDN8
	 wbcihh3lIpIL/AriNbFeF/gaRka9S97Sbao97daGqEp3hLRIubMrdj9ERokH8t7AE4EZ/
	 n0DTpxIawven56zzvTutfwOgQ2xar2mfUSz1mx1Jl9l9hzqNL9FOe1n7FYbTsQ+ItPSeo
	 j27uEnsOJ9Ea6JAvhZ43CncpyM4nwsIZCgBwCmmYx/c9dFdhtQdXo7xJqdPLCdnnLRD2o
	 qGMGBMvKNxKtrYK47fd+wef+pLXajaRwoG2HaHYMKYm5V0XfMZ70KueYvmZ0Q4fLBUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660524;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=oF20fAlugKwt9W15bwZXmUC8prQUgpAdDOrHyb0d8MU=;
	b=wTWp0SdoLwRNyZHK6wdUzXaOL0uzX5H9LDP+kbv7GrIKWKyMG4qVXFX/rJ810jYLMvNb
	 N+vz0HghzYlQRQFruBbJF+/snVW2kCHobwXiTvJdUvDfpu5kGXWQ28cwXNLQqvbSYR7Mx
	 gnMNgf+O88TIi3nJy4t5dcZe0R69c09Mi/+8JoeW7mm/EJejyQx2FAW2o8klM6T6fOUFc
	 2bwAD2vwrZMX/U5c9/3AdZ5XJhPcAeGeLwxn21iKvUs+ROromCKveFvYmvxBqHC5eVBcV
	 ZZdxaDb9g7mwWpcmiAgKqgbq0xsQ/BUd3tMglUsgfIlBbZBISgMasUTtYfFic46vWSA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XOtVPk5N;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BE2C606A322
	for <linux-rt-devel@lists.linux.dev>; Mon,  7 Dec 2026 16:22:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BE2C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XOtVPk5N
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b43d30822fso2120544a91.3
        for <linux-rt-devel@lists.linux.dev>; Mon, 07 Dec 2026 08:22:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796660523; cv=none;
        d=google.com; s=arc-20260327;
        b=gxGq8r3Hw1n1hAaOJSpNsHzuafdqhZ6PUl7ayDIYgFh1FLOzhlwE+jbAp2msruvHYQ
         R5sUa4UDLe85WLx8fKXEcomxw77WftEU5J8USvnRb7A8RIdWM/rof5qJzIQ28UBIJL85
         79HI2E6pyCx8rXBz2+ZyZ5N9Sm+HfYQhbP2uC1zMHnRUN2iviPozP8GM1RjZWsumZzVq
         wvci2Jaav9KS5Lm1PazyaDJBkxEXonJbSUep2FY1rEhb7HGRuGY+A4RUN75lzPzc2bwV
         zz3g7XfF0GdxjDRvqrd1TXPp9aMzU4WdluLqp0nwYR1BAwK3QkwnZbxOQ+67Dnef7jED
         etOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=oF20fAlugKwt9W15bwZXmUC8prQUgpAdDOrHyb0d8MU=;
        fh=1+1F91i/bDUFGofowF6O1/s1eOxkDoJaIKUWgWJ4ZV4=;
        b=KEVTF4zEsOJT2OLgzV082HvzzzeJniBEInaUdHwwE4FPfB8+3/D/sLVtocdtShsZii
         y7iYPE6muUmlmXgf9W1knATfzoQRQTyLDuKeIadC7h5B6GIejZySDt+toaHisnxTBIWG
         F0CgwrpEALfesupyuTL3pRCwBMr9LiRecplnGRHyzO/7hm9ofsryf5+BrY57vNdSXW3t
         pA8SjyuMKWFhr6bGdyT96iUtO8tcy7saRfCfREzV/6/CtWItvvpwNUFadRoAumS66Fbq
         x+dqtb919DSEVPo6g4iVSbT1EJU4rcd7/UDzUVahRDvoM7y+zxlrq38hRqRhm0lkxQ34
         z81w==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796660523; x=1797265323; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oF20fAlugKwt9W15bwZXmUC8prQUgpAdDOrHyb0d8MU=;
        b=XOtVPk5NFqnMTfZk9orlhRWlpXREs3bCzbWI5uwlMCa6BpIXVk61h2Fh2KsLm8N57Z
         7tFkpUkfWsmlmcdFHYFTuPdJ9layvjGmm8c/cqxxwdIOOfahvRiRsqaGRl7Sj9dN7wJs
         a0ztIdWB9qWYkcLB+mWkurgczTpzchRwTALz2jOTPLF6XDAPkEXqucDNjOIp0jbhwRAL
         Jv2mpEcNdW2rbSysx/PocpGaKExxIlGl6TsXsi/oiFVMJ5OQ9Y1Bd4PplzEnOs2BkPHe
         1Bs7jTQUj1F4JkUDLdkOZ6KPlBvjmu42oHAex2e6OP/KL7rzncs4RSNSu3VXxwNp7qLn
         YTgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796660523; x=1797265323;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oF20fAlugKwt9W15bwZXmUC8prQUgpAdDOrHyb0d8MU=;
        b=HN8Y/k67W5s7xfglx8cD0o4KMqQoYWdkQrTOr/GB3YZbNT904Z+k+Sj2HkOnMupYCT
         M5yYKM+ZY6YBzi07/6EAtk6VPVaGBAanilvSynZZuaTOof5p6dHdKOI3qfcAHR1Bb5NK
         s3H75y9FkC8IZs0WWqW5dctBgqdalmnTTd/8ZrfbptGl8X9qpOD15UMDJbgN8r+qB7nk
         G623Y6sZfOyx6vIu7ap9cM9fmvTz8qrnJnD6r6fvTjlLeYG0Wb/+E/SHqY6SaKYNnuzx
         o7/yN++uzIpb2VePeMG92VC09nhd4sWw/yoM8huhcKPLJutiQKE+UpDvJ4wpi3TQiout
         Eq1w==
X-Forwarded-Encrypted: i=1; AL+hErFAGFyv3oNq4inOx8u1l5W9hUhuImmUy8Jm7+y0Q48YtSqL0v0rhYg3zDyU8tATo9j5w1roMKXlebju9PdJPQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFqYbIPCqDTOSwLAXYby+xrHJ4ml6h6+GNCtDO/2bIuYHsX9wjW
	iFzZEqWOPRWSc6dvYciukkdVC19vySiurrO0a6dz030P9vrnS6LMwoSXC1q8TW7z8XHRlF2vM6o
	6f16H9DthhpwUqyLKij0lpj7N9UgoiRk=
X-Gm-Gg: AZFdTZeXItdwaeoPg28MqBTnlpTtKCm3+YUuE16/+v+ZVWwAPImNAfX4UQmBmKLJS42
	SdC1IAhWskphy2OXyTGYLdgK8QN0Dwn/48TYW/qR5x+fRiw/sqAHi2MPcY8KqX8dfNcdzIK+1Y+
	csoWEr0gSZpMwuxgLVctYpXKriLc6s6Sj6vp1N05fr3misvv/SL+1MNvwWBIUZzJkP0hiepBuit
	OEVDxowwflfmIjnGJ27QsopT9cRwZND7AnjCjhFPOH9GzkYnt9J2wIg7iHTQ7/12sK243mKi/XI
	cNUdGdAjvNxN2GGvE1NkUV6lDcSCgKzAx02JzX+FWDyywQQ8glyaiHPKddUKgs7mfmuUhMN/Tmh
	RbPfAOQAblq3D5NKQHSvQ1O7lz77gN5BxBH/kQKj/B63EtPuRDccPDVG4E1DGJCfOmeg=
X-Received: by 2002:a17:90b:5910:b0:3b5:32db:12d with SMTP id
 98e67ed59e1d1-3b5e0658b8dmr10257892a91.16.1796660522745; Mon, 07 Dec 2026
 08:22:02 -0800 (PST)
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261204-veth-napi-rt-v1-1-02b900f75067@gmail.com>
 <20261204092007.CKM9zFQP@linutronix.de> <CAJuRqcAyCDyxi3ijhPvpJQth85BnEzD7PWRcnOtV5FRcxp3L1A@mail.gmail.com>
 <20261207093623.1JEfL_Wn@linutronix.de> <CAJuRqcBR=HpZ+ExWe485JFzuXMU=XzY2raPZEO6hS-HC8J9aDQ@mail.gmail.com>
 <20261207154820.nKzjBDHm@linutronix.de>
In-Reply-To: <20261207154820.nKzjBDHm@linutronix.de>
From: Florent Carli <fcarli@gmail.com>
Date: Mon, 7 Dec 2026 17:21:51 +0100
X-Gm-Features: Aa3M54rr2rcG8k6jBpq3kxmEN-JI8o508jgfcum3niSTYZOgPwkMZlgGO0nJyMw
Message-ID: <CAJuRqcBBt_ovc_BWZUzK0haW3KCHf7+4BvEbD0C-AdqcQRs-4g@mail.gmail.com>
Subject: Re: [PATCH net] veth: disable preemption between the NAPI mark and
 its wake-up
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Jesper Dangaard Brouer <hawk@kernel.org>, John Fastabend <john.fastabend@gmail.com>, 
	Stanislav Fomichev <sdf@fomichev.me>, netdev@vger.kernel.org, linux-rt-devel@lists.linux.dev, 
	bpf@vger.kernel.org, Toshiaki Makita <toshiaki.makita1@gmail.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> > I also got one thing wrong
> > in my previous mail: on PREEMPT_RT, the backlog runs in the
> > backlog_napi threads only for packets queued from another CPU. For a
> > packet queued locally, ____napi_schedule() goes to use_local_napi, and
> > the task that runs NET_RX on that CPU handles it.
>
> This is enqueued on a remote CPU due to RPS?

Yes. enqueue_to_backlog() gets another CPU only from get_rps_cpu(), so
only with RPS or RFS configured. napi_schedule_rps() then schedules the
backlog of that CPU, and ____napi_schedule() wakes its backlog_napi
thread. Without RPS or RFS, as in the reproducer, a packet always goes
to the backlog of the local CPU, and the task that runs NET_RX there
handles it.

> > With two interfaces, one of them for RT traffic only:
[...]
> The part that both use the same backlog device is probably subject to
> delays.

Yes, that is step 3: A's packet waits for B in the shared backlog, and
the patch does not change that. Step 4 is the veth window again. It
holds the packets that other CPUs send to the RT interface, which never
went through that backlog.

> Correct. I probably mixed it up with something else.

Thanks for checking. v2 is out, with preempt_disable_nested():
https://lore.kernel.org/r/20261207-veth-napi-rt-v2-1-8f018a24ae21@gmail.com

Florent
