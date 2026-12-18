Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797559108;
	b=OxeJ+gg7gOuoZh46UG0ryNmJVVMxvYhwBirptIFJ221CalU5gzkDI7rbCVDrXd9FRj02
	 +taI55CniZH5pYx+7TKXVrxpVeKjza/A4FXzjPeTNmlVSicslAz7S7ulw10GvKLX0lCZ1
	 N0IcxT2K9QTqyj1fRgWulV3mnIzNHSqttBQ2uEHy08e/eh+wn6Jw+C/SG76tUjkmXldGQ
	 +YeMuMpIrf5eMmB/UN9Iu36VMqQ25ke7nxJQfixkmFnjumoyBGBGeD389W/rYEsyL2d6V
	 aO3n9gDNvsJgpqaLO5K14NgtDEhqwsJSaE1eZ5DqNrrkgPgTwJqScGmkL7AiH7yUWjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797559108;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YZwENhe0YUh6yV4A0itN5CEvaXZ4Qcw6mCtbIDYAt6s=;
	b=3jOAab8FvVkFRE6S+Hap+yx1GCjdAdhY+JCLRly4AOeJjjLVKds/VJ+LDBWZmehbXB8M
	 UfPmRYMxMVDYGkf4WDWGZldUy8gNwDak96GCwxCMdVQvzBIkfbHoHByNgH73ALSI/QRGi
	 kUbyDw5xpkjyYOeWidc1B2ID1kpm7ycUIcfJOWLQX0m1mfIBrMLD4TZXe4YTnCYp6HstV
	 fzyxRmtFRD19KIMS1G3DjglLNnpXDfL//oyxRAHFUHN2vZZ5t5Y49Blynqp2bA3m9Lu5x
	 tEcP6mF13rJlLncYhbX5y4V4RBh6EUvUCIU0xLAcGGch5RcLQrVXYtGzCWW6ONDXW3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KFe5UdBm;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB883606A692
	for <linux-rt-devel@lists.linux.dev>; Fri, 18 Dec 2026 01:58:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB883606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KFe5UdBm
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-93f20c3aaa5so118370885a.2
        for <linux-rt-devel@lists.linux.dev>; Thu, 17 Dec 2026 17:58:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797559106; x=1798163906; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YZwENhe0YUh6yV4A0itN5CEvaXZ4Qcw6mCtbIDYAt6s=;
        b=KFe5UdBmhBWcgQd4b1wqXpKeM7VqVsbBuV2hsSzdNxvC6Zz7Ilx2M8h5/Bq8iKEqVb
         2bkT6eRc0qiaWPk8dprBJCIWSBCEocM+2xSq4kenuK5d7RV1fMpsGHJnQ5r+u6t7DEO3
         YaDtaf/9XQbZC+nqlqCS3BCfBlKBVzrsssZ9rqSxOUoNp35NzwGXzO1F8tqzlUa2bw7g
         vHlZhBzniIOPUM/dsWdnjukEcA5UtlYvMnIKN1fWdNAPwYuV0YPmF9HwoS7O6R5a2z5D
         J81GatAssFFSKrukCnmqrACklYszREtALkAwXcRBmIoGcjWR4nLWI7OuNe3EMIOSXTJp
         rvxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797559106; x=1798163906;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YZwENhe0YUh6yV4A0itN5CEvaXZ4Qcw6mCtbIDYAt6s=;
        b=mXH4rG9BZPhj/DGrMGzdP6w0aTNikI+FSLip6SCrLAFKEy18/GN7NVS0CquREELQh4
         dAi0kA0LgOUH1eYrh1OKKvKA/FEaWeNierelYPrJPmpzFqzpuui8gw4hTf4275KYWBlk
         PNyk6s4iatSBZqUCbGq5HqDPe2cCRGdN/UufvczhiU3oTR+8I0pRO+LCJUybme+qaWVm
         vVmvxMXjXqYEU7V8JoeqFcRmxB+9OXrXvW7PAPOn7EronY4OACT0VLq9nGsF86adGGEv
         jo8YWG/pCL1NzkJjVHkakzkje6Fb1VpfbMjKhaPqsyjAxhwvLxtZap6nTvnQJmo/LpN3
         z4tQ==
X-Forwarded-Encrypted: i=1; AL+hErF/L6G6XxDxPo+kAhsjZ+uLtj452Hhp+HWUr1QuUNTyQa0pDbpFx7BkPumxg49Slboncw+cfE1+grMEXqjtZA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHN7tETfICURtedP6yGzRa4SeJ+Q68y1raq3s1XNu9xgeoBs8ot
	2jjMPYkCXCOgGcor/6xJ//z/OWu+RL7aKb3DbvtGmtWt1VPbxRp3acQP
X-Gm-Gg: AZFdTZcMyI60ONt8U4k0K6AoMaAYnGmwcYEQfRNl72tPF3bWAoTUJUYRhROhDUqxLem
	LFLX1yqp9+imtlb6hn8hCDurBSw+EvOTD2nXc1GbtOgv7crLpT3RKN6zN0sRjk1OnhRndMUBlAC
	uQmORyF4H5iDhqNUxgwunStX0nuhDA9qQ28xHfKnyygFNP8YwYywXl1LJPk9RbZdCBQ2+TeGAcA
	iE5nbkjR4z+3usetsTWtlCYL0JqXFZVRbrSG7QEj/T2t4dZc8IKC8Izo2JjA1qLojaGeoeabKSe
	muorUXhRDLWmtj/oikVFGIM2GgliFQaO8RTP/AW5Mz7AWhGNDoqA96pAeopeR1pUcYeQUVME987
	gflb8I2VLwyjQyIb3Ucx8P6SyLkQ8qaByj+9LKUtMzRgi+jGYWCKCx/GCSBa4OtqeMXYvaQtFNF
	677eZsMvk0wDgE12B1o6vacAO+C7LuVKCTsXbYw4eNqyLsI+irBqamhGIU/QfbDwcpELuj1cLiB
	quC4AwkTYACOvHYTieYHzXBLKJ+CC4iSpWuTaFx+ejMwZdDNFJH/5G8LPJQj797NHQeEdBScJGd
	LiSwkVmQB+zPUnRxZ/6eis5pEEZtV1rdXQ+RmTVBS+d2HybG5qf9H/WhRhV3
X-Received: by 2002:a05:620a:28ce:b0:93c:7040:bf7b with SMTP id af79cd13be357-94f0f3280f8mr729531985a.9.1797559105571;
        Thu, 17 Dec 2026 17:58:25 -0800 (PST)
Received: from shan-YTG-XXX.. ([191.40.27.22])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3e64f7bfsm555271985a.23.2026.12.17.17.58.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 17:58:25 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: bigeasy@linutronix.de
Cc: ulfh@kernel.org,
	neil.armstrong@linaro.org,
	khilman@baylibre.com,
	martin.blumenstingl@googlemail.com,
	linux-mmc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	jbrunet@baylibre.com,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: Re: [PATCH v2] mmc: meson-mx-sdio: Use raw locking for IRQ context
Date: Fri, 18 Dec 2026 09:58:17 +0800
Message-ID: <20261218015817.473074-1-shanshanzhang711@gmail.com>
In-Reply-To: <20261216095906.F5Gj0r-y@linutronix.de>
References: <20261212055706.33695-1-shanshanzhang711@gmail.com> <CAFBinCAO+3t2DkNV8qXNybfcG-uQarLW=y32e_+a2jmg0AKCFw@mail.gmail.com> <20261213123222.218791-1-shanshanzhang711@gmail.com> <20261216095906.F5Gj0r-y@linutronix.de>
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

Hi Sebastian,

> Would you mind merging the two irq handler as previously?

Yes, I've merged them locally and dropped both raw lock changes.

While doing that, I noticed a possible race in the existing driver.
The IRQ thread saves host->cmd before calling timer_delete_sync().
If the timeout callback is already running, it can complete the
request while the IRQ thread waits. The thread then goes on to use
the saved cmd pointer.

I changed both paths to take and clear host->cmd under irq_lock.
Only the one that gets the command handles it. I also arm the timer
before releasing irq_lock so a fast completion can't cancel the
timer before it's armed.

I'm planning to send the timeout fix first and the IRQ handler
merge as a second patch. Does that split make sense to you?

Thanks,
ShanShanZhang
