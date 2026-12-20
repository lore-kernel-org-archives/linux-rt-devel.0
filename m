Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797794642;
	b=1VVq2o/9WPosEttsJVe5hdfBiMV95dTvXW9C8668/+fcD5Cx7llY2sBWmeqYMgCx40w0
	 56jYl55FJaotpDYRoNSIF3mQbNgg0uho4l8iz8ykr/7PvpxGoP5zY124iTC97tH6KVVzq
	 lS+8Hga/F8GhvZ8VYjIBuRYwxxArMhcMiFFNY1O8eFUhkXTTpAjO1hHigTrSxPvD7GHti
	 hbh3Fc37z5mxsMxR09ayymiWfwQROp2HnRrBUoAfx7Ig3cf84uYzzMoNyEHhGnZAUdKlX
	 H8lwDG3r4oxktlsizy61N1COhVKFw9fgoXQiJpJRXYuaXKwmJClleZbqgPBml4yyDmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797794642;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=xg4Gr07BYzFFn4xNJgiqhbEhR73G16yQ9sYyqRleQ1g=;
	b=UQo2+WWr3m5bgbM7+upTJWFaUNJ1aLZPphZeMc3+j9xocsY1kERyVFpLv6tppGobFcYe
	 aTDHjzkLI9peNX7VNwZ2Fh2OFaEnuOsYJXeJrnVsZ/hoDxQfN/jADNZ6teAXwm+NaJiCC
	 pYI5Dw1wRJhO1kLRZhCc2HKne7XmNbbZGX6W+ZWwp4EZeZrlQKJR0Zanm/lpgwVK0Pog9
	 H6YPcIk2rFuFDbz68AqD7CDuEnJzS5QoCNeXiw+1ARaXtqREqWmBhb8Nr3DyMwEX0zCL1
	 Vh5N8QmHdF79MsgOUT3WsrzJLvmta4oxcO0SpSvv8twdiUk5dHXBokrkrrVU05sTF3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ku+1+Vif;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDAE4606A682;
	Sun, 20 Dec 2026 19:24:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ku+1+Vif
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F96B1F000DC;
	Sun, 20 Dec 2026 19:24:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797794642;
	bh=xg4Gr07BYzFFn4xNJgiqhbEhR73G16yQ9sYyqRleQ1g=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Ku+1+VifpUszZuyud2hfH8/o3cCHYtBe80mUBaiiTo5fEEIDLD0d+GuBzXCG0eXWM
	 tJH/E4/epZxdg9lXs2jRgU5F5bePeladO9H5PneGIrb7PzrTbDf7EjAnMbMhzRDPFp
	 sDHuRE0P++REMN71eKqpREltPfliWh2LyFBTVa+8zdlkP6wuf0nbLqxLf4TAq9bOn+
	 hh+suy91kgDPI2DU2iFlmAffMKPmgiljrCUMXW5kIriN9+4R4hvyQLk5NqZBEWUnyY
	 oXmPvGC1Wb7lbEtK6ZkTEp2EClz8nCpVOnPgPIrvNcZoC9k7h/raekwMAxHsrksOA5
	 brmF8S3daKmAA==
Subject:
 Re: [PATCH net-next v5 7/8] net: xilinx: tsn: add the endpoint TX data path
From: netdev-bot+sashiko@kernel.org
To: srinivas.neeli@amd.com
Cc: nagadheeraj.rottela@amd.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, richardcochran@gmail.com, michal.simek@amd.com,
 bigeasy@linutronix.de, clrkwllms@kernel.org, rostedt@goodmis.org,
 edumazet@kernel.org, netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rt-devel@lists.linux.dev, git@amd.com, neelisrinivas18@gmail.com
Date: Sun, 20 Dec 2026 19:24:00 +0000
Message-ID: <179779464096.3147.2447612200473731417@kernel.org>
In-Reply-To: <20261216-patches_v2_external-v5-7-94be9c41fec7@amd.com>
References: <20261216-patches_v2_external-v5-7-94be9c41fec7@amd.com>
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

Thank you for your contribution! Sashiko AI review found 7 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 3 · Low: 4

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In ep_dma_tx_cb() and ep_start_xmit()
  (drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c), the TX path has no…
- [Medium] ep_start_xmit() limits frames in flight only by the driver's
  64-slot ring (TX_BD_NUM_DEFAULT, so up to 63 frames).
- [Medium] net: xilinx: tsn: ep_stop() fails to drain ep_start_xmit()
  after TX terminate
- [Low] ep_start_xmit() calls skb_tx_timestamp(skb) at line 444, before
  dmaengine_submit() at line 447.
- [Low] The new check in ep_start_xmit(), `if (ep->tx_dma_chan_map[queue]
  == TSN_DMA_CH_INVALID)` at line 389, can never be true, yet the commit…
- [Low] The driver says TX queues are per priority: the struct
  xlnx_tsn_ep kernel-doc reads '@num_tx_queues: number of TX DMA…
- [Low] The commit message body (the part above '---' that ends up in git
  history) covers only channel selection, map/submit, and stopping and…

--

net: xilinx: tsn: add the endpoint TX data path

This commit adds the transmit path for the Xilinx TSN endpoint driver.
Frames are mapped to a scatterlist and submitted to the dmaengine TX
channel selected by the skb's logical queue. BQL accounting and queue
stop/wake are based on the software ring. The patch also adds software TX
timestamping and reorders ep_stop() so the TX channels are terminated
before they are freed.

> diff --git a/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c b/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c
> index 7993bd597b91b..65d52fce1ff21 100644
> --- a/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c
> +++ b/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c

[ ... ]

> @@ -311,8 +317,155 @@ static void ep_dma_rx_cb(void *data, const struct dmaengine_result *result)
>  	ep_rx_refill(xchan, true);
>  }
>  
> +static void ep_dma_tx_cb(void *data, const struct dmaengine_result *result)
> +{

[ ... ]

> +	scoped_guard(spinlock_irqsave, &xchan->tx_lock) {
> +		skbuf_dma = ep_get_desc(xchan,
> +					xchan->ring_tail & (xchan->ring_size - 1));
> +		if (!skbuf_dma || !skbuf_dma->skb)
> +			return;
> +
> +		skb = skbuf_dma->skb;

[ ... ]

> +	if (unlikely(result->result != DMA_TRANS_NOERROR)) {
> +		DEV_STATS_INC(ndev, tx_errors);
> +		dev_kfree_skb_any(skb);
> +	} else {
> +		DEV_STATS_INC(ndev, tx_packets);
> +		DEV_STATS_ADD(ndev, tx_bytes, len);
> +		dev_consume_skb_any(skb);
> +	}
> +
> +	__netif_txq_completed_wake(txq, 1, len,
> +				   CIRC_SPACE(READ_ONCE(xchan->ring_head),
> +					      READ_ONCE(xchan->ring_tail),
> +					      xchan->ring_size), 2,
> +				   READ_ONCE(xchan->ep->closing));
> +}

[Severity: Medium]
What happens to this TX channel after an AXI MCDMA error? The error
branch only counts tx_errors, and the queue is still woken as if the
channel were healthy.

In drivers/dma/xilinx/xilinx_dma.c, xilinx_mcdma_irq_handler() only sets
chan->err on an error status. xilinx_dma_complete_descriptor() then stops
at the first descriptor whose last BD does not have the completed bit:

    status = (chan->direction == DMA_DEV_TO_MEM) ?
            seg->hw.s2mm_status : seg->hw.mm2s_status;
    if (!(status & XILINX_DMA_BD_COMP_MASK))
            break;

If the faulting BD never gets that bit, it stays at the head of
active_list, and no later descriptor reaches done_list.
xilinx_mcdma_start_transfer() also returns early while chan->err is set.

On the next dmaengine_submit(), xilinx_dma_chan_reset() clears err but
leaves active_list alone. Because active_list is not empty, CDESC is not
reprogrammed.

Once ep_dma_tx_cb() stops being called, the 64-slot ring and BQL fill up
and the queue is stopped. ep_netdev_ops has no .ndo_tx_timeout, so the TX
watchdog takes no action. TX on that queue then seems to stay stalled
until ifdown/ifup, where ep_stop() calls dmaengine_terminate_sync(). The
in-tree axienet dmaengine path appears to have the same gap.

Also, if the reset hardware does complete later descriptors, could this
callback free the wrong skb? It always unmaps and frees
skb_ring[ring_tail].

Would it make sense to terminate the channel and resync the ring on a DMA
error, or to add a .ndo_tx_timeout handler?

>  static netdev_tx_t ep_start_xmit(struct sk_buff *skb, struct net_device *ndev)
>  {

[ ... ]

> +	if (unlikely(queue >= ep->num_tx_queues)) {
> +		if (net_ratelimit())
> +			netdev_warn(ndev, "Invalid TX queue %d (max %u)\n",
> +				    queue, ep->num_tx_queues);
> +		goto err_drop_skb;
> +	}
> +
> +	if (ep->tx_dma_chan_map[queue] == TSN_DMA_CH_INVALID) {
> +		if (net_ratelimit())
> +			netdev_warn(ndev, "Logical TX queue %d has invalid DMA mapping\n",
> +				    queue);
> +		goto err_drop_skb;
> +	}

[Severity: Low]
Can this check ever be true? ep_parse_tx_queue_config() rejects any queue
>= num_tx_queues and any duplicate queue, and then requires:

    if (count != ep->num_tx_queues)
            return dev_err_probe(ep->dev, -EINVAL,
                                 "tx-config: described %u queues but expected %u\n",

That means every logical queue from 0 to num_tx_queues - 1 has a valid
channel. The check just above has already rejected queue >=
num_tx_queues.

The commit message says:

  "The driver consults tx_dma_chan_map[] only to reject a queue with no
  mapping."

That rejection looks unreachable. The @tx_dma_chan_map kernel-doc ("or
TSN_DMA_CH_INVALID when the queue has no channel") also suggests that an
in-range queue can lack a channel, which the parser does not allow.

Should the check be dropped, and the commit message and kernel-doc
updated to match?

> +
> +	xchan = ep->tx_chans[queue];

[Severity: Low]
The struct xlnx_tsn_ep kernel-doc describes @num_tx_queues as "number of
TX DMA channels (one per priority)". Does anything make queue selection
follow skb->priority?

ep_netdev_ops has no .ndo_select_queue, and the driver never calls
netdev_set_num_tc() or netdev_set_prio_tc_map(). With num_tc == 0,
netdev_pick_tx() spreads flows using skb_tx_hash() or XPS.

Unless userspace sets up mqprio or skbedit, a frame can go out on a DMA
channel that tx-queues-config bound to a different priority. I could not
confirm whether the hardware takes the traffic class from the DMA
channel.

If leaving this to tc is intended, could the kernel-doc say so?

> +
> +	sg_len = skb_shinfo(skb)->nr_frags + 1;
> +	txq = netdev_get_tx_queue(ndev, queue);
> +
> +	spin_lock_irqsave(&xchan->tx_lock, flags);
> +	if (CIRC_SPACE(xchan->ring_head, READ_ONCE(xchan->ring_tail),
> +		       xchan->ring_size) <= 1) {

[ ... ]

> +	dma_tx_desc = dmaengine_prep_slave_sg(xchan->chan, skbuf_dma->sgl,
> +					      nents, DMA_MEM_TO_DEV,
> +					      DMA_PREP_INTERRUPT);
> +	if (!dma_tx_desc)
> +		goto err_unmap_sg;

[Severity: Medium]
Can this drop frames while the software ring still has room? The queue is
only stopped based on CIRC_SPACE of the 64-slot skb_ring.
xilinx_mcdma_prep_slave_sg() takes one BD per sg entry from a fixed pool
of XILINX_DMA_NUM_DESCS (512) per channel:

    segment = xilinx_aximcdma_alloc_tx_segment(chan);
    if (!segment)
            goto error;

The device advertises NETIF_F_SG, so a frame can use up to MAX_SKB_FRAGS
+ 1 BDs. 63 such frames in flight would need about 1134 BDs.

When the pool runs out, prep returns NULL. The frame is then freed and
counted as tx_dropped, and NETDEV_TX_OK is returned. The queue is not
stopped.

xilinx_dma_chan_desc_cleanup() also runs the client callback before
xilinx_dma_free_tx_descriptor() returns the BDs to the pool. So
ep_dma_tx_cb() wakes the queue before those BDs are free again.

Heavily fragmented skbs, for example from splice or MSG_ZEROCOPY, could
hit this. Should the stop condition account for the BDs a frame needs?
Alternatively, could a prep failure stop the queue and return
NETDEV_TX_BUSY?

> +
> +	skbuf_dma->skb = skb;

[ ... ]

> +	skb_tx_timestamp(skb);
> +
> +	spin_lock_irqsave(&xchan->tx_lock, flags);
> +	cookie = dmaengine_submit(dma_tx_desc);
> +	if (dma_submit_error(cookie)) {
> +		spin_unlock_irqrestore(&xchan->tx_lock, flags);
> +		skbuf_dma->skb = NULL;
> +		goto err_unmap_sg;
> +	}

[Severity: Low]
If dmaengine_submit() fails here, the skb has already been timestamped.
skb_tx_timestamp() may have queued a software timestamp to the socket
error queue through skb_tstamp_tx(). It may also have handed a clone to a
PHY timestamper through skb_clone_tx_timestamp(). The frame is then
dropped through err_unmap_sg.

xilinx_dma_tx_submit() can return an error, for example when chan->err is
set and the reset fails:

    if (chan->err) {
            err = xilinx_dma_chan_reset(chan);
            if (err < 0)
                    return err;
    }

Would the application then receive a sent timestamp for a frame that
never reached the hardware? This path is only reached after the channel
reset has already failed, so the practical effect is small.

[ ... ]

> @@ -343,10 +496,17 @@ static int ep_open(struct net_device *ndev)
>  static int ep_stop(struct net_device *ndev)
>  {
>  	struct xlnx_tsn_ep *ep = netdev_priv(ndev);
> +	unsigned int i;
>  
> -	netif_tx_disable(ndev);
>  	WRITE_ONCE(ep->closing, true);
> +	netif_tx_disable(ndev);
> +	for (i = 0; i < ep->num_tx_queues; i++)
> +		dmaengine_terminate_sync(ep->tx_chans[i]->chan);
> +
> +	netif_tx_stop_all_queues(ndev);
>  	ep_exit_dmaengine(ep);

[Severity: Medium]
Does the second stop after the terminate loop keep ep_start_xmit()
out before ep_exit_dmaengine() frees tx_chans?

netif_tx_stop_all_queues() only sets __QUEUE_STATE_DRV_XOFF. Unlike
netif_tx_disable(), it does not take each txq->_xmit_lock. It
therefore does not wait for a sender that is already inside
ep_start_xmit().

Consider this sequence:

  - ep_dma_tx_cb() reads closing as false in
    __netif_txq_completed_wake() and is about to wake a stopped queue.
  - ep_stop() sets closing and calls netif_tx_disable(). It then
    waits in dmaengine_terminate_sync() for the completion tasklet.
  - The callback calls netif_tx_wake_queue() and returns.
  - A sender that bypasses the qdisc takes HARD_TX_LOCK, sees the
    queue running and enters ep_start_xmit(). Examples are
    generic_xdp_tx() from an XDP redirect or generic XDP_TX, and
    __dev_direct_xmit(). The sender is then delayed before it reads
    ep->closing.
  - ep_stop() calls netif_tx_stop_all_queues(), which does not wait
    for that sender. ep_exit_dmaengine() frees tx_chans and sets it
    to NULL, and ep_stop() returns.

The generic XDP paths can still reach the device at this point. IFF_UP
stays set during ndo_stop(), and the RX channels stay live until
ep_exit_dmaengine().

Nothing between ndo_stop() and a later ndo_open() synchronises with
that sender. ep_open() clears closing before ep_init_dmaengine()
allocates tx_chans and each tx_chans[i]. If the sender resumes in that
window, it passes the closing check and dereferences a NULL tx_chans
or xchan. If ep_init_dmaengine() fails and unwinds, the xchan may
already have been freed.

Triggering this needs an administrative down/up bounce. The window is
narrow on non-RT kernels because the sender runs with BH disabled. It
is more realistic with PREEMPT_RT or vCPU preemption.

Would calling netif_tx_disable() instead of netif_tx_stop_all_queues()
after the terminate loop close this? netif_tx_disable() takes and
releases every _xmit_lock. Any ep_start_xmit() that entered on a
re-woken queue would then finish before tx_chans is freed.

[ ... ]

> @@ -366,6 +526,7 @@ static const struct net_device_ops ep_netdev_ops = {
>  
>  static const struct ethtool_ops ep_ethtool_ops = {
>  	.get_drvinfo	= ep_get_drvinfo,
> +	.get_ts_info	= ethtool_op_get_ts_info,
>  };

[Severity: Low]
This isn't a bug, but the commit message body leaves out three behaviour
changes in this patch.

The first is software TX timestamping through skb_tx_timestamp() and
.get_ts_info, which changes what ethtool -T reports.

The second is BQL accounting through netdev_tx_sent_queue(),
__netif_txq_completed_wake() and netdev_tx_reset_subqueue().

The third is the reordered ep_stop() teardown. It sets closing, calls
netif_tx_disable(), terminates each TX channel with
dmaengine_terminate_sync(), and then calls netif_tx_stop_all_queues()
again.

The reasons for the timestamping and the ep_stop() ordering appear only
in the v3/v4/v5 changelog below the --- line, which git am drops. Could
they be added to the commit message?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216-patches_v2_external-v5-0-94be9c41fec7%40amd.com
