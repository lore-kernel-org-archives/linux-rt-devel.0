Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797700130;
	b=nmEeeCPgNO9ApnMvFufyhJdd50vwFo+doRde6GxoHWBmZ9h1hXgdKOux326z6KH0k54z
	 xiVlzMjKagOHFw+pwsCgpRApK+hNtWKcBgIE1TYFL4t3H7jl9wlon/fsZPJoFqw3P6O5A
	 PYo7qS93PbsISZJUOa2MuyAP1Ww81uedMNe1cecNMqLfZssU6bTyeI5kffAmpLE7kuFQo
	 UEoM0rkgSgQ3qHQfRcT6TMeUOjfNFCBcMOU4Qy0nPpaoh9dK/AU+QVvQa0r33oFlmk3DH
	 Qae+FLMJ2kqsLxnWhnfkVRE9ZzYCEbI+19TWzMuPkKIWkJ3OWph07Uw8o0PW6m+nvTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797700130;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=E36uUlYZM/J2qD+AYbHPO3/SE5N5nEeujITnTi+kNaA=;
	b=VJe6unvrl32/91zYi9OjLSHYJ95ZeUuqKq83cN1hscFRw/Fu6dcF0qEyh69KujU3TsvD
	 VvRFQua5nwwfpEsvBX/un+YZ5dNKAQYmogsRTmPYdbTjJHisA3jw3wNv+MYwXEqkVfmP9
	 CocQuAmJYKwQx64GgIKgalVBTtN8L5AcwCz8P4ynIyb3G3joa7yAESCACNBrRADAJJ0Qa
	 4mf7PAnnyy/wmiSZTpzZCu+cdEXpcQkWIipYyDsdwZbvepufTVNP3WZtu2iBOtaz0KBKS
	 RhC0E3Yd0ByqcSL+FPGopPnLXYMTDZwnNqYpN9LNsWvv8rXf20S1/6KalkGjs/TNgrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZPqN2ZLL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28107606A32F
	for <linux-rt-devel@lists.linux.dev>; Sat, 19 Dec 2026 17:08:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZPqN2ZLL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 970521F000DA
	for <linux-rt-devel@lists.linux.dev>; Sat, 19 Dec 2026 17:08:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797700129;
	bh=E36uUlYZM/J2qD+AYbHPO3/SE5N5nEeujITnTi+kNaA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ZPqN2ZLL+iuaYIHjhZtA/Y6BWdibFRBrg9buFdBMo+aFOGhDSY7LdA1JTh37hUa+W
	 lkdTxTVqFnckBZSDvypgToUK8D+JNZUP2o5DkmU41rGejNnOqwBYKbzvxoDNktYogr
	 0+UjvEy4jBa80mJ59ZK72yc4g9NankK51iJ9EXVfskt/3cjQx3D95c/s1Tzzprd4ki
	 5jIdFDCD01dwhcdTPC2egrdhMcokzsSXeW/O/GEaJ+v5YgOJUnDA38ufrncrUOgPwe
	 BiyANmJVwubOpLsT2Wq4aQysod1DKhOIwnbQ2I/ng+jCwWO5GVnHbnd/OQ/l41KzYS
	 KpFyV+9YPmf6Q==
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3bec6810a57so2213601fa.0
        for <linux-rt-devel@lists.linux.dev>; Sat, 19 Dec 2026 09:08:49 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE5ah7UpcG2QqvauA3Hq4snWeRT/pUe1H6Ceb8ajU7fD4coAU/iJ6YadOv/P7RJdohNPJ3W0UBV4QL3nKpl+w==@lists.linux.dev
X-Gm-Message-State: AB4q+uFOG9+SuYeZO9XGV/Gf3M5QZsMSgZ2RPxtKzqigiuUwgGMgqFHU
	Zb+qQX/V9L7ISxQlQcwsH3ou7yoDQR1Og9IujFfKN334dhOcyi+7JYtksHylfX5ldOK0E4tzPaT
	oLgpGHKvjlvv0p+jDElphDuUofHjH0wQ=
X-Received: by 2002:a05:651c:3134:b0:3a8:380c:9fb6 with SMTP id
 38308e7fff4ca-3be74954c79mr4685351fa.28.1797700128371; Sat, 19 Dec 2026
 09:08:48 -0800 (PST)
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261218164816.3544490-1-sashal@kernel.org>
In-Reply-To: <20261218164816.3544490-1-sashal@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Sat, 19 Dec 2026 18:08:35 +0100
X-Gmail-Original-Message-ID: <CAD++jL=19kmSxASZGofBz57v_OFN_Jnw1bw75z0cOhXsXLahcA@mail.gmail.com>
X-Gm-Features: Aa3M54rBeoV0iLcKmEtRioHxRjvaSpZXIZlgtBpI4-84EDf-YvgphenRxa9wM1Q
Message-ID: <CAD++jL=19kmSxASZGofBz57v_OFN_Jnw1bw75z0cOhXsXLahcA@mail.gmail.com>
Subject: Re: [PATCH] usb: fotg210-udc: fix recursive locking on CLEAR_FEATURE(ENDPOINT_HALT)
To: Sasha Levin <sashal@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, linux-usb@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 5:48=E2=80=AFPM Sasha Levin <sashal@kernel.org> wro=
te:

> fotg210_irq() calls fotg210_setup_packet() with fotg210->lock held. For
> CLEAR_FEATURE(ENDPOINT_HALT) on an endpoint that was halted with
> usb_ep_set_halt(), fotg210_clear_feature() calls
> fotg210_set_halt_and_wedge(), which takes fotg210->lock again. Lockdep
> reports recursive locking, and SMP or PREEMPT_RT kernels deadlock in the
> interrupt handler.
>
> Move the body of fotg210_set_halt_and_wedge() into an unlocked helper
> and call that from fotg210_clear_feature().
>
> Found with slockdep.
>
> Fixes: b84a8dee23fd ("usb: gadget: add Faraday fotg210_udc driver")
> Signed-off-by: Sasha Levin <sashal@kernel.org>

That's a good find!
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
