Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514333;
	b=tCgOy3tumGQ+VmWISTek7TRgZKbNcHRylj3Ee1NlA3jAXcoggm7iE8wKWPhs/VmuSWZS
	 UU4iNNlScqpYaitWnQ1zJsH/t0sS96SynCrFY93EijjHXQIF+gGv0gyWK5R63hMK/BF8A
	 XY9MEGKOV6PctHHrDwD+0e/q1evOcBBy+H2ygn7JcTQWJdMPGyHbrxVzp691Fp0iqTsLs
	 AM1gAHlG0pkC0whSQJkA7dyJst++APsPn5rruH67/K+4ferFpVryekcaB3Yk9t3yqJwzU
	 ElJkKoZXZ1vMZ+V9Bz2fTEVWmWMkGflTjM8MVaFWpJyIhH48jlRaoGANWwxELdLvJtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514333;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=g8fJg8nM5xl2wuR0BfsfkU3jeX3o+kuHPxxIrPdXCas=;
	b=T2EIDiJbG0N6g9J+jyUlASmvWvT2jkAqGdCXqN+A9KlGkPnlTkE5pdyxM/Jjyu6ccY4n
	 MC35PYRzW5idM+yqpEiS8uThW0QtywiwFBUBxXzKU3CyEVkZCTIUbBuNTo4oI6C8NlfTA
	 mySOzNdxg8xLeMKpZsKUFwf0m1VqpLWIqMSkqifZXZRYLc9bRa2naK0uCMoHrQb8hWyEi
	 05YpTVyeKdga3wbWfIZsultxzP4J448wHUih+qMpsXb51TEt92wDz3378PEUvwR/+YvH1
	 LZFpu15+/Ns9ptiKBH8Gcy5l/yXsmZiGtqnyTGrPRJBO0FS7SGBHzQAzawDFbFUFXOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Y31QzxPa;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="U8L/6YH4";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D7BC606A329;
	Thu, 17 Dec 2026 13:32:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D7BC606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Y31QzxPa;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=U8L/6YH4
Date: Thu, 17 Dec 2026 14:32:09 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797514331;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=g8fJg8nM5xl2wuR0BfsfkU3jeX3o+kuHPxxIrPdXCas=;
	b=Y31QzxPaAxk9VZ0vw/+UrPKLuf4EB5mYCtUyK4AqVMDmTq5H1+kXMKgXcKzpZWyRjmTvuv
	huhhsrZxiV9hCZ4OWdKNJwGzP6ePox0m0pBaeJL7Bsr6Wir90+e4UeMgIFi5u2qat6rsfh
	H6d2LeQAT4Ty6/bxKB1QkifFYImzK9ETgqxuA+KMQw8N6UlZhlcKPzHvNjJhNwT+hmB79a
	Eqh2cm3XG78XQKWELwoTBBLX5D1ZN70OPGwDWVjSjKq3WyF1QT0MZ5A6scT1qs29e8geBg
	OMUoePSVVH5JNIbSBOhxgk7PfuOSZhgOUUrZYX1kwK+Nz1KwJWmYkCxBE2NcEg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797514331;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=g8fJg8nM5xl2wuR0BfsfkU3jeX3o+kuHPxxIrPdXCas=;
	b=U8L/6YH4gd9Xqv8pK/6QeVBtxWtA0wSHP1nFgY/U7db2O8HzuBmg16Ynp1Yj+oCfXDc2Gs
	axA4U/+y81xNLfBw==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Sasha Levin <sashal@kernel.org>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-rt-devel@lists.linux.dev, Yauhen Kharuzhy <jekhor@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-rtc@vger.kernel.org, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] rtc: mxc: fix recursive locking of irq_lock in the alarm
 interrupt
Message-ID: <20261217133209.3GRZ7Rdr@linutronix.de>
References: <20261217130431.2742015-1-sashal@kernel.org>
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
In-Reply-To: <20261217130431.2742015-1-sashal@kernel.org>

On 2026-12-17 08:04:31 [-0500], Sasha Levin wrote:
> 
> Found with slockdep.

Just to be clear: this is not a new tool, this is just a typo, right?
(coming from the typo king).

> Fixes: c92182ee0b5a ("drivers/rtc/rtc-mxc.c: make alarm work")
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Reviewed-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>

Sebastian
