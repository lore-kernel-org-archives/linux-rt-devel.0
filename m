Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613734;
	b=YngSGuLP5nOkSanhvHceUJqGCOB3cJ13cLTmyw3hQBAyRoKGJESDO7KGHdxR/rz1yPiT
	 MVHWmHYNfj+76ZLQ91HRwIsO83nlTtzwlmoOA1UsaZknUKyQqomKyMvbkjUXV3rzpinrK
	 4tjERYxizzYPGyfz6I+qBKiH0ZGM/w5GM00AYbESXRBi8ZaWD75aYvie8KS3vWytuxzvI
	 0ZHfdAC7q1oUBhVBD9hb5vEmR2fUqYeP1pFcBHQLkS0tsvj1Pk2+4c/d2aMDvve10GjPj
	 sWndgKwhtFH9IYF7LVbNgEr3PNnd6bVnOGMSZ2YTizRzHXlhV6S3FQnPH5zAjGWOYCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613734;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=XXE44VhTluFZ3AE615Z8iiZstmKkaOdq/baoPDVGtBI=;
	b=VBi6W3yxwX8nLs+ApzWbTP1jn8QONgZx9x2z7KIoq+UiIhc6NAM4xE8uVzP4sO9LiA1q
	 Yew16XN8dfOAsaKYQY28xVjWCEooI5ZSs02SfbCE7N7xvGRawq563nXnms0RTd938sn5i
	 aZrX86s3T+RST30Bt6VenumBS26zs52aQcaQYpLBZAjfBYn8oCNgmBTtFRDv1xTKP98Np
	 uW5mLV4GNwh8jBIIRAE8aCI6kP3fcLQ5k+EU3g+Vb2PeiwsJX4KtqLfZCKd8yinhOy4ZS
	 9DCvLjk/DuehTtaU4CSE0XWuHZnrp5LcBzTxYt8q4ge8NvR7l/Jioo3aAQm8VMonkBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tNNcy28e;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA947606A339
	for <linux-rt-devel@lists.linux.dev>; Fri, 18 Dec 2026 17:08:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA947606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tNNcy28e
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so21898445e9.3
        for <linux-rt-devel@lists.linux.dev>; Fri, 18 Dec 2026 09:08:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797613732; x=1798218532; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XXE44VhTluFZ3AE615Z8iiZstmKkaOdq/baoPDVGtBI=;
        b=tNNcy28e71d8zplATW0Advac6YLmRyP5obqhc0ATZ97G/f16EOK/SXl27Z75gGbe7Z
         b9UFCva+p3YEHMZIZul1KHiFQuiIBOMDC3EyI7wMcJ0LN84/RPL8pnsXyz5y2lynyyGx
         ev7EFLBZrp93uAk03kWvUiu9ggpEFgXQqdfyXs1C4Mtw6uvrxdKauqsGPN5rF6pMcqp2
         dClVPJzjAZBFz76tFnwIWCZ7lvtAI3PpxqTDPn1/NIVUij77UtIzfEPYntEli8Z4qfgl
         U2HV3U9Ecbj//qKCwo3BO+CFjNMhXuvgBvJ/QRn+wIrF7RPTA/VdYuoWVUG0dY0rAGb6
         +37g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797613732; x=1798218532;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XXE44VhTluFZ3AE615Z8iiZstmKkaOdq/baoPDVGtBI=;
        b=AZwEdWsZl4hta8V56xqV85Q18lurn/TjjwY1FlayG0tkHX1op4/eDQIywf3WAtO42/
         UDJiE3VQr/PK7jnDWp2p0EXhQZat462kX9WUczTt0Q+1OhIBHQIj22UgzQjzuJMIR7jI
         PMMLHvQ+TuFZIGzDPHrSJ78Yxxx9uAS+ZBwK29pS05ZV3t1OEwFSABVOsFj/3a32zf0J
         Q2t5Qw93ZcS1VsHWlCG2QYyUGdu4/tJM2FoOyCexL0hZ3sp2A96Jj7oKVOus+4AJ2KxA
         zfnLlVPzSbyfeFOB/txFFiHX6oBQejoIWwLisMTvJGPGNEY1qlQ0Mu+/viosskzrUxTN
         LCbw==
X-Forwarded-Encrypted: i=1; AL+hErGCl54ZWju8y/YyQsV+J07x4WeHWcG0J7+VP7TU6voi06o/MmsV99gAATsZPHMv06l8WPWyApzJ1KYRgcjGKA==@lists.linux.dev
X-Gm-Message-State: AB4q+uH69adD9tHsra3YsdnbewaavCU3zPpsPXXBth1odHCZHFRf3+Er
	LmemybFZTGxZX1g2JHtrhR7Re6zca7diet8MvorKIdTAFjCxaY0cAfAh
X-Gm-Gg: AZFdTZcQFm4DFesGEyXJ79Ie6Jze1hs91ROkCwUHuDaUP6SVQimjbVpyHvDFthnsS/b
	gF37xfnukyUKsy+BxtB3hp6Gg4x6uxdycbryTMWkvlhKgXSwYB73R+wPIFW8d5WFNe7qw0mVPw5
	Ze84cgEoRCiYanMbmj6LHBiCcmy8otJkVc0FPU88Pfvr6D22K4dpY+Q95lJanaz9LnwoxXzJ0iO
	2EmX1O24r/aEQo5hTtmK9A1dPlhOZtrdgplR5/m4HMuHChgxcOeWu4ARhvkPFOe5WArVmOc8Pwm
	CkjI3OOz1xP01uHfJWbMDsewBI7Kcb2ZvAcT892nsmC645KuOgfictlG5qFSniWrgpoPOl2Mxzy
	u9vJEzBfeyssL2jTmbLxcI+nJjyFFP1ubIKaixWtJ4cNNaZXDTN5fthomZxRzulGwxsE/5m+7XD
	cscs4G+G8dyKTZ3wJqiDK4R30yHwMggUjAz8ofO9XYTE7hIemLxfTKcEk2OdVCG3YqSNUjL/Eb6
	lG0PGr2BbxF8kYFTGnhRBXUJyQ/j8hpUi4HjX+lc6pQ/6eReB5UQZZn8gZZC01J30qD/XDFx8Xm
	W85mpgyn32FZxJnOdGUcbZtVCdcO2gjAauE6byFoaR2C+6f/8eYiHGj+sx7uDZp3dkM1QodNy5Z
	u2D8VHOz9Oyx3kq+/pD3fd3MPH9PNc8sqM20wnj4VAHYmGfHb56gDhlSj+BQzi7dQ4/pVurshuM
	BTUflrMw1nTSEOCiz8xgC1utKZuPu5uE2F2ms2lJVP2JswOEr0f0PXEAB0xGPSZNXXgZNOZxpE
X-Received: by 2002:a05:600c:4ec7:b0:4bb:5c5c:8130 with SMTP id 5b1f17b1804b1-4bd9e0a5fa3mr114807335e9.5.1797613732004;
        Fri, 18 Dec 2026 09:08:52 -0800 (PST)
Received: from unknown748F3CBA5068 (dynamic-2a02-3100-b03a-9601-50b2-6cdf-b5da-2866.310.pool.telefonica.de. [2a02:3100:b03a:9601:50b2:6cdf:b5da:2866])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2a5171sm10431875e9.2.2026.12.18.09.08.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 09:08:51 -0800 (PST)
Date: Fri, 18 Dec 2026 18:08:48 +0100
From: Karl Mehltretter <kmehltretter@gmail.com>
To: Alexander Potapenko <glider@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Andrey Konovalov <andreyknvl@gmail.com>, Dmitry Vyukov <dvyukov@google.com>, 
	Marco Elver <elver@google.com>, Bradley Morgan <brads@mainlining.org>, 
	Anna-Maria Behnsen <anna-maria@linutronix.de>, Frederic Weisbecker <frederic@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Peter Zijlstra <peterz@infradead.org>, Juri Lelli <juri.lelli@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, 
	linux-rt-devel@lists.linux.dev, kasan-dev@googlegroups.com, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 2/6] kcov: Add a kcov_pause guard
Message-ID: <ayVmDm54Vfvx4oLF@gmail.com>
References: <20261107131710.89264-1-kmehltretter@gmail.com>
 <20261107131710.89264-3-kmehltretter@gmail.com>
 <CAG_fn=UdRhAuMnywwLS6siwW+gu7BueHCE_EhNr2PcJztgS-jw@mail.gmail.com>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAG_fn=UdRhAuMnywwLS6siwW+gu7BueHCE_EhNr2PcJztgS-jw@mail.gmail.com>

Hi Alexander,

On Fri, Dec 18, 2026 at 01:42:09PM +0100, Alexander Potapenko wrote:
> > +{
> > +       if (!prev_flag) {
> > +               barrier();
> > +               WRITE_ONCE(t->kcov_mode, READ_ONCE(t->kcov_mode) & ~flag);
> > +       }
> > +}
> > +
> 
> This will write kcov_mode even if coverage is disabled (because
> disabled tasks will also have prev_flag=0).
> If we have __kcov_set_flag() return a bool indicating whether this
> scope actually set the bit, we can avoid the extra writes.
> 
> __kcov_restore_flag() will then only need to clear the flag (dropping
> the prev_flag parameter), so we can rename it to __kcov_clear_flag(
> (and optionally check mode & flag inside for kcov_finish_switch()).
> 
> What do you think?

that makes sense. 

I made this change in my v6 draft. Only the guard that set KCOV_PAUSED
clears it, and kcov_finish_switch() checks KCOV_IN_CTXSW on the incoming
task before clearing it.

I also updated the timer thread name to ktimers/%u and
rebased patch 6 around the new en_flags declaration. 

Thanks for reviewing and testing!

Karl
