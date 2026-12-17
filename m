Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797498177;
	b=ihdR9IDZIqAUoaIny27ozslfXTuH/RXtLoFdEJebcDRONg9M6in0emR/9i3mF6xzj9On
	 qsRsZQnsQ6Y3WaScdUrW6wJF5e+xYoJvwKW2XAsCpiDkjYl6W6uaUumfHMdHhTYzwsm0p
	 s4N+K7em2uKgGOGxFQpHF20OlkcHU2qZtpYBADI223tkFS4MLGk7vqMCe3kCICtfzP28f
	 PQhJ3j73tEIPqHjlsiG3OSvH1Jw/iMmFqJUlWTGvLpgOX+OgP/5v3mCsQk3DH0WbXYLgo
	 byNM8V1VKCPmDm6HCVaS12Fmr7XO+8T5BeOrEQ7qm3ZDw4IZ4tRwuchBNv4sXqtbwdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498177;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ytKiR5QkUoGeOqVOhH8FlCSveiY4E27jGeSFY4E9qTs=;
	b=cAWyKF1uWJvdu8SJNM3aCvqFNE7rZj9sSKvG9lmjSaU+pzZt04m5+DEey2dUPU9qtx4k
	 eBJBUsf2qI8MATJYOrJYl/aKA8mv7f7TQP7mLrR0SqFksuS915ACBTIR2Ep+hxDE+JUzC
	 imZP36wLSGk2p21IVxyQnuwt/AjCLQsgkpPFKXhJ2vUPnR3P46jK+uSQ3NJrbKbBLk5On
	 q89yvLqblnecf+mXX1ywr75Z3xX+O78eeoYMAdOe5EoYCenlRZYX9qgSjzixMbxpahh8C
	 GFwxSDYCSVDKleWBCGlUuVmHsSEAtMRcvxm4sVCdAjqRP11FIKQS04KpC5mCwIf1Ybw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XtN3emj8;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8111F606A32C
	for <linux-rt-devel@lists.linux.dev>; Thu, 17 Dec 2026 09:02:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8111F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XtN3emj8
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ec860521d9so142612f8f.3
        for <linux-rt-devel@lists.linux.dev>; Thu, 17 Dec 2026 01:02:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797498176; x=1798102976; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ytKiR5QkUoGeOqVOhH8FlCSveiY4E27jGeSFY4E9qTs=;
        b=XtN3emj8TisDjWnPjL03Mq1s2PS10XUYtlQwyiAVOYTHLxSigvM/qQHLH36Emcxurr
         tDtqjwVjYBjTQaA3EEtucMhcuUX1UtL7rqg42nVVQv7bKRqRpQlTYZ7PdNhcMyQYpics
         USpvEiv6jKSUu+stuEMwhky4fpOz/asbHkQ4fpkTi43IGFGyfvYUvZYkJLIj6Nhg0W0I
         tmOw9j5v9Uj25hiCYk4DVc4fW2CW33ZZXk2pf7ECqEoi6mVr1O4AqGdK54303s9/GnWQ
         WgbXPbXO3nyurvL57mJTj7v7q5/Q/IAp+595jFKkPWe+oFMZ7H1C3HxezF1BM2bTcq4T
         CHpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797498176; x=1798102976;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ytKiR5QkUoGeOqVOhH8FlCSveiY4E27jGeSFY4E9qTs=;
        b=O6MP4y5xhnJwx+EgnZRX/M7BIWgA15C4GMaMRxM40wK+20YchR9C6jTlHrOs1h7bC6
         vGlwPK+BUeOIrwn5wLjgpY9Z5Stz4/UE5fiXqaEVXYsU17h7zTUIcx59ZBTsnJ8wsgeN
         e8oNtp1VCb8xRUyNKnSKe/uUfuD6eII3KMsPl0C41ONV+owg3XU7qyIlFraJwViAWBWC
         l5BWAeBbt4BWPo0Kj9unwSe31bJ+KwIcRJH09rmXz+PJwa7labd/C2yUZBX7LD6FCPht
         pF95iqMGbIIIDyqg6KojOsmrWN51WR6/5pwmlX7rkHhaeKYMQXiDBq3qGzLF+G+KIsnu
         7Ogw==
X-Forwarded-Encrypted: i=1; AL+hErH+yWeIHpU1RE+VTm4BofF8DDx/7qnK+zASviCJIvJSydoUX/YpO19EGI6hpnZYX8SmuP9Hws83W8NmMa1hVg==@lists.linux.dev
X-Gm-Message-State: AB4q+uEXzweZa29gfupvSSc3TR9/JXBIo0hWN/XvmCSrJsTW/QJWTnKG
	xS364mjY4DJSMIzKH8lHnxuF87Gbp1Pmn8vHNSTkyirCEasaPyGjdw5Y
X-Gm-Gg: AZFdTZeA9ZRz+07Hu3eNL3tjny9rlIJQg14z4QlV9hiLTyhu4L1wcZy04XFc7TzfzJx
	GIId5i3Hzh4obA958o4sguGZpTwbFjL/U7A/apUT80gNUD1xJSsrHIusVKQP1sdCD7AuQZonsdf
	w2WsFBGu7bIoHK4jBDdrA+gqyxyJwICgLV05S7NdwovPTORcOgJdLDPnYN0mZPzppqfqqcQzaF2
	sn56XvPd4oZ8ux7nx135pRvfdzAlBah99TO2pAXkOXCuq/vfRRYVHW04AqzxHCMkpywiwYHFJOb
	0VcTGq0NNiXLYiwyieE3bnfnTI1SS/W3vWvTFspbWAQ/d+m+EAdbUeAllpaR8HK8ehgRZ6w/Y1z
	IBh2G/Y36xHHnvuCY8eOBKp32RX9onMq7GfZhQtgXhBvp1FRIGV3mUURAmh/289U8HymXcLiPhn
	whfIfpAKlNgMrv+4BQt9jCCj5QKNWzUX0IsuhY90zVALVjXLcGHvIKzSPtsgm8/c5cfRgvIG0/9
	aPqBcsvQi1efQiBGym94vbmyUhTI8wWQbyHoRtV0jOSJRzj2fY5jIFIn94oFX6YYYOPllt3BeEH
	5vTgu6lV4KBi2NHGJVxJiwx3+No8XIMtGxpYmFtedJfRx1smOrjTwKJXpq1kfmQ=
X-Received: by 2002:a05:6000:1a8c:b0:48b:9d2:1a6a with SMTP id ffacd0b85a97d-4ec1af37f29mr1875198f8f.1.1797498175251;
        Thu, 17 Dec 2026 01:02:55 -0800 (PST)
Received: from shan-YTG-XXX.. ([64.118.158.203])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm11167958f8f.58.2026.12.17.01.02.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:02:54 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: bigeasy@linutronix.de
Cc: ulfh@kernel.org,
	martin.blumenstingl@googlemail.com,
	linux-mmc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	neil.armstrong@linaro.org,
	khilman@baylibre.com,
	jbrunet@baylibre.com,
	yinxin_1989@aliyun.com,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: Re: [PATCH v3] mmc: meson-mx-sdhc: Move IRQ handling to threaded handler
Date: Thu, 17 Dec 2026 17:02:45 +0800
Message-ID: <20261217090245.408911-1-shanshanzhang711@gmail.com>
In-Reply-To: <20261216140334.5Buc99Uy@linutronix.de>
References: <20261216094840.149097-1-shanshanzhang711@gmail.com> <20261216140334.5Buc99Uy@linutronix.de>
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

On Wed, Dec 16, 2026 at 03:03:34PM +0100, Sebastian Andrzej Siewior wrote:
> Where on earth is this coming from?

Sorry, I got this wrong in v3. I checked setup_irq_thread() again.
It uses kthread_create() to create a dedicated IRQ thread. I was
wrong to call it a kworker.

> No. Provide only a threaded handler.

Yes. In v4 the driver only provides a threaded handler and passes
NULL as the primary handler.

> This makes me wonder if you wrote the commit description or your static
> analyser. Because I would have put this part a little shorter into the
> changelog.

Sorry for the confusion. The static checker found the regmap access.
I mixed up the changes from v2 with the changes against the upstream
driver. I moved the note about use_raw_spinlock to the changelog.

> why not keep the cmd init?

There was no need to move it. I kept the original initialization
and left the NULL check after the interrupt status check.

> could the handler be moved one line up? From here it does not look like
> you would a 80char barrier

Yes. I kept the original name meson_mx_sdhc_irq(), so it fits on
the first line.

Thanks for the review. I will send v4 shortly.

Best regards,
ShanShanZhang
