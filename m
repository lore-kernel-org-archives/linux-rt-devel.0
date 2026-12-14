Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275713;
	b=JEil+A6E92hvt4GgGEkfsXROaRv/XHZYMLxU6x1Aa76ZywU1iZCNG4THNup16lDAog3y
	 UO/ltmwVQyaHrRr1o+1bOOuvh2B1KQJyCqBcY6jlF2WauDOegxZ3rR4xfzWj8KNnao6e4
	 eYUEyifwyDiOmy9NWZA8e/pT5AsF7ZlYHvfjJY3qVQWRHxiBkRl2w1Pfpc3RQgPLONd2h
	 iMC1zp7Dd2G205YwLVWwbU0QY8MSCIlglnKyZCKh2Sb7EQ2LE45jTungTeCA4lnqqObUw
	 w3yXs0ihvq46MAncM4XuMdAGn8WFBwl+j7BvfDqUyEZqfDo5AN5/je8GDasTsxpKk4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275713;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xnNesV0ivHYy69e78Y9/GLpKv7wWMaff3UFLGmG9OSU=;
	b=Xsv+utlOmAK5UT0EBE/izB3LStZOLhvLIU3V/9iADgdsBRmc0JQKe1vkRwOQTz9CCl7W
	 k7cPTQxMBcwV1wQmknnKyt2Or7JEEOForkFnX5lyYtfFXLSv9qqYIDxL/HgNejmvZw+0s
	 IuteJAz6RC8xOTo0daFSSJXti0iQTxnZA2SziN+MOzdBiyARAv3bXmA3ctsM+2Icl4Vmx
	 tMjcf7+8GC17VkGWF5bF3IqT51LRm/rmKkXudCsWhirmL9a/+BezOO8QBHg8+8QBJwETl
	 5MJH/DJ2Ag0Ef/Bf3W1EQXx7FZ578F8/p8WvYngPbSPfqYi90ajBnMasFqa0ysgv1VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZdK9GggN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA6B5606A31D;
	Mon, 14 Dec 2026 19:15:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZdK9GggN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 216211F01807;
	Mon, 14 Dec 2026 19:15:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797275712;
	bh=xnNesV0ivHYy69e78Y9/GLpKv7wWMaff3UFLGmG9OSU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZdK9GggN1zzBChmu8p4FzKIvZFl2kaboZriUpFckeKZOLl+iIq+/Nl4ewPoKQAkqc
	 hiRLyCH/VdjbPdNzHjrmAtm5s9aqjIJLVdxz3xf7yxj7ZmNDVXR2tr5MXn8Pso2PQ7
	 sfvcM5LNyk8ZMNJpNFAJzY2LhokVfrF464JjIScZrFnmHm9fanjxzhfMMELqU4t9SH
	 TxnFsM4CNFwwV9vrzzt4FN0Ai4IIvRSpKkbc5fHULihW+E1iSJL9tUtkBZ8iiXHmkk
	 vXF7R39YPwiRstLplc1lTgMGg5dCJPZ4msSpQPXkCtDQ2pCRMWRWv1v0eErYH31iE8
	 R4ztWOCK+b83A==
Message-ID: <sashiko-outbox-269343@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 12/16] net: ipa: add support for IPA v2
 microcontroller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nickolay Goppen" <setotau@mainlining.org>
Cc: dmaengine@vger.kernel.org, devicetree@vger.kernel.org, linux-rt-devel@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261213-qcom-ipa2-support-v3-12-1f3397d83fa1@mainlining.org>
References: <20261213-qcom-ipa2-support-v3-0-1f3397d83fa1@mainlining.org>
 <20261213-qcom-ipa2-support-v3-12-1f3397d83fa1@mainlining.org>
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
Date: Mon, 14 Dec 2026 19:15:11 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] net: ipa: ipa_uc_check_ready() stalls QMI handshake on IPA
  v3.0+
- [Medium] net: ipa: unsynchronized uc_loaded/uc_powered race leaks
  runtime PM ref
- [Medium] net: ipa: lockless ipa_qmi_ready() races on normal boot and
  ipa_server_bye()
- [Low] net: ipa: ipa_uc_check_ready() exported without static or
  IRQ-mask doc
--

commit 84560bd76c933d0ae7b1ef37410c9ae17dab4de7
Author: Nickolay Goppen <setotau@mainlining.org>

net: ipa: add support for IPA v2 microcontroller

This commit adds the IPA v2.x shared-memory layout for the microcontroller,
signals QMI readiness from the microcontroller response handler, recovers
pre-probe INIT_COMPLETED responses during ipa_uc_config(), and quiesces
microcontroller interrupts on teardown.

> diff --git a/drivers/net/ipa/ipa_qmi.c b/drivers/net/ipa/ipa_qmi.c
> index a8565f4ced645..6d01c6d10ad55 100644
> --- a/drivers/net/ipa/ipa_qmi.c
> +++ b/drivers/net/ipa/ipa_qmi.c
> @@ -148,6 +148,15 @@ static void ipa_qmi_indication(struct ipa_qmi *ipa_q=
mi)
>   * with the AP sending the modem an INIT_DRIVER request.  Within
>   * that request, the uc_loaded flag will be zero (false) for an
>   * initial boot, non-zero (true) for a subsequent (SSR) boot.
> + *
> + * Concurrency: the handshake flags are plain bools updated from
> + * several contexts without a lock; each setter stores its flag with
> + * smp_store_mb() before checking them all, so concurrent setters
> + * cannot both miss a flag on a weakly ordered CPU.  The remaining
> + * races are bounded - racing the clears in ipa_server_bye() can at
> + * worst start the modem after it went down or send the indication
> + * twice.  A lock would have to be held across ipa_modem_start() and
> + * the data-format negotiation, which the QMI workqueues also reach.
>   */
>  static void ipa_qmi_ready(struct ipa_qmi *ipa_qmi)
>  {

[Severity: Medium]
Can calling ipa_qmi_ready() locklessly from ipa_isr_thread() corrupt the
QMI handshake state on IPA v2.x?

CPU0 (ipa_isr_thread)             CPU1 (server_handle.wq)
ipa_qmi_signal_uc_loaded()
  ipa_qmi_ready()
    ipa_server_init_complete()
      qmi_send_indication()
                                  ipa_server_bye()
                                    ipa_qmi->modem_ready =3D false
                                    ipa_qmi->indication_requested =3D false
                                    ipa_qmi->indication_sent =3D false
      ipa_qmi->indication_sent =3D true  <-- overwrites clear

Leaving indication_sent stale as true across a modem reset causes
ipa_qmi_indication() to skip sending INIT_COMPLETE on the next boot.  The
same race can also clear initial_boot prematurely or call ipa_modem_start()
after the modem has gone down.

Even on a normal initial boot without ipa_server_bye(), two concurrent
callers entering ipa_qmi_ready() can both see indication_sent as false and
send duplicate INIT_COMPLETE indications, alongside unmarked data races on
the handshake flags.  The comment also overstates the locking requirement:
a lock only needs to serialize the flag transitions and claim the
indication/start steps, not stay held across ipa_modem_start().

> diff --git a/drivers/net/ipa/ipa_uc.c b/drivers/net/ipa/ipa_uc.c
> index dc7e92f2a4fbb..73e576d47e392 100644
> --- a/drivers/net/ipa/ipa_uc.c
> +++ b/drivers/net/ipa/ipa_uc.c

[ ... ]

> @@ -153,20 +173,30 @@ static void ipa_uc_response_hdlr(struct ipa *ipa)
>  	 * We can drop the power reference taken in ipa_uc_power() once we
>  	 * know the microcontroller has finished its initialization.
>  	 */
> -	switch (shared->response) {
> +	switch (response) {
>  	case IPA_UC_RESPONSE_INIT_COMPLETED:
> -		if (ipa->uc_powered) {
> -			ipa->uc_loaded =3D true;
> -			ipa_power_retention(ipa, true);
> +		if (ipa->uc_loaded)
> +			break;
> +		/* The modem can boot (and load the microcontroller) before
> +		 * this driver probes, in which case no SSR "before powerup"
> +		 * event has set uc_powered.  The uC-ready signal is what
> +		 * completes the IPA QMI handshake on v2.x, so accept it
> +		 * regardless, and only drop the power reference if we
> +		 * actually took one.
> +		 */
> +		if (!ipa->uc_powered)
> +			dev_dbg(dev, "uC ready before modem powerup event\n");
> +		else
>  			(void)pm_runtime_put_autosuspend(dev);
> -			ipa->uc_powered =3D false;
> -		} else {
> -			dev_warn(dev, "unexpected init_completed response\n");
> -		}
> +		ipa->uc_powered =3D false;
> +		ipa->uc_loaded =3D true;
> +		ipa_power_retention(ipa, true);
> +		dev_dbg(dev, "microcontroller ready; signalling QMI\n");
> +		ipa_qmi_signal_uc_loaded(ipa);
>  		break;

[Severity: Medium]
Can an unsynchronized race between ipa_uc_response_hdlr() and
ipa_uc_power() leak the proxy runtime PM reference?

CPU0 (ipa_isr_thread)             CPU1 (SSR notifier)
ipa_uc_response_hdlr()            ipa_uc_power()
                                    if (ipa->uc_loaded) /* false */
                                    pm_runtime_get_sync(dev)
  if (!ipa->uc_powered) /* true */
                                    ipa->uc_powered =3D true
  ipa->uc_powered =3D false           <-- overwrites true, PM ref leaked
  ipa->uc_loaded =3D true

Because ipa->uc_powered =3D false runs outside the else branch, it can
overwrite the true written by ipa_uc_power() without calling
pm_runtime_put_autosuspend().  ipa_uc_deconfig() then sees !ipa->uc_powered
and skips the put as well, permanently leaking the runtime PM reference.

In the other ordering, where ipa_uc_power() returns from
pm_runtime_get_sync() after uc_loaded is already true, the reference leaks
until driver removal because subsequent INIT_COMPLETED responses exit
early.  Serializing uc_loaded and uc_powered updates between both contexts
would also remove the unmarked data races on those fields.

[ ... ]

> @@ -180,11 +210,41 @@ void ipa_uc_interrupt_handler(struct ipa *ipa, enum=
 ipa_irq_id irq_id)
>  		ipa_uc_response_hdlr(ipa);
>  }
> =20
> +/* Pick up a uC INIT_COMPLETED response that arrived before this driver
> + * enabled its interrupt (for example, the modem booted long before ipa.=
ko
> + * was loaded).  The response stays in the shared area until the AP writ=
es
> + * a new command, so it can be recovered here.
> + */
> +void ipa_uc_check_ready(struct ipa *ipa)
> +{
> +	if (UC_FIELD(ipa, response) !=3D IPA_UC_RESPONSE_INIT_COMPLETED)
> +		return;
> +
> +	/* Run the normal response handler, which deals with the power
> +	 * reference, the uc_loaded flag and signalling the QMI layer.
> +	 */
> +	ipa_uc_response_hdlr(ipa);
> +}
> +
>  /* Configure the IPA microcontroller subsystem */
>  void ipa_uc_config(struct ipa *ipa)
>  {
>  	ipa->uc_powered =3D false;
>  	ipa->uc_loaded =3D false;
> +
> +	/*
> +	 * The uC may have signalled INIT_COMPLETED before this driver
> +	 * enabled its interrupt; recover that now, while the UC interrupts
> +	 * are still masked.  This also keeps the response handler
> +	 * single-threaded: it is otherwise reachable only from the
> +	 * (single-threaded) ISR, and a concurrent call could drop the
> +	 * proxy power reference twice.  The recovery must run before the
> +	 * QMI setup: the service lookup there can immediately trigger the
> +	 * INIT_DRIVER request, which must see the up-to-date uc_loaded
> +	 * flag.
> +	 */
> +	ipa_uc_check_ready(ipa);
> +
>  	ipa_interrupt_enable(ipa, IPA_IRQ_UC_0);
>  	ipa_interrupt_enable(ipa, IPA_IRQ_UC_1);
>  }

[Severity: High]
Can calling ipa_uc_check_ready() unconditionally in ipa_uc_config()
permanently stall the QMI handshake on IPA v3.0+?

When the modem has already booted and loaded the microcontroller before
ipa.ko probes (or across driver unbind/rebind), UC_FIELD(ipa, response)
still holds IPA_UC_RESPONSE_INIT_COMPLETED.  ipa_uc_check_ready() calls
ipa_uc_response_hdlr(), which sets ipa->uc_loaded =3D true on all versions,
but ipa_qmi_signal_uc_loaded() returns early for ipa->version >
IPA_VERSION_2_6L without setting ipa_qmi->uc_ready.

Later, init_modem_driver_req() sends req.skip_uc_load =3D 1 because
ipa->uc_loaded is true, so the modem skips loading the microcontroller and
never sends DRIVER_INIT_COMPLETE.  Since ipa_server_driver_init_complete()
is the only path setting ipa_qmi->uc_ready on IPA v3.0+, ipa_qmi_ready()
stays blocked forever and rmnet_ipa0 is never registered.

> diff --git a/drivers/net/ipa/ipa_uc.h b/drivers/net/ipa/ipa_uc.h
> index 12997ecf5faae..5d0c875be7c26 100644
> --- a/drivers/net/ipa/ipa_uc.h
> +++ b/drivers/net/ipa/ipa_uc.h
> @@ -41,6 +41,17 @@ void ipa_uc_deconfig(struct ipa *ipa);
>   */
>  void ipa_uc_power(struct ipa *ipa);
> =20
> +/**
> + * ipa_uc_check_ready() - Recover a missed uC INIT_COMPLETED response
> + * @ipa:	IPA pointer
> + *
> + * If the modem (and its IPA microcontroller) started before this driver
> + * registered its interrupt handler, the INIT_COMPLETED response from the
> + * microcontroller can be missed.  The response remains readable in the
> + * microcontroller shared area, so look for it there.
> + */
> +void ipa_uc_check_ready(struct ipa *ipa);
> +

[Severity: Low]
Should ipa_uc_check_ready() be static to drivers/net/ipa/ipa_uc.c rather
than exported in ipa_uc.h?

Its only caller is ipa_uc_config() in the same file, and as the comment
there notes, it must only run while IPA_IRQ_UC_0 and IPA_IRQ_UC_1 are
masked to keep ipa_uc_response_hdlr() single-threaded against the ISR.
Making it static enforces that locally; if it is meant to be called from
other files, the kernel-doc here should state that precondition.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-qcom-ipa2-=
support-v3-0-1f3397d83fa1@mainlining.org?part=3D12
