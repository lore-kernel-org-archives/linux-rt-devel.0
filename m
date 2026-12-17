Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530688;
	b=MN94l1n6/TSN+6Xh6VUcZGVsEP7Acz035I1XKBTZMpsmGEfFGR2IP1KMERW3VwgM5xv0
	 wkloed8RHsuH+/WuLeN+4ffulnqvv/RsscgNJ1fsJAGtDY/24c07d8+tz4iDQb8ftZRvc
	 nILhZ55ZkGeeXVQztU7thTUW7Nsbovy/OftuGUBd1uDc4Mc1euwRE+BKV+AKqNQnl9PLZ
	 eo/+ztjALRsjm4BDKfX7DMWEO+HbgQ6lh0kvh9Iy0ANSs6BKLv2C3VJU8v/dCU96NSX2j
	 DX5r3suGhUfPvU9xxhlxrMLUIuzxaNG7h9QFp/78SloVYwpQDOb2bSPlPYqH7F9kafw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530688;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FsJeYeRnsziCxYWeMTQNQo5KFMdYGRZjA/r8pSOPzEs=;
	b=5mt3MC5z6K+dk9nONJFpVkQNLpl7ByJ//dsUBcSbS72CbQOyOqaxnYHRYg5V9fcL0Fc8
	 eEF39vcu6CZXQ8UK/p5cRTf8iT3bv4h2hUS+5lwDMJyEn2ZT+mEzPceuhxIw2dYj/OHGp
	 4PHv38zKNqkS7v9yS+NqZlmyqIYKEYTyJsGvUmVWLX0e9OoyEj8vQcRDLAj874hqW/L2e
	 z3zY3xuZYbKKUA9RH7o4KF1VeGtBB7NCA7sIN05hEYsxA+4NxCI6kYD5yR21RG1fYv2oB
	 X9mg8Vj8J46qOG1acRUDz6DXj0VHllmetAgVrOaTYqG4cm/DNrNOlYqY6qa1x30oMlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LFo26wqI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C621606A68E;
	Thu, 17 Dec 2026 18:04:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LFo26wqI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA2231F000E7;
	Thu, 17 Dec 2026 18:04:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797530688;
	bh=FsJeYeRnsziCxYWeMTQNQo5KFMdYGRZjA/r8pSOPzEs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LFo26wqIMstbKszJ60F5EXINswOmf9462cFCrekP4/0L10TYSlvgB3BnI/TPn7hLO
	 cO0L941Tv/Izf4++GOI1kFKy8xbH0++Nw0w+9OUqO2tqNNCxkhCb0OVmt1QECOLe+5
	 d5YoI1DSaRRe5CUX1IwPWgsazTYy0/rcQsDBxUFOeXvb4SUiUSInuQlPJnmKchAnqF
	 hFRpQtqOsEHhRbTziB+AOPWL1AAPTqeDq3ADhic5JrtDwchDVvU2JW2kX+AF3ppTGZ
	 dlHNYdubAqPyB4Tj8uP1jFm851Z23aE1hAMxG+za4ueticJdeE2xYcoxmLkXjEieMI
	 JsRIXrNO1czYA==
Message-ID: <sashiko-outbox-275862@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v5 7/8] net: xilinx: tsn: add the endpoint TX
 data path
Reply-To: sashiko-reviews@lists.linux.dev
To: "Srinivas Neeli" <srinivas.neeli@amd.com>
Cc: devicetree@vger.kernel.org, linux-rt-devel@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261216-patches_v2_external-v5-7-94be9c41fec7@amd.com>
References: <20261216-patches_v2_external-v5-0-94be9c41fec7@amd.com>
 <20261216-patches_v2_external-v5-7-94be9c41fec7@amd.com>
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
Date: Thu, 17 Dec 2026 18:04:47 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] net: xilinx: tsn: zero-len skb triggers dma_map_sg() warn in
  ep_start_xmit()
- [Medium] net: xilinx: tsn: excessive IRQ-off tx_lock use on TX hot
  path
- [Medium] net: xilinx: tsn: ep_start_xmit() ignores 512-segment MCDMA
  pool limit
- [Medium] net: xilinx: tsn: missing TX DMA error recovery and
  ndo_tx_timeout
- [Medium] net: xilinx: tsn: ep_stop() fails to drain ep_start_xmit()
  after TX terminate
- [Low] net: xilinx: tsn: spurious TX timestamp on submit failure in
  ep_start_xmit()
--

commit a73ad1590eeac696c820c9ac640c15a94f1d3aae
Author: Srinivas Neeli <srinivas.neeli@amd.com>

net: xilinx: tsn: add the endpoint TX data path

This commit implements the endpoint transmit path, mapping outgoing frames
to scatterlists, submitting them to per-queue MCDMA TX channels, and
handling TX completions and queue stop/wake flow control.

> diff --git a/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c b/drivers/ne=
t/ethernet/xilinx/tsn/xilinx_tsn_ep.c
> index 7993bd597b91b..65d52fce1ff21 100644
> --- a/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c
> +++ b/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c

[ ... ]

> @@ -311,8 +317,155 @@ static void ep_dma_rx_cb(void *data, const struct d=
maengine_result *result)
>  	ep_rx_refill(xchan, true);
>  }
> =20
> +static void ep_dma_tx_cb(void *data, const struct dmaengine_result *resu=
lt)
> +{

[ ... ]

> +	scoped_guard(spinlock_irqsave, &xchan->tx_lock) {
> +		skbuf_dma =3D ep_get_desc(xchan,
> +					xchan->ring_tail & (xchan->ring_size - 1));
> +		if (!skbuf_dma || !skbuf_dma->skb)
> +			return;
> +
> +		skb =3D skbuf_dma->skb;
> +		sgl =3D skbuf_dma->sgl;
> +		sg_len =3D skbuf_dma->sg_len;
> +
> +		dma_unmap_sg(xchan->dma_dev, sgl, sg_len, DMA_TO_DEVICE);
> +
> +		skbuf_dma->skb =3D NULL;
> +		WRITE_ONCE(xchan->ring_tail, xchan->ring_tail + 1);
> +	}

[Severity: Medium]
Does xchan->tx_lock need to be held with IRQs disabled across
dma_unmap_sg() here and twice per packet in ep_start_xmit()?

The descriptor at ring_tail cannot be reused until ring_tail advances, so
dma_unmap_sg() does not need tx_lock; holding spinlock_irqsave across
cache maintenance or IOMMU teardown adds IRQ-off latency and blocks
ep_start_xmit() on every completion.

In ep_start_xmit(), the network stack already serializes per-queue TX via
txq->_xmit_lock (without NETIF_F_LLTX), so the first tx_lock section
around CIRC_SPACE() and netif_txq_try_stop() is redundant.  The second
wraps dmaengine_submit(), which in xilinx_dma_tx_submit() nests chan->lock
and can run xilinx_dma_chan_reset() (polling atomically for up to 1 second
when chan->err is set) with IRQs disabled.

Updating ring_head and netdev_tx_sent_queue() before dmaengine_submit(),
similar to xilinx_axienet_main.c, avoids tx_lock on the TX hot path.

[ ... ]

> +	if (unlikely(result->result !=3D DMA_TRANS_NOERROR)) {
> +		DEV_STATS_INC(ndev, tx_errors);
> +		dev_kfree_skb_any(skb);
> +	} else {
> +		DEV_STATS_INC(ndev, tx_packets);
> +		DEV_STATS_ADD(ndev, tx_bytes, len);
> +		dev_consume_skb_any(skb);
> +	}

[Severity: Medium]
Can an AXI MCDMA TX error permanently wedge a queue or desynchronize
xchan->ring_tail?

When xilinx_mcdma_irq_handler() sets chan->err,
xilinx_mcdma_start_transfer() stops starting transfers and
xilinx_dma_complete_descriptor() breaks at the first incomplete BD, so
ep_dma_tx_cb() never runs to advance ring_tail or wake a stopped queue.
Without an ndo_tx_timeout callback in ep_netdev_ops to terminate the
channel, drain skb_ring, and reset the subqueue, a stopped TX queue stays
wedged until the interface is brought down and back up.

Even if a later ep_start_xmit() triggers xilinx_dma_chan_reset(),
abandoned descriptors that never invoke ep_dma_tx_cb() break the 1:1 FIFO
assumption here, causing later completions to unmap and free the wrong skb
and skew BQL accounting.

[ ... ]

>  static netdev_tx_t ep_start_xmit(struct sk_buff *skb, struct net_device =
*ndev)
>  {

[ ... ]

> +	sg_init_table(skbuf_dma->sgl, sg_len);
> +	ret =3D skb_to_sgvec(skb, skbuf_dma->sgl, 0, skb->len);
> +	if (ret < 0)
> +		goto err_drop_skb;
> +	sg_len =3D ret;
> +
> +	nents =3D dma_map_sg(xchan->dma_dev, skbuf_dma->sgl, sg_len, DMA_TO_DEV=
ICE);
> +	if (!nents)
> +		goto err_drop_skb;

[Severity: Medium]
Can a zero-length skb trigger a WARN_ON_ONCE() in __dma_map_sg_attrs()?

A TC egress BPF program calling bpf_skb_change_tail(skb, 0, 0) on a raw
AF_PACKET frame can deliver an skb with skb->len =3D=3D 0 to ep_start_xmit(=
).
skb_to_sgvec() returns 0, which passes the ret < 0 check and calls
dma_map_sg() with sg_len =3D=3D 0, hitting WARN_ON_ONCE() in
__dma_map_sg_attrs().  Checking ret <=3D 0 avoids mapping an empty
scatterlist.

> +
> +	dma_tx_desc =3D dmaengine_prep_slave_sg(xchan->chan, skbuf_dma->sgl,
> +					      nents, DMA_MEM_TO_DEV,
> +					      DMA_PREP_INTERRUPT);
> +	if (!dma_tx_desc)
> +		goto err_unmap_sg;

[Severity: Medium]
Can multi-fragment scatter-gather traffic exhaust the MCDMA hardware
descriptor pool and silently drop frames here?

ep_start_xmit() only stops the TX queue based on the 64-slot software
ring, allowing up to 62 frames in flight regardless of fragment count.
Each AXI MCDMA channel only allocates 512 hardware BD segments
(XILINX_DMA_NUM_DESCS), so 29 in-flight frames with 18 scatterlist entries
exhaust the pool before the software ring fills.

When xilinx_mcdma_prep_slave_sg() runs out of segments,
dmaengine_prep_slave_sg() returns NULL and ep_start_xmit() drops the frame
with NETDEV_TX_OK instead of stopping the queue to apply backpressure.
Tracking in-flight scatterlist segments against the channel's BD pool
would stop the queue before dmaengine_prep_slave_sg() fails.

[ ... ]

> +	skb_tx_timestamp(skb);
> +
> +	spin_lock_irqsave(&xchan->tx_lock, flags);
> +	cookie =3D dmaengine_submit(dma_tx_desc);
> +	if (dma_submit_error(cookie)) {
> +		spin_unlock_irqrestore(&xchan->tx_lock, flags);
> +		skbuf_dma->skb =3D NULL;
> +		goto err_unmap_sg;
> +	}

[Severity: Low]
Can this deliver a spurious software TX timestamp when dmaengine_submit()
fails?

skb_tx_timestamp() immediately queues the timestamp onto the socket error
queue, so if dmaengine_submit() returns an error and the frame is dropped
at err_unmap_sg, userspace still receives a TX timestamp for a packet that
was never submitted.  Calling skb_tx_timestamp() after dma_submit_error()
succeeds, while still holding xchan->tx_lock, avoids both the false
timestamp and a concurrent free from ep_dma_tx_cb().

[ ... ]

> @@ -343,10 +496,17 @@ static int ep_open(struct net_device *ndev)
>  static int ep_stop(struct net_device *ndev)
>  {
>  	struct xlnx_tsn_ep *ep =3D netdev_priv(ndev);
> +	unsigned int i;
> =20
> -	netif_tx_disable(ndev);
>  	WRITE_ONCE(ep->closing, true);
> +	netif_tx_disable(ndev);
> +	for (i =3D 0; i < ep->num_tx_queues; i++)
> +		dmaengine_terminate_sync(ep->tx_chans[i]->chan);
> +
> +	netif_tx_stop_all_queues(ndev);
>  	ep_exit_dmaengine(ep);

[Severity: Medium]
Can netif_tx_stop_all_queues() leave an in-flight ep_start_xmit() running
across ep_exit_dmaengine()?

CPU0 (tx cb)           CPU1 (ep_stop/open)       CPU2 (xmit)
__netif_txq_completed_wake()
  ep->closing =3D=3D false
                       ep->closing =3D true
                       netif_tx_disable()
                       dmaengine_terminate_sync()
  netif_tx_wake_queue()
                                                 HARD_TX_LOCK()
                                                 ep_start_xmit()
                       netif_tx_stop_all_queues()
                       ep_exit_dmaengine()
                         ep->tx_chans =3D NULL
                       ...
                       ep_open()
                         ep->closing =3D false
                                                 READ_ONCE(ep->closing)
                                                 ep->tx_chans[queue]
                                                   <-- NULL deref

A completion that read ep->closing as false before ep_stop() can wake a
stopped queue after the initial netif_tx_disable(), letting a
qdisc-bypassing sender such as generic_xdp_tx() enter ep_start_xmit()
before netif_tx_stop_all_queues() sets DRV_XOFF.  Because
netif_tx_stop_all_queues() does not acquire txq->_xmit_lock, ep_stop()
frees ep->tx_chans without draining that sender, and a subsequent
ep_open() clears ep->closing before ep_init_dmaengine() allocates
ep->tx_chans.

Calling netif_tx_disable(ndev) instead of netif_tx_stop_all_queues(ndev)
after dmaengine_terminate_sync() acquires each txq->_xmit_lock and drains
any ep_start_xmit() that entered on a re-woken queue.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-patches_v2=
_external-v5-0-94be9c41fec7@amd.com?part=3D7
