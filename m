Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796505337;
	b=AygynfiWUtSjub79vwvfdlSgEIwYzlmwAMcG8lJEc4hOHtcFusN+Gwaq+ilHNYk/B4pH
	 Xe6Egdbr4t2YbRbMygarPdYxcl/ZnBoWkAJUcU2GfzerCP/8EvH+P1FynsFLuP6zGfQcP
	 njQRDIRQm6V+Wz+H+lB81TRadPFiRuihYTxvTQaiaoXiLEcs0WJKlWvKvgQ7RDyiL34Kq
	 /ruXCeXsNX+O5C/TpAcPQnWN88FVKmBdaqoe6xC6WUbarDgNnlXrvtZIL0F/sr/3/7MmD
	 N7UIfIU3M5PmswBrEote+QV6IuyrUK+6M5yxnGi3uzvgpFHMno8EcpBrl1IZvE8E/1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796505337;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=bYZIRF7hs9GUcp6neTdo1kcCx2hAOVo1yqWsdBMidVc=;
	b=Y0A653sK4DMuNxTM2owHi8eeFfyrjz9suvl2HNBuNAcLXPZovG+D40b0ZU3k1NlHmOD4
	 JHM3+74EcQmY0V7uUMsUZ2cnImbpU9r78i2F2IbbY9cHoj/gWGU2V+C/kn2NHjHasYI4I
	 vx3Dm+UvsHHr6BF5qkcuQf27Dv9B/frYhluxkvpRbS651tqRYH0xMUT2yM14g0IVmI/Pw
	 pZ0f7Myx1SZA52VLdnGS2S1raAKQNKFlq2KWv7KMTrrwLwTf122ueZGXJ5v8B5njd49n8
	 r5/66lHqXh364YGsy44fW3/Qi6HGOajtRQfP9/lg9ZxaESBJuHMHMto5Y4GrkTgeKMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OCIzXgoG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38B47606A322
	for <linux-rt-devel@lists.linux.dev>; Sat,  5 Dec 2026 21:15:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OCIzXgoG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 165BB1F00A1B
	for <linux-rt-devel@lists.linux.dev>; Sat,  5 Dec 2026 21:15:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796505337;
	bh=bYZIRF7hs9GUcp6neTdo1kcCx2hAOVo1yqWsdBMidVc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=OCIzXgoGzt6ZiBXu+7iPZjqvWBWjcra1o0w9U99sCcH0ljR1litfFmHyGCU+2RQbP
	 wsPDT+6d1YNJgIZCZfWZeg1vb9YUV1rWWf5yQJ+UO9d20kTrN7VFLu8Uh5SYAoBSYx
	 z0B3U62NwoM6cnDPUPgBLcqvuwJtEM9iTyIjm4kuivcZSx2BvFXBECQHcw3nsgGwjC
	 ODtiQGl3n+gxrNolp8fC7iSIQYIVcyzkbT8IZfj0tyUbbMA03bfGy+Rjefe7sm13ZM
	 uyZ7ZlmAXFNUvVt9BDy5ATyDoqOIeGE31XNFxH2ulh1njXygmtMxKrEaDoid6LBklv
	 DrBInKPRA6mHg==
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c14f7768acso1323870e87.3
        for <linux-rt-devel@lists.linux.dev>; Sat, 05 Dec 2026 13:15:37 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFQbzbv8v/AjIfRvb6mV4Mp0ncyuBbE8KNphb1wteXK57o2zmmAuK4ke2/cjbMUJ1C6NUdMgVqD06pzbrI50w==@lists.linux.dev
X-Gm-Message-State: AB4q+uFXSEF7h4xPVYqvw7C0XhGuOSKcekXnaXkiR0F5WsUzvzy1THxl
	adX/b0dkjTYABaySsY/YF8KFG1jUB7kq+U2BPEBz8FmzW3LkpLSVu2u89MnHRtrf8+drK2jWK3a
	M1LhEitz9P0PLaf8LABs+u0zmlPsaaD0=
X-Received: by 2002:a05:6512:b9c:b0:5c3:23d0:6651 with SMTP id
 2adb3069b0e04-5c38616de49mr1395324e87.19.1796505335844; Sat, 05 Dec 2026
 13:15:35 -0800 (PST)
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261205031111.12306-1-rosenp@gmail.com> <20261205031111.12306-4-rosenp@gmail.com>
In-Reply-To: <20261205031111.12306-4-rosenp@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Sat, 5 Dec 2026 22:15:23 +0100
X-Gmail-Original-Message-ID: <CAD++jLnTLepdxiikrLpZ3+a3Vvz6Xdug0+r8doVFsyXYkHFweg@mail.gmail.com>
X-Gm-Features: Aa3M54oePYeYu5a4KdPvjNc1WOjgJb5rPe8IF1DebiTdGPT7NtZXtupqHH6GLOc
Message-ID: <CAD++jLnTLepdxiikrLpZ3+a3Vvz6Xdug0+r8doVFsyXYkHFweg@mail.gmail.com>
Subject: Re: [PATCH v2 3/5] gpio: mvebu: don't re-mask irqs unmasked during
 early resume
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

> mvebu_gpio_resume() writes back the mask registers saved at suspend
> time, ANDed with the irqchip mask cache.  A line that was masked at
> suspend time and unmasked before mvebu_gpio_resume() runs, for example
> by enable_irq() in another driver's resume_noirq callback, is set in
> both the cache and the hardware, but not in the saved value.  The
> restore then masks it again behind genirq's back and its interrupts
> are lost.
>
> Include the current register value when restoring: keep a line
> unmasked if it was unmasked at suspend time or is unmasked now, and
> only while the cache still has it unmasked.  After a power loss the
> mask registers come back as zero, so this changes nothing there.
>
> Fixes: 02af7eac17bc ("gpio: mvebu: keep resume masks within the irqchip c=
ache")
> Signed-off-by: Rosen Penev <rosenp@gmail.com>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
