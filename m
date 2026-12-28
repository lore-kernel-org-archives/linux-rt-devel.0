Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798474816;
	b=TLzCSSkArgpl0gPb1psDSzUV72Or2LdnSWbq/97UpWfLIhmMFsHuGUD1Laqe7Lr/pI0J
	 A0mcyTUywz/nUPFGAA8HKgZAU9+6R2iEOjkMve+vXHcXJAGOvIdtcGy877rvClDKj0e+x
	 Yi8WYVWNsAMTJ4y/kA9O3WwzQQN9R/efayG8XyiQAebwj2mEd1oav85b+7cj9kI73zSsA
	 x0DJMji41vrvUlC6/pEwyY3TP9RUWWDCpjx2L3ZWc41QvZS6xj6k8Wx/6cMc8xg/Zk2R3
	 NS3TGYNt5N7/5mhC6Wm/gC3yi5P8TNdeZvUc3aj6iMAlG4nCmxKF2FHaRVuqOU6IAMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798474816;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Yc8boRXu7tZ0J8yWzX+g8lCrHpzvK7jvMJZtjvA5Haw=;
	b=iNYM2g5xqxG891HCyg3KCXdPjpPAE5lslWeYqFgBUQ5DwXEaxXXKG5dWP21/SoCs09L0
	 MHCGFen5s1diLQSr+TxfP6ewk+d5k7Co4ssLwvWr+25ZTy8BckRnDtVaaLzFR99u9vTdR
	 s6U5a1JgNqSClui9qnbKEgRN6zq2UvbP3Sf+GoaQwJZGoW1jziDdTGY573Tk/g3FmquVq
	 ThXDu+FPqjP8mMjJ4/Qk153g9vsYWLdcepnnJFjDoSDaJKVEWqsCSyJ9glzl1xM6t5tdB
	 WrVHo5LHmZFv+/qXNo0iAPEpiUX5rCAWUtyR4y6pnTw1wKHKpqf5b+099zzk5c70njg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m04yO3Jg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D573F606A31F;
	Mon, 28 Dec 2026 16:20:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m04yO3Jg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 496FE1F000D9;
	Mon, 28 Dec 2026 16:20:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798474816;
	bh=Yc8boRXu7tZ0J8yWzX+g8lCrHpzvK7jvMJZtjvA5Haw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=m04yO3JgO0vYKqphbLnIeoycvA8ZpwQG2uSx0GGY9UaPzYI/bc3LfbNPKVPx75VT9
	 wRV+7WjCSBnLNG9J4RfPh2VvBbAp4yQ9TlBp9ndj/Ytp4EoSRpzUrGZjim1u4RXAhn
	 cHpY7ZOeBlweVnCFjHCkPiKAFCob9ZLq/TAsAjEevmIaAZEYWpf6UwFNoZJgvkTkwy
	 vOh8pBxdPXhJLzJLIe+t3sFBwn7hDCLFW0q94unmNAYkNDKmNd1EpiqGtxUQZDwAkQ
	 dOd625JrODztsRToX7YLzx+ylDmErsWv1rwfc7yeHFIHtSeRvxMKaSgw+xkNfFMgMW
	 f03Vw7TTPaeHg==
Subject: Re: [PATCH net v7] ipv6: bound routing header recursion
From: netdev-bot+sashiko@kernel.org
To: dickson.wu@certik.com
Cc: netdev@vger.kernel.org, dsahern@kernel.org, idosch@nvidia.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, andrew+netdev@lunn.ch,
 david.lebrun@uclouvain.be, alex.aring@gmail.com, andrea.mayer@uniroma2.it,
 rostedt@goodmis.org, bigeasy@linutronix.de, clrkwllms@kernel.org,
 linux-rt-devel@lists.linux.dev, sdf.kernel@gmail.com, kuniyu@google.com,
 wang.zhan@smartx.com, mkarsten@uwaterloo.ca
Date: Mon, 28 Dec 2026 16:20:14 +0000
Message-ID: <179847481482.179043.16578210239897142264@kernel.org>
In-Reply-To: <20261224-ipv6-rthdr-bound-v7-v7-1-c79b075e5a85@certik.com>
References: <20261224-ipv6-rthdr-bound-v7-v7-1-c79b075e5a85@certik.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] ipv6_rthdr_dst_input() (net/ipv6/exthdrs.c:371) keeps the
  shared transmit recursion counter raised for the whole dst_input()…
- [Low] The permanent commit message omits a behaviour change that the
  author measured.
- [Low] ip6_skb_dst_mtu() (include/net/ip6_route.h:316) and
  ip6_fragment() (net/ipv6/ip6_output.c:895) ignore the IPv6 options of…
- [Low] The kernel-doc for SKB_DROP_REASON_RECURSION_LIMIT
  (include/net/dropreason-core.h:644) defines the reason only as a 'Dead…

--

ipv6: bound routing header recursion

This commit adds ipv6_rthdr_dst_input(), which bounds the non-loopback
dst_input() handoffs made by the SRH and RPL receivers using the shared
transmit recursion counter. At the limit, the packet is counted as an input
discard and dropped with SKB_DROP_REASON_RECURSION_LIMIT.

> Bound these non-loopback handoffs with dev_xmit_recursion(), as
> lwtunnel_input() already does. At the limit, count an input discard and
> drop the packet with RECURSION_LIMIT.

[Severity: Low]
Could the commit message also mention the change for packets forwarded into
IP tunnels?

ipv6_rthdr_dst_input() in net/ipv6/exthdrs.c raises the shared counter around
every non-loopback handoff, including the last one into ip6_forward(). The
tunnel code tests the same counter against IP_TUNNEL_RECURSION_LIMIT (5).

The notes below the --- line record the result for SRH packets with local
intermediate segments forwarded into an ip6tnl device:

    3, 4 and 5 segments are delivered as before. 6 and 7 are now
    dropped at the tunnel, because its recursion limit reads the same
    depth.

That text will not be part of the git history or of stable backports.

These drops also differ from what the message describes. They happen in
ip6tunnel_xmit() in include/net/ip6_tunnel.h, increment the tunnel's
tx_errors instead of InDiscards, and log "Dead loop on virtual device".

> diff --git a/net/ipv6/exthdrs.c b/net/ipv6/exthdrs.c
> index 9e88a0e942f78..9cddc252b583f 100644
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
This isn't a functional bug, but should the kernel-doc for
SKB_DROP_REASON_RECURSION_LIMIT be broadened to cover this use?

include/net/dropreason-core.h currently describes the reason as:

	 * @SKB_DROP_REASON_RECURSION_LIMIT: Dead loop on virtual device, e.g. a
	 * tunnel whose route to its remote end goes out of the tunnel device
	 * itself.

ipv6_rthdr_dst_input() now also emits it on the IPv6 receive path, when an
SRH or RPL header needs too many nested non-loopback handoffs. No virtual
device and no loop are involved in that case.

> +		return;
> +	}
> +
> +	dev_xmit_recursion_inc();
> +	dst_input(skb);
> +	dev_xmit_recursion_dec();

[Severity: Medium]
Can this drop finite packets that were delivered before, once they reach the
transmit path?

In ipv6_rthdr_dst_input(), the counter stays raised for the whole dst_input()
call. That covers final forwarding through ip6_forward() and synchronous
replies after local delivery, as well as re-entry into ip6_input(). The depth
set by the sender's segments_left is then added to the level tested by the
transmit loop detectors.

For IP tunnel egress after 5 non-loopback handoffs:

ipv6_rthdr_dst_input()            level is now 5
  ip6_forward()
    __dev_queue_xmit()            level is now 6
      ip6tunnel_xmit()
        dev_recursion_level() > IP_TUNNEL_RECURSION_LIMIT    6 > 5, drop

iptunnel_xmit() in net/ipv4/ip_tunnel_core.c has the same check for tunnels
with an IPv4 outer header.

For other noqueue egress devices such as veth or bridge, the 9th handoff is
accepted and raises the level to 9. __dev_queue_xmit() in net/core/dev.c then
drops the packet, because 9 is above XMIT_RECURSION_LIMIT (8):

		if (dev_xmit_recursion())
			goto recursion_alert;

With CONFIG_KASAN the limit is 4, so this happens at the 5th handoff.

Both paths log a rate-limited "Dead loop on virtual device %s ... fix it
urgently!" message naming a device that is not looping. The tunnel path also
increments that device's tx_errors.

On a node with seg6_enabled or rpl_seg_enabled set, and with intermediate
segments that resolve to local or anycast routes on a non-loopback device, a
remote sender can choose segments_left to trigger this.

Would a separate counter for routing header re-entry work here, or raising
this one only when dst->input is ip6_input?

[Severity: Low]
Does the raised level also change how local sockets' replies are fragmented?

When the last segment is local through a non-loopback dst, the packet is
delivered inside the nested dst_input() in ipv6_rthdr_dst_input(), so
dev_recursion_level() is non-zero during local delivery.

ip6_skb_dst_mtu() in include/net/ip6_route.h and ip6_fragment() in
net/ipv6/ip6_output.c both ignore the socket's IPv6 options in that state:

	struct ipv6_pinfo *np = skb->sk && !dev_recursion_level() ?
				inet6_sk(skb->sk) : NULL;

A reply sent synchronously from that receive path would then lose the
socket's IPV6_MTU_DISCOVER (probe and above) and IPV6_MTU (np->frag_size)
settings, and be fragmented using the route MTU.

SCTP looks like one such case. It sends skbs owned by the real socket and can
set ignore_df, so replies larger than the MTU can reach ip6_fragment(). TCP
appears largely unaffected.

sk_mc_loop() in net/core/sock.c also returns false at any non-zero level:

	if (dev_recursion_level())
		return false;

This suppresses the loopback copy of a multicast packet forwarded from the
nested call. The effect there looks small, since ipv6_rthdr_rcv() drops
routing headers with a multicast destination, so only taps and raw sockets
could notice the missing copy.

lwtunnel_input() already exposes these readers in a similar way. Is it
intended to extend that to the plain SRH and RPL paths?

> +}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261224-ipv6-rthdr-bound-v7-v7-1-c79b075e5a85%40certik.com
