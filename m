Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415146;
	b=WV2Fww3zj4kOpIipTwKB3+fngUe1AQPqbDWnd4ndD0BA9SIWITsDCitwM7fFkqQq3aHi
	 lyRhssO8B90lb+lQlIdXPeFb+VSFEYKrO3j4bKT+zJMiaQwX8RuNUztaJzsZWEG5Od8Rc
	 Zha36fj2TEySw3Qk1a6q/lD0kCra9KfuxAhWiOJItMkAczMhG4duS992mnzr8iOeofAiS
	 HRBPNIpVTD2LD2bKB3OL8JqdHk5Zu91/O2gBMTE1ssB2KD1szeOTEhw1Kf391CN5qMUda
	 Ib6o5+6zfX9l7bXt0yKz8zJyEAmja38ZqlrK3eb225izg/SvZ4FZBkjIrO1pZhHmjLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415146;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fR3bsZpfSB94jSWpvdWQEfqGjsqmlMwnqPHl52pGSsw=;
	b=kranm0R3Jzvuf9zTtNONBOTGzjfNTT8xfJ/5JIKzuhSM92D69+MqPC/2bk6EMCmjbvWh
	 SOsgAVa01PnyEPB9rum7K9YSxX250KJJIPMN8zpH0BKK4C8PYOqUF9jPBy545d3qXUcWe
	 z5ussZ70f95LgWdmix9wGUcqIHM5VzlA8pMhzfmW5avhLqs8WmUpN72U2Vjpy7jaBjo8X
	 Cyah+Z6pv83883qdMpRifa4javkkGC0JEIQgFdZKc3qLE9ha19mR4YaJbYWElFqGXGmiB
	 ubFbUFxAv9y03KBSYWADMtEu0yLjXu8h4F+n3HhZHvHQ4VY3IH9ykSQPG64OZJUpWUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JRNvoGYl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 046AD606A326;
	Wed, 16 Dec 2026 09:59:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JRNvoGYl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7385C1F00936;
	Wed, 16 Dec 2026 09:59:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797415145;
	bh=fR3bsZpfSB94jSWpvdWQEfqGjsqmlMwnqPHl52pGSsw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JRNvoGYlOpUaCf2GU375Z2SsUjWSxckEApmqILFOVYrfmcYLI9v4/e22tAsSDoRUz
	 eiY+Y9MCtxpDVHanxNTMD5X/YRZMGGntrLMCtrHVD/KkNiw9jAzONlQj3FCT6awMoi
	 544b6AijTKaHkVFq1qRgP4kHSkY7OJIi3SMgYZGBpb9DwjXoyzghmVKdBNNZyBhmAh
	 LcL+kTHh+8ze0U9y+jzQOwuGIoarBk0b1zjqD7HJN9CDUPXCymQy5iNoHuNICOdOux
	 Y5DNXeMz0apL+Tk9x0m/7qBQ1UtwhmnhRWksYRI5vQs21xHM8+EEP6gPy6IiE8a8UN
	 B0y8xLrIEVb9Q==
Message-ID: <sashiko-outbox-272686@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] mmc: meson-mx-sdhc: Move IRQ handling to threaded
 handler
Reply-To: sashiko-reviews@lists.linux.dev
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: linux-amlogic@lists.infradead.org, linux-rt-devel@lists.linux.dev, neil.armstrong@linaro.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261216094840.149097-1-shanshanzhang711@gmail.com>
References: <20261216094840.149097-1-shanshanzhang711@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 09:59:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mmc: commit message falsely claims to drop raw-spinlock regmap
  config
--

commit 089c93be2586e955e08fe22e492f08900dfa3933
Author: ShanShanZhang <shanshanzhang711@gmail.com>

mmc: meson-mx-sdhc: Move IRQ handling to threaded handler

This commit merges meson_mx_sdhc_irq() into meson_mx_sdhc_irq_thread() and
requests the IRQ with a NULL primary handler so all regmap accesses run in
threaded IRQ context where sleeping locks are allowed on PREEMPT_RT.

Link: https://lore.kernel.org/all/20261210070207.367475-1-shanshanzhang711@=
gmail.com/
Link: https://lore.kernel.org/all/CAFBinCAHzqdkbLHXB_8DzC_Wfeaypn68uz_=3Dpc=
ZkyZ2vNFwUNQ@mail.gmail.com/

> Drop the raw-spinlock regmap configuration introduced earlier: with all
> regmap accesses in the threaded handler the generic sleeping regmap
> lock is safe, as requested by Martin Blumenstingl.

[Severity: Low]
Should this paragraph be dropped from the commit message?

meson_mx_sdhc_regmap_config in drivers/mmc/host/meson-mx-sdhc-mmc.c never
set use_raw_spinlock and is unchanged by this patch.  This looks like a
changelog note from v2 to v3 rather than a change against the tree.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216094840.1490=
97-1-shanshanzhang711@gmail.com?part=3D1
