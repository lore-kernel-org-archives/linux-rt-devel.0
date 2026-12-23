Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798037070;
	b=jWOBZLTgNbx9/Pqbn/ZIyGL4qyR//iwPqOXFqpSHTawUMlBSwxnY052F/9UdbcEbnWWj
	 h5ZxtiDw+FGOj5DLOBUxSvWgtfD7ZInFR5je2hK7QOh1ln2WXMkshZzFXvoeghOASHUUG
	 3EM60uD6XnBexXpzvi0oJfqVRZDuzm+hsKCxsF2YHYoMHXxwUO7R+LivADNHRBcp8D1Hf
	 b/Myqc/C0gpiAaW6pN3XZt9jQKKfIwYUPemtvhEd7IeOYQwLW1TFXD46IOeJfTXlPx9Dc
	 1cvEFpqbMN21Aq6hnQtrPnnVqh/WwC7SpfR43ZdSaTwknV5hLknVTLggp/JXbUYh7Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798037070;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tcQ/yK6C7q75l8K3xC8aw+2UTsmrdNLbRBQNbAxigvw=;
	b=bCYKxo9MwmB/JoNTE7/b9smkrl/nbqiWxm03FDVecVg6V7yjR0OL401wC4rEMsTZt18C
	 E+2fSTJqIbmtX/y3jHRHUreruNEm62MpJ11X5XRy88QFu5E4mRQD6zsJmeu6dSQ4+ntTL
	 vAlruxh2nMlfG+HlJHGGbYoxGhScId/2a83blz9ynLXnVGqppRhSmcTmoqZqNlUb1hNE4
	 0jXY1ymsA68jLborHeZccM0C+/a5nb+d5MhUVjftXfSErkVJTLRjscqIu/DmTadvepTvq
	 K3/A1TaHfSrlOlD3YvvETnhFQZPTIdCLUOef3tEpYYVZ0yBt7ECG8xCZtKF6DQSjfSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m1zbTItO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBC28606A692;
	Wed, 23 Dec 2026 14:44:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m1zbTItO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECC2F1F00AC4;
	Wed, 23 Dec 2026 14:44:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798037070;
	bh=tcQ/yK6C7q75l8K3xC8aw+2UTsmrdNLbRBQNbAxigvw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=m1zbTItOlLYBLT9kL7pDDpUAsM4fZu1vFHE0IHfCsA6mKqxOZqHDV7Or5+rqUqfsY
	 ue+NJnM65krV3LzAdgZpNLCdbz9WPydu95BT6v5JT04uPLizzftplCLSxS99Ml5EVe
	 QOaD23CEvouEfUNhrHPR1LDRbuWD8E4zJcLOw9YikSMjIB3ZLqIN6jYSiNx5G6q/hC
	 SF07fo9Hs0iuWZ5ny/Wvr0oiWm2tGaMxj2+H9LwwKjJTjbzcfdWDQJwAUPF4GWfxTo
	 NTY9fVaHwdt/bg2ODWBQG8m1g3aqfz90RL0M8KPXRWSWnFLKWvJHrMA1ncJaU2o0KP
	 vW/IuVQo8S1Xw==
Message-ID: <sashiko-outbox-286307@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 12/16] net: ipa: add support for IPA v2
 microcontroller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nickolay Goppen" <setotau@mainlining.org>
Cc: linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org, devicetree@vger.kernel.org, linux-rt-devel@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261222-qcom-ipa2-support-v4-12-ac7b6601260d@mainlining.org>
References: <20261222-qcom-ipa2-support-v4-0-ac7b6601260d@mainlining.org>
 <20261222-qcom-ipa2-support-v4-12-ac7b6601260d@mainlining.org>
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
Date: Wed, 23 Dec 2026 14:44:29 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] net: ipa: ipa_uc_response_hdlr() stalls IPA v3+ QMI handshake
- [Medium] net: ipa: uc_loaded/uc_powered race leaks proxy PM runtime
  reference
- [Medium] net: ipa: lockless ipa_qmi_ready() races with
  ipa_server_bye() and misstates ordering
- [Low] net: ipa: ipa_qmi_ready() comment contradicts barrier and call
  paths
--

commit 016a64105f6677c866b3ce535e692fefa520a11e
Author: Nickolay Goppen <setotau@mainlining.org>

net: ipa: add support for IPA v2 microcontroller

This commit adds the IPA v2.x microcontroller shared memory layout,
signals QMI readiness from ipa_uc_response_hdlr(), recovers missed
INIT_COMPLETED responses during ipa_uc_config(), and quiesces
microcontroller interrupts during teardown.

> diff --git a/drivers/net/ipa/ipa_qmi.c b/drivers/net/ipa/ipa_qmi.c
> index 6d0aeaae4a718..44582c76cc2dd 100644
> --- a/drivers/net/ipa/ipa_qmi.c
> +++ b/drivers/net/ipa/ipa_qmi.c
> @@ -157,6 +157,24 @@ static void ipa_qmi_indication(struct ipa_qmi *ipa_q=
mi)
>   * with the AP sending the modem an INIT_DRIVER request.  Within
>   * that request, the uc_loaded flag will be zero (false) for an
>   * initial boot, non-zero (true) for a subsequent (SSR) boot.
> + *
> + * Concurrency: the handshake flags are plain bools updated from
> + * several contexts (the QMI workqueues, init_driver_work, and the UC
> + * interrupt thread) without a lock.  The setters that raise the
> + * gating flags (modem_ready, uc_ready, indication_requested) store
> + * them with smp_store_mb() and the checks read them with
> + * smp_load_acquire(),
> + * so a setter that observes a flag also sees the state the other
> + * setters left it in.  That is ordering, not exclusion: two setters
> + * racing can each load a stale sibling and return early - the flags
> + * are sticky and a later handshake event re-runs the check - and two
> + * callers that both reach the indication can send it twice, since
> + * indication_sent is a plain check-then-act.  Both races are bounded:
> + * ipa_modem_start() guards itself with a state cmpxchg, the
> + * indication is an idempotent notification, and racing the
> + * ipa_server_bye() clears can at worst start the modem after it went
> + * down.  A lock would have to be held across ipa_modem_start() and
> + * the data-format negotiation, which the QMI workqueues also reach.
>   */
>  static void ipa_qmi_ready(struct ipa_qmi *ipa_qmi)

[Severity: Low]
Does this comment accurately describe the barrier ordering and what
ipa_qmi_ready() calls?

Each gating-flag setter executes smp_store_mb() before ipa_qmi_ready()
reads the sibling flags with smp_load_acquire(), so two racing setters
cannot both observe a stale false value (if both could return early on
the final two events of the handshake, no later event would arrive to
re-run the check).  In addition, ipa_qmi_ready() only calls
ipa_qmi_indication() and ipa_modem_start(); there is no data-format
negotiation in drivers/net/ipa/.

> diff --git a/drivers/net/ipa/ipa_uc.c b/drivers/net/ipa/ipa_uc.c
> index dc7e92f2a4fbb..c50ec2893a85f 100644
> --- a/drivers/net/ipa/ipa_uc.c
> +++ b/drivers/net/ipa/ipa_uc.c

[ ... ]

> @@ -153,20 +173,33 @@ static void ipa_uc_response_hdlr(struct ipa *ipa)
>  	 * We can drop the power reference taken in ipa_uc_power() once we
>  	 * know the microcontroller has finished its initialization.
>  	 */
> -	switch (shared->response) {
> +	switch (response) {
>  	case IPA_UC_RESPONSE_INIT_COMPLETED:
> +		if (ipa->uc_loaded)
> +			break;
> +		/* The modem can boot (and load the microcontroller) before
> +		 * this driver probes, in which case no SSR "before powerup"
> +		 * event has set uc_powered.  The uC-ready signal is what
> +		 * completes the IPA QMI handshake on v2.x, so accept it
> +		 * regardless.  Drop the power reference and clear
> +		 * uc_powered only together: clearing unconditionally could
> +		 * overwrite a concurrent ipa_uc_power() store, hiding its
> +		 * reference from ipa_uc_deconfig().
> +		 */
>  		if (ipa->uc_powered) {
> -			ipa->uc_loaded =3D true;
> -			ipa_power_retention(ipa, true);
>  			(void)pm_runtime_put_autosuspend(dev);
>  			ipa->uc_powered =3D false;
>  		} else {
> -			dev_warn(dev, "unexpected init_completed response\n");
> +			dev_dbg(dev, "uC ready before modem powerup event\n");
>  		}
> +		ipa->uc_loaded =3D true;
> +		ipa_power_retention(ipa, true);

[Severity: High]
Can setting ipa->uc_loaded =3D true when !ipa->uc_powered stall the QMI
handshake on IPA v3+?

ipa_uc_config() enables IPA_IRQ_UC_1 before ipa_modem_config() registers
the SSR notifier, and ipa_interrupt_config() masks IPA_IRQ_EN without
clearing latched status bits in IPA_IRQ_CLR.  If a stale or pre-SSR
INIT_COMPLETED interrupt fires on IPA v3+ while ipa->uc_powered is false,
ipa_uc_response_hdlr() now sets ipa->uc_loaded =3D true, whereas
ipa_qmi_signal_uc_loaded() returns early on v3+ without setting
ipa_qmi->uc_ready.

init_modem_driver_req() then sends skip_uc_load =3D 1 in INIT_DRIVER, so
the modem skips loading the microcontroller and never sends the one-shot
DRIVER_INIT_COMPLETE request, leaving ipa_qmi->uc_ready false forever and
preventing rmnet_ipa0 from coming up.  Restricting the !ipa->uc_powered
acceptance to IPA v2.x (matching ipa_uc_check_ready() and
ipa_qmi_signal_uc_loaded()) avoids this regression.

> +		dev_dbg(dev, "microcontroller ready; signalling QMI\n");
> +		ipa_qmi_signal_uc_loaded(ipa);

[Severity: Medium]
Can calling ipa_qmi_signal_uc_loaded() from ipa_isr_thread() race with
ipa_server_bye() and leave ipa_qmi->indication_sent stuck true across a
modem reboot?

Previously, uc_ready, indication_requested, and the resets in
ipa_server_bye() were serialized on server_handle.wq.  With
ipa_isr_thread() now entering ipa_qmi_ready() without holding
modem_sq_lock, it can overwrite the reset of indication_sent:

CPU0 (ipa_isr_thread)               CPU1 (server_handle.wq)
ipa_uc_response_hdlr()
  ipa_qmi_signal_uc_loaded()
    ipa_qmi_ready()
      ipa_server_init_complete()
        ipa_qmi_modem_sq_get(...)
        qmi_send_indication(...)
                                    ipa_server_bye()
                                      mutex_lock(&modem_sq_lock)
                                      modem_ready =3D false
                                      indication_requested =3D false
                                      indication_sent =3D false
                                      mutex_unlock(&modem_sq_lock)
        indication_sent =3D true  <-- overwrites reset

On the next modem boot, ipa_qmi_indication() sees indication_sent as true
and skips sending IPA_QMI_INIT_COMPLETE.  The same race can also clear
initial_boot prematurely, call ipa_modem_start() after the modem went
down, or send duplicate INIT_COMPLETE indications during normal boot, and
leaves unmarked data races on the handshake flags.

Protecting the handshake flag transitions with a small lock and releasing
it before ipa_modem_start() avoids these races.

[ ... ]

> @@ -214,6 +296,15 @@ void ipa_uc_power(struct ipa *ipa)
> =20
>  	if (already)
>  		return;
> +
> +	/* If the microcontroller is already loaded, the INIT_DRIVER
> +	 * request will tell the modem to skip the uC load, so no
> +	 * INIT_COMPLETED response - and thus no drop of this reference -
> +	 * will follow; don't take one.
> +	 */
> +	if (ipa->uc_loaded)
> +		return;
> +
>  	already =3D true;		/* Only do this on first boot */
> =20
>  	/* This power reference dropped in ipa_uc_response_hdlr() above */

[Severity: Medium]
Can an unlocked race between ipa_uc_power() and ipa_uc_response_hdlr()
leak the proxy runtime PM reference until driver removal?

ipa_uc_power() runs from the remoteproc SSR notifier (ipa_modem_notify())
without a lock shared with ipa_isr_thread(), and sleeps inside
pm_runtime_get_sync() between checking ipa->uc_loaded and setting
ipa->uc_powered:

CPU0 (SSR notifier)                 CPU1 (ipa_isr_thread)
ipa_uc_power()
  if (ipa->uc_loaded) /* false */
  already =3D true
  pm_runtime_get_sync(dev)
                                    ipa_uc_response_hdlr()
                                      if (ipa->uc_loaded) /* false */
                                      if (ipa->uc_powered) /* false */
                                      ipa->uc_loaded =3D true
  ipa->uc_powered =3D true  <-- PM ref never dropped

Once ipa->uc_loaded is true, later INIT_COMPLETED interrupts return early
and INIT_DRIVER sends skip_uc_load =3D 1, so nothing drops this runtime PM
reference until ipa_uc_deconfig(), keeping IPA from runtime-suspending.
Serializing the uc_loaded and uc_powered state transitions with a mutex
avoids both the leak and the data races on those flags.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-qcom-ipa2-=
support-v4-0-ac7b6601260d@mainlining.org?part=3D12
