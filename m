Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797168384;
	b=LWBQmUwYdFMQGNDAig3HjEEqcnpp+ru5tCVTyZ3WmezGVsArPr2qBHTPPt6EHMsXUYwo
	 gu4BWRjnNylBVerhtTukx4XH99DVjdu2uitUpNsVfmrRvS7G8oCTTGUqfj5qCP5Ia3PJD
	 zEAjufJ/N+3xjLi6f4dqBUPJHqiip++rB/c2DCUfF1Xpx4+9U/P/OGEtEETwHqQ/tp6/K
	 gGnGITjfjtZwFZouotfscd16g7xjDwXgIUScQ+IjG1CIs38Z0gbukmQrzBO3Tna+r49Qr
	 Yh5Au0F8fLxeF03Qr45mzSaltGudA8QCBwyPq1byqKJX673amu13DYelFYw6qIgO1lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797168384;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=k2eEIGcxwr4dGrmlBpINTr2TYAy6PqQ0cGVFQsc+9+A=;
	b=yF+6QVwewaDHE+ItWfsYuc7ilSpCrDWoewsAjaqgxMouQXRLG5gdoOi6plOnteQXR/yP
	 8QgIrhOkPCGPxqqfRaWdf4Nw1FVg0FDUw7KCigV5GuBG3ra3Egbb63FrqEA4inahDrjj/
	 pieoX+vbuYgPhnigPY43rQUlMVfEvIm3dFq+1F36aVWKkNXzEv/It/ZkuuZivUPEyGMVR
	 vVIHzN4ikG8I2376jYfavHFaWJgcHEblgacs8ahclSd+OXfjlYvevWqQxoLzAWJET/tN8
	 U6grXZd3zM5aaO7RyJAVS1fcmQAz/9STEHm58jc2XhCePKd4gUS5C1AU+i8ZWq2pkAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NeVhEFtV;
	arc=none smtp.remote-ip=74.125.227.139
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 195A3606A329
	for <linux-rt-devel@lists.linux.dev>; Sun, 13 Dec 2026 13:26:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 195A3606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NeVhEFtV
Received: by mail-pj2-f11.google.com with SMTP id d9443c01a7336-2f19728fa01so18805125ad.0
        for <linux-rt-devel@lists.linux.dev>; Sun, 13 Dec 2026 05:26:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797168383; x=1797773183; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=k2eEIGcxwr4dGrmlBpINTr2TYAy6PqQ0cGVFQsc+9+A=;
        b=NeVhEFtVM5m3oGAy4cNUa2awO+NG2hpJYsg79uDpM+7xFsb4r0tIqwi4V3E9Pq41gq
         O7URSrrb3IAg1i4mm7dkaDLeUA6s3hzVm2DhT7tkLv8CS/HgZak/KDYLD/LH/7BuZAf4
         CZLhLaj1mUR2ldlJvpTzHnVVXh0/PwCCtdZ+JZeTkSPylBh9jn462pUTw8xxOfbb40Qk
         5+avceaGWD/tsh15QGCrqDlLBCgkB43AZbDsWGDafTnIa0EUXnRVIXB3+WULS0cNCmqH
         IB/jZ2eczwCKT7Ccu4E5yiYy+Xkw86f1cUXlWWBelsvSslI3Ijs/PJCuAj2bm2mfvHfs
         /eSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797168383; x=1797773183;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k2eEIGcxwr4dGrmlBpINTr2TYAy6PqQ0cGVFQsc+9+A=;
        b=YTg5IfSLEQqmfC/89okJrvUyT/asmzhpwjXgzlt0TZEw0zay8q680vlUeST7zfJwSI
         g4NQnxMm8AwtlD8BDRI0pU9d8hQlcARhcIccg5tHRlWvNeIMf4HCmdOJceu279JJN9VN
         RvmvikQNQ2c3Zjs/bAFR7IqbQlOI4yB0yQJ5fKoztlZRsAr2QHYHBvFnUtWB4A1OKFPi
         92wiadcvTKl6c2XF5z8NWADbb8odHz1cv1fzPQVuS4MlkgW4XPOcC8qOhIH/tWRrSg+R
         akH1yKuG5EFFazwkS/VQOMkI40+Gyh6yHVEiiGo2cDkr2sbEEuEnUdgHb4Y3+WEnDigq
         i7Bg==
X-Forwarded-Encrypted: i=1; AL+hErGQpMrM0WyV0zqLNfazFXnhOz7S+O90m2ZeYCB+BydivFSw+x5LztXnUqnS7VA8fzHtmGwCrJfUVW6AYj2+YQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z+N1JXhWZCFiKxuV6TbJx0kG6pRbaL7YnK79HLsLtLpDMravFKZ
	A2BHKp77W15e0WHtbv9P1NsMs1vl+F41i2DifSSEEuVmlIZk+QNp+1B5
X-Gm-Gg: AZFdTZf5f2BvpZI2TwgTw72CTrdNfnhGZNiUlpIAEfTShkoDsb1OTeAXIfXfZKuR3Oa
	CSph2un1PAsaauP37vuAF+BrvjUuNnouZrrWW03165APVRSy2gPMQ9EWeeTmx5AZ1k7DoG/m46R
	MN391sNIleOI1B0usd9zgwmazjBDHfYuJNLjBJm1jIkhQMbMNfUc6MhbjOgoizx3nfHGgY75ibD
	hfBQJAIXQ3g1iZp+zhUgyZ1ox/FudzuBrKQhE95Ol6x/AqUMOQLz/s2w87rjxkGxf7u34GTrnnA
	9hXfdUItL55p3qfj6hkw2iQnlaRmZG4ABAuUsNxBVWjCStOHAHkqDawXDFoW0SmyhNhRR86SAgh
	TSN73I5ieMAqBeNaQQ3z28SHoWGyYr6E45Fuo1WgWNM/5XyxeuvE/Zti2f267SZvA9LLFwhFCbu
	BnijJIMo3AFgAXzJ4DLodTh14S014DkELtrsU4wgyhFYl2qE6pYCGBk6+gfgpjw5vfpot8R0scE
	9wltbdoRqLHb8fKNi4anaoJUs35U7lB03ufdk9eVa8PohSXwgpAmxdJqX/1TpX0KGSqKsa/eKP3
	pNLIi5CWJDwnn2nrjoAjTZVvlPOYAPo8tGXIjEEZ8BG411Vc8f4pfwMKVfIJztA38SSF3PESsX1
	u2tCs7XmnqiU7R3vQP9o=
X-Received: by 2002:a05:6a20:c903:b0:41a:badd:19bc with SMTP id adf61e73a8af0-42341422d18mr2847436637.40.1797168383439;
        Sun, 13 Dec 2026 05:26:23 -0800 (PST)
Received: from shan-YTG-XXX.. (ec2-16-106-84-210.ap-east-1.compute.amazonaws.com. [16.106.84.210])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bb6f98edsm1006532a12.0.2026.12.13.05.26.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 05:26:23 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Thomas Gleixner <tglx@kernel.org>,
	Radu Rendec <radu@rendec.net>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Cristian Birsan <cristian.birsan@microchip.com>,
	Joshua Henderson <joshua.henderson@microchip.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Kees Cook <kees+treewide@kernel.org>,
	Brian Masney <bmasney@redhat.com>,
	Andrei Pistirica <andrei.pistirica@microchip.com>,
	Alan Cox <alan@linux.intel.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH v2 0/3] irqchip/serial: Prepare PIC32 UART for threaded IRQs
Date: Sun, 13 Dec 2026 21:26:02 +0800
Message-ID: <20261213132605.233568-1-shanshanzhang711@gmail.com>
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

The PIC32 UART registers its RX and TX handlers with IRQF_NO_THREAD.
Their handlers take struct uart_port's spinlock_t, which is a sleeping
lock on PREEMPT_RT.  The first version only removed IRQF_NO_THREAD so
PREEMPT_RT could force-thread the handlers.

Review pointed out that this change alone is incomplete.  PIC32 UART
interrupts are persistent level interrupts handled by the EVIC, so a
threaded handler needs IRQCHIP_EOI_THREADED; the RX close path can
otherwise deadlock in pic32_uart_stop_rx(); and shutdown can disable the
UART clock while an IRQ handler is still active.

Split the fix into three parts:

1. Set IRQCHIP_EOI_THREADED for EVIC level interrupts so a threaded
   handler completes before the level interrupt is acked and unmasked.

2. Free the UART IRQs before clk_disable_unprepare() so free_irq()
   synchronizes outstanding handlers while the peripheral clock is still
   enabled.

3. Remove IRQF_NO_THREAD from the RX and TX handlers and use
   disable_irq_nosync() in pic32_uart_stop_rx() to avoid waiting for the
   RX thread while holding the port lock.

The fault interrupt remains non-threaded because its handler is a no-op.
On non-RT kernels, behavior changes only when forced threading is
requested.

Link: https://lore.kernel.org/all/20261213070643.144455-1-shanshanzhang711@gmail.com/
Link: https://lore.kernel.org/all/sashiko-outbox-266387@kernel.org/
---
 drivers/irqchip/irq-pic32-evic.c |  3 ++-
 drivers/tty/serial/pic32_uart.c  | 15 ++++++++++-----
 2 files changed, 12 insertions(+), 6 deletions(-)
-- 
2.43.0
