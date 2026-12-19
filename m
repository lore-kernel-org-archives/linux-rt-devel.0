Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797719608;
	b=hq0OAhaTiXSt8izxcQ96NMxU8LP3miWYE1H84D0xfnqNu8xj1MDB/ddoNaqYNFhhFDXs
	 kq+SxvniURYSzAy8tF7v3jUD0Qb977plSieZkePgqfpcHcGQINV/6zLai8xo/E1BvdlJQ
	 Fg7f8cH4Inby1FdYMIe9LaaNFsiRMQIj1bxdshyr36WMlhNGkkgIsTdHy8oFO2ILmKB9C
	 WjbiU8UeSqrBaSyZmMQYgneExmEr3ZX80q7+df+GiVbBm8fdKiSogChK2EyqD5K9Am++L
	 u5gJZ3LNB4L7pWStIQ7UoUiWTDoJLy7T+jttE+3QVEKcUbmCEfLzhex4m4wdgHpbmgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797719608;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Cz6BXvKajBr3gUWIXL9QlLOzemCNBAeCXD+qV9fYazo=;
	b=XqVOQEzAgrjM+OE1O0NxmRIr+eYREVf+fARqGzY6MN4X/ZFTxXv4qq9UILhHe6366XXZ
	 YiiTZUz8JXx9NgefcvWZtsjxuQJEtIu6GAN+vBhIAcPcYNYwk5AGj5vlXMqH9lV/WZ9DT
	 7G8yAANplAM1ZBT3A9yslITFxjYIdRHwiR9tznBQQjFQFWMFS7/KizmL8Qw/7GpoW3BrL
	 VPcec+o8piUgoaYPIg8Hv8pqOKzb2zS1dKi3IeEKVwzGb/tIGPnARqHyE18JB6i09YzoP
	 da4FXImSvZmJbbKCQVN2Ag//x2GFIa0x5Lcp/02y10w1e38WEuqHOo3Pwbo84cuesBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E8RB37of;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02142606A32F;
	Sat, 19 Dec 2026 22:33:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E8RB37of
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40B421F000D9;
	Sat, 19 Dec 2026 22:33:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797719607;
	bh=Cz6BXvKajBr3gUWIXL9QlLOzemCNBAeCXD+qV9fYazo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=E8RB37ofbg7XgxXerxof5PUi5vv8EH1ZnmX/jyu9E1kORciUOVKSM4u/fbsHXNDjf
	 mj7Pzpfjaf9VdJUz3kP+bUsw86po4xdN6pJawgX+iL28rb/SkhkYELanIe4yI7VpzW
	 RS5zfXGor3TDr1IHni0WoKMa6ITlhza6pnWeLRQBbvAw3/7XvUljBLgf0EZvy1d/H1
	 XCOzSZCerd6O/0PP8iUi0cCnKuGqlcEvPVIw2nRu2vWdE1phwZ5oxWdZCNv2r2QHzI
	 ey2S6T5N+wo5FoACrNvtRB433OLYXE98J7O/b0nXs9Bn504jmPEjvmQF2nE1bB/Ia/
	 ih82qp5WmHGLw==
Subject: Re: [PATCH net v5] ipv6: bound routing header recursion
From: netdev-bot+sashiko@kernel.org
To: dickson.wu@certik.com
Cc: netdev@vger.kernel.org, dsahern@kernel.org, idosch@nvidia.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, david.lebrun@uclouvain.be,
 alex.aring@gmail.com, andrea.mayer@uniroma2.it, rostedt@goodmis.org,
 bigeasy@linutronix.de, clrkwllms@kernel.org, linux-kernel@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, mingo@redhat.com, peterz@infradead.org,
 juri.lelli@redhat.com, vincent.guittot@linaro.org, dietmar.eggemann@arm.com,
 bsegall@google.com, mgorman@suse.de, vschneid@redhat.com,
 kprateek.nayak@amd.com
Date: Sat, 19 Dec 2026 22:33:25 +0000
Message-ID: <179771960579.3147.2562998240319141533@kernel.org>
In-Reply-To: <20261215-ipv6-rthdr-bound-v5-1-aeec68f8d318@certik.com>
References: <20261215-ipv6-rthdr-bound-v5-1-aeec68f8d318@certik.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In net/ipv6/exthdrs.c, ipv6_rthdr_dst_input() limits routing-
  header re-entry with a separate counter, current->ipv6_rthdr_recursion.
- [Medium] net: task_struct lookup in lwtunnel_input() hurts cache
  locality

--

ipv6: bound routing header recursion

This patch limits how deeply the SRH and RPL receivers can re-enter
dst_input(), using a new task-local counter,
current->ipv6_rthdr_recursion. lwtunnel_input() now checks the sum of
this counter and dev_recursion_level() against XMIT_RECURSION_LIMIT.
Routing-header limit drops are counted as input discards.

> diff --git a/net/ipv6/exthdrs.c b/net/ipv6/exthdrs.c
> index 843f78d2c6c08..fcaa9b5a5844e 100644
> --- a/net/ipv6/exthdrs.c
> +++ b/net/ipv6/exthdrs.c

[ ... ]

> @@ -368,6 +369,23 @@ static void seg6_update_csum(struct sk_buff *skb)
>  			   (__be32 *)addr);
>  }
>  
> +#define IPV6_RTHDR_RECURSION_LIMIT (XMIT_RECURSION_LIMIT + 1)
> +
> +static void ipv6_rthdr_dst_input(struct sk_buff *skb, struct net *net,
> +				 struct inet6_dev *idev)
> +{
> +	if (unlikely(current->ipv6_rthdr_recursion + dev_recursion_level() >=
> +		     IPV6_RTHDR_RECURSION_LIMIT)) {
> +		__IP6_INC_STATS(net, idev, IPSTATS_MIB_INDISCARDS);
> +		kfree_skb_reason(skb, SKB_DROP_REASON_RECURSION_LIMIT);
> +		return;
> +	}
> +
> +	current->ipv6_rthdr_recursion++;
> +	dst_input(skb);
> +	current->ipv6_rthdr_recursion--;
> +}

[Severity: Medium]
Does this counter belong in struct task_struct?

Before this change, lwtunnel_input() on !CONFIG_PREEMPT_RT checked only
dev_xmit_recursion(). That reads softnet_data.xmit.recursion, which is
the same per-CPU cacheline that dev_xmit_recursion_inc() and
dev_xmit_recursion_dec() touch a few lines later.

With this patch, every packet that enters lwtunnel_input() also loads
current and reads the bitfield word holding ipv6_rthdr_recursion, deep
inside task_struct. That includes IPv4 packets and IPv6 packets with no
routing header at all, so BPF lwt, MPLS, ILA, seg6 and rpl input all
pay for it.

In NAPI softirq, current is whichever task was interrupted, so that
task_struct line is likely cold. ipv6_rthdr_dst_input() then does two
read-modify-write updates on it for every non-loopback segment handoff.
That word is shared with unrelated per-task bits such as in_thrashing
and in_nf_duplicate.

Networking already has a home for this kind of BH datapath recursion
counter: struct netdev_xmit in include/linux/netdevice_xmit.h. On
!PREEMPT_RT it is softnet_data.xmit, and on PREEMPT_RT it is
current->net_xmit. That gives the task-local behaviour you want on RT,
and keeps the counter on the already hot per-CPU line everywhere else.
The struct already holds recursion and other nesting counters such as
sched_mirred_nest, and it seems to have spare padding.

Could ipv6_rthdr_recursion live there instead, with small accessors
next to dev_recursion_level()? Then the combined checks in
lwtunnel_input() and ipv6_rthdr_dst_input() would read a single
cacheline on both configs.

The per-packet cost has not been measured, so this is a locality
concern rather than a confirmed regression.

[Severity: Medium]
Is the routing-header receive depth left out of the egress recursion
checks?

Only lwtunnel_input() reads current->ipv6_rthdr_recursion. The egress
guards look only at the xmit counter:

net/core/lwtunnel.c:lwtunnel_output() and lwtunnel_xmit() {
    ...
	if (dev_xmit_recursion()) {
    ...
}

net/core/dev.c:__dev_queue_xmit() {
    ...
		if (dev_xmit_recursion())
			goto recursion_alert;
    ...
}

net/ipv4/ip_tunnel_core.c:iptunnel_xmit() {
    ...
	if (unlikely(dev_recursion_level() > IP_TUNNEL_RECURSION_LIMIT)) {
    ...
}

The IP_TUNNEL_RECURSION_LIMIT checks in include/net/ip6_tunnel.h work
the same way.

A remote sender can build an SRH or RPL header whose segments hit
non-loopback local or anycast routes. That allows the full
IPV6_RTHDR_RECURSION_LIMIT (9, or 5 with KASAN) of nested frames:

ip6_input()->ip6_input_finish()->ip6_protocol_deliver_rcu()->
    ipv6_rthdr_rcv()->ipv6_srh_rcv()->ipv6_rthdr_dst_input()->
        dst_input()

The last segment can then resolve to an ip6_forward route, which is the
normal SRv6 transit case. Egress then starts with dev_recursion_level()
equal to 0, so it can use its whole budget on top of those receive
frames:

  - up to XMIT_RECURSION_LIMIT nested __dev_queue_xmit() levels
  - lwtunnel output encap
  - up to IP_TUNNEL_RECURSION_LIMIT tunnel levels

The comment in include/net/ip_tunnels.h notes that tunnel levels use
much more stack per level.

The commit message says:

  Do not increment transmit recursion for routing-header handoffs,
  preserving its egress budget and socket output decisions.

It only claims a combined bound for the rthdr and lwtunnel input pair.

Before this patch, the egress budget was only used from a shallow
receive stack, or under lwtunnel_input() nesting, which already counts
against the xmit counter. With this patch, the worst case is the rthdr
receive frames plus a full egress chain, and no single limit covers
that sum.

Could that combined depth still overflow the kernel stack, which is the
problem this patch sets out to fix? Per-level stack usage has not been
measured here. So it is not confirmed that 9 rthdr levels plus the
deepest egress chain actually exceed the stack size.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215-ipv6-rthdr-bound-v5-1-aeec68f8d318%40certik.com
