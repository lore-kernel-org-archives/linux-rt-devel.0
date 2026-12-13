Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797160584;
	b=nOI21zeTEqy5WOJfx2ZI5ckD2D+AZXFXLaeR0+hlibxAK1upU61tj190DVtdRAX4tk0K
	 swvf6CGSpw5FxGxsmHGDbBASGLYI7yOVGtTptO4be6lcWoMlLeHCFo8+YkXNsACr0evc1
	 3BhRhDbe/rrrUHLs/PjUo1zFgAX9/s0oSqBd7cTUnV2VGScec8ULNV4E6l+IXjjFa+APS
	 ZEYlL27oon5dT4g6Bot8DIR3tZM7Zh6q2CsI/hhZWcJZXhsEZranNrSPqbC1xiif1ue93
	 jq1XRnSlz1caox979RtrHg53797OXolk6NOV5HSJCbGOPUDKbYjkTyRiBSo+0i4oFjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797160584;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GYxmjV+myIBcPGswCOIzpRMaTCtdL8Ihijwnth6WCHU=;
	b=vcc4FynXsAZErsvu12Xk5rCeXOmWoyrVtntbbVN8w30AJ6oVtiQoPNYcRBBN+xM4tlog
	 q9wlm4tZGJjj8neCd4mrLjPidy/bMHG0AJXl5WpRhHEtz9J5np2ytJKIzGte1ei9U9O1L
	 6N3S7Sid5Usf5oI3dXceuY+USNcQVI//Zace2xC5hTl107MMqmfz0IvKhz1/WtyF7eeLm
	 zivRME7N7Ra+yF9cS6Szf/FfnjNpfVSvnP/dRBaANtysQ4QIbApdXUbztaSQvsF9Wy9da
	 knNfk0EhxDi9IKtUzFz+uaQrtr5ArI1KbuWSczkPTYR52qNHZYJ0CyBPlVVzbbGf4Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yCD2gc3Z;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C2F5606A31D
	for <linux-rt-devel@lists.linux.dev>; Sun, 13 Dec 2026 11:16:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C2F5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yCD2gc3Z
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b8b7bc139fso814715a91.0
        for <linux-rt-devel@lists.linux.dev>; Sun, 13 Dec 2026 03:16:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797160583; x=1797765383; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GYxmjV+myIBcPGswCOIzpRMaTCtdL8Ihijwnth6WCHU=;
        b=yCD2gc3ZjDYmsh8Cj1ypWs1y0mZYxrG+sWLvx1wzN+v7Csw46BV9AQw1Tca3wOi8PV
         SMgNIbI3BMAUktmFrgeD0tfKESu1zzQWuodEZ57d4sdVI5sQFAhMgkz8Rd2XWamMmxQm
         xKhrCpUTSdrRVzH0jyLgIRUc3oKWTWpMn0TtY8uYc1XoiR6dDBk80hVWx7R2pdx7uRWR
         0m71Z2d88bQEYrjIzs+1DrGKdM7SlDkNyV2oNoEuDVAoBmgEafpvZ27axH9VLT+JBKyj
         zC3BczNpjJbQAhrKzH1NsADdx3NWIvBY6292cSpzQh1Cz0d+iiDoCNkH0L/qpbKXptNT
         kOdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797160583; x=1797765383;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GYxmjV+myIBcPGswCOIzpRMaTCtdL8Ihijwnth6WCHU=;
        b=pREYrufI/2tmo1ha1cSPCzyGROIvAPNulwiFVtyqzuB31lIYEFj1rP9fSQADz1b9c9
         swfx+80EV1Dni5oDpR0MRt3YstEyccQau39Pq9xqK/oQXgQFM6j+941zdXPb4nMyP091
         6u4n/+pOfTWRkXWoNJp7iYkrSoHp0m4LEfMKY2oTqM9xOka8Y19xv4etC3sW2Y9wBIW3
         KdG7c8fw9NvvpvdEZ5XG8mf1kPwHx/zjnF6ztKNlpfvff0vPX3x77iK3Yxnb1/iuF0X0
         Efu3jh6Pmg7F/Y7ovKtaBA7ii3CasTj7hmnv6rqJDAAVTJjueoRpO3hIHbsvvOIzIB/m
         Ahgw==
X-Forwarded-Encrypted: i=1; AL+hErHIsEM1N9Za4exMvuFQApnRo8NscPAQUQ51OmiFJTfzoGJcLOETgcvQ8RCNw9gRN3aesN0DE03NI5vsU0kyuQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uES6/kPl8BZ8lWk4AYXVbI0W1x1JDgoh6935Jz2mz0n1J8f8zna
	PmZZRR8mVxwq0JI2xrPTTeBYJcyU7CGWozoFsXt9fSpsJylSTi6/1Vqq
X-Gm-Gg: AZFdTZdYMND8LP/jjcyKGLwXMmbBcMS63q8T4AldcsksohktgfWWicRccqjVmhgNyOH
	tvIkHlP6O9EiXH0aSIOMstkN5iKCGaaBvyqiceQY048JMRt5c8tZJdoHN8YqqleAGHDiZOfO+ob
	OwuFBcFFLKNuU91TG+bvds7nEPurwqgR9CSVDalnyBKZy7vJIh+1/pNkpAiTjxVrlEqEjBfL6X3
	2kA1yE68am8wpa3ufBf3j0eryS05Yn1CO720BAem5UhqC7+7XI0Gc+QljUXnuw9+gZt7AvMywHX
	GHpL1esUYdYM38jzK2t9wEt7E62DBkebvhD5jOeWTzqryAhIufNvpWmFfjo6KeYznd3wOicXxbM
	kBDPCYQd4odBc0FYTQMvXcbxSfcdjFVLWRKrJjRW/Tvi5iQ0C3z3u5Y3LhqmtSjtOm6V5ffGkzL
	565a8kvJamGCx5xjJZCrDQgd4zSCltEx9op/S8lwxhKfdsJo6Qe+ctNZ1ULLJY2kT7PYlGkYQ4B
	DS8Nm/lhy/K4W5q2j997hHGEF5eNuBGvyKNelZdp5wCj8x2cR6nTRf+eSREGdgjEOVmEIfn9sky
	AIHpDQjQ6VZ70cj+J+u0PMvxNvGqa7wdNiy1OARBfZDXBn6K/5MtrRCAQw7drY5WN/epXiATWYs
	psFBVxaG8J7ZMr8TsFqR+VczcmpiruA==
X-Received: by 2002:a17:90b:3911:b0:3b3:a74d:f848 with SMTP id 98e67ed59e1d1-3b8e05e0b4amr2824143a91.15.1797160582910;
        Sun, 13 Dec 2026 03:16:22 -0800 (PST)
Received: from shan-YTG-XXX.. (ec2-52-220-120-208.ap-southeast-1.compute.amazonaws.com. [52.220.120.208])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b910d6c7sm6276143a91.0.2026.12.13.03.16.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:16:22 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Xin Yin <yinxin_1989@aliyun.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: Re: [PATCH v2] mmc: meson-mx-sdhc: move IRQ handling to threaded handler
Date: Sun, 13 Dec 2026 19:16:11 +0800
Message-ID: <20261213111611.209378-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <CAFBinCAHzqdkbLHXB_8DzC_Wfeaypn68uz_=pcZkyZ2vNFwUNQ@mail.gmail.com>
References: <20261209034654.237594-1-shanshanzhang711@gmail.com> <20261209081634.ZQ9pFasM@linutronix.de> <20261209161130.Qz2Vnt0p@linutronix.de> <20261210070207.367475-1-shanshanzhang711@gmail.com> <CAFBinCAHzqdkbLHXB_8DzC_Wfeaypn68uz_=pcZkyZ2vNFwUNQ@mail.gmail.com>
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

Hi Martin,

Sorry, you are right.  The wording was misleading: .use_raw_spinlock was
not present before this series, so v2 added it rather than kept it.

Sebastian had noted while reviewing the split-handler version that this
could be merged into the threaded handler and that "having the use_raw
thingy" was "not hurtful".  That is why v2 retained the raw regmap lock
while making the IRQ-model change.

With a NULL primary handler, however, all IRQ handling now runs in the
threaded handler and may sleep.  As you said, the raw regmap lock has no
remaining value here.  I will drop .use_raw_spinlock in v3 and update the
commit message and changelog accordingly.

Thanks for catching this.

Best regards,
ShanShanZhang
