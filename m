Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797987822;
	b=5VyOyDyPoQJn9KIfUIgodxG84CEnFHHOXIRxAhOCDSRTqria+iiIYZU4kPcR8hUD2TzF
	 +cFFvLdhIb4ehKZRPTzAIM8DVtRo2JffKkYggqyr3lCuZZoR+so4+/T6UISYeFptOCXzy
	 CeRcxqqeHReIna4k/FaKrlgYUOOciOlk+D2mYg4OqatFy8g+fA0DPQ1am7sStzOVphnYb
	 LDqISjX3V7c+lY8IfTf0sQbagnKXguQp7FcpWQ64wwCcdwUCVDZaU56g67HFZ3z1LMeR8
	 SJR95FOHnABeOLngCPdQk6me/Xz9JzCwAbCfiAE0ClF+0S1ZnDa9ftq942GJpt41yrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797987822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=qL/xE5YnOZ9GYrB6C++Oa4VcpSj2fqXSbBclHKWj3Po=;
	b=FsVbm7jS7BUDTCMh4LQjpgFD0juMJEunaBaJkjqV5fFnEX1frQPCJ2Rc+XbbOKlx/3YD
	 EFvPU1dx8r0pSzVribgx5dwhgM1jomEir8IJadhlWY6d+3zNMTyD46l2o5o5Ig5fjdUfK
	 KvI7KOAXyq5oAjAdn6hP6LKvmZDtaSp731uWw23HvwPnt92WA2jFDOpk0aZaDQNRMrCWQ
	 SO+YvjMmPnWrpcTIkYXAhqPvwaQYvUvxn+4wHhdpfdDUCWdC4+YaGQl/AaCzU9+XRiAg9
	 Q1TAYgcykcFRHMameCwE0af5pp81XHysR3ReUYKb9q1fzasp+5i/0L1bCS46XLivZ/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xEcPTXjT;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DC70606A336
	for <linux-rt-devel@lists.linux.dev>; Wed, 23 Dec 2026 01:03:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DC70606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xEcPTXjT
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38ab58f2d41so3123991eec.0
        for <linux-rt-devel@lists.linux.dev>; Tue, 22 Dec 2026 17:03:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797987820; x=1798592620; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qL/xE5YnOZ9GYrB6C++Oa4VcpSj2fqXSbBclHKWj3Po=;
        b=xEcPTXjT11UggZyAGoHuEEWTM97jyZ0+9OcF3rC0t3qgDlhw/zRewIahdptfjLIcCo
         khonC5V5PnPdXQ6WDjYNkTCSE40pgqo1OmZEj7b5RwtKoesFtygmAveexeMlrUA+BAaE
         rn0aq7zr4WucTgipKjXv5AU19+BnyEODwp3T6SPPTfOE2l2G3e33SpgozYKaG1XIlsAB
         UXIr91fcpAzA0NWJxcTwY9Ak7NDLKcq0+expz1fNP4+ID2/+sOMsMwHtmfJug2y7chLf
         4lL3And8DsZwHOgEoHB9GI7sAHGfLYgLk+a/PHJKwKkbdUwPhPfJ04NQ6gOlYd1bUsXm
         kJfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797987820; x=1798592620;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qL/xE5YnOZ9GYrB6C++Oa4VcpSj2fqXSbBclHKWj3Po=;
        b=NpngIjmqlDB+8lDDUTFd6GIhKbcxMt8d+HEjPMyxs8g8i9GrOJl+e6eKI147aMS/aL
         RkvglJ18nSOioi2tN48BySKMrJTFZ4DLTBCvky7D9nIT/NqDMS7bIafZKngmwBpyv7fZ
         cpOxiA6vSBQLm1N5onGEvzQZZzIJ42rX3a9Q4KkTP2nfMJhac8uEJHFMPoP0Fw4T4asr
         GtIiPgz22vyaLbeNM+dauQvhpSIIO0dst3PKE5aWHipSEVwcIyKHRphRiB0ySlazFpQg
         2BZ0KN9n3shvWVPF6YTb9X3t6OBznAYHhrY/mMcUE+aTSeL3wJkyWeDGEwGDSHlbSSIZ
         QpNw==
X-Forwarded-Encrypted: i=1; AL+hErHjxHpt4RW2zkUfFsZQ0NTFe0AeuOsTHxZp9/dzQXHn4NZ6eMEzPbUKwUk1J7yhGppw67DYflcezKw0tg4fmg==@lists.linux.dev
X-Gm-Message-State: AB4q+uE6CECjtmygXzBVpvNtZIsG42Arg4oOIEd/sjuHpKIIS9pAerQe
	zqSGY0WNQhYWWaRb4vGK8bjqCMHvzRYNAsqjPH006NfJ5qfIPwR2BZWh
X-Gm-Gg: AZFdTZfX5xODjlvGv0w03DDj0IFw9LNHs3OG2T8Cd0GBafwWHv+59JthZMCLB3P0RIX
	MqsTuu0EKAvA3baPBoXXDuiND25JlAmoUFORqgE6LSEb0RzoEylCGA5iISybdIkSVOaPvHVqFh+
	f2qosruEkbT/EviO5ruo83MPyG4O+UFy5pl8skUpQmmyS/LI6FZ5S5kI17s54kGn+SvWUvxY9fx
	2k+FyTF5FNRDf8CXZX6LusAG3sU1g+sxBhYcs3f5C4NV1GwaV0MGCSDkgbtnS/gx3xzOG6eBmDf
	h038rjs17AiF6fikoZz68lVgpenZwZu8arnitKERFEOjWVPyWYFbCSIiS3cZDpsto6rhbJ/bB4y
	9ZgoxE/TEw0ooJxU2sqKAEfbipldh+gPcIG3xT6f3PucJKgGoq0ovkitGgsm/Q/rFmj7mA4f/KB
	M5tvBhW3xyuEWfEHgTvFpQl/l5VFBEDhv2Gd+9H0E5ZFKbaBt8XgJ/tLAZ7p0fHwCdVNDkujIVK
	vgesNTqWyDwXPr6WlveFKT8+PU8A/r4QOcy0mf05WjhoNXZs59Fpd0WHK4Lcmwu1d0HSldR0FUC
	skUdjuirCJeqkQqgZEE5+rRl8w92sFJfQINK7wBA8aViRqqUmkFjfqiE95NQxITnmy2vnTyQO2I
	FpAGUV6dajvyv67ba587jF3Ya
X-Received: by 2002:a05:7301:3f16:b0:387:cb1:2214 with SMTP id 5a478bee46e88-38b2790d954mr4979333eec.22.1797987820121;
        Tue, 22 Dec 2026 17:03:40 -0800 (PST)
Received: from [192.168.10.126] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a363e7csm37058729eec.17.2026.12.22.17.03.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 17:03:39 -0800 (PST)
Message-ID: <9936c351-53f6-4b1a-a5e3-f4264c70a005@gmail.com>
Date: Tue, 22 Dec 2026 17:03:38 -0800
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Florian Fainelli <f.fainelli@gmail.com>
Subject: Re: [PATCH 00/21] MIPS: add PREEMPT_RT support
To: =?UTF-8?Q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>,
 Paul Burton <paulburton@kernel.org>, James Hogan <jhogan@kernel.org>,
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>, James Clark
 <james.clark@linaro.org>, Dengcheng Zhu <dzhu@wavecomp.com>,
 "Maciej W. Rozycki" <macro@orcam.me.uk>,
 Florian Fainelli <florian.fainelli@broadcom.com>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, Kevin Cernekee
 <cernekee@gmail.com>, Jonas Gorski <jonas.gorski@gmail.com>,
 John Crispin <john@phrozen.org>, Petr Cvek <petrcvekcz@gmail.com>,
 Jiaxun Yang <jiaxun.yang@flygoat.com>, Wu Zhangjin <wuzhangjin@gmail.com>,
 David Daney <ddaney@caviumnetworks.com>, Atsushi Nemoto
 <anemo@mba.ocn.ne.jp>, Huacai Chen <chenhuacai@kernel.org>,
 Paolo Bonzini <pbonzini@redhat.com>, Sanjay Lal <sanjayl@kymasys.com>,
 Kevin Brodsky <kevin.brodsky@arm.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Andrew Morton <akpm@linux-foundation.org>, Qi Zheng <qi.zheng@linux.dev>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, linux-perf-users@vger.kernel.org,
 kvm@vger.kernel.org, Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>,
 Gregory CLEMENT <gregory.clement@bootlin.com>,
 =?UTF-8?Q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>,
 Tawfik Bayouk <tawfik.bayouk@mobileye.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, stable+noautosel@kernel.org
References: <20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Théo,

On 12/18/26 12:42, Théo Lebrun wrote:
> Hello all,
> 
> Working PREEMPT_RT support has been tested on Mobileye EyeQ5 and EyeQ6H.
> They have clocked a few hours~days each, running part time with runtime
> checks (to detect bugs) and part time without (to measure latency).
> 
> Cyclictest worst latency numbers are good, going from 12ms to 115µs
> worst case on EyeQ5. EyeQ6H goes from 35ms to 190µs. System workload
> was a mix of idle / hackbench / mbw / iperf3 both ways.
> 
>     # cyclictest -m -S -p90 -i200 -h400 -q -D600
> 
> Please note that a good chunk of this series is not strictly required
> for *my usecase*. The goal was to make a read-through arch/mips/ and
> fix glaring issues. Hopefully others can test and report back; I can
> give pointers to anyone unfamiliar if needed.
> 
> Below is a list of patches. A star means it is code I can run on my
> targets. The rest is all theoretical (because platform-specific code).

I gave this series a spin on a MIPS creator CI20 (JZ47xx), Sibyte 
(SB1250), Cobalt Qube2 (RM5250) and MTX-1 (Au1500) and there were a 
number of fixes that had to be done to be able to enable PREEMPT_RT, I 
could submit the platform specific ones. You probably need to take this 
on your patch series since they are not platform specific:

MIPS: cacheinfo: Use the CPU passed to the cacheinfo callbacks
MIPS: mm: Read the CPU number with interrupts off in R4K TLB flushes

https://github.com/ffainelli/linux/tree/mips-preempt-rt-fixes-upstream

Thanks for doing this work!
-- 
Florian
