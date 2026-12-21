Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875047;
	b=izESWWMuRpZzxeGCY+8xEre44rnA0KTs3FiWCiktr2rUwGtCfBlWdKSG6WhXO4H6tmx2
	 k+pwaTw87SrgYoNcPc5hxvXtZQnkYIEhWXoZKCzgAGVubttKrw4jA+6AUh6wg2OnG+m8m
	 OC5jH8robkJ6wAxpM++N8StBfpzXUjQOFDZ7k+I+F2CL4yEWSZ72so2rf+73cCDObrNCI
	 R1lFHU7faHr8rCgVw56HDzt58sy3g3BD6QYfKJWhYoK8zWlV/YC/WMUVtMNPv81OgCBhO
	 GncWPW+Z46TgxJE1y3pikIIFXsHi+Okgp/rkVHoubZ0iVHsOWw+Gflr71A1ik8b2q5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875047;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:Cc:To:
	 From:X-Mailer:References:In-Reply-To:X-Last-TLS-Session-Version;
	bh=tGZUbENQDU6LBFRB7Y6E5ARZFlOa+EV3/OXDLMxjYME=;
	b=05s7RpTYHv6qiCsk2Mfn8FfKi4BTQTZd6dMEG2Hqh4dwYGTARMZus0gA0Qs9/FKJ/64W
	 6fGn1WyZpf8uqLMV8PzPVlVs+o+qtGRvnlGAaAF4CBWDftyaNlLY8UvO5O61tsFHF/jjI
	 2koDPFRAjUbCenZRzlRnC5i/Gg43aMys66jjBBH7XsfwHIBtE9tIROi3Ii3O2mS12pRev
	 Z8dU/O+DU1TmJGEpWcXfoHEbPYZi0OTg1832pDYhbTJSt1tvU1FW00FuwNcG6GoZtUlfy
	 9L0RnMVzip5jrPbn8g09WKqhV/g2nVjjNN3cyYIR7Y62D8I91fE8MEMta5KTYenGRZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=BssugsJp;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7317760C9806
	for <linux-rt-devel@lists.linux.dev>; Mon, 21 Dec 2026 17:44:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7317760C9806
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=BssugsJp
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id F100D4E41A76;
	Mon, 21 Dec 2026 17:44:04 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id BA25260360;
	Mon, 21 Dec 2026 17:44:04 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C0866103C1963;
	Mon, 21 Dec 2026 18:44:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797875044; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=tGZUbENQDU6LBFRB7Y6E5ARZFlOa+EV3/OXDLMxjYME=;
	b=BssugsJpItuLPstOdfTLfeZSsybrxHvdWdO8uoeDoInXpDHHnHNSIMxpvfj27GqSoaxgnQ
	65WcL87V04Qw6huZnpAru7bPSIhWVh0oTiIeLDCO8n5cKd4uLjNvotQ/2bS6cfccMiS/Oa
	FWhkyQljvDAjU5+1WY4ROpY/Hhd73q9PdSMFXy6GEGQ7O3OcuMZ8TfNvnfo83YXY//G+eN
	8N9XRFz/cVTmnEMQMmSb8uBPXYjpOm22hPyGCkMAAi4lVnxTXWdTl4J3YemJsHF/yIaYPZ
	iKcnIAuYjrT2NlUb6zbY7IFjow7jqlwYecIyNN6Fqp5WKCXByDTTIo3DSVLnvw==
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 21 Dec 2026 18:44:01 +0100
Message-Id: <DNQLIFW31Q2I.3NE50Q6T6V05Q@bootlin.com>
Subject: Re: [PATCH 10/21] MIPS: traps: enable interrupts before sending
 SIGBUS on bus error
Cc: <linux-rt-devel@lists.linux.dev>, <linux-perf-users@vger.kernel.org>,
 <kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>
To: <sashiko-reviews@lists.linux.dev>
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com>
 <20261218-rt-mips-preempt-rt-v1-10-860f28dc63e9@bootlin.com>
 <sashiko-outbox-281673@kernel.org>
In-Reply-To: <sashiko-outbox-281673@kernel.org>
X-Last-TLS-Session-Version: TLSv1.3

Hello sashiko-bot,

On Mon Dec 21, 2026 at 2:16 PM CET,  wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mips: local_irq_enable() before die_if_kernel() in do_be()
>   breaks kernel oops
> --
>
> commit 51ccaf6269de3ef123672029c4e268b940148c63
> Author: Th=C3=A9o Lebrun <theo.lebrun@bootlin.com>
>
> MIPS: traps: enable interrupts before sending SIGBUS on bus error
>
> This commit calls local_irq_enable() before die_if_kernel() and
> force_sig(SIGBUS) in do_be() so that sending SIGBUS runs with interrupts
> enabled on PREEMPT_RT kernels.
>
>> diff --git a/arch/mips/kernel/traps.c b/arch/mips/kernel/traps.c
>> index 8ec1e185b35ce..ec75112d36b43 100644
>> --- a/arch/mips/kernel/traps.c
>> +++ b/arch/mips/kernel/traps.c
>> @@ -490,6 +490,7 @@ asmlinkage void do_be(struct pt_regs *regs)
>>  		       SIGBUS) =3D=3D NOTIFY_STOP)
>>  		goto out;
>> =20
>> +	local_irq_enable();
>>  	die_if_kernel("Oops", regs);
>>  	force_sig(SIGBUS);
>
> [Severity: Medium]
> Can calling local_irq_enable() before die_if_kernel() break kernel-mode
> bus error handling?
>
> Unlike floating-point traps, bus errors can occur in hardirq context or
> with an IRQ-safe lock held.  Enabling interrupts before die() runs allows
> a pending interrupt to re-enter or self-deadlock before oops_enter() and
> show_registers(), turning a diagnosable oops into a hang or stack overflo=
w.
>
> It also triggers lockdep's hardirqs-on checks before oops_enter()
> disables lockdep.  Moving local_irq_enable() after die_if_kernel() limits
> it to user-mode faults while adding only an inline !user_mode(regs) check
> to the irqs-off section.

This is correct, I reproduced the lockdep splat intertwined in the BE:

   CM_ERROR=3D20c102409140001f CMBIU_AXI_RESP_ERR <>
   CM_ADDR =3Df00000
   CM_OTHER=3D0 0x0
   Data bus error, epc =3D=3D c0000000000e0094, ra =3D=3D c0000000000e0090
   ------------[ cut here ]------------
   WARNING: kernel/locking/lockdep.c:4448 at trace_hardirqs_on+0xd0/0x138, =
CPU#1: swapper/1/0

The local_irq_enable() call will be moved just below die_if_kernel().

Thanks,

--
Th=C3=A9o Lebrun, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

