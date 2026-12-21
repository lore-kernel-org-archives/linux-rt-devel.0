Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864634;
	b=nM94CC0Zy4GPPd9OmQjJr9/AnWgeWAHXmH9B37PEZeYMqCt4OWgzR/RIuyg6mWgHwglK
	 NjONuQROrEuGpEK9Ln4HEUiKNmKq+9ngsA0VYCKHR1dVK9Mwf83KdCqaPt17nHJhJoo/J
	 kqOw4O3cYiFnQdtSQ4PD3p8pMjsoLRfcHREgnm2pHh79WENaUVZwM7KFk98feGUaY5PsU
	 Ne7OmB34pFDDEf9Qi1KzYaESEXiByjNGq0lI1k3Sh4cYh/21/N3wWKAQ5zHzRBC5hTAXT
	 gIvYQSuj08Fg8PYFHARwwcy5cCKI9McP5/hreNYi6E9F60qjGXFaSQeaU9udJT79MlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864634;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:Cc:To:
	 From:X-Mailer:References:In-Reply-To:X-Last-TLS-Session-Version;
	bh=Cj7EjbpRTmzxyS0vzXNrw6bvZwTQSxrEYmP+odJlCl4=;
	b=MO+m72HwbfhTCrJMPdlvbKbCA3dRNTlychSlG4Vrfrl0Uy8eQxQw+XMUWqKGR4MMjqgw
	 gdUjsfRrXpGomEVJveyQ9u84P+P033yi5oJ2/67EZf7tubcTralTOa13K83FOOJCv6rWY
	 x8TnpYXs1mhjabEFTp2expeyA0EPeR/CL4RztR/rd008mC3CV7FZGGhTK+z3dkUZv6gtV
	 7udyC/BT9Z9Rb64EL2xfqPA2x24Li9x12+r0Gx1lONOXh/7okrXp2llsdWgr3ZgWeJ7gN
	 j1HaR+AI0qPwxnztQJAKAHa7fANqvxUeRKeBgmCuJyJjzhyEwH42uUqN0ZvAKHViwug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=jxtclxMO;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0C6F606A333
	for <linux-rt-devel@lists.linux.dev>; Mon, 21 Dec 2026 14:50:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0C6F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=jxtclxMO
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id CF86DC10B72;
	Mon, 21 Dec 2026 14:50:49 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 75B6C60360;
	Mon, 21 Dec 2026 14:50:30 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C6BC0103C10F8;
	Mon, 21 Dec 2026 15:50:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797864628; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Cj7EjbpRTmzxyS0vzXNrw6bvZwTQSxrEYmP+odJlCl4=;
	b=jxtclxMOnSf1gDvO6ivTxboQKGedL6wVKEuiZZGe49y3V8DZGp5jCTuiNj/1RFav1SIGpa
	OzmJZ2oq5O+cAuvtZrXKW6BjR+TZ8jnpGU72AScCvv6YEtLDYTDwwxP6kvwCMQQOaOOZDg
	OGkiH0OMqTgQ/Q6OiCLdTvbwMzQDtSYyp8owSTjChVI4zVnGu7qHwuPMAxg11VdwxHy8yS
	xn1FNz+MvPQlgFntiXt0tmzPEDFc5HuuGNSfGOyUgL4WwXJgZeXQ0Diwpjl5haN9INQCAL
	niBi/GmDHEv4BooDCFXg2zXOsTXtOMB1/GlocOASI4W3N0KaPIFT8pChV6jyHA==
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
Date: Mon, 21 Dec 2026 15:50:09 +0100
Message-Id: <DNQHTBI2CM4Q.TG96OG05NV6Z@bootlin.com>
Subject: Re: [PATCH 00/21] MIPS: add PREEMPT_RT support
Cc: "linux-mips@vger.kernel.org" <linux-mips@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-rt-devel@lists.linux.dev>,
 <linux-perf-users@vger.kernel.org>, <kvm@vger.kernel.org>, "Vladimir
 Kondratiev" <vladimir.kondratiev@mobileye.com>, "Gregory CLEMENT"
 <gregory.clement@bootlin.com>, =?utf-8?q?Beno=C3=AEt_Monin?=
 <benoit.monin@bootlin.com>, "Tawfik Bayouk" <tawfik.bayouk@mobileye.com>,
 "Thomas Petazzoni" <thomas.petazzoni@bootlin.com>,
 <stable+noautosel@kernel.org>
To: "Jiaxun Yang" <jiaxun.yang@flygoat.com>, "Thomas Bogendoerfer"
 <tsbogend@alpha.franken.de>, "Sebastian Andrzej Siewior"
 <bigeasy@linutronix.de>, "Clark Williams" <clrkwllms@kernel.org>, "Steven
 Rostedt" <rostedt@goodmis.org>, "paulburton@kernel.org"
 <paulburton@kernel.org>, "James Hogan" <jhogan@kernel.org>, "Peter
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
 Crispin" <john@phrozen.org>, "Petr Cvek" <petrcvekcz@gmail.com>, "Wu
 Zhangjin" <wuzhangjin@gmail.com>, "David Daney"
 <ddaney@caviumnetworks.com>, "Atsushi Nemoto" <anemo@mba.ocn.ne.jp>,
 "Huacai Chen" <chenhuacai@kernel.org>, "Paolo Bonzini"
 <pbonzini@redhat.com>, "Sanjay Lal" <sanjayl@kymasys.com>, "Kevin Brodsky"
 <kevin.brodsky@arm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>,
 "Andrew Morton" <akpm@linux-foundation.org>, "Qi Zheng"
 <qi.zheng@linux.dev>
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com>
 <86a9675b-1c87-4d31-a970-0fac742e6f85@app.fastmail.com>
In-Reply-To: <86a9675b-1c87-4d31-a970-0fac742e6f85@app.fastmail.com>
X-Last-TLS-Session-Version: TLSv1.3

Hello Jiaxun,

On Mon Dec 21, 2026 at 3:00 PM CET, Jiaxun Yang wrote:
> On Fri, 18 Dec 2026, at 8:42 PM, Th=C3=A9o Lebrun wrote:
>> Working PREEMPT_RT support has been tested on Mobileye EyeQ5 and EyeQ6H.
>> They have clocked a few hours~days each, running part time with runtime
>> checks (to detect bugs) and part time without (to measure latency).
>>
>> Cyclictest worst latency numbers are good, going from 12ms to 115=C2=B5s
>> worst case on EyeQ5. EyeQ6H goes from 35ms to 190=C2=B5s. System workloa=
d
>> was a mix of idle / hackbench / mbw / iperf3 both ways.
>>
>>    # cyclictest -m -S -p90 -i200 -h400 -q -D600
>>
>> Please note that a good chunk of this series is not strictly required
>> for *my usecase*. The goal was to make a read-through arch/mips/ and
>> fix glaring issues. Hopefully others can test and report back; I can
>> give pointers to anyone unfamiliar if needed.
>>
>> Below is a list of patches. A star means it is code I can run on my
>> targets. The rest is all theoretical (because platform-specific code).
>
> For the whole series:
>
> Reviewed-by: Jiaxun Yang <jiaxun.yang@flygoat.com>

Thanks for the review!

> I took a close look on generic part and KVM, as well as Loongson/Octeon,
> while loosely looked at other targets.
>
> Will test on Loongson64/2EF, Octeon. I assume you tested on I-6500? I'll
> also try boston if I got a chance.

Indeed, I tested only on I6500-F cores, which are used by both EyeQ5
and 6H. That isn't a great amount of variety.

Thanks,

--
Th=C3=A9o Lebrun, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

