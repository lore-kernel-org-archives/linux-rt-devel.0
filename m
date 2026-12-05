Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796505368;
	b=cwByLjR/QD6fS0RmsCYqsRa069X8/jrpcD+gzaMytctW8KD3zADnKvG5yZS4tT7Jv3TE
	 qi2z9Vmafemyj5VZGV0liSOGrtzO0eYVhR1bqSpgAM7EhvA1YzixdxkKZyGFDk9h+QLhF
	 NHIeU1BLeNtYaN7OUsOMwxioOlcfMyGYeEAu+dPuik0IIqwWTQQgkJERs2+5ZHBqicpWK
	 c+DKS8aOI5gjjV76gHh4U85NZBzqJ63wnEhXV/vEfJTr8RnwY7DN8wK5RrofGeLPZV2TY
	 l+D1IjbRLrp0Mt02fGiBxxKBGIPJlFU5d/BIC9LjsVEjyxfgq5YQ5muNZko+BKa5z9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796505368;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=alLo2jWqOdEPbEoZhub78l0cA8R67bfDpyp2rUSF52s=;
	b=OZDOiJgEvhbXg8TClNXapR5x+ZiuV5CjMBLjdX4xGcNRz4UfQgD+5xaIEYBEBtvUZdhW
	 7jTRcOIFI0ax+vQch2CcgEuwlJbKDX0sxfXz0rQGUwKG5At6FxO2aveDzFjuYjz7DQ7zq
	 kwidieVHR6BnbHXhdxXzHGL1oYKPIAtdLX2dXhp0OV5ZOtHtfJwToseyF50wdv1GIhv0P
	 Z1tc92QGV4TEnYDmRxfxHyAgMcSnU6u5tlgQQcXxrPF6Qm4cGBZA5wJgMgU+Krmg6sa/d
	 HUg+dUgcFQdrCgN/zb39RDwbu9ayozgeIXsnBJWi9nf4k79Rs5hPvffIm+RzxxqNXrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MqR8DIov;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F1E7606A33F
	for <linux-rt-devel@lists.linux.dev>; Sat,  5 Dec 2026 21:16:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MqR8DIov
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C3BE1F00A24
	for <linux-rt-devel@lists.linux.dev>; Sat,  5 Dec 2026 21:16:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796505368;
	bh=alLo2jWqOdEPbEoZhub78l0cA8R67bfDpyp2rUSF52s=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=MqR8DIovaRz6ko2bDa2tdKgrjjMZVFt4E1GIhzJ1vWSN8FBvurfit2CaAfHDXkHy4
	 6BhR0y036iOAze207xN/JDzaqzZyEv3+CO5T5wuX3iktLj9iEQFucByAPLmDjTAFc2
	 0RJsaUn1YHqxJvIWtTc4T3kIun5fRIxfFbQg5P7L6mAJiAYA4cPZJaZadtJcWVSibg
	 kSrImL/b/aLICksOgPceK4K6ewO4cjxmwc409L7sPrpMhKnmeE6+thPrJ5riOcs9lq
	 QZ3U0eK7UDyU7cRR/LHAb+nTT6eb1KWzQVFSBoM/3zuYmob7/ixH32Rirc2ZSPVbEf
	 t1/58MtgilfeQ==
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c37939f91fso1418709e87.0
        for <linux-rt-devel@lists.linux.dev>; Sat, 05 Dec 2026 13:16:08 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHogYJkaox34DCkrDvhIqkCX24/2aYQA3Lc/7T4fOBled5IcJoy0GPaU6/P0tLYe3uyii3w9yk4wWJwywRd3w==@lists.linux.dev
X-Gm-Message-State: AB4q+uES7ZkcLs3vvBAXkREgcfTiELZygPnlj52cGshZUoJ60ZfK6AQ7
	xZpx8Dc47/fq6nFg1Xj6euSUGrAB9mjxTAyQorTBqUBYP8x13stJKLusql6kgTsyRZp8YS+VCV8
	Fclpc3slHacaZlNNwnzxrcFGmwqQNcKA=
X-Received: by 2002:a05:6512:4006:b0:5c0:6a:3fd5 with SMTP id
 2adb3069b0e04-5c3861de687mr1219723e87.22.1796505367118; Sat, 05 Dec 2026
 13:16:07 -0800 (PST)
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261205031111.12306-1-rosenp@gmail.com> <20261205031111.12306-5-rosenp@gmail.com>
In-Reply-To: <20261205031111.12306-5-rosenp@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Sat, 5 Dec 2026 22:15:55 +0100
X-Gmail-Original-Message-ID: <CAD++jLm3tZotoLypWubijtmfLTq3F6iD3bZ+w_eXEWDfapK9iQ@mail.gmail.com>
X-Gm-Features: Aa3M54rVv1MCqNZf2lxHEJX9SMDEZyX9jIfhvdz7V86fHKaBM9FVY0KCWBnpjcw
Message-ID: <CAD++jLm3tZotoLypWubijtmfLTq3F6iD3bZ+w_eXEWDfapK9iQ@mail.gmail.com>
Subject: Re: [PATCH v2 4/5] gpio: mvebu: don't request the PWM GPIO under a spinlock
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

> mvebu_pwm_request() calls gpiochip_request_own_desc() with mvpwm->lock
> held and interrupts disabled, and mvebu_pwm_free() does the same with
> gpiochip_free_own_desc().  Both can sleep: requesting the line goes
> through gpiochip_generic_request() and sets the direction through
> pinctrl, which takes the pinctrl mutex.
>
> The PWM core already calls .request and .free with pwm_lock held, so
> the spinlock adds nothing there.  Drop it from both callbacks.
>
> Fixes: 757642f9a584 ("gpio: mvebu: Add limited PWM support")
> Signed-off-by: Rosen Penev <rosenp@gmail.com>

Good find!
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
