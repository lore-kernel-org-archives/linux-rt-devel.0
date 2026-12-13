Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797155562;
	b=HNL2znLl0zMh017qvGdiNaAl2NXU3bJ+Zt37GYtF0N8rME43oonrKAEP0xISNAK2Eb8g
	 mxHIqh87HPE0+M6tGHCsuOCf7lavDCqb9B1DI/mWF12yhjvmrcc2Be30HBzy7Hyt9wkRq
	 Sukj9i6pkW9DWI2T8Fo9GRoWlFqopNOBRcaj4d+v+kHoA8/+QMGmkI/mNnNPPe5k25A1v
	 GD9HAtqfxuUzuq6RAhPa3Is/h4YW9/ZFuyVhKReJO9GmuVkNaTkzpaJ0fqACZLrzSmV93
	 NMLiw/wU0ltRwolWTI0OuPb8dLR2WHGqYcHMDJd5WI2h/AQ9LC/40MExtzOFA3RltkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797155562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jFTO203ZwEYWCk2+iAk8kwhQoLWfv9B7z9HV6k2BlTU=;
	b=QqI0sPg7XSLWUg4fp4uwi7/JAI9kRt6gxJCOVcGPt3DJYDLLZOxUmfekRsiy5hmM8hh+
	 pFXlK2FbUuM4JXPLUX95kI0+dJbvD5tCBDv6L1eUDymM5LIW+aFDvu8+NToPvID+r8qo9
	 kqQTm+i84AJnMI5U+eoUgSfNIbSwH5I93meLPgHEDMWkAxYjFj3DS35zauPnO+xTvKVKo
	 w5Lzlf/JJg7zX0WKbxNiLFhgaITW0OusY7PGQC8jwTLwZJomp4MsdC6frOgKnHKjHyZL0
	 75JfwxmzDTMt/MKhG+kDiWC6CSzLMkiqEyuPQ2fXtgzEzOn7RUj0UDuPEtZq9zJewBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KiQ+H5kh;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E33E8606A68F
	for <linux-rt-devel@lists.linux.dev>; Sun, 13 Dec 2026 09:52:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E33E8606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KiQ+H5kh
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so1334225a91.0
        for <linux-rt-devel@lists.linux.dev>; Sun, 13 Dec 2026 01:52:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797155561; x=1797760361; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jFTO203ZwEYWCk2+iAk8kwhQoLWfv9B7z9HV6k2BlTU=;
        b=KiQ+H5khGT7NO85ELET7iTLkrH8zuGQl8pdVmROjOOkyZRKLLVuwYebn07Mnh2BIZk
         H0vPSeX8VcuLmzT5cDZC6m6qfzwdI3lRsTSo7LNfk7GRCaG5mj9zwT34A3PYaLNFLUvD
         ZFsbPtkeBTQQHjmgaE3zSngFZ0YeMQVEWO9TXx38E0oWzqfwDAUvmGhzAAijvk2vYLwL
         2A+cxwdSngtuFZqnR1GIa/xLc9SsXot6QZWeGUT+Mg0HcmNfNh1nZ7c13E/LeEMkdkrM
         FgVhA2ZDavgK26UvmwYdFDdfdofSl4LNymrrnunQfSuKLm67deiR0wwVGRJpwzTuEbUT
         HfQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797155561; x=1797760361;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jFTO203ZwEYWCk2+iAk8kwhQoLWfv9B7z9HV6k2BlTU=;
        b=ZLwLa8nvlFnU1y14rfGCrxGCw9Fto02OISuBA6lojj9CqwukV2FrRuuomRBcHzRtsL
         urD5FCV8UU4uu3QbKl8gIfvgT3JYKtFptz+AWLTAryjaaE0o+V6q5Bb50FhtlSE+D6SX
         79m/dKl0TqRXose6W6r36CF1qB7AXafehmWATLR5MkLUW4hEwPvxMITccdBzEaCl9RWp
         H9g32BFR7AOHrlTn/oHr+YdrDC75etOfskvjOTuZh2eg9ze5BenqP994vIRmDQ6mFaSx
         uWj52skjPhE5RTy5/rvthtHR6xjeVQShOW36uwZOnZYWhx9Z1aADQlIw2QRG4AKv3FhJ
         nkEw==
X-Forwarded-Encrypted: i=1; AL+hErFc9VWcrFE1OxVtmAlVTXTgfkCGtic4cEX5w1HUsdv/IRKQRMW/hgY7aKsXRwGWJVx4fMbMEj7zAyu9meHRHw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGnHg9JY/y59WUR3E6hZ16x15h8T9+PCIqs5gbZ37zEuNZ/1fQY
	a9aqZ/VvBORpSVf7DApHKCHVvAtdiC4byFaXaPskWZ+USSRzcyYzjsWu
X-Gm-Gg: AZFdTZdXD0EsNzwvA3dd1Esinra28GgfBSMbUpiOlHcJcIzOzYDV8tj/6mGrKXgNc0U
	l9KuVcHBuS366XNKAS/IRbBL/nI1An50+HGpXvBGqmOT5kt7tJW7Ncqs2pD8S/2T7/I+71elRzn
	6E4xHNsHu7WdeEV/e6lawHO4FGw/uA2oS6rDdaV6XivQYm9X5jnbiFjjETAjOdchq3VYarZB63M
	681uH78KTCWKpoxLWBQuoE1Q3VE08HbQow0+GeYQW4GNhoGKE2+Y3s/HddwYLpaejzJigQzgcJv
	L/1cdDezmdZHcqmouwQwXr9SKtl3sMy+FL7bFdT+e8veM37uBMvmF/sONAS8hfdrlmsDzXWONKC
	WWqUk4Q7NYwBJH6Li5SuUQNJ4WNwXP4zjdzda/fy66yxPkN0U1iq0miHEzZKK79U3vSICAgz+b+
	/M3cIo8cW6l+NjvrksppSEpR6cg/BYAcbZC/Wq4hVzJDeR0LGa87k5gDXuznEdVS25khQdMJR1x
	+VMpK/SEt+q7LSzerYcfRZgsGgmyP7tuR9yVq8JvDJv78Si8ideInaUxVqMSVOJw/KsGRpar2mS
	3auNL7Ojm3i1QQekwz2mJTZUXpX8/HkBXfs1A5llZNeWcYg0KE2PFD77ZmxJclpqjgT+Ir1zN5u
	EAzGbmkrC+BKg7bsprBMCGctbkrFzCwI7v6EOV+fo
X-Received: by 2002:a17:90b:3fcb:b0:3b7:e5f4:2321 with SMTP id 98e67ed59e1d1-3b8e06267abmr2985395a91.19.1797155561215;
        Sun, 13 Dec 2026 01:52:41 -0800 (PST)
Received: from shan-YTG-XXX.. (ec2-16-106-84-210.ap-east-1.compute.amazonaws.com. [16.106.84.210])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4c2b03sm11766359a91.8.2026.12.13.01.52.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 01:52:40 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	linux-watchdog@vger.kernel.org
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-rt-devel@lists.linux.dev,
	Vladimir Zapolskiy <vladimir_zapolskiy@mentor.com>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	baijiaju1990@gmail.com
Subject: Re: [PATCH] watchdog: pretimeout: Use raw spinlock
Date: Sun, 13 Dec 2026 17:52:24 +0800
Message-ID: <20261213082500.52338-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212072755.52338-1-shanshanzhang711@gmail.com>
References: <20261212072755.52338-1-shanshanzhang711@gmail.com>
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

Hello,

I am withdrawing this patch after rechecking the hrtimer modes and IRQ
callers.

The two paths that led to the report are the generic pretimeout callback
and softdog's pretimeout callback. Both timers are initialized and
started with HRTIMER_MODE_REL; neither is marked HRTIMER_MODE_HARD. On
a PREEMPT_RT kernel, non-HARD hrtimers run in softirq context by
default, typically in the ktimers thread, not in hardirq context.

The hardware watchdog interrupt callers named in the commit message do
not justify the change either. They use ordinary request_irq() handlers
without IRQF_NO_THREAD, so on PREEMPT_RT they are forced into threaded
IRQ handlers. Therefore watchdog_notify_pretimeout() does not have an
RT hardirq caller among the paths cited by the patch.

The patch came from a static-analysis scan and was theoretical; I have
no runtime stack trace or kernel log. The analysis incorrectly modeled
all hrtimer callbacks as hardirq context without checking for
HRTIMER_MODE_HARD. This also provides the discovery context requested
by the automated netdev review, if it reached this series.

I am withdrawing the patch. Sorry for the noise.

Best regards,
ShanShanZhang
