Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797794644;
	b=HJCjenpdH1HMTUKipuWOF/K2RUb2ESsyKWLM38cgEF5OxEgSo16GJOTUoauBBM5hbGSa
	 ldeXFT2dR+N6mEsUcqWfAwdemCgEt2QCwB27RFsgqQLR5PzvBhL/dv+xdl0cinJn7+1RN
	 paU2GVtgQz03ZXAsoWzbgy61rWRfYm8PD6PKKDt4MX1afYWOlZCdgtGX+xPq51cu0Kz50
	 r9Oti+rGa8jwt4gJkGN+BF+cjgTywfF1Z7vBwVJeM+B98ch6FzHlJlZDseWn9J6fgU1gC
	 54dtdOhGUQCAZ3rPYiI1WnbZo4piSz6GoEBlk9+jHX/Ak2LYnp0NMTHo1Uulw2VF9mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797794644;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=WQ70QDEQ6OPY2kRMOlP0cr9NVIvOX/Mzljg+sFj1B5I=;
	b=C2BzkBuUUB+Ioxl9dMynODDdn8rpcuHXTynF0dSyyZ6ScTp7227VZgWoi51oQmwl5899
	 Koj08vyHtr2RPk9m79zEsxLHRB3/jolhhaatpGFkx7ZXYZCx32ZL7Ph9dD7m7d9N2hOPS
	 7g/MpBcDbfLNg/1smFPwj7iAltLjNAMhKXSJYV+pkMz0zxiDDdis3yH7p5mSwm+NKOsnO
	 EWIBmMTHJ+xgJu8lkCAAIN+6Gc9A/qG8cnYNB5ufpGHEy9Dy+SzXrxHE+X9vwYCqniFKK
	 lZ8IGSyIO+vsC5qC6Rih3A/SYPxmrwZMcG4TMIWqhMAorziY4TMhCWu4RPCManBatkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fTuZt7JD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1BC0606A684;
	Sun, 20 Dec 2026 19:24:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fTuZt7JD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CF581F000DA;
	Sun, 20 Dec 2026 19:24:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797794644;
	bh=WQ70QDEQ6OPY2kRMOlP0cr9NVIvOX/Mzljg+sFj1B5I=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=fTuZt7JD3kPQ0JQJr6prtEinvcUiXjxyjiuj+24HlIQMfIwyAydz+LlMYOR1jf6tM
	 2brn5C4rriSEbYI0rf6DDnRkFzzxAE4cf2VyvEQvPRjRd8xplJcaXTOP4v7+4E9Zc5
	 Z3EgqZKZYMTZgPJfyXp8e55v5L1yGGZL4TF/jm6XaM2vkRPZQpaFymi0O9sQe9LVa9
	 JQNOv6J834OTZTREtTtR1vO8uNvbog6w/Tl1JT/08oFxOPgMIh0Q650p1SCNEKYsRI
	 T+MqdMnkx8Gi/YcAfO3rkaXh3z+ny6jl7kbXstux9YCSMkHNun+8SMX+/UK8gcr5cw
	 Fl0pWHAzBLegg==
Subject: Re: [PATCH net-next v5 8/8] net: xilinx: tsn: deliver endpoint RX
 frames to DSA user ports
From: netdev-bot+sashiko@kernel.org
To: srinivas.neeli@amd.com
Cc: nagadheeraj.rottela@amd.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, richardcochran@gmail.com, michal.simek@amd.com,
 bigeasy@linutronix.de, clrkwllms@kernel.org, rostedt@goodmis.org,
 edumazet@kernel.org, netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rt-devel@lists.linux.dev, git@amd.com, neelisrinivas18@gmail.com
Date: Sun, 20 Dec 2026 19:24:02 +0000
Message-ID: <179779464280.3147.12087416002672654408@kernel.org>
In-Reply-To: <20261216-patches_v2_external-v5-8-94be9c41fec7@amd.com>
References: <20261216-patches_v2_external-v5-8-94be9c41fec7@amd.com>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The RX metadata path added to ep_dma_rx_cb()
  (drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c:317-320) cannot run…

--

net: xilinx: tsn: deliver endpoint RX frames to DSA user ports

This commit allocates a METADATA_HW_PORT_MUX dst for each TSN MAC port at
probe time. In ep_dma_rx_cb() it attaches that dst to each RX frame, using
the TUSER port_id, but only when netdev_uses_dsa() is true. The goal is for
DSA to deliver frames from MAC1/MAC2 to the matching swpN user netdev.

> net: xilinx: tsn: deliver endpoint RX frames to DSA user ports
>
> The endpoint MAC is the DSA conduit for the three-port TSN switch. DSA
> selects an RX frame's user port from the port metadata on the skb, so a
> frame from either MAC needs that metadata to reach its swpN netdev.
>
> Allocate a METADATA_HW_PORT_MUX entry per MAC port at probe and attach it
> to each RX frame by its TUSER port_id (1 for MAC1, 2 for MAC2), guarded by
> netdev_uses_dsa() so it runs only while a switch is bound as the conduit.

Is "runs only while a switch is bound as the conduit" accurate? Binding a
switch is not enough to make netdev_uses_dsa() true. The switch's tagger
must also have a non-NULL .rcv:

include/net/dsa.h:netdev_uses_dsa() {
    return dev->dsa_ptr && dev->dsa_ptr->rcv;
}

Also, no swpN netdev can exist in this tree for this conduit (see the
comment below). Should the commit message say what this depends on?

> diff --git a/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c b/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c
> index 65d52fce1ff21..ce326460d8669 100644
> --- a/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c
> +++ b/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c

[ ... ]

> @@ -305,6 +314,10 @@ static void ep_dma_rx_cb(void *data, const struct dmaengine_result *result)
>  	}
>
>  	skb_put(skb, rx_len);
> +	if (netdev_uses_dsa(ndev)) {
> +		dst_hold(&ep->port_md[port_id]->dst);
> +		skb_dst_set(skb, &ep->port_md[port_id]->dst);
> +	}

[Severity: Low]
Can this branch ever run in this tree? For netdev_uses_dsa(ndev) to return
true, a DSA switch has to register with this netdev as its conduit.

Nothing in the tree seems to do that:

  - the "xlnx,tsn-switch" compatible appears only in
    Documentation/devicetree/bindings/net/xlnx,tsn-endpoint-ethernet-mac.yaml
  - drivers/net/ethernet/xilinx/tsn/ matches only "xlnx,tsn-ep-mac" and
    "xlnx,tsn-endpoint-ethernet-mac-3.0"
  - nothing calls dsa_register_switch() for this conduit
  - net/dsa/ has no Xilinx TSN tagger

So port_md[] is allocated in xlnx_tsn_ep_probe() and freed in
xlnx_tsn_ep_remove(), but it is never attached to an skb. Is a switch driver
and tagger meant to come in this series? If not, is this dead code with no
in-tree user?

The design also depends on a tagger requirement that isn't documented.
When the METADATA_HW_PORT_MUX dst is present, dsa_switch_rcv() never calls
the tagger's .rcv:

net/dsa/tag.c:dsa_switch_rcv() {
    ...
	if (md_dst && md_dst->type == METADATA_HW_PORT_MUX) {
		unsigned int port = md_dst->u.port_info.port_id;
		...
		skb->dev = dsa_conduit_find_user(dev, 0, port);
		...
	} else {
		nskb = cpu_dp->rcv(skb, dev);
	}
    ...
}

Even so, netdev_uses_dsa() still needs .rcv to be non-NULL before the
metadata is attached. This hardware reports the ingress port out of band in
the TUSER sideband and has no in-band tag. The existing tagger for tagless
switches only provides .xmit:

net/dsa/tag_none.c:
static const struct dsa_device_ops none_ops = {
	.name	= NONE_NAME,
	.proto	= DSA_TAG_PROTO_NONE,
	.xmit	= dsa_user_notag_xmit,
};

With that tagger, netdev_uses_dsa() would stay false and frames would stay
on the conduit. tag_none.c does warn against use by new switches. Still,
should the driver or the binding state that the future switch driver needs
a tagger with a non-NULL .rcv?

A smaller point: dsa_switch_rcv() looks up the user port with
dsa_conduit_find_user(dev, 0, port), which hard-codes switch index 0. The
binding references dsa.yaml, which allows a non-zero index via dsa,member.
Should the binding note that the switch must use index 0?

>  	skb->dev = ndev;
>  	skb->protocol = eth_type_trans(skb, ndev);
>  	skb_checksum_none_assert(skb);

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216-patches_v2_external-v5-0-94be9c41fec7%40amd.com
