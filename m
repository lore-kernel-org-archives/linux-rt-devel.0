Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796627868;
	b=Bseu2ghPF6bW3DD+HFRMaUsbN2rwVokF4SuxkVFKnStNSev2BSrqZMLfRzNitciqIglo
	 zjVH4LW/7DgSJ4GnvTHPIWGgBJd68Ln0yO+7b61mBs/Iv9ETnfMOIBCVTbuo1TFX9Yd9g
	 4dRaLVLTYSlXCrdKdRb5s1H1m4jiesOKiTKCktRTHEf+1kHqHGvhibc6f9/2wgCy4qP32
	 6iF+DEszmCTDbWG4p3g9C3fV9RzqjWHODBMt1tJV2gKVtScXj9VPyehmaTs3v6HZNE2DH
	 qvvjHW2OzBNCDDbN+Jk6AJv/qc2e0HpMfk25Dfbodg9RSvtqS7uA1/mRL4Ddq3SYFPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796627868;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Of7J7lRPh2B+QktobtB2jV3I6bRs3QiiFEdI1J6teY0=;
	b=eqdldEc1VH8C5SrlqSPk+WFmil3ITandcUt7vYU+6sMH0FMuSzs01eP6Nwlfb9AshiU2
	 +DBm6vRylmyhD8oPImA4d1sCNG5I3hPk0gPzOECwK1m94s5mJqcVTT6GjXSMaKFD+2mZW
	 XZlv8RUZkYFZo+6YYplqeX8WNGCHn6ZtcU+7W9q0dhu601Dm0ulV0GsZDDc9Y9aGaVtrx
	 cYw4VmoIeWJTWh0jHfRvjEei1h11LP1oKT0BofzBfDvtT3b3Pa0UiPxge0Oc6v0AosxU2
	 nN+WVt3QuUkD2SOeWmpCVOxnMna8g311F1J/52BCkP0BIJe6/mYmTzgwg5P6Ok5EtYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IkWaGYVd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00958606A31D;
	Mon,  7 Dec 2026 07:17:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IkWaGYVd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1FA81F00A07;
	Mon,  7 Dec 2026 07:17:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796627867;
	bh=Of7J7lRPh2B+QktobtB2jV3I6bRs3QiiFEdI1J6teY0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IkWaGYVdetzD36/tT8wCYG8OoynATyEGCaULf76xzafoS4TYhUjM3R1w32zCz9Ki4
	 DgN22CHnONf8ksACpmERrQkeO4UJhzXV7sbGnCvKKGZHYcELAiSykXlQfPEfWnQiOw
	 PbvvfudHb6L7iZgayOeZv5bHs6+a+wY7koNp5FhCYcQ6jyBtN8276eni/TXy4C1Y+a
	 Lea1PGesPZwLEc8dneTDm0+B6fymFyFCscpQwRrM4KYPAg+cI5hmmX5uiSUmFfU5Js
	 olJP4q6xqJLEck3PO3vBpY7M2cyK2SDOUCalMDnM8t3e2ToFTnyAxE1iyEOkUrgjDJ
	 j0XNBU7HbxJZg==
Message-ID: <sashiko-outbox-253467@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mfd: qcom-pm8xxx: use raw spinlock for SSBI regmap
Reply-To: sashiko-reviews@lists.linux.dev
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: mfd@lists.linux.dev, linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261207065439.18991-1-shanshanzhang711@gmail.com>
References: <20261207065439.18991-1-shanshanzhang711@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 07:17:47 +0000
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mfd: qcom-pm8xxx: commit subject description is not capitalized
--

commit 1640591301411e6e7085ffbc04744e0359098c53
Author: ShanShanZhang <shanshanzhang711@gmail.com>

mfd: qcom-pm8xxx: use raw spinlock for SSBI regmap

This commit converts pm_irq_lock and ssbi->lock to raw_spinlock_t, sets
use_raw_spinlock on the SSBI regmap, and switches pm8xxx_read_block_irq() to
raw_spin_lock_irqsave() so the PM8xxx IRQ path does not take sleeping locks
in atomic context on PREEMPT_RT.

> mfd: qcom-pm8xxx: use raw spinlock for SSBI regmap

[Severity: Low]
This isn't a bug, but MFD commit subjects capitalize the description after
the prefix, so "use" should be "Use" here.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207065439.1899=
1-1-shanshanzhang711@gmail.com?part=3D1
