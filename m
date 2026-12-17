Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521673;
	b=2AbCzxIvQyZ1PplrgQdQjInXLWb+8gLTc47Xkl54DT3Zfwf1O3M4rVSdFMRGvnkpEg0f
	 Aj2b2O+WbnmLMZytp39o9wfj50AuJLFZIGavVHbQ5rPn436y/60/GjqIwKJ81ZyfMtqjA
	 WDmKiCL7/PEUC6IBzQ70tXV/+Z3G21pqAlhXEEBH7/tixoitGghUjI1cQO4aCU2ksGcWA
	 UzsPxJ5a2NfnNEPtFAWTfKPAp2tlFEqDqljpRDgd0wrh7shH593CGWW/FMUr5iQRqEAU5
	 cD2yOL29lk7tZWOkqNTdIHcDCLGJ4eGrRvXUGCWySVp49p07Fa+Ce/O8eKPEDjMu3Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521673;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=PLfJSNPh5qKoYD6MNuw3ViE8oD8ocY/pY+jNXCAwKxU=;
	b=drGFoWd+TjMrCJ84qL9OHWJQX1Cs6VBJZG34ulU7HezkdekRRXnPW10pOyk3NLpXYUgH
	 NaI7hgDOoMl3GfUPZ8OJ6UIn3cMR2soPnamBXY9dSe2bS68UldP2mUq2TO+gQhXy6BdCO
	 zD1oSnWAwJoFZ/6WRvJDUCSn4nNeJJEiOVKUPYM2G2PMW00iuyvffAjCwFYmt7PX80mWJ
	 gLhvwb3/Wr7gp1uLfawyQH2yqJLNdDOroNvQeDLNfGb1yOvavoceMfQsWk9cw0AVOR4BN
	 NaOoea5tTl9aVSxRoVGa/8SYWGNW01yB7/K5F0HuTI4N6R3jCApNd/s4PoessNGknmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Cn3Qm/kI";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D236606A32F;
	Thu, 17 Dec 2026 15:34:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cn3Qm/kI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A1171F000DA;
	Thu, 17 Dec 2026 15:34:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797521672;
	bh=PLfJSNPh5qKoYD6MNuw3ViE8oD8ocY/pY+jNXCAwKxU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Cn3Qm/kIsvrtSqypgztkvUXs8SbB26FSDGRXadBWNvjv4Qq9N9kd2LFLMcT7n/xmM
	 jtstwh1zzP/lrjsk25yCU3O/ncBRctsQ7fJSRKTiiADJoKRWfJ1Jtf80G9VXFmNtEH
	 fQOmMDUcV4a6PfSLbEhE/DW2A860UBsXjRldjxk2QWKp0vajmCOweEPwtnPbr0hvHT
	 yUSX3BDETIqBe6NedmGU37K7ntYy5/2pYTH9n6KsXxoU7WralNS6CKXHOMaNAST0Gs
	 15ni//967OXcFg6j2GVNfZK/XESbBF+r5zqwS3DlpPNHr/Cqn7ObkXlbxxtV7Uz6TO
	 tbcAlsZ9hQZCw==
Date: Thu, 17 Dec 2026 09:34:30 -0600
From: Rob Herring <robh@kernel.org>
To: Srinivas Neeli <srinivas.neeli@amd.com>
Cc: Nagadheeraj Rottela <nagadheeraj.rottela@amd.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Richard Cochran <richardcochran@gmail.com>,
	Michal Simek <michal.simek@amd.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Eric Dumazet <edumazet@kernel.org>, netdev@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rt-devel@lists.linux.dev, git@amd.com,
	neelisrinivas18@gmail.com
Subject: Re: [PATCH net-next v5 1/8] dt-bindings: net: add Xilinx TSN
 Endpoint Ethernet MAC
Message-ID: <20261217153430.GA177601-robh@kernel.org>
References: <20261216-patches_v2_external-v5-0-94be9c41fec7@amd.com>
 <20261216-patches_v2_external-v5-1-94be9c41fec7@amd.com>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216-patches_v2_external-v5-1-94be9c41fec7@amd.com>

On Wed, Dec 16, 2026 at 11:30:58PM +0530, Srinivas Neeli wrote:
> Add a binding for the Xilinx TSN Endpoint Ethernet MAC IP. The
> top-level node describes the IP wrapper, which owns the six shared
> IP clocks and the xlnx,num-priorities parameter, and has two
> children:
> 
>   - xlnx,tsn-ep-mac: the endpoint MAC, owning the host-side DMA
>     channels (dmas / dma-names / tx-queues-config).
> 
>   - xlnx,tsn-switch: the three-port Ethernet switch covering the
>     switch fabric and the two per-MAC register windows. The MDIO
>     controller and PTP block of each MAC sit at fixed offsets inside
>     that MAC's window. Each external ethernet-port node holds its
>     MAC's interrupts and an mdio child for its MDIO bus, and references
>     its PHY through phy-handle. The PTP timer interrupt is shared by
>     the switch and stays on the switch node.
> 
> Co-developed-by: Nagadheeraj Rottela <nagadheeraj.rottela@amd.com>
> Signed-off-by: Nagadheeraj Rottela <nagadheeraj.rottela@amd.com>
> Signed-off-by: Srinivas Neeli <srinivas.neeli@amd.com>
> 
> ---
> Changes in v5:
> - Move the MDIO bus and the PTP RX, PTP TX and MAC interrupts of each
>   MAC into the matching ethernet-port node. Keep the PTP timer interrupt
>   on the switch node. The MAC register windows stay on the switch node,
>   as reg in a DSA port node is the port number.

I don't understand why the MAC is split up like this. I assume there was 
some reason, but no link to v4 here.

> - Reference dsa-port.yaml from each ethernet-port node so the added port
>   properties are validated.
> 
> Changes in v4:
> - Bound the queueN children from above as well as below. Each
>   xlnx,num-priorities branch now narrows patternProperties to
>   "^queue[0-N-1]$" and sets additionalProperties: false, so a device tree
>   that describes more queues than the IP has priorities is rejected at
>   dt_binding_check and the offending nodes are named. The driver keeps its
>   own check, since a device tree is not required to have been validated.
> - Clarify that each priority queue must use a distinct TX channel listed
>   in dma-names. The driver rejects two queues mapped to the same channel.
> - Add the optional xlnx,max-learning-entries switch property for the
>   per-port MAX_LEARNING_ENTRIES IP parameter (256 to 1920, default 1920).
> 
> Changes in v3:
> - Rename ports to ethernet-ports and port@0..2 to ethernet-port@0..2, the
>   preferred names for a new binding.
> - Require reg on the CPU ethernet-port@0. dsa_switch_parse_ports_of() reads reg
>   from every port before classifying it, so a DT that omits reg on the CPU port
>   passes dt_binding_check but fails switch registration.
> - Pin reg to the unit address on the external ports. Replace the shared
>   ^port@[1-2]$ subschema with literal ethernet-port@1 (reg const 1) and
>   ethernet-port@2 (reg const 2), so the node name and reg value can no longer
>   disagree and each MAC/MDIO binds to the intended port.
> - Require queue0 in tx-queues-config. An empty node, or one without queue0,
>   is now rejected at dt_binding_check. The logical queue index is dense from
>   0, so queue0 is always present. The driver validates the full queue set.
> - Add contains rules to dma-names so a TX-only or RX-only list no longer
>   validates. At least one tx_chan and one rx_chan are required.
> - Tie the queueN children to xlnx,num-priorities. tx-queues-config now
>   requires queue0 and queue1, which hold for every allowed value, and for
>   each value 3 to 8 the schema requires queue0 through queueN-1. A device
>   tree with fewer queues than the IP has priorities is rejected at
>   dt_binding_check.
> 
> Changes in v2:
> - Describe only the Bridged Endpoint configuration. The IP has so far been
>   simulated only as a bridged endpoint, so the binding and driver describe
>   that configuration alone. Support for an Endpoint-only design will be added
>   once that IP variant is simulated.
> - Rename ep-mac@ to ethernet@ and mdio-mac1/mdio-mac2 to mdio-1/mdio-2, and
>   anchor the node names (^ethernet@[0-9a-f]+$, ^switch@[0-9a-f]+$), per
>   ethernet-controller.yaml and mdio.yaml.
> - Cap TX at 8 and RX at 8 channels. The IP exposes 8 priorities, so it
>   drives at most 8 TX and 8 RX MCDMA channels. dma-names lists both
>   directions, so its combined maxItems is 16 (8 TX + 8 RX). V1 allowed up
>   to 16 per direction, which the hardware cannot use.
> - Set additionalProperties: false on tx-queues-config and its queue nodes.
> - Drop reg from the wrapper node. It has no registers of its own, ranges
>   already describes the child windows.
> - Add minItems: 7 to the switch interrupts to match interrupt-names.
> - Use a ^(ethernet-)?ports$ container with additionalProperties: false and its
>   own #address-cells/#size-cells, and require either ports or ethernet-ports.
> - Require ethernet on the CPU port@0.
> - Add reg (enum [1, 2]) on the external port@[1-2] ports and require reg,
>   phy-mode and phy-handle. MAC1 and MAC2 use gmii/rgmii/rgmii-id.
> - Require port@0, port@1 and port@2. The IP is a fixed three-port bridged
>   design (port@0 CPU, port@1 MAC1, port@2 MAC2), so a device tree missing
>   any of them cannot describe working hardware.
> - Add #address-cells and #size-cells (both const 1) on the wrapper node,
>   which the child ethernet@/switch@ windows need now that reg is dropped,
>   and set unevaluatedProperties: false on the endpoint node.
> ---
>  .../net/xlnx,tsn-endpoint-ethernet-mac.yaml        | 557 +++++++++++++++++++++
>  MAINTAINERS                                        |   7 +
>  2 files changed, 564 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/net/xlnx,tsn-endpoint-ethernet-mac.yaml b/Documentation/devicetree/bindings/net/xlnx,tsn-endpoint-ethernet-mac.yaml
> new file mode 100644
> index 000000000000..a2f6ee5c351b
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/xlnx,tsn-endpoint-ethernet-mac.yaml
> @@ -0,0 +1,557 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/net/xlnx,tsn-endpoint-ethernet-mac.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Xilinx TSN Endpoint Ethernet MAC
> +
> +description:
> +  TSN Endpoint Ethernet MAC IP implements IEEE 802.1 Time-Sensitive
> +  Networking (TSN) standards and provides low-latency network connectivity
> +  in the Bridged Endpoint configuration. The IP integrates a three-port
> +  switch, with two ports connected to the external network and one port
> +  connected to an internal endpoint. It also supports GMII/RGMII interfaces
> +  for connection to an external PHY, enabling full-duplex operation at
> +  100 Mb/s and 1 Gb/s speeds.
> +
> +maintainers:
> +  - Srinivas Neeli <srinivas.neeli@amd.com>
> +  - Nagadheeraj Rottela <nagadheeraj.rottela@amd.com>
> +
> +properties:
> +  compatible:
> +    const: xlnx,tsn-endpoint-ethernet-mac-3.0
> +
> +  clocks:
> +    items:
> +      - description: GTX clock for transmitter logic and RTC
> +      - description: GTX 90-degree phase shifted clock for RGMII
> +      - description: Host RX FIFO clock
> +      - description: Host TX FIFO clock
> +      - description: Reference clock for IDELAY control
> +      - description: AXI-Lite register interface clock
> +
> +  clock-names:
> +    items:
> +      - const: gtx
> +      - const: gtx90
> +      - const: host_rxfifo
> +      - const: host_txfifo
> +      - const: ref
> +      - const: s_axi
> +
> +  ranges: true
> +
> +  '#address-cells':
> +    const: 1
> +
> +  '#size-cells':
> +    const: 1
> +
> +  xlnx,num-priorities:
> +    $ref: /schemas/types.yaml#/definitions/uint32
> +    minimum: 2
> +    maximum: 8
> +    description:
> +      Number of traffic classes (priorities) configured in the IP.
> +      This is an IP configuration parameter that determines the number of
> +      priority queues available for QoS scheduling. Traffic classes map to
> +      IEEE 802.1Q priority levels (0-7).
> +
> +patternProperties:
> +  "^ethernet@[0-9a-f]+$":
> +    type: object
> +    $ref: /schemas/net/ethernet-controller.yaml#
> +    unevaluatedProperties: false
> +    description:
> +      Endpoint MAC sub-node. Provides the host-side data path through the
> +      DMA channels described by its dmas / dma-names.
> +    properties:
> +      compatible:
> +        const: xlnx,tsn-ep-mac
> +
> +      reg:
> +        maxItems: 1
> +
> +      dmas:
> +        minItems: 2
> +        maxItems: 16
> +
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
> +        description: |
> +          Names matching the entries in 'dmas', one per DMA channel and in
> +          the same order. TX channel names use "tx_chan<N>" and RX channel
> +          names use "rx_chan<N>", where N is 0..7. At least one TX and one RX
> +          channel are required. Example: "tx_chan0", "tx_chan1", ...,
> +          "rx_chan0", "rx_chan1", ....
> +
> +      tx-queues-config:
> +        type: object
> +        additionalProperties: false
> +        description:
> +          TX queue configuration node that maps IP priority queues to
> +          DMA TX channels. The TSN IP supports multiple priority queues for
> +          QoS scheduling. Each priority queue must be described exactly
> +          once and map to a distinct TX channel listed in dma-names. Two
> +          queues must not use the same TX channel. The mapping need not
> +          follow the channel numbering. For example, queue0 with
> +          xlnx,dma-channel-num set to 5 means priority queue 0 uses tx_chan5
> +          for data transfer.
> +
> +        patternProperties:
> +          "^queue[0-7]$":
> +            type: object
> +            additionalProperties: false
> +
> +            description:
> +              Each subnode represents a priority queue. The
> +              xlnx,dma-channel-num property specifies which DMA TX channel
> +              (tx_chan0 to tx_chan7) is connected to this queue for
> +              transmitting packets.
> +            properties:
> +              xlnx,dma-channel-num:
> +                $ref: /schemas/types.yaml#/definitions/uint32
> +                description:
> +                  DMA channel that transmits this priority queue, given as
> +                  the N of the tx_chanN entry in dma-names.
> +                minimum: 0
> +                maximum: 7
> +
> +            required:
> +              - xlnx,dma-channel-num
> +
> +        required:
> +          - queue0
> +          - queue1
> +
> +    required:
> +      - compatible
> +      - reg
> +      - dmas
> +      - dma-names
> +      - tx-queues-config
> +
> +  "^switch@[0-9a-f]+$":
> +    type: object
> +    $ref: /schemas/net/dsa/dsa.yaml#
> +    unevaluatedProperties: false
> +    description:
> +      Three-port Ethernet switch sub-node. Contains the switch fabric
> +      register window and the two per-MAC register windows. Each per-MAC
> +      window houses an MDIO controller and a PTP register block at fixed
> +      offsets.
> +
> +    properties:
> +      compatible:
> +        const: xlnx,tsn-switch
> +
> +      reg:
> +        items:
> +          - description: Switch fabric register window
> +          - description: MAC1 register window (includes MDIO and PTP)
> +          - description: MAC2 register window (includes MDIO and PTP)
> +
> +      reg-names:
> +        items:
> +          - const: switch
> +          - const: mac1
> +          - const: mac2
> +
> +      interrupts:
> +        maxItems: 1
> +
> +      interrupt-names:
> +        items:
> +          - const: ptp_timer
> +
> +      xlnx,max-learning-entries:
> +        $ref: /schemas/types.yaml#/definitions/uint32
> +        minimum: 256
> +        maximum: 1920
> +        default: 1920
> +        description:
> +          Maximum number of addresses the hardware address learning engine
> +          can learn on each network port (MAC1 and MAC2). This is the
> +          MAX_LEARNING_ENTRIES IP configuration parameter, and no register
> +          reports it. The endpoint port does not take part in hardware
> +          address learning.
> +
> +      ethernet-ports:
> +        type: object
> +        additionalProperties: false
> +
> +        properties:
> +          '#address-cells':
> +            const: 1
> +
> +          '#size-cells':
> +            const: 0
> +
> +          ethernet-port@0:
> +            type: object
> +            $ref: /schemas/net/dsa/dsa-port.yaml#
> +            unevaluatedProperties: false
> +            description:
> +              CPU port. Wired internally to the endpoint MAC sibling.
> +
> +            properties:
> +              reg:
> +                const: 0
> +
> +              phy-mode:
> +                const: internal
> +
> +            required:
> +              - reg
> +              - ethernet
> +
> +          ethernet-port@1:

port 1 and 2 look like the same schema other than reg. Please combine 
them.

Rob
