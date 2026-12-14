Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797271005;
	b=NoVHE7LTd+UNN2JYAbHSf2QSNui7EpaMzU+j9n9RnDGGZL+lnd/W2sMWRPKzAKme0g7r
	 Ogf1R7zuH0k0jq6Xe6yMxemHhGAHtqB1ppyN1KogWU9Yzgf2Hc3+DdZowcM5dFSkYnTsQ
	 7F1rLa//ogjtsHZLXN65Oaw8RyhzGVmQfPcKINQRB6IsJDzYbSFk2vEm0jCXmPdn7bGhi
	 AxLY9J+/l546R5mq9ZJJW9GFia/gDy/2d3KEezl2ub2Kun6mdEj63z4SxcuWlcbiPOyrE
	 HsyHHdDL4oAul/my/aryr+sVYTCHEH0dAbz9R3XwkD627RQg1pTr3PPtOMp8QTnzSdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797271005;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=jNia+EQEoOR/lLErPT1N2Y6qDc383FneTxnWvdQWq3c=;
	b=flIWXghoxta+TvJpXQT9pWpxDb077afJHZ41M9IyJNIbXaA91hedzj2u1eEujR/1HwSA
	 LCIy1MSffh+xkd6LsQBVUA9NCLfG1GfnSpnBShu3lN8BcBloSaBDV2xOZNeeUHJM+dC4n
	 jUSlhrXoSOfShs86qRizfOhAtrGIYKz6Bk7FGCI2Kz8h7F1wBxTFapIDqjRS7g0VAQxvR
	 TvpeAgpRKEsGJLJ+d6gpID7nZzFM9fKoDtAqP8zmsZc6VHnpK0N0knEwisi5rYurm9aHq
	 uJwZ1Q83dIgzd/B/K8e0c3SfkgxOZohIlXh/cH6Rc4FZiDT3gWW683f9VsBidhPkzZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YBdaYOUr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12CD4606A31D;
	Mon, 14 Dec 2026 17:56:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YBdaYOUr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0810D1F00936;
	Mon, 14 Dec 2026 17:56:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797271004;
	bh=jNia+EQEoOR/lLErPT1N2Y6qDc383FneTxnWvdQWq3c=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=YBdaYOUrtP9AwHsoKm8sCeXc4Q2GpuKR4n95cpVoceh9XVQD+zFf9Apy8IJKQ1aq2
	 LdsL5Be6q66taDD3gU6d9TdTdxyouIDy6rjpCQm4Xjp2VquffgelQNFlTsrABRKUfd
	 NV2i986cLTHB5L1hsTNGH1IDqF6Ih6PjTAf/nf7exq6qPyRFxJkj8c3xHRrfjBwRFq
	 JriusLXEWZjQijk9PS9T8hAxKkERiVR79p4VpdDGuNpz/WJn9gqxbLw6RxeNCYmrWV
	 iC4p9xGgxXsSmUxXb5pMMIMJZY3JmRhgsxb8BitlwenczWPiF1jJB8St3VmHZH/dSG
	 RkRa8zTN2CqRw==
Subject: Re: [PATCH net v3] ipv6: bound VRF-local routing header recursion
From: netdev-bot+sashiko@kernel.org
To: dickson.wu@certik.com
Cc: netdev@vger.kernel.org, dsahern@kernel.org, idosch@nvidia.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, david.lebrun@uclouvain.be,
 alex.aring@gmail.com, andrea.mayer@uniroma2.it, mingo@redhat.com,
 peterz@infradead.org, juri.lelli@redhat.com, vincent.guittot@linaro.org,
 dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com,
 mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com,
 bigeasy@linutronix.de, clrkwllms@kernel.org, linux-kernel@vger.kernel.org,
 linux-rt-devel@lists.linux.dev
Date: Mon, 14 Dec 2026 17:56:42 +0000
Message-ID: <179727100253.3136.12573881197632324599@kernel.org>
In-Reply-To: <20261210-ipv6-rthdr-vrf-v3-1-25e3545c9894@certik.com>
References: <20261210-ipv6-rthdr-vrf-v3-1-25e3545c9894@certik.com>
X-sashiko-severity: Critical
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 1 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Critical] ipv6: narrow guard in ipv6_rthdr_dst_input() allows stack
  overflow
- [Medium] The recursion bound added in ipv6_rthdr_dst_input()
  (net/ipv6/exthdrs.c) covers only part of the nesting.

--

ipv6: bound VRF-local routing header recursion

The patch adds a per-task counter, current->ipv6_rthdr_recursion, which
limits how deeply the SRH and RPL receivers can re-enter themselves
through dst_input(). The counter only applies when the next segment
resolves to a VRF-local route, meaning the dst input is ip6_input and
the dst device is an L3 master. The limit is 4 levels with KASAN and 8
otherwise.

> diff --git a/net/ipv6/exthdrs.c b/net/ipv6/exthdrs.c
> index 843f78d2c6c08..6756d6783584c 100644
> --- a/net/ipv6/exthdrs.c
> +++ b/net/ipv6/exthdrs.c

[ ... ]

> +static int ipv6_rthdr_dst_input(struct sk_buff *skb, struct net *net,
> +				struct inet6_dev *idev)
> +{
> +	int err;
> +
> +	if (READ_ONCE(skb_dst(skb)->input) != ip6_input ||
> +	    !netif_is_l3_master(skb_dst_dev(skb)))
> +		return dst_input(skb);

[Severity: Critical]
Is a VRF master with ip6_input the only way for the next segment to
come back into ipv6_rthdr_rcv()? The recursion is not specific to VRF.
It happens whenever the dst picked by ip6_route_input() ends up in
ip6_input() on a device without IFF_LOOPBACK, and there are at least
two such cases that never touch current->ipv6_rthdr_recursion here.

The first is a local or anycast route that keeps a regular nexthop
device. ip6_rt_init_dst() sets rt->dst.input = ip6_input from
res->fib6_type alone, for RTN_LOCAL and RTN_ANYCAST. However,
ip6_rt_get_dev_rcu() only moves the dst to loopback_dev or the L3
master when res->fib6_flags has RTF_LOCAL or RTF_ANYCAST.
rtm_to_fib6_config() sets RTF_LOCAL for RTN_LOCAL but never sets
RTF_ANYCAST for RTN_ANYCAST, and rtmsg_to_fib6_config() copies
rtmsg_flags and rtmsg_type from a SIOCADDRT request as given.

An RTM_NEWROUTE RTN_ANYCAST route, or a SIOCADDRT RTN_LOCAL or
RTN_ANYCAST route without those flags, on a device such as dummy0
therefore yields a dst with input == ip6_input whose device is neither
loopback nor an L3 master. ipv6_srh_rcv() and ipv6_rpl_srh_rcv() skip
the IFF_LOOPBACK block, and ipv6_rthdr_dst_input() takes its early
dst_input() return. Every segment then nests another ip6_input() ->
ip6_protocol_deliver_rcu() -> ipv6_rthdr_rcv() pass, up to 127 deep.

ipv6_chk_rpl_srh_loop() only checks configured addresses, so a
route-only destination does not stop the RPL case either. With
CONFIG_NET_VRF=n, netif_is_l3_master() is constant false and the new
counter is compiled out completely, but this path still exists.

The second is proxy NDP. With forwarding and proxy_ndp enabled and a
proxy neighbour entry for a segment address on skb->dev, the next
segment resolves to a dst whose input is ip6_forward. The helper
again calls dst_input() without accounting it. ip6_forward() then
calls ip6_forward_proxy_check(), which walks past the routing header
with ipv6_skip_exthdr() regardless of segments_left. If the payload is
an ICMPv6 neighbour discovery message it returns 1, and ip6_forward()
calls ip6_input(skb) directly without decrementing hop_limit. Segments
can repeat, so one proxied address is enough to stack ip6_forward()
and ip6_input() frames for every segment.

An unprivileged user inside a user and network namespace can set up
either configuration. A remote peer can also use them against a host
that has seg6_enabled or rpl_seg_enabled set and one of these setups.
The seg6local End path through lwtunnel_input() is another instance of
the same gap.

Would it be more robust to drop the dst->input and
netif_is_l3_master() test and account every non-loopback dst_input()
made by the routing header receivers? An ordinary forwarded packet
does not re-enter the receive path synchronously, so the depth would
only build up on paths that really come back into ipv6_rthdr_rcv().

It would also avoid reading dev->priv_flags here. That field sits in
the net_device_read_tx group, not next to dev->flags, which the
IFF_LOOPBACK test already touched. Whether the counter should be the
new task_struct field or the dev_xmit_recursion() helpers that
lwtunnel_input() already uses is a separate question.

[Severity: Medium]
Does this bound cover all of the routing header re-entry?

A seg6local SID dst has input == lwtunnel_input, so it takes the plain
dst_input() path here and the new counter never sees it. Inside
seg6local, the End-family behaviours call seg6_lookup_nexthop() and
then dst_input() again:

net/ipv6/seg6_local.c:input_action_end_finish() {
	seg6_lookup_nexthop(skb, NULL, 0);

	return dst_input(skb);
}

input_action_end_t() does the same thing.

The local-delivery filter in seg6_lookup_any_nexthop() only drops dsts
whose device has IFF_LOOPBACK:

	if (!local_delivery)
		dev_flags |= IFF_LOOPBACK;

	if (dst && (dst_dev(dst)->flags & dev_flags) && !dst->error) {

For a local route on a VRF slave, ip6_rt_get_dev_rcu() makes the VRF
master the dst device, so a VRF-local next segment is not dropped. That
hop reaches ip6_input() -> LOCAL_IN -> ipv6_srh_rcv() without changing
current->ipv6_rthdr_recursion.

Segments in an SRH can repeat. A segment list that alternates between a
VRF-local address and an End SID is therefore limited only by the
existing check in lwtunnel_input():

	if (dev_xmit_recursion()) {
		...
		goto drop;
	}
	...
		dev_xmit_recursion_inc();
		ret = ops->input(skb);
		dev_xmit_recursion_dec();

That check uses XMIT_RECURSION_LIMIT with a '>' test, so it allows
limit+1 levels. Its budget is separate from the new counter.

Take a list that starts with 8 plain VRF-local hops and then alternates
through SIDs. Without KASAN it can nest about 8 + 9 = 17 ip6_input
passes, and with KASAN about 4 + 5 = 9. The commit message describes a
limit of 8 or 4. The extra levels also carry the heavier frames from
lwtunnel_input(), seg6_local_input_core(), input_action_*() and the
struct flowi6 in seg6_lookup_any_nexthop().

The VRF setup in a user namespace that the commit message describes can
also add seg6local routes to the VRF table.

Could this use dev_xmit_recursion(), dev_xmit_recursion_inc() and
dev_xmit_recursion_dec() instead of a new task_struct field?
lwtunnel_input() already uses that counter on the input path. It is
per-CPU on !PREEMPT_RT, where this code runs with BH disabled, and
per-task on PREEMPT_RT. Using it would give one shared bound for both
kinds of re-entry.

> +
> +	if (unlikely(current->ipv6_rthdr_recursion >= IPV6_RTHDR_RECURSION_LIMIT)) {
> +		__IP6_INC_STATS(net, idev, IPSTATS_MIB_INDISCARDS);
> +		kfree_skb_reason(skb, SKB_DROP_REASON_RECURSION_LIMIT);
> +		return -1;
> +	}
> +
> +	current->ipv6_rthdr_recursion++;
> +	err = dst_input(skb);
> +	current->ipv6_rthdr_recursion--;
> +
> +	return err;
> +}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210-ipv6-rthdr-vrf-v3-1-25e3545c9894%40certik.com
