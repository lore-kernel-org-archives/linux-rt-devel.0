Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798450881;
	b=gQpmma20H2KetUTA3MG0HicNewngvXm3z+OpbQ1OPQ+tBaRs7xasOxF0OAY7Q7KXf5t8
	 E2tibvH7SZ6YUTNme3o6gpPGhbDYLGG7OvQHL5tARu+YiBgQUgT9cc5F+v46OHfRw0EA4
	 sGcUcLzN8GUoE5XgmTmkvMqlNn+X9uaVojWN2zglXdYtdZ3uvzXdZxeuLM1+3ySgNq6/O
	 IkqiB+IeTb7XN2zX3pVPiJQYLjfQ6Pl73jOfLHRG8xUJ3gv0QtCnsh9/HhQ35Pt3AdZJN
	 De/N4OXJjrgArEMiNhu1H1Q3mXnKUGfU5d4DyqSdme6Vs8W2cIBxtMIqhe/0MIL5GBA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798450881;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Wi8iVSxVqSnHeEZ+WSPVw/DdR2rPNDpNdp5qT0jbf50=;
	b=T/pdcoK+BmTLH1ZBz4uvzZbkSN6uPAluQJr+MCFnAYqbaNY6mfFDR3gG7SWIdOTZIv3C
	 t9bedi7jg50V8/wFdmfQ2K+327FElhD5pr+5NRh3YlD1CSuKpjUhXVtekFIpYWER6Odaf
	 n35ALFOKela5YqMXGsQLFFFff/mW1oLmTeD4ovT5NeWKM0cV4wGQmyYLWbjM4gHrNbxUg
	 o02Q1KI1TumOG/D2gY9BkBmJHRGQUtYhPM2jDgjTkaK63YrF2aPVCaGJIz7Cnp+CQMfG6
	 wgmZLpwGVDojHsm7DyD4cMpmQaIMBhmPx9qmHM5fd1niQJDDD+YkUnmgK8kgdbgTjXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P06jOdW3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C90D606A698
	for <linux-rt-devel@lists.linux.dev>; Mon, 28 Dec 2026 09:41:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C90D606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P06jOdW3
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-681fb6eadedso3197705d50.2
        for <linux-rt-devel@lists.linux.dev>; Mon, 28 Dec 2026 01:41:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798450880; cv=none;
        d=google.com; s=arc-20260327;
        b=o9HR0LLUWMx1dw9g2S4EehmPZ0J9H7vtaYcSDyMq28KE3OlIQeLWB55+oI91OcX/5v
         36BxliTvjafm5W0SJQq7jHTD69q/s3xF7Uyn5SzBYNfICiFX2L2j1eOyLqn8adzSc2/9
         DdMfiH6AEmAKV+99droPWfXGtj9mg2635HtWho7RrEPYPfg81QRn9+0LJEo9GCu5MMiG
         o7LjSguvTkeC4HRAjWTiUDIPCMjDMNQWtEsj6A1sQkj6vFJWd09CZIJulgZ4O9SlZtG+
         ONSu9REUmcYybm9pSvo2I2DFCwAylhpF6uuTI6nxCwnduxGRms/hCj5bsFgobTCmW8Qz
         jtqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Wi8iVSxVqSnHeEZ+WSPVw/DdR2rPNDpNdp5qT0jbf50=;
        fh=gh4ktGklL0G1LdT+b6R8vJAz1qZEw9cgil/9Fqm0Mxg=;
        b=Sp6RT8qyAPLskqXStnqykcnnaufU3PCx+hjBohZCth9yNeehZW4UCB5Az5DYqTPyvc
         6H0fqpn+a+ywj4+37ANxxMzI5b643zb0H0ystdcf6JTzWLhKG2Z9bQs29M5X2fkrAutz
         /GYk7SysQIy5Di3wYyfqfAy+GObZEMycfEfyK5I0Zkxfyyi6ek1K5JIK6Q/jTs5wacsj
         MmM4/ndbfzSCosc1HKPSXH1CYSxTMBUAwt7WhdUwxO7KX/rS8NQAi+ScNHTZ03DbSgHl
         IsyTVVWdOc6zBSqR9pPU4KB29LEBa3ClKTW2PQK8UMUx4a0OAPsjI2eQBk3qiyYIiH8m
         b4EQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798450880; x=1799055680; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Wi8iVSxVqSnHeEZ+WSPVw/DdR2rPNDpNdp5qT0jbf50=;
        b=P06jOdW31sWW3p7Pd1V9WbXqreKk9qMkrHYUxbyx5itLavJP32P+50QzpjwL5Z28k/
         Lt4Yi5crtxBOs43a7spPdcXFN/UM36B/HKUQzCsLAZoNk7zLa6SYJ8rDLlXrJBiXH9Mk
         N3A8K1DN+QC4SOGQvrHyo45rnC2SfagwbPdv8Ezvk9LjJsNwi03r5tVy9Ywi5jdt2Wc5
         UovZzcxd8DOPefdzfwirFqVp+TIdN8/re+FvyATFFh0fEspavbD3SQ/Q7hmYQrHJA2Fq
         Ujrycy2jhyIQWl+WIQq7fuQvwxfLIwE2Hy/Q3ra1yeD8ZJmnsExLh4lxxFuRt3nngg8g
         Q8qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798450880; x=1799055680;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wi8iVSxVqSnHeEZ+WSPVw/DdR2rPNDpNdp5qT0jbf50=;
        b=2FmdX2McZ9UyG5FnSgwpDzvngdKgRNhX9JcDO0kiKy5f+4uJNAJSyJ02X37V410VHc
         6PQmqGap/0peylGlQquzUyz8FPvEtpIA/yl17oT0L5m6q/XjWc4NY9Y/gS9EXpTQ8h8e
         WqlnnYeDCIyMBgp5ljK3IlpJAkVyF+66Jqup50s/JfjQveRND7irQHFmpvn6496Civea
         fjimXEjujIw1q6zffrJsd9tOj7Qkp9F5+ovPjpp+bf593gwOqcXkxWnBhkbnX39GmP7z
         CHSz6HbTGQZ6efq4V8ZIlrDQ2nmCG6v+G8mpQk+tzmkJVYtPR+2uxuptIvbKBBOqNGa3
         lwKg==
X-Forwarded-Encrypted: i=1; AL+hErHVfqoa60qviDXOczYpyhmvqBxuVgLKDghn7ebEuDlALsJXxcXCDzGusZlSwWKLj/0wMLdK0ale6MQofNJj7Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uHLxH47JSiyrunt3vaLWmMAa0z00ps0JHi9B35BHO76F1dMe2OV
	ZUYW2pJf5F4A7NPOrL7wExjZBiyMyqrhdEVBqWMciGPhgPwM6XfnuaRSP1Ff6b8NP5UyOBF2V4/
	kPclO9XBXEjjZ/Rhn2IKmzkrLnm/5cRM=
X-Gm-Gg: AZFdTZfb3ZdcBeEvGyCgvKz5+T/Ly0T9rqIC/8U9qJQutFqCklM60hpcZRP2gejIA/D
	oOCVX1r8gJRbg0KerUbXjEH/yDxZ4yU/ooeTrT8H974y6+5Ku1E87dWfFHmZ4FmsNILM7M3aRkD
	/j7LdEXUedBURoytuduIjjJek5l7IEVPpi5FZ2agGEhAVRxusYsJWzxxsi4dv9a35T5L08vV4hK
	3ML2RcOFlbu7HQqED14idK2m9hB8LMtpD0x87PyOUlxii32Kp7eXX9zYDVds6y4yuzRm3VecpR4
	HtK9nFGBSCO2wQD9udQVnAyAUjnmqV+yXLSyL3YHCMITrpIIz3viV27JakZmiZAkQxPoMpBl33V
	1NmH9NfGh3s96LJaFHTM7XCg94MiQNjG4wpG6P046mYB/x17OYraEZifPjqGS4CVlcdBgR0mE6n
	zeqmZ3BQjTA4Sn3QnRz2iP8MpCi916Y5FisFFWaO2+by06JXdv9WZUHlHM80nANIaTjGx+7AH/c
	auv3mXijMV9v0SLs/5jAsFH965ogO7q0EZxV/BFPgmHWu6Hfxny9MGidsI6hA==
X-Received: by 2002:a05:690e:1201:b0:682:5676:52be with SMTP id
 956f58d0204a3-68256766245mr1598495d50.0.1798450879684; Mon, 28 Dec 2026
 01:41:19 -0800 (PST)
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261224-rt-mips-preempt-rt-v2-0-be8ce9341ef3@bootlin.com>
In-Reply-To: <20261224-rt-mips-preempt-rt-v2-0-be8ce9341ef3@bootlin.com>
From: Jonas Gorski <jonas.gorski@gmail.com>
Date: Mon, 28 Dec 2026 10:41:08 +0100
X-Gm-Features: Aa3M54oP9eXWkfPrjM6pDlfEqyWbMYdC6mL6Y56Lc8VXCAy8v5idQqP1l4_ipb0
Message-ID: <CAOiHx=nqp=z7capdjDJD38A5ZpA+XfOP6+0E+NpY2eFW2A4Kgg@mail.gmail.com>
Subject: Re: [PATCH v2 00/33] MIPS: add PREEMPT_RT support
To: =?UTF-8?B?VGjDqW8gTGVicnVu?= <theo.lebrun@bootlin.com>
Cc: Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Florian Fainelli <florian.fainelli@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, John Crispin <john@phrozen.org>, 
	Jiaxun Yang <jiaxun.yang@flygoat.com>, Huacai Chen <chenhuacai@kernel.org>, 
	Paolo Bonzini <pbonzini@redhat.com>, Paul Cercueil <paul@crapouillou.net>, 
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, Linus Walleij <linusw@kernel.org>, 
	linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev, linux-perf-users@vger.kernel.org, 
	linux-gpio@vger.kernel.org, kvm@vger.kernel.org, 
	Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
	Gregory CLEMENT <gregory.clement@bootlin.com>, =?UTF-8?Q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>, 
	Tawfik Bayouk <tawfik.bayouk@mobileye.com>, 
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>, Paul Burton <paulburton@kernel.org>, 
	Kevin Cernekee <cernekee@gmail.com>, stable+noautosel@kernel.org, 
	Petr Cvek <petrcvekcz@gmail.com>, Sashiko <sashiko-bot@kernel.org>, 
	Florian Fainelli <f.fainelli@gmail.com>, "Maciej W. Rozycki" <macro@orcam.me.uk>, 
	Justin Chen <justin.chen@broadcom.com>, Sergey Ryazanov <ryazanov.s.a@gmail.com>, 
	Lars-Peter Clausen <lars@metafoo.de>, Matthew Wilcox <willy@infradead.org>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Kevin Brodsky <kevin.brodsky@arm.com>, 
	James Hogan <jhogan@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi, nice work!

On Thu, Dec 24, 2026 at 7:45=E2=80=AFPM Th=C3=A9o Lebrun <theo.lebrun@bootl=
in.com> wrote:
>
> Hello all,
>
> Working PREEMPT_RT support has been tested on Mobileye EyeQ5 and EyeQ6H.
> They have clocked a few hours~days each, running part time with runtime
> checks (to detect bugs) and part time without (to measure latency).
>
> Cyclictest worst latency numbers are good, going from 12ms to 115=C2=B5s
> worst case on EyeQ5. EyeQ6H goes from 35ms to 190=C2=B5s. System workload
> was a mix of idle / hackbench / mbw / iperf3 both ways.
>
>    # cyclictest -m -S -p90 -i200 -h400 -q -D600
>
> Please note that a good chunk of this series is not strictly required
> for *my usecase*. The goal was to make a read-through arch/mips/ and
> fix glaring issues. Hopefully others can test and report back; I can
> give pointers to anyone unfamiliar if needed.
>
> Below is a list of patches. A star means it is code I can run on my
> targets. The rest is all theoretical (because platform-specific code).
>
>    # Raw spinlocks
>    mips: {cm,cpc}: Make cm_core_lock, cpc_core_lock raw spinlocks       *
>    MIPS: module: make dbe_lock a raw spinlock                           *
>    MIPS: sysrq: make show_lock a raw spinlock                           *
>    MIPS: perf: convert pmuint_rwlock to a raw spinlock
>    MIPS: BMIPS: make ipi_lock a raw spinlock
>    MIPS: BCM63XX: make the interrupt controller locks raw spinlocks
>    MIPS: lantiq: irq: fix irq_set_handler API misuse
>    MIPS: lantiq: irq: make ltq_eiu_lock a raw spinlock
>    MIPS: lantiq: irq: fix trigger type handling of external interrupts
>    MIPS: Loongson2EF: lemote-2f: make the EC locks raw spinlocks
>    MIPS: Alchemy: make the BCSR locks raw spinlocks
>    irqchip/ingenic-tcu: Use a raw spinlock for the shared TCU regmap
>    pinctrl: ingenic: Use a raw spinlock for GPIO interrupt registers
>
>    # Atomic context fixes
>    MIPS: traps: enable interrupts before sending SIGBUS on bus error    *
>    MIPS: send the ptrace FCSR SIGFPE on return to user mode             *
>    MIPS: enable interrupts after TRACE_IRQS_ON in syscall_exit_work     *
>    MIPS: mm: tlb-r4k: do not allocate memory for TLB uniquification
>    MIPS: mm: Read the CPU number with interrupts off in R4K TLB flushes *
>    MIPS: cacheinfo: Use the CPU passed to the cacheinfo callbacks       *
>    MIPS: SGI-IP28: drop the uninitialised spinlock in prom_cleanup()
>
>    # IRQ threading fixes
>    MIPS: Octeon: mark the PCI MSI demultiplexing interrupts IRQF_NO_THREA=
D
>    MIPS: SNI: fix the ISA cascade interrupts with forced threading
>    MIPS: TXx9: fix the i8259 cascade interrupt with forced threading
>    MIPS: SGI-IP32: mark the CRIME error interrupts IRQF_NO_THREAD
>    MIPS: Loongson2EF: mark the bonito dma_timeout interrupt IRQF_NO_THREA=
D
>    MIPS: ath25: mark the AHB error interrupts IRQF_NO_THREAD
>    irqchip/ingenic: mark the INTC cascade interrupt IRQF_NO_THREAD
>
>    # KVM
>    MIPS: KVM: free GPA page tables with free_page()
>    MIPS: KVM: make the CP0_Count hrtimer expire in hard interrupt context
>    MIPS: KVM: handle pending work before entering the guest
>    MIPS: KVM: allocate the wired guest TLB array at vCPU creation
>
>    # Config
>    MIPS: select HAVE_POSIX_CPU_TIMERS_TASK_WORK                         *
>    MIPS: Allow to enable PREEMPT_RT                                     *
>
> Note about the first patch: it comes from Vladimir Kondratiev's
> series [0]. It is here to make sure the series is standalone and we can
> discuss patches needed for PREEMPT_RT easily, as this one is key.
>
> My testing was done with more patches than that:
>  - some fixes on gpio-nomadik [1], the platform's GPIO controller.
>  - MIPS hotplug fixes, to be sent soon.
>  - MACB patches to improve IRQ management, to be sent soon.
>
> [0]: https://lore.kernel.org/lkml/20261123-i6500-cm3-pmu-v4-1-5a9f5351688=
f@mobileye.com/
> [1]: https://lore.kernel.org/all/20261218-rt-gpio-nomadik-v1-0-20f2845369=
c3@bootlin.com/
>
> Signed-off-by: Th=C3=A9o Lebrun <theo.lebrun@bootlin.com>

I have one fix for PREEMPT=3Dy I did while testing BMIPS, which I didn't
submit because I never got it fully working:
https://github.com/KanjiMonster/linux/commit/98098aabd43a3a05e192de4908ceb8=
ebd6505389
("MIPS: r4kcache: use raw_current_cpu_data instead of
current_cpu_data").

Disclamer: I didn't check if this is the correct fix, just that it
makes the errors go away from the kernel output.

I'll give the series a test later to check if BMIPS now works stable
with PREEMPT (it used to start to log "scheduling while atomic"
warnings, then eventually bug out and reset after a few minutes).

Best regards,
Jonas
