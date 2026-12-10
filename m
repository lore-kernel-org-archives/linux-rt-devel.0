Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902696;
	b=EOSNqJYwf0crpQ9ExpguLYn45MmlcFzI99J/11GXGVEBl8CpzR9D0xFGWqDxH1CavneZ
	 KlEpQqdE1uz2ne+IBeeOq3I58cmzVAhpoFHGSEFUQdGhgiiA3Rj07j8LViYypBL6aIwTa
	 doh3JAfqpW3POqMvho6kW3f5av3WKjVg91EK63hocMveq8lCLXzOBizIN2tb/799Surgt
	 uISSPBHfQ44+QHR1GFQS7ZJiWAftyFRAvOeiiHXQUSlX9VE7cn+2+UU2P5WStkNBaN2nS
	 GW8NpRr5gMuY+YmHSK4CFrq2gHOxZvN+zFhMaq8/GVgijm0iO1IK/56JfCmTWLSatUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902696;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=bMdcfNwr3ouOU9HTD2Tsyo7pjjHtAPrrF0T1rM0DaAg=;
	b=qkXH1HTiWwJx/axbPnwBMW3iSFjaLYKeghXD3cADp5O/aH+9yhoJ6rBlPP8bvA4Gw3zf
	 /mTC+Up5UPgr0pAwGDhlgZzWX348/JYcq2NLbtu20SLShZ2DhBLFCyk+UwxU8oNJys0R4
	 QsuV3RTPv3bi7W1GmE477ZoTORcbXLLm6e+ZTT5UCPjpy+FoEg2PBuE+3hx423F3d5Xy5
	 8rW85BwuxR9N9bWvgdnPH9zVxpQe4RPEV0EQqPAHfYXTpwjeAO859i2agHluD+yoOjYXv
	 c7KIzuqQlm9NOLSC2jpEygST6Gu1ClL+viI1L8xv2OFU4BNHqGZoad6QtOVsDvG7M2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=pEsBYRuO;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=wqzg+jhX;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89285606A323;
	Thu, 10 Dec 2026 11:38:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89285606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=pEsBYRuO;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=wqzg+jhX
Date: Thu, 10 Dec 2026 12:38:12 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796902693;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bMdcfNwr3ouOU9HTD2Tsyo7pjjHtAPrrF0T1rM0DaAg=;
	b=pEsBYRuORRarOJy+4+sh22loeDuSTvi2/O0blekem2hqmtpsLoUcOY1hCG2zxBzpDrTaY/
	BHJpZuPOjl3vmugsmcYR/GeQIr/I0E+2v+UqGL+I7XrcoAC0V5CcRlNJElfZrHJ458bWAR
	iYh7IldiHN0T0ddzgilSL9bhUHEu4tFLZMfXMEWxAGX5gLZU7amhrDjvBiFK2v6N4AVi0Q
	YqVgkKZQJHupa8Rnm+5EMiPfSMaGJRIlRHruwaDurz7ij8UXACsf1mB0DA4v84TFRiNQBQ
	n8NncGGWUagLAFP9N28K4tGPPdE3Foh2HhOYsrZeVkRoE58JFeHUOyVLnr4NWQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796902693;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bMdcfNwr3ouOU9HTD2Tsyo7pjjHtAPrrF0T1rM0DaAg=;
	b=wqzg+jhXyG8o0yWW72N1XynN/mcJrguC114dwYL9ieVlkK1FSQrprsXZLIrzYUvYM6dStL
	LQiSjHfX/4cayrDg==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: a0282524688@gmail.com
Cc: Lee Jones <lee@kernel.org>, Ming Yu <tmyu0@nuvoton.com>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>, mfd@lists.linux.dev,
	linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH v11 05/13] mfd: nct6694: Drop the unused IRQ enable mask
Message-ID: <20261210113812.3dRtn6aE@linutronix.de>
References: <20261210091813.2572606-1-a0282524688@gmail.com>
 <20261210091813.2572606-6-a0282524688@gmail.com>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20261210091813.2572606-6-a0282524688@gmail.com>

On 2026-12-10 17:18:05 [+0800], a0282524688@gmail.com wrote:
> From: Ming Yu <a0282524688@gmail.com>
>=20
> The .irq_enable and .irq_disable callbacks only update the irq_enable
> bitmask under irq_lock, which is a spinlock_t. Nothing ever reads that
> bitmask, so the callbacks do not mask anything. They also take irq_lock
=E2=80=A6
>=20
> Fixes: 51dad33ede63 ("mfd: Add core driver for Nuvoton NCT6694")
> Suggested-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
> Signed-off-by: Ming Yu <a0282524688@gmail.com>

Reviewed-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>

Sebastian
