Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796639488;
	b=AyWI51GKOOxmay8kFZ0LYEfgXztwA6dbhQXQqdZTEkiO2cIV0T7+XQxOjs3hLT/K+krp
	 yw+TuTcsNqc29007oyjNZv0jtA6FyIaOpw4o/D0DjPgLrhRXgnR2UrsCp6Orz9gdvAsSt
	 H9ZuZqTD9Lq4t0KJyKTaxydDebebgZ+Eotnc0WlCZVREjkizoCHv7xbT04YepQOsyYWZm
	 2SyAryt7Wbs/tMeeqD85udwQlDlreuk+uqtJY1h/0T0YwEJCyew/i5qfQYkg29wcZlJsv
	 5GWHnSBxOAPNKoUkhLej+XbH0nQX67QZwrxs38bPCBdvPLIJp9JElTieZ0T5+/ruGSQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639488;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=/Aapv/2kxgmopiUXzE3F/3mwV4pLGtoIFtnDfisrK0Y=;
	b=iJp+ebukCrG0tvHMx2TLxV5azYoxmqH/h1N0t/DmrmzZlnRf6gCe8l4INdSLZSIL2VM6
	 zVv9jq2qkt1tPjN/A7hVdovl6xJnFy5rjgWRWBOvH8SuufhPoSnw3XEGEqc59xXo/Bo74
	 FAMPUddqA5Qoj9Tq7oZsgXG+IhSpXdfiwjG7hXkZ3BNHcboDRFTqEK0GfVzUpN7VisT7f
	 IQGXHkKNVQUOvgUYI9IGNiQFjEFzv4/Vaptk4V3y5/GemnZWv7MA7/JGOj1xI7pIwY1U2
	 DLI1JZFpfRD4w/GbOFlQYFtMx1XghPAqyiyRRE/orYVmFyG4r2Qcrd6Ncv1zTazmjxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v+hbOYG8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25BCB606A31D
	for <linux-rt-devel@lists.linux.dev>; Mon,  7 Dec 2026 10:31:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25BCB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v+hbOYG8
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b567ae3c66so1391306a91.0
        for <linux-rt-devel@lists.linux.dev>; Mon, 07 Dec 2026 02:31:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796639487; cv=none;
        d=google.com; s=arc-20260327;
        b=hiVTzLSYwGOqZg3rwqLNSOf+Zalg6/WysQTFqwnkR3NZN67ta8KGKaPF4qiS2XVIbh
         3GUgkjlrrMrSBFrFaBwNhSEZ/bceBg+03LbLhd0sYBcnSwWMYOn14BDvCLIanEIFgrJ0
         40vBm6wxUNmo3vEoeBsK54Uejb3Ja+kLbTGoe2rAT5zZjFPrfFFO1NJujjLMsQVtP7tE
         W4VksuaF6DOI8ppwU9Jas+IQWY3SMzby3mGxtqHIHUDyiYjCR+jIkWA2YBQ6+UJEENhy
         kzw3moaGNp/VifQLfzNFYe6AD2FnEVLyTMbArwtEUhNyhQGg6fS6Ub2QJIXCQjB/aqV4
         cyaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=/Aapv/2kxgmopiUXzE3F/3mwV4pLGtoIFtnDfisrK0Y=;
        fh=wvuZpP6m2L7PRmJvRbkoZAODv6ReozFdJWKffQHST1s=;
        b=d6nZNm0MeT6yDe5HqRuLYEkKD8WH8bSb06IBLCJmOqon2hKhuRPfkR4WDt/uV2y4rH
         LayEoe3AadXXGyewkLkPbIJkd7nNyADHCyxL+6njJeBbd49gpKHoFYYTgNB6Kver8wCq
         hclbYnKVjDkuKr7V9BHPP5UNQiddU9lhxyxIsrmNit3dwd7Y66SsYcyMuJ7sKj7wH4G0
         9m+kafTO6NU2Kp/iaaQlxExnynMpwkQALUBO5xVZpny4zOTA+FkX5PQd0GrK8c1B8StL
         uMexXPbOv4oahQsXfwJXPDbQKhDO7Zppn87Pjeig/eeUDkaqtW1OFlrlYyGjlJ0K/D5i
         iusQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796639487; x=1797244287; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/Aapv/2kxgmopiUXzE3F/3mwV4pLGtoIFtnDfisrK0Y=;
        b=v+hbOYG8BiEw/m01WRQzgt2onF3bqSNNMyR7+Z6+xlVxtqSVsyP0BguOOAQuCx7isE
         AYq9aZdpwxE4JnKCuIoAmjd1lXJ78IgrMcG695GwLjZVG8430BVE8YijEUQsESMitIge
         hw6ANPfMBmyauqnARFzXXjS/+twoSSVtNfKQy4DzwTUpyoqQ+5jm4/vkjW22T1LcBJ5N
         wyYznF2AoU1HYIrenv/HC9Q9KBFGjlye3D+54gupClFT9VSCfCJD0FDFEqA/6GsUKz3V
         9z2+tcNgZC8J7pRvPt60u00CFXMTjsXz7bYzK0HOyp2NFFtfdJkkP01Pl1eG5nLkfwZM
         0Q5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796639487; x=1797244287;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/Aapv/2kxgmopiUXzE3F/3mwV4pLGtoIFtnDfisrK0Y=;
        b=UvPEaBe4o94qWChDAid0CnhgMNGyGQWf6O1K6hM2LczN/XS5LtS8ir+IbvChjb4fO6
         Dzu6F38m5Gus7U6m/2SzqfIigWzAXP5PB9U3cScG+psKbyad5pUWlW0BflzUULYyIxrh
         zkoLsuFvhrDy+AOXGci3EfUNh6dnUOUzGR9IB0sprYhkD2Z+ailVA0GlotQn5fHWz2Nz
         eGzSYj1u2vG/aJu+TF1jrEofwEDP+AhXWpPwvbo3xyi63xyZpAXKbcb94KIQJ1GMnEmo
         Dsbu1m4pleiJht9X3BEalx+9vAV8DB6/9iiUTWjpexM/10cXksEJJl6GuTQSDmPciyJi
         Ui2w==
X-Forwarded-Encrypted: i=1; AL+hErEwjHXUxg/Chj/lQYU5bTcFhZCEQC2FMsSCkfwRMhjw5HG8EBBSY2qosZrIIbQ42+U1E+wvFHsLgBB03C4VCA==@lists.linux.dev
X-Gm-Message-State: AB4q+uED8nhsKaO4VEt0fMMRDUH32IM5DRl1zC1enEg/lHet8G9VamGs
	ehgnwbjKtoy+/FTJhcLbSydsfglos7cjyq5VRr7GslYtAiixU834FId/YkB/kZkiRookyflOncP
	hJr8fQmNaRVZXAE1f4pmwlLtOmNUwwhk=
X-Gm-Gg: AZFdTZdLEWyjXMisiNiP8kZmBvKyJWy3qH+rfXVl0RXDlnUf/n+34Vb314IvT4Biunr
	TcoUxrcuTs+MRBzzFGUetyvcDcennd3XCNnncCtm66Xkq/2PtRydbhI79JLvsX6ZmzSXswLcb4d
	xzyJ4+iiFJ2MZ0aIx2Qc8wIlEc2DZGIrL1Z1WhKRwyEueDk650ysfbc+QyBUCeMpFC7DyAjwYEj
	q1AgkIF6dF0zNQ/75uqjbbReP2q6sNxVmtM7WTvM3wotAsMQ9q15Ubi7H6jh8tI9Y6ogPq5qYAY
	7xyht7n6KhqUw/eYm4RmoK06ZKK77DfMNEVU/lbGCoreRKi5vOoqIdnjSRNV7VPkFwI6z9bqR34
	09jkACTgC9QWrrYEOitSComB7xc/sK0O8QYfl+92FWY7OQowQn/74IFINl/e2PmSy+00=
X-Received: by 2002:a17:90b:5808:b0:3a7:9e3d:b3 with SMTP id
 98e67ed59e1d1-3b5e06c5e5bmr9117421a91.66.1796639487240; Mon, 07 Dec 2026
 02:31:27 -0800 (PST)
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
 <20261207093623.1JEfL_Wn@linutronix.de>
In-Reply-To: <20261207093623.1JEfL_Wn@linutronix.de>
From: Florent Carli <fcarli@gmail.com>
Date: Mon, 7 Dec 2026 11:31:15 +0100
X-Gm-Features: Aa3M54qtXYLm6rr6Xcn4FFQp20qA649E5sXEG3tBBE3GzDc3nMW-GFzh__74AHY
Message-ID: <CAJuRqcBR=HpZ+ExWe485JFzuXMU=XzY2raPZEO6hS-HC8J9aDQ@mail.gmail.com>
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

> While this reduces the window, you can still have "low prio
> sender" sends a lot of data and "high prio sender" gets at the back of
> the queue.

Yes, but that wait is bounded: the ring has 256 entries and the NAPI
thread drains it at its own RT priority, in about 100 us for a full
ring in the reproducer. When the sender that owns the wake-up is
preempted, the wait lasts as long as the preemption.

> veth is not real hardware. Why not have two interfaces, one for low and
> one for high priority.
[...]
> This part I don't follow.

I agree that the two should be separated, and two interfaces help. They
leave a case open, which I explained badly. I also got one thing wrong
in my previous mail: on PREEMPT_RT, the backlog runs in the
backlog_napi threads only for packets queued from another CPU. For a
packet queued locally, ____napi_schedule() goes to use_local_napi, and
the task that runs NET_RX on that CPU handles it.

With two interfaces, one of them for RT traffic only:

1. An ordinary task B, which only sends on the other interface, is in
   process_backlog(). The RT sender A preempts it, on the same CPU.
2. A sends. Its packet first crosses a veth without NAPI, so it goes
   to the backlog of this CPU. B already owns that backlog
   (NAPI_STATE_SCHED), so A only queues the packet.
3. A sleeps. B continues, finds A's packet in the backlog, forwards it
   and calls veth_xmit() on the RT interface.
4. B is preempted again, between napi_schedule_prep() and
   __napi_schedule(). The RT packets that other CPUs send to the RT
   interface now wait for B.

I checked steps 1 to 3 in a PREEMPT_RT guest of the net tree, with A
(SCHED_FIFO) sending 1000 packets/s and B (nice 19) sending constantly
on the other interface. Of the 20000 transmits on the RT interface,
6226 were done by B.

The patch does not help A's own packet, which waits for B in step 3.
It helps all the other RT senders, whose packets no longer wait for B
in step 4.

> Conceptually it looks wrong if the two classes (RT and non-RT) of
> traffic can affect each other. On the other hand it just affects veth
> and is not a class-problem for all drivers. So if this closes the small
> hole, why not.

Thanks. I will send v2 with preempt_disable_nested() and the commit
message limited to threaded NAPI.

> If it is contained with the nested version then it wouldn't even affect
> !RT traffic. It might yell if there is a preemptible path, I think
> ndo_start_xmit could be preeptible. I'm not entirely sure.

I went through the callers and found no preemptible path. netdevices.rst
documents ndo_start_xmit as called with BH disabled (interrupts
disabled for netconsole), and veth already relies on it: without NAPI,
veth_xmit() calls __netif_rx(), which has a lockdep assert for it.

I also ran v2 on !RT with PROVE_LOCKING through dev_queue_xmit() with
and without a qdisc, dev_direct_xmit(), pktgen, a tc redirect, generic
and native XDP redirect, and XDP_TX: no splat.

Florent
