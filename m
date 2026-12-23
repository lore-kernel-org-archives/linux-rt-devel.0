Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798037471;
	b=43bRkA7aRI6c1fpDCTIej4qJ4mr7BPB4HAA9TE+R13xfeU1LEikxE1G/Ksl0xH6uoAeD
	 f5XFJ8Tfv6j231TpQTxLbjOVZmz93Tx6Qfsxhsio67xXEbh8EGokwiIMsT1PBoAs+MHoH
	 vq9NNuLttYOY4AytEuB7+Alft2fTKr6JQML/rhb52rHuzv4IapMITpDuFuz3ez8lWO9P/
	 J2wV8ZkdJ+o87un8b/SPMjAMesvlSJJIE8ZrU4YRA+SxKCVUmuyiiC69aC7sot8k773z3
	 IySKFdKRpE1cOLivVgAngSMo9+4RSPUZqHNDQlV1eVxTe/DaTJxExBOinM/3SgyxASg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798037471;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mNS8vM7qFviYY1cr4sV61IWmfm9vWv1gbx8b0bsDV2k=;
	b=oxxouVrfI5bJCT0Jp6ULGCAWIIU36VexDRRBMxsSJp/Gay0jmVEVwLLBhmdNhqEJhmZA
	 8BTORtdd71dws5PW4B/y8xL/ofvOpgqd0ayzuusgjHC7ixZBm/Wy34ggM5WYeLWleUyZi
	 GEHLyLUurHgr3Ai1jyizp/e55Ddo1kJepPlEsvIZXgxfLjE/3JYn5X+bYCHhkgMh+kO36
	 P+3bEtsrSN7MWqOHrlAACwEC5T3FbCtTYDXMIXHjrzZoMVK8M9C1xu01n3PAX9kaIm247
	 PX2L0qG98BJ8indED8J+C4luncFGjc3nCYWA1NUzmXiy9CoplgYJX+NmivSwNxmCFhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AIL20n4M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59CF2606A31A
	for <linux-rt-devel@lists.linux.dev>; Wed, 23 Dec 2026 14:51:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AIL20n4M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 026E11F000E8
	for <linux-rt-devel@lists.linux.dev>; Wed, 23 Dec 2026 14:51:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798037471;
	bh=mNS8vM7qFviYY1cr4sV61IWmfm9vWv1gbx8b0bsDV2k=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=AIL20n4M0hbk0darGSnmA/etZv1y7aUCsnriKpOWxvjYnJal/KZaVrIZCYIlkIfv2
	 TIxl/mZzgzecIa41uJY07VmDvf472gDe05rgaK3amkKCPq71uypxanRw+tGWwmi9/s
	 OlF24sKhh2cGrJgn5+sKzC+/MWTSCshGttwgekx36oxciblgEZenZQkOgMupNRXhWT
	 mjiSEYKTFTl+x184zoceqyYb0LVmDspDSgtxW79+uw4Rke8aci/PM3yGFCI2ZNsYSU
	 ksp7F/p68eylhWrjnVBiwIp0AEFnKlRhwO8xPETdirEZXokxEeOypCC5T8UxLIwTnB
	 IWExoQI0iVjjQ==
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c5aefeaf05so1115578e87.3
        for <linux-rt-devel@lists.linux.dev>; Wed, 23 Dec 2026 06:51:10 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGdGNHLlqAW4pXYvTGY8ddtLsMwH6qpu6xwG/yaEOfHoAgz4/pV1WpBgvJMp2fOmar1s4lBurnJaBPNgOM9vg==@lists.linux.dev
X-Gm-Message-State: AB4q+uFG/P+CaCNKeJ/3spd9+aPqBeIMedX5h3HgZW3lvGqn9qShOc28
	A6/WLLX7S1L4Wj2Gw3B6FgUIybFgcvn8rGdZhM7vSDX6oXJ6QO5wMHMBInMeuhlO8doSZkx1vbN
	R/pBk83ZyYlMzWF83Gfv5fYyNd+3kF/0=
X-Received: by 2002:a05:6512:3193:b0:5c5:4c60:d528 with SMTP id
 2adb3069b0e04-5c5a3cf824bmr1528125e87.22.1798037469776; Wed, 23 Dec 2026
 06:51:09 -0800 (PST)
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261218-rt-gpio-nomadik-v1-0-20f2845369c3@bootlin.com> <20261218-rt-gpio-nomadik-v1-1-20f2845369c3@bootlin.com>
In-Reply-To: <20261218-rt-gpio-nomadik-v1-1-20f2845369c3@bootlin.com>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 23 Dec 2026 15:50:57 +0100
X-Gmail-Original-Message-ID: <CAD++jL=P4k_KaHu8bfcZaF1k62DUoot-g-xVpYP7+yjxSh64jQ@mail.gmail.com>
X-Gm-Features: Aa3M54rhZX3Pe_aL_8Gz5o_uEZ3VVMofSqhoQTUFnRnl6GnwZbvyjb-NOnewqxw
Message-ID: <CAD++jL=P4k_KaHu8bfcZaF1k62DUoot-g-xVpYP7+yjxSh64jQ@mail.gmail.com>
Subject: Re: [PATCH 1/2] gpio: nomadik: make nmk_chip->lock a raw spinlock
To: =?UTF-8?B?VGjDqW8gTGVicnVu?= <theo.lebrun@bootlin.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev, 
	Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
	Gregory CLEMENT <gregory.clement@bootlin.com>, =?UTF-8?Q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>, 
	Tawfik Bayouk <tawfik.bayouk@mobileye.com>, 
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Th=C3=A9o,

On Fri, Dec 18, 2026 at 6:51=E2=80=AFPM Th=C3=A9o Lebrun <theo.lebrun@bootl=
in.com> wrote:

> irq_chip callbacks cannot sleep, so they cannot grab nmk_chip->lock
> which is a sleeping spinlock with PREEMPT_RT=3Dy.
>
> The (naive) fix is therefore to turn it into a raw spinlock.
>
> nmk_chip->lock is protecting tiny critical sections accessing hardware
> registers. It is all quick and straight-forward code.
>
> Signed-off-by: Th=C3=A9o Lebrun <theo.lebrun@bootlin.com>

Surely we should support PREEMPT_RT!

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
