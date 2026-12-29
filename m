Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798516410;
	b=gHibfjKFs/q2id+uSPr5PEEy0R6++Eb+oP1KwUiAxeI9EHZwNAwNYousPFe9p7ywGzUT
	 2K+TRXVFu9WNeJVImVGI5jErywh0n8fdGEE3hMy+cQmd/hqo2SeS2eyQuB1YDLGa1A1QG
	 eTnWeQqFSCEOGAMFAU0eueGZSzADhFoilQYditBuYhnxMBcwZMT+bvBHfPyX0WTSJrHmJ
	 JZJ4WOHF9iAC/qNMt4KRZXBHHxRsYvkwfFnTbpeuse9DqMKJJcYKewvXliDBn5J6A+aJL
	 tn76HrFerq8wh96fbFX5xDM9Wn5GERpxcXjE+dubepndRDaxg+SofgGR8+4wkoJQC1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798516410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=O8rI3iYAjsdDt5DdkC1oYSY8l3K/m6rECXtVZfrWhJk=;
	b=ACyikueS9evBaxLBcdoqWa14uNsM/haucXxR9R+0YsD79aBbvJuVnrWtflzy6/7S3T9d
	 1PFKxgihegSWGRxFYd5E1HMpfZN6t1S7+SIWRS2ZQERiMLVqphVp65chmYLRpsSCOpI+g
	 JII17dZKovEMdB4QKlz8TkiPPbFZmcIxV0lLkiZIpnn6zydP1nVOzNcvZ0zN+5zDysIcM
	 unYZ7odYJJmg/zRzvHPWDiFF8dHjFLFV1hh+NeFfL5Cvb8tB1MngoUe7o6xz57muhhGU4
	 0pR04lXiJLhewT25H9yC3NjpnVslrgdj1bIlDGkEo1/ChMy2pGmhWDuh3QFctHou5Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gLzB8JVd;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25838606A684
	for <linux-rt-devel@lists.linux.dev>; Tue, 29 Dec 2026 03:53:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25838606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gLzB8JVd
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so53776465e9.0
        for <linux-rt-devel@lists.linux.dev>; Mon, 28 Dec 2026 19:53:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798516408; x=1799121208; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O8rI3iYAjsdDt5DdkC1oYSY8l3K/m6rECXtVZfrWhJk=;
        b=gLzB8JVduve7lltBAPvnhx4HZi7F4zhWi+ra8CnaSjkupTOnK42Se9zm4MExb6nsVy
         B3Bq4qBFU+/YdjdmFCsjRJ/UviPS14L9qCpN76DMBiKe8cwa6kafI7NZB1teuErdhHMX
         95cdDsaIx2rSQZVK18XHUjKuThrN0Kzkhy7X3v4JKyOeTODCCiRxdvLZyINaG4IINT3D
         +ZUMvH8OHJHFNbQgNpm+8Tvu6IPR7q/5usjSvKB3pYg9oDZc0PMWLTpbVMTNapvsq+UN
         nKEhSkZaKbjhBKRBR3lReGTImlYo35KW24JBSBfjo+rF12tMADa30Iawpu4f6GWfsOPV
         1dlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798516408; x=1799121208;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O8rI3iYAjsdDt5DdkC1oYSY8l3K/m6rECXtVZfrWhJk=;
        b=L1VUknEsZ+enptGi/SWfTX0W65y4syLIupMyQe+OGODFGU2ntdZv9ZVt8vR6Um/VVs
         Os0leYCQoEFFLc/YAla88Qspy3y3TfbuzrVa+YvuTRf3xUEtEBh+k4FhQhVytvpF09fF
         WkRIMFwqfDo/5x0/wH5cFV8H3psOjdHgRDhemoBB3oUoz6Sb3IlOkI3mjOtMRkLxWO9Q
         rEtLcgNSFIkjMG0Nz91MbFTfVfY1vZPlKYO7f9r16hyCIHPUaoqHW6kl1Xg5HlW2uYGx
         mDm02uUdvw577qflB4EVNgb4lvB5bfGxXmXh/K6L1c+OyWReUJreNi7LtOz7lcj+IMrj
         sFlw==
X-Forwarded-Encrypted: i=1; AL+hErFYgiRyJDDCxZ9m6LCETMpQRoWyQ5PJBAZ4dPfhHEzpJ4p84utKCdpCQXBjGfK6c/Q/yL0OKiZ07aPjkuxLwg==@lists.linux.dev
X-Gm-Message-State: AB4q+uH/dgJVd5fAuqPCMcw+WrLWoSzO/MeBObzdHMxfPduBZv50OGNa
	0obyJNLEff1IRh4WsCJGw4bA8T2bWpHNaRb7Ty7niAfz33lO19T4zsOg
X-Gm-Gg: AZFdTZenZX1iw7U/TNFOvmS5bKNSdybmcL0yIjflFjxR3FPrdja8aJSpTXl1xnuAQFd
	asjcE7NexX/SeMCenlKUa15Pf9B7jjD9ZB477/KPBYNAdfzsaoxQegTMOIVTW1RAQoramg7boN0
	aR9T/NoNV+XW+W2QWOb7Gm2abofi/tyNkOdF1DCvtULF4M8btRXjGKT9rUaUvNYYg73JhkjH0sD
	3brXCeuCQsI8yZcpNOGIfnCc49PLngp/pUXH8VLXgFP0JMH6HRhcOV+1B5kw7sTYB1Vlp8B0HuV
	YnsxjpotCwdzXke40s5DPslGi8EbBZqeG/ZpqrNP4gIf36OuXh764YP1N55iyRLKQDFJtZTZxl4
	d5MIYZX5/EE2zWP6uR/3G41Jas4pqF3J0AB73y1ePxRd9I/9oZOC8eVXAZvRrPsJwk2b04L3oRn
	hO70FVdmqkpgckIgRD49l/OomwaGy5G//OoGnFkQRFd5t/Bx2wxVkB96w7RzjROKH6PQT09qxw7
	Pidlhlc5H4U9WDUaKANXiorhWAVy6R9VbXYsLjcljA2yXbG+XAo0EoYQ6L5fRQ4rcArDPuyTusm
	aIAeXNACtMxViQU0VVt1cVXLycXP3YYo9icNuZ1bleB+n8iacPFwSkZNukfr7A9g/QW+zRxCtdk
	E/w==
X-Received: by 2002:a05:600d:82e6:b0:4bd:c422:c8aa with SMTP id 5b1f17b1804b1-4bdcf8bea79mr313029255e9.31.1798516408311;
        Mon, 28 Dec 2026 19:53:28 -0800 (PST)
Received: from [192.168.0.2] ([212.50.121.5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad3e6esm554655275e9.2.2026.12.28.19.53.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 19:53:27 -0800 (PST)
Message-ID: <f5c5fee3-d3ce-4821-9394-8a2634a559e0@gmail.com>
Date: Tue, 29 Dec 2026 05:53:44 +0200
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
Subject: Re: [PATCH v2 26/33] MIPS: ath25: mark the AHB error interrupts
 IRQF_NO_THREAD
To: =?UTF-8?Q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>,
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>, James Clark
 <james.clark@linaro.org>, Florian Fainelli <florian.fainelli@broadcom.com>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, John Crispin <john@phrozen.org>,
 Jiaxun Yang <jiaxun.yang@flygoat.com>, Huacai Chen <chenhuacai@kernel.org>,
 Paolo Bonzini <pbonzini@redhat.com>, Paul Cercueil <paul@crapouillou.net>,
 Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
 Linus Walleij <linusw@kernel.org>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, linux-perf-users@vger.kernel.org,
 linux-gpio@vger.kernel.org, kvm@vger.kernel.org,
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>,
 Gregory CLEMENT <gregory.clement@bootlin.com>,
 =?UTF-8?Q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>,
 Tawfik Bayouk <tawfik.bayouk@mobileye.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 stable+noautosel@kernel.org, Sashiko <sashiko-bot@kernel.org>
References: <20261224-rt-mips-preempt-rt-v2-0-be8ce9341ef3@bootlin.com>
 <20261224-rt-mips-preempt-rt-v2-26-be8ce9341ef3@bootlin.com>
Content-Language: en-US
From: Sergey Ryazanov <ryazanov.s.a@gmail.com>
In-Reply-To: <20261224-rt-mips-preempt-rt-v2-26-be8ce9341ef3@bootlin.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/24/26 20:45, Théo Lebrun wrote:
> The AR2315 and AR5312 AHB error interrupts are requested from
> arch_init_irq(), before kthreadd exists. With forced irq threading,
> creating their irq threads dereferences a NULL kthreadd_task.
> 
> Request them with IRQF_NO_THREAD. Handlers only access registers, print
> and restart the machine.
> 
> Fixes: 1753e74ed8fa ("MIPS: ath25: add interrupts handling routines")
> Cc: <stable+noautosel@kernel.org> # MIPS doesn't support PREEMPT_RT yet
> Cc: Sergey Ryazanov <ryazanov.s.a@gmail.com>
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/all/sashiko-outbox-281700@kernel.org/
> Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>

Yep. After receiving the AHB error a system is effectively dead and 
there is no more scheduling delay problem.

Reviewed-by: Sergey Ryazanov <ryazanov.s.a@gmail.com>
