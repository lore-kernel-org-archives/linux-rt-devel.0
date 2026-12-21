Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860898;
	b=wrHiT38b7tISYTgaY51SCYjbTot9YnbD8+AR/HNqdx5kWrKEZ51hfGYalTbtgyR3wbzX
	 4han5Pn6qugsD566rIeROggJuba2u0aXXRtX8eJZcyrXPD/r6bYMEY6RiYl7Zw3kflKt1
	 ON1FcJeCVPY95RHGOK4Kq0UNP+SnL56W3SzDeal8Bl0JLhXvPORCpV1wbhHbSXg9IVcNa
	 XCmfB3z+OfCFwxXOPTwi+X4yBE9Z1fH6AH1F+RAihBbGL/02VWVZK6DgidvHcQ6DXQZAL
	 WxpwchYDoeX4ygyWMrjxDpRVCypAowZmVliQ+9duK2YQNIWuYd3EKki2Ut474bPF2fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860898;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0p0AxlB9TDuqcBNFh4k2tX2WTq48HynKhwyfWc2KWeY=;
	b=go5g2OC7yNn+m2x/vKkGP3HpEKghNgEldzvDHqH4U0hKFULqHYIGVJzwzDUwtPXlC3vZ
	 lKV2K3ZZqe00rkITS9c6LZHLavRpqGaEO2Cf/DTzlZT3oKL1GwmlNOp0lOwI+JEGLgWWa
	 1yjVIXWR1DPDubqqkw8nnsTEggAUH4mnRsxjvUI4xSces0aiv6usMRcPo/tXOVS5eaqs+
	 LqnoZNcv6QdsNEFiP2cW8rvosiY3CD2KkeGP/dXp6gn7Oi+cs66nqsYwHsywuHjId74+u
	 yMMS+TMu+bj3M8yhZ7lcqDaE1FovQpd1U9RPlBq9GrgGZCKjfnyIHogFnEQ7/PnEqcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V2U1vFzk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94E32606A31A
	for <linux-rt-devel@lists.linux.dev>; Mon, 21 Dec 2026 13:48:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V2U1vFzk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6103E1F000DC
	for <linux-rt-devel@lists.linux.dev>; Mon, 21 Dec 2026 13:48:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797860898;
	bh=0p0AxlB9TDuqcBNFh4k2tX2WTq48HynKhwyfWc2KWeY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=V2U1vFzkRXkz4hZBd9Fg8N37LZ1crU7pyQANrTo5+4jwQbFoFwKkDsHnm1ZetQY6S
	 YXYEYa9gD9M+5AAmg/V7ym/DYDTRSNoxQzzSdHII2x7XcpO/qxBnl6Wzvvm0UE1qyK
	 YUmYcpEQPzo6TL/C1ct1yWI3GwwunlGtACKi2e5V9DaoRriaU8Efdh6/hksdPbStse
	 VVowDeRPxrq2o7GGjKoXnbMfK1zsxPz75ja6PLTbJ1Gz4e0XZD1+223AlXGP+P5Miu
	 KKW3OeFfir68zR2Fg9bcc4/bz1H79jdyOQd8/VgB/ICo2npi/vopf9DCJ3fPLjfZkJ
	 IuQy4vJKOgUWw==
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c59da68672dso59665066b.3
        for <linux-rt-devel@lists.linux.dev>; Mon, 21 Dec 2026 05:48:18 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErESiomXlla4MTQYHeYDn7fdBdC0EnR1EGJ9kpVVdOOzkbAgDT+lJlDjPB5QqTK5PMsc7nGgoDn4ZFczOKnsFw==@lists.linux.dev
X-Gm-Message-State: AB4q+uF6ELRpUOOeGSBZ9AQ2M3iZbPkj6wxOy97fHdca3Dgg1LRZKv7s
	mhF6hF/6/4rySw9JSl1o/sOE1PLY0aWs923OUpS/rX1TX+V540aRZmfFwXNcgdkIH/rWL/ghKSt
	m2BGo/nol39wg3XnsjEszNMa+k3g6rcU=
X-Received: by 2002:a17:907:968c:b0:c46:8913:d89d with SMTP id
 a640c23a62f3a-c599c65c660mr437596466b.14.1797860896977; Mon, 21 Dec 2026
 05:48:16 -0800 (PST)
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com> <20261218-rt-mips-preempt-rt-v1-21-860f28dc63e9@bootlin.com>
In-Reply-To: <20261218-rt-mips-preempt-rt-v1-21-860f28dc63e9@bootlin.com>
From: Huacai Chen <chenhuacai@kernel.org>
Date: Mon, 21 Dec 2026 21:48:05 +0800
X-Gmail-Original-Message-ID: <CAAhV-H6xZQA+VT-qE64-bUJoBgVhf2GnK=t22PpEJ=D+dMH37A@mail.gmail.com>
X-Gm-Features: Aa3M54oS2UtZHkAfSg1ik3lmMACSaoRkvCNI5pWeaSIucGRX-91BbXNst3PtX5Y
Message-ID: <CAAhV-H6xZQA+VT-qE64-bUJoBgVhf2GnK=t22PpEJ=D+dMH37A@mail.gmail.com>
Subject: Re: [PATCH 21/21] MIPS: Allow to enable PREEMPT_RT
To: =?UTF-8?B?VGjDqW8gTGVicnVu?= <theo.lebrun@bootlin.com>
Cc: Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Paul Burton <paulburton@kernel.org>, 
	James Hogan <jhogan@kernel.org>, Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Dengcheng Zhu <dzhu@wavecomp.com>, 
	"Maciej W. Rozycki" <macro@orcam.me.uk>, Florian Fainelli <florian.fainelli@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Kevin Cernekee <cernekee@gmail.com>, 
	Jonas Gorski <jonas.gorski@gmail.com>, John Crispin <john@phrozen.org>, 
	Petr Cvek <petrcvekcz@gmail.com>, Jiaxun Yang <jiaxun.yang@flygoat.com>, 
	Wu Zhangjin <wuzhangjin@gmail.com>, David Daney <ddaney@caviumnetworks.com>, 
	Atsushi Nemoto <anemo@mba.ocn.ne.jp>, Paolo Bonzini <pbonzini@redhat.com>, 
	Sanjay Lal <sanjayl@kymasys.com>, Kevin Brodsky <kevin.brodsky@arm.com>, 
	Alexander Gordeev <agordeev@linux.ibm.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Qi Zheng <qi.zheng@linux.dev>, linux-mips@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-rt-devel@lists.linux.dev, 
	linux-perf-users@vger.kernel.org, kvm@vger.kernel.org, 
	Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
	Gregory CLEMENT <gregory.clement@bootlin.com>, =?UTF-8?Q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>, 
	Tawfik Bayouk <tawfik.bayouk@mobileye.com>, 
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi, Theo,

On Mon, Dec 21, 2026 at 9:05=E2=80=AFPM Th=C3=A9o Lebrun <theo.lebrun@bootl=
in.com> wrote:
>
> MIPS meets all requirements in
> Documentation/core-api/real-time/architecture-porting.rst:
>
>  - IRQ_FORCED_THREADING, with clockevent, PMU and IPI interrupts kept in
>    hard irq context.
>  - Kernel preemption.
>  - POSIX CPU timers expire in task context.
>  - Soft interrupts do not run on a separate stack.
>  - No FPU or MSA use by the kernel itself.
>  - Exception handlers enable irqs before sending signals.
>  - Locks taken in hard irq context are raw spinlocks.
>
> Allow to enable PREEMPT_RT, except with MACH_DECSTATION and PCI_LANTIQ.
> They take a spinlock_t shared with other drivers with irqs disabled:
> rtc_lock in the DS1287 clockevent callbacks, ebu_lock in the Lantiq PCI
> configuration space accessors.
>
> Lazy preemption is not supported yet, as MIPS does not use the generic
> entry code.
We have tried generic entry code for MIPS:
https://lore.kernel.org/linux-mips/cover.1634177547.git.chenfeiyang@loongso=
n.cn/

Huacai

>
> Signed-off-by: Th=C3=A9o Lebrun <theo.lebrun@bootlin.com>
> ---
>  arch/mips/Kconfig | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/arch/mips/Kconfig b/arch/mips/Kconfig
> index b87def49930f..68eb5d97b5f4 100644
> --- a/arch/mips/Kconfig
> +++ b/arch/mips/Kconfig
> @@ -26,6 +26,7 @@ config MIPS
>         select ARCH_USE_QUEUED_RWLOCKS
>         select ARCH_USE_QUEUED_SPINLOCKS
>         select ARCH_SUPPORTS_HUGETLBFS if CPU_SUPPORTS_HUGEPAGES
> +       select ARCH_SUPPORTS_RT if !MACH_DECSTATION && !PCI_LANTIQ
>         select ARCH_WANT_DEFAULT_TOPDOWN_MMAP_LAYOUT if MMU
>         select ARCH_WANT_IPC_PARSE_VERSION
>         select ARCH_WANT_LD_ORPHAN_WARN
>
> --
> 2.56.1
>
