Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414562;
	b=ECecvHZsvTGEsxCl6bq1LVWFu3x2H5GwHxayHK+vCx5DUD3f3P+ndlSiY/d9Pd8JcXt0
	 /35Hf8YddTpPsywjkMeHtbjeia7J/4/NLUxi28X48F++tAxsFUUnF+h8bRJOpOKKBe1v0
	 Q0YI2GpzApjfz7qgAZJz95KxyTxtcVkORCU3fsOhFn8Ga10ztClF7Xo+vBmpTRwfgSoMS
	 G97oyI5LJ5BZTLvsc9gPNsyJ7Yl++JRIN12Gdfh2OieNNCGv6PzOGFyqotckN6gbCVPxH
	 JuUuIcY7ZQeiPKYWVyLQhYRrxxWKqu1tTFE8JYcJGn0AN+Wr8Y0dXDkAHYJO2bw4nqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZRxb3DbT844KEZXZWDR0jkpdTcWPLYAkotDe9Cs7i7M=;
	b=jcMkz0PyecUwgWt5aw3WTlfxhLOiHLozGtQ1i5/xIFivqxzTWjm4MzOXIYWTeD3dwbc0
	 LXMfb5JaKKOgZFVffAVmcz9lLXsJZo/j6kFG46lSh1ZbkYfr2BphKoeQ0nhSD2ldQJn4v
	 69tubWCMQ0/6A6YQvCrmoWyg9RysIo7FFRF59lJflFvhxy5gA8zAXLbQIa31dDIu3RPvn
	 zL4dtffUsY2GRy02YpTpI7v3OCJ33S/ESH2ygpnKZ4m8PZkGyjb9aTP89Wdzot+NFi3CD
	 Q14U5in9RyYHrkaESsKZcDExPeCg35ynIRht2UwtZin4CntHWO0Qf8T7NcC7d/iAkGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kRzAXlJN;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93920606A31F
	for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 09:49:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93920606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kRzAXlJN
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so818293b3a.0
        for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 01:49:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414562; x=1798019362; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZRxb3DbT844KEZXZWDR0jkpdTcWPLYAkotDe9Cs7i7M=;
        b=kRzAXlJNsjZElYU+lfKVp+3SHIK+JaImkf+tRN+KY0Lmg8QTmxX2cLs9Dc0nxycRZf
         upKc2eIYlQviV+gvU3bcLLL2V6L4VOuC4a5rpdh9BDHNz2iL0gZ62suixIRr/qYXtqJg
         JsDIkC1w4Qd6WX4Z7DOZ6bBjJX2GIJ73yCm68o82Ajz3fdigrjY2Hv0ZNiyFwIzqAWAK
         ONvH7eBmiU7f7IxScpn59r4jFBsWuc0822HaPIx95u1T98sw2TpyuzGAsePwps4KSjxX
         ZrmDmyjKi7UM28yNegYoKUzIPXd6wWn+SbYaQ9SNWPDDmMBCbooPpkR4Okgn/XBy+M/k
         daYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414562; x=1798019362;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZRxb3DbT844KEZXZWDR0jkpdTcWPLYAkotDe9Cs7i7M=;
        b=ji1OY6rkWDQsjT0nPxbEFxOKyQgJHzE2mtoXzWE99BY5B98kybQyyXyFDxzoOTZRO2
         BMj0AOEj3q+YxK6w3gUw3768mFtqwNmZ2pOVD0WS9H0Sh3ut2pkM//3L9kpogCfIueY1
         qsupG6KcjOl8SspBpa2nToPOuVRpnO0akN6j3I+1tb9CdQLxYHk/bIU0R8+5SBC7+TNz
         XCpoTgOi/TbbYaajpinCoigyfYZeo5RdWKeH9mOoJ+njxdmOKgBbAQ+LoFtN57VkqmY6
         vWJL0hokzjNtb0WrmNjostFxQ9Uy4HEP0L9264I3h7aVaSHIiUZbn1kORyYl/547ELH4
         /rTg==
X-Forwarded-Encrypted: i=1; AL+hErFlTq3TcG2ljJj8GEnWmUAnprpmV+Bie5UF4reYKp9JMfPe+nrku7EZkVsFtVG84zO+bMK0vf8mxpp3O6nsjA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEltdYQo3tb+YFOINyZ8sKLanuVybN6bZ3jseN9m8v0MMCr1Bjl
	ldDMEX30z2Gyv66iuWgyCi7ouoY8nQYc/lOBZbZ0gTQqRbLqMWmjz145
X-Gm-Gg: AZFdTZdNdVPkMmupffumjSjVrk5+sGqtXUEsABXb6uDCLY1jDy+pJKE0VpASOZPsN2n
	7+5KNieTY2Qaomcb0Z8GJtSEDZPys5v+5Vn6qLJz1lJlsj9wosVH7SXWyp/17clb8NvKcj6ox/h
	713X+an3yP+zHIcz7IPhXlGUFGfQoIUdFBp41weN/+ygnR1Gl8QI07PO2sNwzMb3NeJNsNgzaHt
	BXvkgQcK1DEjwcMECRr2XMOrxQOOuQa7mL/ryhKoLLl4JByvFJ24myDhOy3lhmR0k+EhfR4z115
	hwgDyEE/qVYFr4Nl+/xH8OqHFfmnPv0PibGZs6sCs/7RMamjDFhOZBDZtJINVPVr8dY/MaiGBsm
	TusXdwjpN8b90TlHvri+xdFV35U1D0Ls9MJpuA3dklXk2Rzq8UADlHG53PBkqC1ZxYiWqYLBa4F
	Ty2qghFYtt38d9lM7q4+9QPvKfkbXhblJA+GtH2qmZ/nDktwqseH+qcF5Pu2l0jt/CMDKMT5bkk
	yvHv8I1Y8dp2W2+5i9MsYW3AaZcZ8bN5by+zG7nr64TELqpe3widz6YBbeJRtYwJXWu8Cd4Vli0
	M3KEWIqruWgIY+QoEO8DHeIasbqHjubDJw8o0SzEsTHxOliX2D8TOr9mzjOhZXJF965WZ36LN5S
	uoEqmUMQ=
X-Received: by 2002:a05:6a00:4289:b0:898:3898:3826 with SMTP id d2e1a72fcca58-8f0a20af255mr1557770b3a.14.1797414561952;
        Wed, 16 Dec 2026 01:49:21 -0800 (PST)
Received: from shan-YTG-XXX.. ([209.33.166.175])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970567fsm4525768b3a.12.2026.12.16.01.49.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:49:21 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: ShanShanZhang <shanshanzhang711@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Xin Yin <yinxin_1989@aliyun.com>,
	linux-mmc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: Re: [PATCH v2] mmc: meson-mx-sdhc: move IRQ handling to threaded handler
Date: Wed, 16 Dec 2026 17:49:07 +0800
Message-ID: <20261216094907.149179-1-shanshanzhang711@gmail.com>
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

As promised, v3 drops .use_raw_spinlock: with the NULL primary handler
all regmap accesses run in the threaded handler, so the generic
sleeping regmap lock is safe.

  https://lore.kernel.org/all/20261216094840.149097-1-shanshanzhang711@gmail.com/

Thanks for catching the wording.

Best regards,
ShanShanZhang
