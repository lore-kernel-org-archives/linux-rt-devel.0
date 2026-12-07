Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651474;
	b=pv9KVrrif7awh0NURKGTo0GIkODLU0BUQXhGJdKdZus+7OQsjUm2/Apql9InuVoS3ycZ
	 8C8q1oz+WkM5FNniCVFshkFiLvmb4Jx/v6qL3IcdV5wKfUTBgM/pgqR7WqD7CDJzh01SH
	 qnOtrthyX7UV+lGcTfkfhADsIiXHKLPzpoMOqzA5dJL9Iny+iRJ4fKy2eow93OwguDSKB
	 zjVr8ADykvB/uQLRb+nvruAi4QL8yfd2fzJgM7eSLY9Mq4BmoDOIJZkDiSB0LizQRtng1
	 PMsMJB2v/WXolZht+HPq9+i5nkw+FTGfyiBojNAEL6UQ4abkrtr5fNwXeCCbrt3H/JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651474;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=bO7AXoORr/Y+JoHkb6+x/wdg8O9TrFnK46IImkvPb0o=;
	b=gesoTYK9qtwa1UNkvqCpT05XJ3mCoI5AxhNvZ/ld2FWR8VMOl9L9hfvmxkKUqgJZdxwJ
	 0wKctq8a5YNCzzu2kgT1HQKjvALRcGR0ZSEYSfZol3VAKLID76SUVV193PY5Q9xuscFbT
	 JJ/ZK2ir43IXGeHIfmbjx5uZ3lTWfzWjYlMci5tp5OYVywcVMjCOH7/17SfBIK/E8D05a
	 49mrhs9lxwSr/yiiTPv0jQcSeRbzswbUUcGNbqtyNYVgTvw7eoa1f4UcwVPzHKQgk8A76
	 0PRhAlWQFF7GZbHOrwSjc8E5PWWAWH5bbltDiKS8/PBxendZaTOe1AhSFfHDSy1jUTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=F8hIRcWa;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=8LXKcXfK;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 055FF606A31D
	for <linux-rt-devel@lists.linux.dev>; Mon,  7 Dec 2026 13:51:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 055FF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=F8hIRcWa;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=8LXKcXfK
Date: Mon, 7 Dec 2026 14:51:09 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796651471;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=bO7AXoORr/Y+JoHkb6+x/wdg8O9TrFnK46IImkvPb0o=;
	b=F8hIRcWaDtRzyVraghu+xwkalHmUQAFNRjCSzwT0CLqi8Yz7jgg7GsfEyartyYudmPLHK6
	QrfXJmm6YpchEEu60z8DZ01Y/JToMONSvwcj0QNashThQCCn9EQiQvI1blQ6ZYQjOTNXkB
	R27/jIQYQjLLPJ8f631oKIzDBaQ0QiTq4Rrea7ncnUtYhWytzRtIYGUoj6OQF6DgK7Oe7C
	bVh2E2qzc0ux9gSaOTgSBXBtMmFDalcYafbk6z9vvBfxbv78B4zsSJAzZN4YPfXxid3E79
	BnfW3WqMouzekpl6plvvFQ64oN+D22RC70egpeTvosmXni2wR1ZZra9sbs5sCg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796651471;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=bO7AXoORr/Y+JoHkb6+x/wdg8O9TrFnK46IImkvPb0o=;
	b=8LXKcXfK9btrJ/LiIcgAMNUDemuG/Auw09Pryk3VMl2FR4xFP2iLGu02JsFA1DuMfagG3I
	064jGRe+FVWW2SCA==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Greg KH <gregkh@linuxfoundation.org>
Cc: Xinsheng Zhu <xinsheng.zhu.ny@gmail.com>, linux-usb@vger.kernel.org,
	nkapron@google.com, daniel@zonque.org, haojian.zhuang@gmail.com,
	robert.jarzmik@free.fr, clrkwllms@kernel.org, rostedt@goodmis.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH usb-next v4] usb: gadget: pxa27x_udc: fix request
 completion locking on PREEMPT_RT
Message-ID: <20261207135109.fd2E52qu@linutronix.de>
References: <20261205232247.38270-1-xinsheng.zhu.ny@gmail.com>
 <2026120724-appliance-resident-91e6@gregkh>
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
In-Reply-To: <2026120724-appliance-resident-91e6@gregkh>

On 2026-12-07 21:22:04 [+0900], Greg KH wrote:
> > Fixes: 5e23e90f3388 ("USB: pxa27x_udc: Fix deadlocks on request queueing")
> > Signed-off-by: Xinsheng Zhu <xinsheng.zhu.ny@gmail.com>
> 
> What about this patch:
> 	https://lore.kernel.org/r/20261204185128.1688263-1-praneethb2002@gmail.com
> 
> ?

So it seems that the error case pxa_ep_queue() removes the request
without any locking. I would suggest to add this _here_ since we get rid
of that local_irq_save().

Sebastian
