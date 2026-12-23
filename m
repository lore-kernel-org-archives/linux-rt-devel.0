Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016902;
	b=o031d8vc5L1c2j4nfscZlaG5hhVwF6MOlfBbrwp9rBLE3WqrubuDrNgY2yFnP452lu0S
	 oxxnV3EVNjIWhIB9V6eXw9V+Oz6EAnVIUggW4xQl+wU0RaZJEF6pUqFn5JHCF1jcOHJoj
	 2O7leakUsyHtXnJcGEZK+YvGV04pZ1mUzxln6/QYoshwthI/LSTQngxUjIg2w4NTmi+ry
	 2aJgPB7/ntUKi7aBbfcQEMyglrSqzagKAhA2Dc2M0eoCYBPM0poP7QVcLu4W6ETCXUEHt
	 k6TU8oQ3tUWLY4eJgRGhxEU7HSYZWyc8StvNzUw1vozzhnk4DgbUCkeyEOXICzXLcrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016902;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:To:From:
	 Subject:X-Mailer:References:In-Reply-To:X-Last-TLS-Session-Version;
	bh=juNNxAkFaez4fTaEHMb2+k1E3vgy0Wj/Tdo4CIzCj3M=;
	b=eZZlIGsKp+N8EWpUKboP2uX8eFYuSPjkB3VT6QbOUF0MaRMKd/xNEkn1T27LfkNjlrMY
	 JTClEt2JF45U7fuSnVQgN65GB1bnLdzI7kVpVjGLHxQxuwDLuh2fFm2M3yloZUVxOkHGi
	 nhqeg6B1P6rug3Vatfm/9W7U9KwaCJSFr17li8LJY1PNtjWN0/7LDSRulzDhAVZK+x3w8
	 eTdICDPChQFq7N3P+IpFvjbDxPQ3lTbTCLLFFwEINHNwCUvJmyCPVpZZoQBzVQBnvzG2m
	 P53hg9N0cl0fD8VXiD6F0ldvre0ZtwnxeE/XBG3sbpGYnYdGGyfGOW2AXJldmORIgtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=JXAaxvEm;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63B67606A339
	for <linux-rt-devel@lists.linux.dev>; Wed, 23 Dec 2026 09:08:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63B67606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=JXAaxvEm
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 11F8E1A1BBC;
	Wed, 23 Dec 2026 09:08:19 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C40AE6088F;
	Wed, 23 Dec 2026 09:08:18 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 38771103C1255;
	Wed, 23 Dec 2026 10:07:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798016895; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=juNNxAkFaez4fTaEHMb2+k1E3vgy0Wj/Tdo4CIzCj3M=;
	b=JXAaxvEmP/wIHcffVwHePaY305rirwmeph3WfO/WtLBDegWnDdW0TDwO7ozTRtQMxFW0B1
	DvKHSEPa3Y4CT4FnaXzyC+99X2GzSr1cUjajJ/DcEIg7B/W6fBJrkIrsJc6yMdZf9zlzbU
	8QySUd/xyLXAy8kB33iwiWSNc7frB0Ig9PYnBp6uIEGoRW3x/EQnjADc4jQma/czarWgnW
	ZJdin40IvrVPNkHs6PlU6VKS6Gj7JxMy4/yS6pB4BRDmrVWWiPd4Nl3tHzkgO3kQ45ED0X
	/H2uf9SPBUH75FyZ+xINYdcrNSzJtXX/jKMmAfAU5HwNX7yVOS676JjOlVt1sQ==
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
Date: Wed, 23 Dec 2026 10:07:49 +0100
Message-Id: <DNRZSAP0MLKP.38R5US57DCIB5@bootlin.com>
Cc: <linux-mips@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-rt-devel@lists.linux.dev>, <linux-perf-users@vger.kernel.org>,
 <kvm@vger.kernel.org>, "Vladimir Kondratiev"
 <vladimir.kondratiev@mobileye.com>, "Gregory CLEMENT"
 <gregory.clement@bootlin.com>, =?utf-8?q?Beno=C3=AEt_Monin?=
 <benoit.monin@bootlin.com>, "Tawfik Bayouk" <tawfik.bayouk@mobileye.com>,
 "Thomas Petazzoni" <thomas.petazzoni@bootlin.com>,
 <stable+noautosel@kernel.org>
To: "Florian Fainelli" <f.fainelli@gmail.com>, "Thomas Bogendoerfer"
 <tsbogend@alpha.franken.de>, "Sebastian Andrzej Siewior"
 <bigeasy@linutronix.de>, "Clark Williams" <clrkwllms@kernel.org>, "Steven
 Rostedt" <rostedt@goodmis.org>, "Paul Burton" <paulburton@kernel.org>,
 "James Hogan" <jhogan@kernel.org>, "Peter Zijlstra" <peterz@infradead.org>,
 "Ingo Molnar" <mingo@redhat.com>, "Arnaldo Carvalho de Melo"
 <acme@kernel.org>, "Namhyung Kim" <namhyung@kernel.org>, "Mark Rutland"
 <mark.rutland@arm.com>, "Alexander Shishkin"
 <alexander.shishkin@linux.intel.com>, "Jiri Olsa" <jolsa@kernel.org>, "Ian
 Rogers" <irogers@google.com>, "Adrian Hunter" <adrian.hunter@intel.com>,
 "James Clark" <james.clark@linaro.org>, "Dengcheng Zhu"
 <dzhu@wavecomp.com>, "Maciej W. Rozycki" <macro@orcam.me.uk>, "Florian
 Fainelli" <florian.fainelli@broadcom.com>, "Broadcom internal kernel review
 list" <bcm-kernel-feedback-list@broadcom.com>, "Kevin Cernekee"
 <cernekee@gmail.com>, "Jonas Gorski" <jonas.gorski@gmail.com>, "John
 Crispin" <john@phrozen.org>, "Petr Cvek" <petrcvekcz@gmail.com>, "Jiaxun
 Yang" <jiaxun.yang@flygoat.com>, "Wu Zhangjin" <wuzhangjin@gmail.com>,
 "David Daney" <ddaney@caviumnetworks.com>, "Atsushi Nemoto"
 <anemo@mba.ocn.ne.jp>, "Huacai Chen" <chenhuacai@kernel.org>, "Paolo
 Bonzini" <pbonzini@redhat.com>, "Sanjay Lal" <sanjayl@kymasys.com>, "Kevin
 Brodsky" <kevin.brodsky@arm.com>, "Alexander Gordeev"
 <agordeev@linux.ibm.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Qi
 Zheng" <qi.zheng@linux.dev>
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Subject: Re: [PATCH 00/21] MIPS: add PREEMPT_RT support
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com>
 <9936c351-53f6-4b1a-a5e3-f4264c70a005@gmail.com>
In-Reply-To: <9936c351-53f6-4b1a-a5e3-f4264c70a005@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3

Hello Florian,

On Wed Dec 23, 2026 at 2:03 AM CET, Florian Fainelli wrote:
> On 12/18/26 12:42, Th=C3=A9o Lebrun wrote:
>> Working PREEMPT_RT support has been tested on Mobileye EyeQ5 and EyeQ6H.
>> They have clocked a few hours~days each, running part time with runtime
>> checks (to detect bugs) and part time without (to measure latency).
>>=20
>> Cyclictest worst latency numbers are good, going from 12ms to 115=C2=B5s
>> worst case on EyeQ5. EyeQ6H goes from 35ms to 190=C2=B5s. System workloa=
d
>> was a mix of idle / hackbench / mbw / iperf3 both ways.
>>=20
>>     # cyclictest -m -S -p90 -i200 -h400 -q -D600
>>=20
>> Please note that a good chunk of this series is not strictly required
>> for *my usecase*. The goal was to make a read-through arch/mips/ and
>> fix glaring issues. Hopefully others can test and report back; I can
>> give pointers to anyone unfamiliar if needed.
>>=20
>> Below is a list of patches. A star means it is code I can run on my
>> targets. The rest is all theoretical (because platform-specific code).
>
> I gave this series a spin on a MIPS creator CI20 (JZ47xx), Sibyte=20
> (SB1250), Cobalt Qube2 (RM5250) and MTX-1 (Au1500) and there were a=20
> number of fixes that had to be done to be able to enable PREEMPT_RT, I=20
> could submit the platform specific ones. You probably need to take this=
=20
> on your patch series since they are not platform specific:
>
> MIPS: cacheinfo: Use the CPU passed to the cacheinfo callbacks
> MIPS: mm: Read the CPU number with interrupts off in R4K TLB flushes
>
> https://github.com/ffainelli/linux/tree/mips-preempt-rt-fixes-upstream

I'm taking those two patches for V2 and ignored the rest.

> Thanks for doing this work!

Thanks for testing and the patches!

--
Th=C3=A9o Lebrun, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

