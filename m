Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996211;
	b=n8MZZqJdRxRKeR1+Ya8bdo1reFbPxJIV8u1Dw91LTkrFNyQ6i3y3PQb9P+A19LzjlCgG
	 7aD8K0vqkLn7afRvNJT4zgsDAGF7POYPbeTRn3VB8F8L9IBhxesbbOc+ICT4IW6ZvjNpN
	 jaUNqruu7bOEkGtFl22kRulPAJ0D8F2/7m0bNSPqEfiDieaYb1tfjQfSOsmE6hgdww9iS
	 AQzekws5wr3gPbRfewM3MTeui8+pp/POUVIyWCnQmErM7trbtezIAQzW49fe3dlbTZ+WS
	 8LWEEx5OKCZHQnf2sIsrKGFQIIR/fwbXn+OH1orgLF3cXGc+vsQRuSXfbBaJnqPSLjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996211;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=chV7d6w12rsjjc12b1idrgvzt2H/f9eQ+41Tg48bZv0=;
	b=XOj5NwcVTRJSKG4qShgIVz/VgRT2N9OHoev9M6FwZgZe8y59GvugHk/U8fFuzvzcdeBt
	 hCatkJ1Er7A1SD18ukEQfLf+ghY1AfG2jeoBY24jHXavNXhBc0WdQfxqsvW0V+z7XQEA3
	 rzx72c3lsmLlfN04MvPj05uKcM/brReuFSNVPvk7SqkrODUGhjSW2IwlDow3wzyz6iT3o
	 WtKyFIZjZFEjYii6P4q+gt7OttUCV8kwzOFoTlm05am2XqEzbAxkruSFnzkapcZaYxZUp
	 mZmDFO36Bk/a2z68fzkPQOqm0EZkm/0cYVepZxbR38uzwP7sPTsRqspSnne9MlFCvrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mxWUK80P;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41891606A333
	for <linux-rt-devel@lists.linux.dev>; Wed, 23 Dec 2026 03:23:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41891606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mxWUK80P
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bdb779be7fso10694015e9.1
        for <linux-rt-devel@lists.linux.dev>; Tue, 22 Dec 2026 19:23:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797996210; x=1798601010; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=chV7d6w12rsjjc12b1idrgvzt2H/f9eQ+41Tg48bZv0=;
        b=mxWUK80PCkvTcCsZdIbF1lZkUfE8rwSxy4kTQ4fqVRqwus7o24Ef+1f2/Qlvc7S8Or
         5T92I76E2qjklGPVULoSEloRlYYGdg/BITbeWn8XsOmlfRnIMQn4IVeqiBzestpNI23Y
         gGPqens6+deVAWrWqEgJ1UHOnMWXYBvrSUqcVsGBTSriYn+GOhHrAluE+hrRAgCKeSm9
         GKLpvklMOjefaEn4mCF6x5cEg9RikD8KBg8ZW1mDXwOP+2XXYhjqJy87gbQsPZh3eYr+
         ghnspsxg4w8H95MHHLvTE8EpwyfNqg7Nq1+QPd7y8NWGvBG/VGbY1+kGc6JSM4X8ZKmG
         qbWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797996210; x=1798601010;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=chV7d6w12rsjjc12b1idrgvzt2H/f9eQ+41Tg48bZv0=;
        b=hahwXqA0trgRSv78dU0dTpyoST71+Req5MvhCWEzZxRhqCdcVA1yzeXNIyID4Bk+oF
         I//KgiYPoQOQblMHLDFf0IVBbv7h+PGacDdLg4Wu1+omdDMjxUFR+J8CC0l5b2Tvt1FX
         cJ/CGilVwRYbhQoU9TaI7idT61H5KpGs1pmL7B/7VaBovKjLp+5/lDuEvUKCJjgmASlp
         dxiQ81Jkuw+xUFGKS6FPvYCd5rmP18gixYlKvjRZ2xYhPv9x/PweUO/estrPI5TfRyDn
         b+KxVfR/ITRo0W8FlWRs0E+6h7LdEHqWozptSlSeBcpjckUxeQoSsbedMhmZyfm4lUUs
         N5Nw==
X-Forwarded-Encrypted: i=1; AL+hErFT0wVzAoiCMIWAEjVQ1NE7fIkWOvNzfHcrPgNXDOf1HYh2zyPCFX3f1Ml8/Uq5hveJ5WmE+/BFld6kaNlsvg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHnJhMiLl6G9vlAhSf8YO2xaKJkNEViQZR3unk0S1BiEEQJrPzp
	xQML62k6BxHD0wRMT2H7XUSVUYZB/+vL/Ow1PDgKwNJk3DJRjaioBJOo
X-Gm-Gg: AZFdTZf9ZrbjUJUMRmpvWkyujJgeBk+MffYYbkoEsq6eSO3EZx0Jv3wdEJVBRouyOtW
	X91o8e6ngvcpv7HOFDloPOs8eiBnDArAJaNo9nBLPTXpuUhM/z+x9bsS4YtkT0ngXwrPTM6Wo4d
	kPSZugcfYQdvfybHAweg7j9ZIpLnB0exE0IQaYUBJe/+lsA9zoR3ZBKcJrQDN1r/rHWV1GGCXZx
	ZB2uBQkUs6dFI2hVNRCM1fm2Gbm1svTLmUOikUt8pitqTefAvkaUAeZlxFyKfXo3dQQF9EfqHSA
	SIJrTiiPPVa68nbAggRP97N9d+3c6jfPwttPdiqzMiBJkAk8VI0uqkgaQY7Xbhm/C4MKR5zZ/vJ
	xwr6IeZdeoSGkZOYFx1ozBkI0i7weyGzwazlXogvpuLCHDlXuPYwIlqP381USqUckzue1NwQ10m
	a5oENWqSf3ZWem8zQXzqJfvKjFW2wRj39mEFdI/xjPDXoxSzZE3UrwiBw/3Xg0sW1dN1rU5hiRP
	/xNvEV2Pnpouk8PdyOwUic4pO1O2KUDoYSGFA8CExwaxyyYZAaS77YEvkecBYmIzmgxFsIpfuWc
	mM02PHURbTD0vUFXU3Son4skhIyWlVjrjCINdTdEMT6XQ7u3wT4RwFlR28aK
X-Received: by 2002:a05:600c:46c6:b0:4bd:d54b:90e1 with SMTP id 5b1f17b1804b1-4bdd54b9cb2mr44733165e9.11.1797996209610;
        Tue, 22 Dec 2026 19:23:29 -0800 (PST)
Received: from shan-YTG-XXX.. ([191.40.27.22])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1413a3713sm1330037f8f.11.2026.12.22.19.23.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:23:28 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: ulfh@kernel.org
Cc: neil.armstrong@linaro.org,
	khilman@baylibre.com,
	jbrunet@baylibre.com,
	martin.blumenstingl@googlemail.com,
	carlo@endlessm.com,
	bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	linux-mmc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com,
	ShanShanZhang <shanshanzhang711@gmail.com>
Subject: [PATCH v3 0/2] mmc: meson-mx-sdio: Fix timeout races and thread IRQs
Date: Wed, 23 Dec 2026 11:23:05 +0800
Message-ID: <cover.1797996154.git.shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The first patch fixes races between command completion and the
timeout callback. It gives one path ownership of the command and
arms the timer before the IRQ path can take the command.

The second patch moves command IRQ handling into the IRQ thread.
This lets the driver keep its existing locks on PREEMPT_RT.

Both commits were built for ARM Meson with W=1, with PREEMPT_RT
enabled and disabled. A userspace harness with mocked register and
timer operations checked IRQ-first and timeout-first completion,
response reads, and command chaining. There was no hardware testing.

Changes in v3:
- Split the timeout fix and the IRQ handler change as suggested by
  Sebastian.
- Run the primary handler's work in the IRQ thread and drop the raw
  locking changes from v2.

Changes in v2:
- Explain why v1 kept two handlers. No code changes.

v2: https://lore.kernel.org/all/20261213123222.218791-1-shanshanzhang711@gmail.com/
Discussion: https://lore.kernel.org/all/20261218072923.kODyqLs7@linutronix.de/

ShanShanZhang (2):
  mmc: meson-mx-sdio: Serialize IRQ and timeout completion
  mmc: meson-mx-sdio: Handle command IRQs in the IRQ thread

 drivers/mmc/host/meson-mx-sdio.c | 95 ++++++++++++++------------------
 1 file changed, 40 insertions(+), 55 deletions(-)


base-commit: 7cc687aec9c3ea7a341d9e3f691266c67ac5c2f3
-- 
2.43.0

