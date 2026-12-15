Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366706;
	b=BptV5bRaOzqgSIJ74/7CoI2rL0Z6+lH7XfLRT9Grd1Km5EeR9PJ1qrVY89MFY7v3QKB8
	 x7B0JV64dM8wKkoap1g4dIJ9w2guHyOQF0/pJkIy68R+aWS9Fq67NUNj31/xHFoK4TLmB
	 1WGo3EpPwhDtLPDfOGZZwlDlGQPM+dqmMGEgDjZoGunSwxap6owNtOlU1weAGrYAC72zs
	 +MtD+DMtHFuuGwt7rUO8Rk5kLDVZwULIPPQWQTWrchGggKscxjITvt6lu05/dU7s3/x7j
	 h/a2F3PV0URoLsJrkrpAyyFKxnW0xC45t/zDZ1YI6YXlER81AURRUjox3ajwBTYZlRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366706;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=pTRvUusxrbdF7y0nWgeuRLiHXfAhGMolE+PSiJU/Bvg=;
	b=B8ViXZ7emR6pdd17J9kHTWoj/8Oj2ad1P8zTFHYOwxN4k5jw/TmJL2M9VDVqiMicBWp5
	 7nWPP1b1iw3Yp7XC0EUiASzB9HtSc+4A96dAxj40P7N+ER06yM6MMcvRkkQj0pZnLpIZN
	 CRq8o71ZbICR7sM9GP1Zh+7RpUInfG8sEIyFeLL1E8zltrkG3X+gJ6aehJlKXWIscUMoL
	 gVhw7xt3dNc2jPIbJGVOUe7SgJEoce/ZzrYgkgHWC9rIOCRnunzbIB9VuGM0bFthF6Lpq
	 hlZafuISfVft49plNkmMaQPNm3EP/r2j/S4CDmgpK4TRv0y8CQKNBMoH4rkL1EJqz4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=1hHl8rzB;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=S9tDEPqx;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29C53606A31F
	for <linux-rt-devel@lists.linux.dev>; Tue, 15 Dec 2026 20:31:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29C53606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=1hHl8rzB;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=S9tDEPqx
Date: Tue, 15 Dec 2026 21:31:42 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797366704;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=pTRvUusxrbdF7y0nWgeuRLiHXfAhGMolE+PSiJU/Bvg=;
	b=1hHl8rzBQLKAANS3QT+F7tx3N6WR0bmP07hrTuhUn6910Tx1U3h8ydzK2WS29iXHKh/OdA
	hucAdvlCMgQqBYfIAzmRBBTNJgXL7DwueQzbdNSMdjqh2NsXZ2FAdY2IJJlqNq5KU3/QtY
	auBnDsbhd62XJHERMEF1jO9/gRwBR6C5k+JZycs0UqEXiR9zLulH61om3/G164WNw2mjKu
	ruQWvsL6I75cPqGS4ycmtf59tXKaA316TKFF6GdJdzZSMfjIrOHjvgw060lIknPOW16U9V
	6rIvGdsfpmIg0TFfTRa0JfcuZkokS9hWcbTo7kTEIGUT0JMkObjtQTBbgbt82g==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797366704;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=pTRvUusxrbdF7y0nWgeuRLiHXfAhGMolE+PSiJU/Bvg=;
	b=S9tDEPqxT6V/F8CaVCC98J5+cHZgNdNS3XhdrOgb3YiQPYnJ33b4rOTTk1myny62pEiEdJ
	Ia6iUaJaevLOBHBA==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Jamal Hadi Salim <jhs@mojatatu.com>
Cc: netdev@vger.kernel.org, Jiri Pirko <jiri@resnulli.us>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-rt-devel@lists.linux.dev, stable@vger.kernel.org,
	Victor Nogueira <victor@mojatatu.com>,
	Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH net v3] net/sched: sch_frag: keep the fragment state off
 the per-CPU lock
Message-ID: <20261215203142.5_lBPUJQ@linutronix.de>
References: <QDISC-R0QC.v3.r0.20261214121019-1@mojatatu.com>
 <20261215180733.ntXzcWsr@linutronix.de>
 <CAM0EoM=ftT_3kgc3ju7G3kDweckbncciG00UbXnVted31qaLow@mail.gmail.com>
 <20261215192719.FnJszyqC@linutronix.de>
 <CAM0EoMkjgj6vii56BTSh8SOSKxr=NNXG4P9Uh6SA+Of3cA+q3A@mail.gmail.com>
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
In-Reply-To: <CAM0EoMkjgj6vii56BTSh8SOSKxr=NNXG4P9Uh6SA+Of3cA+q3A@mail.gmail.com>

On 2026-12-15 14:57:46 [-0500], Jamal Hadi Salim wrote:
> True, c129412f74e9 introduced the feature, but re-entrancy into that
> path was never safe; the shared scratch was clobbered from the start.
> 20d677d389e7 is where re-entry became fatal (RT deadlock, non-RT
> recursive-lock splat) and where the bh_lock/root_lock inversion
> enters, so that's the regression that earns "net" designation. The
> Some context: paragraph tries to explain this.

Okay, thanks for clearing that up. It was not obvious to me that
re-entrancy was possible.

> cheers,
> jamal

Sebastian
