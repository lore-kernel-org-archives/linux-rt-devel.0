Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530686;
	b=cHfeqMS1kurOoL6t86XIx4nMFGViEqVVdz/JSLltLajoiQcDB79FFmgIFtAa8HkEh0R+
	 6qA7vBUwYeFOhaoqa3AMNmgSJfgGNFizUDDDO2Pi4pYKs+3VT6pl0ZYAqKAVRMzEwdXZ/
	 AxyDvMjZkVu/G4LmcE/rmpJ8vOXEvFZsVZBsp+758YmQDGAHavD7/A4R2K1b0lMPA+29e
	 RiQWbDPc3OPBD0feX+F8WB+Xhah2ypKlBqsprVQAK8uIjYX+6hk+zTTyIxL1VB+tu+7T7
	 8j18E+JZYAKQ0AjYfOTrcpH9MryS1cRl6IDj19UIuYECcl/LVyri4R5ZqkvvzgzFgUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530686;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UFwC6B9pck0d0QFmw4jrxNUZSo2qcUvw858QHkqby74=;
	b=S9loIRXNF8qQrsnPd4aFlkW+JhKyfaBtTrvdbAG/Du5QTjASRvFjF/7dPXjiu7tTaJdA
	 n4lCJCUbbVzItsSBXsVl+pKepQwEfMIyUQH3i2wubJbZiTYSeoUNC2CfK8r9B917j3/K7
	 UEzNq0v8jfX9bbopfmCFKWgF9QDK9J18fw9PpZnPfAHOKa1Tt7BO0e7b8G5XoOZqWiXfz
	 q7ZuDzRzax7QcEOpP+4seVZEK/ARWkdSpalGpAWSWNuhkhCIAe080bk/V/0ayXVvDNNdm
	 C+b3cFOpLFZNlPv93yJYe/OGjcx4cZrLEOF4dB6RZSPDuRpt/pwirkACQBnzv78a9bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KzbpiV6O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7245606A32D;
	Thu, 17 Dec 2026 18:04:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KzbpiV6O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47B091F000E7;
	Thu, 17 Dec 2026 18:04:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797530686;
	bh=UFwC6B9pck0d0QFmw4jrxNUZSo2qcUvw858QHkqby74=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KzbpiV6OJaFLMwDNj0lwHT5YUCp2sBunRY8JTQXrTncBgZXE+l0WmweieCXCNNW8N
	 6mxb1UOu7YPF54Il9GWuUn08PtkJhGN3HEeAt1oQ3N6wG9DakCB0bXXgaDlIRc0LS9
	 frhiahsf5Ljzt177DCPjrEZTN1ZFYxgXoEQFLq8xIHIEaHcNNreNMnIavFU6G5Oynd
	 TjWUZEVD3BA7iY7uf5je26ZD61HFK972nI+AgA19H39E5oVCMtNUgDCH/TwuDbA8d+
	 AvcGxQi3cOo02MvWbxsChIE9v/197Lu7gbYJ/tARkNRgQimLwRAR9nZlCv8WJMxAwc
	 CjV5/L0LAelAw==
Message-ID: <sashiko-outbox-275860@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v5 5/8] net: xilinx: tsn: bring up the endpoint
 MCDMA channels
Reply-To: sashiko-reviews@lists.linux.dev
To: "Srinivas Neeli" <srinivas.neeli@amd.com>
Cc: devicetree@vger.kernel.org, linux-rt-devel@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261216-patches_v2_external-v5-5-94be9c41fec7@amd.com>
References: <20261216-patches_v2_external-v5-0-94be9c41fec7@amd.com>
 <20261216-patches_v2_external-v5-5-94be9c41fec7@amd.com>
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
Date: Thu, 17 Dec 2026 18:04:45 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] net: xilinx: tsn: per-slot ring allocs and oversized
  skbuf_dma_descriptor
--

commit 477368a84b9a9d8b7554326815fbdf1c83644002
Author: Srinivas Neeli <srinivas.neeli@amd.com>

net: xilinx: tsn: bring up the endpoint MCDMA channels

This commit requests and resets the MCDMA channels during probe, and
allocates and tears down per-channel SKB descriptor rings on ndo_open()
and ndo_stop().

> diff --git a/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c b/drivers/ne=
t/ethernet/xilinx/tsn/xilinx_tsn_ep.c
> index 9458db38255d4..52d2da04a5d88 100644
> --- a/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c
> +++ b/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c
[ ... ]
> @@ -31,6 +36,47 @@
> +struct skbuf_dma_descriptor {
> +	struct scatterlist sgl[MAX_SKB_FRAGS + 1];
> +	struct dma_async_tx_descriptor *desc;
> +	dma_addr_t dma_address;
> +	struct sk_buff *skb;
> +	int sg_len;
> +};
[ ... ]
> @@ -88,6 +167,228 @@ static const struct ethtool_ops ep_ethtool_ops =3D {
> +static struct xlnx_tsn_ep_dma_chan *
> +ep_alloc_dma_chan(struct xlnx_tsn_ep *ep, struct dma_chan *dma_chan,
> +		  bool is_tx, int ring_size)
> +{
> +	struct xlnx_tsn_ep_dma_chan *chan;
> +	int i;
> +
> +	chan =3D kzalloc_obj(*chan);
> +	if (!chan)
> +		return ERR_PTR(-ENOMEM);
> +
> +	chan->chan =3D dma_chan;
> +
> +	chan->skb_ring =3D kcalloc(ring_size, sizeof(*chan->skb_ring), GFP_KERN=
EL);
> +	if (!chan->skb_ring) {
> +		kfree(chan);
> +		return ERR_PTR(-ENOMEM);
> +	}
> +
> +	for (i =3D 0; i < ring_size; i++) {
> +		chan->skb_ring[i] =3D kzalloc_obj(*chan->skb_ring[i]);

[Severity: Low]
Can tx_chans, rx_chans, and skb_ring use flat contiguous arrays instead of
pointer arrays with per-slot kzalloc_obj() allocations, and can RX slots
avoid embedding the full TX scatterlist?

With 8 TX queues of 64 slots and 8 RX queues of 128 slots, ep_open() makes
1,570 separate allocations and ep_stop() makes 1,570 kfree() calls, with
nested unwind loops in ep_init_dmaengine() and ep_alloc_dma_chan().

On 64-bit platforms with CONFIG_NEED_SG_DMA_LENGTH, skbuf_dma_descriptor
is 608 bytes, so each kzalloc_obj() rounds up to kmalloc-1k (~1.5 MiB per
interface, or ~3 MiB with CONFIG_MAX_SKB_FRAGS=3D45).  RX slots only map a
single linear buffer, leaving sgl[1..MAX_SKB_FRAGS] unused on RX.

Placing sgl[] at offset 0 also pushes desc, dma_address, skb, and sg_len
9+ cachelines past sgl[0], splitting hot fields across distant cachelines
on top of two pointer indirections.  Flat arrays with hot fields before
sgl[] (and a smaller RX descriptor) avoid the slab waste and indirection.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-patches_v2=
_external-v5-0-94be9c41fec7@amd.com?part=3D5
