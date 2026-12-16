Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418699;
	b=IcceBPLIX+yfoMDi1ins2bS2ALdLQumltrk0vTNC4JfegyqEBniWA7xeIWFWaKwFO4y6
	 gQGmL+l3OKsc5ZgxsORJso9/Og90Q9Ts17pbxDWDjgzIGUYrdXwnB/3wb7c1vueMrlXgv
	 HaTBV9mLxG5vsK4pnrZAKEYhygaU5Lpl5tF8omDDEcC6ZYLeHNkI24ENDlv7z2B8ebOyf
	 JDwXD4mfAnmx6i0uAuhJR0NXGrMpJ0XOaR1gJAuBC7Et1dDjUa2zY+lBOmbXF0FH5th/h
	 eH8JZh1s1SJz1caCfuO1WIAXH7uLqJr+MHuJrVg5JIEgMLhYy5kP+FxZa9zRRpu4wAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GRv1nJkdX/dNXut3Tz/k1q/esfKtMp5hz+Y78DE2Vso=;
	b=5HqL7ikbQIxtuQ586m2BOtaUkLvhiDEYW1dKDp1nSZsRTX6gGhtO9TTOpLa5zwFu3wT1
	 r2uoKPEQQp/hbcuycz1OfeTaqANVoepF7Fq2jaKjoJQ3rZOBlZEyeszNh0nb7duYh6eS5
	 6jQuo6+t0UuedF9hj9SaWvS5+/q+IOt+xSPsossC9sASVnuxJYmHtOAh5WPGZV0ceaFiN
	 Ti6imRGz1bbofcwU9AvpdoGsnIh9wZAt4SZ4/GX4TXJhWXLMTLwiP7dlERdsNdaAry+qW
	 K2nr/zY4czsbM7aOGmYCyU24Wj2MS6T6szxlkP/epbC5Be/MFMSoZNhr3GALX7xwp0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g76nY6m0;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 473E4606A320
	for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 10:58:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 473E4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g76nY6m0
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc39f8eb98so13510775e9.3
        for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 02:58:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797418698; x=1798023498; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GRv1nJkdX/dNXut3Tz/k1q/esfKtMp5hz+Y78DE2Vso=;
        b=g76nY6m0cuGBjbOgtk6XG+OZ/HlUDxLyZemLLqvO6t6Whqv1AaAueT1Lf0vcjNxpKW
         EL0wWD8PZUxkBWBfASR5iXT/cRenQ9MJFFRp58kIMggsa+s64XcAWs9pu0lgx54UUyIe
         +S4cgUZE9ORGPEZkoZS+iWl2ReuK9TEMi38zusqe7wtffiY839HyFp2hfb/uL/LFxhR9
         ef/VmK48OAjdSZx0h0VfT3x+dUZzsWYykhDqHMWh+SB00xJMRRYTsUWWyaL6EJjhsTe2
         Xx8cYCF6e0X4LAOAKImYOYs9zhDeKiX/7VrHd6vsRW4v1eLO86Y+PKzC9cCH1itwoADv
         sPiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418698; x=1798023498;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GRv1nJkdX/dNXut3Tz/k1q/esfKtMp5hz+Y78DE2Vso=;
        b=TlDzqERj8ZGYLCJ5MNZ2hDSLibxcF0Q7Ic5Xj4LAZ7dba12JZrY909mMXQseju3AdF
         eFAmm6hz7ar/pPBHdXIOK62//utMLFk+xnmIzFbIEkIAKEGKsbNyWfTNTN58c+WQtYYl
         7C3nCcCnD05gbW5twZaf5n8Wf2ig5sL2YaKhrsJkxpN8QGadA7OnXowiIV0vp6no6KHe
         jyFBIOUd6iyiz+bD98LSO9d1l50tbTzYGf5gARL679qwafWvNe9yG3ULenEP0LOT2a0F
         AyAru9ErIeBV4zTDRZ/IYtuGo0Vc/IWnRUuq6IYE07utWMzvEiW5Sgp5pK22U85zXkAk
         7tfQ==
X-Forwarded-Encrypted: i=1; AL+hErHnCouA8B3MNIvHR4y8aAVFyqQ3DUG1JqkIJttL26haSAzL5ASO+s8TvnaU/7y1m/5EkyAlbEZpbLGBYSfbbw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGU/eTUh8seu3p+4cRKwhVpGs8wNKu8QjtquccJ0Pb3Ihn+CyMW
	neNNmjiaxPLlYHwJVVq5uwXtxYkZY20a7OhQ2YnfMWiYj65cdpcNTA2D
X-Gm-Gg: AZFdTZfz6aX/BCR3pMB8KhC3F3gJdDisTXSoBq5uWBWxf4yOvZ7+3z6ylOwt7QNk5P9
	yt7lW90GdhynNmjp6cm2TCztjz1Xkj37mug0+AEKF3u37wNPRtSYDPDfARKxQaprfVVApQBzfG4
	Hen/H73E4jvFDezfKvfKMzRFpbixVbUpjW4OedPDshONS7sFzBd4YXOlXDHWK7N2O+d+TVLJvfr
	zPcBDO3b72ECu5GG3cdruMsSP7+UzmeIVD1GJi1KaEfUubRU5GWkSojza6+IrygVQP72QkLffek
	CslmOCdrp9VHKidPXk/U08ujTtuhp69WIAw0IIfxbnpFGd1YpYG/Whfml+fvhqprl5EXBxBnPNL
	OmnrOW1AWqirFFjclPuinCZCr74hLhtTQvG14tgwrgzFHqWpOLunX0uvMnUWbVNabRZ0FJpYNy8
	KqJF1Qq4gvxpZk87zM9MUQnsNIPopGEP4mMKJ5UqhLiC+Pvco6qDKM0cyw8p9Wd0bGlVtohqJqW
	5uma+tQ7bismH1wBp6jhiJy/0WD20xL7juXUt/CeqiH7XZi2B5WJB+9zhC+2A2IU+26mSOJRRBX
	r/BcwdOgJjPS1Og9ZfYSoSQZ+YUwCZabw1FolUtfHafEI+NcfOzRNlus1wc6Ao81
X-Received: by 2002:a05:600c:8b72:b0:4bc:1a45:73ed with SMTP id 5b1f17b1804b1-4bd92e6297emr38638805e9.35.1797418697456;
        Wed, 16 Dec 2026 02:58:17 -0800 (PST)
Received: from shan-YTG-XXX.. ([64.118.158.203])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e7695sm4799425f8f.51.2026.12.16.02.58.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:58:17 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Linus Walleij <linusw@kernel.org>
Cc: ShanShanZhang <shanshanzhang711@gmail.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Lee Jones <lee@kernel.org>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>,
	Benjamin Larsson <benjamin.larsson@genexis.eu>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH v3] soc: airoha: Add EN7581 GPIO system controller provider
Date: Wed, 16 Dec 2026 18:58:10 +0800
Message-ID: <20261216105810.154876-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <CAD++jLmMrot1mf9EQPeyZf7pzf40-taDz3eihsTs+gUgKhLCjQ@mail.gmail.com>
References: <20261209124817.322096-1-shanshanzhang711@gmail.com> <20261210074442.386124-1-shanshanzhang711@gmail.com> <20261211051729.542007-1-shanshanzhang711@gmail.com> <CAD++jLmMrot1mf9EQPeyZf7pzf40-taDz3eihsTs+gUgKhLCjQ@mail.gmail.com>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Linus,

Thanks for the review. I posted v4 as a new thread with your four
points addressed:

  https://lore.kernel.org/all/20261216092244.125599-1-shanshanzhang711@gmail.com/

On the Kconfig question ("So if we have pin control we select sys
control? Why?"): the select is gone. As you suspected, the provider
already defaults to y for ARM64 ARCH_AIROHA; PINCTRL_AIROHA now also
defaults to y there per your "otherwise make it", so the select was
redundant.

On the registration: subsys_platform_driver() as you suggested. A
plain builtin_platform_driver() registration would happen at
device_initcall level, the same level as the pinctrl child driver, and
the built-in initcall order follows the drivers/Makefile link order
where pinctrl/ comes before soc/, so the pinctrl driver would probe
first and publish the sleeping regmap. subsys_platform_driver()
registers at subsys_initcall level, which is strictly earlier.

That ordering also answers "Have you tested?": no hardware was
available, so there is no runtime test. The children are created by
of_platform_default_populate_init() at arch_initcall_sync time and
have no fw_devlink dependency on the parent node;
device_node_to_regmap() silently creates a generic regmap instead of
returning -EPROBE_DEFER, so the provider must publish the raw regmap
before any child driver registers. PROBE_FORCE_SYNCHRONOUS only guards
against driver_async_probe=; the probe maps MMIO and registers the
regmap, so it never defers.

On "This never is removed?": of_syscon_register_regmap() has no
unregister counterpart and the publication is permanent. An unbind
after publication would free the regmap through devres while the
syscon list still references it, so the driver is built-in only with
suppress_bind_attrs=true, and the publication is the last step in
probe.

Best regards,
ShanShanZhang
