Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796291154;
	b=Rp6qFZG0o3xXElsIMBfWWN0fDKrnE9snfvS8BrK/ZrlrpM42xaVFFRuy50WgPFk9A4/z
	 f0aa4draWqdnfPp8uPrY9P88kqzdfd3JXDE4OabVoGvQ5t8R3dY95vIQudr+8bbq6dW4W
	 L3Bkxx2O7SnPNGyPvJD7md3XQnFhZ5X9cFf+MoLHehQ2HGSdqJn2O5ppmhdtnkyC2j0e1
	 d1IbUfA3lbtQXOmM4BSzo/4pVxLaRPxb1ZwcPkn/kTfBUFULefQnbkvLAunv+sID8xHyF
	 Itejio42R1roK6C2Vn4lSHKPyliFQNZRWwOuVlrOOIaICYSYA1IVRukxVC7B3mLhEaA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291154;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=2g1zq2pj/4D4nzouBhwIMU/qQIvpxzjGx5KfTtjCAtA=;
	b=p4wxWiwhDh3YTgobqLc5RPiHp3cuT0LFpBE8mNoHHQQEl4wzfzIuSgX10QrEWx4m0kwh
	 vvqWbC3aIt77jWbEO9zCUrTz6XwX9BGynxuNumfPU+wjZNw28ntrgXfbq3EO9xsH2021U
	 DWXuqLWOpFU5ZEGCpxTuR7KmUbVQbN3cddyDMg+FN9L+UgeQWYrhdJn63kUs1pC6GT0Fm
	 1I/X6W3oEwIcL7WS57RO2fcL4ZNVob7kL5sEIZ92unbQc+hZYjHyKgif3ooJMyyGZla02
	 TcRzgzjn1YeZIHlb/tP7pGH2DsG1Rffg7vgaeosZfOv3PxyJAiHjkUxlUbyt/GtGF1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EAQZkzIe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE7E1606A32D
	for <linux-rt-devel@lists.linux.dev>; Thu,  3 Dec 2026 09:45:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE7E1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EAQZkzIe
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-55c48582654so153605891cf.0
        for <linux-rt-devel@lists.linux.dev>; Thu, 03 Dec 2026 01:45:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796291153; cv=none;
        d=google.com; s=arc-20260327;
        b=m8GU0CKHDUBSz9qP+mPXksbeRbgxv67dRnDktsSVESb2JbCEis4moUvUMuetWIEPbz
         UVRSYfMoPFR7sVgODROB5pf3nNuSOXUQJkDnbdPfQL4FA3YaYzQXmBaows9n86XHg9MW
         p7KtA8GkYlxSD93ztiNgDfIMln73cLdrgwyoCQp23NgeC/FmbZg6OxC1URA6hYTzmAZX
         idSh/EHsjnoqYO5UX7I4D1JHdLDVojvWR+357xKDlJYaJ2CjiTXN0IDL+BT3wEJ2Sh1a
         /r1YU4IClA9EU2p/UlwdH9fwE7RiteoDvStw0mmXDYT2j0AneS0DNZgaFObFz0q+42vD
         Gq6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2g1zq2pj/4D4nzouBhwIMU/qQIvpxzjGx5KfTtjCAtA=;
        fh=owSPTWdG5j/J+ktQiXcXtZBE26AYcRs075uReTDjFb4=;
        b=R04QLLNdeA5xpDpP5WX0lqIpG6FwAQBCtVN1qC7JGuUUqKBtS+hQbOMDXS0XUDWDRO
         wbIPeAqBQ7S9r4QppSPIFD9LKy8sR8pDdkHqx48UpCcIviB2ml2Sto4eyOEVqzr5O8Su
         z4huuq3zwZvwkXtQWgLAPfMY6t9WRbZcl0y3CHN30Jvq/GVY+8yea/g61WFzAwnKjuwg
         XZ87JhoyJfKdy3bcE9ZS/bp8Sf3aOGrV8fWezFqS93FOCu/M55LsLml7uxhTw23aSPLE
         eDURctupFTihHq7uv0cl01Q9IEa2wh1wWpGQUtQWRxafhVVUz+wg7tTj+FYW45JWdEuz
         xjSw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796291153; x=1796895953; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2g1zq2pj/4D4nzouBhwIMU/qQIvpxzjGx5KfTtjCAtA=;
        b=EAQZkzIeXOu7l+t3QgUy10rnGGEIGhzc0YRkcfueKQKstfbRV7zLKUxC2esf8DpR6e
         Z30iSTDxuk5FFq3JTBpXmj85n6Hx570cX6xcNO6W/Y6Hi7PlPt4dhCHva6KAkCmNYpel
         zaPslDl/h7kV2fLyRUs1lziCM+SXMfmM1aLoeKMv+v7T2NOHskMmp/7O/vrduXZZCti4
         7XFHAXMCXBB56ftu8bcXyzr/PrT5TIIPi5S2rwZVpv33IglS1nKXFiw8z16JVoxFR4Lj
         Jx6+DHtwHtIvfh+yKetW1/CKWaNGxZ+na+5ll0Qq+uIMKAqc0XyFlJvrv7GNO3rHpibH
         DfIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796291153; x=1796895953;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2g1zq2pj/4D4nzouBhwIMU/qQIvpxzjGx5KfTtjCAtA=;
        b=QdosZB2bAzA5roidqrTg3K/0MM9q0aSU4MCPngUJKM5ZUp5pSBaxX+ofJu+pOf92pv
         rZVZyDnVnAF6IJgnn9so/aJi0mTRdhUE+0VNwhtBMKWTnw3fFfFutqaD6puo9jHch51M
         yjThJ0AgxAyLU/4GLL9tgg7Y69aYPsOPV4P5i7dYgM5KhnNh/XAJT3b3huVSCKfnXwCR
         hOE65rLTC/8XQTSM8YL/s+OUtWcJvFnrejd5fG/0+goz5JAmC1S/OKduFUPVU9QY/DS+
         /BDDe+FdjL1Fl0lmgKahRwhKwUPq/grnjYsx+AhumAURFfxF4RVKb+xw20t5Blxro9Yo
         CLnw==
X-Forwarded-Encrypted: i=1; AL+hErHpCTNWz2AFQitS15v4Dy/VO7/8PVeqZ1F7L3t2sK1cWlYIoeX7aHL/2JOsYqzl96W1nVF6bIDMiR+Q/2o18A==@lists.linux.dev
X-Gm-Message-State: APuU4Z9ruE2o+cTlL9c163mKG/fK8R4lUOs/pf39LzDARJHzMApG8OCv
	9ImxnwUJnymWjvLHNxY4NRUT1bXB64tWHeHOuCFa0oncOd+e8S6SrQQr6xL9xorquRjM4UjrZ98
	AOgYg/ewu3QoWrCa6qRtBvz+krCNxx68=
X-Gm-Gg: AZFdTZeuGvGmSwnLnKIRsxOooHjvd+voys1IP00ysHy6MLIGKfVEnWnN1Pq7acevr/Q
	563Vs22cmzDqtxJinE4jNG2kXhLdM/O4tH4BVgibVu9zkUqnbeiwqgVM/QjypzWALxsEQxzgziA
	6fbQMUKwiDS2ctkFnUlDCmHKX15cyC58BPC3QftJ1qLUl6VCQL7lVjYXVNsa7oJaQOjnwbdoxcd
	DSnoMxpEjLJedt74wyJty9s3Q4+sUtf3KC/JUmj0vkiL32GNagolIXmQqBNw8IQ0zWpXHeimPYg
	z8l+hxJv1lfynq0u+MxfPkqav05gDzeHQ3HcYfjuSJ6POtoLatRpU7AJSKiUngkyNnR8ahLbzCr
	eEsLGC0bkjvayKnhWpZt+0aQ83e/3E4hR5iogSPEx8reQxmt+9Po2/xCRxw==
X-Received: by 2002:a05:622a:410b:b0:535:157b:ea22 with SMTP id
 d75a77b69052e-55d76ac5e33mr745111681cf.40.1796291152805; Thu, 03 Dec 2026
 01:45:52 -0800 (PST)
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261201091256.3000677-1-zxyan0222@gmail.com> <179628935561.3146.10251855086500360375@kernel.org>
In-Reply-To: <179628935561.3146.10251855086500360375@kernel.org>
From: zhu xin <zxyan0222@gmail.com>
Date: Thu, 3 Dec 2026 17:45:41 +0800
X-Gm-Features: Aa3M54r8u6G-kQmkJtVfDzoOQpZ9jA1LCTsE387cNtID0tL8LCiHG8UbWAWeN5A
Message-ID: <CAP7veT+axfduatj=4VHHNeeGbB=iJ+CL1i4fnJ0UTpkgWPt4KA@mail.gmail.com>
Subject: Re: [PATCH net] net: stmmac: remove STMMAC_DOWN
To: netdev-bot+sashiko@kernel.org
Cc: maxime.chevallier@bootlin.com, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org, 
	andrew+netdev@lunn.ch, Jose.Abreu@synopsys.com, mcoquelin.stm32@gmail.com, 
	alexandre.torgue@foss.st.com, bigeasy@linutronix.de, clrkwllms@kernel.org, 
	rostedt@goodmis.org, ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org, 
	john.fastabend@gmail.com, sdf@fomichev.me, 
	linux-stm32@st-md-mailman.stormreply.com, 
	linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev, 
	bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Thu, Dec 3, 2026 at 5:15=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wrot=
e:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 (1) =C2=B7 Medium: 1 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] A fatal error raised during the reset window can now be
>   consumed and its reset request silently dropped.

This is a known trade-off of removing STMMAC_DOWN.  For a persistent
fault, the next error re-asserts the status and re-queues the service
task, so the device recovers; only a single fault landing exactly in the
narrow request_irq()..clear_bit(STMMAC_SERVICE_SCHED) window would strand
the request, leaving the device down (not a panic) until a link event or
an down/up.

The alternative fixes make it worse: re-checking STMMAC_RESET_REQUESTED
and re-queuing the work (or clearing STMMAC_SERVICE_SCHED before the
reset) turns a persistent fault into back-to-back dev_close()/dev_open()
cycles that hold rtnl_lock across synchronize_net() almost continuously.
The dropped-request window above is a much smaller cost than that.

>
> Pre-existing issues:
> - [High] This problem wasn't introduced by this patch, but it can cause a
>   hang or use-after-free on driver removal.

Since it's orthogonal to the interrupt-storm fix here, I'd rather address
it in a separate patch than fold it into this one.

Thanks,
Zxyan

>
> --
>
> net: stmmac: remove STMMAC_DOWN
>
> This patch removes the STMMAC_DOWN state bit. That bit was only ever set
> inside stmmac_reset_subtask(), around dev_close()/dev_open(). The interru=
pt
> handlers no longer return early during the reset window, and
> stmmac_xdp_xmit() and stmmac_xsk_wakeup() test STMMAC_RESETING instead.
>
> Link: https://lore.kernel.org/netdev/20240327110142.159851-1-cathy.cai@un=
isoc.com/
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/driver=
s/net/ethernet/stmicro/stmmac/stmmac_main.c
> > index a685ce4638f61..7f7be965604e0 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > @@ -337,8 +337,7 @@ static void stmmac_enable_all_queues(struct stmmac_=
priv *priv)
> >
> >  static void stmmac_service_event_schedule(struct stmmac_priv *priv)
> >  {
> > -     if (!test_bit(STMMAC_DOWN, &priv->state) &&
> > -         !test_and_set_bit(STMMAC_SERVICE_SCHED, &priv->state))
> > +     if (!test_and_set_bit(STMMAC_SERVICE_SCHED, &priv->state))
> >               queue_work(priv->wq, &priv->service_task);
> >  }
>
> [Severity: Medium]
> Can a reset request raised during the reset window get lost here?
>
> The commit message says stmmac_service_event_schedule() is "already
> guarded by STMMAC_SERVICE_SCHED". However, that bit stays set for the who=
le
> reset, because stmmac_service_task() clears it only after
> stmmac_reset_subtask() returns:
>
> stmmac_service_task() {
>         stmmac_reset_subtask(priv);
>         clear_bit(STMMAC_SERVICE_SCHED, &priv->state);
> }
>
> With the STMMAC_DOWN early returns gone, stmmac_interrupt(),
> stmmac_safety_interrupt() and (on GMAC4) stmmac_mac_interrupt() ->
> stmmac_dma_err_interrupt() now run normally during that window.
>
> In the dev_open() half, __stmmac_open() re-arms the safety features in
> stmmac_hw_setup(). It then calls phylink_start() and stmmac_request_irq()
> before dev_open() returns.
>
> If an uncorrectable safety error or fatal DMA error fires after the IRQs
> are requested, the handler consumes it. On XGMAC, dwxgmac3_handle_mac_err=
()
> writes the status back to clear it, and then:
>
> stmmac_safety_feat_interrupt()
>   stmmac_global_err()
>     netif_carrier_off(priv->dev);
>     set_bit(STMMAC_RESET_REQUESTED, &priv->state);
>     stmmac_service_event_schedule()
>       test_and_set_bit(STMMAC_SERVICE_SCHED) returns 1, no queue_work()
>
> stmmac_reset_subtask() already consumed STMMAC_RESET_REQUESTED with
> test_and_clear_bit() before dev_close(), and nothing checks it again
> afterwards. The hardware status has been cleared, so the IRQ doesn't fire
> again.
>
> Wouldn't this leave the MAC running after an uncorrectable fault with no
> reset pending? If phylink had already resolved link-up, carrier also stay=
s
> off. dev_watchdog() doesn't call ndo_tx_timeout while carrier is off.
> That means nothing seems to re-queue the service task until a link event
> or an admin down/up.
>
> A narrower form of this race existed before, between
> clear_bit(STMMAC_DOWN) and clear_bit(STMMAC_SERVICE_SCHED). Before this
> patch, though, the handlers did not touch latched errors during the rest
> of the reset window.
>
> Would it help to clear STMMAC_SERVICE_SCHED before calling
> stmmac_reset_subtask()? Alternatively, the service task could check
> STMMAC_RESET_REQUESTED again after clearing STMMAC_SERVICE_SCHED, and
> requeue the work if it is set.
>
> [ ... ]
>
> > @@ -7527,9 +7506,6 @@ static void stmmac_reset_subtask(struct stmmac_pr=
iv *priv)
> >  {
> >       if (!test_and_clear_bit(STMMAC_RESET_REQUESTED, &priv->state))
> >               return;
> > -     if (test_bit(STMMAC_DOWN, &priv->state))
> > -             return;
> > -
> >       netdev_err(priv->dev, "Reset adapter.\n");
> >
> >       rtnl_lock();
> > @@ -7537,10 +7513,8 @@ static void stmmac_reset_subtask(struct stmmac_p=
riv *priv)
> >       while (test_and_set_bit(STMMAC_RESETING, &priv->state))
> >               usleep_range(1000, 2000);
> >
> > -     set_bit(STMMAC_DOWN, &priv->state);
> >       dev_close(priv->dev);
> >       dev_open(priv->dev, NULL);
> > -     clear_bit(STMMAC_DOWN, &priv->state);
> >       clear_bit(STMMAC_RESETING, &priv->state);
> >       rtnl_unlock();
> >  }
>
> [Severity: High]
> This isn't a bug introduced by this patch, but can this dev_open() run
> on a netdev that is being unregistered?
>
> stmmac_dvr_remove() doesn't cancel priv->service_task before teardown:
>
> stmmac_dvr_remove() {
>         ...
>         unregister_netdev(ndev);
>         ...
>         phylink_destroy(priv->phylink);
>         ...
>         stmmac_mdio_unregister(ndev);
>
>         destroy_workqueue(priv->wq);
>         ...
> }
>
> stmmac_global_err() can queue the work in two ways:
>
>   - from an IRQ handler, before free_irq() runs in the unregister close
>     path
>   - from ndo_tx_timeout, just before unregister_netdev()
>
> The worker then blocks in rtnl_lock() here.
>
> Once unregister_netdev() drops RTNL in netdev_run_todo(), the worker
> continues. Its dev_close() does nothing because IFF_UP is clear, and
> dev_open() reaches __dev_open().
>
> __dev_open() only checks netif_device_present(), and unregister doesn't
> clear __LINK_STATE_PRESENT. So stmmac_open() runs: it connects the PHY,
> requests IRQs and allocates DMA rings, and dev_activate() attaches qdiscs
> that hold netdev references.
>
> Depending on timing, couldn't this make netdev_wait_allrefs_any() wait
> forever? Or could stmmac_dvr_remove() go on to phylink_destroy() and
> stmmac_mdio_unregister() while the worker is still using priv->phylink?
> destroy_workqueue() only drains the work after those calls.
>
> The STMMAC_DOWN check removed above never covered this, since the bit was
> only set inside this same function. Is a cancel_work_sync() on
> priv->service_task needed before unregister_netdev()? Some other check
> that stops the reset once the device is going away would also work.
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261201091256.3000677-1-zxyan0222%40gmail.com
