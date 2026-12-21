Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797871524;
	b=Y3LKk8fQNIvzPHvuy/LKhttXPT+gvgnHugCWNsjL0JD4KN8T62n3URiwoiC0miCYQiVF
	 YzUr3y6ytWi5m+0JId2dDt1k5bEp/gt1QwS9cx64Dk91VH01NzsqVtIoUlSUHG+cdmJsr
	 Rx6GtUt25l6OBFYzCEWB+GKoOaHYWbysHlzN5S5y81OGMrr4qbp0XY838hfjIuRVSMdxY
	 HKIRhMYbtVl0CNFmvh+8QTTdjmpT9XhQyG6JyfyulwHr+KxaXlz3lHefuBAL+vV+YUYYb
	 te3rLpV4B+Lz5UW4WhfR3lABS6va5v/EddSJ+1kwe6dQyQ/qibZzmvb5i5hZ5Ob4U7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871524;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=mmuAN5kK5RrL6kQzGeJ+uYafSBSvMchGVxKMSAymjAY=;
	b=44hDjv1M1mwCnV6hDKm2uxidOUm2uMA4q18fsIi1fwyeYWJ/QaFyM7BHAMS4tmbn1t+9
	 DBPMp5HGcYl9GwNKK8WjTVCsjgxCePQsr+cB+2emiyBwhxeLhfWteCWjIW3OHKNxRRX0i
	 yRAmufFbsBKXYNZ5yLHayOOMSNdP2twvPCnzvbJ+9r197S17PCx+1jne1RUpQC1HoIe06
	 YZulDN37MKE3yxAXTjzMq7BAFdRNhhvacv6QNwe1bUmQou7lkpDCSlgn4Fk1Ve6y7Fo11
	 smKyywPUHJ1RZcesDkfAp2h2YnorEDYj7QOLnxBcTMdMw+hL8lYqdbQBl01l84u81kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ote8xULw;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=PevEVynh;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4080A606A338
	for <linux-rt-devel@lists.linux.dev>; Mon, 21 Dec 2026 16:45:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4080A606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ote8xULw;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=PevEVynh
Date: Mon, 21 Dec 2026 17:45:20 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797871522;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=mmuAN5kK5RrL6kQzGeJ+uYafSBSvMchGVxKMSAymjAY=;
	b=ote8xULw3fnbiy/WZPjvpSl7xADRATIMN1k3qjBAFurgcrSxLMUxlv9TBmC3pfx0s0hVaL
	gswjl4DTJQH9w2kNsuoWkHt4h9VR0WVhtDmcYAR3KCrGR09GbKSKfifirMcv+AY7rhJipk
	6x514O8iDdrgXUOPoKy6b9f3svVLdKVmtYKprYCS7bWSMVzjQpsPIvE4omiEsnFyVjZkDM
	yIvaHGUd8EtKCpr9DcuGAiGLA9jj9pvTGcwcwGF40f/1KTokHRBQslcVvVmLI72Ok/u0yl
	y7KOXti1w/hkVlgu8VuTobfIAqOwZx1yrX5sNFK1ugGAs+TX7n5vViNaAobi8w==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797871522;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=mmuAN5kK5RrL6kQzGeJ+uYafSBSvMchGVxKMSAymjAY=;
	b=PevEVynh/JGyx+brz2yAmo5VOvvibnW1wfnT0wQSJILLTSu/GeMp30SlJ7Yq1iJaCX0/oT
	uMtMzjpZWMoADkBA==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: =?utf-8?B?VGjDqW8=?= Lebrun <theo.lebrun@bootlin.com>
Cc: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Paul Burton <paulburton@kernel.org>,
	James Hogan <jhogan@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Dengcheng Zhu <dzhu@wavecomp.com>,
	"Maciej W. Rozycki" <macro@orcam.me.uk>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Kevin Cernekee <cernekee@gmail.com>,
	Jonas Gorski <jonas.gorski@gmail.com>,
	John Crispin <john@phrozen.org>, Petr Cvek <petrcvekcz@gmail.com>,
	Jiaxun Yang <jiaxun.yang@flygoat.com>,
	Wu Zhangjin <wuzhangjin@gmail.com>,
	David Daney <ddaney@caviumnetworks.com>,
	Atsushi Nemoto <anemo@mba.ocn.ne.jp>,
	Huacai Chen <chenhuacai@kernel.org>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sanjay Lal <sanjayl@kymasys.com>,
	Kevin Brodsky <kevin.brodsky@arm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Qi Zheng <qi.zheng@linux.dev>, linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-rt-devel@lists.linux.dev,
	linux-perf-users@vger.kernel.org, kvm@vger.kernel.org,
	Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>,
	Gregory CLEMENT <gregory.clement@bootlin.com>,
	=?utf-8?Q?Beno=C3=AEt?= Monin <benoit.monin@bootlin.com>,
	Tawfik Bayouk <tawfik.bayouk@mobileye.com>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	stable+noautosel@kernel.org,
	Thomas Richard <thomas.richard@bootlin.com>,
	Paul Cercueil <paul.cercueil@bootlin.com>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>
Subject: Re: [PATCH 13/21] MIPS: Octeon: mark the PCI MSI demultiplexing
 interrupts IRQF_NO_THREAD
Message-ID: <20261221164520.120NSjp4@linutronix.de>
References: <20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com>
 <20261218-rt-mips-preempt-rt-v1-13-860f28dc63e9@bootlin.com>
 <20261221150220.TautEY8o@linutronix.de>
 <DNQK6P0PRZ4E.4SXL3K90YULS@bootlin.com>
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
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <DNQK6P0PRZ4E.4SXL3K90YULS@bootlin.com>

On 2026-12-21 17:41:39 [+0100], Th=C3=A9o Lebrun wrote:
> Hello Sebastian,
Hi Th=C3=A9o,

> Just to make it clear: I won't act on this review. Maybe someone more
> invested in the platform (and with HW access) could send patches to go
> the irqdomain route. Anyone? :-)

Sure. I don't expect you to or see this as a blocking issue. Just
pointed out the obvious while looking over it.

> Thanks,

Sebastian
