Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423455;
	b=PG6KeBV3qaRvscncVMua+P+355SVvMxApIJOsA8IdACiN4wN2ecNOXZcKUU6dIDaGbKQ
	 En1X/aZkEtcF5HJ8KWvdzjav9u8dvyGC7TpYqRIMu5q9nW+TlW3iw0HXKu/7ZcrNcY3Jh
	 sO0+NLGtuzdLbZdP77BFROHyIuCIQUtUfZ7iYhPvrJplTGkcWa9Q7CwIJCRUXh+kxV3uK
	 Rb5OsMsCgsZgDcsICumeTLpEqbmkp04iCyHUtg4maR6Iy/xHSvUR7wSG39sdhkMSFE7+D
	 4XPhb3sIVruoBn73eolo05oVXOXruDjKWNr5TD52PcQschW8mOn9KXGeFFj9ZbvDZOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423455;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=RZQQgGXUsXodFZSzRSJfXNZ3URSEwfU4m6JfcljyOs4=;
	b=XLJOrr3iW+pIIDLYd6eHuMThc4ZxIfFPy4jwoeyrYvsk5PG1VCKQDN5b/TqrHbIkwfF3
	 yovvezn0lJG9tT/qNgm4f0Lu4t4ZomySMNwyzYT+pWRdGbVgalC7Ev0VjTsJmy2lY5bOo
	 9NQu/moqU7UnNkwnNKN6h6Xa6BiEyR4vLNI0y2Z+XDlNs2NaeVAa3LyKhDg69e3OVy5Ry
	 30f5HPhHPoB7SRMzlWTIkek+a//HCNSIymwEsyJtzyPZdCigi1tlGxdjsJnbG+jIMjVw7
	 xct5apaCLNPN7sG+yyFWWEWnJMkvq6uT3kOJMVtpNOo66N4qQToM9PWWyaxJ450CjYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZAyGXEeo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18962606A31D;
	Wed, 16 Dec 2026 12:17:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZAyGXEeo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB7BC1F00936;
	Wed, 16 Dec 2026 12:17:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797423454;
	bh=RZQQgGXUsXodFZSzRSJfXNZ3URSEwfU4m6JfcljyOs4=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=ZAyGXEeouHem/FpBU0Qm9N3YZYkfiQMos5dxyN/OPqFj19fZsFhvpaB6WsNGlL5QI
	 oTxLVyGYLA8MiMFB68xN0RHZBpzYOS+qTW69TZklXOAe2i9qRGCAYBqF/Z7kxIkUmT
	 dWcWIvnCo4sEX/3endB2keW5aHz/WS5zCqfmLNSm+0oBfFN8cr0u4k86LpSNQXH2cQ
	 VduP7dltNd5ab08vSpINNtzQKbd5YSqe1TD5/k6jgFcnnLa1dyO6DMtI6jUyPhq4Hz
	 PiRT70aoDYZeT0givnIugUUV9rZL5bLRnV76uUrqFoQv+wJK99ZpXBXEM+2JlHjeCO
	 MRAhy1H3hVkNQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org, ShanShanZhang <shanshanzhang711@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, 
 linux-kernel@vger.kernel.org, linux-rt-devel@lists.linux.dev, 
 bigeasy@linutronix.de, clrkwllms@kernel.org, rostedt@goodmis.org, 
 quic_adharmap@quicinc.com, sameo@linux.intel.com, baijiaju1990@gmail.com
In-Reply-To: <20261209030106.222878-1-shanshanzhang711@gmail.com>
References: <20261209030106.222878-1-shanshanzhang711@gmail.com>
Subject: Re: (subset) [PATCH v3] mfd: qcom-pm8xxx: Use raw spinlock for
 SSBI regmap
Message-Id: <179742345094.55413.8557374367637246438.b4-ty@b4>
Date: Wed, 16 Dec 2026 12:17:30 +0000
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
X-Mailer: b4 0.17-dev-80538

On Wed, 09 Dec 2026 11:01:06 +0800, ShanShanZhang wrote:
> The PM8xxx PMIC interrupt controller is a regmap whose .reg_read and
> .reg_write callbacks go through the Qualcomm SSBI bus.  The regmap is
> created with .fast_io = true and without .use_raw_spinlock, so it is
> protected by a spinlock_t; the SSBI bus serialises ssbi_read() and
> ssbi_write() with another spinlock_t; and pm8xxx_config_irq() takes a
> third spinlock_t, chip->pm_irq_lock.
> 
> [...]

Applied, thanks!

[1/1] mfd: qcom-pm8xxx: Use raw spinlock for SSBI regmap
      https://git.kernel.org/lee/mfd/c/a20150947504

--
Lee Jones [李琼斯]

