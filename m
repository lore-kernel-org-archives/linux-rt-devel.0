Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797456105;
	b=sS+CIbOSze5eyHPbSO+EzJLMnLSB9cZOBjgoEwauLWehgmOeTPeWjSv5YNg0noRoIoxb
	 20/MUxOkxC6OEBmTMlG68Wty0kxWOh93AHbQv+hIO2SyPaNFTzS/0lUiyZUkO62OmkIMF
	 5POc38MC52hBcIFPcWcnUetIFe5sUbtZVuNWuY1CFbcViYHcFHupPKMmE+Sb4S4nj9091
	 g8Dz4jSktNh7wPF2Ip79RHckePuWajO4QHhxSjMJK+28DDGi9hvVGl1yzgssqJn6TYw6L
	 7jbacGYcOemjnGUeTLU9hB3xCFVmbCceHUUUkgWzWUgBhI0d1LKoEQJS82pycESZvUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797456105;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IjEki6acXy1g8GvoY1PCzG64HUlAoGEHSr5NSv9Ru60=;
	b=0/kRgADNwiVpsIYrReWnimTe8I7xRaGTDsbIU4ywvLI0oWQH6BHUqUBKX2cqkFBkh/mA
	 JDS9bgDGw1gnHKs7qmyFBtxCDC9AZB0G+TweTc41/zcSbEeBxU3xabqd4KwoLlRcPOA3h
	 fA2FFkjiqFnAExiy1LbuBCay/LAuqnKLoszOExtuIHtX7X0uf3hzqdX2EedmMYgF70yvI
	 jofvdZTSLmNodWD1yulzI91RD0ObvifrJ11l+kEMQSE4eznXFEgkDS3Qyat/mVsH+XX+H
	 e9/Ry4nXaNo+DBv9FSkjz3X6H3VSlQsNk1h6IUIB5pZ/HGJAev6lXSEkiAGsNMefweQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fxHmH/Ij";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CFF0606A320;
	Wed, 16 Dec 2026 21:21:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fxHmH/Ij
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A44981F0156A;
	Wed, 16 Dec 2026 21:21:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797456104;
	bh=IjEki6acXy1g8GvoY1PCzG64HUlAoGEHSr5NSv9Ru60=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fxHmH/Ijk9cOGrQ9wBje63BRj1qdOLAcbIFL8U8IWWhOHxwx5cYQ4mFxcdZ0wF20h
	 lRdmeFS1PNYe5MPdBdKiDOO2uezPtYLgi3rF91DpDQN2nnEvD8enIfxKHdnhlW+bgm
	 IlALm76fjs6IEWv+uA/lWhDb+bUHJsU60S88XoopzrqFEUu0ljzCBAMRZIoppAAUIG
	 M4E26YcBbvLGsGMzUk7K5AvLmxBXJQpescdiR8C1gg8OJM5h1yeVImwvFGniB6J1Rp
	 HFWIcVMhFnmcUKhOvE+er6H+Tekc0LA/R9z/rtonFFZ3eR6cPS6PC89VP8Av5a+W7a
	 5UyVgmPpSNZcw==
Message-ID: <sashiko-outbox-273933@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v5] ipv6: bound routing header recursion
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dickson Wu" <dickson.wu@certik.com>
Cc: linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
In-Reply-To: <20261215-ipv6-rthdr-bound-v5-1-aeec68f8d318@certik.com>
References: <20261215-ipv6-rthdr-bound-v5-1-aeec68f8d318@certik.com>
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
Date: Wed, 16 Dec 2026 21:21:44 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ipv6: egress recursion checks ignore ipv6_rthdr_recursion depth
- [Medium] net: task_struct lookup in lwtunnel_input() hurts cache
  locality
--

commit 23f9a95acd56f75589e317ff2783ab647abccfa1
Author: Dickson Wu <dickson.wu@certik.com>

ipv6: bound routing header recursion

This commit adds a task-local ipv6_rthdr_recursion counter to bound
synchronous non-loopback dst_input() recursion in the IPv6 SRH and RPL
receivers, and checks the combined depth with dev_recursion_level() in
both ipv6_rthdr_dst_input() and lwtunnel_input().

> diff --git a/net/core/lwtunnel.c b/net/core/lwtunnel.c
> index 8223c44f10c8b..72136e1dfb856 100644
> --- a/net/core/lwtunnel.c
> +++ b/net/core/lwtunnel.c

[ ... ]

> @@ -438,7 +439,8 @@ int lwtunnel_input(struct sk_buff *skb)
> =20
>  	DEBUG_NET_WARN_ON_ONCE(!in_softirq());
> =20
> -	if (dev_xmit_recursion()) {
> +	if (unlikely(current->ipv6_rthdr_recursion + dev_recursion_level() >
> +		     XMIT_RECURSION_LIMIT)) {
>  		net_crit_ratelimited("%s(): recursion limit reached on datapath\n",
>  				     __func__);
>  		ret =3D -ENETDOWN;

[Severity: Medium]
Does reading current->ipv6_rthdr_recursion here add a cold task_struct
cacheline load on every lwtunnel_input() packet on !CONFIG_PREEMPT_RT?

Previously, lwtunnel_input() only read per-CPU softnet_data.xmit.recursion
on the cacheline already touched by dev_xmit_recursion_inc()/dec().
Reading current->ipv6_rthdr_recursion fetches the interrupted task's
bitfield cacheline per packet and dirties it twice per SRH/RPL handoff.

Storing ipv6_rthdr_recursion in struct netdev_xmit instead (which already
has alignment padding and lives in softnet_data.xmit on !CONFIG_PREEMPT_RT
and current->net_xmit on CONFIG_PREEMPT_RT) would keep both counters on
the same hot cacheline.

> diff --git a/net/ipv6/exthdrs.c b/net/ipv6/exthdrs.c
> index 843f78d2c6c08..fcaa9b5a5844e 100644
> --- a/net/ipv6/exthdrs.c
> +++ b/net/ipv6/exthdrs.c

[ ... ]

> @@ -368,6 +369,23 @@ static void seg6_update_csum(struct sk_buff *skb)
>  			   (__be32 *)addr);
>  }
> =20
> +#define IPV6_RTHDR_RECURSION_LIMIT (XMIT_RECURSION_LIMIT + 1)
> +
> +static void ipv6_rthdr_dst_input(struct sk_buff *skb, struct net *net,
> +				 struct inet6_dev *idev)
> +{
> +	if (unlikely(current->ipv6_rthdr_recursion + dev_recursion_level() >=3D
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
> +
>  static int ipv6_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
>  {
>  	struct inet6_skb_parm *opt =3D IP6CB(skb);

[Severity: High]
Can an SRH or RPL packet still exceed the intended recursion bound and
overflow the kernel stack when its final segment is forwarded?

ipv6_rthdr_dst_input() increments only current->ipv6_rthdr_recursion and
leaves dev_recursion_level() at 0, while egress guards such as
lwtunnel_output(), lwtunnel_xmit(), __dev_queue_xmit(), ip6tunnel_xmit(),
and __bpf_tx_skb() check only dev_xmit_recursion() or dev_recursion_level().

If a packet has 9 segments (or 5 under CONFIG_KASAN) where the first 8 (or
4) resolve to a non-loopback ip6_input() route (such as an anycast or VRF
local route) and the last resolves to a forwarding route, dst_input()
synchronously enters ip6_forward() -> ip6_forward_finish() -> dst_output()
with all 9 (or 5) routing-header frames still live on the stack.

Because dev_recursion_level() is still 0, the egress path grants a full
second budget of up to XMIT_RECURSION_LIMIT + 1 additional levels (up to
18 total, or 10 under CONFIG_KASAN), which can overflow the kernel stack.

Including ipv6_rthdr_recursion in dev_xmit_recursion() (and checking it
in ip6tunnel_xmit() and iptunnel_xmit()) would enforce the combined
ceiling across egress paths without changing dev_recursion_level() for
socket output checks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-ipv6-rthdr=
-bound-v5-1-aeec68f8d318@certik.com?part=3D1
