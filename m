Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664252;
	b=AFswCgr/z+0s9aYS9hC7w6dKZKVwH85YHCCXckPbe2V4d8R1x2wQW0tFI3KXC2FPGjI3
	 7lYx2/W+2nFJjcZ3MxXRPx4tE6I1EKxwiMIPLwkq7xsD9G2TO8cWPL+pvE9y8irjno8Ml
	 BULzJDyM53P1jD3uo3gvM1ORj1PQS0qXxgm/yfu078YPyD0CV3zsJuZlWjyMxtRGyjSso
	 ZhUe3U5PTRGvIYIzFe0CjDcqc78SvA8cGUpAbsJS3OiqXhoHLBpPiNUgXj+5YTlpGB8od
	 lBciM3dBhQuxc2bjr5qWZZVpDqYgkOHTgwoJ4452Ps/O89tQv8jQ/FX3PsqYFv41H5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664252;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=2yApBmV8Opdr0mjI+gfyKqy4Uzk891hMY0CjO63KXmQ=;
	b=XWlgAphnzSAif9moSOgRNrrTJt90Gxq78GkTQU/U4nkv2YEq48eOMjsTSXNca0Plhe3t
	 OeVrZDJejFE+2rN0DAKhy8c2bQHLiOrEX8kKO4tEtLBRgReE1TwFZsZWkQfC3UenW45kc
	 S1wr/dbEraa/1uitP/7fSq41Qsjja0vAizMsIrE7anTbhpvkUYxu+kaUH9/ARJvEI9hEr
	 +wiIuWp2aAW/JQBhi/Npbi2mHrwmdxWnMp6WTYqGbUbQ2ZCb0rguYjQTdfkRwv2EW3t/p
	 A+v+DG0lLzec8mbevGFxsBDkz8TXD+ZwTJ+sDiUEf368vN9h9TthAGWLOVvOmzRc7IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=dWwR3VBr;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=fU+JVG3F;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2809E606A31D
	for <linux-rt-devel@lists.linux.dev>; Mon,  7 Dec 2026 17:24:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2809E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=dWwR3VBr;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=fU+JVG3F
Date: Mon, 7 Dec 2026 18:24:05 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796664247;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=2yApBmV8Opdr0mjI+gfyKqy4Uzk891hMY0CjO63KXmQ=;
	b=dWwR3VBrT+IAyVIYpdnvdFp61UNNLEK9IrW+moTp+y9S7fjo/BLoAgLRbcLixe4Uah4ltE
	DoE2hkuHSyfget3iqgbMPGFICGtgegLoh0TZpBogwPsrLXQzHOl637J8Ib4AEmn1X26BTW
	GEKzeZO8pjIpjPB5wltMTpw5v7dKxom12lwQZDE1ns0TSt4b1m5QLJAlfZcvI/91krKG+q
	Hz0C5CtuXrFosDawfA4rDk0m589/G5EzJlBq8Q+YtQAkcOWoNzFYjH73gMJmN9d8Bx2F24
	hfVOi725tn+qANn/gCAXS07c9WLrMkJjN1PkcVxLVuWZuxX8/1OvNrnyLUj/EA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796664247;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=2yApBmV8Opdr0mjI+gfyKqy4Uzk891hMY0CjO63KXmQ=;
	b=fU+JVG3F31gri6s87Ivm9dOHwmYjhyPS5AIEs4N6A5T2bYtIH8T3MHbJsyhnuEi00O21+2
	JXCRMhrFFwXIXTAg==
From: "Ahmed S. Darwish" <darwi@linutronix.de>
To: Zixin Wang <w1355457260@gmail.com>
Cc: linux-doc@vger.kernel.org, linux-rt-devel@lists.linux.dev,
	bigeasy@linutronix.de, frederic@kernel.org,
	john.ogness@linutronix.de, clrkwllms@kernel.org,
	rostedt@goodmis.org, corbet@lwn.net, wagi@monom.org,
	atomlin@atomlin.com, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v8] Documentation: real-time: Add runtime tuning guide
Message-ID: <axbrtasNDcyFrK6G@lx-t490>
References: <20261201092418.804018-1-w1355457260@gmail.com>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201092418.804018-1-w1355457260@gmail.com>

On Tue, 01 Dec 2026, Zixin Wang wrote:
> v7 -> v8:
>   - Set CONFIG_RCU_NOCB_CPU to expectation enabled and severity low,
>     as suggested by Ahmed S. Darwish.
>   - Add a four-CPU PREEMPT_RT CPU isolation example, as suggested by
>     Ahmed S. Darwish.
>   - Drop the Reviewed-by carried over from v6, since the patch has
>     changed since that review; please re-review.
>

Thanks a lot for incorporating all the feedback.

Reviewed-by: Ahmed S. Darwish <darwi@linutronix.de>
