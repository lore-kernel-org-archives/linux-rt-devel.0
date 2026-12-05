Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796458864;
	b=iwXsiJsmFaX2bTJAWReD8bPN2ifX78bm6D0ycbsEDaNiGGXBL90SJCeg6BcGMND/mOBo
	 kYhcXLViKdQ9gamq2iyKUAb1ywYauElXHCfpw/or9d4bq+fECaHrUtyOSLHIUsz0dMFCD
	 ZB1J28g5PKRjoAqcWDShJQmt1T88fGDhpyMAQosXvAQs7DoPwlPvL5ylgEil2CnTOyJpZ
	 iNV9xPlZXCGdGPWGwvp9u/yKc7xUjGzKJYWM+yZb/TBix7NAqU72MAVDXGrRfS96wXuDA
	 PZ2B0E1DZJtrzffGX5QER256DPDClodGSBCWtlIH0UcoGVSN4MhicSjWHLpdJ55Hq0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796458864;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=tB43qPt2PNLCWZ8nQ/AEC74e3hw7X3opo5mK/OcGvr8=;
	b=WkQtBVNBr6sK0Wv51aky0HjRTevW7fLUJXs2npRjSuLm4LhuI49GPniDzk1hIiSzfYvu
	 txjSRaC6TDgoSkuuGkHhrIv8rRKLxh9BqVfv3OYfPAH6uzURYBONKnfHmlE4LGIn2C2cx
	 YiG3oZIuhSCTPb609YpiuM7xIenj1tXn0nNA2+3oRrrjCZW9zGUy35ek3YFmmVdnb7Meq
	 otq0BWR2CBILVtX1ZYlWJ3rZ5ki/BirRVGfSqWuBRiZj1BMnvJoSeBaR46FAlJDRxZyC5
	 jpsEB9ebu+52om5k/hEM14Osprn4YsuFAOoyenkeGuVwBz+BBGn/2lozhtbdCjNgAAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0s9rgBT4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82ED3606A680
	for <linux-rt-devel@lists.linux.dev>; Sat,  5 Dec 2026 08:21:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82ED3606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0s9rgBT4
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8a05b210703so900795b3a.0
        for <linux-rt-devel@lists.linux.dev>; Sat, 05 Dec 2026 00:21:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796458864; cv=none;
        d=google.com; s=arc-20260327;
        b=m0G9lG0OWoN8hr72cj5bReFB7pqkhFwaVoClRD0e1OLWd/icocfL7YKbtJZA76Q04h
         e4lkzApo272z5a4xHVp3r4pzph6iHBXEa5LxAyALfCVV6PrYZWQH5ewfJ2nzn/AM6oxo
         pemNUU8UobLxwvMby7K+6XQPVs8/WSdeYiK493uvBwQeZdY4a/DFejzYwc+jrGmSRoBd
         iTZhDSVxOqaiF0DWvjFLhfFccgknfgZO2Y33Z0Yk5zaLEscatXSawFrSOXiShS64u4S2
         lJdM/J5sU3LyS5PDk6j/D/kX+hyAxtRo/i0GTWyNDxQZUX3ytGznLoZBr9tp9XEtceTJ
         CT6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=tB43qPt2PNLCWZ8nQ/AEC74e3hw7X3opo5mK/OcGvr8=;
        fh=Q5/GkXfj5gM9rRE+jAb60XXaPvOJbOrEhTKizU5y+n8=;
        b=qN7d1Qf3ubKee5+rNO98jj6gVhfonHeGiOrTVV7nPonEAW+pmBHbQGE21MPHKfig+r
         6J4ONhrkEQJsFtylPeI76VZbr6Ad/tVrnGDp5HJ4Yv1Jtl8J/cJZ6Yx+XcZLdSJAyv1i
         KrNepzKc7p8SWicinvj3dUTxoGVoNbd4DQlXEAAeV795Y+Fy+KjnLTap+OoCOJ0YUZK9
         BxrStMR1idIJzT2Wd8mreN0HU9NLLGRyMwlR3NUfYVVPmbNQAHR4m6M3OBIsK72+cytT
         D+5SJQxQvdNuoFmcURMYz6hj9tSBcuM64Bv8xmsXgPvQymU6m8+//m3muWH3+C43aDyR
         Sibw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796458864; x=1797063664; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tB43qPt2PNLCWZ8nQ/AEC74e3hw7X3opo5mK/OcGvr8=;
        b=0s9rgBT4n6aRYHZE6RWdRsaVw1vTcVp5OWU0CUt2doLw99++PHJ8NXp5GDvYAH7aVz
         w5DgqVnynKkxcdwGB2Pnhe8Rq9o4prZ41gGTq1M02zIWKNUSBbwZSQJwN9w95r+HI7tm
         GGeQJo5tL8xmMGxoGXME/Ecc5ntMdVyTuvucOjXDq5SmoGoRLacgC368eZ5qUiRnrlc4
         Q5WPKWWuMJLRcf6HIFrlfm5mZRYSbRQSXD0Xdm8Y+jRiSarn9PslAuQkmDPc2MyBosAL
         Z5pRYASmZ/S5xQLVff5PH/XenurMDiY9kmEVv62PB7Sv7alfrHONARvIQlISujwVKqbo
         3W6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796458864; x=1797063664;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tB43qPt2PNLCWZ8nQ/AEC74e3hw7X3opo5mK/OcGvr8=;
        b=Yhj3x3L1WIocRrBuC87sb2lDkX1RW+efn3dTOW631Ac/WufdxqNO4auK95eoZvOgIQ
         WBpnw3zF4plTTCjCoTUDkikkih6AOg0G9ZN9NHPs+MCjsILJ1TKXwFGgyXWbFdsAxUfT
         0ZpBz6Z48nFMzKNId8VAdwyKa1tsIqbtKhv4fgOjGGWqmJXMDXoSZmhuh07gi2MvWrFM
         CGavMjg8dpFslUVZLpdYjmwdX9mSu3WT8ecS/ChECh+Ax+8BWdnqeX1pS/8P/AJplVxy
         eib4Qn4e5kra3ynTIFuNPJENgxpcBNTi71EzsoUp4w9+upps7zQTMfdVfxMZdIPrsFSJ
         Ib+g==
X-Forwarded-Encrypted: i=1; AL+hErGzu7+meVEVW/fGpEndmZ7+bT5CG32aRw4nxq6zIghUUa47xPiZusAHLCX7ox2ezcONakVIdLIQhYnLZwvgOg==@lists.linux.dev
X-Gm-Message-State: AB4q+uEzKjOWvdkZPvL9Z8pD50J1+E2/rsUEfWjtp1R/ryAV0qfFJH3f
	dFu7qFmO1h1lcNPx+tmFhvw4EbapVVT0dO2vwif77QViqlHHJMAUPYEzT6foHDwKQr/LIM2254T
	l3RdU3dnXCjzxrObSMkTtFRbzwAKbLCw=
X-Gm-Gg: AZFdTZfU3MbL1LX+jPvfikeQba/GrWEWRyAImVo1us/0dzVYKBnHgIRQCO4EzsR1ef1
	2nvfLq0OryNhXCxnVGLlivW8Am3OEQuSMf7ingN6QY/JBGYgknJqulsTg5V0h8jxsS6JvX/+Myk
	SuBC9fx62jetsgtWFqNI7VZ/xshM7ElIKZ/1AQ7PNGj5/04iVgt33aeIyqUXnDNhSMb61PsVnni
	pPAxHzUi7iHx7V9zFycVse/SFn2pWMtPZq/rajYy9iuI6/FwWhhP9/9thrz71yB6d3BzZdnvzqC
	YloBOsv0WtCED+lRXFXhaxYkuFZdVKj14sPlSBHqo/M/2oGm7vsDroqSojSvOLksQgWrkiqM2sr
	Yh0oqGuEG4ZMO+MZoBgkTPt8bFZBTMxkg+KcO0Z04vh0f2/8NlBV4fnXjMtCPgstJUQ0=
X-Received: by 2002:a17:90b:524a:b0:3b5:35eb:5e89 with SMTP id
 98e67ed59e1d1-3b5e06481cbmr4192766a91.37.1796458863758; Sat, 05 Dec 2026
 00:21:03 -0800 (PST)
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261204-veth-napi-rt-v1-1-02b900f75067@gmail.com> <179645816504.3146.9790849691773053454@kernel.org>
In-Reply-To: <179645816504.3146.9790849691773053454@kernel.org>
From: Florent Carli <fcarli@gmail.com>
Date: Sat, 5 Dec 2026 09:20:51 +0100
X-Gm-Features: Aa3M54q9dRYHJ7WEzJcQD7BDfoeESQ3xL5FB94kV4XLZpXznskU3pSlKKsv4VvI
Message-ID: <CAJuRqcDmAWpp9Xjy3RXh6oZJX5LqwOGwfwoJ5XO_o-TPt+U0ZA@mail.gmail.com>
Subject: Re: [PATCH net] veth: disable preemption between the NAPI mark and
 its wake-up
To: netdev-bot+sashiko@kernel.org
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, bigeasy@linutronix.de, 
	clrkwllms@kernel.org, rostedt@goodmis.org, ast@kernel.org, 
	daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com, 
	sdf@fomichev.me, netdev@vger.kernel.org, linux-rt-devel@lists.linux.dev, 
	bpf@vger.kernel.org, toshiaki.makita1@gmail.com, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> - [High] With non-threaded NAPI on PREEMPT_RT, the veth fix does not
>   remove the priority inversion the commit message describes.

Right. Without threaded NAPI, __napi_schedule() only queues the NAPI on
the producer's CPU, and the poll runs when that producer reaches
local_bh_enable(). A preemption anywhere in that BH section holds the
packets of the other producers, before or after __napi_schedule(). The
patch only helps with threaded NAPI, where __napi_schedule() wakes the
NAPI thread. Sebastian made the same point.

> The veth_poll() hunk seems to have the same problem.

Agreed. Without threaded NAPI, the re-scheduled NAPI is served by the
task that runs the poll; with threaded NAPI, the thread re-schedules
itself. I will drop that hunk.

> Could the comment on veth_napi_schedule() and
> the commit message be limited to that case? Or does the non-threaded
> case need a different approach, such as covering the whole BH-disabled
> section, or requiring threaded NAPI on PREEMPT_RT?

v2 will limit the comment and the commit message to threaded NAPI.
Covering the whole H-disabled section would make the transmit path and
the poll non-preemptible, which PREEMPT_RT is designed to avoid. On
PREEMPT_RT, any NAPI that is not threaded runs in the softirq of the
task that scheduled it, at that task's priority; threaded NAPI is the
way out, as the backlog already does on PREEMPT_RT. Requiring it for
veth would change behaviour and belongs in net-next, outside this fix.

Sebastian, unless you see a reason to hold it, I will send v2 with
these changes on Monday.

pw-bot: cr
