Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530691;
	b=29vBWSmh4jN8KJckPILoku2dpUwtXoLYSiI/iEESCVNexgt5onvD346+ICnMCyw8Rubq
	 dWuAQeqUrwabNm/40VNgt/Ei6ZHx7c7xB/mwIr/MstYXQcBn9YcBGODVjqwnF3YYlUByV
	 rAJmodo2tos5UVcnULHVSVd3/Kt1yWa3XDDseGeeRsTvfYBBCglnWxOSWxSYCmYkHd1eZ
	 nWW9lVYZLvwYkQI+jwUJBFT32v6LtQHM/kB+FqQoXy2ecnrxr15XN4aIBCkuQ4u/QwZof
	 GO34PTpRZ82rOCctpi/3/ErxNrPGjzo9EvZ+QijxHTk7Jkh5qPb2+r0VPNeytZCpKBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530691;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lZtM7JCroQANaY7GJo4daEtfoI/WgfHPyamYlrxWs00=;
	b=SB4OD0g16Vwmn0ks0tDGRPDBDamAc5TqkUsG8xdsmIcw2BrRaJaUK0fLXJm7XAgIb7X6
	 zSLiq++VFVtTMTCX95lBYkhj9aQjxC0YpwTLwRlU/sfaBU20eruPZMX3V4q5fATR9qIqU
	 TYr1sGOyeK3HcLfJlqBxuITOtOu9Y0N/gKB5F2KuNsPlVrvc9Y4lnfm3E2GdSYvxz3Hoj
	 UtV5EsT+vutk3ZDKABnh0gXFV0CbjKQf8fm2x+eHbzMJLZjReH1FPYrsroACRg4M0KP6d
	 boAMiUQlkKu4MDUsCxIcXMAAHuJez72dgnWebc60i0Yk3iGTRDj0SLCR9OZG8Qxv1Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="UvPD7/IT";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3794606A680;
	Thu, 17 Dec 2026 18:04:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UvPD7/IT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A39871F000E7;
	Thu, 17 Dec 2026 18:04:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797530691;
	bh=lZtM7JCroQANaY7GJo4daEtfoI/WgfHPyamYlrxWs00=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UvPD7/ITdUAYICkcRSjCFFq8xBwWD5ZV30kJXMtxjqgM/4BpP6UgkzpESrxmE20Ei
	 xN7B8xM7u0Dy9/px8SKNaLF3/NtryNBIjtcdPVa2fM1oi0UpleTG4ygROTwhT+/vAz
	 B72/1Ikm3QaZ2qd1eItxG59Bg61k3b8+ZdWloLJBA8ab1a677vdMlb70eqkfimeNJh
	 L/DTVPepmfy2BbMZf4ca2cJOutdxr6dv82oQUQBSc+YeDLMef2/b9fi9PJFcLPkAq8
	 25JmrlCTwkZXF1R6B5EgRo6fSZvJdKbOG3VOXh76NJrjsk5ddBDcku4xS6gBhxbzj2
	 VksuPtvOa6wFw==
Message-ID: <sashiko-outbox-275863@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v5 8/8] net: xilinx: tsn: deliver endpoint RX
 frames to DSA user ports
Reply-To: sashiko-reviews@lists.linux.dev
To: "Srinivas Neeli" <srinivas.neeli@amd.com>
Cc: devicetree@vger.kernel.org, linux-rt-devel@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261216-patches_v2_external-v5-8-94be9c41fec7@amd.com>
References: <20261216-patches_v2_external-v5-0-94be9c41fec7@amd.com>
 <20261216-patches_v2_external-v5-8-94be9c41fec7@amd.com>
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
Date: Thu, 17 Dec 2026 18:04:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] net: xilinx: tsn: TOCTOU on netdev_uses_dsa() in ep_dma_rx_cb()
--

commit 7d0ca0b18579b251d51f03a1abddc9035a80a643
Author: Nagadheeraj Rottela <nagadheeraj.rottela@amd.com>

net: xilinx: tsn: deliver endpoint RX frames to DSA user ports

This commit allocates per-port METADATA_HW_PORT_MUX entries at probe time
and attaches them to RX skbs in ep_dma_rx_cb() when the endpoint netdev is
used as a DSA conduit.

> diff --git a/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c b/drivers/ne=
t/ethernet/xilinx/tsn/xilinx_tsn_ep.c
> index 65d52fce1ff21..ce326460d8669 100644
> --- a/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c
> +++ b/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c

[ ... ]

> @@ -305,6 +314,10 @@ static void ep_dma_rx_cb(void *data, const struct dm=
aengine_result *result)
>  	}
> =20
>  	skb_put(skb, rx_len);
> +	if (netdev_uses_dsa(ndev)) {
> +		dst_hold(&ep->port_md[port_id]->dst);
> +		skb_dst_set(skb, &ep->port_md[port_id]->dst);
> +	}
>  	skb->dev =3D ndev;
>  	skb->protocol =3D eth_type_trans(skb, ndev);
>  	skb_checksum_none_assert(skb);

[Severity: Low]
Can netdev_uses_dsa(ndev) here disagree with the second check inside
eth_type_trans(skb, ndev)?

CPU0 (softirq)                    CPU1 (rtnl)
ep_dma_rx_cb()
  netdev_uses_dsa(ndev) -> false
                                  dsa_tree_setup_conduit()
                                    dsa_conduit_setup()
                                      dev->dsa_ptr =3D cpu_dp;
  eth_type_trans(skb, ndev)
    netdev_uses_dsa(dev) -> true
    return htons(ETH_P_XDSA);     <-- ETH_P_XDSA without port_md

ep_dma_rx_cb() runs in softirq context without RTNL, while
dsa_conduit_setup() and dsa_conduit_teardown() update dev->dsa_ptr on an
IFF_UP conduit under rtnl_lock().

In the interleaving above, the skb reaches dsa_switch_rcv() with ETH_P_XDSA
and no metadata_dst, so it falls back to cpu_dp->rcv() on an untagged
frame.  On concurrent teardown, a non-DSA frame can instead enter the
regular stack with port_md attached.

Calling eth_type_trans(skb, ndev) first and attaching ep->port_md[port_id]
only when skb->protocol =3D=3D htons(ETH_P_XDSA) avoids the double check.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-patches_v2=
_external-v5-0-94be9c41fec7@amd.com?part=3D8
