Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796817520;
	b=y3+QO/xe8qoY2Yn+HLlC+7748WIiR2FTMqCKNlqJdDp6sVrQvLDtMBNhcFsmK2+R33ke
	 O1r+Br3JREjyAspw01Z3yi85fxzZPMLfnjUVPf4gVPupzDwUBjOFuznIyx4juWHtlScyW
	 f3qHSlLzdLOpoFJTs76dE/Y46nSLkPsZZVf/KLau55nyUmDYNEP533ovm5Sy/ZJIakX3z
	 j4uaXUEM8uMC6Obhiu5+S1dd5YPCLINrjynzf046odHssufiJR1hs07rxSYC5zQFnAC0C
	 Ueay7bCdpZ4+/A0L6SIrm4tnH8fw9y18lxZEy8/Tmns+mi36no//Be45kSQlnjf+W5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817520;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WctH/9iLTGC1Hzo3mn7thqDm3e0E+VRUNNnGOyKk4RI=;
	b=Avcba5+V2OAIbL4HFS3ax/NbZJThitIJpYjAi2GEmBQryv5EWOVgK66Etvw2YIdBONyz
	 ZalQI1qLyQA66RUrdcDKzMiCnuj+t7lPc5xmfWQke5ng0GSD2ZdekXvvSngYmDcMkdC8Z
	 MnEpPsFM4wCBesbPJjHq66NqKFuQGbSQGPETTiUlWs+ey4xcI4qk2pObU4vExvlE+gOwr
	 NbX9RqVhbTQtF2YYlXD8Sr3mrm4VhAdyKR/dfNKiMyJsNPQigWF8IcjRCuU5oDvLp4vAB
	 px2axlStNXYtF/4e4haW5f8nw2etAaMspLfSuhqPh3O8m4mFXs6jYZ4wTlSammHn2mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CiDsb7bx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36DBB606A32F;
	Wed,  9 Dec 2026 11:58:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CiDsb7bx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D9AD1F0092B;
	Wed,  9 Dec 2026 11:58:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796817519;
	bh=WctH/9iLTGC1Hzo3mn7thqDm3e0E+VRUNNnGOyKk4RI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CiDsb7bxkVcHBxREhSYBdlgKWycTGO6YaR0dZ9Wa61Ujrrw43OmIWAfCSIkdWzjkz
	 2gF8ZlQCcq3FECWy8lGaWUC67BWZE+Qbun3H5xheIzvVCcZUiglcysw1+TjRv5Ygyg
	 L064Y6UNalahAomC9d8zZveYBe6SpCiYnPPkUNqcUcT0c1pva3tb4Pj5WsIs/5VqGf
	 rfFlIB6MAqCJL3XurdDOKZe/TN76E+FN44fc5OhU4JQQU0T7ZRap3YSEwetBLEyqHd
	 rmV/O9Qqy+zcSO6VXmIOPk6usjN1sPjP5Te4jNzdd3CJsq/OYKIyEz+HPMCYty+7St
	 OTj7GPz9HHjvg==
Message-ID: <sashiko-outbox-258648@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mfd: fsl-imx25-tsadc: use raw spinlock for regmap
Reply-To: sashiko-reviews@lists.linux.dev
To: ShanShanZhang <shanshanzhang711@gmail.com>, mfd@lists.linux.dev
Cc: imx@lists.linux.dev, linux-rt-devel@lists.linux.dev, Frank.Li@kernel.org, linux-kernel@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261209114750.283399-1-shanshanzhang711@gmail.com>
References: <20261209114750.283399-1-shanshanzhang711@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 11:58:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mfd: fsl-imx25-tsadc: lowercase commit subject description
--

commit f2d2528ffc1d7dd9e7c9d7088d0f160fd0afd20f
Author: ShanShanZhang <shanshanzhang711@gmail.com>

mfd: fsl-imx25-tsadc: use raw spinlock for regmap

This commit sets .use_raw_spinlock on the fsl-imx25-tsadc regmap
configuration so its chained IRQ handler does not sleep on PREEMPT_RT.

> mfd: fsl-imx25-tsadc: use raw spinlock for regmap

[Severity: Low]
MFD commit subjects capitalize the description after the prefix, so this
should be "mfd: fsl-imx25-tsadc: Use raw spinlock for regmap".

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209114750.2833=
99-1-shanshanzhang711@gmail.com?part=3D1
