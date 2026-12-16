Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413226;
	b=vwHUwiC8eDsO+QrXmfJe7yXV/bEyye2sUJEmHms+FvQ2w6fsQPIUwOdlfEkApyVO+AGd
	 ZXP6KZMyjWzFTgz2zE/at6BVulQUJyvksQ6GnOLX/+vO1F5ICg851wsw5Af0R2DCmMkMP
	 YiPz8t2ooqYFL72A8jWcFmcdFqWvsZ4N3Klq5YXncfl5t8MlVKA1NJQxLSYesE6EiZ193
	 +gEbQoh7XG3GSGB4xLUsw58cWtlF7sfopGKwT1wP+R8VLLOc3urdtuR3CLX4NJwgIgBBe
	 q9CCcBa+5G6GAVm4x+2kpfmL3NbtZO8uD5UsneF5CIpbob6HGC4AvRwDfoTp3M+Egmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413226;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GRv1nJkdX/dNXut3Tz/k1q/esfKtMp5hz+Y78DE2Vso=;
	b=iZ3bU0lIF2OkN88PJQ29xm4DEXAOjpJSOZZvpimKlFJbYWvRB8UdyWdVbudKYs4A57i6
	 WL+iSMHRvqX8LJl8abshFizCrKyXDdseorxL+T+ce0geobUYOC+mLGLTJXAZwCJOL1MBC
	 o5J50uHEZRM7wLVKrHFYTKYiAWgbtZ2CPN3id5J4EP60eW9d6KkH9yHFCM2Brmd9lOpfo
	 3dOsaZ266OC/pTs9lPWLwcLlwIac6owZkP19oNmk90H//8HQ7UNt1vCyzRs7TRKWd0WL2
	 LkHHyNA35Kuux0uV5c2rSDdRH59kNwune5jtCz9U4ocqEd8fTpakApPKbWh9XdA/QSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vkhJk6j9;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26981606A321
	for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 09:27:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26981606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vkhJk6j9
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so1040692b3a.3
        for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 01:27:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797413225; x=1798018025; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GRv1nJkdX/dNXut3Tz/k1q/esfKtMp5hz+Y78DE2Vso=;
        b=vkhJk6j9RTvchpmKEDtDXRWREeQjG+dD03UAsKYL0+WWvhY+3nfwZ09u6X+Pk3tKLf
         JCKrYqq4KCqZYuRAhDoBKjQ0o7M2i9Agjw2myoh/+51Y99W76jYoPHMvcTuLxVONHdam
         DPFjx/bByHW42sEbcIn4dNO4oP9GzdKeNC4nh8hKgScb5lMFfs0XwOgZhs7AzNC3r5xN
         eEZe9XmvciXcgSN64g8yI0auf9yZnA3iDQMFARW+vJeSJl82BtoAX9GQm1+rIIjfU6Dc
         OuwzgkONStIsMVdDC4YT9GrrKmGAkL2v5v6/23rasEBA3ZgL7iJafMh7BzUgjnV/vIvY
         psIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413225; x=1798018025;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GRv1nJkdX/dNXut3Tz/k1q/esfKtMp5hz+Y78DE2Vso=;
        b=aOVadZGm13oW6Ua3+qqyjnpskIRdEUQV3zoJOfr6yi3qxCJZ7xb+N2cTmsQoXD8aL2
         Rle5in25KzdBr5av748acLiUlrkcZhfQTlbHr6dAINFTbU7z4V2O7MT4QTBg1ywf2uTC
         vP5FEBklAlPo4h+SPUUvvGE8SyNzyOae3XmHGy0qIbQL+zID5C17Dk4xOAKbMMYh7KFe
         vV8Tde9CS4658+OORMoR19+zOxYsCEQAhum+y+oz9TVtfkhpWCSQRnwoMXE+buuj+YSV
         1ZMsVmBzeLm5WYK/adxN3AKG+wbxG1FFQU3DVCnIHSaq4nYd+DsLd+4l/YgJknUp0Y5W
         vrbA==
X-Forwarded-Encrypted: i=1; AL+hErG85uttp0POeW3ic/L7QXlknmDHVnNTRPu4Ck1qDO7A3fICWKZRyufaeXFBga1NVlhj+qqEdjtLpoo+mw440g==@lists.linux.dev
X-Gm-Message-State: AB4q+uFivZBquUE6gtcKYOheBPcwsBtjZSHrNqOkNU/qzPVADROSbDhn
	02e+cHVDrZiDGnoDtGCo6WFfPF1dUtlL7CymE094smZc6Q/0Rjg29Ejj
X-Gm-Gg: AZFdTZfSdayNqRUZeTDg7MsXI3AkBt83BUAgjtOJbiUKJQO24aPi3KYWxjVHhs/LfZR
	LhK/TN7HURsxguyvdGvN9qL5ylvE62JpLWEctj4tQ4AtImb0I0xnl2E6WvB07CZF9bEUk7jGvVk
	08sKtmH5QB1371cgPIfCfUTY3VzrfaTVgIOhCzrrMLKV14D31+WEPjwCVwQgUGC5rT9xjBFWT+s
	c6ZNjGAWkUYmmMwZPshHefZ0hSLtbNbdTZl5r6gnd1ojDQN1ns1oXbJrXUsKnT6K7qtqH+nVScb
	Hp88GZPhX2cEJiGSInMAUG0Ag9o34HB3/Bcn+orjPHhXB2w22uagl2A6cDyWQmMmZSFj67NSds0
	pzbNhrnWDF+jthUI/qKmkvHeUOdKRui7lDG6bpV7ditl1xfgEU2VJPgILLG5xBS+B9J2Ys9eE9n
	kZvmMk86Dz1ExGiP3zTh5ufWIa5s7meQsGPxLhdXJ3vW7lkqDJxdbTibR3u3LepPTCqzyYT7HfL
	6DjxMb4zeZkjIBmZavVxOv18p09jcQQIazrU3gBRsoQvTXe2Y9SZxpJlvp7NZkDPTdf78Q58IJr
	zhURuth/lc56v0MC8cggP943Hqlp5kVAOlaK2+LNvcyqLpUffV2OG+JECZkS
X-Received: by 2002:a05:6a00:4f8b:b0:8e3:b266:c75c with SMTP id d2e1a72fcca58-8f0a3519981mr1436961b3a.50.1797413225315;
        Wed, 16 Dec 2026 01:27:05 -0800 (PST)
Received: from shan-YTG-XXX.. ([64.118.131.22])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970579fsm4633286b3a.20.2026.12.16.01.26.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:27:04 -0800 (PST)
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
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: Re: [PATCH v3] soc: airoha: Add EN7581 GPIO system controller provider
Date: Wed, 16 Dec 2026 17:26:41 +0800
Message-ID: <20261216092641.126201-1-shanshanzhang711@gmail.com>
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
