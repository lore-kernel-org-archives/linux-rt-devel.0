Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797601911;
	b=sew/Emq/odnkw/AyFcEVB6nzf9/KQailfhR1r9fX5xv0A5RMQcrXTnoMfX3HtR2J/+WW
	 CO6KWXqHkreyR3mVU5uLaEa+ZRl32OjDPPyhA1d89bVm8KFh3pyXQtD0VdIf2KJCCFWdC
	 wa7B0HRaIUWy8z893IMyhOz/+pBm2wy7dOQpjDl1XaSr8rtlDjMuiMYHzrPOYJDlUwkx5
	 WQmHbCtqw3Kbi3yVDCDIvvj9H4l0IIHvlguwV9HKDvnGD7on9X7L+53L4V214LuY32nx/
	 qzzMTNvLz+5/1YMmN2qZhhqnORCeJLiglibOGr1mGOTmhjJjMmVDojUcUpP3qe1unZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601911;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Hf6XWZRTaWrIzo+pq5BsQRf2iHWv462CEpv8iH6q37Y=;
	b=b8PhuZcWTX+OByrkGWkZ3pMKlm/xhKGPKCI8xiifsBJ07BLszXkzgDp4m1X1nxi01Tqx
	 MLNzrYly2KraAy/IGe2Ce32Bm1cMxMCgEIHGujLNjcMEBq0/H5mgxg7uo574ZtI38vg48
	 AQogCoeyN3IhE7rpp019NvmzZcKWIoBhReWrysG81tcGi2PgUm1xmiuvyfylCBPeh4ScN
	 huiWch9yLTyHaIyFh2Y3aEau54UhFs+hk0Vf5n2vc99KYW0FF58FnM8bGJlUPp3W//5HU
	 ZBlGW18eneZ95uVDAslfNSwnVFDOhY/jTowM92iJiNsJeB43QG9upckWbgW9mKjcCuA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=l7zJgSL4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C2A3606A32D
	for <linux-rt-devel@lists.linux.dev>; Fri, 18 Dec 2026 13:51:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C2A3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=l7zJgSL4
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so1815407c88.0
        for <linux-rt-devel@lists.linux.dev>; Fri, 18 Dec 2026 05:51:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797601910; cv=none;
        d=google.com; s=arc-20260327;
        b=PZlyqqqpqhTHhvTN9YDiHxr24dmSlXxcHtcGdMTA3/kRjk0IoKGx+uPNdoYVKxbMcH
         59ypsxu3oi9D8WkqzhIPl2JRJK/TZJUC7tKJ2IPtH7u/lyqXR/CkVoiGboBOWN4o399t
         9m4IrQ/ngtnfbYLmVK8+pU2jAIvEInIvms+qeu3jZ6/ylAMX6pbyxsAyts9xf42xMmeg
         CnjV31FdbxKsyG/q15nUSvnKgWcUGtYnpHRYhhpJOr20QGgVMQ6//uQe9+6u30Jz9Jp2
         sHoqsCf5rykjuRrE6t+XYJZV9Q/v8E2B8LlOuFD/z5aRJykHNq42rYQ6YLFNrfuCSvnt
         /41w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Hf6XWZRTaWrIzo+pq5BsQRf2iHWv462CEpv8iH6q37Y=;
        fh=eKFET9wV/y+FWS1S0rUEW32tGa2NFeBFpsQFl4Tg+jM=;
        b=hbvPAucZFVV8RIYc64YCAggwkonwKjGex56MXWueenx1m4GE7XJXQRbb0Az2MtDXIs
         yU5eYgAnT1HVchGapCASBbK9D/RCUGOR3YTXEVi315+9HeKTNfeSKWBAI/HUoD3wW+bq
         CC59LXMpgDJ6R4Gl3HhLoVdrWDBMerB5RfTJY2BNESsYyiSKbVwAkEnNo8EgXK97UCAc
         cL6/Fgy3lC/K5V4pj4sC5XxA+pgkhkNOlMwuEAQKG9R9K5u2I21JoQ1VFGCWmjAV1ttQ
         ZdM3gVj9oWpTd4RWIyugosmtDkaxt4OhwmnHh2TCdzUzeElQQlhClw1KGxTSMrlE69xG
         guXQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797601910; x=1798206710; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hf6XWZRTaWrIzo+pq5BsQRf2iHWv462CEpv8iH6q37Y=;
        b=l7zJgSL40oYdpZI+3/uMahZEA54UlXHXStOHfrWdCxcu1ay9Vr092LzbW3HkK8RsLM
         IE533xGeD+DE54pwmwUcNXZ9LC+3fokk2CEQEqE50xlGxdkOUxbzf3o9Advxz/ii2ion
         /gUv+qU7BleYTIbRM3VKoMHY9FnttSJjM/XyBMrgzu3FPd7yTiD/DbnJLdhLQA5aZhVG
         UmGw/p3lmr6kc0MOef+33lCelLCrIIjSaRQ10gsER6dJO8DeIyv8y245jL4txb0XtQQi
         XGD3rITxOnq+s/dRY5pLIybOiC/jYNo05V7LQzxOoqwVFDR3EdQbN5Uxys1eEWxsO5mt
         70+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797601910; x=1798206710;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Hf6XWZRTaWrIzo+pq5BsQRf2iHWv462CEpv8iH6q37Y=;
        b=Pvhf2wN4gbeRscEEtYSLWGF+2AvfSmhp5jMTBpTGYEA84BlzAEBFDrHdFlQUHMbvcq
         pMdtE2sgVB/pe8knXRCZD4r4wU20wHCy8ZLjMvsRoAkRp3dp4cpZMjFeyjrTVmz/8RoC
         qbol4ip+xbqutkmE9qiD4UUG96Hh0Xi9GLl7UlSgSzZrOW6NbT/Cml98FeNBA7CF0CaU
         rAAVf/WT4ESa7uIGA7twu4xaKl41xuvLMbBzZXKjZ/iqvMUaiuEpUUHGIjeXU7aDlhXV
         gm6JOXTF61z4qScyI78//GwhKFFuOfE0MTxKGaeD+TLwz/Dm2kT3M6OXVxDTJqZ5W/2g
         eAzg==
X-Forwarded-Encrypted: i=1; AL+hErGlasuTNIgHknCvuQ2U4vA/redDdUnNsNw34e67vrYY4TR5kX8eJTcFggykmgwMVXQXLJBeBAYSrcouitNqNg==@lists.linux.dev
X-Gm-Message-State: AB4q+uF47/1rSVCq2sYuQsKq4zTd11Vt0AQ1PhX5mRHnStgwcRswwesy
	t0+tRRefZvNKMapOdeJCXADRT7CYiHh6G69tsZ/THPHPnZhgh1hHjTGPzZRtnEKBNjGyHgK9W5q
	aqEhNRdBWtXDQl/oVnBzophj+kE8BZZQx6rBPjnTu
X-Gm-Gg: AZFdTZeSl7vdyYWTVkS0g1HcunEe5gbfLvcF9qB1Sy6JLFbcXLZnhDeFLRJ5JqE6c0t
	xi7ZOb5Ys666sJYs/zi0zwBOj64vYQvaCLoL/iCjP7kVaGvLtco4Na4xp0e0SuH+kR0YPXac+wa
	jMN6UvaaLbCuVL3mpKTrJnUQfoAk/rXH1ZI1Fd+yK9KLNKaxCLNDmf5CyLiy843GJMPBR2KTU1r
	dqZOBjcZGVUr/h0IiSSMGy3bjhakP1Q+t1eC6PXj92XK4tr4c4vSOvXBKyY++QPLZ9qBQzcicte
	vfdEZ4+1T0lw5b585D2ZQ2fDbOHZpiM7ANv4B9KAZiWUgus9S2SzncKSZKyJ8O1vFc4ndQyNGnP
	8rbhlPJ5QKE1f3kcJObF/JMdD20G7rWmvyQheLzy7GN8+8JPmq8URIvweDTLi7oE8Zm3F3rplaO
	94QldfOtc7MfhNgxvlxVya51cwJVnqpxY2vA==
X-Received: by 2002:a05:701a:6948:20b0:1b5:25e:958d with SMTP id
 a92af1059eb24-1bc07b705eamr4812994c88.5.1797601909587; Fri, 18 Dec 2026
 05:51:49 -0800 (PST)
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261107131710.89264-1-kmehltretter@gmail.com>
 <20261107131710.89264-6-kmehltretter@gmail.com> <CAG_fn=XViAi0zWayELdXeYCSCMZmGC3KwPUsPxArxN5QZ0bP-g@mail.gmail.com>
 <20261218134425.YxiU2oua@linutronix.de>
In-Reply-To: <20261218134425.YxiU2oua@linutronix.de>
From: Alexander Potapenko <glider@google.com>
Date: Fri, 18 Dec 2026 14:51:12 +0100
X-Gm-Features: Aa3M54oPBmi4fnf-sIlFzYxpFl0o5sqcnb58eXJ9pyr5LuXMkPCLzY3MFo282RQ
Message-ID: <CAG_fn=VkGk0w+PkvMPP6tVrMAeaG6CD1LDgQEotvnTfHpASjeQ@mail.gmail.com>
Subject: Re: [PATCH v5 5/6] sched/core: Pause KCOV in try_to_wake_up()
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: Karl Mehltretter <kmehltretter@gmail.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Andrey Konovalov <andreyknvl@gmail.com>, Dmitry Vyukov <dvyukov@google.com>, 
	Marco Elver <elver@google.com>, Bradley Morgan <brads@mainlining.org>, 
	Anna-Maria Behnsen <anna-maria@linutronix.de>, Frederic Weisbecker <frederic@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Peter Zijlstra <peterz@infradead.org>, Juri Lelli <juri.lelli@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	Clark Williams <clrkwllms@kernel.org>, linux-rt-devel@lists.linux.dev, 
	kasan-dev@googlegroups.com, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> > Nit: I couldn't find references to ktimersd in the code, was it renamed?
>
> kernel/softirq.c:       .thread_comm            = "ktimers/%u",
>
Ah, thanks, I overlooked that.

> Sebastian
