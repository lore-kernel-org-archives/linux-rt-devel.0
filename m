Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797355209;
	b=3vs79B4mAzneNrM6ivoKAR3hDmSh7/aerhHuTrRLgCWM0tqTiC5y113C6EnfU1mvIWuB
	 h/a8xavnjOAUPQ3DJgu+bDxFrGJ/ve2+20/RL6gNTmt5TXckxjI9iIWzFLNCfpLed+KjC
	 HDCzCvXYiQ0gEMHP+SRI7PucWppfdT2JjX9a61EALM1zwEwd58dhWIoEEE5ZktvzFRXJz
	 vUFzWzK+vmMNbk2vFUD1C0YafK5lwkB6vQe+6UogLKlPvfh3uLISmSB0f05yv/nH9/uAf
	 SyWPXVfNdjznHBYMnM/UaZTbUF6mDHIRFhkTjzw++rf82i4SUF0c3H0T7FPUleqK/iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355209;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=1DvVvoR4YMmA4LJ35tWSj1ANG2evutDTyta/7p6Io7k=;
	b=d/iqtLjBPUWnPwG6TblzNB9ONscBx4Rt8MNBX5yI7qdzEbaf/BK0kb9ZujjhuO+5Wn1k
	 dzthM/5Q5oU7FGbv7KKgGUwBPV5z0H5VNcl6He6JV3TPbZKzPxobasNB6nrIJ//vXlt3j
	 OQO8udW+Y+6imBSrmLnfXe4+rT7wluKbA2l3AQ8m5iIAThZKeQhzi1KNnMoDGMUK9LWwo
	 k87I+GA5W4PcR/0Qh/sPoEgldxUEWa6T7AYnpnLi/9q+5isAL8UAnDaTr/2DqsIgQSoZI
	 A6D4bWCKH42LU10bFoxyLdwRNXfthmGahpCGQLu7+Ygnt1JGMgGRlmlJFi6C/M2gHMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IZVwYgsU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CF18606A32F;
	Tue, 15 Dec 2026 17:20:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IZVwYgsU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F27D71F01570;
	Tue, 15 Dec 2026 17:20:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797355208;
	bh=1DvVvoR4YMmA4LJ35tWSj1ANG2evutDTyta/7p6Io7k=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=IZVwYgsUuteBsNwsw3zkrza3/z+moZ0KDDrOYnip5d9Y9H+28qp/KJ54HhRNJ6Fg2
	 nNWIQ+bh9YEgcBt+p9/D+jN7ydmYKRqDO/gUvvwq0iYn4j+/ppzwcQPX/zcrUHsXEO
	 eF5sYfhKmjT1lg8WGGGPxKQlyYpIsgkF64H8T1WMmU1kT7yBNjVp9o2N7JncCm4Hyf
	 mKyenawET2xumUglbspFNoOAR9yJ2UaPIPNREl1eii/1mae7MAvzpwx/sCZDeqzJZF
	 l9Cc+jaCSHK4quWVmGBdxfl1AihT6ioRsJRh4XuZk5Z2cpiVSfx/jIaSnbllM3nOaN
	 u3crIM5a4IU4A==
Subject: Re: [PATCH net v4] ipv6: bound routing header recursion
From: netdev-bot+sashiko@kernel.org
To: dickson.wu@certik.com
Cc: netdev@vger.kernel.org, dsahern@kernel.org, idosch@nvidia.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, david.lebrun@uclouvain.be,
 alex.aring@gmail.com, andrea.mayer@uniroma2.it, rostedt@goodmis.org,
 bigeasy@linutronix.de, clrkwllms@kernel.org, linux-kernel@vger.kernel.org,
 linux-rt-devel@lists.linux.dev
Date: Tue, 15 Dec 2026 17:20:07 +0000
Message-ID: <179735520752.3136.7988930761694782830@kernel.org>
In-Reply-To: <20261211-ipv6-rthdr-bound-v4-1-fe0e0d233aff@certik.com>
References: <20261211-ipv6-rthdr-bound-v4-1-fe0e0d233aff@certik.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] ipv6_rthdr_dst_input() in net/ipv6/exthdrs.c uses the shared
  transmit recursion counter as an input-side budget.
- [Low] ipv6_rthdr_dst_input() (net/ipv6/exthdrs.c:376) reports
  SKB_DROP_REASON_RECURSION_LIMIT when an SRH/RPL packet has too many…
- [Low] ipv6_rthdr_dst_input() raises the transmit recursion level around
  the whole synchronous dst_input() subtree.

--

ipv6: bound routing header recursion

This patch adds ipv6_rthdr_dst_input(), which wraps the non-loopback
dst_input() calls in ipv6_srh_rcv() and ipv6_rpl_srh_rcv() with the shared
dev_xmit_recursion() counter. Deeply nested SRH/RPL segments that re-enter
ip6_input() through non-loopback dsts are then dropped with
SKB_DROP_REASON_RECURSION_LIMIT instead of overflowing the kernel stack.

> diff --git a/net/ipv6/exthdrs.c b/net/ipv6/exthdrs.c
> index 843f78d2c6c08..2c3516f9a181b 100644
> --- a/net/ipv6/exthdrs.c
> +++ b/net/ipv6/exthdrs.c
> @@ -368,6 +368,20 @@ static void seg6_update_csum(struct sk_buff *skb)
>  			   (__be32 *)addr);
>  }
>  
> +static void ipv6_rthdr_dst_input(struct sk_buff *skb, struct net *net,
> +				 struct inet6_dev *idev)
> +{
> +	if (dev_xmit_recursion()) {
> +		__IP6_INC_STATS(net, idev, IPSTATS_MIB_INDISCARDS);
> +		kfree_skb_reason(skb, SKB_DROP_REASON_RECURSION_LIMIT);

[Severity: Low]

This isn't a functional bug, but the kernel-doc for this drop reason in
include/net/dropreason-core.h only covers virtual device dead loops:

	 * @SKB_DROP_REASON_RECURSION_LIMIT: Dead loop on virtual device, e.g. a
	 * tunnel whose route to its remote end goes out of the tunnel device
	 * itself.

Here it is used for a routing header nesting limit. That limit can trip
on a plain physical ingress device, for example with an
RTN_ANYCAST/RTN_LOCAL route without RTF_LOCAL, with proxy NDP, or with
CONFIG_NET_VRF=n. The VLAN priority tag depth drop in
__netif_receive_skb_core() already uses this reason more broadly than
documented.

Should the kernel-doc be widened to cover generic nesting depth limits,
or would a more specific drop reason fit better here?

> +		return;
> +	}
> +
> +	dev_xmit_recursion_inc();
> +	dst_input(skb);
> +	dev_xmit_recursion_dec();

[Severity: Medium]

This is the same counter the transmit side checks. It stays raised for
the whole synchronous dst_input() subtree, and that subtree can run all
the way to egress:

ipv6_rthdr_dst_input()
  dst_input()
    ip6_forward()
      dst_output()
        ip6_finish_output2()
          __dev_queue_xmit() / iptunnel_xmit() / ip6tunnel_xmit()

The check here runs before the increment. So the deepest admitted
dst_input() runs with the counter at XMIT_RECURSION_LIMIT + 1 (9, or 5
under KASAN).

Suppose the final segment then forwards out a noqueue device such as
veth, VRF or a tunnel. Won't __dev_queue_xmit() hit this check?

net/core/dev.c:__dev_queue_xmit() {
    ...
		if (dev_xmit_recursion())
			goto recursion_alert;
    ...
}

If so, it logs "Dead loop on virtual device ... fix it urgently!" at
net_crit, bumps tx_dropped, and drops a packet that the rthdr check has
just admitted.

The tunnel transmit paths have a tighter bound:

include/net/ip_tunnels.h:
#define IP_TUNNEL_RECURSION_LIMIT	5

net/ipv4/ip_tunnel_core.c:iptunnel_xmit() {
    ...
	if (unlikely(dev_recursion_level() > IP_TUNNEL_RECURSION_LIMIT)) {
    ...
}

ip6tunnel_xmit() has the same check.

Consider a packet with 6 to 9 nested non-loopback local SRH/RPL segments
(VRF-local, anycast/local routes without RTF_LOCAL, or proxy NDP) whose
final hop leaves through an ip, ip6 or UDP tunnel. It would pass the
check here, then be dropped as a tunnel dead loop and counted in
tx_errors on the tunnel device. Before this patch such a packet was
delivered.

Ordinary SRH transit also reaches egress with the counter at 1 now, so it
has one less level of tunnel nesting budget.

The comment above IP_TUNNEL_RECURSION_LIMIT describes this counter as
tunnel transmit nesting used for routing loop detection.

Should these receive-side increments count against that budget? The
drops would then be reported against the egress virtual device instead
of the routing header depth.

[Severity: Low]

Raising the transmit recursion level around the whole dst_input()
subtree also affects code that treats dev_recursion_level() != 0 as
"nested inside a virtual device transmit":

net/core/sock.c:sk_mc_loop() {
    ...
	if (dev_recursion_level())
		return false;
    ...
}

include/net/ip6_route.h:ip6_skb_dst_mtu() {
	const struct ipv6_pinfo *np = skb->sk && !dev_recursion_level() ?
				inet6_sk(skb->sk) : NULL;
    ...
}

ip6_fragment() has the same test before it uses np->frag_size.

Take an SRH whose next segment resolves to a VRF-local address:

ipv6_srh_rcv()
  ipv6_rthdr_dst_input()    <- counter is now 1
    ip6_input()
      ... segments_left == 0, L4 delivery

Any reply that TCP or ICMPv6 sends inline from softirq would now see
dev_recursion_level() == 1. The local socket's pmtudisc and frag_size
settings would then be skipped.

A multicast next segment would be affected too. If it is routed through
ip6_mc_input() -> ip6_mr_input() -> ip6_finish_output2(),
sk_mc_loop(NULL) would return false instead of true. That suppresses the
looped-back copy for local listeners on the outgoing interface.

lwtunnel_input() already has this side effect for seg6local. Is it
intended to extend it to plain SRH/RPL non-loopback processing?

> +}
> +

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211-ipv6-rthdr-bound-v4-1-fe0e0d233aff%40certik.com
