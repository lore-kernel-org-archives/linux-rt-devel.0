Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530686;
	b=4s7WcaLQrJ7y+OtpKBjCxJNSw7p2XzECetj79zGsVAWh+7Ru/+SFrXCrvOGJER8S+c8t
	 kJFQEAe4mrJwltKUOg9PAQv44LLnPOj41w02e40dXfeOQMnULL/bDntjPTFoUyd9zGa52
	 S0kSqHojXrbG4/kN7IBtHc524+TN88TwGsqX0a6U6B48up7/d6bKct+FrDYrzIBgKiaD1
	 EM4frFoiis6iL7vv7In3qYtM8Osci2vUurQ3jXzlQANdJJD96EdOXBga49TNJYQiRrUmc
	 yC2VY6bXEa7DJpx0ipneEAUw5leJwuvo5XbgXyEhYOdJ/urUpi16LD03wu9DUdYcp9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530686;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jpT+ZuFAHCJ/KoOw6tChgRqTMBo3ufh9KosRh/hkXk4=;
	b=pAZOvp9whPiHJKYDCsI6Nit+DDF+3c29pnPmkgUJmTteqixRJS51mA3kPYn827fe2HSE
	 8a9UWUaX80XKsOne5pKJZA9486lJl+Ut0DL3vB3IMIa6c9PFPv6dG6oiuMDa7WaaE0A3Z
	 kAtsk2wgrucJvgEUpRTdabuxkUr8zMdyZPOSt8YMrH9EHE9ypRLed7esVjE3f9U5R7v2T
	 xQmwpp+xhZaAFs2Zp0tFmJ/UHqdqOP/Nsg4kH3MdZmS8BriTIofT6OwTX1gzVXuEbojDz
	 Hl5N9l1bsR+YVEH/l4w3e4/jRH5/OgaTF6AIMa3wEGLDopDhIw32pUzvt4mmPZy5uXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SRYl4U3E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E27BD606A33F;
	Thu, 17 Dec 2026 18:04:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SRYl4U3E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5FE361F000DD;
	Thu, 17 Dec 2026 18:04:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797530685;
	bh=jpT+ZuFAHCJ/KoOw6tChgRqTMBo3ufh9KosRh/hkXk4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SRYl4U3EontUKWAFD51rieLQdAADZOSbsu3exNAbMJdanhbuTWpRp6qlKd/dFmA2D
	 bHAj7EtvXua7zzXwQodHgQMxjgcFCmNsiRSq7tPrE53a7+O6fQEeNu1HNdKcDdTp7c
	 Ycxn0Q1S04eDAqCRPbwgCV0qt4zemN4THnThWYl0ic1DIRnkE8cAHVRXECR8AxbSwG
	 fa2x/jFn4VLZoSAWts702PpRaoX4p5arP9WjGOFPtak/kRc/X7zUndE9q9Dgp4hVnD
	 QMhA5iFMKu3AosB887yqJzrYOCkZmkTy66iF9CMAPfeOhv1ohAdgFByMb52wuoHPnr
	 djF5FvVeRXUHw==
Message-ID: <sashiko-outbox-275856@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v5 1/8] dt-bindings: net: add Xilinx TSN
 Endpoint Ethernet MAC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Srinivas Neeli" <srinivas.neeli@amd.com>
Cc: devicetree@vger.kernel.org, linux-rt-devel@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261216-patches_v2_external-v5-1-94be9c41fec7@amd.com>
References: <20261216-patches_v2_external-v5-0-94be9c41fec7@amd.com>
 <20261216-patches_v2_external-v5-1-94be9c41fec7@amd.com>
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
Date: Thu, 17 Dec 2026 18:04:44 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Low] dt-bindings: net: dmas/dma-names minItems 2 contradicts
  xlnx,num-priorities
- [Low] dt-bindings: net: dma-names lacks uniqueItems allowing duplicate
  channels
- [Low] dt-bindings: net: requiring phy-handle on external ports rejects
  fixed-link
- [Low] dt-bindings: net: non-canonical property order and example style
- [Low] dt-bindings: net: inconsistent RGMII phy-mode enum and required
  gtx90 clock
--

commit e6be639ab0aba32f69ab6bef8bfa3d6e4f5b9978
Author: Srinivas Neeli <srinivas.neeli@amd.com>

dt-bindings: net: add Xilinx TSN Endpoint Ethernet MAC

This commit adds the Device Tree binding schema for the Xilinx TSN
Endpoint Ethernet MAC IP, describing the top-level wrapper, the endpoint
MAC sub-node, and the three-port DSA switch sub-node, and registers it
in MAINTAINERS.

> diff --git a/Documentation/devicetree/bindings/net/xlnx,tsn-endpoint-ethe=
rnet-mac.yaml b/Documentation/devicetree/bindings/net/xlnx,tsn-endpoint-eth=
ernet-mac.yaml
> new file mode 100644
> index 0000000000000..a2f6ee5c351b2
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/xlnx,tsn-endpoint-ethernet-ma=
c.yaml

[ ... ]

> +      dmas:
> +        minItems: 2
> +        maxItems: 16

[Severity: Low]
Should minItems on dmas and dma-names be at least 3 rather than 2?

xlnx,num-priorities has a minimum of 2, tx-queues-config requires queue0
and queue1 to each map to a distinct TX channel in dma-names, and
dma-names also requires at least one RX channel.  With minItems: 2 (and
the dma-names description saying at least one TX and one RX channel are
required), a 2-entry list passes dt_binding_check even though it cannot
satisfy tx-queues-config and is rejected at probe time.  Raising
minItems to 3 (and N + 1 per xlnx,num-priorities branch in allOf) and
updating the dma-names description would keep the schema consistent.

> +      dma-names:
> +        minItems: 2
> +        maxItems: 16
> +        items:
> +          pattern: "^(tx|rx)_chan[0-7]$"
> +        allOf:
> +          - contains:
> +              pattern: "^tx_chan[0-7]$"
> +          - contains:
> +              pattern: "^rx_chan[0-7]$"

[Severity: Low]
As reported by Rob Herring on v3 [1], should dma-names enforce
uniqueItems: true?

Core dtschema dma.yaml does not enforce uniqueness on dma-names (for
example, renesas,drif.yaml repeats "rx"), so without uniqueItems: true
dt_binding_check accepts duplicate channel names such as fifteen
"tx_chan0" entries plus one "rx_chan0", violating the 8-channel-per-
direction cap.  Since string-array.yaml rejects uniqueItems: true
directly under properties:, it can be applied via a $defs + $ref
definition as in commit 01fc2215940c ("dt-bindings: phy-common-props:
ensure protocol-names are unique") or inside an allOf subschema.

[ ... ]

> +          ethernet-port@1:

[ ... ]

> +              phy-mode:
> +                enum:
> +                  - gmii
> +                  - rgmii
> +                  - rgmii-id

[Severity: Low]
Why do ethernet-port@1 and ethernet-port@2 allow rgmii and rgmii-id but
omit rgmii-rxid and rgmii-txid?

Per Documentation/devicetree/bindings/net/ethernet-controller.yaml, if
the MAC does not add a hardcoded RGMII delay, all four RGMII modes
should be allowed so boards with asymmetric PCB delays can validate.
Conversely, if gtx90 (described as a 90-degree phase shifted clock for
RGMII) introduces a non-disableable TX delay in the MAC, then rgmii is
invalid and the supported RGMII modes would be rgmii-txid and rgmii-id.

Also, clocks and clock-names unconditionally require gtx90 even when
both external ports use gmii, forcing GMII-only designs to provide a
dummy clock.

[ ... ]

> +            required:
> +              - reg
> +              - phy-mode
> +              - phy-handle
> +              - interrupts
> +              - interrupt-names

[Severity: Low]
Does unconditionally requiring phy-handle on ethernet-port@1 and
ethernet-port@2 reject valid fixed-link topologies?

GMII/RGMII switch ports are often wired back-to-back without an external
PHY (MAC-to-MAC or to another switch/FPGA block) using fixed-link.
Using oneOf requiring phy-handle or fixed-link, or deferring link
selection to dsa-port.yaml, would allow those designs to validate.

[ ... ]

> +examples:
> +  - |
> +    tsn@80040000 {
> +        compatible =3D "xlnx,tsn-endpoint-ethernet-mac-3.0";
> +        clocks =3D <&misc_clk_2>, <&misc_clk_2>, <&misc_clk_1>, <&misc_c=
lk_1>,
> +                 <&misc_clk_3>, <&misc_clk_0>;
> +        clock-names =3D "gtx", "gtx90", "host_rxfifo", "host_txfifo",
> +                      "ref", "s_axi";
> +        xlnx,num-priorities =3D <8>;
> +        #address-cells =3D <1>;
> +        #size-cells =3D <1>;
> +        ranges =3D <0x0 0x80040000 0x40000>;

[ ... ]

> +            dma-names =3D "tx_chan0", "tx_chan1", "tx_chan2", "tx_chan3",
> +                        "tx_chan4", "tx_chan5", "tx_chan6", "tx_chan7",
> +                        "rx_chan0", "rx_chan1", "rx_chan2", "rx_chan3",
> +                        "rx_chan4", "rx_chan5", "rx_chan6", "rx_chan7";
> +            tx-queues-config {
> +                queue0 { xlnx,dma-channel-num =3D <0x7>; };
> +                queue1 { xlnx,dma-channel-num =3D <0x6>; };

[Severity: Low]
The top-level properties:, required:, and tsn@80040000 example node each
use a different non-canonical property order, placing ranges after
clocks/clock-names or #size-cells and placing xlnx,num-priorities ahead
of standard properties like #address-cells and ranges.  In the example,
tx-queues-config also lacks a preceding blank line and queue0..queue7
put the closing brace on the same line as the property, causing
scripts/dtc/dt-check-style --mode=3Dstrict to fail.

[1] https://lore.kernel.org/r/20261021031657.GA3867774-robh@kernel.org

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-patches_v2=
_external-v5-0-94be9c41fec7@amd.com?part=3D1
