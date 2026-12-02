Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796229562;
	b=XmLarBpJWQF62kXMZRoRJ0fhnxamSenrlvbfqysY1khz56FgXXl1xc3udl9W6hRWCp+J
	 djvum8hNP2usf66ywCfMnHs8kKCsHuh4MXyeIgDYl0OtYgO6x9DoZMjcwGdL7XnCyH3WT
	 XVeeN5U2Jjf7UdzeQJvfQFPc8C81EVhpEckWmYYHKJVIOeGmAoYxGTQBF4fa6UGMQAToa
	 mIO8btyuSsWluU4A380wXCxl9iN+Uv1lN88I4+QOI49NRfukrUUPRAk7Vk6B81BnA9Axm
	 bizeeOVEih+P4gKp497WIW/Io+3iEFz6pQ1T1u9xy5acuo3H8Mlnq79JO+t1/tLADuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=/K7rUpkenmAvo/eeT23ErsqI2bYTK5In81KudoCgI74=;
	b=qboIJZq7mKL1uEJ/4+rRBEtobZEgrNpXtc7nvs++Psr7gvqXXLc5o6ZLbZYwWV6S6NJE
	 R+aNpn7TwBBIImsUXLRKcbUEf5PmpPoyfGSTzuGOzEWregH9VOWf+qYEFLkJR2k1eZ2ax
	 aSNTrbtuDFFE0E22pMo3SZTxGUKIVNZ3ko/qv21SroWQG+Fnk9obXE5s7LM8hwwQpu7Jq
	 aWhsmG+Nd3cpf9ZOvvMnq++YtYSCAYHScimxMiG2imzEm1dvbgvBss9tjA/GaVjdgGH5Q
	 u79yBN60y9i2TvgD7j63E6YSwEnlyIZu2ZQfzvOwDPnVeH5tTm1pJn4hhpTBwbS48qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LlGxmOow;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F2BB606A322
	for <linux-rt-devel@lists.linux.dev>; Wed,  2 Dec 2026 16:39:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F2BB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LlGxmOow
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a68f888a41so12585365e9.0
        for <linux-rt-devel@lists.linux.dev>; Wed, 02 Dec 2026 08:39:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796229561; x=1796834361; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/K7rUpkenmAvo/eeT23ErsqI2bYTK5In81KudoCgI74=;
        b=LlGxmOowiU5dWfM5yfuoWoEHp/RWcbBXIi41YnAQmDDZKQLH5Lt53ffXcPCowktCD8
         b4i8JARyLPVpGbuoivWNOrlb31s25BgJIP5bGztuXJGTi+oQiz6pgynqVzBE06Y66SSm
         uhdVAPLwGqf11HFKpCmA5KwYbAmBoC5ltaCEx3JHtLi9oGqNQP7yJUY/cC+YxqVwQ7tX
         CZXuDneBo8Je3/NUHCrzQOSMQpnKZJS1vlDGP1+KVcAYvPFn9DY+vq4d7bNXFZ5dG61P
         sbZ3jEmFuZMmFR4EMLQ9Is5N6fHYPmFQM25IybY0QIfE+UumUaOGbXIRwomTPSXq/ZE7
         5DMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229561; x=1796834361;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/K7rUpkenmAvo/eeT23ErsqI2bYTK5In81KudoCgI74=;
        b=K8wOj+zVi2k/cetyTaq9w13RhjxZ5UOpO2fK/Nvz5TVwikz5tLXbPTjMddWSkvECms
         3UXexiG1URu77uFTT6HNYQgayuc8od6U5jpPBP43w/H/3gAcQllun6QidfFQDTwHaWsU
         MiwQkHwVTpGXIPdl7mfWa7bGWksCQBZthw4g9ROCiAWe9Z4LuAXmiJHru0lWsr1YegZ4
         o7t5sJjJ6mknka/ckeqbvE60bAEaxmgePOSMSTLaUlc/rmovyonGkxbtP/4uvrro78qc
         CCSNGvc5M2LXDOIHCQwjJDsHn8STEvVzxzTaEh1zHReH04BnCU7CCVIVPpANTb17//ke
         MIqQ==
X-Forwarded-Encrypted: i=1; AL+hErFXTyWAPuMS8ylHzzKhwNv5Q9ev4dEca3vRnj4q8TUv46GFO/hrYmTuG+onBQET/7Xq2SJ6MT/vVD4nbtg4Hg==@lists.linux.dev
X-Gm-Message-State: APuU4Z+gPfncURYjCQXSUE9zpfQQ+xoyH0/cQ3jt0geY7QkZ04mSCcK0
	g2mgBaqVEy2repXE/90CTVR/ZqPKPM88imr9Ehc6jslIpccCWhKRO8Up
X-Gm-Gg: AZFdTZcB7x9TbcaApRva/csLCfzZYdIjvjYZH6zNW2C0pCOIfnl7S9Ho8lx3b//fFwI
	jTiuaVBmyIFGbKaJYCkhPHof95Qv4brIFKdP/rFV9Ci7NHLMBeT1Qlq8kFKxXkHyUuOt9d5VEpY
	+fQ9a2pWPzkBRgnWBtuFFw4xUkebwTWPUMwgUQbzVOZiCLlr/rV8GiK0oC4ZfWi1B8gL5htH1Yu
	kbAwwgmQHnEwm4D6NYX9G23OPXzhqeIj49yET2ZiKY4j7erAxPDt21CCDvVrFT5QCzjPOWYpu5F
	R5XBdQthq6YfVyQsoRqF9uTy+jpAa5kJPCyysw/ArjN2hu0LDuQKPWyUuE+FDIEZXRs5YYLyeEV
	nR6AT9kf4m8mhbAT+n34Ihq8LAHIlAHQGGVFlqBeRDrzU9v6pLWTknBpLeIoM1RJfeuTzLZxndB
	rmrINfOYD62h99otfQte63B8I79ddCX4lYWxE/WTxXhXjhmOeE4Bz9IyEF1Gw3LQDGpFQlwm3eQ
	VITXbVQ70Iri/ohGy3+7NLv+/gHyaRTRY9d+u9L8pPndxqBfh0lLcoCgXkLTe6hu9YeNWDtoF90
	LWb7dSQGEed6hDZG/6nFbtQmKYX7i1zoO2cT7C40P+wvMBKyxeleoKU=
X-Received: by 2002:a05:600c:8210:b0:4bb:7ad8:99f2 with SMTP id 5b1f17b1804b1-4bb88785da4mr750732725e9.0.1796229560408;
        Wed, 02 Dec 2026 08:39:20 -0800 (PST)
Received: from scheduler.schedules ([85.100.65.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884865a2sm1163172975e9.3.2026.12.02.08.39.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 08:39:19 -0800 (PST)
Date: Wed, 2 Dec 2026 19:39:16 +0300
From: Kayra Cizmeci <kayracizmeci@gmail.com>
To: Peng Huang <penghuang@google.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Will Deacon <will@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Waiman Long <longman@redhat.com>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	John Stultz <jstultz@google.com>, Suren Baghdasaryan <surenb@google.com>, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, 
	linux-rt-devel@lists.linux.dev
Subject: Re: [RFC PATCH v2 0/6] rwsem: priority boost for holders blocking
 high-priority waiters
Message-ID: <axA_8qPG-WBr9t0l@scheduler.schedules>
References: <20261201062738.1047159-1-penghuang@google.com>
 <aw8ixo21YMqkLQe9@scheduler.schedules>
 <20261201211018.41673-1-penghuang@google.com>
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
In-Reply-To: <20261201211018.41673-1-penghuang@google.com>

On Tue, Dec 01, 2026 at 01:10:18PM -0800, Peng Huang wrote:
> On Tue, Dec 01, 2026 at 11:43:10PM +0300, Kayra Cizmeci wrote:
> > Even Proxy Exec. wouldn't help that much. You can't make a sleeping
> > task run earlier while it is sleeping.
> 
> Right, that's why it's under non-results.  This only helps when the
> holder is runnable and preempted, not blocked on I/O.
> 
> > But aside from that if we really want this, I think it would be better
> > to try to make this compatible with Proxy Exec. rather than
> > trying to implement a new mechanism, no :-)?
> 
> For writers I agree, once PE supports multi-rq and rwsems.  That's why
> I asked if we should leave writers to PE and only track readers.
> 
> For readers it's harder: there is no single owner pointer (sem->count
> only keeps a count) and multiple readers can run concurrently, so PE
> has no single owner to donate to.  And the series already works with
> CONFIG_SCHED_PROXY_EXEC=y.

Can't we select one of the readers as the owner?

> 
> Thanks,
> Peng
