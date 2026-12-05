Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796505388;
	b=fq9ko271Oo/Fm9fbqtPXVg8kI6e4py2v3tNIUKmLqMCd2oLQ1OX39X3Xact+/0cFvBR4
	 4S5MRMTxAJWI4Fbll/5KxAsrrlWPeN4kTOtHlg9g0fIuUwLtyQ+WmBpkbJgRcTIQfTebk
	 AhhfyDSNGX/MYSQtOyeTDk+iLm93opUzFfl8yTXWsWNEQfvgOSHvSE3spG8zucitlqALG
	 cDUydZRy8NprrI6PXEViLZ5D5Rl9/lUu4BlZJIKMF/tuoJqWUId3M1eoQ3gbGljCAe1Pc
	 b/FdaBE7hLaYYJvz/ZhEp1qxeWE4fRurJvj2p6J3j68Aza0YQSbS3T0fBvP1QZg4hAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796505388;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0TyxOAIwMBG2kIQc6uzEWXRVCZnxSk3+5GdYGbNAF5Q=;
	b=YfK7lMhY2v+0An4N0yy3knF8eSk/Ha6X9wrPz4fThWEsCd97xU5bNY0ZCeVJSrqIhh/w
	 7saWoL3pJ8LfuKbfs91AoYVtNtOL4nReb5AfZciB1of7i/zaJ9BGFBCzuUkLUaquHiyix
	 4V6kN1jyRD/MKWlahmkRLLdQ6Ld2qADkXVlz8Q+Y9YN+oWNypQD3uYaMf/2LPMbI7wRVw
	 dTgw9QqBApOr4797NxrB2ZCnTt04128O6u9LtxtXGBBL3vIDvmX3pSlKT8vzADmZQJitQ
	 IE5KnuAQdEKZkiZunUgZFoiq48Q1dZhuBmNkQmB4wv0bX9jnmymYB9vn4qywEc3befQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="R/dIVHqM";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E4DD606A322
	for <linux-rt-devel@lists.linux.dev>; Sat,  5 Dec 2026 21:16:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R/dIVHqM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B3B71F00A15
	for <linux-rt-devel@lists.linux.dev>; Sat,  5 Dec 2026 21:16:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796505388;
	bh=0TyxOAIwMBG2kIQc6uzEWXRVCZnxSk3+5GdYGbNAF5Q=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=R/dIVHqM8XiKmOa5QX+KU4Vezf5UrtuUqkuX7tuwjlz5GqRySihpRZJS3ACEOcgSh
	 A+eq7GlxYSI1st9CRNDOjfWb7p34OeeR2Q2BSm+SUKzemnWCc4lyTqPjdBC0scSa4D
	 CnWcuQe8wIDE3IP8CT8UcfqtkPnRUm6NJo+VRhdxh2jHuzUaMM9TujwMVIQ6DA+Qlp
	 v8BHypUvUcQ8je/MyVEp4DXpJXWVbjcOC4Eztg0AbBrtz2H63eQrJbWnphhQdXUoCv
	 l+qr9ehC/2UM8E1WmhatYgMgbn7R612Grac4dI8J20Jxl5Fi3woVl1OMFB2Y5XuLBp
	 vW6JmxelKYiTw==
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3b01cbdd3c5so1957141fa.2
        for <linux-rt-devel@lists.linux.dev>; Sat, 05 Dec 2026 13:16:28 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFZa7LRgsjSAMFpFUmvbU3NhQMYrQHbUv4+Rox8Kh0jJv8L6wz1hncleKXv2IVj4dwqlQkKzYg3YZ7+FNpYOg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHMgzSO3uwjRH/rXB9FarfgTminaRMrXkNdU479uXLK0RyqgHUI
	aL9y3VEa0aOJga87z+sujtzvb4cFe7vgWnRhOuTPF3JxpBX7xpD9jr40eezO8vb0ZQrA+R2yxzR
	eTGlei/42tHHi/lKOjlxbIUImAVJ/Ar0=
X-Received: by 2002:a05:6512:ad5:b0:5c3:80e3:b31b with SMTP id
 2adb3069b0e04-5c386220a82mr1268199e87.65.1796505387012; Sat, 05 Dec 2026
 13:16:27 -0800 (PST)
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261205031111.12306-1-rosenp@gmail.com> <20261205031111.12306-6-rosenp@gmail.com>
In-Reply-To: <20261205031111.12306-6-rosenp@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Sat, 5 Dec 2026 22:16:14 +0100
X-Gmail-Original-Message-ID: <CAD++jLkrPS732fnxGSgLGx7BkAYKwPWHEaqs+1YQWx60m8Sb1w@mail.gmail.com>
X-Gm-Features: Aa3M54pVhbGquE5j7g4MdZ6ZhQLFn9Yul1-w3s1H9ybXZdD9V9MoyGfdgZL4bSk
Message-ID: <CAD++jLkrPS732fnxGSgLGx7BkAYKwPWHEaqs+1YQWx60m8Sb1w@mail.gmail.com>
Subject: Re: [PATCH v2 5/5] gpio: mvebu: report the PWM line's own enable bit
To: Rosen Penev <rosenp@gmail.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Gregory CLEMENT <gregory.clement@bootlin.com>, Rob Herring <robh@kernel.org>, 
	Thierry Reding <thierry.reding@gmail.com>, Ralph Sennhauser <ralph.sennhauser@gmail.com>, 
	Andrew Lunn <andrew@lunn.ch>, Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	linux-gpio@vger.kernel.org, linux-rt-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 4:11=E2=80=AFAM Rosen Penev <rosenp@gmail.com> wrote=
:

> mvebu_pwm_get_state() reads GPIO_BLINK_EN and reports the PWM as
> enabled if any bit in it is set.  The register has one bit per line,
> so any blink bit on another line of the bank, for example one left set
> by the boot loader, makes a disabled PWM read back as enabled.  The PWM
> core uses get_state() to read the initial state of the PWM, so a
> consumer then starts from the wrong state.
>
> Check only the bit for this PWM's line.
>
> Fixes: 757642f9a584 ("gpio: mvebu: Add limited PWM support")
> Signed-off-by: Rosen Penev <rosenp@gmail.com>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
