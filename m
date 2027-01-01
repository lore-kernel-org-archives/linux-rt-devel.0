Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798843714;
	b=seZ+Mlvm7ssjvSV/aJl1DiVJ2DG/sL31Qw05dlkE1HAD7QaMTbrJ0ZNjQ8wmp2dfYk6z
	 Dp53GmgrDjOtRm6rCiaxTmCn1xzczmm185uGnQ12vT6uhu/Zpw48tHofwKcLzJg8gx81Z
	 oputCqm9lRq7dvrdkCf5YO9O9PX/mf+H8v8CePJqgSHuLj6aNRDnSP5JaqAf0IeEUlr75
	 IOL+38qQzKUrhJHT8Z3bdf0a6s4gCcb8zonusdmiouw/9UWAyVYm0yYe+0GDZBjWHHt2n
	 kjE/w3duaZTUuAPYCD0othQH5f7KP0fHx1bTQ1FRo1F8trDXsb1E4JAjqei6Vujdubw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798843714;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sNaqmwnYLrlyVRbforkafhNXd563waG1S2t7Ek1E2Ss=;
	b=miPTG20PCUkjn5jWyr63aDy0o7fLVL7xrPp5QiUKbSbfXfbcEYHQQuQltR5OgPKhgqSY
	 vwVnDU+NiGEjQfzJAjMbZD2zo9hE9BbMmstPWitpnrGmrykekQyB1i9EDbnZIj5l1q9RQ
	 MlnyOYu9pjtPDuyT8UgGEa2rdcbEAOSV0uKMNK7ELgcRkKzD1MhwZuMKjPTzfB++T+mLg
	 eLohtjHNoiBY0GH1ARrWoc5JeSd1ZymdkJcfLuQOmnb13Usrg0nfqyN0AlW+4eJu7aYdf
	 D/Ll0KaebK9oHJQolzwBUQPwMOIuLfcSsboxj+cpuPg4GPR5lM91jtX+ggdmJ2r+c6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ci3dT/31";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38AD1606A31F;
	Fri,  1 Jan 2027 22:48:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ci3dT/31
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB9721F000C4;
	Fri,  1 Jan 2027 22:48:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798843713;
	bh=sNaqmwnYLrlyVRbforkafhNXd563waG1S2t7Ek1E2Ss=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ci3dT/31gBldEztLR9+JmuLxNgG7rAx/9aGtJiPtQa0sQpz6Odk1v4OXvZrkkKnf+
	 msLiSEcTBdLuarNpLsKDNM9BOgPyeL63PCRY0DRlRy8IdmPEyNyBhZPcUviPcCAktV
	 yucK43JQWH7ji+RD6NzurmdCOjDZ1dzTg7xyTMDIC5u2KBxSk8itrZgj6NgmzKfZpL
	 uJ4AJaflzytRGeYj9rYkVYYnEAy4cCOMEZCiVg5tfOQkQ4+xa6qmj8zgtb8MP/TY0d
	 jPKvOakTeYam8IDqyNecseiwc3RGv4H+KJUmGe7NjD/Cm7CXE/HIcdR88Rr33fYVpN
	 yoOwnfw1HtoXQ==
Message-ID: <sashiko-outbox-295071@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v3] net: apply the xmit recursion limit to devices
 with a qdisc
Reply-To: sashiko-reviews@lists.linux.dev
To: "Minjun Choi" <sbfmt06@gmail.com>
Cc: linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
In-Reply-To: <20261231224818.317-1-sbfmt06@gmail.com>
References: <20261231224818.317-1-sbfmt06@gmail.com>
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
Date: Fri, 01 Jan 2027 22:48:33 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net: pptp_xmit() lacks dev_xmit_nest accounting around
  ip_local_out()
--

commit 17f9e493cca06d6ca5ec3a1221eecaaca9e491b7
Author: Minjun Choi <sbfmt06@gmail.com>

net: apply the xmit recursion limit to devices with a qdisc

This commit adds a second per-CPU nesting counter for qdisc-backed lltx
drivers, redirects, IPsec, socket-based tunnels, and ingress bridges, and
enforces the combined recursion limit before qdisc enqueue as well.

> diff --git a/net/l2tp/l2tp_core.c b/net/l2tp/l2tp_core.c
> index aec84c8893b6b..a321c87a8af09 100644
> --- a/net/l2tp/l2tp_core.c
> +++ b/net/l2tp/l2tp_core.c
> @@ -1328,7 +1328,9 @@ static int l2tp_xmit_core(struct l2tp_session *sess=
ion, struct sk_buff *skb, uns
>  		break;
>  	}
> =20
> +	dev_xmit_nest_inc();
>  	ret =3D l2tp_xmit_queue(tunnel, skb, &inet->cork.fl);
> +	dev_xmit_nest_dec();
> =20
>  out_unlock:
>  	spin_unlock(&sk->sk_lock.slock);

[Severity: Medium]
Should pptp_xmit() in drivers/net/ppp/pptp.c also wrap ip_local_out() with
dev_xmit_nest_inc() and dev_xmit_nest_dec()?

The commit message lists PPTP among tunnels without a recursion limit and
assumes tunnels other than L2TP and OpenVPN over TCP already count their IP
output through iptunnel_xmit() or ip6tunnel_xmit().  However, pptp_xmit()
builds the GRE and IPv4 headers inline and calls ip_local_out() directly.

Because ppp_setup() sets dev->lltx =3D true with a default qdisc, each
ppp+PPTP hop only adds 2 half-levels in sch_direct_xmit() instead of 4,
allowing up to 9 nested PPTP IP outputs on a single kernel stack rather than
capping at 5 like L2TP and OpenVPN over TCP.

When PPP channels are bridged (ppp_channel_bridge_input() ->
ppp_bridge_xmit() -> pptp_xmit()), no ppp net_device or sch_direct_xmit()
runs at all, so pptp_xmit() adds nothing to softnet_data.xmit.nest.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231224818.317-=
1-sbfmt06@gmail.com?part=3D1
