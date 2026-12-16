Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460001;
	b=PNGXxG4bh1Z35UfdN+6FpsBOApGxh57+vhZwd4WUqog6l92ocb1rB0hAjkX7fxo7QrIN
	 IINw0RvFo1pfiOzzkIWRrk8Dm2jvPFzUOQOTDJDoyeTfeNXElZF9rMb8wzJ6vQygQSfUQ
	 I1NUnGDS+RIvlELdxQRRrZXnEU0odCRUL7maRhrvmsF8VFFIKFE/vyrBmxFvUVZBxpeLu
	 4GyEg/vD0RmCjduJHh9ldoxrCAwGwADwDj2AjuCwpaTwXgua1uNzKgN1hskDhgclzkw8i
	 KpLZs3FRH8F7i587g2Nf/w6unG4DEUJSuu551TiUUFTn0ATtfRadZX6wJkLtoes+2/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460001;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=F954RB6llHIUWuB3lTC+qCfqNrpwynsZPXha8T99VmI=;
	b=OafnCF58PXOr8IiaUcporm25xBCORc857fm3RkzVzV4o2/FIzav8GffgpOlsv8qFY4l9
	 NtJhwdHFA1ECq/EQEG2fMVxnLGV2kg5GKb7R/zHeFGJasDINnnlrAR5lGwYof4WT1EpPq
	 H2MmV2imO50pP1feyezsf+FFvlfxbAJyUPyzniE8QtreSrUOr45E5+q2CiS279e9WoO6m
	 FfAHncSYJsQGo0Y0xIuf4XH/affVZBdqtiLWWgbbPuu4fcynTTF2obgbU6YQfMeyiSmrV
	 lAfNEGgblTNJ/WS9w8WPLLUZmbgHTQC/qGehcDc8yX7/cfnXsEChSd21SYsIrPMSldA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=pLiW+x5e;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F700606A321;
	Wed, 16 Dec 2026 22:26:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F700606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=pLiW+x5e
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797459993;
	bh=F954RB6llHIUWuB3lTC+qCfqNrpwynsZPXha8T99VmI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=pLiW+x5esZ/pxG2HeEBbNZZUm5ncrlvyovclE6lFVEV5dhE4hOdGdaxk/gFlj2qst
	 WxsFy94yPNm6RvAoay4Ls2vzEZwwxmsuQH46Mr9Pm/xbAPrzI+SbLJ8ZJ9SdzooeKm
	 4Dl8G0mH2bV4Q5sHlbsM7XLYQ+tPg4/4NJ3hovB6nYKnY+U1ogF6My8SXuvHXQKsb1
	 Sr7AASPDkifQ+rOGBQaeJOJFqePdlZOvtiL/Hr4u/lvumAgzFZ2BfT7lA2GpcCHQr8
	 neaweinfuxgVNjPV36pwtbWhOjJtqEEyo3cfjZ8b9/QnhqPBaHClxb+hoXCqGcNDMz
	 BC9tL16Ow17Ug==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jqT6K5CyNzhRJ;
	Wed, 16 Dec 2026 17:26:33 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v16 01/58] rtmutex: Pass a deadline donor change down the chain
Date: Wed, 16 Dec 2026 17:25:55 -0500
Message-ID: <20261216222630.904622-1-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-268803@kernel.org>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com> <fa8684fcfdd77cf35bdf3feb86ac5687a76535e3.1797258820.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-268803@kernel.org>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> Can walking the chain unconditionally for any dl_prio() task
> repeatedly postpone a runnable lock owner's deadline and refill its
> CBS runtime?

The reply to this question on v15 still holds. The walk refills O from
its donor: a deadline of now plus the dl_deadline of the donor, and its
full runtime. On tip, a no-op sched_setscheduler() already does this to
the boosted task M itself, through __setscheduler_dl_pi(). The caller
needs the right to change the scheduling of M.

The next version replaces this patch with "rtmutex: Do not stop the
chain walk early at a deadline task". That patch keeps this test in
rt_mutex_adjust_pi(). It does not pass the change of donor down from
__sched_setscheduler(). Its message gives the reason: proxy execution
should replace the donor. The code added to the chain walk would then be
removed again. With equal deadlines, the walk stays bounded by the
chain, as any walk.

Thanks,

Mathieu
