Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796159420;
	b=inTbHrnHkTV7GzNXO4Ao1c3ZwC28ZikJtmA/fkOwrHkPF7ag/Go1vbpfl084nOY/hiBo
	 vY6hUF+C9Z0jbiwmrXwPv/tBgAaNleOcEMj6r2Xc2xJzNsAZM30cmUQhdso1Rn6Si0RUs
	 +igpcRJnTCTmg2qBYLZ5ZkhxMm4JckhXTMvWa4h8Izs6fc8GONeBO4p9CWKfG/bfx8h/s
	 +nc8My8m5Syv73qA1+8Dn8OJYyMPLvBmcyPQhYGF1s//j6HmX3G1lpAdMVf7uFJRuzhqK
	 1TWOoEsu8nVlneEJuD1S4R53P6nKydvRtuyLzLlAswilZKA8h+MYfjP2u3PWIR7abVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796159420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=xCK3fLL1MAsv5tb2PF/vKwAiT+T1LmC8PNox4CvD9Ek=;
	b=wPVbeHMmkjrnWd0TLIe8OgEF4kYz5qc+9avmGR5jKH7TdIibIc2eDzj+/6CWldTJThh1
	 ZrpP+d9r8Dl1ClLAo4s4rZW0XNz9Tkndfs0DR4A3aGLqaBcuJFnYD2XWNB8HVRSPHVzQV
	 JjZOWz4NPpcvI6Cth9lXBNQbMNla/OO/z+vIBuDgN8FFgTZ7uKhnq3MvqFNtgxwKuOj4/
	 dP2GCCEXnh2vPgt+xkguMU7TZnrazZIUGpW2RXGPm81enJYb2gG9TIR7aeMPDU/pdey0T
	 +136/fq54XY37Xya81ripMxt6ZbTOf/OWmxnv4kQKN2k+6CcmyFQ0oJUGunKxLdV8Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=m2PTlFue;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B985606A32E
	for <linux-rt-devel@lists.linux.dev>; Tue,  1 Dec 2026 21:10:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B985606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=m2PTlFue
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-3869865a304so14481097eec.0
        for <linux-rt-devel@lists.linux.dev>; Tue, 01 Dec 2026 13:10:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796159419; x=1796764219; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xCK3fLL1MAsv5tb2PF/vKwAiT+T1LmC8PNox4CvD9Ek=;
        b=m2PTlFue8RK7AoiWvA0M6voWnWT/z8+O2GcZ3iYCqi/TG4l4UeuBRx4H2tNFYBrh+L
         /hNQNE0t3hLbUD1qH044045I3uRPTBWWx9QGQal2nHgdlYJ6FJAsNXrLSP2jThFLwrWV
         J4kvguttVhEGpqrBhzd116W4zzLBooAdIi+M51Xr3joz7Z9TI1MgfgA7DPWGLExu7MuC
         HNwuP7BwQwB0UQ4SSJmX8px7mUyCYdK7KOFAeBitNY0uNr/9C4XedEcoFZZ3SY6VP/bF
         nk676hyqiV+KIYyQaHrnmGeffaXjSjoMjBtOxw4CnbNn1frr84R+KC5Dh6Y2JYGQUKSm
         gJFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796159419; x=1796764219;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xCK3fLL1MAsv5tb2PF/vKwAiT+T1LmC8PNox4CvD9Ek=;
        b=JVVoGaSqi5YsuopuO7Dgh65LFCVJggzkG3nRbsIDjUT56tjn43NhgF2Hqqcq9XmZWV
         DTZO9Dc6oR1C2nI6M2+sU9NC7RD4DgpV02dsigkIpf9FAUU7N8uv21DDsSrBz3X8xcKm
         AhPEf1LOYCFiGcShs8t9Dz4fB9NDGbHBRrR2A2z4ZdExpe9/lZSJMwa2fNYbC1/diSXe
         kIT6IMBjDwkrSc4dSO84d11DCaWgx7+KGhauJ52wrrxWfI7p8X1kEZVMlvhOqBUqRlDn
         cgASRuAine6WDy6LCKuN5Eede0M9NFDaErD91zZMOuqcxDLecmith0EjiGtKI2oKra3H
         0wJQ==
X-Forwarded-Encrypted: i=1; AL+hErEsGw46IGhJSpAV7gTHQgUpEvnk5U49b0jTLwvC3+HnYqRnGq9YwgTKcGxwCeoNXUnImF9Z+x5PdsDJie1+nQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z+YpBGE5WVtGr8QvxBF/QBanmELQOX+WnkZnaq3f9yzLKBArom9
	70TqPKyQhj8hnbwCWfjIzboGJVA212QLFBtFxKa2Ql0tey02vZytTHUGROqZp6przF+XYE89G3X
	tUiyKMWZdX8SyUH1t5w==
X-Received: from dycc21.prod.google.com ([2002:a05:693c:60d5:b0:36d:8068:9180])
 (user=penghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:693c:4151:10b0:387:27c3:7fae with SMTP id 5a478bee46e88-38727c38792mr2385509eec.30.1796159418774;
 Tue, 01 Dec 2026 13:10:18 -0800 (PST)
Date: Tue,  1 Dec 2026 13:10:18 -0800
In-Reply-To: <aw8ixo21YMqkLQe9@scheduler.schedules>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261201062738.1047159-1-penghuang@google.com> <aw8ixo21YMqkLQe9@scheduler.schedules>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261201211018.41673-1-penghuang@google.com>
Subject: Re: [RFC PATCH v2 0/6] rwsem: priority boost for holders blocking
 high-priority waiters
From: Peng Huang <penghuang@google.com>
To: Kayra Cizmeci <kayracizmeci@gmail.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Will Deacon <will@kernel.org>, Boqun Feng <boqun@kernel.org>, Juri Lelli <juri.lelli@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>, Waiman Long <longman@redhat.com>, 
	Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	John Stultz <jstultz@google.com>, Suren Baghdasaryan <surenb@google.com>, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, linux-rt-devel@lists.linux.dev, 
	Peng Huang <penghuang@google.com>
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 01, 2026 at 11:43:10PM +0300, Kayra Cizmeci wrote:
> Even Proxy Exec. wouldn't help that much. You can't make a sleeping
> task run earlier while it is sleeping.

Right, that's why it's under non-results.  This only helps when the
holder is runnable and preempted, not blocked on I/O.

> But aside from that if we really want this, I think it would be better
> to try to make this compatible with Proxy Exec. rather than
> trying to implement a new mechanism, no :-)?

For writers I agree, once PE supports multi-rq and rwsems.  That's why
I asked if we should leave writers to PE and only track readers.

For readers it's harder: there is no single owner pointer (sem->count
only keeps a count) and multiple readers can run concurrently, so PE
has no single owner to donate to.  And the series already works with
CONFIG_SCHED_PROXY_EXEC=y.

Thanks,
Peng
