Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798037518;
	b=VmpNcuWoTLyUn//OcmBfEPKVPPUkCDR3rURjfTOSDKqoHYit6izxRAThroD+SaS4rEIL
	 Mt9FM+niUT48QdVDYNhciado7L5zwn6c4mrJPhEEBShD4ph3eKHTnOv3kw6gij7ow+2Uu
	 /nTVl9tsSbl0p+GhMVqxvWry7rLHkTJnz+X8x1D9hpLO9V42C+tG/iLb///yWF7niTJef
	 GugkO44BJoBnLQGiw5RD/sn08Mck8Dncrr+2ee80U8vVMjJd7vpnNLdwwusvt9txeV0tp
	 lJmtClT5unQCthU4NNn+Sx0a6fwRa1LXFPXxBzALyIVqR3KtwkxRdWCj5UjGK46NYZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798037518;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=aTYHh6FCD2HglRLMVjzTWxsbSuAhfENuldPaXvOXv7o=;
	b=UyzZaeHsmbOqmrUM7UBT5KDQFYIAAsi9etFtyO2g9k+NANRGJohtSXtRP+AQ3dMraNiy
	 115A5eZ+1oT+ltzL4fdy2Y/5DYOvbH6OOUYPRz3ATngsNrBJmKQakGAorec5eb4O28Hkq
	 2IRIyMeV46R6DDSkvH2Ox8WEp5hhkb5psTERIIimRo49vsYa7W3nMHfLKzYjfqZtBV3PK
	 v1TI5wsFqd+1lHAmO+Wm0NNIafz7fUj8fTAJ8mqYm19EkjAg/7aowtb3k8WZH96Dq6DF+
	 gh2TpHzIqYYFV22pSWSBkKiF19l97oenePJJkmoyvMQXCV90gokhXwpZ00hQMhctyqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e1LfqiW4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E33BA606A31A
	for <linux-rt-devel@lists.linux.dev>; Wed, 23 Dec 2026 14:51:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e1LfqiW4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8BB8E1F000DA
	for <linux-rt-devel@lists.linux.dev>; Wed, 23 Dec 2026 14:51:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798037517;
	bh=aTYHh6FCD2HglRLMVjzTWxsbSuAhfENuldPaXvOXv7o=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=e1LfqiW4S8MqHR7AKgtRtgm3z8NO8sIH2TKOnpIHc26qdK3xKXX7KF8775eyiaCZW
	 8qtqdDZL3S17lDkItloX+dwHaSH+ITZ3kSAhV5qDkpeG1O9mCQmRZIGcNLvq4wqrly
	 usZGyQ1bM9YgGAPi8CO9ZuPKkV/KwlLVJNyu3tlDlN+mFfhnZpmWQ7CTHttxTBEFav
	 iwJ16UenJRGbYM47QSYUzwrdHQeOsLH6dToBxWqcz1U3VCs14pfu8oH/eeNXQ8w4jn
	 izmcRBKddFEkN3aavywobwsOlSCK/cchCih7cHRjy9xeYpoLds8utMeSVwdNApFopi
	 wfi0vui2eB1Nw==
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3bc6a51ef9cso17036141fa.3
        for <linux-rt-devel@lists.linux.dev>; Wed, 23 Dec 2026 06:51:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEDxI5VAhyAi5pp9CI4t5rU9SoLYiWnelANcbNzIqQsWGaCEPjI9j2bz938wDao3pNFJwUBj3T2aW65pAiUKw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHl10O4I1EPuNID8wKAUlBI3klQBmAZ3ATEVRcBfLXaIpWVrW6s
	vo5xH7K2A1u7VU5rc5+OJoB1gIVnEhkxpTInLXXxg1EosyucMO79sa+NapXU737mR5BzY14xVGl
	CYk32ZzcLjmwPU4umewHd5N4+ajhf63g=
X-Received: by 2002:a05:651c:981:b0:3ae:bb4:ce29 with SMTP id
 38308e7fff4ca-3c253589925mr15317421fa.6.1798037516356; Wed, 23 Dec 2026
 06:51:56 -0800 (PST)
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261218-rt-gpio-nomadik-v1-0-20f2845369c3@bootlin.com> <20261218-rt-gpio-nomadik-v1-2-20f2845369c3@bootlin.com>
In-Reply-To: <20261218-rt-gpio-nomadik-v1-2-20f2845369c3@bootlin.com>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 23 Dec 2026 15:51:44 +0100
X-Gmail-Original-Message-ID: <CAD++jL=NMsMoO-fWQ6d1s3FaiJ5mkwJjychtq1tBnQYE-zgXxg@mail.gmail.com>
X-Gm-Features: Aa3M54qfrfkBxL12m8IfZjwpasljts0vYVEpV_MBSYVI0Vlc7CmYXaIFsKk4fWI
Message-ID: <CAD++jL=NMsMoO-fWQ6d1s3FaiJ5mkwJjychtq1tBnQYE-zgXxg@mail.gmail.com>
Subject: Re: [PATCH 2/2] gpio: nomadik: only take the sleep mode lock if there
 is a sleep mode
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

On Fri, Dec 18, 2026 at 6:51=E2=80=AFPM Th=C3=A9o Lebrun <theo.lebrun@bootl=
in.com> wrote:

> nmk_gpio_slpm_lock is a static spinlock which serialises accesses to
> some registers. Those registers are for sleep mode and wakeup config.
>
> The EyeQ5 platform doesn't have those features but it still grabs the
> spinlock anyway. This causes trouble on PREEMPT_RT kernels which cannot
> have sleeping spinlocks in irq_chip callbacks. The lock in question is
> acquired in nmk_gpio_irq_maskunmask(), which is used by irq_chip
> callbacks irq_mask, irq_unmask, irq_shutdown and irq_startup.
>
> Make the nmk_gpio_slpm_lock spinlock optional by putting its pointer in
> match data for st,nomadik-gpio but not for mobileye,eyeq5-gpio.
>
> Also, nmk_gpio_slpm_lock is moved from pinctrl-nomadik to gpio-nomadik.
> The goal is simpler code: pinctrl-nomadik cannot be compiled if
> gpio-nomadik isn't because PINCTRL_NOMADIK selects GPIO_NOMADIK.
> The reverse is not guaranteed. That way we can drop the #ifdef and only
> define it once.
>
> If Nomadik/U8500 platforms want RT support, this won't be enough.
> It only helps the EyeQ5 platform.
>
> Signed-off-by: Th=C3=A9o Lebrun <theo.lebrun@bootlin.com>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
