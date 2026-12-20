Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797794635;
	b=F01qnuQsBmK7TfauEgopvS7OzUtpvS85V7PwI1xUkGIdUvoS2iaGiEOg7u1BU/DZ1Jw3
	 Q6hTf3YnM6Vi8tnS7bxyowbxfQb3IN0+MoWY40TTFARRqzzKzSV39jvW1IAWKtsAOVPH+
	 ViMSAz0RBmViqh1uBTYq3t9TP3NEk1PIw4J3uxUI3ErQtNuI5yVw5oEEUZLi7JTxXUNoG
	 jX+oMxiurH00MiiGAcAjDA8BrsVH3e1yoO9BFW+5v4bx46V/QlJTeATQZ+XciBa3K3D/5
	 ZYfsCaJj4q8qTyF/Vv1LWhc5ThQBDPyFflRFAyBwgpVVLIymURM8jdEaD6auhAKesOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797794635;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=9U66UGKsBToPYwA1srMGYmLg4c2VTIiX03h8Q/x3r08=;
	b=Fc9BQi96D9CJfZe+TMUM23QDPaM4hBc/tt2EY8iu29Zuj9T3qaHizjgYv+KZbhGgq6qU
	 GEEAgItNW0EkAlCzg+OGFc4dVDPE060vKKFMNG9OROCHx18sUX7ygsgJa7yBdBJQMD0rN
	 W15pPy1GbU9pHfZk3B2GteT33QJ+jHmdEzgN6/6NGq4Ju+K/lw4Z3hwQe+8eMjjObUMoj
	 Rw8Oem6h7N2+33ZcS3eTLMAp/tsT+wbvE6YJQ8GnR09+0rTS5sApo1PZRJh1Bu/QXeqhQ
	 lzzoJS8amL9apOgJaGgckr0sxchFmkrWx+wngw5AvAHnbW2UUumkNytTg8HkwGZuGgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SIlqal4S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 951B1606A31A;
	Sun, 20 Dec 2026 19:23:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SIlqal4S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BC181F000D9;
	Sun, 20 Dec 2026 19:23:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797794635;
	bh=9U66UGKsBToPYwA1srMGYmLg4c2VTIiX03h8Q/x3r08=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=SIlqal4SDbqojs0jjk91+w3vz11Qgng+M8eY/mnB0sc2OI4HgGmuJSJaoknmFAToE
	 qSUmXQu8LfxZZnf0OkvjA4n8mrzIjElG6jk89HKioAzyBfK4CFh7OpHCelcY32t6IG
	 QarKnY01bBBO8J1uPRPdorW7vz7rZAoDVq1ai77iiD0nwVVzIQryXh9fm6t0BIreRv
	 Bz6dwC2YtKZY2TaBokNAFCkJSFGs++2RvvPE359oPMca/8yJlyWNWH1y/ZEGTu6YOO
	 minQ/gkfj5xhAG9lyaZidm++7MClu2c5drvxQ0fscWdezPkTA7pxxG0vwJrtwy2g5u
	 oXjSQZFnPNGKg==
Subject: Re: [PATCH net-next v5 1/8] dt-bindings: net: add Xilinx TSN Endpoint
 Ethernet MAC
From: netdev-bot+sashiko@kernel.org
To: srinivas.neeli@amd.com
Cc: nagadheeraj.rottela@amd.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, richardcochran@gmail.com, michal.simek@amd.com,
 bigeasy@linutronix.de, clrkwllms@kernel.org, rostedt@goodmis.org,
 edumazet@kernel.org, netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rt-devel@lists.linux.dev, git@amd.com, neelisrinivas18@gmail.com
Date: Sun, 20 Dec 2026 19:23:53 +0000
Message-ID: <179779463355.3147.13242971708959167371@kernel.org>
In-Reply-To: <20261216-patches_v2_external-v5-1-94be9c41fec7@amd.com>
References: <20261216-patches_v2_external-v5-1-94be9c41fec7@amd.com>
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

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The binding Documentation/devicetree/bindings/net/xlnx,tsn-
  endpoint-ethernet-mac.yaml does not tie the number of TX DMA channels…
- [Low] dt-bindings: net: inconsistent RGMII phy-mode enum and required
  gtx90 clock

--

dt-bindings: net: add Xilinx TSN Endpoint Ethernet MAC

This adds a binding for the Xilinx TSN Endpoint Ethernet MAC IP. A wrapper
node holds the shared clocks and xlnx,num-priorities. It has two children:
an endpoint MAC node that owns the host DMA channels and tx-queues-config,
and a three-port DSA switch node with per-port MDIO and interrupts.

> diff --git a/Documentation/devicetree/bindings/net/xlnx,tsn-endpoint-ethernet-mac.yaml b/Documentation/devicetree/bindings/net/xlnx,tsn-endpoint-ethernet-mac.yaml
> new file mode 100644
> index 0000000000000..a2f6ee5c351b2
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/xlnx,tsn-endpoint-ethernet-mac.yaml

[ ... ]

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

[Severity: Medium]
Should the number of tx_chanN entries be tied to xlnx,num-priorities here?

The allOf ladder further down requires tx-queues-config to hold exactly
queue0..queueN-1 for each xlnx,num-priorities value. None of those
then-branches puts any limit on dmas or dma-names, though. The only rule
here is the contains clause, which asks for one tx_chan, and the
description says "At least one TX and one RX channel are required".

The driver added later in this series is stricter. In
drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c, xlnx_tsn_ep_probe() has:

    if (num_tx_dma_channels != num_prio)
        return dev_err_probe(dev, -EINVAL,
                     "TX channel count %u must equal num-priorities %u\n",

ep_parse_tx_queue_config() also rejects a queue whose xlnx,dma-channel-num
has no matching tx_chanN. It rejects two queues that share a channel too.

For example, take this node:

    xlnx,num-priorities = <8>;
    ...
    dma-names = "tx_chan0", "rx_chan0";
    tx-queues-config {
        queue0 { xlnx,dma-channel-num = <0>; };
        ...
        queue7 { xlnx,dma-channel-num = <0>; };
    };

It passes dt_binding_check, but the driver always rejects it.

The v4 changelog says the queue count is bounded in the schema so that
these device trees fail dt_binding_check. The TX channel count has the same
strict driver requirement but no schema bound.

Could each xlnx,num-priorities branch also limit the number of tx_chan
entries in dma-names? One option is minContains/maxContains on the tx_chan
pattern, if dtschema supports it. Could the description also say that
exactly xlnx,num-priorities TX channels are required?

[ ... ]

> +allOf:
> +  - if:
> +      properties:
> +        xlnx,num-priorities:
> +          const: 2
> +    then:
> +      patternProperties:
> +        "^ethernet@[0-9a-f]+$":
> +          properties:
> +            tx-queues-config:
> +              patternProperties:
> +                "^queue[0-1]$": {}
> +              additionalProperties: false

[ ... ]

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
> +            type: object
> +            $ref: /schemas/net/dsa/dsa-port.yaml#
> +            unevaluatedProperties: false
> +            description:
> +              External Ethernet port wired to MAC1.
> +
> +            properties:
> +              reg:
> +                const: 1
> +
> +              phy-mode:
> +                enum:
> +                  - gmii
> +                  - rgmii
> +                  - rgmii-id
> +
> +              interrupts:
> +                items:
> +                  - description: MAC1 PTP RX timestamp interrupt
> +                  - description: MAC1 PTP TX timestamp interrupt
> +                  - description: MAC1 interrupt
> +
> +              interrupt-names:
> +                items:
> +                  - const: ptp_rx
> +                  - const: ptp_tx
> +                  - const: mac
> +
> +              mdio:
> +                $ref: /schemas/net/mdio.yaml#
> +                description:
> +                  MDIO bus controller of MAC1.
> +                unevaluatedProperties: false
> +
> +            required:
> +              - reg
> +              - phy-mode
> +              - phy-handle
> +              - interrupts
> +              - interrupt-names
> +
> +          ethernet-port@2:
> +            type: object
> +            $ref: /schemas/net/dsa/dsa-port.yaml#
> +            unevaluatedProperties: false
> +            description:
> +              External Ethernet port wired to MAC2.
> +
> +            properties:
> +              reg:
> +                const: 2
> +
> +              phy-mode:
> +                enum:
> +                  - gmii
> +                  - rgmii
> +                  - rgmii-id
> +
> +              interrupts:
> +                items:
> +                  - description: MAC2 PTP RX timestamp interrupt
> +                  - description: MAC2 PTP TX timestamp interrupt
> +                  - description: MAC2 interrupt
> +
> +              interrupt-names:
> +                items:
> +                  - const: ptp_rx
> +                  - const: ptp_tx
> +                  - const: mac
> +
> +              mdio:
> +                $ref: /schemas/net/mdio.yaml#
> +                description:
> +                  MDIO bus controller of MAC2.
> +                unevaluatedProperties: false
> +
> +            required:
> +              - reg
> +              - phy-mode
> +              - phy-handle
> +              - interrupts
> +              - interrupt-names
> +
> +        required:
> +          - ethernet-port@0
> +          - ethernet-port@1
> +          - ethernet-port@2
> +
> +    required:
> +      - compatible
> +      - reg
> +      - reg-names
> +      - interrupts
> +      - interrupt-names
> +      - ethernet-ports
> +
> +additionalProperties: false
> +
> +required:
> +  - compatible
> +  - clocks
> +  - clock-names
> +  - xlnx,num-priorities
> +  - ranges
> +  - '#address-cells'
> +  - '#size-cells'
> +
> +allOf:
> +  - if:
> +      properties:
> +        xlnx,num-priorities:
> +          const: 2
> +    then:
> +      patternProperties:
> +        "^ethernet@[0-9a-f]+$":
> +          properties:
> +            tx-queues-config:
> +              patternProperties:
> +                "^queue[0-1]$": {}
> +              additionalProperties: false
> +
> +  - if:
> +      properties:
> +        xlnx,num-priorities:
> +          const: 3
> +    then:
> +      patternProperties:
> +        "^ethernet@[0-9a-f]+$":
> +          properties:
> +            tx-queues-config:
> +              required:
> +                - queue0
> +                - queue1
> +                - queue2
> +              patternProperties:
> +                "^queue[0-2]$": {}
> +              additionalProperties: false
> +
> +  - if:
> +      properties:
> +        xlnx,num-priorities:
> +          const: 4
> +    then:
> +      patternProperties:
> +        "^ethernet@[0-9a-f]+$":
> +          properties:
> +            tx-queues-config:
> +              required:
> +                - queue0
> +                - queue1
> +                - queue2
> +                - queue3
> +              patternProperties:
> +                "^queue[0-3]$": {}
> +              additionalProperties: false
> +
> +  - if:
> +      properties:
> +        xlnx,num-priorities:
> +          const: 5
> +    then:
> +      patternProperties:
> +        "^ethernet@[0-9a-f]+$":
> +          properties:
> +            tx-queues-config:
> +              required:
> +                - queue0
> +                - queue1
> +                - queue2
> +                - queue3
> +                - queue4
> +              patternProperties:
> +                "^queue[0-4]$": {}
> +              additionalProperties: false
> +
> +  - if:
> +      properties:
> +        xlnx,num-priorities:
> +          const: 6
> +    then:
> +      patternProperties:
> +        "^ethernet@[0-9a-f]+$":
> +          properties:
> +            tx-queues-config:
> +              required:
> +                - queue0
> +                - queue1
> +                - queue2
> +                - queue3
> +                - queue4
> +                - queue5
> +              patternProperties:
> +                "^queue[0-5]$": {}
> +              additionalProperties: false
> +
> +  - if:
> +      properties:
> +        xlnx,num-priorities:
> +          const: 7
> +    then:
> +      patternProperties:
> +        "^ethernet@[0-9a-f]+$":
> +          properties:
> +            tx-queues-config:
> +              required:
> +                - queue0
> +                - queue1
> +                - queue2
> +                - queue3
> +                - queue4
> +                - queue5
> +                - queue6
> +              patternProperties:
> +                "^queue[0-6]$": {}
> +              additionalProperties: false
> +
> +  - if:
> +      properties:
> +        xlnx,num-priorities:
> +          const: 8
> +    then:
> +      patternProperties:
> +        "^ethernet@[0-9a-f]+$":
> +          properties:
> +            tx-queues-config:
> +              required:
> +                - queue0
> +                - queue1
> +                - queue2
> +                - queue3
> +                - queue4
> +                - queue5
> +                - queue6
> +                - queue7
> +              patternProperties:
> +                "^queue[0-7]$": {}
> +              additionalProperties: false
> +
> +examples:
> +  - |
> +    tsn@80040000 {
> +        compatible = "xlnx,tsn-endpoint-ethernet-mac-3.0";
> +        clocks = <&misc_clk_2>, <&misc_clk_2>, <&misc_clk_1>, <&misc_clk_1>,
> +                 <&misc_clk_3>, <&misc_clk_0>;
> +        clock-names = "gtx", "gtx90", "host_rxfifo", "host_txfifo",
> +                      "ref", "s_axi";
> +        xlnx,num-priorities = <8>;
> +        #address-cells = <1>;
> +        #size-cells = <1>;
> +        ranges = <0x0 0x80040000 0x40000>;
> +
> +        ep_mac: ethernet@16000 {
> +            compatible = "xlnx,tsn-ep-mac";
> +            reg = <0x16000 0xa000>;
> +            dmas = <&axi_mcdma_0 0>, <&axi_mcdma_0 1>, <&axi_mcdma_0 2>,
> +                   <&axi_mcdma_0 3>, <&axi_mcdma_0 4>, <&axi_mcdma_0 5>,
> +                   <&axi_mcdma_0 6>, <&axi_mcdma_0 7>, <&axi_mcdma_0 16>,
> +                   <&axi_mcdma_0 17>, <&axi_mcdma_0 18>, <&axi_mcdma_0 19>,
> +                   <&axi_mcdma_0 20>, <&axi_mcdma_0 21>, <&axi_mcdma_0 22>,
> +                   <&axi_mcdma_0 23>;
> +            dma-names = "tx_chan0", "tx_chan1", "tx_chan2", "tx_chan3",
> +                        "tx_chan4", "tx_chan5", "tx_chan6", "tx_chan7",
> +                        "rx_chan0", "rx_chan1", "rx_chan2", "rx_chan3",
> +                        "rx_chan4", "rx_chan5", "rx_chan6", "rx_chan7";
> +            tx-queues-config {
> +                queue0 { xlnx,dma-channel-num = <0x7>; };
> +                queue1 { xlnx,dma-channel-num = <0x6>; };
> +                queue2 { xlnx,dma-channel-num = <0x5>; };
> +                queue3 { xlnx,dma-channel-num = <0x4>; };
> +                queue4 { xlnx,dma-channel-num = <0x3>; };
> +                queue5 { xlnx,dma-channel-num = <0x2>; };
> +                queue6 { xlnx,dma-channel-num = <0x1>; };
> +                queue7 { xlnx,dma-channel-num = <0x0>; };
> +            };
> +        };
> +
> +        switch@38000 {
> +            compatible = "xlnx,tsn-switch";
> +            reg = <0x38000 0x8000>,
> +                  <0x00000 0x14000>,
> +                  <0x20000 0x14000>;
> +            reg-names = "switch", "mac1", "mac2";
> +
> +            interrupt-parent = <&intc>;
> +            interrupts = <6 2>;
> +            interrupt-names = "ptp_timer";
> +            xlnx,max-learning-entries = <1920>;
> +
> +            ethernet-ports {
> +                #address-cells = <1>;
> +                #size-cells = <0>;
> +
> +                ethernet-port@0 {
> +                    reg = <0>;
> +                    ethernet = <&ep_mac>;
> +                    phy-mode = "internal";
> +
> +                    fixed-link {
> +                        speed = <1000>;
> +                        full-duplex;
> +                    };
> +                };
> +
> +                ethernet-port@1 {
> +                    reg = <1>;
> +                    phy-handle = <&phy0>;
> +                    phy-mode = "rgmii-id";
> +                    interrupts = <0 2>, <2 2>, <4 2>;
> +                    interrupt-names = "ptp_rx", "ptp_tx", "mac";
> +
> +                    mdio {
> +                        #address-cells = <1>;
> +                        #size-cells = <0>;
> +
> +                        phy0: ethernet-phy@0 {
> +                            reg = <0>;
> +                        };
> +                    };
> +                };
> +
> +                ethernet-port@2 {
> +                    reg = <2>;
> +                    phy-handle = <&phy1>;
> +                    phy-mode = "rgmii-id";
> +                    interrupts = <1 2>, <3 2>, <5 2>;
> +                    interrupt-names = "ptp_rx", "ptp_tx", "mac";
> +
> +                    mdio {
> +                        #address-cells = <1>;
> +                        #size-cells = <0>;
> +
> +                        phy1: ethernet-phy@1 {
> +                            reg = <1>;
> +                        };
> +                    };
> +                };
> +            };
> +        };
> +    };

[Severity: Low]
Does this list of RGMII modes match how phy-mode is defined in
ethernet-controller.yaml?

Both ethernet-port@1 and ethernet-port@2 accept gmii, rgmii and
rgmii-id, but they reject rgmii-rxid and rgmii-txid. phy-mode describes
the delays that the PCB adds:

  - rgmii means the board adds both 2ns delays.
  - rgmii-id means the board adds neither.
  - rgmii-rxid and rgmii-txid cover the two asymmetric cases.

Suppose the MAC adds no delay of its own. Then phylink passes phy-mode
through to the PHY, and all four RGMII modes are valid. A board with
only one delay in its traces would fail dt_binding_check, even though
the hardware can drive it.

Now suppose the MAC always shifts the TX clock using gtx90. The clocks
description calls gtx90 the "GTX 90-degree phase shifted clock for
RGMII". In that case the guidance in ethernet-controller.yaml says
rgmii cannot work, because the board and the MAC would both add a TX
delay. The usable modes would then be rgmii-id and rgmii-txid, not
rgmii and rgmii-id. The driver would also need to drop the TX delay
from the mode it hands to the PHY.

Which of these does the IP do? Can the MAC side delay be disabled? The
enum on both ports should follow from that answer.

A related point: clocks and clock-names require all six entries,
including gtx90, even when both external ports use gmii. Does a
GMII-only build of the IP still have a gtx90 input? If it does not,
should gtx90 be optional, so that GMII boards do not need a dummy clock
just to pass validation?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216-patches_v2_external-v5-0-94be9c41fec7%40amd.com
