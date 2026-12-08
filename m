Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796753044;
	b=k4h1jiI+whZCe3tnxjmGaF9cgR3GL+/YtR6uQTvp/2Y3An/dmBOXDUahtoamKxxrZ/eH
	 rZWFsm8wP1kxKaqKWKe76bkNdCtaqYDK30hdEeCYMNzT+ZDhdHpNU7XVhuAagYnf1QesW
	 ZCs5/bt0FOh6zwo4U4OL+tsAxVsDlTGEiKiw393jT04kWexIijXm/Jr7pWDhDpcaeLsm3
	 IY4WQasnftizBC8ywRF03TYB2Sl0hlcKkMxn2I6z7QOuhuQLBt3A+fOVDNQhka10+34De
	 S+OHWD4rTljdhzJHnUU1FdgVp0ruQ4+Ks6VQN4eLt1yXIQvIviEl2Vu3/zq4vkiDprg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753044;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=n6djPvzwEGHjaS5q7qUelPKqoeEobaqrBXJOCxE1Avg=;
	b=mcWFgI3Ad8kkuA42Bm7C6+NeT3XUjGCYInSun5X1itRsJS/N68nlSuMNMyIiAfkNRFwq
	 2pq7SRsnHv5h2d9dwvluHxX7dDnC3xVznCi3NvMc5NNeEILNie1q0msbDN4V0Ehfls7oE
	 9IZJpfCAHIx6EKoKOP2dWjqxCpSJZy65qm3gFsefkyxsZjqCQMcj5f7fowcKDHYYz1gmb
	 0j7251VdDpZ97+MLWCHjPFElcZ4ogWyKWG3P0vAiUQWtyX3AelgNuHQDKEq+99kpAQ4yC
	 mgfyL4OH1mJ/cX9NgchAhw0Spo5E9l5F8WTA/WnE57Mrl/CokDV307Pw+lIenO/A0fA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rvjpVKrl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AA47606A32D
	for <linux-rt-devel@lists.linux.dev>; Tue,  8 Dec 2026 18:04:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AA47606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rvjpVKrl
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b8b20b2538so32979a12.3
        for <linux-rt-devel@lists.linux.dev>; Tue, 08 Dec 2026 10:04:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796753043; cv=none;
        d=google.com; s=arc-20260327;
        b=OAiijP+5e+uJe2ADbb+C3Rct3CaLafQ3Zb4rTTgAUMqKtroD+pDJ7FMaLqgaRTXn3K
         cmNFguODCzR5lKhm/ByUMLlo6rvgUfbs8SKHXhIaevEyHDEsrDTJj73swGEcLq0a+EBS
         Nxt2nJQGkng7JWnvzHra4sps3SsOXpHcANSd+ceeprrfp7R8l//W4OOxeAKRDfCewx+N
         gkNx6h8F8DB5DgJVveuXYdq4fhJSwZhgHXnoie+qb8nk6n7gyu2RJdRzthAcawKHSMCj
         44LsUJGQtYM2sSAgvQIujbk1HPQrl0UUtSIEEEG97c5d+HvKd/hhOUfe5C9JEY3196g3
         lJVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=n6djPvzwEGHjaS5q7qUelPKqoeEobaqrBXJOCxE1Avg=;
        fh=Flijah2GwhdFUTkwGqmDJx9ignY4WMzpRCn3gGO8U6o=;
        b=I7na4q8oDDdghrWA/dDoEfXiCDHI4RMizk6yIOijOkZl2iBJvDRO39j0zrfEyIbiYK
         Y0rwxR9Jm3omqGaxVsAoZSdfzVLq156gCiSweEdwN0LSk1NZbKjydP7pkCHbu6c2QSfI
         T3E9fwY1EqCjlJHPDKwgkffim7+9L8GstyGnjU6wzq3IQ/4TjC/X/57PU/KklvjPL5lD
         CSfq5mgWcXiNhK3zle8qs4hsp//GSWCGq7WOWtCyUsJGv7s2Hvr2UAME/CPahNNKNejM
         4PElBfcQG47RdYVNXK+l5rVlJVWzsi2ZnrW0TsED0gZsOj3UhTwGalz65FBTCFnNWbYm
         +LOA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796753043; x=1797357843; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n6djPvzwEGHjaS5q7qUelPKqoeEobaqrBXJOCxE1Avg=;
        b=rvjpVKrlTBxMa3jy/dNzC5gGiZnF5qpWA10VWRhkgiXmOJl2Ud8sYQLZtJQT4XE8Cc
         ww7wD1MuxZScrxZNv8dEFxdHyjGsfJdmyQQxKt1IAw2cDJorvO+eibRhsnwfYq0gfHv3
         h7fzPfumMAh7/64tBmZGhtuq9i2SSR5c7IfxbQPS5dvIcvVSN+JL+5iJ3GlaR9Z530FH
         FLpoaUOynC7rTnfu6AZDoGfKURXYWEtAd+L3iCtdKV9db46/zIxv+9IpOf4zE/E/D/0E
         dVF/hTlMkh4Iun72x+32ogUTUiTzhX+DlaoabZxHfwMuLYOE7XbW/H8Zd8WuBQr+vLxB
         /F0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796753043; x=1797357843;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=n6djPvzwEGHjaS5q7qUelPKqoeEobaqrBXJOCxE1Avg=;
        b=GMX7DS/ezOoj8DQDwQ/Uz/AuUKC8YPxPLbD3LxO6Kznd346Yjnb3B/UzKtNn5K9nU/
         tIGvixuilEo0zKKhmScaDBOiK0f3xtei2F9Y/Ebos/KcTj4py6R/eoIkZCBAIh4sr7VW
         eeDgirfh4IqmoXastz/l7LGOMPw35KLAgg3cXomqxYZtWIBVpQrTlLqN+e3Vc1HwjZsz
         u+q2uej4gUy4ob1TM+/2DWbUUKXAiWUOu8ljLr3jRkDoPJRuHslP8AeZI0UWHZhgygS3
         46F9kblr+s55ttqmnkMGk+Qj8WZpXYWX+mxRR7Bbvslwqp7FJc+nEnhfZtsMEXcxtDSa
         KPwg==
X-Forwarded-Encrypted: i=1; AL+hErGYINOl2PZEkmu4MQuG88kLqSlhnptmtG2hhMmuMaUsUXN3DHx7sFPDvX+S8SgE7RUPgStcAzmaPmv0LxxHAw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFIu79gdCk0DRoqdVDnwok4rStg//sYJf+uxufuXGwnyj2SAOX6
	cj1IKXBPpwGqKZLJ1BZ5SDDt7jYOO/635ZkFiCkDJL/v/meQ+10EgjcyeJWGgmPOjQQFACbRJGn
	JQk5faemgKnsHbnQKt+YZfvfGQ0uC1Ac=
X-Gm-Gg: AZFdTZc/rzJOOZ64eUx3SyWQb7KJBrMY4/SoUchgznavGWh1C/n7XVQvPAmRx1/64Pc
	fTdM/L3yqu+lx5bMTVGnECpsTUAXM7/0+0CLYbqoxfZ3CQ68yBuLtx+NbAxWo3cEUQplCVyQXiU
	VFiBWCqnrV/WT/YIzGiSduOXJPxFjb7F63qW/vJpJMkXpGjDDHIyVbCg9t0loExDk3x6wVAaib3
	+VL3KNklpVhUuDmP7npcEh3T3RTD/wrb02TJkV9/UfXeFVV2eofHkWjESnubd4UUToFCBsoJf6A
	+c1tdhbM90rIOd2D1tN5E7MfkECdICpSmUXoV6p9GAOT2n20sQXwENCoruLSNiYUN0oYbXcBQh5
	WC934gZP1OMKhVbwmcnEvloL2+yAX/Du1MZH7IQFFYqsOjhsMHT2L5ktdEG8lWKOFMxCOfw==
X-Received: by 2002:a05:6402:3645:b0:6ba:4a8b:96ca with SMTP id
 4fb4d7f45d1cf-6bcc1356b40mr9168769a12.8.1796753042769; Tue, 08 Dec 2026
 10:04:02 -0800 (PST)
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <4103eb7e6caea1afad16e5523ded3f2a30c40ee8.1795455101.git.cyyzero16@gmail.com>
In-Reply-To: <4103eb7e6caea1afad16e5523ded3f2a30c40ee8.1795455101.git.cyyzero16@gmail.com>
From: Yiyang Chen <cyyzero16@gmail.com>
Date: Wed, 9 Dec 2026 02:03:52 +0800
X-Gm-Features: Aa3M54oJnxPxXWCftWWD9o1VBI3C3E62mnGLwYW-i0V-OqQDktE18KqIkEgID6s
Message-ID: <CAD_b051YJ-sMxNm+mCbD0j8==3ph=WHqwNzS5a3SujA528cnEA@mail.gmail.com>
Subject: Re: [PATCH v2] softirq: Limit the BH count warning to RT BH lock users
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Thomas Gleixner <tglx@kernel.org>, Xin Zhao <jackzxcui1989@163.com>, linux-rt-devel@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Yiyang Chen <cyyzero16@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Hi Sebastian,

Friendly ping on this v2 patch. Please let me know if anything else is needed :)

Thanks,
Yiyang
