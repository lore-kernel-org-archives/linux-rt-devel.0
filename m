Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275712;
	b=0ZpJ+3/Uz82i2HJctOTbOxm39ri0OkFNTK6Q/XIUxsr56DRrEYkHc4iiRstXqjZ2PNvB
	 Kl9pa9e5mZMB1FOIQpWuo3a+w9tYQ1X9AqMqAtbuZr6x4aEUHaoli9+iXId+wb9mCTT8l
	 wXnRZWDRElcmeuOjEVLv/AYtnpjF4oCqLPrWSYw9JS0fNEn7027zxAMhz7nNxykKXZP6g
	 Mxzkav/KZ6Tv03+PQI1wEyCas7furZtj+30HvGiEKYs9ZMaPOw84940yhsTT8zoDMFtGe
	 deJerjsNZWVUXlaYtK0PfxNdX/wsGjTFK8j9sW5hrYS5qv8rA2A6130/Y/057ODXyog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275712;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HbJOLmtih7bCSqg1oRk4sGChF40kGGMlVGTJz8fyWRo=;
	b=QHrf82Uzj5UHE1QLNvBmqsKzOSzSjbePVaATRG0R/15HhPWkj0VqD4q13HMGKkNTTbJh
	 4bGCZdl7bUkNQyqqUI4ZzReaARtIQF2OE6Y/+kDMU0zaCEWG+E+I5xB4n06Iuil5chNFZ
	 r0Y3pJ4bqBveMCqxmB99zV8TIkALg6H9z10CSkHkzzQIt87749KIDCdq3/LQmbSiwPk7I
	 wWJ8JhKAcX2Ph1eGbNqoirn4Am0iTFUiNGIl214ayjgSS7mzqxTv3nLuX37V1YVBtVLiX
	 1VPbw7aSOo5V67WQfCXa7itHQXWSTCXd8iCKk1EsV9LoZ4BfU538iImSosKaDNOFLtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ksUfBFhJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AD26606A693;
	Mon, 14 Dec 2026 19:15:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ksUfBFhJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A83641F01803;
	Mon, 14 Dec 2026 19:15:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797275711;
	bh=HbJOLmtih7bCSqg1oRk4sGChF40kGGMlVGTJz8fyWRo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ksUfBFhJysSxn/8uAmbSzaJJ34Pr4Crd5ZG8YI/xSFL8MT/R/2Lftnkt+5rCAJiR/
	 xoJOHRAkY/XZ5pfgV+APXNUKaXkTuipRwt6H5a6LQhkh9WdZ/l9kI1F1u7MBxx+Z9c
	 40b4CqCj6wqv9VkhuLDLvM7CwznjFOUVNkUHxfHhc/mrzo5NuwN5233mEYfOWUXKa1
	 60TvxOF700g+/ExdC1xYezuBQQF/7rzykkBxNUG57OzVLHVt9J743a4oVJv2SP0lgz
	 7uFAC/fUFD/Xi2TiaYj55pfOOYUjj3b4tcyvjJt6WMSgncxtEZjvPRKCVtiJNnNYwS
	 NuR2+XvEzM81A==
Message-ID: <sashiko-outbox-269342@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 11/16] net: ipa: add support for IPA v2.x in the
 driver's QMI interface
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nickolay Goppen" <setotau@mainlining.org>
Cc: dmaengine@vger.kernel.org, devicetree@vger.kernel.org, linux-rt-devel@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261213-qcom-ipa2-support-v3-11-1f3397d83fa1@mainlining.org>
References: <20261213-qcom-ipa2-support-v3-0-1f3397d83fa1@mainlining.org>
 <20261213-qcom-ipa2-support-v3-11-1f3397d83fa1@mainlining.org>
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
Date: Mon, 14 Dec 2026 19:15:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net: ipa: lockless smp_store_mb() QMI handshake flags lack
  mutual exclusion
--

commit 2ba1d0db9f97c10dbe8c60dc3aecd9a7d32de10f
Author: Nickolay Goppen <setotau@mainlining.org>

net: ipa: add support for IPA v2.x in the driver's QMI interface

This commit adds ipa_qmi_signal_uc_loaded() so IPA v2.x can mark the
microcontroller ready from the UC interrupt handler, converts the QMI
handshake flag stores to smp_store_mb(), and reports the ZIP table
location in the INIT_DRIVER request when present.

> diff --git a/drivers/net/ipa/ipa_qmi.c b/drivers/net/ipa/ipa_qmi.c
> index 445d79a70979c..a8565f4ced645 100644
> --- a/drivers/net/ipa/ipa_qmi.c
> +++ b/drivers/net/ipa/ipa_qmi.c

[ ... ]

> @@ -844,6 +852,23 @@ int ipa_qmi_setup(struct ipa *ipa)
>  	return ret;
>  }
> =20
> +/* With IPA v2.x the modem is not required to send a DRIVER_INIT_COMPLETE
> + * request to the AP.  We start operation as soon as the
> + * IPA_UC_RESPONSE_INIT_COMPLETED interrupt is triggered.
> + */
> +void ipa_qmi_signal_uc_loaded(struct ipa *ipa)
> +{
> +	struct ipa_qmi *ipa_qmi =3D &ipa->qmi;
> +
> +	/* This is needed only on IPA v2.x */
> +	if (ipa->version > IPA_VERSION_2_6L)
> +		return;
> +
> +	/* Order the store against concurrent setters */
> +	smp_store_mb(ipa_qmi->uc_ready, true);
> +	ipa_qmi_ready(ipa_qmi);
> +}
> +
>  /* Tear down IPA QMI handles */
>  void ipa_qmi_teardown(struct ipa *ipa)
>  {

[Severity: Medium]
Is smp_store_mb() enough to protect the QMI handshake state machine across
ipa_qmi_ready() and ipa_server_bye()?

smp_store_mb() orders each setter's store against its subsequent reads,
but provides no mutual exclusion.  Two concurrent callers (such as
ipa_qmi_signal_uc_loaded() and ipa_server_indication_register()) can both
pass ipa_qmi_indication() and send duplicate IPA_QMI_INIT_COMPLETE messages.

Concurrent modem SSR can also corrupt the handshake state:

ipa_isr_thread                    server_handle.wq
ipa_qmi_signal_uc_loaded()
  smp_store_mb(uc_ready, true)
  ipa_qmi_ready()
    ipa_qmi_indication()
      ipa_server_init_complete()
        ipa_qmi_modem_sq_get()
        qmi_send_indication()
                                  ipa_server_bye()
                                    modem_ready =3D false
                                    indication_requested =3D false
                                    indication_sent =3D false
        indication_sent =3D true    <-- overwrites reset
    initial_boot =3D false
    ipa_modem_start()             <-- starts crashed modem

Leaving indication_sent stuck true causes the next SSR boot to skip
IPA_QMI_INIT_COMPLETE, and ipa_modem_start() runs against a crashed modem.
The same race in ipa_client_init_driver_work() can leave modem_ready stuck
true, and the plain reads and writes of these flags are data races.

Since server_handle.wq, system_wq, and ipa_isr_thread all run in sleepable
context and ipa_modem_start() does not call back into QMI, a mutex in
struct ipa_qmi guarding the handshake flags and ipa_server_bye() resets
(dropped before ipa_modem_start()) would eliminate these races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-qcom-ipa2-=
support-v3-0-1f3397d83fa1@mainlining.org?part=3D11
