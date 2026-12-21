Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797871801;
	b=3Mtm8Iz47XSEqGw01xeKByXTliQAqak/JSSTytxyo+Z+PfUY5o+/xLmCp6GxKe1mtssy
	 FcOj7A/zu7Nuajp98L7XBTp227fwYqnslNe/j4t3mRAvz0BqMjvAkr+s9kinmqZW0nhbB
	 c7ZGSQJh196s/9XouUhdGUtErPQv/QoUa213D1EHpSTNdVIQx4/Tdu7miDDr1XIbEPQ3V
	 pQrIWtW33KnpkornImLZCykI6kPDJ/+O79yIWTRNZM3DBH74UGx6kFMr7wqO8kR+87AJf
	 nNacqJp10F5ReEHZG25yHrzJa7rBtPNi7PDA0x4qizhg+Ywqxcpw+7wYzhrqp4uY1IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871801;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:From:Subject:
	 Cc:To:X-Mailer:References:In-Reply-To:X-Last-TLS-Session-Version;
	bh=QtJDwSoLnRKRVnp5mZ/8HTg9rZ7UbzkBS0b1RdCpN3A=;
	b=Tf5jsMD1dzDfCoMABUA3p2R+icZDB2WLLHk4Zf1TpgCYXb8nxXIeclwFjpekuSV2QD6V
	 VvnYoNSXFgXf+Wk8Ga2y/6zX35S93VvJQwmmyFkVuxx5C5CQBbUeEySqxCu5CXaAJwOaE
	 lNGc0L1wN9tfZzI6ZOZmM/akwHZCDvUIlkptiuSBV6N364+rnoG+fc2N8YNFl/WOHJ7kS
	 oR3JL51VFba+Q1wBa2i7CoBNIoaRm2rZoiUYv20KVin5AHhD22cvGzNuuds+isy8QRD3C
	 HLPfqiTaqzHtoSabwRqLhwgXBoXdkgsZ4jriCbBl+xOx/2idiM8KApI0GA6J6JnUDQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=eblsVLh7;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAC99606A31A
	for <linux-rt-devel@lists.linux.dev>; Mon, 21 Dec 2026 16:50:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAC99606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=eblsVLh7
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id B60BC4E41A76;
	Mon, 21 Dec 2026 16:49:58 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 5EB8F60360;
	Mon, 21 Dec 2026 16:49:58 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 14C16103C1963;
	Mon, 21 Dec 2026 17:49:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797871791; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=QtJDwSoLnRKRVnp5mZ/8HTg9rZ7UbzkBS0b1RdCpN3A=;
	b=eblsVLh7E6ZbEReorCdnNEP7jX+YpWKdcqyQ3QXwJ2xYRB+0sRyt/355wJeBl97GJyIcQV
	2NVJlVjcZNAUP+skHVJPUZ4AXyGtnfl8aOqo/hpZFwt/jOkc15MU40sGUMXntJKZlYUkCx
	j1J66fRCVG3aexbyKPGNFB2La1yUUuvpD3Vnm7pZywiEVogWgK/fL3PFBprkG6saICIRmX
	QyQSrylwOttfJYQtzN2Ndyoezrlr3XEIP2mCis3odJncoanWSR3INIeFkQkEqZfXkI98/Y
	NBfUZfNfbSnD3QO+MGNKsulpOxwEbOj8F/FcJ62g0wD4eBfLl1+yvi1I9N9TaQ==
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 21 Dec 2026 17:49:36 +0100
Message-Id: <DNQKCRT0YS6H.OXD2FD8A94NZ@bootlin.com>
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Subject: Re: [PATCH 21/21] MIPS: Allow to enable PREEMPT_RT
Cc: "Thomas Bogendoerfer" <tsbogend@alpha.franken.de>, "Clark Williams"
 <clrkwllms@kernel.org>, "Steven Rostedt" <rostedt@goodmis.org>, "Paul
 Burton" <paulburton@kernel.org>, "James Hogan" <jhogan@kernel.org>, "Peter
 Zijlstra" <peterz@infradead.org>, "Ingo Molnar" <mingo@redhat.com>,
 "Arnaldo Carvalho de Melo" <acme@kernel.org>, "Namhyung Kim"
 <namhyung@kernel.org>, "Mark Rutland" <mark.rutland@arm.com>, "Alexander
 Shishkin" <alexander.shishkin@linux.intel.com>, "Jiri Olsa"
 <jolsa@kernel.org>, "Ian Rogers" <irogers@google.com>, "Adrian Hunter"
 <adrian.hunter@intel.com>, "James Clark" <james.clark@linaro.org>,
 "Dengcheng Zhu" <dzhu@wavecomp.com>, "Maciej W. Rozycki"
 <macro@orcam.me.uk>, "Florian Fainelli" <florian.fainelli@broadcom.com>,
 "Broadcom internal kernel review list"
 <bcm-kernel-feedback-list@broadcom.com>, "Kevin Cernekee"
 <cernekee@gmail.com>, "Jonas Gorski" <jonas.gorski@gmail.com>, "John
 Crispin" <john@phrozen.org>, "Petr Cvek" <petrcvekcz@gmail.com>, "Jiaxun
 Yang" <jiaxun.yang@flygoat.com>, "Wu Zhangjin" <wuzhangjin@gmail.com>,
 "David Daney" <ddaney@caviumnetworks.com>, "Atsushi Nemoto"
 <anemo@mba.ocn.ne.jp>, "Huacai Chen" <chenhuacai@kernel.org>, "Paolo
 Bonzini" <pbonzini@redhat.com>, "Sanjay Lal" <sanjayl@kymasys.com>, "Kevin
 Brodsky" <kevin.brodsky@arm.com>, "Alexander Gordeev"
 <agordeev@linux.ibm.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Qi
 Zheng" <qi.zheng@linux.dev>, <linux-mips@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-rt-devel@lists.linux.dev>,
 <linux-perf-users@vger.kernel.org>, <kvm@vger.kernel.org>, "Vladimir
 Kondratiev" <vladimir.kondratiev@mobileye.com>, "Gregory CLEMENT"
 <gregory.clement@bootlin.com>, =?utf-8?q?Beno=C3=AEt_Monin?=
 <benoit.monin@bootlin.com>, "Tawfik Bayouk" <tawfik.bayouk@mobileye.com>,
 "Thomas Petazzoni" <thomas.petazzoni@bootlin.com>
To: "Sebastian Andrzej Siewior" <bigeasy@linutronix.de>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com>
 <20261218-rt-mips-preempt-rt-v1-21-860f28dc63e9@bootlin.com>
 <20261221151639.QEVh267w@linutronix.de>
In-Reply-To: <20261221151639.QEVh267w@linutronix.de>
X-Last-TLS-Session-Version: TLSv1.3

On Mon Dec 21, 2026 at 4:16 PM CET, Sebastian Andrzej Siewior wrote:
> I've been over the series, this looks fine.

Thanks for the (quick) review Sebastian!
Now onto reading the inhumane reports.

Thanks,

--
Th=C3=A9o Lebrun, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

