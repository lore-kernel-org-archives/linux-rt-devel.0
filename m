Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.74
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796666811;
	b=3vrxe/hjvcy3mXi5JOPpmMR1OUovjRJWlsXGgeDdy1EtPdA/LWqpDf4CtHm+zzN6iPbG
	 KcsTjyS9A7ce3fWVsQdiQUcPRZ9U0q5l541hilhORkph67B+MBa8HM4ciuLdFZm3/nOhj
	 UlmFsyBrJve01O0Pamqswu5esI/2DBbSi3QADl6isE03vVA/M8vSi3Pxyi7abAR0Uez7C
	 aNVfluur2+J8G/G/WNuGEtgeaQw70FbEZWG+vydsgbKQnf4rzLc1e0fernorgfq2bvOD3
	 bZlotr65sLbd8uqb46leU8foTI5dIgeHqP+zB0XhjAg1b1unwtLO8qlAqb2ppbZU7PA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666811;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=asraHBwCMEenSgCkq5iklwzPyt3do934lIF+6tIMuwM=;
	b=1OHBWtI6Tj5vEQjVNM88ybVxgArpzb7Qot4BDXh0+A6gwHzyEqIqSHALm02BOQP38X9W
	 miJbVeqAXNWlJwsRSbvdPD6HkNd7fVyaTa8p8HQuliYAOzQ4DyGOl6v3kLVxporhamjQw
	 WBluoUyIocZ20V32UAOv6WgLl4GratWVkue09Po2hYp2uAHZrl5s3O1B+Rvb7yFSXxZTS
	 BuSpbtyD+BflSLWmoWos8iYAV22trJW3bur81WAzt+mgyBGW3IKewYr12um7B4j0JKeJp
	 Xds9KbbDY4dpPBOoYvJuys4Pz3S6VsYUzpYn7IXYuYE1FTGPkUhV//uQk4zvtPqNqRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BjGRtDvs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.74
Received: from mail-oa2-f10.google.com (mail-oa2-f10.google.com [74.125.231.74])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 678E7606A695
	for <linux-rt-devel@lists.linux.dev>; Mon,  7 Dec 2026 18:06:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 678E7606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BjGRtDvs
Received: by mail-oa2-f10.google.com with SMTP id 586e51a60fabf-4e9e541212eso238110fac.0
        for <linux-rt-devel@lists.linux.dev>; Mon, 07 Dec 2026 10:06:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796666810; cv=none;
        d=google.com; s=arc-20260327;
        b=V95m7e7WXSl4pQoVwbzxk+e0wX/Ti3+GWFXqI2xw3m8LEwZxiq8gJR9esZPhyKfh3s
         GnjHbqL81Mrm16PooyqTylWA2QaO8r4NrwsTrZ3TylGqOYpODkYpDByK0yeW4sZGOuzu
         Ve/xM53gRoh6/r70S75uWf4XwfMWt89EwK92szgHFF+jeyiresJWXC1Rh8OvpBwZ5f6Q
         JI16lrA8qhKnZbXdBobbQ4wB7WoyLWket51+r34T8CdwgbxhME1gs205NkUaul1LSXh9
         wKlsHxB5HgAiLKFuuKkZivFEWM8Tz2RWkL6/GNN1NJM+g5+1xH/ooJhafMPK/CXMeO52
         u2xA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=asraHBwCMEenSgCkq5iklwzPyt3do934lIF+6tIMuwM=;
        fh=MkFQJEcmFuiNqJRSQjTzIpj6OgStARtCROhBIPG3HEU=;
        b=M9WHkiDPNbZKsTIJbJRyOwvpAFAAxvjoUmLMdH5RFL7wqviVI4riGlR7Uze4oEbamb
         zxX6jr9YGcH8f7ibWRdLOdbZeESIchIEG5YpDr06kFtL9pbDwAKwU6P2AOntXSB26Gj0
         I2G+qhJWyrFr4urwDMZTVcqUWyKkA8Fp5+p9z7xvSCclGGrgXstdvQZaB6TjWuQpmWp6
         kFlIF+mh+k0eSgQWnA1smMV/Iv3WLHQX4Zili0H2XbpElq9M+JPjv4UlcDZBq5cABpea
         SZyxXkkBmWRuUixJX25X2pN2Sz+wftmBmpMkB9ltnMNhI+5UkHlHHoM0z8/TnOoYre3a
         Qv0Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796666810; x=1797271610; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=asraHBwCMEenSgCkq5iklwzPyt3do934lIF+6tIMuwM=;
        b=BjGRtDvso85J6PbRucgBrDcG/6ufdYoKoqFNMrZTbWIybXqoBpDWwfXTyUCQr02pda
         19AzopZY8q/AZH5WIY+A58oyYfGxtJeof91Sv+C9EFqaBsBeHhA+Xk+MtzDqDd0EFWdW
         l/FxOtpMXZGb1YvZ+H69umGBY5Q50azoCvXb3ECi1JXzRm3b51n8Es4qtsi/GQdPF45M
         mvJkm81s4tLuw+eJ6WrdpOMT6Pg+X1af08mH7gi3aOnAoTSSwQwYx+T/T7SUUFTghgiq
         16c3IrZM7X8uOtHMuUr9M8dVr/E/tkUIPQ6MAgYlqZJrGbwkHaL/hML87iMzjCL+3zjn
         qfhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796666810; x=1797271610;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=asraHBwCMEenSgCkq5iklwzPyt3do934lIF+6tIMuwM=;
        b=bgGWknFyBqj6fdAEjp0wPCmEy1s5Gl5BgJ7lqlYhpfGoBMjeKLb+YqcaO+3B7UK2r8
         NUyi371/uw2qVUugl9EJWxJeyi0zSIvIZ6jY7Ew4j1FZ/zQdrKyxUG+mF8iC8XmnJLO6
         GfvfB7pFaMHFkyES5ulLyzRrY8H53GBDo9nOdsPR+nzYWxr0SY2SqGC+RBX1nQ5gh4Nx
         Het4gsG8Kp2TvfaTXE4cCRyONco5YQXbn8XPKMtoED7yAAjk67U///LVusqcOTKKrwWV
         Mz7LHH4jJ0yqZBxsZO4Qbq3gntDMH2/kpadkwSWewmn9iWlmWAKPy/NjBh+XrBYGQLR1
         IiTA==
X-Forwarded-Encrypted: i=1; AL+hErEtJ1t8uzSB50rM1uLVRLKhduv94lNdW72MYOjRPwdRUBtpLW80niMTVANjgjov7p08cM6pWjKM3Bn/hj80Kw==@lists.linux.dev
X-Gm-Message-State: APuU4Z9sMicKc/Zx/QrptAoHJ0mX3nIeLVmtgRziB+q4S5PBmZlTK8Ti
	ao2/7iFZVviAae6diGf+bGP07W1NKsZcHU0IMrtWaRT7BHc0MrHx+usXhqJzTQ1XowJc51C+Cu6
	wt0gWWJBcyFZa1U3aJAD8kf7HqTPjdMA=
X-Gm-Gg: AZFdTZfjCMAcENeuPw36C3Lh3Zqcq0LoJij1QgKjkKDC8ULNqU6AzKo6dzuSLLuqYpD
	sHOGi1vDqW6G66WdinM8R6GWdq0Ban/GSr66h8WovIclVwD0U1b5mxUBM/jpmhaLxpn9Fb7gFJg
	huFBA2fwNCDOX5bZdGBMI7J7WaNSDOvQYTWhOxR/oGwNoee34MzJY5q7L6J8GYiqXr2pfZmEIKL
	OF0QyhRn8kiL/U5WVUKkH40mzhglcivephTQvyPYZcqGG63U4Ja3Hh0PsiYw9rKnQtGlCI2O3+A
	n5HdgtdJbWxX2MOzu+jVSMGji0hdrrIDNoCcnCp3kvk2qJIrIQPMWm2jQjp9Ca/m1WRf6Wbmuwt
	+veIqoxm8s9ngtDbDRJPVs91in/gyYw7UNTAy
X-Received: by 2002:a05:6808:2396:b0:4b9:e88f:89dd with SMTP id
 5614622812f47-57f207d6c9bmr9665499b6e.43.1796666810170; Mon, 07 Dec 2026
 10:06:50 -0800 (PST)
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261205232247.38270-1-xinsheng.zhu.ny@gmail.com>
 <2026120724-appliance-resident-91e6@gregkh> <20261207135109.fd2E52qu@linutronix.de>
In-Reply-To: <20261207135109.fd2E52qu@linutronix.de>
From: Xinsheng Zhu <xinsheng.zhu.ny@gmail.com>
Date: Mon, 7 Dec 2026 13:06:39 -0500
X-Gm-Features: Aa3M54pXUuMvbw9QbyvmPEeyi8FUdozKnOeteY0y4ntHjP5VTRaokxsRInbAQGA
Message-ID: <CAFGKm+wSt--xmGSVKTOq1WrRCmMLXXF9VASc8yxxS9gAn1X37A@mail.gmail.com>
Subject: Re: [PATCH usb-next v4] usb: gadget: pxa27x_udc: fix request
 completion locking on PREEMPT_RT
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Greg KH <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, nkapron@google.com, daniel@zonque.org, 
	haojian.zhuang@gmail.com, robert.jarzmik@free.fr, clrkwllms@kernel.org, 
	rostedt@goodmis.org, linux-arm-kernel@lists.infradead.org, 
	linux-rt-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Greg and Sebastian,

Thanks for the review.

1. I found this locking issue on specifically PREEMPT_RT while
manually inspecting drivers for locking patterns similar to those
mainlined fixed by commits 8d63c83d8eb9 ("USB: gadget: dummy-hcd: Fix
locking bug in RT-enabled kernels") and 09bf21bf5249 ("usbip: Fix
locking bug in RT-enabled kernels"). The existing local_irq_save() and
local_irq_restore() around the completion callback in pxa27x_udc
caught my attention because of the similar context.

2. Regarding __must_hold(), I can add it to req_done(). Since
ep_end_in_req() and ep_end_out_req() now have the same locking
requirement, I think both should be annotated as well. Does that sound
reasonable?

3. The original req_done() already drops and reacquires ep->lock
around the giveback. As Sebastian pointed out, this is necessary
because the completion callback may queue another request on the same
endpoint.

4. The change is to use spin_unlock()/spin_lock() without explicitly
manipulating the IRQ state. This keeps interrupts disabled during the
callback on non-RT kernels, while avoiding explicit IRQ disabling on
PREEMPT_RT, where spinlock_t is implemented as a sleeping lock. This
follows the same approach as the two commits mentioned above.

5. Regarding the patch
https://lore.kernel.org/r/20261204185128.1688263-1-praneethb2002@gmail.com,
it would conflict with my current version patch, since
ep0_end_in_req() and ep0_end_out_req() now acquire ep->lock
internally. I prefer to preserve the existing locking scope for EP0
operations. However, if you prefer its approach, I can adapt my patch
accordingly and adjust the locking of the EP0 completion helpers.

What do you think?

Thanks,
Xinsheng


On Mon, Dec 7, 2026 at 8:51=E2=80=AFAM Sebastian Andrzej Siewior
<bigeasy@linutronix.de> wrote:
>
> On 2026-12-07 21:22:04 [+0900], Greg KH wrote:
> > > Fixes: 5e23e90f3388 ("USB: pxa27x_udc: Fix deadlocks on request queue=
ing")
> > > Signed-off-by: Xinsheng Zhu <xinsheng.zhu.ny@gmail.com>
> >
> > What about this patch:
> >       https://lore.kernel.org/r/20261204185128.1688263-1-praneethb2002@=
gmail.com
> >
> > ?
>
> So it seems that the error case pxa_ep_queue() removes the request
> without any locking. I would suggest to add this _here_ since we get rid
> of that local_irq_save().
>
> Sebastian
