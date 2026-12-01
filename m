Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113428;
	b=LwtUGOZHMstghypTNYjtO1nHvkkgotQPm2UVmdH2rhSG15W/adbKknNgAeoO9NwDGgdj
	 VH3wvbt2J6FGMXBvAIjTVhD2PQ2PGk1FUrJ0+mDjg9yYDNhpEyru0nRU90P+JwLpA5M4R
	 EVzNpmX2hOCk3vCBI90QXbGMJO+2ihqqNLUO+cpP4w6h4zCaoRONr68XkOMCZXuU8pMs8
	 Uy2/aMNSSfCpQWZ8HSDtq9t2l4DCHyQMXgQllA982PJ1CxRKA6pPC9++HB+vm7taxrFac
	 IQUQdGNUTqXmU7fePnvKeO5SP//sqaMLiYrlnVRRNG1IVsRcX6XwP/N1gblq3yd+02w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113428;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=9jqRnwk+Zq4+rX0H4PFV+Mui9WJ+oq1Xbc45BloYTNs=;
	b=dB2LDbLdD4iR+EeRNjomoVYBA0LIUU/VhQmw76RTq33jdgf6SkM24QpaDvWvGMsAWXAj
	 CTCOVfWhtjj6v+5nbKoPzkVgbPaFtxHKbBEUB8QBnILEyra+SZtMROaT0vv1mkL/Yq6M9
	 pEkYWN5HhDI7lB4lQL4jzj+PANt2O+oRgdBncjgOMmVHzRR8c7+bFgYFJ09gOcj47IN6z
	 LBeONBD2xPv+hp7BICHgbbUFyxbX9majdX6jvvE7S9ILtho6AWO7mf7EDQgR5RrWSgaKt
	 uge1+RR9V3H8YiDURKGUFLPLIyYUQ4u0msOVq2uA85PIJFPYlw0cgac2ebVOpVZ12Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="jdS9/V+x";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=w7tuFQwu;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A65D606A320
	for <linux-rt-devel@lists.linux.dev>; Tue,  1 Dec 2026 08:23:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A65D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=jdS9/V+x;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=w7tuFQwu
Date: Tue, 1 Dec 2026 09:23:45 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796113426;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9jqRnwk+Zq4+rX0H4PFV+Mui9WJ+oq1Xbc45BloYTNs=;
	b=jdS9/V+xjvLtZnO5fbjJ+mfIPeIX8bkaSdDF7SoM5CzUeq6ZP27TgnJ+XXedjeHV7G/dhu
	25eZdADjulhbdLn1w4HTPRk5PBgmxMovQU6ekO5HUFFEdoTgkCpRyIRQkpuquATyJEXHyG
	YCgXP1fXtFdyQe/nZKeQC1zmlj0soOlt0cz3b6KXEeUHo3R0baGj4p1x4nMmPvmfc4jm9a
	pHoqgIN9+eSc5beuE6x06fLRDyhjxand5UbGZRzf/bhHydouv283PdFHAzJNr96DO35ywn
	YbXfokHmvZaHp3IKIq4CoCU98AgcViuwpK4xVv+WFU7P1tjuhxxPDS9TXhIU5Q==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796113426;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9jqRnwk+Zq4+rX0H4PFV+Mui9WJ+oq1Xbc45BloYTNs=;
	b=w7tuFQwum9ONFRnPvHxKFmNF0cvB+RJL5heCMKPGWQdJ4GauutxW4wLxI775NFYelpdmIL
	kTiT5cfrFjtMurDQ==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Andrea Parri <parri.andrea@gmail.com>
Cc: Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Clark Williams <clrkwllms@kernel.org>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Vlastimil Babka <vbabka@kernel.org>, linux-rt-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] irq_work: Fix use-after-free of hard irq_work on
 PREEMPT_RT
Message-ID: <20261201082345.F1_U8X0W@linutronix.de>
References: <20261130093516.5653-1-parri.andrea@gmail.com>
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
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20261130093516.5653-1-parri.andrea@gmail.com>

On 2026-11-30 10:35:15 [+0100], Andrea Parri wrote:
> On PREEMPT_RT, when the architecture has an irq_work interrupt,
> irq_work_sync() on an IRQ_WORK_HARD_IRQ item spins until IRQ_WORK_BUSY
=E2=80=A6
> Fixes: 09089db79859 ("irq_work: Also rcuwait for !IRQ_WORK_HARD_IRQ on PR=
EEMPT_RT")
> Signed-off-by: Andrea Parri <parri.andrea@gmail.com>

Reviewed-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>

Sebastian
