Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797790287;
	b=gebEnu9V+l6iN/b+lM4KniHuyn2xHn/PpAB2i7uRUGwMjWkiHbl3g6UbpI24fqj4/dah
	 U1xDtFrG7lyQK4V+pIYXvQ0rvnUwYqRKwR+l/ttv0TU9kiG++uces2X5+jKSQo+WZnu8l
	 LCZZqMmh8k2xJwRJOFAJBTGhQtQ8RDokYwNq1bhtS0rhuaiPhjx+qxMGQR0kwNi6imcvm
	 Gw+nlyKZ9prpKU2mPfSy05zpuWhvXq5EuvS7sjGtYJQkWHTz0xzmhamcww8CzikKnLiSY
	 fHBXweuLDsWQlN4m62/IklUt2437Hj7QQPh80QrTN++lArM4D17HwfMEppV0y2Mjh6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797790287;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WDi2bpmoOudL2BPzILH8OFStM2idpFZB+FgwZEmSAKI=;
	b=h0Qp4s7ciFGNAraLUS01+jbpnEfbKnv78GtSwnKwqY9tUXQyQWmWGyKARpBVi0T0xC5A
	 GieCWWHnhB4L6OxR7TXngg5duWl9OtVmJfOa+2z5ELlq9yjN507LsLEcFzGMDNuOK/r1I
	 b5sklVwDpZXcnR4gO49twSLZvn50s9rZxsR+JM9YOs8QqZetwflrOUEcdUp3oizacUk3c
	 /chvdVWnwFBBLJLBGwyzMguigi16sPpHcp5EE/8rpbiQhj6oBNUD6Ime6PJHyTZR+QuRS
	 z4/HRPTsTEPMcmwu8vW8Md7YQjlb0EhXE4PThvgAQRd5O3ipgmAsulmbS4Vy4ljhEyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=glIXnzty;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E29E5606A31A;
	Sun, 20 Dec 2026 18:11:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=glIXnzty
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60A161F000D9;
	Sun, 20 Dec 2026 18:11:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797790286;
	bh=WDi2bpmoOudL2BPzILH8OFStM2idpFZB+FgwZEmSAKI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=glIXnztyqWh4i4IVC2+vEia2RMpLTYG7DAbqwWfrkjxs65vTVJV4ooZJKg6n7nUWR
	 /ur0UWNKDOe32m8+y+F++BRB0EPXWKReovfGrDhEFstykJ9PI6Z80/1Yy/ayaQakqr
	 kTiSEdvCLJlZ6zI8frnAa/s0KCbzIhI6sDRSKmpAprv2epU8qVPDNtiPS6dTu/kPiS
	 oVHPSCrsLYWtBSuPkAtigsBzKTk3rJ++hEHU/Oc2cgh7TmvrZc7nxOrpfxdypMaeWk
	 iT6HBDa3oqjjnbHiRO7htkTgotsK4zsuW5ocZM0tSsJswhClTkqXja7JndvgG0JNXy
	 3H5q3bBI8g0sg==
Message-ID: <sashiko-outbox-280597@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mmc: pxamci: do not complete the request from the DMA
 callback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
In-Reply-To: <20261220175620.3713638-1-sashal@kernel.org>
References: <20261220175620.3713638-1-sashal@kernel.org>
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
Date: Sun, 20 Dec 2026 18:11:26 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mmc: pxamci: removing pxamci_data_done() hangs host on TX DMA
  error
- [Medium] mmc: pxamci: unlocked data->error read races with
  pxamci_dma_irq() on RT
--

commit ff59fab400d6b4f6979b463d35cef7edcfc298de
Author: Sasha Levin <sashal@kernel.org>

mmc: pxamci: do not complete the request from the DMA callback

This commit removes the pxamci_data_done() call from the error branch of
pxamci_dma_irq() so that only host->data->error is set to -EIO and request
completion is left to the controller interrupt.

> diff --git a/drivers/mmc/host/pxamci.c b/drivers/mmc/host/pxamci.c
> index 2d94844b7c762..cf860688c46c8 100644
> --- a/drivers/mmc/host/pxamci.c
> +++ b/drivers/mmc/host/pxamci.c
> @@ -549,7 +549,6 @@ static void pxamci_dma_irq(void *param)
>  		pr_err("%s: DMA error on %s channel\n", mmc_hostname(host->mmc),
>  			host->data->flags & MMC_DATA_READ ? "rx" : "tx");
>  		host->data->error =3D -EIO;
> -		pxamci_data_done(host, 0);
>  	}
> =20
>  out_unlock:

[Severity: Medium]
Can removing pxamci_data_done() here hang the MMC host and leak the DMA
mapping on a real TX DMA error?

In drivers/dma/pxa_dma.c, if pxad_chan_handler() sees PXA_DCSR_BUSERR
alongside a completed descriptor, it calls vchan_cookie_complete(), records
chan->bus_error, and disables the DMA phy.  pxamci_dma_irq() then observes
DMA_ERROR, skips writing BUF_PART_FULL to MMC_PRTBUF, sets
host->data->error =3D -EIO, and returns.

Because PXA MMC hardware only has a read data timeout (MMC_RDTO) and no
write timeout, and pxamci has no software timeout timer, DATA_TRAN_DONE
will never fire if TX DMA stopped short or a partial FIFO flush was
skipped.  pxamci_data_done() is the only completion and dma_unmap_sg()
path, so mmc_wait_for_req_done() hangs indefinitely and the scatterlist
stays mapped.

[Severity: Medium]
On CONFIG_PREEMPT_RT, can pxamci_data_done() race with
host->data->error =3D -EIO here and complete the request with contradictory
status?

pxamci_dma_irq (softirq)            pxamci_irq (irq thread)
spin_lock_irqsave(&host->lock)
                                    <preempts on DATA_TRAN_DONE>
                                    pxamci_data_done()
                                      if (!data->error)  /* sees 0 */
                                        data->bytes_xfered =3D full
                                      pxamci_disable_irq()
                                        spin_lock(&host->lock)  <-- blocks
host->data->error =3D -EIO
spin_unlock_irqrestore(&host->lock)
                                        ...
                                      pxamci_finish_request()  <-- torn sta=
te

pxamci_data_done() checks data->error and sets data->bytes_xfered before
pxamci_disable_irq() acquires host->lock, so the request can finish with
both data->error =3D=3D -EIO and a full data->bytes_xfered.  Protecting the
data->error check and bytes_xfered assignment with host->lock would keep
them consistent.

In addition, pxamci_setup_data() assigns host->data without host->lock well
before updating host->dma_cookie, leaving a window where a delayed
pxamci_dma_irq() pairs the new host->data with the previous request's
cookie.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220175620.3713=
638-1-sashal@kernel.org?part=3D1
