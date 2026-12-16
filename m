Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420234;
	b=1AV2GOku+rzDxIQBchY4KM91JabLhdPq2gjQjmfz4lIyKaoxnz/ET1+jlJXnrYvGnSRo
	 diWwR4WrwTqqtTseIO3E4OO2ZpsuNbO35mpWvjhSXDWdBBpGG+oQy2FLXJXauoEQUaNd4
	 3+Q8VPcUoqH4m3XM8Au6jWz5QtV9JWMZf7R8h/Ar+gB+Ipkoe9i4vzZsysnnpM3RXEUDz
	 hI/lH380udqW77P6NJ0T+tIlNxIvykTFSbKLiDsDyBtsSE8/4qdwYjLt/Me2IDXHJntpU
	 t5lX6QPN30U6lnWYJxa4phoJbLlgJIWwkyMrAXHd0xIB8r8JjbEeOgW0ZVXjohP22Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420234;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=/o505xYF/mj+i9AcE0uwFRjrAybCHcA4icnMn0/u2ZE=;
	b=26L2SAY2kaDQTY5aHH6CBEO9OBWCc3lgmVWiSOs0CnKFRCM/isdjSpwy9mOLlyZQwoe6
	 GQqweE2csmyOHxlsCv9/y6Cg0m//NXPjuwRjVM1aIkR2SJG10ZT36PeCll3ovfBeoOkSl
	 6OwpoTUtYQOLcQS0Kw6/CgsU9xq0D+6GMTY2wCFeisuBIr7QnVMRZ0LniD/pkLt6kVfyu
	 z5RGnUaCWRlwoAh9bEOkJG/vPt7DgDcma1HnBS8hWYXyEp2ojlgj0z6RbBll2gFhJQGjN
	 0hxUbp1PCHDj5V2fHXyMkuiuDd78C/C+n3Hoi07w6dtriwRQXhCpkgncn90ELnzkXtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=eGJz7Ylv;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=4Hch6sZ7;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00FC1606A329
	for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 11:23:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00FC1606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=eGJz7Ylv;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=4Hch6sZ7
Date: Wed, 16 Dec 2026 12:23:50 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797420232;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=/o505xYF/mj+i9AcE0uwFRjrAybCHcA4icnMn0/u2ZE=;
	b=eGJz7YlvW6AXQCG/elef9kEJUOSIbDrrQlOhu0Q7qsccl7vik6xFBkqzIjROP+cvWJdyhR
	VzjByLxxqnefdAvdr4cpoZqokgaCmuiJfcuIPgAKDpWdetTZJYlupZXARza3wX+29lUkG2
	XtT87t2VlA3lG2maIJbw0klMNHxk75fUnifyg+bIbgEcFz83VMFCcfhzUjXVM9kb5ybumg
	IdzqqOrxdZMBY7qavjUAhrYPk9cdaFS/GUFabOklLcUZL3CiWAarQH3YCpnKClzBj889ct
	Y5RvTfKF5CTQJW98GShWgtuztYppb5kEuUnBc3a6pVclgy+0okWncNZrjMqQKg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797420232;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=/o505xYF/mj+i9AcE0uwFRjrAybCHcA4icnMn0/u2ZE=;
	b=4Hch6sZ7+/qg+Rhwne84wr2aAmOLS3CYc8METrHkYX+RFNuyIkSRd9F45uHKupiSum02RI
	+PpjQabpFp5LO/Cw==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>, linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Cristian Birsan <cristian.birsan@microchip.com>,
	Joshua Henderson <joshua.henderson@microchip.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Kees Cook <kees+treewide@kernel.org>,
	Brian Masney <bmasney@redhat.com>,
	Andrei Pistirica <andrei.pistirica@microchip.com>,
	Alan Cox <alan@linux.intel.com>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-rt-devel@lists.linux.dev, baijiaju1990@gmail.com
Subject: Re: [PATCH v3 3/3] serial: pic32: Allow RX and TX IRQ handlers to be
 threaded
Message-ID: <20261216112350.vTfif23I@linutronix.de>
References: <20261216094352.137749-1-shanshanzhang711@gmail.com>
 <20261216094352.137749-4-shanshanzhang711@gmail.com>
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
In-Reply-To: <20261216094352.137749-4-shanshanzhang711@gmail.com>

On 2026-12-16 17:43:52 [+0800], ShanShanZhang wrote:
> --- a/drivers/tty/serial/pic32_uart.c
> +++ b/drivers/tty/serial/pic32_uart.c
> @@ -228,8 +228,12 @@ static void pic32_uart_stop_rx(struct uart_port *port)
>  {
>  	struct pic32_sport *sport = to_pic32_sport(port);
>  
> -	/* disable rx interrupts */
> -	disable_irq(sport->irq_rx);
> +	/*
> +	 * The serial core may call this callback with the port lock held.
> +	 * Use disable_irq_nosync() because disable_irq() would wait for a
> +	 * threaded RX handler that may be waiting for the same port lock.
> +	 */
> +	disable_irq_nosync(sport->irq_rx);

This looks wrong. Why not mask the interrupt source instead doing this?
And this is independent of the IRQ_F flag removal. It can also happen on
!PREEMPT_RT.

Sebastian
