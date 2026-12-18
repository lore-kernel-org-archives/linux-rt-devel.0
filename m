Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797600049;
	b=t+hrHNunqqUTP1dzzOS75rUgw+W/dxerr3ud3YDHFo34SFRxtXXSGKm0cEPVOKgThsBX
	 sFpieFsZmrSxPxBcZ05L1Cv62FMg1AKglAmOf6m3TYlSP2EtCdpQzcMviRMvKxgWbrSCi
	 yXeW556iCIW0hZoU6+C7ZwV8O9CYvRpTBe1FnU3WkLSliaXqoSwEMNOWEcGo5O/21L9Fh
	 B0//R6v9j9ldTEM22kVLSU5AlxsLCbhELDepdQBXipFdcNwR14apJKqiCltD+RG7kAxjA
	 /PNGUcWsLVg197BiQHAxDbX+otH+Vu77h3BUfZmzyUjap6Dh7eWFfxY3aUMtQMkwtnA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600049;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9iQ+yftio+4tN7fEQAWu4fAfTWNgvZ+3jq+tf85xN/w=;
	b=aEUJDjPUrsR/XBzi426m3AiWwpV2tbdC7WzokP9KT5wplwquXiF4oxPjQXvOhjGmP5RP
	 sYZiAJUJJh16t1655UkCdEIodi5fjBVKXhsm7x1FzakXciC7bUwgx28kZTmGpse8YR0fj
	 2jSd6jazApPEGRxaJlIOUXBvKBAPb+FK7DYvbvuiO2cYMBqyZYVloty4ShQhuUoavQFoP
	 3FdhypEpufUE4voLrd33G5lH+FtrVkVDREk1UAfwihxPxwZqHib8l6EaGnbZxigP7WrS0
	 hkgB9krhP1bUZWBnJFlX6R3N+U6wVu+R83VNU5Skq1qNzq8RWC+HnG1fN/cKUG8gIfw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=C7Xb5Y9n;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11D9C606A32E
	for <linux-rt-devel@lists.linux.dev>; Fri, 18 Dec 2026 13:20:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11D9C606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=C7Xb5Y9n
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1aefd1bf74aso402519c88.1
        for <linux-rt-devel@lists.linux.dev>; Fri, 18 Dec 2026 05:20:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797600048; cv=none;
        d=google.com; s=arc-20260327;
        b=Wn6euGMmQWCb4K/vEpZt4b+V5gZ1IO6EkhVXDhqArX6PY9/ZhZGqhVW0P+y0ag9L4d
         eQJWa3MHQU9oQv4/GNAj4LfS49l+zMOL2VxTL9PhHKqhZKfyQjNPa8113LlqXcv4C7gU
         xlIBYWhB3Ag5Ku6wByF9yKSxSkO/yuUDBqxZPp+/+F6Y7prhCgtaLUOUXglTZzg4+KRk
         VzfFB9YKcljcrDMyQM7mpANWheLF7IT0bKi0SdRWsKMLqwcHlV3dQmpSPRMJFou9iSyf
         P3f6YROdLhZXCK/dY4e87tBc7LWWSw/PyIoIvMQCu5scOqXSfXXeZKDAGKkM/oj1UxQS
         Ij+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9iQ+yftio+4tN7fEQAWu4fAfTWNgvZ+3jq+tf85xN/w=;
        fh=3K2vOQ2g4FjjNn/KhElRWn66uHJUGW+epj1tycMtqxM=;
        b=YlzdQAC0ZGOdDHoUFgTQpypQVIddqirwd7Indtzu1iZSy09d2jil8V6O1OuiH6pW89
         bkB0z89LaSl2oR3Ov0hIbh2E+OFvDINt4ZeQ43jL3ZZH7onea/3106my2oDLtz6meNtR
         t+eBdtZNkMIclOYRAFuQwTK9TJWLLMWmzQeOyLuTrv4vUUvXezs31zzwlLpQEGKuvQzV
         hezOToIfICV90IzuiEYSnf7VNMljC2IHBjroCq9ahwwocRr2qdTRASR1W7EWXAzumt+G
         KYpG/fX7Q0ueeha+Up/XkARwNEenTlPx3Ol5j1JavGnHsdjjR1kQQhqffywJakIJGG5t
         G6XA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797600048; x=1798204848; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9iQ+yftio+4tN7fEQAWu4fAfTWNgvZ+3jq+tf85xN/w=;
        b=C7Xb5Y9nRS3AzmQ2XWMz5gLjHULaqyhjFnhcNzB7Gf14+ofcve7SMoEP9nNc4/ySDu
         bB4YdfcD7/YMYjw/17vh49/QL4EG7/nVzvcCaCmqkNw90/ABpyNPiZ40O/N2OQFwMHQY
         aFZsXuDnZqbNF71oU/4eQ3Lqeh/ZBiYHxMtAKTY0SXJFpSYzTTmeBdUe9mZD4Ex25yOT
         3AhJmtCpHLPSC8JRzxgZRTu4742RkXaO+lMbHtppvy+knbcdy6DP2fgKbIq8ZQqtuIfm
         bLsP5mFKQTrMNJhMmQz5qQVv1c/KumF1STP8tQYYWjBR9dqLOLj0ysv9o6DtqXVPkyk8
         +lgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600048; x=1798204848;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9iQ+yftio+4tN7fEQAWu4fAfTWNgvZ+3jq+tf85xN/w=;
        b=J7k+bU0AjtGPyjDCxJYX5gj2DY8tKct+RLAI87wnM9biDtQN9x+Fq9mDgr4yrkG2Qp
         0U5MqvkmxH+tyXD0mOzmRsrybxNglMXFk7ipmJK8IOgFg5TBO/N/VRlSm7xBi/37x14x
         +B2jZaZuUwLKfzq/GQqp9nBou+y5MGx4vDs06OL2QYdLsyF4n9g7FrXAs+UYRM9bMwb7
         h/OZUnPv/uamsvpBxEzA6Jzct4IhCb4/egrABHfKazn6xBH2TUeye/VXs1uuPctidTSN
         VGctrvZ3QonS9nPhkaJgJaEgcf2wk03x7/Gj7qkQDFdCXF8nAaMYic4imrpSaU2BcmHK
         Wh/Q==
X-Forwarded-Encrypted: i=1; AL+hErGCb135IknX1Of4iLhJ2QYhIS198KGof3jPEJ84bJU6K/maHPBHZeQ6WqrJQAWD1tjOCt0U8MhljTGlDLkWiQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGIU0jogAZgfM/cr3n+cWyG5lnWcPZTVRVuCh1ihNsdP5vWcr56
	1PWHhsBAdtcdcEfsEL0Va3C5j4bu5Yrqnc4kbjmEp4afdtfAZu+Dz1rb9WzcMbwXdFCg37Wvez5
	ktXEmoxMnnSaLnOUBZR2aHjWTHl17g1omooQL1KtR
X-Gm-Gg: AZFdTZfCNaa5jXtruzI3a/im8uSKcnw2O4wJj9BO4rtw/ILvkMqQRrcV2UlUE0CMxfD
	kg+YWUkmor9+QicW2/zfFoutysavXjXkphsXGbgyOeohvV1fFbxTdYQur+18FIk2GXDH/+U+NT6
	k+YkSVZigp1Ah+tgGCwGaqC63xkAemz4bsTOj074gVZM/Z/IWD/O3MxoHh+5wSwd+iIbo8VcEKg
	N9mBIZh+oUx3Bj8V/jKu83bRG6RhhAEOXuoqQk9SNdbaThSAaI0KKPyC/h4DzqqCsoqQzwe+Trb
	cN0RXuA3lsPd/PSMAZypNmSCgovGYu3i7ay/NlLhBteQ0RHW9Saq7mqFuUQ0tDMYUchRSdD4+gi
	F6LC9u1n+svQGpJsp6IQuKr8XUlF0JpaRikCkOZPT+Bs/8JsESEFn+H06TduG7Y9uCY2Jkw1r6A
	ymJimvU2bVRwrt0PzaQpXYcT/dGFJz98VTcpU=
X-Received: by 2002:a05:701a:6946:20b0:182:d0a8:d1a9 with SMTP id
 a92af1059eb24-1bac540780emr6455691c88.0.1797600047284; Fri, 18 Dec 2026
 05:20:47 -0800 (PST)
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261107131710.89264-1-kmehltretter@gmail.com> <20261107131710.89264-5-kmehltretter@gmail.com>
In-Reply-To: <20261107131710.89264-5-kmehltretter@gmail.com>
From: Alexander Potapenko <glider@google.com>
Date: Fri, 18 Dec 2026 14:20:10 +0100
X-Gm-Features: Aa3M54rftEQasDMzqRu33nv9MUjLs1G2R5adNVgnRwZMa8sHwdJCQZjnMVP-6X0
Message-ID: <CAG_fn=Wn0yLabTvEisYEiEYUUxN95jMA7F5oZjMeTUOnXwHw4g@mail.gmail.com>
Subject: Re: [PATCH v5 4/6] sched/core: Pause KCOV in __schedule()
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
Content-Transfer-Encoding: quoted-printable

On Sat, Nov 7, 2026 at 2:17=E2=80=AFPM Karl Mehltretter <kmehltretter@gmail=
.com> wrote:
>
> kernel/sched/ is built without KCOV instrumentation, but it calls code
> that is instrumented with KCOV, such as sched_clock(), architecture
> CPU-capacity helpers and profile_hits().
>
> During preemption and schedule() calls, these callees can add
> nondeterministic scheduler coverage to current.
>
> With CONFIG_KCOV_SELFTEST added to x86_64 defconfig, the interrupt
> selftest fails under QEMU, detecting spurious coverage in
> arch_scale_cpu_capacity().
>
> Annotating each callee would spread exclusions across architectures.
> Pause across __schedule() instead, extending the scheduler exclusion to
> its callees.
>
> KCOV_PAUSED remains set while a task is switched out. The guard in its
> resumed __schedule() frame restores the prior state.
>
> Signed-off-by: Karl Mehltretter <kmehltretter@gmail.com>

Reviewed-by: Alexander Potapenko <glider@google.com>
