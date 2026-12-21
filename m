Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797853708;
	b=c0xP2Rcbpv1UFSA02yrWzgct6cuhutqQ1zZvZRW4A5uXCx33bYjwBu8TT//rw2B472CX
	 NLoW+cnQ2pp7ZLRczGd/L0YPSimSCRdnKkfezWWvjV86TKEEGC0npe9q4jrzujeHMifMQ
	 w7O0EGl5XIosUpsAshth1kQxub01TTgPx2viq+sdbf24UwPD4Bt6AAHqdYP25uPrtNyut
	 bTFdL0w4R2zNbBpo0xR5e08Eu3kWUixfVTg/XTIVejSFLrokdg6tXcBZrD5wrJLbcAOOG
	 6OJaGp1ylR/1cNoa5N5QuSevGzsPwLAM1F+siRkWe7fg3OuS93vjJrFsjggOcGEoAGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797853708;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=rfg4941hbP6Ir5+KoW99Z2C9rXlfzwps69MPDbtObjQ=;
	b=amR/999NZWCEIoVDpRuQ6t/wYqEbthVJcso4k7pDk1vz1XM12YaoluFG4f/lyyYuf8Fx
	 cHSZkLLhdMD5mjUlRq1IBSpf74bAze+0lUIfruZbBK5eAwDDqU2/xGboy7S+S1mALw9kt
	 r891LmR8L/c3DtRkXqTTle+C8eTg6l7ZcttabmgG0WFELNbBAj2BuNrJWt0S1x0MjPV8z
	 9I93QGRUI2IPwBm8LqAsHkaa6nfaTbMMo44Q1JrIb66Zyqxiayumr8lLyQpFx3sU5h8sW
	 JATumKmxRbHHxCTzhUGjIfkrGt51vNakvAUDkfndD1fZ9i+jppYZy9lwNe+3vEhiy0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="FiMUiDy/";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=gbF6+B4j;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 369F8606A31A
	for <linux-rt-devel@lists.linux.dev>; Mon, 21 Dec 2026 11:48:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 369F8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=FiMUiDy/;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=gbF6+B4j
Date: Mon, 21 Dec 2026 12:48:24 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797853706;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=rfg4941hbP6Ir5+KoW99Z2C9rXlfzwps69MPDbtObjQ=;
	b=FiMUiDy/GOOFcqk9cwu9L1GxCk3RCNMXmtDTYYqPxfcx1oujD2FDpHnODUznbyqkJnCPOv
	O2gFba1BizU0RWaD9fZy/yjIqbgnz5AmZOeSlaVHohJ2VY0dljCnWrb6J1qy8whdpXc9Do
	I7ZM5A3YM380WIht2DHkvLjyOwgTDLeabtCQPn7AVWJbFLmwxO2J//lk4weGpMdS6QAYDa
	fNRG/Kzbis4+tNkRBgGZx/YwZuz41OsKxVK3nsLQMEaV0tfmS7lkjCodRSARmc9Zerd1Np
	CVprTqqe2mLKYAkHBy9l5qJbktb2bhy8O4KTk211/kaEHGNPQD4O2U05PljOpg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797853706;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=rfg4941hbP6Ir5+KoW99Z2C9rXlfzwps69MPDbtObjQ=;
	b=gbF6+B4jbejJO/kxKhj5TUZG/IvL87UOhgLQtU4IQ+LcgCtlg6pGcBWF4P8o/XtJaC/njA
	DNUKBeN3UDI47ODQ==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: "Ahmed S. Darwish" <darwi@linutronix.de>, corbet@lwn.net
Cc: frederic@kernel.org, john.ogness@linutronix.de, clrkwllms@kernel.org,
	rostedt@goodmis.org, Zixin Wang <w1355457260@gmail.com>,
	corbet@lwn.net, wagi@monom.org, atomlin@atomlin.com,
	linux-doc@vger.kernel.org, linux-rt-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v8] Documentation: real-time: Add runtime tuning guide
Message-ID: <20261221114824.brPnhKYD@linutronix.de>
References: <20261201092418.804018-1-w1355457260@gmail.com>
 <axbrtasNDcyFrK6G@lx-t490>
 <aykQx6J7LONT-M67@lx-t490>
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
In-Reply-To: <aykQx6J7LONT-M67@lx-t490>

On 2026-12-21 12:43:03 [+0100], Ahmed S. Darwish wrote:
> For the people at "To:", will this be merged somewhere?
> 
> I have some patches I'd like to submit on top.

There were no complains from Frederic, I would hope that Jonathan will
pick it up.

> Thanks!
> Ahmed

Sebastian
