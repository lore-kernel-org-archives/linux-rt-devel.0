Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268762;
	b=3muSAAYh6Vk3/rWV+Yg0bHzqTQ+Ta+oQsb1NaD84OSJmgTGzH7URYyq3G6B63DoWbEmQ
	 t9zLZtnOfNq4o3XvPL0t/xUfUca2D6ROoduMcGLTa2jlp8PIq+iWh7l28DSbdabHzbkqu
	 egIyAcmG2NjwGS1j6QJ1zSRovriliEymdSw65HRJP0Q+00uqmCNcX0duHVYYuq4plCLs7
	 ya3jkXNRY9b8j09GhaJs+DHT6c2AXV1qg++/bgUTe3fdFdzYZwSRDcmrTaGpuf2zPcyr8
	 W4kOvCRF4ctIa86sfPOsIB/qrM6JjUtj5V/wo03EKBcOIfGuz1sZkojEK1pNJf2E+dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268762;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=o+pHWF3ytXNZbolbeTud48/DsW//mM166dQc6j94bbg=;
	b=A9a/JTJOMSPFZySNzojznhBTNNKzOL24jGwsHSHBaBh6pJeQsml/oh6W8nYiwXLdpNqf
	 VwcIRsAUpVXmgFlAFNiOULr+s7N78AGKAKsI/yqigOxuVz4PtoiDNd/UNLFBPVn8/IYT9
	 BsPNDz09mZHfgEDLHjFcoJtaK8jtr4e63DWVa0f7gX17srU1hV74VdY9XmRHBgJGfg7F1
	 UeeJOWSu4RmDK86bIzubcPfqwA+xlhmm9js4x18Sd2oZlhjKgibx4Vs4DiydIzLNciddX
	 9uaPnWo2Wh63Tm8s9QS2fyHO4gWXSF6CN4oVOrjmCyaaKbOJGLUI9HuBu3O1/l8gIdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ypddEBNm;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=sGgsKEtx;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FFA560A3802;
	Mon, 14 Dec 2026 17:19:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FFA560A3802
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ypddEBNm;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=sGgsKEtx
Date: Mon, 14 Dec 2026 18:19:17 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797268759;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=o+pHWF3ytXNZbolbeTud48/DsW//mM166dQc6j94bbg=;
	b=ypddEBNmEkjSh+4hgDCaQpS2nVds9tCvyU0D6ISArRwG24BeY8H/gm6U/xvmiQW7lpJXzV
	U0T10FggUhTiK2NcQubNfbAT28xrKNkMICfAnSXhkKJkjQleiq+c6wKWj2nbqWl2ju7AiE
	Ls0VdhBO3k6hoNZve2eIR3FprqxYPWP6T59CYolv1JM3VJFlNyq5KHhvr5rlIoJw5QH9Vf
	qiGw4+V8UFwdbu0JHJuxi5JQYLnmKwQJ6XY2mCKU2VnmwZNjSHg/f6UALab/tijY+oCwGG
	32tTJPVx4SvBepSWrigWlxS/ignqJhlvxJ1Y9Z7Br68D1QsB9FamP1/zm88//w==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797268759;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=o+pHWF3ytXNZbolbeTud48/DsW//mM166dQc6j94bbg=;
	b=sGgsKEtx6QlNdiVDbBj4VuS9x5syphblrsFb7+LsEgx6MU/czynAnNsqLPegPlcprWUh5q
	1Ah4MH5owqsKyjAA==
From: "Ahmed S. Darwish" <darwi@linutronix.de>
To: sashiko-reviews@lists.linux.dev
Cc: Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>,
	Julian Braha <julianbraha@gmail.com>,
	Emanuele Rocca <ema@debian.org>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ingo Molnar <mingo@redhat.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Frederic Weisbecker <frederic@kernel.org>,
	John Ogness <john.ogness@linutronix.de>,
	Derek Barbosa <debarbos@redhat.com>,
	Zbigniew =?utf-8?Q?J=C4=99drzejewski-Szmek?= <zbyszek@amutable.com>,
	Daan De Meyer <daan.j.demeyer@gmail.com>,
	Luca Boccassi <luca.boccassi@gmail.com>,
	linux-rt-devel@lists.linux.dev, debian-kernel@lists.debian.org,
	linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 01/11] kconfig-audit: Add schema for policy files
Message-ID: <ayAlFQ7_RuJOXPg_@lx-t490>
References: <20261203224916.118064-1-darwi@linutronix.de>
 <20261203224916.118064-2-darwi@linutronix.de>
 <sashiko-outbox-250773@kernel.org>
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
In-Reply-To: <sashiko-outbox-250773@kernel.org>

On Fri, 04 Dec 2026, sashiko-bot@kernel.org wrote:
>
> - [Low] kconfig-audit: policy schema name pattern rejects lowercase
>   Kconfig symbols
> - [Low] kconfig-audit: non-canonical https:// URI in Draft-07 $schema
> - [Low] kconfig-audit: docs_hint schema pattern allows # in URI
>   fragments
>

The three points are correct are now fixed in v3.
