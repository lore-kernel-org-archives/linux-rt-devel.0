Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798533363;
	b=kMKaa1pnJTtCKTHSnjN9IAew7nbcWvMdG5Q6tBBFjOEOOl7j6awZ0TGULarTKJE+glR4
	 3NrWKr1iQ4RqQV1TCw/bJ/rAWvhH5GlzNwkEz/zBROKcR22WPgzLR7n7xnHpzblehW1VA
	 qYZ5wDSLtO69u3Y1WTElcDZJDz01A/Xh/13L2TlgDgGhavWjpffY/4KyRTcf+E5UPJAIA
	 4TDuHVHeYrmRw8Z7QTNzxTBjNxQWqIOOofZUuF4tpNB3Hao56WyNrFAzGI+m1MN/Pi0vK
	 LTmKiuwFPfYm12SYBFGbTiyTfT0j1uvYuiu6DbO1UA4n2SDLvaDEzRMsy3tb79uOZIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798533363;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=v52CeEiofSZL1/dPv74XFTy9DkpbXlJ9iHMcSFw+Oyc=;
	b=2X3kS1wF+fd+j1MHh2Mx5nYWgcGAesoCpDLKVpYTvYpHHAce7Sm5bwHRGvNlupJ13fbq
	 ESJGpR7O4pra3Oy0G3/tOf2eOpRvtG5sM+dmAnCnRyAfKphYQV4ucxFHn0vNRojbIeemo
	 BUmNDiQeT5kMMhXovAW+bog+6HhbmHS9bCUBCSPdVfYjbcT/q09aYNxRAtvOP1FZUrag8
	 YGKBJZmEY/rZeWawetxA8e+lQF/xO95XyZU09qXKrdKAhU1vrhkA76DQ44XBSoZrRX4I/
	 ggI/au1mw0DNgsEKOrPLEy+qI7IrrZ5AeUsAvqIzepqbimYFNZ1dSHKnJmXUa8CwpTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kGGoj91T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D51A606A31F;
	Tue, 29 Dec 2026 08:36:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kGGoj91T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A64351F000DA;
	Tue, 29 Dec 2026 08:36:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798533362;
	bh=v52CeEiofSZL1/dPv74XFTy9DkpbXlJ9iHMcSFw+Oyc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kGGoj91TxdUb+nuXWtwjmfCeMNMhfYo/XhnqW8oPx5ZLww/0obEnwyS0ecKZeukdc
	 C/g5BcLVRWOGCcpgnns9vYGVRPmvds2qqjmpz/fjnYqy+1N8hR1Z25J8Ayf0pJgXRe
	 cEY7WxJaXaFXrMhs/fvAEj7/HHKfKvvDx5219CyJRDrV5AMl/IJ1Zle70jxBw2eD7J
	 CTB1ZjPFDYK5kMGEJm+kel2VjDH+0mviN2OP5gC9qavt9L333n2iKbn7GrqXMowEKU
	 dy8UFqH24/7PJAtBQFOFknjrZfu9R4sdKB9oPCZK/6DNUdyU5Wdbh5Hql2/Ls6/XIG
	 RSyl8VMgaEpsg==
Message-ID: <sashiko-outbox-291283@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] net: count qdisc transmits in the tunnel recursion
 level
Reply-To: sashiko-reviews@lists.linux.dev
To: "Minjun Choi" <sbfmt06@gmail.com>
Cc: linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
In-Reply-To: <20261228083536.578-1-sbfmt06@gmail.com>
References: <20261228083536.578-1-sbfmt06@gmail.com>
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
Date: Tue, 29 Dec 2026 08:36:02 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] net: bumping IP_TUNNEL_RECURSION_LIMIT loosens GSO limits and
  breaks nsh_gso
- [Medium] net: lapb replays qdisc_nest into xmit.recursion via
  dev_recursion_level()
- [Medium] net: net_tx_action() omits qdisc_nest accounting around
  qdisc_run()
- [Medium] net: dev_recursion_level() with qdisc_nest breaks IPv6 PMTUD
  on VRF
--

commit 0233837f2f467af6434e79e40810fa31c129a5ad
Author: Minjun Choi <sbfmt06@gmail.com>

net: count qdisc transmits in the tunnel recursion level

This commit adds a separate qdisc nesting counter to dev_recursion_level()
and increments it around __dev_xmit_skb() so that tunnel recursion checks
account for devices with qdiscs.  It also raises IP_TUNNEL_RECURSION_LIMIT
from 5 to 8 on non-KASAN builds to compensate for qdisc-backed tunnels
adding two levels.

> diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
> index e7a91d3febc04..3f1dba67ec282 100644
> --- a/include/linux/netdevice.h
> +++ b/include/linux/netdevice.h
> @@ -3716,10 +3716,25 @@ DECLARE_PER_CPU(struct page_pool_bh, system_page_=
pool);
>  #define XMIT_RECURSION_LIMIT	8
>  #endif
> =20
> +/* dev_recursion_level() also counts the devices with a qdisc that the p=
acket is
> + * nested in. They use the same stack, but are not subject to
> + * XMIT_RECURSION_LIMIT: MAX_NEST_DEV limits how many of them can be sta=
cked.
> + */
>  #ifndef CONFIG_PREEMPT_RT
>  static inline int dev_recursion_level(void)
>  {
> -	return this_cpu_read(softnet_data.xmit.recursion);
> +	return this_cpu_read(softnet_data.xmit.recursion) +
> +	       this_cpu_read(softnet_data.xmit.qdisc_nest);
> +}

[Severity: Medium]
Does including qdisc_nest in dev_recursion_level() leak qdisc nesting into
xmit.recursion for lapbether?

lapbeth devices do not set IFF_NO_QUEUE, so inline transmits enter
__dev_xmit_skb() with qdisc_nest >=3D 1.  lapb_data_transmit() saves
dev_recursion_level() into LAPB_TX_DEPTH(skb), and lapb_xmit_queued() later
replays that count into xmit.recursion via dev_xmit_recursion_inc().

This consumes XMIT_RECURSION_LIMIT slots on downstream no-qdisc transmits
and can cause spurious SKB_DROP_REASON_RECURSION_LIMIT drops on non-looped
packets.  Keeping dev_recursion_level() unchanged and adding a separate
helper for tunnel recursion would avoid this.

[Severity: Medium]
Does returning qdisc_nest from dev_recursion_level() also break IPv6 PMTUD
and IPV6_MTU on VRF devices with a non-default qdisc?

When a non-default qdisc is attached to a VRF device, vrf_ip6_out()
redirects global and ULA IPv6 unicast packets through __dev_queue_xmit() ->
__dev_xmit_skb() -> vrf_xmit() -> vrf_process_v6_outbound() ->
vrf_ip6_local_out() with skb->sk intact and qdisc_nest =3D=3D 1.

Because ip6_skb_dst_mtu() and ip6_fragment() check
skb->sk && !dev_recursion_level(), np becomes NULL during synchronous qdisc
transmit.  IPV6_PMTUDISC_PROBE and IPV6_PMTUDISC_INTERFACE packets
exceeding cached PMTU are then dropped with -EMSGSIZE, IPV6_PMTUDISC_OMIT
packets are unexpectedly fragmented, and IPV6_MTU (np->frag_size) is
ignored during slow-path fragmentation.

[ ... ]

> diff --git a/include/net/ip_tunnels.h b/include/net/ip_tunnels.h
> index 87046ba50d45b..9489b60d895d1 100644
> --- a/include/net/ip_tunnels.h
> +++ b/include/net/ip_tunnels.h
> @@ -28,11 +28,16 @@
>  #endif
> =20
>  /* Recursion limit for tunnel xmit to detect routing loops.
> - * Unlike XMIT_RECURSION_LIMIT (8) used in the no-qdisc path, tunnel
> - * recursion involves route lookups and full IP output, consuming much
> - * more stack per level, so a lower limit is needed.
> + * It is compared with the number of devices and tunnels the packet is a=
lready
> + * nested in. Up to MAX_NEST_DEV more devices can follow the last tunnel=
, and
> + * tunnel recursion involves route lookups and full IP output, so leave =
enough
> + * stack for that.
>   */
> +#ifdef CONFIG_KASAN
>  #define IP_TUNNEL_RECURSION_LIMIT	5
> +#else
> +#define IP_TUNNEL_RECURSION_LIMIT	8
> +#endif

[Severity: Medium]
Does raising IP_TUNNEL_RECURSION_LIMIT to 8 on non-KASAN builds break
tools/testing/selftests/net/nsh_gso.sh and loosen software GSO recursion
limits?

inet_gso_segment(), ipv6_gso_segment(), and nsh_gso_segment() pass
IP_TUNNEL_RECURSION_LIMIT to gso_recursion_inc_test(), which counts
encapsulated headers 1-for-1 independently of qdisc_nest.  Raising the
macro allows 8 nested headers instead of 5 on non-KASAN kernels, causing
check_nsh_gso 5 0 in nsh_gso.sh (5 NSH headers plus 1 inner IPv4 header) to
transmit packets instead of dropping them, and making software GSO drop
behavior depend on CONFIG_KASAN.

Software GSO segmentation should use its own fixed constant rather than
sharing IP_TUNNEL_RECURSION_LIMIT.

[ ... ]

> diff --git a/net/core/dev.c b/net/core/dev.c
> index c28fc8e415edb..167bb29c2baa4 100644
> --- a/net/core/dev.c
> +++ b/net/core/dev.c
> @@ -5069,7 +5069,12 @@ int __dev_queue_xmit(struct sk_buff *skb, struct n=
et_device *sb_dev)
> =20
>  	trace_net_dev_queue(skb);
>  	if (q->enqueue) {
> +		/* The qdisc may call the driver directly. Count this level so
> +		 * that tunnels stacked below see how deep we really are.
> +		 */
> +		dev_xmit_qdisc_nest_inc();
>  		rc =3D __dev_xmit_skb(skb, q, dev, txq);
> +		dev_xmit_qdisc_nest_dec();
>  		goto out;
>  	}

[Severity: Medium]
Should net_tx_action() also update qdisc_nest around qdisc_run(q)?

Synchronous qdisc transmits through __dev_xmit_skb() enter ndo_start_xmit()
with qdisc_nest =3D=3D 1, whereas qdiscs that defer dequeue to net_tx_actio=
n()
(such as non-work-conserving or busy queues) enter at 0.  When the
outermost gretap qdisc defers to NET_TX_SOFTIRQ on a non-KASAN kernel,
iptunnel_xmit() sees level 0 on the first tunnel instead of 1 and allows 5
nested gretap tunnels instead of 4.

The same 1-level mismatch also makes dev_recursion_level() checks in
sk_mc_loop(), ip6_skb_dst_mtu(), and lapb_data_transmit() behave
differently depending on whether the qdisc bypassed or deferred.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228083536.578-=
1-sbfmt06@gmail.com?part=3D1
