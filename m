Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530687;
	b=2sbJRDTLi0B9vpzK918Pn2yr3FXfHtIGSgyOpgMq6/txHv5chdS9E116gEri9DYl1CLw
	 TurzTyO0NwyMD5GvTtNtMaTqTgcVoM6faDT3uD4kzDHZLpmZoBDBmMfzIbvIyRH/foDYL
	 YbVHoNKsOHdgsmRDGCZXW+/h3E9g2xQo8g7npg05c4YL1H3LlOs0r4NlUTX5T/a6Rx8dd
	 KVte23qDJPiOlIdgHtFOgVxqOmI+jq8cRcpSZFGKEVxmlzh54gQb0FrknEtcQR85yW8zn
	 WGqmZhU0BDQ820OepCMuSgMIN657AoyL6/RYtMkdPd3Lgz6rpMLFtFPe7TmLj0Ec14g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530687;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lFhNLjb7jTuIF5nLSCsAB3LkxH7zGuHX/69d6h8j9Vs=;
	b=OIbMz88/UekOGSvabjIHaizhhq6l7BRJJQ/Z5lo7BTwGi6000p+LdIFX8apdai5svE59
	 wvdMZLHm3jcGwDiqfoDE5y0hzVTKPrMqb3DfRVkqNYIlow3yFIodRgguaEYEZBcii4Ai6
	 C65PbK9ROUBKWa54BeQqlwIB6zpca0bU/8G4Jt4q1DXkIDxbNeCqcoaglG6u58KMVn2nv
	 H4d30XllZdcuxs5uzJqC8lLPShwmpt6NqhmKF/ppMRMkiLSm6OyZGcwjv2ZIOMKo/+Sno
	 YIY6C1gNANAlNCj1Sfar5EWbaUbHpoiTtGjFWHcX3/5IpqGJ/4BGBSc5MhV8OVYgcvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B5bdKXG0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EBD4606A33E;
	Thu, 17 Dec 2026 18:04:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B5bdKXG0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 015061F008B3;
	Thu, 17 Dec 2026 18:04:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797530687;
	bh=lFhNLjb7jTuIF5nLSCsAB3LkxH7zGuHX/69d6h8j9Vs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=B5bdKXG06/SiWLjnZt1EGlLGTAKHuf/WVZZqPoAxci7qdseZGDvfAkgKWjrBAAAmH
	 9Dg+FG0j6qDSg7QEKOYJckWwq5H83s0Ki8wHCtJRBWARuOBJ5VzZxHDUHvz65+U12q
	 JxDMMTP2T0q+3SpG1vXOYaKbQHefTtPV85SNuJvPJTNGmpIb2YYNvBXgt0mTRlgw9B
	 jH9Fzb2eyWDoeBvbZFwAaZLNUBfzr9BhO8u8clAOuj40Wq60ghPfK0HabIFHXMqJTa
	 CmWpdWtDlpcUo6f/JA96oHayCT9hePEfEYapwai1FJh4/84Hdjar9gMwmSfDvCuXLR
	 i+CNsQIVgbTUQ==
Message-ID: <sashiko-outbox-275861@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v5 6/8] net: xilinx: tsn: add the endpoint RX
 data path
Reply-To: sashiko-reviews@lists.linux.dev
To: "Srinivas Neeli" <srinivas.neeli@amd.com>
Cc: devicetree@vger.kernel.org, linux-rt-devel@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261216-patches_v2_external-v5-6-94be9c41fec7@amd.com>
References: <20261216-patches_v2_external-v5-0-94be9c41fec7@amd.com>
 <20261216-patches_v2_external-v5-6-94be9c41fec7@amd.com>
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
Date: Thu, 17 Dec 2026 18:04:46 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] net: xilinx: tsn: dmaengine_terminate_sync() races with
  unquiesced RX channels
- [Medium] net: xilinx: tsn: ep_rx_refill() on RX DMA error resets MCDMA
  with active BDs
- [Medium] net: xilinx: tsn: ep_dma_rx_cb() ignores s2mm_status SOF/EOF
  in metadata[0]
- [Medium] net: xilinx: tsn: ep_rx_refill() holds rx_lock over full
  refill and MMIOs
- [Medium] net: xilinx: tsn: permanent RX stall after MCDMA error
  interrupt
- [Low] net: xilinx: tsn: per-packet atomic ndev->stats contention in
  ep_dma_rx_cb()
--

commit ee09b4a40c311523d5065adcd5dcad24e981abf3
Author: Srinivas Neeli <srinivas.neeli@amd.com>

net: xilinx: tsn: add the endpoint RX data path

This commit adds the endpoint RX path, posting RX buffers on open,
reaping and refilling descriptors from the dmaengine completion
callback, and synchronizing RX refill with teardown using a closing flag
and per-channel lock.

> diff --git a/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c b/drivers/ne=
t/ethernet/xilinx/tsn/xilinx_tsn_ep.c
> index 52d2da04a5d88..7993bd597b91b 100644
> --- a/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c
> +++ b/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c

[ ... ]

> +static bool ep_rx_refill(struct xlnx_tsn_ep_dma_chan *xchan, bool arm_ti=
mer)
> +{
> +	int avail, i;
> +
> +	scoped_guard(spinlock_bh, &xchan->rx_lock) {
> +		if (READ_ONCE(xchan->ep->closing))
> +			return false;
> +
> +		avail =3D CIRC_SPACE(xchan->ring_head, READ_ONCE(xchan->ring_tail),
> +				   xchan->ring_size);
> +		for (i =3D 0; i < avail; i++) {
> +			if (ep_rx_submit_desc(xchan))
> +				break;
> +			dma_async_issue_pending(xchan->chan);
> +		}

[Severity: Medium]
Can holding xchan->rx_lock across the full refill loop and calling
dma_async_issue_pending() on every iteration stall RX callbacks and
amplify MMIO overhead?

On ep_open() or after a refill-timer recovery, avail is 127.  Issuing on
iteration 0 arms MCDMA with a coalesce threshold of 1 while
spin_lock_bh(&xchan->rx_lock) remains held for the remaining 126
allocations, DMA mappings, and per-descriptor MMIO bursts in
xilinx_mcdma_start_transfer().

If a frame arrives during that fill, ep_dma_rx_cb() runs in softirq on
another CPU and spins on xchan->rx_lock until the entire ring is
refilled.  Because xilinx_mcdma_start_transfer() only updates the
coalesce threshold when chan->desc_pendingcount <=3D
XILINX_MCDMA_COALESCE_MAX (24), issuing once after >24 descriptors (or
without holding rx_lock across the full refill) would avoid the
redundant per-descriptor issue_pending calls.

> +
> +		if (i > 0 || xchan->ring_head !=3D READ_ONCE(xchan->ring_tail))
> +			return true;
> +
> +		if (arm_timer)
> +			mod_timer(&xchan->rx_refill_timer,
> +				  jiffies + EP_RX_REFILL_RETRY);
> +	}

[Severity: Medium]
Will an MCDMA RX error interrupt leave the RX queue permanently stalled
here?

In drivers/dma/xilinx/xilinx_dma.c, xilinx_mcdma_irq_handler() sets
chan->err =3D true on XILINX_MCDMA_IRQ_ERR_MASK, but only calls
xilinx_dma_complete_descriptor() when XILINX_MCDMA_IRQ_IOC_MASK is also
set, and that helper stops at the first BD without
XILINX_DMA_BD_COMP_MASK.

On an error-only interrupt (or an errored BD without the completion
bit), no descriptor moves to done_list and ep_dma_rx_cb() never runs.
The stranded in-flight BDs keep ring_head !=3D ring_tail, so
rx_refill_timer is never armed, xilinx_mcdma_start_transfer() returns
early while chan->err is set, and the RX queue stops receiving without
incrementing error counters until the interface is cycled down and up.

[ ... ]

> +static void ep_dma_rx_cb(void *data, const struct dmaengine_result *resu=
lt)
> +{

[ ... ]

> +	if (result->result !=3D DMA_TRANS_NOERROR) {
> +		if (net_ratelimit())
> +			dev_warn(ep->dev, "RX DMA transfer error %d\n",
> +				 result->result);
> +
> +		dev_kfree_skb_any(skb);
> +		DEV_STATS_INC(ndev, rx_dropped);
> +		DEV_STATS_INC(ndev, rx_errors);
> +		goto submit_new;
> +	}

[Severity: Medium]
Does jumping to submit_new on DMA_TRANS_READ_FAILED reset MCDMA while
pre-reset descriptors are still on chan->active_list?

When an RX error sets chan->err =3D true, remaining in-flight descriptors
stay on chan->active_list.  Calling ep_rx_refill() from ep_dma_rx_cb()
invokes xilinx_dma_tx_submit() under spin_lock_bh(&xchan->rx_lock),
which calls xilinx_dma_chan_reset() and asserts a core-wide MCDMA soft
reset (polling up to 1 second in atomic context) without draining
active_list.

ep_rx_refill() then calls dma_async_issue_pending() ->
xilinx_mcdma_start_transfer(), which skips programming CDESC because
active_list is still non-empty and restarts DMA with CDESC left at 0.
That strands the prior RX SKBs, desynchronizes ring_tail, and wedges
sibling TX and RX channels; scheduling asynchronous
terminate-and-recover work instead of refilling inline would avoid this.

[ ... ]

> +	/* MCDMA metadata: [0] =3D status, [1] =3D sideband (TID/TDEST/TUSER), =
[2..] =3D app */
> +	tuser =3D metadata[1] & TSN_TUSER_MASK;
> +	rx_len =3D ep->max_frm_size - result->residue;

[Severity: Medium]
Should ep_dma_rx_cb() check the RXSOF and RXEOF bits in metadata[0]
before passing the skb to __netif_rx()?

xilinx_dma_complete_descriptor() completes each RX BD solely on
XILINX_DMA_BD_COMP_MASK without checking framing bits.  If a frame
larger than ep->max_frm_size (1522 bytes) reaches the S2MM channel,
MCDMA splits it across consecutive BDs that each complete with
DMA_TRANS_NOERROR.

Because metadata[0] (s2mm_status) is ignored, the first BD is delivered
truncated and the continuation BD starts mid-payload with the MAC1 or
MAC2 port_id, passing the length and port_id checks and entering the
stack via eth_type_trans() as a standalone Ethernet frame.  Dropping any
BD that does not have both SOF and EOF set would prevent truncated
frames and L2 frame smuggling.

[ ... ]

> +	DEV_STATS_INC(ndev, rx_packets);
> +	DEV_STATS_ADD(ndev, rx_bytes, rx_len);

[Severity: Low]
Could this use per-CPU netdev stats instead of
DEV_STATS_INC()/DEV_STATS_ADD() on the RX hot path?

Each MCDMA channel gets its own IRQ and tasklet in
xilinx_dma_chan_probe(), so ep_dma_rx_cb() can run concurrently across
CPUs on up to 8 RX queues.  Updating legacy ndev->stats executes two
global atomic_long RMWs on a shared cacheline per packet and wraps at
32 bits on 32-bit ARM.

Per-CPU statistics such as NETDEV_PCPU_STAT_DSTATS (dev_dstats_rx_add())
or NETDEV_PCPU_STAT_TSTATS (dev_sw_netstats_rx_add()) do not require
NAPI and work directly from dmaengine completion callbacks.

[ ... ]

> @@ -212,8 +417,21 @@ static void ep_free_dma_chan(struct xlnx_tsn_ep_dma_=
chan *chan)
>  	if (!chan)
>  		return;
> =20
> -	if (chan->chan)
> +	if (chan->chan) {
> +		if (!chan->is_tx) {
> +			/* ep_stop() sets closing before teardown. Take rx_lock
> +			 * so any refill that already passed the closing check
> +			 * finishes and no later one submits or arms the timer,
> +			 * then shut down the timer so it cannot be rearmed
> +			 * before the channel is freed.
> +			 */
> +			spin_lock_bh(&chan->rx_lock);
> +			spin_unlock_bh(&chan->rx_lock);
> +			timer_shutdown_sync(&chan->rx_refill_timer);
> +		}
> +
>  		dmaengine_terminate_sync(chan->chan);
> +	}

[Severity: Medium]
Can dmaengine_terminate_sync() here race with ep_rx_refill() on other RX
channels that have not been quiesced yet?

CPU0 (ep_stop)                    CPU1 (RX channel 0)
ep_exit_dmaengine()               ep_rx_refill()
  ep_free_dma_chan(tx_chans[0])     spin_lock_bh(&rx_lock)
    dmaengine_terminate_sync()      READ_ONCE(ep->closing) =3D=3D false
      xilinx_dma_chan_reset()
        DMACR.RESET (core-wide)     dma_async_issue_pending()
                                      writes shared S2MM CHEN/DMACR
                                        <-- race

xilinx_dma_terminate_all() halts the shared S2MM direction via
DMACR.RUNSTOP and asserts a core-wide DMACR.RESET in
xilinx_dma_chan_reset().  In ep_exit_dmaengine(), all TX channels (and
earlier RX channels) terminate before later RX channels run their
rx_lock barrier and timer_shutdown_sync().  The same ordering issue
occurs on the err_free_chans unwind path in ep_init_dmaengine() when a
higher-indexed RX channel terminates before already-armed lower-indexed
RX channels are quiesced.

This races core-wide reset and shared S2MM halt against concurrent
writes to shared S2MM CHEN/DMACR registers, risking 1-second atomic
busy-wait timeouts, chan->err =3D true, or re-enabling S2MM mid-reset.
Draining rx_lock and calling timer_shutdown_sync() across all allocated
RX channels before calling dmaengine_terminate_sync() on any TX or RX
channel would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-patches_v2=
_external-v5-0-94be9c41fec7@amd.com?part=3D6
