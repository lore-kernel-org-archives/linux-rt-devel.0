Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918654;
	b=ieIpmi/b5WyT6PYMIwDnS/W9QSBlqNlNUowfxQWK6iqwYFlnYYLpyejkst4HZTip6gev
	 wc8JR+hGjooN52WMGa59mgJLUxh4vjRQbICK7f1K/omqCDDK+IlA6pWOEapmnU0MPRqbs
	 Du8+4D8PQXELeHbjm63U5x6q7SJvOHf5goIMD0dYx2dwDPlzlXlzlRlAMANfWMUGPnZER
	 Y5qgSs/NI77xUrittYKSdS4QWWWvtCXe862Tyu0wWC+NSNGLeLFQXUVmi6l99VVAUg3w/
	 UAfgbGpdx9ed7No3FfniwNZwXBqtYbG2eDCeSnF96hJlGU6GcTDpNYgO2eAcie3KjSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918654;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=alO518Ko7+xyk9pXUNisLBBqoBgpUlwestkIiaLRyyI=;
	b=xhk7qBqNKqCwp8TGyJaL9GFMpzuCdZeswbUBfdC4um6xvN1NcQ46IWRmCW7mTP430Jru
	 XHR9x2Wi/S5rRdH8wXU34gQXU4CMjvsnxsnGXeyLud0zoYMhP1emrafzaYgGexTUp1Ugh
	 xWrzFPQqlzN9L1EptphReHZEQ+fi2vLMw493I4Zf/T515IQ858FgmdmBTmrSFpjvMg/7c
	 rR+mSaRm+U8E2TvuIDRtRN4a0BYT3s4/bRSU0kkVrnZkVaxEv/8VYkmbmNqHfJ5mCgitG
	 S0pvJVmwsX2zsCEu42PYEvpzd/XrtKWO6RP09lXJTMB2gTPXR9lYI1GVIdFCDIxU/VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="afvi/vvA";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF59F606A31A;
	Thu, 10 Dec 2026 16:04:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=afvi/vvA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F5711F0092B;
	Thu, 10 Dec 2026 16:04:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796918654;
	bh=alO518Ko7+xyk9pXUNisLBBqoBgpUlwestkIiaLRyyI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=afvi/vvAgCUhnzZ6sYZkg2HWplSa8l1TllFdNE0q+SZytB7iAF1khICBxOZW0lpaH
	 V3tEoGaOefd7XOG+zX5eewyA8sc+5QEammPmP6CbRcI9H8Z6VIKZVge5Jf694AqQqx
	 8rBLXLBoIB7aObIz5hVpfAM9rsc340ozRhv13GEUE4E01CZ06554lpessplqpzJhj9
	 +aat+fO7wIZpF/C+e9q6IHHchSs87ROVSDvTwNNKGDFkFipmgWAJjCOXZjOcjvD/WR
	 3P6K4lghAm31o4bms6BuF/mCsQpaGIeO9OMrFT3kXY01N+fiel+eme7e9Qonq9Osg/
	 7DMeY13JfHJ1w==
Message-ID: <sashiko-outbox-261532@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2] ipv6: bound VRF-local routing header recursion
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dickson Wu" <dickson.wu@certik.com>
Cc: linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
In-Reply-To: <20261209-ipv6-srh-vrf-v2b-v2-1-c3d7de0a71a5@certik.com>
References: <20261209-ipv6-srh-vrf-v2b-v2-1-c3d7de0a71a5@certik.com>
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
Date: Thu, 10 Dec 2026 16:04:13 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Critical] ipv6: overly narrow guard in ipv6_rthdr_dst_input() allows
  stack overflow
- [High] ipv6: separate ipv6_rthdr_recursion allows lwtunnel_input()
  stack stacking
- [Low] ipv6: unannotated skb_dst(skb)->input read in
  ipv6_rthdr_dst_input()
--

commit d913750a98b265eaa58b45af8ecb22e3c6bdd14d
Author: Dickson Wu <dickson.wu@certik.com>

ipv6: bound VRF-local routing header recursion

This commit adds a per-task ipv6_rthdr_recursion counter and a helper
ipv6_rthdr_dst_input() to bound nested dst_input() re-entry during
VRF-local IPv6 SRH and RPL routing header processing.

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
Can this separate ipv6_rthdr_recursion counter allow lwtunnel_input() and
ipv6_rthdr_dst_input() to stack beyond the intended 4- or 8-level budget?

lwtunnel_input() already bounds seg6local recursion with
dev_xmit_recursion(), which uses the same 4/8 KASAN limit and per-task
net_xmit on CONFIG_PREEMPT_RT.

Because ipv6_rthdr_dst_input() tracks a separate counter and skips it for
lwtunnel_input(), an SRH packet alternating seg6local End SIDs with
VRF-local segments pushes two dst_input() frames per bounce while charging
only dev_xmit_recursion().

Once that limit is reached, ipv6_rthdr_recursion is still 0, allowing up to
14 nested dst_input() frames under KASAN (26 without KASAN).  Reusing
dev_xmit_recursion() would avoid a new task_struct field and enforce a
single recursion budget across lwtunnel_input() and routing header re-entry.

> diff --git a/net/ipv6/exthdrs.c b/net/ipv6/exthdrs.c
> index ccc549de3c8a0..9c3d313122c83 100644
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
> +	if (skb_dst(skb)->input !=3D ip6_input ||
> +	    !netif_is_l3_master(skb_dst_dev(skb)))
> +		return dst_input(skb);

[Severity: Critical]
Does this filter leave non-VRF paths able to recurse synchronously up to
127 times and overflow the kernel stack?

An RTM_NEWROUTE RTN_ANYCAST route leaves RTF_ANYCAST unset in
rtm_to_fib6_config(), so ip6_rt_get_dev_rcu() keeps a non-loopback,
non-L3-master dst->dev while ip6_rt_init_dst() still sets dst.input to
ip6_input().

SIOCADDRT can similarly add RTN_LOCAL or RTN_ANYCAST routes without those
flags, and CONFIG_NET_VRF=3Dn makes netif_is_l3_master() always false.

The input !=3D ip6_input check is also bypassed with proxy_ndp enabled and a
matching proxy neighbor entry: dst_input() enters ip6_forward(), where
ip6_forward_proxy_check() skips the routing header and synchronously calls
ip6_input(skb) without decrementing hop_limit.

A 127-segment SRH or RPL packet hitting either path can overflow the kernel
stack and panic the host, even from an unprivileged user namespace.
Bounding the non-loopback dst_input(skb) call unconditionally in
ipv6_rthdr_dst_input() would close these bypasses.

[Severity: Low]
Should skb_dst(skb)->input be read with READ_ONCE() here if this check is
kept?  fib6_nh_release_dsts() -> dst_dev_put() updates dst->input via
WRITE_ONCE(dst->input, dst_discard) without an RCU grace period, so this
plain read is a KCSAN data race (unlike dst_input(), which uses READ_ONCE()=
).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-ipv6-srh-v=
rf-v2b-v2-1-c3d7de0a71a5@certik.com?part=3D1
