Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797116956;
	b=GGa4HfR+0LLTeF9H90qesCi5fZ1RhbmF01IXldffrUBVEqT/Q2kYttoVb4pcYo4u1j9e
	 xPTZlm8RAtF2bUW5vx0Cud4OwqRa6KHv5LO5/IIM8oIqJErhbQ6ljembtr36OAXtffPK9
	 3wxgZJW+hJx/vXkkM3RMWSJvlU5M1J2E43SpB+hkGTUqoTKC3ua7jv+QYHFpt5V/qPZBY
	 IImx4xe4UAMB+1JbEo3vvwB1AO6WGDz9P5y9FxOpJwmWSK31xaE3/sjxnWqzO5RD6P2f4
	 a13RXY0c6ogxbQlYmjw8yCMrJTCsodL5uTkABW7c3diMR+6VVTxslMbzA5GAmVz1SsQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797116956;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=MtUzYXujalm2kfWTYjjI1F2nNEs9MUs9xzIWYgyA+w4=;
	b=2RD8X9/eA/EvFfbe6Tp2XJjXPKHOJWKQFzP1LKU5pwPmPFRLF9Drc6dr6Gvyhqj+hSXo
	 bDrg0W+ic9UTZ62CkiaZw4MbLo9heOJhGZ+Tdhw+RiveuSA/RNHZ1URty+NbEUvWn/57A
	 kPR+gP1juCFbtXBY0l/ZDwJgbKicv8zkvuhs/NGuSSU1xYZcz3n5pjtuXShss5EbxPguE
	 LrBDzcVaUa0RY6eYn8s/UrM9Pln2glLYAiU5ysqyw/LHPuLFIDnP1dtr3ahJREYi/YwMv
	 UEfc/zVG4sA7ArX7u7zJnmsx0KIiCKOwZUZEuV0ycYW836fD2kzLB/qkvCRolfMLcXA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=XkwveQt2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FB05606A31A
	for <linux-rt-devel@lists.linux.dev>; Sat, 12 Dec 2026 23:09:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FB05606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=XkwveQt2
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-67da564d9f2so2773931d50.1
        for <linux-rt-devel@lists.linux.dev>; Sat, 12 Dec 2026 15:09:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797116955; cv=none;
        d=google.com; s=arc-20260327;
        b=KZkKdATWixdjyBPSQCLokK3Npo2+O2mgsa/mPoIIjYxEjXkGphavkpF4x3yg/3d7Ua
         xxk6PaQG/zpEGUWPTsykVlHD54fb0JJ8eoK+IJo28iU6vyklAYz+p9gQ1vDR3wxdkIfE
         bw76kzB54osAium1AvLsUTfcK0GezAysjLS3Ie9qEfdvY7AAf3nhP0iOrZdCXKgp8Flg
         Vyiuc72fef76wOmMovM1WwWc8hxyV66ogCzA18t1s0fal8tMhjAVc3KmdkuOLDpg3mLy
         a0xQ7yYw722bryMmSFvx6b6sGaoKudsOVUQfXcqXbD8KUsEiPbQ89zf3jk+c9ZeK0EHg
         x8KA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=MtUzYXujalm2kfWTYjjI1F2nNEs9MUs9xzIWYgyA+w4=;
        fh=Dq7t7DeNfXkgWSMnQemxtdTJ8DYBvxwaChU5s1W/x4E=;
        b=F1POE7XBHLPYzPF0Lq5isO7N0/qE8ceEQJvErmC2QKUUjGbvJctTC5ORszqs/3RDBV
         aY4ER9aWqkWaf9NVxDQJCDiO5846+A/KU2g2paLRoGZXbLLnke4lhzDrkwHmBbFJ+Hje
         kQxt89JmHtNhB0ggtupYxCZK4fNH4EU6yHPDGOOf27eQUyRnM4ttbVzBH8TGTM0MDFev
         OyiV3x5MUqqF1ruNOXbvbgC55WHoTOn96uCdt0Et4rCJ8+jevgoTtQRWGLwWtFSytPDF
         Rez+BdjimwjULkZ7Kw7F4RKMcmbCugNR/DwPRtNj9nJqfkkijjUVdkdeiV1N9bO4Tka5
         Py5w==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1797116955; x=1797721755; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MtUzYXujalm2kfWTYjjI1F2nNEs9MUs9xzIWYgyA+w4=;
        b=XkwveQt2m5fZIyhyeDUa9ou6USf/LsEIeLNIVjQWpanp4bRf6CwcvsG3SUeawE5HuS
         2XoAFz6iE3704g1ppQ1cPnJDqT5MQzn6uS1SBgULq8rdC5aC0+4hq1mYlDV43XT56cgm
         5UdNPrgV/xFDXZehtychf44zBi58TD8tsl0WHRfG1WUKm9VTqG86j2bO701ezZ8ZVjGZ
         iGc2UrMMgLj9MzRslCk1yGQ6QoAFZijsOyrOMDxYNviSH7duM5KV6Afon6LcXl6+fmTu
         w+AY79kZM7VB0Z837wmNDIBo55JH9dxKATry72zlsSv1o1MjVJ2XHmRNp5wr5m5YjxQc
         049Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797116955; x=1797721755;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MtUzYXujalm2kfWTYjjI1F2nNEs9MUs9xzIWYgyA+w4=;
        b=ZPktFCiwNYaX9jBGQc26qLfslof4bBLLKQsJ0N3c9z9BPX7vis3tb51XcG+Z8qRGPu
         zH7MsMyMcSfef6S6MPr00U4jWJ+UC/N9mu1tOCsBdcgMKzeAQq3AqtctcMo3qsIL2N1s
         jj0Tf87J5lMsTU1kqh5LSY9is8cVuJQuwVkwpXA6fV7C4j1kw/2bOAXLxDPfyqX6HtqZ
         97sZ8lf1htPrKBqfHFIWgVgN2BgRrQfKKxvWcfg7EM07kjsGxMlEQuO9O4FtHxdMr9SJ
         0Q2W1EPhpsPxLV10oYjG48a0/SAfrQ7h+JXE8LoZPt07yIl1unoX8iQN/6gsyhUzHau7
         sa2w==
X-Forwarded-Encrypted: i=1; AL+hErGaZf+ErkRQjSa4OQLWgOUt9IMTShvL306TgunWlriw6MDpw+2DcxbZFqZJlQ336jbS8XEaDjfINTRjpPl1uQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHtGGtkjBALoOPtaKFMOzAuhUks17M7W2YyHRGZojIRbv+M3+l6
	VNzG4ST2dohPEWlPvP9Xv0rzmnx4X0l4nDvc92YfZBQRwqctqSAgpuiFY2iuYlh2N90lSy84UB5
	NtAOkVqXSxMAnkTnJdQlT+4rI0tnN7m0=
X-Gm-Gg: AZFdTZeEu/O7W1UlFOrYoo4A6dmQyyjgdGFrPi5g0UDsYM7M5cCmrSXxNG0JVh2duxo
	vrYww/O/Qpw0oxlNNZ4jmNDCahSSxoESdxp28ORck05hkVEDq/mJ+iroUpYORMwRfWgSbcWW7YZ
	n029wtUk2FM3a+VGQl2KDhxQoTYAbs8JLYF92IO4XrCPvNj71nY9Y6Sz6eEUJuijI6RB30MftfQ
	4uD/+wxSIzXBtAzdm/VwWwXzQNPj68/k5Nt73JMf2pC653aI8W6iRLY/AKyUBK+5Q6YdnXKg/3i
	qCUkdld4hAtTPUWBtntXCe1MhocMRJVfFLOsvUubveh1GOovzCLiBT1l7iF+PVu5VVOWJ3Mbt+d
	hWeIlfW+Axxke9BD0UxYxbTuFgX+mrt6IU9OHqs3jOZcg9JFcTXdTaQoTHxAY/t2HZPB/KQ==
X-Received: by 2002:a05:690e:4799:20b0:680:4421:864a with SMTP id
 956f58d0204a3-68067e3df73mr391635d50.70.1797116955105; Sat, 12 Dec 2026
 15:09:15 -0800 (PST)
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261209161130.Qz2Vnt0p@linutronix.de> <20261210070207.367475-1-shanshanzhang711@gmail.com>
In-Reply-To: <20261210070207.367475-1-shanshanzhang711@gmail.com>
From: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Date: Sun, 13 Dec 2026 00:09:04 +0100
X-Gm-Features: Aa3M54ojGu8Ax0SRqZLqJ7RsqylMOSZVjjJIFTFt6C2f_xTEzI0GGAtoOZ1E23M
Message-ID: <CAFBinCAHzqdkbLHXB_8DzC_Wfeaypn68uz_=pcZkyZ2vNFwUNQ@mail.gmail.com>
Subject: Re: [PATCH v2] mmc: meson-mx-sdhc: move IRQ handling to threaded handler
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Ulf Hansson <ulfh@kernel.org>, linux-mmc@vger.kernel.org, 
	Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, 
	Jerome Brunet <jbrunet@baylibre.com>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Xin Yin <yinxin_1989@aliyun.com>, linux-arm-kernel@lists.infradead.org, 
	linux-amlogic@lists.infradead.org, linux-rt-devel@lists.linux.dev, 
	baijiaju1990@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 8:02=E2=80=AFAM ShanShanZhang
<shanshanzhang711@gmail.com> wrote:
>
> The IRQ is requested with a primary handler and a threaded handler.
> The primary handler reads the ICTL and ISTA registers through regmap
> from hardirq context. The regmap uses spinlock_t by default, which
> sleeps under PREEMPT_RT.
>
> The IRQ is not shared, and IRQF_ONESHOT masks the interrupt while the
> threaded handler runs, so a separate primary handler has no advantage.
> Move the status decoding into the threaded handler and request only
> the threaded handler. This avoids regmap access from hardirq context.
>
> Keep use_raw_spinlock for the regmap; it is not harmful and keeps the
> MMIO accesses atomic-safe.
Before this patch .use_raw_spinlock was false.
What the patch is doing: setting it to true - it's definitely not keeping i=
t.
Please come up with a better explanation or drop the .use_raw_spinlock chan=
ge.
