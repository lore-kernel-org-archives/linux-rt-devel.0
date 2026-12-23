Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798037069;
	b=1XQ6OqP0WYD+pgiJ6Fa9dBVjItlJggd3CVmqAizWLiUvsqXYaytN4KO3eL9iTXLj9LAT
	 WG1gUNvJn7dUcHTHsaw2A0xkdQa1dzQgsQpv8aXm2RnV7j9ODs8I9LG2Dg3zztEP6JTJL
	 kZi0IrfanutNWeguOJO85Lrzi2TKrK3/H09Db5zWi73RWBuBg25URARJcALElHiu6cRi9
	 T0n3O5d+8OrMkA9NNu6z6iaMQ0YrMTNIrto5pEnUWgffLnu4tPtVFtsbFPNHi3Ff6PFRj
	 II70MLWqs5LuyQEoXKC/y++XPcAJujL32hb27gMkCUMv/SYy7ZvrAy/WvMIwjsDGsPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798037069;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=o9StFDDRKGumLRuWkVDMOFGa8AMPXcRgrfnAipPJ1Us=;
	b=zXgLblU0PSmkVPh5od4mxbtvbw2PQpgWNK/mfaUw6fslXBIRl7c5jrN+IMWQTzkvXqWx
	 Q5HpFwDZJ/Ic9LKsvBn9z5CIQekAn3/lqcQirJ6+SoVgGrePKvLwFt1QxOy89DXObN4xE
	 M+esP9Xo+pX1Q+ylyemwm2BqgI/Qor05wnU0eVEg1g3HvzPbHFaBhqwqsmcDF8Psmr1gR
	 TczqPg5E2qn4QcygScN/xx7JISOsAKGc69hwBjbV8gZwuLjO0JHYfGFFf9sXRgQtAu3uE
	 NTFgVtYey0PbeXQUpe4OXzuvrPeF4se/MMBaWNc/jiWYFsTG7YGRAHLlqFoHnnb2xuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gTg+mFyy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98036606A683;
	Wed, 23 Dec 2026 14:44:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gTg+mFyy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 05B941F000DE;
	Wed, 23 Dec 2026 14:44:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798037069;
	bh=o9StFDDRKGumLRuWkVDMOFGa8AMPXcRgrfnAipPJ1Us=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gTg+mFyyY7WZoovzqSN2ADMBgM1FeLxmpgxkzW6U7RI4q/0x7fQtjNP/mv0M6fGJ+
	 fN3185P6QYaRHaxRPLkmwAzG4NujrCBwO7BZCmem7f+jKFV9KLK5cTo9VDMfaEwb+H
	 qjVPiT0fsvCB1sAOgDlapjrCtJ8zuIyUaWcQova/yjH/nNmTp/We6T40p8yi5OzeNt
	 40yAx1drG7LeJZrNcKzp2/dcCGfgIVbAcZEdX37DyvFRLC08ED/X3xcSNM+X+7ZMGC
	 ptKn+smTIxeYTFrSYAbR7opOPg3OHMXR8aW6CyveFIV9ZMY6hzLvL8ASVhJTxg7fTk
	 NrurAwUOUxgyw==
Message-ID: <sashiko-outbox-286306@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 11/16] net: ipa: add support for IPA v2.x in the
 driver's QMI interface
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nickolay Goppen" <setotau@mainlining.org>
Cc: linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org, devicetree@vger.kernel.org, linux-rt-devel@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261222-qcom-ipa2-support-v4-11-ac7b6601260d@mainlining.org>
References: <20261222-qcom-ipa2-support-v4-0-ac7b6601260d@mainlining.org>
 <20261222-qcom-ipa2-support-v4-11-ac7b6601260d@mainlining.org>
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
Date: Wed, 23 Dec 2026 14:44:27 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net: ipa: lockless QMI handshake flags lack mutual exclusion
--

commit 55181e900d6ad438194a234b31351381421d971c
Author: Nickolay Goppen <setotau@mainlining.org>

net: ipa: add support for IPA v2.x in the driver's QMI interface

This commit adds ipa_qmi_signal_uc_loaded() for IPA v2.x, reports the
IPA_MEM_ZIP region in init_modem_driver_req(), and adds smp_store_mb() and
smp_load_acquire() around the QMI handshake flags.

> diff --git a/drivers/net/ipa/ipa_qmi.c b/drivers/net/ipa/ipa_qmi.c
> index 3831209709934..6d0aeaae4a718 100644
> --- a/drivers/net/ipa/ipa_qmi.c
> +++ b/drivers/net/ipa/ipa_qmi.c
> @@ -140,7 +140,7 @@ static void ipa_server_init_complete(struct ipa_qmi *=
ipa_qmi)
>  /* If requested (and not already sent) send the INIT_COMPLETE indication=
 */
>  static void ipa_qmi_indication(struct ipa_qmi *ipa_qmi)
>  {
> -	if (!ipa_qmi->indication_requested)
> +	if (!smp_load_acquire(&ipa_qmi->indication_requested))
>  		return;
> =20
>  	if (ipa_qmi->indication_sent)
> @@ -164,7 +164,8 @@ static void ipa_qmi_ready(struct ipa_qmi *ipa_qmi)
>  	int ret;
> =20
>  	/* We aren't ready until the modem and microcontroller are */
> -	if (!ipa_qmi->modem_ready || !ipa_qmi->uc_ready)
> +	if (!smp_load_acquire(&ipa_qmi->modem_ready) ||
> +	    !smp_load_acquire(&ipa_qmi->uc_ready))
>  		return;
> =20
>  	/* Send the indication message if it was requested */

[Severity: Medium]
Do smp_store_mb() and smp_load_acquire() provide enough synchronization for
the QMI handshake flags now that ipa_qmi_signal_uc_loaded() adds another
concurrent caller of ipa_qmi_ready()?

Memory barriers order flag visibility, but they do not serialize
ipa_qmi_ready(), ipa_qmi_indication(), or ipa_server_init_complete().

Two concurrent callers passing the modem_ready and uc_ready checks can both
see indication_sent as false while qmi_send_indication() sleeps and send
duplicate IPA_QMI_INIT_COMPLETE indications.

ipa_server_bye() also resets modem_ready, indication_requested, and
indication_sent under modem_sq_lock, which neither ipa_qmi_ready() nor the
flag setters hold:

kworker (system_wq)               server_handle.wq
ipa_client_init_driver_work()
  smp_store_mb(modem_ready, true)
  ipa_qmi_ready()
    ipa_qmi_indication()
      ipa_server_init_complete()
        ipa_qmi_modem_sq_get()
        qmi_send_indication()
                                  ipa_server_bye()
                                    mutex_lock(&modem_sq_lock)
                                    modem_ready =3D false
                                    indication_requested =3D false
                                    indication_sent =3D false
                                    mutex_unlock(&modem_sq_lock)
        indication_sent =3D true      <-- overwrites BYE reset

That leaves indication_sent stuck true into the next SSR boot, so the next
handshake skips IPA_QMI_INIT_COMPLETE and stalls.  A similar race can leave
modem_ready stuck true across a modem crash, and the plain accesses to
indication_sent, initial_boot, and the BYE resets are data races.

All callers run in sleepable context (server_handle.wq, system_wq, and the
threaded UC IRQ handler) and ipa_modem_start() does not invoke QMI.  Would
a mutex covering the handshake flags, ipa_server_bye() resets, and
indication transition (released before ipa_modem_start()) fix these races?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-qcom-ipa2-=
support-v4-0-ac7b6601260d@mainlining.org?part=3D11
