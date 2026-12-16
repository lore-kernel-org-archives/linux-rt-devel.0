Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414343;
	b=shT3VMQ5E14ylrZreesmcIe4zqSAjPQzFVbfl8tUSeNETQ65ZaGX6nUEMbIkvD4n6I3y
	 nuJydDQ0TImLwIJz4n09b0Pv5u7g5lgOYwbr94oHbR4GEQpT2QgAUA9nj/IMA3D8QVlw7
	 Zzb+tt9ab+5k+a4Pvve3QqtdG1AknZjywyDM4s9jq6/eGxvfZ5kSPERnY4uoTHx1My30i
	 TkMSLKBM6AIWKaeENM1/Xb6qdaspzTqBVQMqMKILUp2/N6AbBNeXdxYpWhPBeFLj+Fr8m
	 +fJao1VjwTTvXNDoTGaCDRhUOSeLtEzAAiRrilaso17txxlixqJiUb6JFG+oCfiPkWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414343;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=f7ND7Of3HrtUAmIh/jqAD4NP1lJ8BZTC4N3+LZ+XMRY=;
	b=TYQnveSmzBWruv31ctkt0BS//74xznOxqoqGRh3tpCPS8EXNMs+POZEPkrJJB1wfQS2U
	 5/K/UmYYildUO6KfMlA5euWPDarVjnuBAIiasJqcs9WF5f0kHPHM2eVm2MDU3bauonXF1
	 hcFWTJ8TFKbEeWecWlO4OW2+xU0HglznnzIypYTUiaU7NZcxWIEn/WrtjKG0vYQPrufI3
	 OeodEs+5t5T2xNLtDu5PaA53VfwbyF4KT3c0nuJBgBf9K6gami7UnkZLhkpSUywuz6Ha/
	 2SFZiv1I91XEIzR1jPLC3ucAkuWYlRl7QTlJ283poCQOzNQzfTHs8Lq+42o+dwKR/wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=1mMIOTPv;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=C3npRWy7;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11C43606A31F
	for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 09:45:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11C43606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=1mMIOTPv;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=C3npRWy7
Date: Wed, 16 Dec 2026 10:45:39 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797414341;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=f7ND7Of3HrtUAmIh/jqAD4NP1lJ8BZTC4N3+LZ+XMRY=;
	b=1mMIOTPvLK0DIkohz714r4xBWq5RYkYBiQKA3S26E5tvZ8CIP30aAV1AQXH8UROqlwnefq
	4lt0cDxEf6esZWNLcxkDs+zXAHsqbKMCkXzATkOEEeEXnlp+rfQKLFpHeg8s+lsGE9nOTp
	wIMd2lQfIloczK2C3DbxZWSaDzbQnGmOay65RdrTy0gRzcpAgsqxgiO5n79Hqz2GFkGrMy
	q2PkeXeNeoOkTH/J0CCoPQz8ursEBFZluUejt83sHf9U6SFFAjKfUzIXBWpinq6AHuMWC9
	kPyL+eTt9MusS0laFivt3nCr5EWABOY8I/c1xh83qWVveHD4od86fjBHDRk3Kg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797414341;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=f7ND7Of3HrtUAmIh/jqAD4NP1lJ8BZTC4N3+LZ+XMRY=;
	b=C3npRWy7WaBGJmpBv46lrTjZWDnCNV+Qk54fE7WlySrZ9NO4zPC9YRnSX0fZKvyeTNvfjO
	h5C7QldUcgP8gkBw==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Thomas Gleixner <tglx@kernel.org>
Cc: ShanShanZhang <shanshanzhang711@gmail.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, Radu Rendec <radu@rendec.net>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Paul Burton <paulburton@kernel.org>,
	Paul Cercueil <paul@crapouillou.net>, Marc Zyngier <maz@kernel.org>,
	linux-mips@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH v4] irqchip/ingenic-tcu: Use direct MMIO access in IRQ
 path
Message-ID: <20261216094539.ZoyjZoOC@linutronix.de>
References: <8733s5hyeh.ffs@fw13>
 <20261211020457.496198-1-shanshanzhang711@gmail.com>
 <877bhfhiq4.ffs@fw13>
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
In-Reply-To: <877bhfhiq4.ffs@fw13>

On 2026-12-11 17:42:27 [+0100], Thomas Gleixner wrote:
> On Fri, Dec 11 2026 at 10:04, ShanShanZhang wrote:
> > Changes in v4:
> > - Use the generic irq_gc_mask_disable_reg() callback.
> > - Drop the now-unused select MFD_SYSCON.
> > - Update Documentation/arch/mips/ingenic-tcu.rst.
> > - Correct the commit message hardirq and shared-regmap description.
>=20
> First of all. This does not apply to the irq/drivers branch of the tip tr=
ee.
>=20
> > - Reorder the new base declaration per tip-tree rules.
>=20
> Secondly I fail to see how this is according to the tip tree rules:
>=20
> >  static int __init ingenic_tcu_irq_init(struct device_node *np,
> >  				       struct device_node *parent)
> >  {
> > +	void __iomem *base;
> >  	struct irq_chip_generic *gc;
> >  	struct irq_chip_type *ct;
> >  	struct ingenic_tcu *tcu;
> > -	struct regmap *map;
> >  	unsigned int i;
> >  	int ret, irqs;

Reverse Xmas tree. Are you going ShanShanZhang? I haven't looked through
the other comments if there is anything else=E2=80=A6

Sebastian
