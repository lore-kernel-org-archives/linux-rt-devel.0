Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797370108;
	b=uNtobz5muLYJUfgVt2EQEDPnTjnsHB8mLIksBzykw4ySEPu5k8qWKSMiGlL6rqPQD4MQ
	 P8nJMqIyvS6crmAzKKS+N3wD5b+v8xuUspND2F+MkxOalZkRPaC872zvR+xUYtPw7vfJU
	 fHSxt+DaeskpE8+GzXKzLMCjQjh+jzUrzKNn0zPDofnssBfOzDgjo0EX2gohXk9HEL5Wn
	 ShzsrysF5HY1RaNJMCBAX7yMsJ7jzRBpvVIREeqKtcECxrb29BaBrJggB+AoOTyr2vVn0
	 p067Fip3XmD2TLH/uKeZBz25voY1pwBJWB9o3Rzj3HvWz4lNMZQIWxiWf+UlfALRDfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797370108;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=lQGxpMb9WVaFA1+11CneiNcDVHEoxfNw23HzPApF0AY=;
	b=a/DJdLZz1ioXveTAgpXWsKNt/Stji7WneMsNveNsEOXjQk0dEo2aRAIZBWAJh7mhy4qV
	 SshOLGGkv3JiXkxo6/kslkhfP4zeJfgp4End9aGQQTdMQfOpE+iiRXNGR+iA7kvfJM9mx
	 DGCcOcTptUwHbC7PzXzyrGU10vgizRS6zNqmQCYSRZXrYmNMiufHT0co6SbQyLGn0X7hL
	 L2xex3m0hfLPrZrpkO6vAJd4uc0VkRQ518pjUedD+PdeLRxGrfmS1XDGGU+dYQ26HMALB
	 gRCS+QDFKdKMPmQ8dTYJlk5Zck9qwNMS265U81mtbe4vnWk6+JuWaS1PAHYkRgyKSfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=S1LB4Y+s;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="NPbVApr/";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82FB0606A31D;
	Tue, 15 Dec 2026 21:28:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82FB0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=S1LB4Y+s;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=NPbVApr/
Date: Tue, 15 Dec 2026 22:28:22 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797370104;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=lQGxpMb9WVaFA1+11CneiNcDVHEoxfNw23HzPApF0AY=;
	b=S1LB4Y+sKiUhvUM2YVl35+XiCrXbvc0gA3/KZpVNp4ir76Z6nXK7Sx2bGJF2CXBHyC+6IM
	4EeCdU6ZouzgkjY0nXupo0sdoWF1OXSRhAoJnVEbAWkJBWvl9B7EIYJEB/07lnm9w1D6LS
	Jo95ea80MEW6NBmRAlbUuz6K44tGgH9LosZMKyDXcOUFYBzb0ikRVQPDRskmDXz+kO5m/0
	HqqA4AJ4187SeT5PFQMdSfqusTZXIUDvQdXZwsz2Lxuomdj5qvmZVneJKaMP93raDqFAnp
	kD0UGjcORvipBHCJycOzWU2S6WurjZnMItbxXgcrfcmtuAsiTvup05vqyqnywg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797370104;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=lQGxpMb9WVaFA1+11CneiNcDVHEoxfNw23HzPApF0AY=;
	b=NPbVApr/UBQPG3zgO2y+Z/OufjbcpWVmJcaSzTmzmzJv9w/DPZCBrw/Tg18swtkhgpGCBU
	+34IZp+hyKKfmGAA==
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
Subject: Re: [PATCH v2 06/11] kconfig-audit: Introduce policy overlays schema
Message-ID: <ayGw9iyvM6zzGYEa@lx-t490>
References: <20261203224916.118064-1-darwi@linutronix.de>
 <20261203224916.118064-7-darwi@linutronix.de>
 <sashiko-outbox-250778@kernel.org>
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
In-Reply-To: <sashiko-outbox-250778@kernel.org>

On Fri, 04 Dec 2026, sashiko-bot@kernel.org wrote:
>
> - [Low] kconfig-audit: overlay schema accepts selector-only no-op rule
>   entries
> - [Low] kconfig-audit: policy-overlay-v1.yml title omits overlay
>

Good points Sashiko; now fixed in v3.

Thanks,
Ahmed
