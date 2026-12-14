Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797251332;
	b=4Pz9GyvDNm0RuKjBeMexjBJkZ9BS8wEj0CY1b/cVxz86Bql+QuHBQO+FjYoPZ9qyqH5K
	 ImM6wwCo1aCAJ0ttlA68N9FU32TYP/DGKt6HfPl4UU/NsIowIr9BO9/QwFDsvJoR+Leqr
	 GyzzjdkcktiRiif50+TCW8V1YhJAc1dnlMDuwvrrKGyMeDZSOZUIIwaAdpeLmp4GXm935
	 H/IYC2YgqeRGOzzpA/9vi/V9EDnNiIEfg1Rb4eoRjMZ8HQ9ljoHywDRqyn6UwuQJCW2u5
	 MCf+JDHYoNfzKuU2U76C/ydz/9JyKVMZcztKhoUoaEw73Eevw/WEFmTV1C98zwyrvAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251332;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=AIZUItQvB89XUL2gIbZD7InsWZqiCl3TeZ/8bKVrdIU=;
	b=bi50m8zsAJf4lCofKzLlB+B8LtdFpXhR408hbBLbAdY7w38zDekx+Wt6Brprpin9Yi+V
	 YJ/KYwOwwUq+MAPS79yybH3GeqMmACgymBAHdQkfWPOgKwOnrTbNrpTyOkEPmJys8xZdR
	 6TdgIqd+YuTNT5wa8OoT/6ScfG6NKP+3aM9yfRm+HHCTq03a+V3OUI1TKm8wQoUv7owZ2
	 F27GcNqhV7MtwtGR+C9dbHJHIRwWNBx28UNbcwP/HwGG8gx51ZlAaAzy2NWBS0LS0CrPF
	 PIw/L2N+TfUiv4fYcK5QHlygsN9RRLaZ+PL6nqfjw9ilFht6SGZ9R9Q1WsHA8KacXQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=NbeuI8eO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 463E0606A31D
	for <linux-rt-devel@lists.linux.dev>; Mon, 14 Dec 2026 12:28:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 463E0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=NbeuI8eO
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8c5ebbc5150so2190447b3a.3
        for <linux-rt-devel@lists.linux.dev>; Mon, 14 Dec 2026 04:28:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797251330; cv=none;
        d=google.com; s=arc-20260327;
        b=VlkuIztdyY831n9MxHpARYUZeFDnx7yHZCHKoHFAZjZnJ2006pYvZ7K8p729Vp6VSS
         wYYUTUmaNsF3bMkgBuCYrO1LQlJeoRR9EqM/cvfRHvyab/UCsa2uMYFR0W61WpAGDMW7
         MJ60RCTc9R6ytTUdLyLtdrtCNk2lxaFYs+eIdBoaWQCyvJEg19Oit72iPKwYkV/hS7Zo
         OGjqt4UtXsHsp67DBdSvMrR87iCGa06nwMnq/oIvqioPVP8af3OESzIsQ+0LpOvDUyV9
         MYE5taY0l306FKUUWw7NCqBxd35bOxGuVRsp2XocvfId3mNWGsUPQl3gMvLju8rPjyKf
         +7+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AIZUItQvB89XUL2gIbZD7InsWZqiCl3TeZ/8bKVrdIU=;
        fh=5ujc1FzI1A7JPJluZj8fNFMfXsXZ+K2+qCiLXdgyEaM=;
        b=hMT4+ErczArdCWgvSv2hD5B7bmNBE0l+VZW5HazGhXcjESWF7Tlnl686DeniM2oWbq
         aCHqgLlVOHvu/OZwh3WGW28rNMfyAHsDfaY2G4lFmNUesgAaJcU55DnN9yKN9A3NoKs9
         4A9Isb75/K9aVp10bFn65ScaCF0/MkrsnRLkU45GpcGqzuO58sP+ufheRKVys6tzNuyL
         jiThosZvBg+RR0VaetGK+oODg8QOFqG4N4/YsmDzC8ZddmmJKC02YakBzQUlusl+WL+T
         UWXjQrFl7y2NYIXCPGzxuIEW9/qgXvWCz7rax1qAgHUb2lRs5CHtz16dx0lIMo7gtj6W
         b0ag==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797251330; x=1797856130; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AIZUItQvB89XUL2gIbZD7InsWZqiCl3TeZ/8bKVrdIU=;
        b=NbeuI8eOvIgu5Kx6C6D/T0jrRRLAsCzJN/9bAoZzbNP31cQXTAUM8/GaqGR7NrdXnC
         lZXStx9WwVw4SqEG1wZgT/fJ2kEXLe/REJKrPemN2pjrGeK0nOE8mmd+XlwamfwSdUB5
         uZALPpwHVvjT1DVxI2Gzrk4TDc+jmL6e+6vLY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251330; x=1797856130;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AIZUItQvB89XUL2gIbZD7InsWZqiCl3TeZ/8bKVrdIU=;
        b=jU9HsYqueNRFkqq329eYDEyOdtlulLpIOeRIpU796smLxgYNjnSGndF5nifM4XUrO1
         PHH8z+87crAHpLbdt4Wi+OE/rpzA4TU8fdPIqOTixTJ4ZM32ZA/FG2/5hUOuoaLK5jQ+
         tJZduUj3Z+m6+A+p4tj9rvhPCpr+hlUX99vV5TAh/b8Rl9xY1Sb92Kyx5MCcbUKodC1p
         nD2Ck0Hd4wwQeqrevLJ9eXrqi7xTTmaMu0GdIgAOdPW9Gfd0lf+YNvYxpdzb6wmC2I4I
         5ApjWh9YewiUVRc+5EUmdCfJS/yHE2u8Lw/vIUTBjJh25tD0+vtBCMrEBi1ZHStUXZJU
         qUxg==
X-Forwarded-Encrypted: i=1; AL+hErHPkhpfIRsaH1uaZ7UT8VmQBAnKPEnmIk2sQaYEmbYxJ+zr1CHLaTqkpWtWs1hT/GRxDOVZUQA2xAHaF4pnJA==@lists.linux.dev
X-Gm-Message-State: AB4q+uF0sB+gVKwUWlnZYjhDpT+RxDOTFN6sSAU72V+pwRKpTIBg2xtI
	Dwmnd2kk9xhy4O1uybl2BRH2hEJ+pTZMdNywrsHH9BblVJl++DzD39AUYCZzcmI1ZjNEeXjTutb
	95ydwPUIfxy7lhVQ+fUK9LGbmLompZAE9buvYRBrO
X-Gm-Gg: AZFdTZfw6Mirl2WBpdBD2e6kRx7USm6y+rCcvDCThSM9tKH3IBg3mELbfGU9izyCi4r
	LfGBNKmesehpHF6nQSE6Ruy0nxg6MCOe9E+0XPwHdeSx11pUaF/i6PvkZ4HgdYQccwQjOYGihTl
	hZFEwbUiguikgzpB4KZSkG2PPXk6Q2onyxFo3X6uNXb8WkH72lgpNpHE4VLtKjfbHnECNDX7HCL
	hnQwG2Q8NnFx7PReBWh9z7OkXOrobFLscN0SzkUGOU8C/V4gorTLv+oNCAeQ8Nei4TCG2pRNXFm
	N3TLN/6+GfFb7F3QiedfWN5RFxXRJaeX2jbhOyuD8IJg1WfqmzKj6L5xKRoY4vL16//n/5GOSRV
	EWYo6XefjRj5V11mxu0btgRpDGZmaETb5f08Ln+g2yAu/b5lT73vF85Ir3aP2fRhuixWEpkIKu3
	F0mTIUFk9yjpX5/ZA0Ik7IGFLF67z4xZgf0Dc6/RwruJsExwIV7z+4QrwWLW+JFhgtagZR5rWPZ
	sAxep0=
X-Received: by 2002:a05:6a00:94f3:b0:8e4:6372:e239 with SMTP id
 d2e1a72fcca58-8e9e9fed0e8mr4539331b3a.9.1797251330604; Mon, 14 Dec 2026
 04:28:50 -0800 (PST)
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <QDISC-R0QC.v2.r0.20261210030600-1@mojatatu.com> <179724002276.3136.13136276041353052247@kernel.org>
In-Reply-To: <179724002276.3136.13136276041353052247@kernel.org>
From: Jamal Hadi Salim <jhs@mojatatu.com>
Date: Mon, 14 Dec 2026 07:28:39 -0500
X-Gm-Features: Aa3M54qlUHA3a7QGl3EyeZNOhuaYPtRvYM8cWObwyJZBOMswXs_dNjk--2qRaC4
Message-ID: <CAM0EoMnC+rieaiED9quW8OoMk9FfSBFOJ=qOkytOKbzq79Fdcg@mail.gmail.com>
Subject: Re: [PATCH net v2] net/sched: sch_frag: guard against same-CPU re-entrancy
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, jiri@resnulli.us, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
	horms@kernel.org, bigeasy@linutronix.de, clrkwllms@kernel.org, 
	rostedt@goodmis.org, linux-rt-devel@lists.linux.dev, stable@vger.kernel.org, 
	victor@mojatatu.com, sashiko-bot@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 4:20=E2=80=AFAM <netdev-bot+sashiko@kernel.org> wro=
te:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 0 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [High] On PREEMPT_RT, net/sched/sch_frag.c:sch_fragment() can still
>   deadlock.
>

good one.
pw-bot: cr

cheers,
jamal
> --
>
> net/sched: sch_frag: guard against same-CPU re-entrancy
>
> The patch records the task that owns the per-CPU sch_frag_data_storage in
> a new owner field. When the owner calls sch_fragment() again, the call
> skips the bh_lock and saves and restores the per-CPU state around its
> own fragmentation. Calls from other tasks still take bh_lock as before.
>
> Link: https://lore.kernel.org/netdev/20260827092345.2301937-1-fouriezhang=
@tencent.com/
> Closes: https://sashiko.dev/#/patchset/20260827092345.2301937-1-fouriezha=
ng@tencent.com
>
> > diff --git a/net/sched/sch_frag.c b/net/sched/sch_frag.c
> > index 75ee527509196..31590401ecb31 100644
> > --- a/net/sched/sch_frag.c
> > +++ b/net/sched/sch_frag.c
>
> [ ... ]
>
> > @@ -98,9 +112,20 @@ static int sch_fragment(struct net *net, struct sk_=
buff *skb,
> >
> >       if (skb_protocol(skb, true) =3D=3D htons(ETH_P_IP)) {
> >               struct rtable sch_frag_rt =3D { 0 };
> > +             struct sch_frag_data *data;
> > +             struct sch_frag_data saved;
> >               unsigned long orig_dst;
> > +             bool nested;
> > +
> > +             data =3D this_cpu_ptr(&sch_frag_data_storage);
> > +             nested =3D READ_ONCE(data->owner) =3D=3D current;
> > +             if (!nested) {
> > +                     __local_lock_nested_bh(&data->bh_lock);
> > +                     data =3D this_cpu_ptr(&sch_frag_data_storage);
> > +                     WRITE_ONCE(data->owner, current);
> > +             }
> >
> > -             local_lock_nested_bh(&sch_frag_data_storage.bh_lock);
> > +             sch_frag_copy_state(&saved, data);
> >               sch_frag_prepare_frag(skb, xmit);
> >               dst_init(&sch_frag_rt.dst, &sch_frag_dst_ops, NULL,
> >                        DST_OBSOLETE_NONE, DST_NOCOUNT);
> > @@ -111,13 +136,28 @@ static int sch_fragment(struct net *net, struct s=
k_buff *skb,
> >               IPCB(skb)->frag_max_size =3D mru;
> >
> >               ret =3D ip_do_fragment(net, skb->sk, skb, sch_frag_xmit);
>
> [Severity: High]
>
> The commit message says:
>
>   "A call from a different task is not the owner: it waits for the lock
>   and works on its own state"
>
> On PREEMPT_RT, can this wait between two tasks still deadlock against a
> qdisc root_lock on the same CPU? The question applies to both the IPv4
> branch and the IPv6 ip6_fragment() branch.
>
> The owner holds bh_lock across ip_do_fragment(), and the xmit callback
> takes the root_lock of the redirect target:
>
> sch_fragment()
>   __local_lock_nested_bh(&data->bh_lock)
>   ip_do_fragment()
>     sch_frag_xmit()
>       data->xmit() =3D=3D dev_queue_xmit()
>         __dev_xmit_skb()
>           spin_lock(root_lock);
>
> The reverse order happens when a classful qdisc such as HTB or prio runs
> its filters under root_lock, and one of those filters is action ct
> followed by action mirred egress redirect:
>
> __dev_xmit_skb()
>   spin_lock(root_lock);
>   dev_qdisc_enqueue()
>     ... tcf_mirred_forward()
>       tcf_dev_queue_xmit()
>         sch_frag_xmit_hook()
>           sch_fragment()
>             __local_lock_nested_bh(&data->bh_lock)
>
> On PREEMPT_RT without CONFIG_PREEMPT_RT_NEEDS_BH_LOCK,
> __local_bh_disable_ip() only calls migrate_disable(). That allows two
> tasks on CPU0 to interleave like this:
>
> Task A (CPU0)
>   sch_fragment(): takes bh_lock, owner =3D A
>   ip_do_fragment() -> dev_queue_xmit(dev2)
>   <preempted before spin_lock(root_lock)>
>
> Task B (CPU0)
>   __dev_xmit_skb(dev2): defer_list empty, takes root_lock
>   llist_del_all(&q->defer_list)
>   dev_qdisc_enqueue() -> act_ct -> mirred -> sch_fragment()
>   owner =3D=3D A !=3D current, so B blocks on bh_lock
>
> Task A resumes
>   try_cmpxchg() sees first_n =3D=3D NULL because B emptied defer_list
>   spin_lock(root_lock) blocks on B
>
> Would A and B then wait on each other with no way out? After that,
> every later sch_fragment() on CPU0 and every transmit through the dev2
> qdisc would hang as well.
>
> The owner check covers a task re-entering itself. The per-CPU lock is
> still held across a transmit path that can take other locks.
>
> On non-RT kernels with CONFIG_DEBUG_LOCK_ALLOC, wouldn't these two
> orders (bh_lock -> root_lock and root_lock -> bh_lock) also produce a
> lockdep circular dependency report?
>
> Could the per-CPU lock be kept out of the xmit callback entirely, instead
> of adding the owner check on top of it?
>
> [ ... ]
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/QDISC-R0QC.v2.r0.20261210030600-1%40mojatatu.com
