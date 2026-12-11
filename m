Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796986596;
	b=rCgFCHoXAqj/iioRMd6bu2amL3976rsGiJO+yAcq/spYIEaMF7/WzynEGBEJEVKKMr3Q
	 4PcxWKaYqFGDxxpCciHs33PHeP8iPFdmf8GIEwqZVPSyofQHCWIBzCDZchZ3q/SMjX3pI
	 VAZOKmnY+vPfrhpCww7OMQxe1tCp/Mx0IQhf6U/GUthKTR/L78Vt6ZrMW4MgIJTQlQIVd
	 Hvp8eCpxEJUMYP/Zbb0Ri6pDcxZ6svxL3PuuhaX9BHP3gwSAp1raampaqBVwmwg6+wcDk
	 rBeJDPixZATXTpBNvS1c8J54ON833lxE9TgINbPdn1RbkS4h9FzD1F+ORl87S3cbkjg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=V3Z618YSPJvccTsVmGSDUmoVY+tb1hz9l5mHiChUpHk=;
	b=a1T25gYvV+xaeWC9ee5VuHdo1BrCEeGA+Gy3muh6vGfmUcpMBKT0XEriU7EW+/SWYz6e
	 DkkQf+OUkPHrGv0PpWgJdSLvJpYYiC152b69byt8SpwP2NzM0ysthzUxcj24Iu69WI5jw
	 co32hOYer4j6cGOTPBUIJjctm+xOL3DqKlZ3ZoLebrVHaxFuuwMKsDzChFNYBDn7qhUNP
	 zNEGTRbVVCEP13CvXeHkRl9So98CWwczN7+X5Hn7dgoSaUyO181POYtyGZoySiQckx+2a
	 tcF+4ttg+kP4/yXkB+nFVWge63T3HzzohiEOvWtj6/f6BaEhn1ciE3o7C3WGg6ranew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=PcczUQ4j;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8599E606A325
	for <linux-rt-devel@lists.linux.dev>; Fri, 11 Dec 2026 10:56:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8599E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=PcczUQ4j
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8e44359a6c7so281752b3a.0
        for <linux-rt-devel@lists.linux.dev>; Fri, 11 Dec 2026 02:56:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796986595; cv=none;
        d=google.com; s=arc-20260327;
        b=gbMRGPZ+l9OQ5zp6k7TD6/pNggomhVFMAEiTLUeMqnBKAjMAZvoP3hdJUMdLt8Wkrd
         ZYuw7y7slbKKWyEulEwizu9tRLDwXORHfZLe483RHwzmZoXDEUmdLvR5OzjinZUcapvT
         3Vb5NT9p2zd3GqAgFzWMLFFDpYnyXLTIfaNFTSKrC0ajBZzxl88cS2nfo0i26sRHvnLw
         EvquPVbjlxZr6uf3WuEkYi8dvyBrtm6ENgOSUu1h/NBoFiliMvIy5VGe4VrJVQONoy2l
         GmDaclFgNP4AC3cFGxo+0N/Ve7+ivKtKSah/i1WDrKf1CLwZcfaPtdeUu02QHpNnv2Jb
         CkEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=V3Z618YSPJvccTsVmGSDUmoVY+tb1hz9l5mHiChUpHk=;
        fh=xLMIvr/pz7G9CQ2ZglJuqJ3UVqzLRcz1lQUUc1vwAR4=;
        b=hm6eOZ4JEeBYYugJ32QkdIubPRcG2voxtLODBjbpBNS8i8h5aQYWdJRVhHE8Np1pIm
         NIEPVLPi0fq8j3vsr+XpQpGDD5Gmr05gc8fsAz0ZkCSSPHvXsT+7yiIlAhe81BaCgiA8
         FCVJPyd/TNtaLh86DvJIBEmvrJY8r3SOa2XImi9bzAX2RD9Q3tFBUByBXQvCCWrNRvDT
         20hFfjpiigbbNeW3MDqcdaellCBh6jp4DCzYAcOa46rhqHgHLAvr1R5jmfNNCOcmr1DP
         VsFXYQS910gXE2SBDXIWjzRH13sklKpaO9C9b268BjWgTGXS+qTJDI/UafYCYP01J0lm
         +9mg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1796986595; x=1797591395; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=V3Z618YSPJvccTsVmGSDUmoVY+tb1hz9l5mHiChUpHk=;
        b=PcczUQ4jImuz9s/0KZQR1JcMaCtfLmVnCaqbGQdxktoevyM7pnvxfPDBOm4q7ajHq5
         n6P2hn5nJpLtcpt3pHAxqLILUWEhCS8haSnUjuzDR8EtZbvE2ozJ+ENU+1xTw5DAm+yd
         Wxb6xksVHoZ0YdyHfLkBjRISq0k81udM6sj/s=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986595; x=1797591395;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V3Z618YSPJvccTsVmGSDUmoVY+tb1hz9l5mHiChUpHk=;
        b=T0rMYEq+ED4UCqXd7IOiC2LVeNtzBksRU93l1TYI09g7dR53ev3Q5fMpdULpmeDwQG
         yGTJv7BDgLtFjZOTnKUyLbXoEtUrEBw5+3Fpl22C17YmsAWnfAMIUuoDZTDs93N1YdVI
         2rXjVZxyYuqxTufsZhBAHEe4CxDojFfBYVOktFAwI+/A6f4A1u3thaONMNlJX62Pb5OP
         lozWT0l0jQCNaFjKAxPqYBHnZVERiaAUJmSeBmKCr+pyFnlIHuisgTLeDWTQVqR3IDgg
         Ntqvsg7ipJoZz4zWxA0NbYc50fVaxfG2BSjrbCJvrky6gYTmUB/3/yM9R3Bb1oAe/LN0
         PVMg==
X-Gm-Message-State: AB4q+uGJW2TMEMl8iyNWgqNrWr7dnyIo5RX3DtuW3IUjAeds/dc30T3B
	8HtoW/Rwgt7s7lsEdEFuZzd7JaNxus7690WF8kUQUUpV9x65qKPIXfCgreB//UrwEmSEfVT3VFe
	n6nDCT3Z32DSyHvjyhoKMdN4WyEZWb2bFLj6B3Pqp
X-Gm-Gg: AZFdTZfBi7nFfnUPoy6koaTCydxzX4T4jGg9+2a953El+ll0ty6ZrYfsSZws2q+AmeQ
	c6dNFTVdy3OoVA8/3lWrppYH7dTeEbexJDZpLF7mRj8emATf4YALYoIJPz69M3xiftOImi5IyCb
	CtgKrppabBz5OiR90HloDMsloknfRJNBIBmlgEzqxJoFx9aq82Mura6JIPejZoZhdYRM5B/1DVW
	GDo0NUoeKbaHb5VQa96HxcvHmSn2EbJ+7nW+2AU0fEID3mLcMshbnb/+xmRHc8dqU1P7THMx8X+
	SBD75EuuRnC+YKGdu7k90irzqH2VbqtoVYEY1OpYGlBTjwj1+mDAVyRdOFzMhfseOu1rRuEWW3+
	pjp7uAhOnaGrgHPJsKqVVO6Y89fkTulmrCr4uvpxCd3sgRvugptgKG5qvTjjWrD8/bX95mETx+J
	qcV/U+mItnoC7HOjPq9RBuQ+2N+IZ/I7yMeYoPQCCyxXnbX6p5B3aRf37lSUmkkV90quHsW4E0l
	Su9Epsk
X-Received: by 2002:a17:90b:1cc3:b0:3b3:a1fc:136e with SMTP id
 98e67ed59e1d1-3b8ba861fa0mr1780694a91.58.1796986594609; Fri, 11 Dec 2026
 02:56:34 -0800 (PST)
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <QDISC-R0QC.v2.r0.20261210030600-1@mojatatu.com> <sashiko-outbox-262843@kernel.org>
In-Reply-To: <sashiko-outbox-262843@kernel.org>
From: Jamal Hadi Salim <jhs@mojatatu.com>
Date: Fri, 11 Dec 2026 05:56:22 -0500
X-Gm-Features: Aa3M54o_9U-coK1eiFkVp6gF9ZP6bhW7vKWNd1yQozqYwSHDIDDY6pxblmARgkM
Message-ID: <CAM0EoMkghqJMcdG+iW4U-_QpacDAzGKrFkv2N2-X7v+21d0sbA@mail.gmail.com>
Subject: Re: [PATCH net v2] net/sched: sch_frag: guard against same-CPU re-entrancy
To: sashiko-reviews@lists.linux.dev
Cc: linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 3:07=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 4 potential

summary: none of these issues are compelling enough for me to resend

> issues to consider:
> - [Low] net/sched: sch_fragment() can embed state in stack dst_entry
>   without per-CPU lock

yes - the dst is reachable but: replacing the scratch + lock with a
dst-anchored state machine reworks the re-entrancy model. That could
be a net-next cleanup i.e not a regression fix.

> - [Low] net/sched: stack bloat and duplicated lock logic in recursive
>   sch_fragment()

agreed, it would shrink the stack copy and turn the field-by-field
copies into one assignment, but it is only a cleanup (with no behavior
change), not wort a respin

> - [Low] net/sched: unconditional sch_frag_copy_state() on non-nested
>   sch_fragment() path

True, those two copies are unneeded on the non-nested path. Harmless
either way, and noted with the same cleanup.

> - [Low] net/sched: duplicated locking and redundant this_cpu_ptr() in
>   sch_fragment()

sure, it is redundant but the proposal you make adds nothing on the
correctness of the fix

cheers,
jamal

>
> commit 2e6a85c6e4eb64ae7f52e76631a7a94cf3e7c917
> Author: Jamal Hadi Salim <jhs@mojatatu.com>
>
> net/sched: sch_frag: guard against same-CPU re-entrancy
>
> This commit records the owning task in sch_frag_data_storage so that
> same-CPU re-entrancy into sch_fragment() skips re-acquiring bh_lock and
> instead saves and restores the per-CPU scratch state on the stack.
>
> Link: https://lore.kernel.org/netdev/20260827092345.2301937-1-fouriezhang=
@tencent.com/
>
> > diff --git a/net/sched/sch_frag.c b/net/sched/sch_frag.c
> > index 75ee527509196..31590401ecb31 100644
> > --- a/net/sched/sch_frag.c
> > +++ b/net/sched/sch_frag.c
> > @@ -17,6 +17,7 @@ struct sch_frag_data {
> >       unsigned int l2_len;
> >       u8 l2_data[VLAN_ETH_HLEN];
> >       int (*xmit)(struct sk_buff *skb);
> > +     struct task_struct *owner;
> >       local_lock_t bh_lock;
> >  };
>
> [Severity: Low]
> Can sch_fragment() avoid per-CPU storage and locking altogether by
> embedding the per-packet state alongside the stack dst_entry?
>
> sch_fragment() already allocates sch_frag_rt on the stack and attaches
> its dst_entry via skb_dst_set_noref().  Both ip_do_fragment() and
> ip6_fragment() copy that dst to every fragment in ip_copy_metadata() and
> ip6_copy_metadata() before invoking sch_frag_xmit().
>
> Wrapping the packet-local fields with a union of dst_entry, rtable, and
> rt6_info on the stack lets sch_frag_xmit() recover its state with
> container_of(skb_dst(skb), ...) before __skb_dst_copy() overwrites
> skb->_skb_refdst, removing the per-CPU scratch, bh_lock, and copies.
>
> [ ... ]
>
> > @@ -75,6 +76,19 @@ static void sch_frag_prepare_frag(struct sk_buff *sk=
b,
> >       skb_pull(skb, hlen);
> >  }
> >
> > +static void sch_frag_copy_state(struct sch_frag_data *to,
> > +                             const struct sch_frag_data *from)
> > +{
> > +     to->dst =3D from->dst;
> > +     to->cb =3D from->cb;
> > +     to->inner_protocol =3D from->inner_protocol;
> > +     to->vlan_tci =3D from->vlan_tci;
> > +     to->vlan_proto =3D from->vlan_proto;
> > +     to->l2_len =3D from->l2_len;
> > +     memcpy(to->l2_data, from->l2_data, sizeof(to->l2_data));
> > +     to->xmit =3D from->xmit;
> > +}
>
> [Severity: Low]
> Should the per-packet fields live in a separate sub-struct instead of
> allocating a full struct sch_frag_data on the stack in sch_fragment()?
>
> sch_fragment() puts a full saved struct, including unused owner and
> bh_lock fields, on the stack in both branches.  Under CONFIG_PREEMPT_RT
> or CONFIG_DEBUG_LOCK_ALLOC this bloats each frame up to MIRRED_NEST_LIMIT
> (4), and CONFIG_INIT_STACK_ALL_ZERO zeros those dead fields every call.
>
> Moving the eight scratch fields into a nested state sub-struct also
> replaces the manual field-by-field copies in sch_frag_copy_state() with a
> plain struct assignment, avoiding missed fields if new ones are added.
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
>
> [Severity: Low]
> Why does this re-fetch data with this_cpu_ptr() after taking bh_lock and
> switch to the internal __local_lock_nested_bh() helper?
>
> sch_fragment() runs with BH disabled, so the task cannot migrate across
> __local_lock_nested_bh(&data->bh_lock) and the second this_cpu_ptr() is
> dead code (and if migration were possible, unlocking data->bh_lock later
> would unlock the wrong CPU's lock).
>
> Because sch_frag_data_storage is a DEFINE_PER_CPU variable, this can keep
> using the public local_lock_nested_bh() and local_unlock_nested_bh()
> wrappers.  The lock, owner, save/restore, and unlock sequence is also
> duplicated verbatim in the ETH_P_IPV6 branch and could be factored out.
>
> > -             local_lock_nested_bh(&sch_frag_data_storage.bh_lock);
> > +             sch_frag_copy_state(&saved, data);
> >               sch_frag_prepare_frag(skb, xmit);
>
> [ ... ]
>
> >               ret =3D ip_do_fragment(net, skb->sk, skb, sch_frag_xmit);
> > -             local_unlock_nested_bh(&sch_frag_data_storage.bh_lock);
> > +             sch_frag_copy_state(data, &saved);
>
> [Severity: Low]
> Is sch_frag_copy_state() needed when nested is false?
>
> On the common non-nested path in both the IPv4 and IPv6 branches,
> sch_frag_data_storage holds stale values that sch_frag_prepare_frag()
> overwrites and nothing reads after unlock.  Guarding both copies with
> if (nested) avoids two unnecessary copies per packet.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/QDISC-R0QC.v2.r0.=
20261210030600-1@mojatatu.com?part=3D1
