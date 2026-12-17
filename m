Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797478293;
	b=40GcKWdv7RmyYfD1wdgyPXIy3IfFPs9u2HgnfxAjQ23FwW2jlhKs0EBxDsQRC+BMwocq
	 T3aO6f+VDXMyR9oUMmDFdI8HK0OYl+25PwoM46ZFrIwSq3pP+NqZoNr4h4+ibDU9IH3J9
	 tCrhpj8rC1w1oYC5uwRKb8GQUYmze0AO3Nxh+IzK1GFE2KdrSvaUqMqt7Xf5Vrpti55eF
	 RBjW33CECqedKUrqk72qgOprm9LJR9usjzDX2Cm5qlzMZj1uuQx1R86Dn+G/JuGkt+psT
	 w3/AKPsVXbSblDfzoHDs0352jQ8vaGWKnuKSB2TiLbeQh+FV6WAthK91LFKam2N+4JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797478293;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=NJTMIqNucDwJ6gv7aO7e9FwkYoScbUrWBctgL7n8xH0=;
	b=Q3Um/JPuluu1yAoOKqR9T96Ib5yFMtonkv4/vbjFQGFDwzoNG32xReX3CnaHi3Fbgu1q
	 qrFQzBK4C5VmwBpQng27FciW3vw8YmlAVpxlp4JMKitIy1m+CrCK6GCXB/vajR+A4T+/9
	 BWcQMMsmRv+iHCH5jtxLxKcEIj6ZM5EyBVdCRtyevHM87gyIc2B7eRf+BosOBK/YWphuL
	 wafXt4/XRJUSbid7xxjVW/bOdOWpJbOpoe1509OnGJTJ5wewXALlmztK/wYosQNI4kPv8
	 N1IGoUuRUmo6YRKzXOcSLf0XSQsYNa/EYlcP8uM2z1cFt7ZHEJiGYr3KEIcld7M5lrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KA15gZU3;
	arc=none smtp.remote-ip=209.85.160.199
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CCC3606A320
	for <linux-rt-devel@lists.linux.dev>; Thu, 17 Dec 2026 03:31:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CCC3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KA15gZU3
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55f25154c37so6475041cf.1
        for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 19:31:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797478292; x=1798083092; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NJTMIqNucDwJ6gv7aO7e9FwkYoScbUrWBctgL7n8xH0=;
        b=KA15gZU3Va42apyYIGM4rrqX6nBhKIDz6pEtcpeyUCilEIwaMaXy8TDmcjrtcDGf7j
         silL0gqzuHMnSbfvxyaDp2GZCGoMzDT/73Mj+MhLeOeTtFpx7USLyfapKAS+AwwAp7uE
         DAr6GjJ/UsAiLN4Yy+sGZgGG7AAGw5XMDTfukLuNRN/19vjnk+dHdBsJ+xLTZGUpDP6b
         dgMkhJV/1hW4X59OAxsOValtzkWeTHn1Jjfax0lSfcXRBYmCB476t3j4aKqJrm4VT3Gr
         GGZSbmswhKGJU0yDdeUIWElXf27qfJHpseswDr8iMjDtTaeI35Rb9wbfP7gD6GVAzzn9
         bsqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797478292; x=1798083092;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NJTMIqNucDwJ6gv7aO7e9FwkYoScbUrWBctgL7n8xH0=;
        b=OwQfARKhFr8cA1i0T85srpy4ge16/UXpnWpC1rH+wJHIjsLSeRjj6ikhSiizrn1Gcu
         NNV6BsQaEJrHDh0Imjqj66PCfDxbep2xn/9+Dsg8aGnKk0UZgrDY1yjvrUt0kafPq2BA
         3FJhTf6VWCaMJzetXGe6KqqyKVKhlcX1y5xTd2EW8a84UtJiYYJSDUUWMVwBhCBP113Q
         O0IMG14A27f7GzahbAxTXZYVDPaMY4SMbK0emC1ChVzXnNccqbcDj8spsv2T+JS06z1N
         cqpyZdFf2Ta8NEItgtFDx/2Z2VA7/6RI/5VFjACrIH/6HKqID7e1BZfHBztrWqa6ODwv
         97qg==
X-Forwarded-Encrypted: i=1; AL+hErGg7lC3C6GgSEUliBJshW8fjXbOIT19c+U8OJtXz1d3WmAjOhiQsrvxX1vbQPJ5yjm0oLnCxd5kJPAldIl//Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uHg2VN0vOWczpjtklWjiHER72T+Bfj2JqcZu36/HWfdzob0xVms
	8nnjQUSpWgfOmhu/2dYG2vx5flRt+qg1gsh+4tcBsqcp2t7MFB9gE4vO9MHasKlf4pcPQeLL4rg
	98QVQ/E4Azw==
X-Received: from qtf17-n2.prod.google.com ([2002:a05:622a:6811:20b0:560:4f05:d7ce])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:1a95:b0:55d:3721:8732
 with SMTP id d75a77b69052e-56050afbd8amr5594581cf.35.1797478291553; Wed, 16
 Dec 2026 19:31:31 -0800 (PST)
Date: Wed, 16 Dec 2026 22:31:30 -0500
In-Reply-To: <20261216-patches_v2_external-v5-0-94be9c41fec7@amd.com>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261216-patches_v2_external-v5-0-94be9c41fec7@amd.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217033130.791194-1-willemb@google.com>
Subject: Re: [PATCH net-next v5 0/8] Add Xilinx TSN Endpoint Ethernet MAC driver
From: Willem de Bruijn <willemb@google.com>
To: Srinivas Neeli <srinivas.neeli@amd.com>
Cc: Nagadheeraj Rottela <nagadheeraj.rottela@amd.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Richard Cochran <richardcochran@gmail.com>, Michal Simek <michal.simek@amd.com>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Eric Dumazet <edumazet@kernel.org>, netdev@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev, 
	git@amd.com, neelisrinivas18@gmail.com
Content-Type: text/plain; charset="UTF-8"

On Wed, 16 Dec 2026 23:30:57 +0530, Srinivas Neeli wrote:
> Introduce a new network driver for the AMD LogiCORE 100M/1G TSN
> Subsystem IP, also known as the TSN Endpoint Ethernet MAC IP, which
> implements IEEE 802.1 Time-Sensitive Networking (TSN) features for
> deterministic and low-latency Ethernet communication in real-time and
> industrial automation use cases.
>
> The v1 posting sent all 20 patches (wrapper, endpoint and the DSA switch)
> as one series. Following the review feedback to split it, this series
> sends only the wrapper and endpoint side (patches 1-8). The DSA switch
> driver, tag protocol, MDIO, phylink, PTP and bridge offloads will follow
> as a separate series once this base lands.
>
> IP Core Overview:
> The AMD LogiCORE 100M/1G TSN Subsystem IP solution (named as TSN Endpoint
> Ethernet MAC IP in the IP catalog) implements IEEE 802.1 Time Sensitive
> Networking (TSN) Standards and provides a low latency Bridged Endpoint or
> Endpoint only solutions. The bridged endpoint solution consists of a 3-port
> switch that connects to an endpoint including Linux software drivers. For
> Bridged Endpoint (Switch Endpoint), two ports connects to the network and
> one port connects to an internal Endpoint. It supports the use of
> GMII/RGMII interfaces connecting to a physical-side interface (PHY) chip
> with full duplex 100 Mb/s and 1 Gb/s operations.
>
> Features:
> - IP Customizable to generate TSN Endpoint or Bridged Endpoint solution
> - Supports interface to network software stack
> - Designed to comply with the following IEEE standards
>     - 802.1AS  : Precision Time Protocol (PTP) synchronization
>     - 802.1Qav : Credit-Based Shaper for traffic shaping
>     - 802.1Qbv : Time-Aware Shaper for scheduled traffic
>     - 802.1Qbu : Frame Preemption for ultra-low latency
>     - 802.1CB  : Frame Replication and Elimination for redundancy
>     - 802.1Qcc : Stream Reservation Protocol (SRP)
> - IP is customizable to enable various TSN feature-sets
> - Supports 2 to 8 priority queues for scheduled, reserved (IEEE 802.1 Qav
>   Credit Based Shaper) and best effort traffic classes
> - Provides feature rich Ethernet Switch that caters to various network
>   needs
> 	* 3-port Switch (2-external, 1-internal)
> 	* Programmable cut-through and store-forward operations
> 	* 4-port Switch (2-external, 2-internal) extension through
>           'Endpoint Extension' and 'Endpoint Packet Switching' features
> - Solution validated on ZCU102 & ZC702 AMD Evaluation boards.
>
> Sample hardware architecture diagram for Bridge End Point like below:
>
>              +------------------+
>              |      MCDMA       |
>              +---------+--------+
>                     Q0---Q7
>                        |
>           +------------------------------------------------------------ +
>           |            |	 TSN sub system(Bridge End Point)	|
>           |            |                                                |
>           |     +------+----+  Port 0   +-----------------------+       |
>           |     |  EndPoint |<--------->|       TSN Switch      |       |
>           |     |    (EP)   |           +----+-------------+----+       |
>           |     +-----------+                |             |            |
>           |                                  |             |            |
>           |                              Port 1         Port 2          |
>           |                                  |             |            |
>           |                            +-----------+  +-----------+     |
>           |                            |  MAC-1    |  |  MAC-2    |     |
>           |                            |  (ETH1)   |  |  (ETH2)   |     |
>           |                            +-----+-----+  +-----+-----+     |
> 	  |			             |		    |           |
>           |				     |              |           |
>           +-------------------------------------------------------------+
>                                              |              |
>                                           RGMII           RGMII
>                                              |              |
>                                       +-----------+  +-----------+
>                                       |  PHY1     |  |  PHY2     |
>                                       | (Port 0)  |  | (Port 2)  |
>                                       +-----------+  +-----------+
>
> The endpoint is capable of Qbv scheduling and is connected to hardware
> that implements time-triggered per-stream scheduling as specified in
> IEEE 802.1Qcc-2018 Annex U.1.3.
>
> Software Driver Overview:
>
> This series adds the wrapper and endpoint side of the IP. The switch-facing
> part is exposed through the Distributed Switch Architecture (DSA) framework
> in a follow-up series, so that MAC1 and MAC2 show up to Linux as switch
> ports with the endpoint acting as the CPU/conduit port. The endpoint frames
> are already classified by source-port id and tagged with DSA port metadata
> here, so the switch series can consume them without further endpoint
> change.
>
> Since the endpoint must be exposed to users for Qbv and time-triggered
> per-stream schedule configuration, it requires a user-facing netdev,
> which also aligns well with the DSA model. In addition, the hardware
> lacks a destination-port selector and does not provide an independent
> per-port forwarding mask. As a result, standalone port isolation is
> achieved using a private VLAN that contains only the selected port and
> the endpoint. The DSA framework enables reuse of the tag_8021q helpers to
> manage these VLANs, insert the destination-port VLAN tag (which is
> stripped by the hardware before egress on the wire), and seamlessly
> handle transitions between standalone and bridged operation.
>
> Wrapper driver:
> - Binds the top-level IP node, acquires and enables the IP-block clocks.
> - Spawns the endpoint (and, later, switch) blocks as child platform
>   devices via devm_of_platform_populate() and carries no netdev or
>   register access of its own.
>
> Endpoint driver:
> - Implements the conduit net_device that Linux DMA traffic flows through
>   on its way to and from the switch fabric.
> - Manages multi-queue TX and RX descriptor rings using the dmaengine
>   framework for high-performance packet transfer.
> - Classifies each received frame by the source-port id carried in the RX
>   descriptor sideband metadata and attaches DSA port metadata so the DSA
>   core can demux it to the right user port netdev.
>
> Changes in v5:
> - binding: move the MDIO bus and the PTP RX, PTP TX and MAC interrupts of
>   each MAC into its ethernet-port node, keep the PTP timer interrupt on the
>   switch node, and reference dsa-port.yaml from the port nodes. The MAC
>   register windows stay on the switch node, as reg in a DSA port node is
>   the port number.
> - wrapper: use devm_clk_bulk_get_enable() for the IP clocks.
> - endpoint RX: issue each RX descriptor as it is submitted, so the MCDMA
>   IRQ coalescing threshold stays at 1 and received frames are not held
>   until a batch completes.
> - endpoint TX: drop new frames in ndo_start_xmit once closing is set, and
>   call netif_tx_disable() before terminating the TX channels in ndo_stop,
>   so a sender that bypasses the qdisc cannot submit to a channel while it
>   is being terminated. Stop all queues again after the terminate.
> - endpoint TX: take tx_lock with spin_lock_irqsave(), as netconsole calls
>   ndo_start_xmit with interrupts disabled.
> - Link to v4: https://patch.msgid.link/20261113-patches_v2_external-v4-0-56bb26f042a4@amd.com
>
> Changes in v4:
> - Rebase onto net-next, which now carries the AXI MCDMA dmaengine changes
>   merged for v7.4-rc1. Commit 5b585cc87781 ("dmaengine: xilinx_dma: Move
>   descriptors to done list based on completion bit") keeps RX buffers
>   owned by the engine until their descriptor completes, and
>   commit 5f677afc9567 ("dmaengine: xilinx_dma: Extend metadata handling
>   for AXI DMA and MCDMA") provides the RX sideband metadata the endpoint
>   reads. The series no longer has an external dependency.
> - binding: bound the queueN children from above as well as below, so a
>   device tree with more queues than xlnx,num-priorities is rejected, and
>   state that each priority queue must use a distinct TX channel. Add the
>   optional xlnx,max-learning-entries switch property.
> - Kconfig: drop the reference to the companion DSA driver, which is not
>   part of this series.
> - endpoint MAC: use alloc_etherdev() so the eth%d name is registered with
>   NET_NAME_ENUM.
> - endpoint DMA parse: use alloc_etherdev_mqs() for the multi-queue
>   netdev, and reject xlnx,num-priorities outside the 2..8 range the
>   binding allows.
> - endpoint MCDMA bring-up: describe @dma_address as a DMA address in the
>   kernel-doc.
> - endpoint RX: report the ring as armed when the refill submitted at least
>   one descriptor, so ndo_open no longer fails when a buffer completes
>   before the ring is tested.
> - endpoint TX: call skb_tx_timestamp() before dmaengine_submit(), add
>   .get_ts_info so ethtool reports software TX timestamps, and terminate
>   the TX channels before netif_tx_disable() in ndo_stop so a completion
>   cannot wake a queue while the channels are freed. Extend the @closing
>   kernel-doc to the TX completion.
> - Link to v3: https://patch.msgid.link/20261016-patches_v2_external-v3-0-e33d3960ca1e@amd.com
>
> Changes in v3:
> - cover letter: explain why the switch-facing part is implemented as DSA,
>   what the endpoint netdev provides beyond being the conduit, and how RX
>   demultiplexing and TX port selection map onto the hardware.
> - binding: rename ports to ethernet-ports and port@0..2 to
>   ethernet-port@0..2, the preferred names for a new binding. Require reg
>   on the CPU ethernet-port@0 and pin reg to the unit address on the
>   external ports (literal ethernet-port@1 reg=1 and ethernet-port@2 reg=2
>   instead of a shared enum). Require queue0 in tx-queues-config, and add
>   contains rules so dma-names must carry at least one tx_chan and one
>   rx_chan.
> - endpoint MAC: register the netdev with the standard eth%d name
>   (NET_NAME_UNKNOWN) instead of a custom "ep%d".
> - endpoint DMA parse: state the queueN to TX channel mapping in the commit
>   body rather than only in the changelog. Rename the counting helper to
>   ep_count_dma_channels() and the RX map to rx_dma_chan_map, keep the RX
>   map in a probe local, and document the TSN_DMA_CH_INVALID sentinel in
>   the tx_dma_chan_map kernel-doc.
> - endpoint MCDMA bring-up: acquire every TX and RX channel at probe and
>   hold them until remove, so ndo_open only builds the rings and no
>   deferral can reach userspace. Reset the controller through the first
>   held channel. Move the closing flag and the circ_buf.h and spinlock.h
>   includes to the RX patch that first uses them, and drop the unused io.h
>   include.
> - endpoint RX: check the dmaengine_submit() cookie before advancing
>   ring_head, and free the buffer if the submit fails. Use scoped_guard()
>   rather than guard() for the rx_lock, per the netdev cleanup.h guidance.
>   Introduce the closing flag here, alongside its first reader.
> - endpoint TX: free a DMA-error frame with dev_kfree_skb_any() and a
>   completed one with dev_consume_skb_any(). Add skb_tx_timestamp() at the
>   hardware handoff. Skip the queue wake while closing, using
>   __netif_txq_completed_wake() with the closing flag.
> - endpoint RX to DSA: reword the commit message to describe the metadata
>   this patch adds, and drop the claim that RX frames already reach the
>   swpN netdevs.
> - Link to v2: https://patch.msgid.link/20260909-patches_v2_external-v2-0-3a40babaff4c@amd.com
> - This series has a dependency on the MCDMA patches, which are currently
>   not present in net-next:
> https://lore.kernel.org/all/20260818174151.1608971-1-srinivas.neeli@amd.com
>
> Changes in v2:
> - Split the original 20-patch series. This v2 carries only the wrapper and
>   endpoint (patches 1-8). The DSA switch driver, tag protocol and offloads
>   will be posted as a separate follow-up series.
> - binding: describe only the Bridged Endpoint configuration, drop reg from
>   the wrapper node (it has none of its own, ranges covers the child
>   windows), rename ep-mac@ to ethernet@ and mdio-mac1/2 to mdio-1/2, cap
>   the DMA channels at 8 (dma-names maxItems 16, tx_chan/rx_chan [0-7],
>   dma-channel-num max 7), use a ports/ethernet-ports container and require
>   port@0, port@1 and port@2, add reg (enum [1, 2]) and require reg,
>   phy-mode and phy-handle on the external ports (gmii/rgmii/rgmii-id), and
>   add minItems on the switch interrupts.
> - Kconfig: depend on OF_ADDRESS instead of OF && HAS_IOMEM, point the help
>   text at the companion DSA driver rather than a symbol that does not exist
>   yet, and drop the mod_devicetable.h include (platform_device.h pulls it
>   in).
> - endpoint: name the netdev ep%d instead of a fixed "ep", drop the mapped
>   but unused register window, use dev_kfree_skb_any() on the drop path, and
>   drop the mod_devicetable.h include.
> - endpoint DMA: check xlnx,dma-channel-num against the channels dma-names
>   lists, require one queue per tx_chan and num-priorities equal to the TX
>   channel count, cap TX/RX at 8, error out on an unknown dma-names entry,
>   and drop the unreachable count guards.
> - endpoint MCDMA bring-up: request a channel at probe time so -EPROBE_DEFER
>   stays in the probe path and never reaches ndo_open, and request channels
>   by their real dma-names index instead of a dense 0..N-1 sequence.
> - endpoint RX: serialise the refill against teardown under a per-channel
>   lock, recover a drained ring with a refill timer instead of stalling,
>   fail ndo_open if a channel cannot arm any descriptor, take the ring size
>   from the channel, shut the refill timer down with timer_shutdown_sync()
>   at teardown, and return true from the refill helper when it arms a
>   descriptor.
> - endpoint TX: take the scatterlist count from skb_to_sgvec(), check
>   dmaengine_submit() before advancing the ring and charging BQL, publish
>   the ring head and tail with WRITE_ONCE(), move tx_lock into the
>   per-channel struct so independent TX queues do not share one lock, use
>   the spinlock_bh guard class in the completion callback, and use
>   dmaengine_prep_slave_sg().
> - endpoint RX to DSA: attach the port metadata only when the netdev is a
>   DSA conduit, take a counted dst reference (dst_hold() + skb_dst_set()) so
>   the dst survives the __netif_rx() backlog handoff without skb_dst_force()
>   in softirq, and release it with dst_release() at teardown.
>
> Previous versions:
> v1 (full 20-patch series, now split):
> https://lore.kernel.org/lkml/20260807104431.157230-1-nagadheeraj.rottela@amd.com/
>
> Test information:
> - Validated these changes on the net-next branch with the MCDMA metadata
>   patches cherry-picked from linux-next, along with the series listed below
>   https://lore.kernel.org/all/20260713072146.45269-1-srinivas.neeli@amd.com/
> - The endpoint RX path depends on AXI MCDMA metadata support in the
>   dmaengine driver. On plain net-next, xilinx_mcdma_prep_slave_sg() does
>   not attach metadata_ops and desc_metadata_modes stays 0 for
>   XDMA_TYPE_AXIMCDMA, so dmaengine_desc_get_metadata_ptr() returns
>   -ENOTSUPP and ep_dma_rx_cb() would drop every received frame. The series
>   therefore depends on the MCDMA metadata support that extends metadata_ops
>   to XDMA_TYPE_AXIMCDMA and returns the descriptor status word (index 0 is
>   status, index 1 is the sideband word carrying TID/TDEST/TUSER, index 2
>   onward is the app words). That dmaengine work is a prerequisite for RX to
>   function and the TSN patches touch no dmaengine code. It will be posted
>   to the dmaengine tree and this series carries a Depends-on note plus a
>   lore link once it is on-list.
> - Performed ping, iperf3 and multi-queue TX/RX tests on the ZynqMP ZCU102
>   platform, with the endpoint conduit up and both external MACs cabled to
>   peer NICs. Also ran teardown and probe-defer stress under KASAN and
>   lockdep with no use-after-free or locking splats.
>
> Signed-off-by: Srinivas Neeli <srinivas.neeli@amd.com>
> ---
> Nagadheeraj Rottela (1):
>       net: xilinx: tsn: deliver endpoint RX frames to DSA user ports
>
> Srinivas Neeli (7):
>       dt-bindings: net: add Xilinx TSN Endpoint Ethernet MAC
>       net: xilinx: tsn: add TSN endpoint wrapper driver
>       net: xilinx: tsn: add endpoint MAC driver skeleton
>       net: xilinx: tsn: parse endpoint DMA channel configuration
>       net: xilinx: tsn: bring up the endpoint MCDMA channels
>       net: xilinx: tsn: add the endpoint RX data path
>       net: xilinx: tsn: add the endpoint TX data path
>
>  .../net/xlnx,tsn-endpoint-ethernet-mac.yaml        |  557 ++++++++++
>  MAINTAINERS                                        |    8 +
>  drivers/net/ethernet/xilinx/Kconfig                |    1 +
>  drivers/net/ethernet/xilinx/Makefile               |    1 +
>  drivers/net/ethernet/xilinx/tsn/Kconfig            |   15 +
>  drivers/net/ethernet/xilinx/tsn/Makefile           |    2 +
>  drivers/net/ethernet/xilinx/tsn/xilinx_tsn.h       |   15 +
>  drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c    | 1100 ++++++++++++++++++++
>  drivers/net/ethernet/xilinx/tsn/xilinx_tsn_main.c  |   93 ++
>  9 files changed, 1792 insertions(+)
> ---
> base-commit: 6584acd42820478910a771efb28a355a707e9cb0
> change-id: 20260831-patches_v2_external-36421e557430
>
> Best regards,
> --
> Srinivas Neeli <srinivas.neeli@amd.com>

This series fails the NIPA source_inline check by adding the inline
keyword in .c source files. Netdev prefers leaving inlining decisions in
.c files to the compiler unless there is a specific, justified reason.
Please remove unnecessary inline keywords from .c files and resend as
v6.

  patch 5/8: https://netdev-ctrl.bots.linux.dev/logs/build/1245815/15098851/source_inline/summary

-- 
pw-bot: cr
