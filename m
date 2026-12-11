Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796976462;
	b=XHBihvqxrxP2SltsFDKpwuN5Ghx86wyYIkJikZWmCdmbMgGWcRcTfXJlh+p0pXV0TQom
	 DZHJozfG4YeWdTF0QFLPysxP+i7Wk4YSJzYV0I+dGWQUR1Sku7uxzFV9NNp3y/4lE0y28
	 L7cCBA6TROPVV/av2Bq4uHQDhXZHO+fUZrSvZ/B+OhOuwSZTyqX3V3sEyZHPTN+FBYqur
	 VRbDjwGhMBfw4BqaR3Xd3wu1Y+kt/utueaMqxhaw2zOSDO2kK267kbJ5T6uJ947QT0gJs
	 TdBbIKWwDmhCcMgcKKMRVzPQjGBwcCV3TFQmpXx+V6wJtSmSbp6EIUOgIZLNdz84wZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796976462;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PFa0N6kcYAZfF8rUMPpuzSCf82Y+XieR27HrrqmB0cc=;
	b=f+ivT0jL17aTQ7SxkBAAtZMQKmWuVjXdUX7jj4NaiEUqqcrYoBE6AZchlI7D1sZ7ZgQC
	 V676GanK8mcDm4o96Eypnrm8SHQ44PkiMzJmCcIv1Z7hQpKZTLHT/DxdTatoadSq+AQhq
	 1PTv4fj5XOHgkHoYPIhQiskT58L0uacOHrhebSFdHFxzqLHwcYqTKWm4SSatUpUjiSFMr
	 XciSpeOifiMZl+GTVtfX49Zu5DXH/3mChwaU65X2ECJL6dBzbWS0eZASgkwl68L1v8QHP
	 OmTnCEhUC00ZWzU0dFsBch87u3L6bx9yOYQGMKGZHsXW1LaakEkDUTHV/Jpd/3BJt8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UWOscncC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D5AB606A31A;
	Fri, 11 Dec 2026 08:07:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UWOscncC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A9951F0093B;
	Fri, 11 Dec 2026 08:07:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796976461;
	bh=PFa0N6kcYAZfF8rUMPpuzSCf82Y+XieR27HrrqmB0cc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UWOscncCXJjDK2WQM0tdX9dfbawSTd7dGQg7/36x5F95nbTXqkETkXfkAdIa6fjZ5
	 LPoS402U2giFyZtGZ6swZ7JmfUjVO/qaaTpGdtC82HlRNvhelI3p3FTds0MjX5e6vJ
	 iD2voTBzFBD8r6wbWhC6BZPuERSoonDiFWqSL0V6+mafsVsUnzMMuU8EnUPgOaoF81
	 B7FJNQb6So2VCa1VYkMP47cXysC2n1Csamht9T2meIZXhM80JKtXa9GB6KmaUjIanM
	 lsy66axyuztMbWKPuq8kVLO8csnWqMsmsH0GTTL0mWnlqDpLVQvcQZ6LKjr35Xk5ab
	 bO8IfvDYBaiPw==
Message-ID: <sashiko-outbox-262843@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2] net/sched: sch_frag: guard against same-CPU
 re-entrancy
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jamal Hadi Salim" <jhs@mojatatu.com>
Cc: linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
In-Reply-To: <QDISC-R0QC.v2.r0.20261210030600-1@mojatatu.com>
References: <QDISC-R0QC.v2.r0.20261210030600-1@mojatatu.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 08:07:41 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Low] net/sched: sch_fragment() can embed state in stack dst_entry
  without per-CPU lock
- [Low] net/sched: stack bloat and duplicated lock logic in recursive
  sch_fragment()
- [Low] net/sched: unconditional sch_frag_copy_state() on non-nested
  sch_fragment() path
- [Low] net/sched: duplicated locking and redundant this_cpu_ptr() in
  sch_fragment()
--

commit 2e6a85c6e4eb64ae7f52e76631a7a94cf3e7c917
Author: Jamal Hadi Salim <jhs@mojatatu.com>

net/sched: sch_frag: guard against same-CPU re-entrancy

This commit records the owning task in sch_frag_data_storage so that
same-CPU re-entrancy into sch_fragment() skips re-acquiring bh_lock and
instead saves and restores the per-CPU scratch state on the stack.

Link: https://lore.kernel.org/netdev/20260827092345.2301937-1-fouriezhang@t=
encent.com/

> diff --git a/net/sched/sch_frag.c b/net/sched/sch_frag.c
> index 75ee527509196..31590401ecb31 100644
> --- a/net/sched/sch_frag.c
> +++ b/net/sched/sch_frag.c
> @@ -17,6 +17,7 @@ struct sch_frag_data {
>  	unsigned int l2_len;
>  	u8 l2_data[VLAN_ETH_HLEN];
>  	int (*xmit)(struct sk_buff *skb);
> +	struct task_struct *owner;
>  	local_lock_t bh_lock;
>  };

[Severity: Low]
Can sch_fragment() avoid per-CPU storage and locking altogether by
embedding the per-packet state alongside the stack dst_entry?

sch_fragment() already allocates sch_frag_rt on the stack and attaches
its dst_entry via skb_dst_set_noref().  Both ip_do_fragment() and
ip6_fragment() copy that dst to every fragment in ip_copy_metadata() and
ip6_copy_metadata() before invoking sch_frag_xmit().

Wrapping the packet-local fields with a union of dst_entry, rtable, and
rt6_info on the stack lets sch_frag_xmit() recover its state with
container_of(skb_dst(skb), ...) before __skb_dst_copy() overwrites
skb->_skb_refdst, removing the per-CPU scratch, bh_lock, and copies.

[ ... ]

> @@ -75,6 +76,19 @@ static void sch_frag_prepare_frag(struct sk_buff *skb,
>  	skb_pull(skb, hlen);
>  }
> =20
> +static void sch_frag_copy_state(struct sch_frag_data *to,
> +				const struct sch_frag_data *from)
> +{
> +	to->dst =3D from->dst;
> +	to->cb =3D from->cb;
> +	to->inner_protocol =3D from->inner_protocol;
> +	to->vlan_tci =3D from->vlan_tci;
> +	to->vlan_proto =3D from->vlan_proto;
> +	to->l2_len =3D from->l2_len;
> +	memcpy(to->l2_data, from->l2_data, sizeof(to->l2_data));
> +	to->xmit =3D from->xmit;
> +}

[Severity: Low]
Should the per-packet fields live in a separate sub-struct instead of
allocating a full struct sch_frag_data on the stack in sch_fragment()?

sch_fragment() puts a full saved struct, including unused owner and
bh_lock fields, on the stack in both branches.  Under CONFIG_PREEMPT_RT
or CONFIG_DEBUG_LOCK_ALLOC this bloats each frame up to MIRRED_NEST_LIMIT
(4), and CONFIG_INIT_STACK_ALL_ZERO zeros those dead fields every call.

Moving the eight scratch fields into a nested state sub-struct also
replaces the manual field-by-field copies in sch_frag_copy_state() with a
plain struct assignment, avoiding missed fields if new ones are added.

[ ... ]

> @@ -98,9 +112,20 @@ static int sch_fragment(struct net *net, struct sk_bu=
ff *skb,
> =20
>  	if (skb_protocol(skb, true) =3D=3D htons(ETH_P_IP)) {
>  		struct rtable sch_frag_rt =3D { 0 };
> +		struct sch_frag_data *data;
> +		struct sch_frag_data saved;
>  		unsigned long orig_dst;
> +		bool nested;
> +
> +		data =3D this_cpu_ptr(&sch_frag_data_storage);
> +		nested =3D READ_ONCE(data->owner) =3D=3D current;
> +		if (!nested) {
> +			__local_lock_nested_bh(&data->bh_lock);
> +			data =3D this_cpu_ptr(&sch_frag_data_storage);
> +			WRITE_ONCE(data->owner, current);
> +		}

[Severity: Low]
Why does this re-fetch data with this_cpu_ptr() after taking bh_lock and
switch to the internal __local_lock_nested_bh() helper?

sch_fragment() runs with BH disabled, so the task cannot migrate across
__local_lock_nested_bh(&data->bh_lock) and the second this_cpu_ptr() is
dead code (and if migration were possible, unlocking data->bh_lock later
would unlock the wrong CPU's lock).

Because sch_frag_data_storage is a DEFINE_PER_CPU variable, this can keep
using the public local_lock_nested_bh() and local_unlock_nested_bh()
wrappers.  The lock, owner, save/restore, and unlock sequence is also
duplicated verbatim in the ETH_P_IPV6 branch and could be factored out.

> -		local_lock_nested_bh(&sch_frag_data_storage.bh_lock);
> +		sch_frag_copy_state(&saved, data);
>  		sch_frag_prepare_frag(skb, xmit);

[ ... ]

>  		ret =3D ip_do_fragment(net, skb->sk, skb, sch_frag_xmit);
> -		local_unlock_nested_bh(&sch_frag_data_storage.bh_lock);
> +		sch_frag_copy_state(data, &saved);

[Severity: Low]
Is sch_frag_copy_state() needed when nested is false?

On the common non-nested path in both the IPv4 and IPv6 branches,
sch_frag_data_storage holds stale values that sch_frag_prepare_frag()
overwrites and nothing reads after unlock.  Guarding both copies with
if (nested) avoids two unnecessary copies per packet.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/QDISC-R0QC.v2.r0.20=
261210030600-1@mojatatu.com?part=3D1
