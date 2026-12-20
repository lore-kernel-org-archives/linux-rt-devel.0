Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797794639;
	b=1FC7zASwBtzl+97wab9svjgasPQ0AAGOvxKhG/WTn/FH0mpmsyyfFoAo1aREkI9ARUtG
	 svekJHEfWD9ngiEYR0LdRbQoWV8phb7KSYeA5XYuB029Q9baFm49K6tiFMGrYBGv229KF
	 zcp06/nr0Gaau8qzfvM0+5DxzJFIXeyNmmImbYsHvtzfMLuEL6ZL3eJYRyTX8QL8sk1pA
	 zkv/QnjBrhzIeJR9BsP47IewCcUY0M0urX2hMAOx50zExrsm1o3V/5kZvmu8TY/Wxi7/y
	 2zHocgXMN3/ZeA2y+5BYJOch8Mp1U/cYmOkIzQiAPzPjvGWW/IasF5e2I/fMW10tw8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797794639;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=2+vcw0KFmKfZoRmI6uOA1zdUz7wX0y+oB2n9/4SxXJ4=;
	b=FOsxOglnVXr3lhwCuLE90QziqhrqgMX7P11xTUtw9m/4div4Oy/cW+azYW90OeEYFAPx
	 wNDuS8RAConM6ui/bx9L3HG3LbymD3gs6dIUzMH4MvEY9cqSJxbZRPCAQwCnLDHiNZ+jP
	 NNXeD3ZApvgYRnXiU4tL6lEw6+40Vy9rUT0+mQ/INCpIS8bKFz16nlrNNlU4yXcEfR2Xz
	 5SXzSsx0Ba3z0VtjDcDHB7FItcxj2bI+8Ml9sycUUoRFTIEeO4c5J/uHcFvY7rLUqUmS0
	 Ra4dHhUx+fYn6bGTpxtfc/ZDU3+5eELs1QZ+cuh1mOkhZ4OGpFOjEYPl3wy/QDifZPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d7p0L2SE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33444606A683;
	Sun, 20 Dec 2026 19:23:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d7p0L2SE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E36B1F000D9;
	Sun, 20 Dec 2026 19:23:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797794638;
	bh=2+vcw0KFmKfZoRmI6uOA1zdUz7wX0y+oB2n9/4SxXJ4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=d7p0L2SE6koWDFzdtm/tkpWJRY9zl1iE5KFwZhzJDUf1pdxhyp0UNpY+j8CNp+H6e
	 GNAJPyrjtglpyEB8X+8Gdgd05B3EuEUTsP3UIU/PCtKoB9hJM5x0VJEotJSd3ir8Sl
	 irpSjACgCbCoDYiRSbh/J8faesuVCKxIl04w/cfkLrFCV9rSPIcRiLp3oWKLQyvlTd
	 s/Pai3GWZUKZgmw9Z+HJ8BCbbAEv69dEWS5x3ohDEcZhKZo9ZM3PuqeiCYpMKbCT7A
	 pBTCy404L5skTmi/WdJfaVVrwdnk9Sj410+52X678tdmr0mDdPsk31ojdvWID0JlXh
	 Oe7U4lV15JMSA==
Subject: Re: [PATCH net-next v5 5/8] net: xilinx: tsn: bring up the endpoint
 MCDMA channels
From: netdev-bot+sashiko@kernel.org
To: srinivas.neeli@amd.com
Cc: nagadheeraj.rottela@amd.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, richardcochran@gmail.com, michal.simek@amd.com,
 bigeasy@linutronix.de, clrkwllms@kernel.org, rostedt@goodmis.org,
 edumazet@kernel.org, netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rt-devel@lists.linux.dev, git@amd.com, neelisrinivas18@gmail.com
Date: Sun, 20 Dec 2026 19:23:57 +0000
Message-ID: <179779463720.3147.12888215733641324155@kernel.org>
In-Reply-To: <20261216-patches_v2_external-v5-5-94be9c41fec7@amd.com>
References: <20261216-patches_v2_external-v5-5-94be9c41fec7@amd.com>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The commit message says that holding every MCDMA channel from
  probe to remove "pins the provider, so the channels cannot go away…

--

net: xilinx: tsn: bring up the endpoint MCDMA channels

This patch requests every TX and RX MCDMA channel at probe and holds them
until remove. It resets the controller once through the first TX channel.
The SKB descriptor rings are built in ndo_open and torn down in ndo_stop,
and a XILINX_DMA Kconfig dependency is added.

> diff --git a/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c b/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c
> index 9458db38255d4..52d2da04a5d88 100644
> --- a/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c
> +++ b/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c

[ ... ]

> @@ -88,6 +167,228 @@ static const struct ethtool_ops ep_ethtool_ops = {

[ ... ]

> +static int ep_request_dma_chans(struct xlnx_tsn_ep *ep,
> +				const u32 *rx_dma_chan_map)
> +{
> +	struct dma_chan *chan;
> +	char name[16];
> +	unsigned int i;
> +	int ret;
> +
> +	for (i = 0; i < ep->num_tx_queues; i++) {
> +		snprintf(name, sizeof(name), "tx_chan%u", ep->tx_dma_chan_map[i]);
> +		chan = dma_request_chan(ep->dev, name);

[Severity: High]
The commit message says:

    Holding them also pins the provider, so the channels cannot go away
    while the interface is down.

Does this hold for anything other than module unload?

dma_request_chan() takes a module reference on the provider, so xilinx_dma
cannot be rmmod'ed. It does not stop the xilinx_dma platform device from
being unbound, for example:

    echo <dev> > /sys/bus/platform/drivers/xilinx-vdma/unbind

Nothing seems to make the EP unbind before the provider:

- The "dmas" supplier in drivers/of/property.c is marked .optional = true,
  and of_link_property() skips it unless fw_devlink.strict=1.
- The dmaengine core does not call device_link_add().
- xilinx_dma does not set suppress_bind_attrs.

When the provider unbinds, this path runs:

    xilinx_dma_remove()
      dma_async_device_unregister()
        __dma_async_device_channel_unregister()

That function only does a WARN_ONCE about the held client_count. It then
calls device_unregister() on the channel device and
free_percpu(chan->local). After that, devres frees the devm_kzalloc'd
xilinx_dma_chan, which embeds struct dma_chan, and the xilinx_dma_device.

ep->tx_dma[] and ep->rx_dma[] would still hold the old pointers. These
paths use them later:

    ep_open()->ep_init_dmaengine()->ep_alloc_dma_chan()
        dmaengine_get_dma_device(chan->chan)

    ep_stop()->ep_exit_dmaengine()->ep_free_dma_chan()
        dmaengine_terminate_sync(chan->chan)

    xlnx_tsn_ep_remove()->ep_release_dma_chans()
        dma_release_channel(ep->tx_dma[i])

Could these access the freed channel and dma_device memory?

v3 moved channel acquisition from ndo_open to probe, so this window now
covers the whole time the interface is down. The last patch in the series
("net: xilinx: tsn: deliver endpoint RX frames to DSA user ports") still
has no device_link_add() and does not handle provider removal.

Would a device link from ep->dev to the DMA provider make the EP unbind
first? For example:

    device_link_add(ep->dev, dmaengine_get_dma_device(chan),
                    DL_FLAG_AUTOREMOVE_CONSUMER);

If not, should this claim be dropped from the commit message?

> +		if (IS_ERR(chan)) {
> +			ret = PTR_ERR(chan);
> +			goto err_release;
> +		}
> +		ep->tx_dma[i] = chan;
> +	}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216-patches_v2_external-v5-0-94be9c41fec7%40amd.com
