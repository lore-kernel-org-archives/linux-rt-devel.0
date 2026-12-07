Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650515;
	b=pnwCXW2JEQw3BDdB+gjvYfLTHqrE6LwA+23QfX7Vl7ObhUIhi2ek+YODAwiA6C8grmXr
	 GzqsZRLKqCQdPD4yBhZU4xDZBEZWYhSH5UG1+dDAqVWwwwip6yGzyGcQyjaczaqszTnab
	 XdO5RuO787LSnXvAnjy/vyywZaAOFWo31kv0XpGXQxxTvuAj0W5eFeMQ1Uo7R2vNi0qQx
	 NXOAvVYsuvCIqh6F3WISkDo6ja3kgXWhTSpkPGiqdqc97SDgHBbvFbiMxj6wxcDJwo8c6
	 bM/HcACioSQOy0lTBvY8TUgJlPME+H9gtODmWCfPqPlRayGRUkmTmx7TLRixc+NQkug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650515;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=hyr9N1qVpsbSprp3RCiIGTLotPZ40rI2/dPtqN9T1cI=;
	b=TUqvHhX7tQM1U7kfZfrrGJwv4RiD3Ml10B69RmgWMye5ECneAOsgvP67WTKU7kMwD+xK
	 +q83j8HgMs6llksgOSjGxvvARh9orINHJHhZbcc0m4WmGPoeeTgTfLDj1zV1aH54qI0o8
	 KB2GzEfTDRSwCaXHEGtrsgf95RaztmCK6CmQjTMhN10LxzNeIKmTtt9buNNSzrmCzAPmw
	 EcQiYuiK0QE6V+/bnjKBZlhO1WNq2lRgpM83FdGjBrZl+mjdyujycs++HdelG4y4jiA0A
	 8sAWmIqvDZM+xJNtYWRYvcNE0q/Lgmeh083ahUxCKc/NiYivHx0R9twS6w6os9WgzMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=TTc7Ml+i;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=h0gAUZCp;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A15CE606A31F
	for <linux-rt-devel@lists.linux.dev>; Mon,  7 Dec 2026 13:35:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A15CE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=TTc7Ml+i;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=h0gAUZCp
Date: Mon, 7 Dec 2026 14:35:10 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796650512;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=hyr9N1qVpsbSprp3RCiIGTLotPZ40rI2/dPtqN9T1cI=;
	b=TTc7Ml+ibqAxMtHuOqFh3QfAr2avo7QZ4J8oS+3V9GD4e00FsmIp3WmuwwICdyxsnfIirs
	4Uh8plWo6mhPjj+J+DfE5fWih3EBdafiP9PDC7lnwLxyI/h+G4e20x5Iazp712oZivWrCm
	GVwr8b3Hv1/KvFxjxwb2j1cIkSelO+wdohjk+BmICsBpl0mLho0kTnwxLShHQpG4CN04Dm
	vQWYSnrKhLH6AGa+atHqi4sQAcVJZUexHAqgv3blTJeOU8th8HF5nDCf7EDyMADnrdeqJM
	RrMKOjftrmAD22XXgh+IBJ+qDRDYvZva5ErlCv03IZ7AQ/4W3uKJuY0ZIWweag==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796650512;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=hyr9N1qVpsbSprp3RCiIGTLotPZ40rI2/dPtqN9T1cI=;
	b=h0gAUZCp/Fd+s8t4Yh9lb9lswI5zw+yK83J/HiEaZw117iKqLjm+7FFeTWdQ5WH+trVNPf
	WU6RhLiMXh3JtGDg==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Greg KH <gregkh@linuxfoundation.org>
Cc: Xinsheng Zhu <xinsheng.zhu.ny@gmail.com>, linux-usb@vger.kernel.org,
	nkapron@google.com, daniel@zonque.org, haojian.zhuang@gmail.com,
	robert.jarzmik@free.fr, clrkwllms@kernel.org, rostedt@goodmis.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH usb-next v4] usb: gadget: pxa27x_udc: fix request
 completion locking on PREEMPT_RT
Message-ID: <20261207133510.BPBjFazG@linutronix.de>
References: <20261205232247.38270-1-xinsheng.zhu.ny@gmail.com>
 <2026120724-unworldly-frugally-36c1@gregkh>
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
In-Reply-To: <2026120724-unworldly-frugally-36c1@gregkh>

On 2026-12-07 21:20:39 [+0900], Greg KH wrote:
> > -static void req_done(struct pxa_ep *ep, struct pxa27x_request *req, int status,
> > -	unsigned long *pflags)
> > +static void req_done(struct pxa_ep *ep, struct pxa27x_request *req, int status)
> 
> No __must_hold()?
> 
> >  {
> > -	unsigned long	flags;
> > +	lockdep_assert_held(&ep->lock);
> 
> Why?  Shouldn't __must_hold() catch this?

__must_hold() is static analyser and lockdep_assert_held() is lockdep.
Different tools but yes, it should.

> >  
> >  	ep_del_request(ep, req);
> >  	if (likely(req->req.status == -EINPROGRESS))
> > @@ -672,48 +671,46 @@ static void req_done(struct pxa_ep *ep, struct pxa27x_request *req, int status,
> >  			&req->req, status,
> >  			req->req.actual, req->req.length);
> >  
> > -	if (pflags)
> > -		spin_unlock_irqrestore(&ep->lock, *pflags);
> > -	local_irq_save(flags);
> > +	spin_unlock(&ep->lock);
> 
> So you have a function that releases and then grabs the lock?  That's an
> anti-pattern, I'm amazed that a LLM generated that :(
> 
> And no irq issues?

The lock must be dropped because the callback might enqueue another req
on that ep which would deadlock. I don't remember *why* exactly but the
callbacks are usually invoked with disabled interrupts. It is probably
because non-IRQ path such as "cancel" might skip _irqsave() on their
locking.

> greg k-h

Sebastian
