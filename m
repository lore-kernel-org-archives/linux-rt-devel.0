Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616290;
	b=bOx+Idi+Vn27UIkqg04XgQYXR4jUbBIX1hstwbbVmbAVPkSpOngOYcW6p6g3oQGpBDHw
	 xmdWUtRmecQQ1ntlE9rOEK/jQTINds0OQqebJPesEjcaHmYgGngMAh2J4eS5QQLKOlcCz
	 hfVugj+sT9SdvI0mI1Ni+SOlDsuhwquAQNOllk0ynn/HiPyrV5NBP7e+q8bGnRrNXfZk8
	 CAypXPDIyk2fZ6wCzTose3FeHHpuua5263iLzBGvywLNZxYqs8TzUXsrJCnZ5e4lj0HNP
	 KGq9BVOtEIAE+oGnYbQj+Ks09iP+pLD5W9+5E4YcqTds+mCO7g3mG+gl2FG1IXbc2ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616290;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Subject:
	 Date:Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Last-TLS-Session-Version;
	bh=hbau3541JmJOs7xRwGIEBmxBLWv/Pq2XCvBzdGJ9/Zk=;
	b=OR4e3+Z2aj7Ghi1GQsbXN2LBjk71KwG32sm9Q/OLq9Wq1g57j3W2f9myBy19l4Atad58
	 HwvMnhm9WyvbdU7TKGJ54o357toM2RJi2FWVQzU6ve2sSAX2HDck9uZUiZ79Dj1bp9nre
	 jvsJ2W/t5S3e0Zy3KzC5mtA5FmH0Mqt7rOVSQ3Jiidct40Wsd8tB9TosIkcVoG+IKk6e3
	 /W5IL66646vqNfWh9IdRUxdTvwLLxbNL7ojjYcAiMXQUJrZ07yrr40Y+mewXnQCgWm5eB
	 U3yy6wxv2gIvt6EiixxtLxSNaFe42PjX7OH1q22h+PHR+GztXPNMZTZL3GTkmgu8cKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Yk7w+IOx;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9065606A32E
	for <linux-rt-devel@lists.linux.dev>; Fri, 18 Dec 2026 17:51:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9065606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Yk7w+IOx
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 273DFC072BE;
	Fri, 18 Dec 2026 17:51:45 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 0E63D6044E;
	Fri, 18 Dec 2026 17:51:27 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9FCD0103C1006;
	Fri, 18 Dec 2026 18:51:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797616281; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=hbau3541JmJOs7xRwGIEBmxBLWv/Pq2XCvBzdGJ9/Zk=;
	b=Yk7w+IOxIU18XWMe8YlRqk49Ef3IOd2oA2we2TOQIooWekQr1rGjcuf82OG1k3/8xhaXYy
	nuAhuE3SamtmuVKRzHu9JkxjzB8KYe541sf3abjvI3mZyLN82zMbXuk34rxFfioL5w4Hjm
	trdAZ8OtBHfWWODlZwW3mDvMI+O8oqlRixGAWNEB7H/I4k5Vae1eJKoV8uhCwntjHqDCT4
	By/c7Iln+ofS/fDLSaZBrLUzQIxDSwbLmuLp/ZMUbYVFkkF48ph4M1B8NbuJlEVTLofppr
	yP9Mxnkxv7MsY7lO7tld+E4hysIqYeIpS/X5+BQDUm92yOjve6LZ4kupltPExw==
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Subject: [PATCH 0/2] gpio: nomadik: support running on PREEMPT_RT kernels
Date: Fri, 18 Dec 2026 18:51:14 +0100
Message-Id: <20261218-rt-gpio-nomadik-v1-0-20f2845369c3@bootlin.com>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAJJyJWsC/yXMMQ6DMAxA0atEnrGEPUDFVSqGQExwEQlKoKqEu
 HvTMr7h/xOyJJUMnTkhyVuzxlBAlYFxtsELqisGrrkhpgbTjn7TiCGu1umCPFDbWnYPmQhKtSW
 Z9PM/Pvvb+RheMu6/DVzXF3UvoatzAAAA
X-Change-ID: 20261216-rt-gpio-nomadik-2b177a2d8ef1
To: Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>
Cc: linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev, 
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
 Gregory CLEMENT <gregory.clement@bootlin.com>, 
 =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>, 
 Tawfik Bayouk <tawfik.bayouk@mobileye.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

irq_chip callbacks are ran in no-irq context but the spinlocks used are
made sleeping when enabling PREEMPT_RT.
 - Turn nmk_chip->lock into a raw spinlock.
 - Avoid grabbing nmk_gpio_slpm_lock on EyeQ5.

Tested on EyeQ5 with a PREEMPT_RT kernel. If you thought to
yourself "but MIPS doesn't have PREEMPT_RT", a series is incoming.

Note we don't fix the code to allow PREEMPT_RT for Nomadik/U8500
platforms; that would require an in-depth rework wrt nmk_gpio_slpm_lock
which cannot be made raw_spinlock because its critical section calls
clk_enable().

Have a nice day,
Théo

Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
Théo Lebrun (2):
      gpio: nomadik: make nmk_chip->lock a raw spinlock
      gpio: nomadik: only take the sleep mode lock if there is a sleep mode

 drivers/gpio/gpio-nomadik.c               | 68 ++++++++++++++++++++-----------
 drivers/pinctrl/nomadik/pinctrl-nomadik.c |  2 -
 include/linux/gpio/gpio-nomadik.h         |  6 ++-
 3 files changed, 48 insertions(+), 28 deletions(-)
---
base-commit: 419c42b3231fbd381b78e5a50ba3d53ee7a56a62
change-id: 20261216-rt-gpio-nomadik-2b177a2d8ef1

Best regards,
--  
Théo Lebrun <theo.lebrun@bootlin.com>

