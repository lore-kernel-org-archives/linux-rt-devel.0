Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797597771;
	b=26/bOAbDotpL9YQQhOvkVdQ8BiM3mY4C+o2FUciurrZVJy13SEQeam5aBxYWsr3Ff/vC
	 Gy9uBEtJZc88McO9PYbhI0CBIAYK2lnhQClSEeNfXIhBd8zwH/aOBpWY/PxxsXMmFOWMY
	 AQ7aCKEg70VxWLjhejXtfnNkTJn5NyKwkKW2OIilTtgZTQQZFrUSiMigx6TwoynHFhQQt
	 leMjVXF0mNAM5/cVCQRiRZMx3+3ffgevHZczDSoXL42bddYdgSApmIshcZh19eIgeEw4+
	 2gQ6UfeIG9Q0sxkGnkq7ANRI/iK07BBiKIcfw5fETeapzj0aGkscVbQOW+mb1ywnHRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=zR/V2CQajk7bgC4cLrjjZuVBBFHZrxNf2+1PtAeOZfM=;
	b=jOIXIDZe3PZLI/HYLwvNELPxP1SIiwrtH8O5SZUC06uf2CBi6EoGL9f9MsyS2+exDRFo
	 IF+CObg0a0ahlmFdt0lqwQkbKMKsN1m+ZCBfjusHQXbAV4/L/n7PsqZMyDm8sqDlwpo1O
	 jM8XFSAXIRMPW7za8FU5AtHZLFaqAe8RL2uYi6Et5ZfqxGGySSqRsZFna/wow1xJwwtJz
	 AFm8ofR3p0fu592dydS0fGOk9JgfhTO3/g9IegyH8IrvAOmHhicU9rEHifeCTowVZoFcf
	 cDM0T/J+wlm4HPSjnMD5MmZGWM4KIeCLzOptO2cJorddblW/T+0RrmmpJI2CCRMj8ZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cOBZsOI7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A928606A68E
	for <linux-rt-devel@lists.linux.dev>; Fri, 18 Dec 2026 12:42:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A928606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cOBZsOI7
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-15ea896ddc8so2337938c88.0
        for <linux-rt-devel@lists.linux.dev>; Fri, 18 Dec 2026 04:42:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797597767; cv=none;
        d=google.com; s=arc-20260327;
        b=G9Cs1TDkAhuixMY3+/8dcHqY0YWLkZTRU1HUjRSHIFJgvXdFl0jsQaqFdj3O56dvUS
         fYmRjgU5b44S9J1+N+u1z4RzVAbxkjF8RIontUL6RTVyEzM+bBdxSfpMYOpGObYz+Hv5
         +jaW3gsqX9u14ybTGzPrT0HXWITpgUdiHxaigrNKSOPgRzVh0mGlEJZuJn5QvvHVQBtJ
         YSalGt/RkTUC+6F6Md/19h25pB8XNKvJZlCDRswSsFtI8HYeIO9HlK7sp6C4uBEPgQ4O
         mcj7Ibnibn+M5i8DN5cbd6P6gtDvxM72f+7B/jtbQbNz08UbvlQFFa2ht9RYkytF9AMh
         lM8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=zR/V2CQajk7bgC4cLrjjZuVBBFHZrxNf2+1PtAeOZfM=;
        fh=fUDbU55CeSSOJDbrOcZqCTm65kL4x28H7DlQkK7DWR0=;
        b=nH+DiGW/0XX+7z3q0o2MnCcMYSLmoLD3o3b5puB/S7sB+m4SANJ2d7js30nUHYKPEp
         b+V49KqGxibFYFdKbbhzKhczI79smZS7lkwLZvXiMK1OoYvVq/MUJswwNK1SXpzimI7E
         AgJfq7QFkSQCKrJEjTWNFBFGbWJ4KdeQeQif+w5Hjllb6tEQArervhuvbfwjKN0D6g7H
         6bb7ppEEnb04+nRmqzC0FCFgjEqZ0y7ov687yQAFUDWKzQ3//4+MUv7AOkmchv9b7QZJ
         QyS9OEQ6gmeqoKudUudI1feA8DT4RK2bn3r5O5IioOAx6LoQgI7ZYo3YcZIOw/UKx4rr
         t7Xw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797597767; x=1798202567; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zR/V2CQajk7bgC4cLrjjZuVBBFHZrxNf2+1PtAeOZfM=;
        b=cOBZsOI7EhE2X8sVbotCzmvOLnG6FyyO9qOJPnpsqpKnCeoQqUhXA2ORugs5F4uBBU
         chseGUKAQMsFXBHAnFhq0HKOUrQ37X/vYETSf5PkGYZG81WmTP6mIf/4XnelGwgEytQD
         XHsdSBopqXZEL6D5D+yjcJxPCBU5vVFLtslSnuwpjR7STcndepiSQJG8mJvF8xLF5kc3
         Z5nwlR7QQGmc+K/0A0PSScYxvCOd43Xzpmor5wihaJ8lhW7c5Iqr7XqIEw/Hhn9/lPIu
         jAV85A+Hs1htIUdC2ogyWiEJfkYYnu7GfAGb4vgxp/mq4uyKmszZkjg7TZL9aDjAmauV
         JdwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797597767; x=1798202567;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zR/V2CQajk7bgC4cLrjjZuVBBFHZrxNf2+1PtAeOZfM=;
        b=LgtKX1PAuWXbeaWd5pWV6V27OnSpO0jZ0DlXmZhaBmkGY9y4/F9OAK7bxBbm+ySzZQ
         eYkWd3lWiyDxFthuwMNKp/tLZuwNnOTvqNoBiDvWQKS5P2CfADX5rEEqRYqUotzxS3Z0
         +/QoxSHiXfnlspGk/Oipo5SPwIsh2OiOyMS38jt+IimvSthES4xzeVumIIqLSd6DgPlN
         i6trNe5o7HG/3ekkH1zz9yYF7XgSCdEqwocEKnIfiImpWj2VxRNAwAZUh3zv03yjN9a5
         UghmnHcSm0ye7dfXyDpp8GPG5UzLwYDYjNqQPrZm0djFuacjysjNewxBLp8VPLP6B/UU
         JK5w==
X-Forwarded-Encrypted: i=1; AL+hErFCamqyA9XtTKsZ6cEHhKL1YY1X/E43AvptVivbHVpz7lLS2EJ5KEXk5vmgo3Pdd9T7eEUstKNOwtuHDGhGfg==@lists.linux.dev
X-Gm-Message-State: AB4q+uE7sbnI2xAJ9Dg62ncSbOlkxhvVtlE0moDjFze4MrRhC2/ufEom
	q8JatHDYY46/1+fjJ8+55nJv09pHp8AlqssHvqwgmNTK1Rr6Lohc368tRU1BcyYUsFIukQ6/8yO
	Mp7ePq+5sEIrg2uHsQX3cSTayMk5/FSzXxVVDSWAF
X-Gm-Gg: AZFdTZctH6NwclebRaX4YJ1qT2lZc1IRDjID1Oo9uXbLvE/dCYH3NzzQill79T7AdmV
	4rSHfnkxKJXkjEDKyrKGIKIvhpebHlwQAcs5kMmd1rRrMsFkQmwlpX6U/QuW+c2AEdpnTxLOVNc
	UlEd3/MNv79b35fctRI1aNBYu1MPvRUZAm3rCq4wIXmnAvWB+E0jFRiXRuN7RL5rfLqzbxOIbt9
	UCz9Jx1MbIEkeN+fIFehaxwKtqb+UbTy9It5D/NMyzDt5qlJ1Uqz02XBswYT3GE07MOI8DDcVJM
	9xIxQYE2cNkgXxK/CXJ1wLtyhK1dKItSrhALV2SfDJ1KpwNLjxDZXTDKtr5mvDJ8XOQDUgNuUsq
	bhtzzUVcVz/bZNJdbpw4zq2MBbnyeqC4r7UIQtWDjxO9cQaEPH1EffCzSZ2F0JppbEVB7ae0i3Z
	hOx6QhYOm77nv3
X-Received: by 2002:a05:701b:464e:20b0:1b7:fa6e:d8e8 with SMTP id
 a92af1059eb24-1bbfdb93218mr4932073c88.0.1797597766422; Fri, 18 Dec 2026
 04:42:46 -0800 (PST)
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261107131710.89264-1-kmehltretter@gmail.com> <20261107131710.89264-3-kmehltretter@gmail.com>
In-Reply-To: <20261107131710.89264-3-kmehltretter@gmail.com>
From: Alexander Potapenko <glider@google.com>
Date: Fri, 18 Dec 2026 13:42:09 +0100
X-Gm-Features: Aa3M54reyE9AWC0CPZytytgCIevTiSD2yohhK5ubvdOHojhL5uHxdQ1MJNaglbg
Message-ID: <CAG_fn=UdRhAuMnywwLS6siwW+gu7BueHCE_EhNr2PcJztgS-jw@mail.gmail.com>
Subject: Re: [PATCH v5 2/6] kcov: Add a kcov_pause guard
To: Karl Mehltretter <kmehltretter@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Andrey Konovalov <andreyknvl@gmail.com>, 
	Dmitry Vyukov <dvyukov@google.com>, Marco Elver <elver@google.com>, 
	Bradley Morgan <brads@mainlining.org>, Anna-Maria Behnsen <anna-maria@linutronix.de>, 
	Frederic Weisbecker <frederic@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Peter Zijlstra <peterz@infradead.org>, Juri Lelli <juri.lelli@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, 
	linux-rt-devel@lists.linux.dev, kasan-dev@googlegroups.com, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

>
> With CONFIG_KCOV=y, restoring a previously clear flag still writes
> kcov_mode even when task coverage is disabled; nested guards also take
> that path in this case.
>
> The helpers are __always_inline. Guard users must be built without KCOV
> instrumentation because inlining does not remove the caller's own coverage
> callbacks.
>
> Suggested-by: Alexander Potapenko <glider@google.com>
> Signed-off-by: Karl Mehltretter <kmehltretter@gmail.com>

Looks good as it is, but see below if you end up resending v6.

Reviewed-by: Alexander Potapenko <glider@google.com>


> -#define kcov_finish_switch(t)                  \
> -do {                                           \
> -       (t)->kcov_mode &= ~KCOV_IN_CTXSW;       \
> -} while (0)
> +static __always_inline void
> +__kcov_restore_flag(struct task_struct *t, unsigned int flag,
> +                   unsigned int prev_flag)
> +{
> +       if (!prev_flag) {
> +               barrier();
> +               WRITE_ONCE(t->kcov_mode, READ_ONCE(t->kcov_mode) & ~flag);
> +       }
> +}
> +

This will write kcov_mode even if coverage is disabled (because
disabled tasks will also have prev_flag=0).
If we have __kcov_set_flag() return a bool indicating whether this
scope actually set the bit, we can avoid the extra writes.

__kcov_restore_flag() will then only need to clear the flag (dropping
the prev_flag parameter), so we can rename it to __kcov_clear_flag(
(and optionally check mode & flag inside for kcov_finish_switch()).

What do you think?
