Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797599614;
	b=ikTANNSujLHRpFfuAqFMTiWaPqrw+z3a6IIP6sguMW4rRV3njzISGKDRQmVfh+PEBDBE
	 ojrVIS+lCaVpOur9p+tdq/CK03aA03GyfBkQ85228vQZ8FbEH/gw14qYBm92xMVQDo/2a
	 WW6aY+AJnFF1gjUEnNzgLkYWhk3PvyhCoHhwpNhoTm1n5GclTb/YExF7z62iwsQQu+Hqd
	 a5KVUFyuPoMgW0WBT2DPa9+bAYuJX+C4l1WSrv1WszdUCafHlGKMmJBfHWal2/jPJQL9x
	 dNnPxEBSnhadPSGAReaAtv9CZTwZQvj4iOA98mmoYP9KSxtlFiU6gdjRulx4BUSrKzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599614;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=eCMXhwgAkQTB+YJD7ZFdvGRaYdImIxYaPjKuyA69BU8=;
	b=Q9Nm67/zCrkvxmZ8C2LjCMxqVGGwUHx8aYSWU1G3KacT7Q0S0JCsZbaLLScRWVjOETjt
	 eKS/Px2eVkTY4IP9KfDstDHiQK2KismjoV3rtvKVgLkmPT0GsZmAwmORrwEjbgdrsdRv7
	 VjbrjT6VtfSP4SpG5A4eYFkOIeTzI6pxYjUjx1ryyzSPN77hQavIpclGrc87SZuamaiFZ
	 /JMWEyiGThNKnSyQdxClkoXMxWmvLKsQKZ2v2Am/jqynkF8uyyhfl++h9zNk+eNJNRDny
	 ydddqFT6DiJyUjkTR4n3gf4mpaQvjZuz7z4OBVc1BwOFXxpkNnrGV/cdaKBapmYjBwA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XO9JRHN7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1D8E606A32D
	for <linux-rt-devel@lists.linux.dev>; Fri, 18 Dec 2026 13:13:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1D8E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XO9JRHN7
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b546061d58so4644523c88.1
        for <linux-rt-devel@lists.linux.dev>; Fri, 18 Dec 2026 05:13:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797599613; cv=none;
        d=google.com; s=arc-20260327;
        b=nbpFJSI65+UhPrjE4vYEl2lL3qpMxCzRL0vBRrPs+RdYvvd1m9R6+Iw0t/AMOeqm81
         gN+hLWQJcY5fVYg4BR5AlqCe4RPWwi+8E+ODYaqJ2g4E9MJPewp2FglYoNf+Rv4WT1Kx
         TZ4Mp5DZQAgknDM/fHR1cXnPes17Hah6MY86hM/8n/lAVWS56+Hn8nGpFMp/QxBMN44G
         f3TPoPT+V4TVs2tfm9yO6H7As/K12UYU57X4LaRNZ3EUk7w7PdzWjpZ1jgbROx9siQDf
         qe4palTWwvIZ4BR3NuLlJOQP/Bk58QFcVcT3oFoq0NM0SERn5lsW7SvIYw3bBdqSole9
         Lf6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=eCMXhwgAkQTB+YJD7ZFdvGRaYdImIxYaPjKuyA69BU8=;
        fh=Bd/UE22GPDPMpl91MW+QGUBAI33mpTOWZm10WSCNHV8=;
        b=RSuUlAHOdDzLjVBEL3xz4sw/4ehEQP9ORvzQ/2IgW3JBiN0knRRYppavJ2EEM7+1AP
         1aQCv549zsxYeUo/ex5qh/Pa7ZtDtMq6J3lgwDBt91gQC4pB7Kuv4y2jkSwFksvgQHaq
         nkhk5SKi7A0G8+qQnNXIChfmsQVFLoCimS9J0JH8hzTlt3W1uW0DSS6rtsWKt2e0Q1Bk
         0PyqsccLgziX+uHbyc+6hWzJkGrIyYdO9xm+9+lWD2qXf2mFQT4l+4wu9ibdH8tD3Rup
         oAHqMkoJ7DDxqX+Sbo3JWACeknaeREF9iE+fZV7rfGZ5QoULRO84GB9jBFHB7zmjMxi3
         DdbA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797599613; x=1798204413; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eCMXhwgAkQTB+YJD7ZFdvGRaYdImIxYaPjKuyA69BU8=;
        b=XO9JRHN7BvUASEzFJawHjxg1/1PNF/0k17NOOO+7AqmZ3MC++MUL55SHdOvO6FzA1X
         q6uf/yOTW/BC3kNL1f7SBkXTcxJXPYnUJv7Ho4ZJCB95TG9DAQOmr/Jvfn7+mfklJape
         DKFGKsP4y4sCDmx3QJJdQOxKCMEMhr3hkZtiIcBzBNcTNQwifKd8SJOWFQ64asRieLpw
         V88jwmqYTgzDR+a6t35UZPigU5h8cNkqqq0T9ka/hfYBz/VxDOaBVMU6pkyhZpegxrgw
         RMyVQW1DqugjthoBiPfdET0ZLlTqzy7evc/icwu1WzS3XJBxqdfOrjEJ0DQtFb5jAYtG
         DK0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797599613; x=1798204413;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eCMXhwgAkQTB+YJD7ZFdvGRaYdImIxYaPjKuyA69BU8=;
        b=KcaqZaeto+V3M5exM3xP2lYOM31MUx8Z+5/dwSgZz0D6aZvpuNQ5jItw0+Q65bN+aa
         xmny0iokuRcRZ36i8LlFJTEJdCnt4wafPxeA+2nd7Ot6jidUtTDSZZV8+4dxKFsd8w4I
         U3eb4kkjqa5q0M0hKBF6IdpZvtcazuCnc7/7Pc6skV/XJAGmSLe7VPxmTqLjzJw6p6Da
         D/jJfPRjBixr4T7zfZUB3f2rusErcUEMsBp6N2Ph23mKc6eGoz96SCJiBJ5oppWZThZ6
         dyqfYS2AZwdJiKp3zRK4bpH96TzWWg3dCSEaWt8fiTAWHw95paKX6frq4sRBhdVKLu9l
         gONA==
X-Forwarded-Encrypted: i=1; AL+hErGUnmRPGcVy2MD+E3CMEVaEbOyfu8VDW5IfNt754WmRD4NlNvRQILzN7hsIRPhKP5uXeKo7WRvOxBnfvR9eTA==@lists.linux.dev
X-Gm-Message-State: AB4q+uE2QogbwH787I4m85cpbr2h2fAkx1iHygEI7903WVoZBFxk4ONy
	9SHZwZ2vEyLX+ukhM2MWXwSudkUjlHWymI4/jiXroOdk0njGlEKXYjtlvMF5+iLGMzCacUwhZNS
	siBEORof2FdlmFwJgMkUODh0WhfeQUvxYK1tfFRTO
X-Gm-Gg: AZFdTZdZGQ6HOVGqeOBcn+/4q7cN+AC0z4P4N0926CYeXIONOylokpuKE8/JjBvpuuw
	dsy9bCHGKV+QzxoxosIFlIOv8mqjlz15tfJmu5pwhlU+EnBQszCdqvQ3otTZWKsLCoiSshj2+4U
	N/mT7wZjvhV6xW7AcO3zd68X3cO/z5QGTQtk4ooqlPlUJXpKmXnt/WxExNJROcWWJjI2Ah7jYCC
	jv9Dh7R8feLGWp3JG0cMrQmPdwvpI2sgsd4YjthR7LZ5BLEVHx1YJeTYkWIXfjfLlxL4z0goxrj
	svVeB4fW61bPJ4RmVpFeHVF+9BwWHnOIbyjW53iAZ5shv/2zxyXQrQ1Nb1qaYX5zxSfUqHb+Dgk
	g8E6r6a2tw5e/hHRUMSCFZN9MaiF5EsmTzY+qs/LxwG1eAicmd32o0dSn2p3FZ0aa6IZNOwqfuz
	dPuLDaHEZU4oU4
X-Received: by 2002:a05:701b:418f:20b0:1b5:c1c7:6a41 with SMTP id
 a92af1059eb24-1bc0b674213mr5547638c88.23.1797599606803; Fri, 18 Dec 2026
 05:13:26 -0800 (PST)
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261107131710.89264-1-kmehltretter@gmail.com> <20261107131710.89264-4-kmehltretter@gmail.com>
In-Reply-To: <20261107131710.89264-4-kmehltretter@gmail.com>
From: Alexander Potapenko <glider@google.com>
Date: Fri, 18 Dec 2026 14:12:49 +0100
X-Gm-Features: Aa3M54qWPAlu1XItab6ZK51nQlJqU1MqvO89_XErG5TiLsZ2YipgDebU0wFbqWk
Message-ID: <CAG_fn=XMLzt3nFKpBNTspwqQhSDPsSsdsTs2vhAVYotyBq5Mrw@mail.gmail.com>
Subject: Re: [PATCH v5 3/6] hrtimer: Pause KCOV during deferred rearm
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
> Deferred hrtimer rearm can run after HARDIRQ_OFFSET is dropped. in_task()
> is then true, so KCOV attributes the instrumented timer-reprogramming
> subtree to current.
>
> With CONFIG_KCOV_SELFTEST added to x86_64 defconfig, the interrupt
> selftest fails under QEMU, detecting spurious coverage in
> __hrtimer_rearm_deferred(). The same happens on s390, RISC-V and LoongArc=
h,
> which also enable HRTIMER_REARM_DEFERRED.
>
> Excluding the involved files instead would cost their coverage on real
> task-context paths, e.g. the hrtimer and timekeeping syscalls.
>
> Pause KCOV with kcov_pause_scope() in an __always_inline wrapper around
> __hrtimer_rearm_deferred(), and map the wrapper directly to
> __hrtimer_rearm_deferred() when CONFIG_KCOV=3Dn. Use it at all call sites=
,
> including hrtick_schedule_exit(). Callers that may run with KCOV enabled
> for current are built without KCOV instrumentation or marked noinstr.
> HAVE_NOINSTR_HACK covers pre-GCC-12 x86. The other affected architectures
> restrict KCOV to GCC 12 or Clang through ARCH_WANTS_NO_INSTR. This avoids
> relying on __no_sanitize_coverage, which is empty before GCC 12. Tested
> with GCC 8.1 and 15 on x86_64.
>
> A later patch also pauses __schedule(); keeping hrtick_schedule_exit()
> guarded here makes the deferred-rearm fix independent of that scheduler
> change.
>
> Fixes: 15dd3a948855 ("hrtimer: Push reprogramming timers into the interru=
pt return path")
> Signed-off-by: Karl Mehltretter <kmehltretter@gmail.com>

Looks good from the KCOV side.

Reviewed-by: Alexander Potapenko <glider@google.com>
