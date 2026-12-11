Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008472;
	b=MiHL1svbltbWWCd8h+RrjFqljgO7FWOBNbWyeQe5HhlZvRTBPAQqdub5O0DICjawd1Fb
	 Kl0HMUp3j6fNMaCSIrTlWIoDCqgewWel/QSZFJMM2OrVLA9pue+wuffS6g9kPwaOsyeJ9
	 Xub5di0sUoUEz9N00F5gvfbLjJRiASQZhcWaTrOMDl/jAQls/sqfRsfd5Vj5o91oCiRE3
	 K8NTZe8iibzOMtxfQjiUhHiCbgBgRSL5jFDQUMLx8uEALlDqVG7glQxqxTdVBIJ/g3gmZ
	 O7kbj3BsxScW3r0UHLIEA+jqhlqQidsxzVE/RpNdfamTW8XCc9UK7/4+pmwD6KP1HeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008472;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LDeSgFkqUYO/DJNkUEyrpqa9qujJR++thyjXqjgwFXM=;
	b=v/ysgeTDqbI+n5txOlQNcHlHz8AhaGW9AG6wwhw7rToX6l7FVcdACqmB2nsFIyNORYI/
	 /SAMns4FEyJjt3y5J/KSREmWMnBgOe6MlVMubc6yBB4BTijoaKGlPZeN+X6QaItrqUDo1
	 6/3W/Rlr5ePRrqa0T44+LWTSeo9ipgC5yNdjuy+wVexNIjH2ccIVkMfFdrHqLr2tExFu8
	 dibQBDGxh1EOerd4BTnxP8a7NLBlGmnYGWnlKFTjHnyxOVAIgSczRZDgzxUvYXPl0osex
	 bOVu6g+K5BchDNpbFldg70nAN/1DRk+VniQUNtsQlsw3Cw9PIG6nz2pLFrJjYNghk4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UadeKMNt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 664EF606A31A;
	Fri, 11 Dec 2026 17:01:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UadeKMNt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC7971F01562;
	Fri, 11 Dec 2026 17:01:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797008472;
	bh=LDeSgFkqUYO/DJNkUEyrpqa9qujJR++thyjXqjgwFXM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UadeKMNtrG4VQXmdix7ZMtuaxRzqafY8baaKgwCO1eGmBzC8KrWyesmPDmzAqamEP
	 7Qzw1R82c0KVHTyGgthyannImDEeFbf+3iOJiSksorkubOelL+hRBq0EQQtEUebnjS
	 lsFMzFBWZFTjFe5yWDmjdzDCSSeoeTD9jUwSTvRVolKB1/B7IBvQQqCaVNC61GR9mb
	 n4+HJPQpYM7xavw4motUy66mW0qt8QAI+rNPBo/Rnw3he2iW3CUs6rhG3EEKJVKkJw
	 YWbJW92ZtuvKEqvrAwvWnKQA2uUUNwQYZdz1nFynpjDCEh5lN8ylBK7cQBLZYd9Qr8
	 0RYhx/vo3RgJA==
Message-ID: <sashiko-outbox-264040@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v3] ipv6: bound VRF-local routing header recursion
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dickson Wu" <dickson.wu@certik.com>
Cc: linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
In-Reply-To: <20261210-ipv6-rthdr-vrf-v3-1-25e3545c9894@certik.com>
References: <20261210-ipv6-rthdr-vrf-v3-1-25e3545c9894@certik.com>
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
Date: Fri, 11 Dec 2026 17:01:10 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Critical] ipv6: narrow guard in ipv6_rthdr_dst_input() allows stack
  overflow
- [Critical] ipv6: ipv6_rthdr_dst_input() narrow guard leaves recursion
  bypasses
- [High] ipv6: separate ipv6_rthdr_recursion allows lwtunnel_input()
  stacking
--

commit 9d487e380ef318f29a031dedcd0a6100b2f2e61b
Author: Dickson Wu <dickson.wu@certik.com>

ipv6: bound VRF-local routing header recursion

This commit adds a per-task ipv6_rthdr_recursion counter to struct
task_struct and wraps the non-loopback dst_input() call in ipv6_srh_rcv()
and ipv6_rpl_srh_rcv() with ipv6_rthdr_dst_input() to bound nested
VRF-local routing header re-entry.

> diff --git a/include/linux/sched.h b/include/linux/sched.h
> index e4f6323d78555..f59649ef54e55 100644
> --- a/include/linux/sched.h
> +++ b/include/linux/sched.h
> @@ -1073,6 +1073,7 @@ struct task_struct {
>  	unsigned                        in_thrashing:1;
>  #endif
>  	unsigned			in_nf_duplicate:1;
> +	unsigned			ipv6_rthdr_recursion:4;
>  #ifdef CONFIG_PREEMPT_RT
>  	struct netdev_xmit		net_xmit;
>  #endif

[Severity: High]
Can a separate ipv6_rthdr_recursion counter be stacked with
dev_xmit_recursion() in lwtunnel_input() to exceed the intended stack
budget?

lwtunnel_input() already guards seg6local recursion with
dev_xmit_recursion(), using the same 4/8 KASAN budget and
current->net_xmit.recursion on CONFIG_PREEMPT_RT.

Because seg6_lookup_any_nexthop() only rejects IFF_LOOPBACK, an SRH packet
can alternate 5 seg6local End and VRF-local segments under KASAN (9
otherwise) while ipv6_rthdr_dst_input() leaves ipv6_rthdr_recursion at 0.
Appending 4 (or 8) VRF-local segments stacks 14 (or 26) dst_input() frames.

Reusing dev_xmit_recursion() and dev_xmit_recursion_inc()/dec() in
ipv6_rthdr_dst_input() would avoid adding an IPv6-specific field to struct
task_struct and enforce one shared stack budget across both paths.

> diff --git a/net/ipv6/exthdrs.c b/net/ipv6/exthdrs.c
> index 843f78d2c6c08..6756d6783584c 100644
> --- a/net/ipv6/exthdrs.c
> +++ b/net/ipv6/exthdrs.c

[ ... ]

> @@ -368,6 +369,34 @@ static void seg6_update_csum(struct sk_buff *skb)
>  			   (__be32 *)addr);
>  }
> =20
> +#ifdef CONFIG_KASAN
> +#define IPV6_RTHDR_RECURSION_LIMIT 4
> +#else
> +#define IPV6_RTHDR_RECURSION_LIMIT 8
> +#endif
> +
> +static int ipv6_rthdr_dst_input(struct sk_buff *skb, struct net *net,
> +				struct inet6_dev *idev)
> +{
> +	int err;
> +
> +	if (READ_ONCE(skb_dst(skb)->input) !=3D ip6_input ||
> +	    !netif_is_l3_master(skb_dst_dev(skb)))
> +		return dst_input(skb);

[Severity: Critical]
Does filtering on netif_is_l3_master() leave non-VRF ip6_input() routes
open to unbounded 127-segment recursion and stack overflow?

When CONFIG_NET_VRF is disabled, netif_is_l3_master() is always false and
the guard is compiled out.  With CONFIG_NET_VRF enabled, an RTN_ANYCAST
route via Netlink leaves RTF_ANYCAST unset in rtm_to_fib6_config() (and
SIOCADDRT leaves RTF_LOCAL/RTF_ANYCAST unset in rtmsg_to_fib6_config()).

ip6_rt_get_dev_rcu() then keeps the non-loopback, non-VRF nexthop device
while ip6_rt_init_dst() still sets dst->input =3D ip6_input.  An unprivileg=
ed
user in a user and network namespace can install such a route and send a
127-segment SRH or RPL packet to bypass this guard and overflow the stack.

The netif_is_l3_master() check also reads dev->priv_flags from the
net_device_read_tx cacheline on the local receive path.

[Severity: Critical]
Can the READ_ONCE(skb_dst(skb)->input) !=3D ip6_input check also be bypassed
through ip6_forward() proxy_ndp re-entry?

With forwarding, proxy_ndp, a proxy neighbor entry on skb->dev, and a
unicast route (dst->input =3D=3D ip6_forward), this guard is skipped.  For =
an
SRH or RPL packet carrying an ICMPv6 Neighbor Discovery payload,
ip6_forward_proxy_check() skips the routing header via ipv6_skip_exthdr().

ip6_forward() then calls ip6_input(skb) directly without decrementing
hop_limit, recursing up to 127 times and overflowing the kernel stack.
Skipping the guard for lwtunnel_input() also lets seg6local routes
interleave with VRF-local segments for 15 nested input passes under KASAN.

Bounding the non-loopback dst_input(skb) call unconditionally in
ipv6_rthdr_dst_input() (and sharing the recursion counter with
lwtunnel_input()) would close these bypasses.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-ipv6-rthdr=
-vrf-v3-1-25e3545c9894@certik.com?part=3D1
