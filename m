Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797182362;
	b=wqexxmVm9jtmFv8wA1+VMer/HTBRKT1iRbWCMdqI2cpNMpqO0DIoajteyU0v772wsnH+
	 EFuy4NtXOz7HBzxmWKrD/xm9Cqxm3z/uYOu4Qk/5ph5dvCcQNaeHRdqgOAqxOT5rxuFXJ
	 SqOk5oEsDTIxDwdmy3kpmevSNlWNDBa3I47gc6uH8CpLRO3AziSDleTdvhNAPteBNvVm0
	 iRtKgqb9xZjjhX0q9afBURw2XyjjYfZ7w27BNUaSCkWDHOCD57n6v6uG9/EaHH4giCb3T
	 OEZWAjq4H972SLghN3zsPUILN76nfYAJORSZByGcxOfLlliIF/+WCYzNoIU1z+u1pRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182362;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Stzzr/sDrDrC9d6QNHZ0qqjiRMTpPwum4mAScCJjCmo=;
	b=ggeubhsdcNHixVBII4DnRimbTJm5UQ/yjq1axHuxCymO3nZnxJ7ZspNyWvUWoSbrVepZ
	 21wkRCpK0aSnWChm3F/OKgoYOu8beiW/jU3O9fgDPcT1HbV66fMzTZ0R/EiVOfqA6pHhf
	 sOONZWS0ak+hyrpnES+3YHRbftwqkwJyZE1MYNcZG8PNuV0UyvCeTmjJVM+zAQ/vabxmj
	 Tf0KmUpqltWfeIAewyFnJ6lP6MhN9TQlaCLDPPEjMQwUfpHY9ZL2Pv0eN2ifwyoiesJUz
	 8U5NMbcvXWvPPDls7mkiP3h0iQcCfD8s6UpA1GRHGBihojqNsyfBqxyCTlkVYW5rCuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Q/6BkXcj";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B966606A31D;
	Sun, 13 Dec 2026 17:19:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q/6BkXcj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8ECDC1F01563;
	Sun, 13 Dec 2026 17:19:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797182361;
	bh=Stzzr/sDrDrC9d6QNHZ0qqjiRMTpPwum4mAScCJjCmo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Q/6BkXcjHiJm8MncbM+XNt87q5haWTSjo9PTeDX1oE+9VK5ZxK882T2jxkVVzAYQD
	 2YcyuachPUXU91FPzlIT/BvYTyETrXzS7YXK8wipVU106pSWNWNlk13YDn6DGn7JT0
	 371vWC+a01pJVDl5MCf18Sb4kGtojSf6IpeBe5k4pFJiexNoDZ41X2vryAL51h+6Dm
	 NKGveVj5SZAAbcWJ+4vUVwjXH16mQPzCHE5DAgNT+1TxQBpSbHTYavaX/gnphVSP9K
	 MmPgKGVUdm8n5FR+oOQ4sbNDfz5LODbO7V+YIWDo87PaNrhrF5G1IKocSpl/bhS83S
	 KEjZ8H31HlNyw==
Subject: Re: [PATCH net v2] ipv6: bound VRF-local routing header recursion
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
Date: Sun, 13 Dec 2026 17:19:20 +0000
Message-ID: <179718236013.3136.8992981925636022758@kernel.org>
In-Reply-To: <20261209-ipv6-srh-vrf-v2b-v2-1-c3d7de0a71a5@certik.com>
References: <20261209-ipv6-srh-vrf-v2b-v2-1-c3d7de0a71a5@certik.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 1 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Critical] ipv6: overly narrow guard in ipv6_rthdr_dst_input() allows
  stack overflow
- [Medium] The new recursion bound in ipv6_rthdr_dst_input()
  (net/ipv6/exthdrs.c) only counts one kind of hop: the next dst's input…
- [Low] ipv6_rthdr_dst_input() in net/ipv6/exthdrs.c reads
  skb_dst(skb)->input with a plain load (`skb_dst(skb)->input !=…

--

ipv6: bound VRF-local routing header recursion

This commit adds ipv6_rthdr_dst_input(), which wraps the final dst_input()
call in ipv6_srh_rcv() and ipv6_rpl_srh_rcv(). When the next dst is
ip6_input() on an L3 master device, it bounds nested re-entry with a new
per-task counter in task_struct. The limit is 4 under KASAN and 8
otherwise, and packets over the limit are dropped with
SKB_DROP_REASON_RECURSION_LIMIT.

> diff --git a/net/ipv6/exthdrs.c b/net/ipv6/exthdrs.c
> index ccc549de3c8a0..9c3d313122c83 100644
> --- a/net/ipv6/exthdrs.c
> +++ b/net/ipv6/exthdrs.c

[ ... ]

> @@ -368,6 +369,34 @@ static void seg6_update_csum(struct sk_buff *skb)
>  			   (__be32 *)addr);
>  }
>  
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
> +	if (skb_dst(skb)->input != ip6_input ||
> +	    !netif_is_l3_master(skb_dst_dev(skb)))
> +		return dst_input(skb);

[Severity: Critical]
Is keying the counter on a VRF master too narrow? The stack growth
comes from any synchronous path from this dst_input() back into
ipv6_rthdr_rcv(), and at least two of those never touch an L3 master.

The first is an ip6_input() dst whose device is neither loopback nor
a VRF master. rtm_to_fib6_config() sets RTF_LOCAL for RTN_LOCAL but
never sets RTF_ANYCAST for RTN_ANYCAST, and rtmsg_to_fib6_config()
copies rtmsg_flags and rtmsg_type from SIOCADDRT unchanged.
ip6_rt_get_dev_rcu() only switches dst->dev to loopback or the VRF
master when fib6_flags has RTF_LOCAL or RTF_ANYCAST. However,
ip6_rt_init_dst() sets dst.input = ip6_input from fib6_type alone.
So an RTN_ANYCAST route added over netlink, or an RTN_LOCAL route
added with SIOCADDRT and no RTF_LOCAL, on something like veth0 or
dummy0 yields input == ip6_input with an ordinary device.

ipv6_srh_rcv() and ipv6_rpl_srh_rcv() skip the IFF_LOOPBACK block for
that dst, and this check takes the uncounted dst_input() branch. Each
segment then adds another ip6_input()->ip6_input_finish()->
ipv6_rthdr_rcv() level, exactly as before the patch. With
CONFIG_NET_VRF=n, netif_is_l3_master() is constant false and the
wrapper is just dst_input().

The second is ip6_forward() with proxy_ndp. Take forwarding and
proxy_ndp enabled, with a pneigh_lookup() match for the next segment
address on the ingress device. ip6_forward_proxy_check() uses
ipv6_skip_exthdr() to step over the routing header, even with
segments_left non-zero, and returns 1 for an NDP ICMPv6 payload.
ip6_forward() then calls ip6_input(skb) directly without touching
hop_limit. That lands back in ipv6_srh_rcv() or ipv6_rpl_srh_rcv(),
with an ip6_forward() frame added to every level.

Both setups are within reach of an unprivileged user in a user and
network namespace. A remote peer can also hit a host that has such a
route or proxy entry configured. A single 127-segment SRH or RPL
packet would then still overflow the stack, which is the bug this
patch is meant to close.

Is there a reason to limit the counting to the VRF case? You could
count every non-loopback dst_input() here, or count on entry to
ipv6_srh_rcv() and ipv6_rpl_srh_rcv(). Either would cover these
paths too. Paths that hand the packet off asynchronously, such as
forwarding out a real device, return before the next pass and would
not accumulate depth.

[Severity: Medium]

Is this guard enough to bound re-entry into ipv6_srh_rcv()? It only
counts a hop when the next dst is ip6_input() on an L3 master. Any other
way back into the receiver skips current->ipv6_rthdr_recursion.

Take a seg6local End SID inside the VRF. When ipv6_srh_rcv() routes to
it, the dst input is lwtunnel_input() and not ip6_input(). So this check
takes the uncounted return dst_input(skb) branch.

seg6local End then runs:

input_action_end_finish()
  seg6_lookup_nexthop()
    seg6_lookup_any_nexthop(local_delivery=false)

seg6_lookup_any_nexthop() only rejects IFF_LOOPBACK dsts:

	if (!local_delivery)
		dev_flags |= IFF_LOOPBACK;

	if (dst && (dst_dev(dst)->flags & dev_flags) && !dst->error) {

vrf_dev_init() sets the VRF master up with only IFF_MASTER | IFF_NOARP.
That means a VRF-local next segment is accepted, and
input_action_end_finish() calls dst_input() directly:

ip6_input()->NF_HOOK(LOCAL_IN)->ip6_input_finish()->ipv6_rthdr_rcv()->
ipv6_srh_rcv()

This never goes through ipv6_rthdr_dst_input().

The only bound on those hops is dev_xmit_recursion() in lwtunnel_input().
It uses a separate counter (softnet_data.xmit.recursion, or
current->net_xmit.recursion on PREEMPT_RT) with its own
XMIT_RECURSION_LIMIT check.

The two budgets are independent. Could a segment list that alternates
[End SID, VRF-local] pairs nest about 8 counted plus 9 lwtunnel-counted
receive passes (4 + 5 under KASAN)? Each lwtunnel level also adds
lwtunnel_input(), seg6_local_input(), seg6_local_input_core() and
input_action_end*() frames.

That is about twice the depth the limit was sized for, based on the
XMIT_RECURSION_LIMIT precedent. The testing in the changelog covers one
seg6local hop followed by VRF-local segments, but not alternating chains.

Would it work to count VRF-local re-entry with dev_xmit_recursion_inc()
and dev_xmit_recursion_dec()? They are per-CPU (BH disabled) on !RT and
per-task on RT, and lwtunnel_input() already uses them on this path.
Counting on entry to ipv6_srh_rcv() and ipv6_rpl_srh_rcv() would also
bound the total nesting. Either approach would also avoid adding the new
ipv6_rthdr_recursion bitfield to task_struct.

[Severity: Low]

Should this read of skb_dst(skb)->input use READ_ONCE()?

dst_dev_put() writes the field without a lock during device teardown:

net/core/dst.c:dst_dev_put() {
    ...
	WRITE_ONCE(dst->input, dst_discard);
    ...
}

dst_input(), called just below, reads the same field with
READ_ONCE(skb_dst(skb)->input), and lwtunnel_set_redirect() does the
same. KCSAN will likely report this plain comparison as a data race
against dst_dev_put(). Reading the pointer once with READ_ONCE() and
reusing that value would match the existing convention.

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
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209-ipv6-srh-vrf-v2b-v2-1-c3d7de0a71a5%40certik.com
