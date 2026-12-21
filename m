Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.79.88.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797863983;
	b=ofBCuIllMr6FWuiK8wv1cwodqxafMpWgzWwJ8b1hIW8g7NWwz14D+vjdPmFflRjg5tYJ
	 3JEEVMVT+KOajwQmxvslCbjQMqGKvbAAz7mX7SoDHq6X6XWcncwTQjmwNiebEFwE+F2mY
	 Bg7EhxPH9kTEu7E9jGadYwOE8EU7vbsVMt1uLl/eFXBu8b0bIke8mKDlAE3SA8CYb80eo
	 LTrmEVyjr2OlG5/eqpSx61IbUAab3q/fxZhPNeoD9jPh8lBomRWY3N8UjbCbz5n9HwVEc
	 E5Zdc5r/D+VylwLbd6ng+0iJyYB1l99hgi6CXJVL1owmnxXpQ/flC0xZhBeazWbcWXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797863983;
	h=DMARC-Filter:DKIM-Filter:DKIM-Signature:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type;
	bh=hWWD7g53/JYCcjQm+Qn/rcEI8PJp26OsbPnkJnjw9xI=;
	b=l5AK7c7iX20lMGxirEUoohkfpaM2punrkO7G/Q3ZmPe+CbkRyHPXIcD0J4MgI+eOh56d
	 5mfnDCky+naPPcaXZUH0P6vaLTfwubzwK+nX7WHjrWqe5ZDV53oW749JBkt4YSXi8brRx
	 piuFofrVXvwNm3pnuwWG+k8PiS3VTHeOu7Fo2WuqyLFlWhj6pOvYCNEPxLRSsRakLskLy
	 6Efu1AijVfWtMV30g/F5/jkr/mlCY1T0Kf8VPWNNYUGGeGd8MAZrSnndo+eqd1Pf+BBxb
	 7q6IAqnI8gZoGc8capkZZognJo4gd1p7/45hYCdNjd6rHM6OjKTi0eR+kgaeF95oVPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lwn.net;
	spf=pass smtp.mailfrom=lwn.net;
	dkim=pass header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=blGYdxgG;
	arc=none smtp.remote-ip=45.79.88.28
Received: from ms.lwn.net (ms.lwn.net [45.79.88.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 876EC606A682
	for <linux-rt-devel@lists.linux.dev>; Mon, 21 Dec 2026 14:39:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 876EC606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lwn.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lwn.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=blGYdxgG
DKIM-Filter: OpenDKIM Filter v2.11.0 ms.lwn.net 481C0415E6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lwn.net; s=20201203;
	t=1797863976; bh=hWWD7g53/JYCcjQm+Qn/rcEI8PJp26OsbPnkJnjw9xI=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=blGYdxgGgKkMpAvWmIDSF4Z/jOtL0NisY/3+Sgf8gOzhhiZqxZ/HFvrwJ6C7K8V61
	 iU6WvDrP7Y2Zb5nSV7x4wSA+mG730tLcE6tP5ByCd3FXE0ER+IBZaQLtpp3SEP2/eZ
	 6pomjHBWRP0Zp+yXMvpuwYe7Ufq2pBDE9jcqvi8JrQkNfj/0ruI2MPkGLaaSA33j3T
	 8+ZHf2I1SlxUESQx1/bjPpgkrPAuq4J0OycQfL2u8X0cpCD9vRK/JyotfMNlhC7qiQ
	 7Pw7NqyTp+U6hqQmp4kaRJp44oC2PGvS+KxhVS2bo0sQLg30ph0lymP35Z2lWHmsff
	 lWxewq7pe95lA==
Received: from localhost (unknown [IPv6:2601:280:4600:9f::1fe])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by ms.lwn.net (Postfix) with ESMTPSA id 481C0415E6;
	Mon, 21 Dec 2026 14:39:36 +0000 (UTC)
From: Jonathan Corbet <corbet@lwn.net>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>, "Ahmed S. Darwish"
 <darwi@linutronix.de>
Cc: frederic@kernel.org, john.ogness@linutronix.de, clrkwllms@kernel.org,
 rostedt@goodmis.org, Zixin Wang <w1355457260@gmail.com>, wagi@monom.org,
 atomlin@atomlin.com, linux-doc@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v8] Documentation: real-time: Add runtime tuning guide
In-Reply-To: <20261221114824.brPnhKYD@linutronix.de>
References: <20261201092418.804018-1-w1355457260@gmail.com>
 <axbrtasNDcyFrK6G@lx-t490> <aykQx6J7LONT-M67@lx-t490>
 <20261221114824.brPnhKYD@linutronix.de>
Date: Mon, 21 Dec 2026 07:39:35 -0700
Message-ID: <874ic6y9y0.fsf@trenco.lwn.net>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Sebastian Andrzej Siewior <bigeasy@linutronix.de> writes:

> On 2026-12-21 12:43:03 [+0100], Ahmed S. Darwish wrote:
>> For the people at "To:", will this be merged somewhere?
>> 
>> I have some patches I'd like to submit on top.
>
> There were no complains from Frederic, I would hope that Jonathan will
> pick it up.

Will do, but after the merge window at this point.

Thanks,

jon
