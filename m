Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798037062;
	b=TGIudfWg9w+iqffY3ZkLlNIKNO76lbrYObdnU0JlpMvVABCeVykpY7j3IPfCn6yI3xwX
	 yRM+PEaRxNfe1+wwZQ/o32/cmDtPJSbOHjtzRet3Q5S4Xs9DyFtOEMdPvxEBuDPM0PtNq
	 OKGEmodTViFeqvj5BMKcxsdlZ4uK+Byda1QwhDodZ4YBu1ijl548MMMPsCyHVpjQNiATf
	 H01rkNHH5yPPg73MIXISdOGnX34hvwlyagpu/NcsGiP/QspaSXUjTEKZj099Gm7CWUWFU
	 agvWzx9ehUgr6nxyWb8DObATN8GsqOcdW8blOEw3J/8qXz7qCH5L2lK1vf5/y6Ectvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798037062;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gunaArP5jdnyRBCMXgCye7lmU+WrZJVfQvTlkc0kRUo=;
	b=vYmXlHbPwwLF7nh4OiQoMINJLRWWwS/TNUiC4fGQEvTyJtX7KY5K1H4s6m+lPPnqidaF
	 O2uNYefCNMMyHdjvLn+xtkO7btKq4wL3S2dkSW+8IuQDGI9II5hGJGh2l4qQu0pL4Ap1N
	 1I4r6JY9kl4Zaj4gfXIn8SyjSrfFXkfIXC0yu4tHBDxWyiH6NWZhAJhR4mbzHOd9ZUu90
	 JPA/s7uD6g9MHB8sFWkdVS/EhbFPEQOHRjaP40/3tIRwqmS+dpTCdYcEjonR96QMzCjaH
	 4Vt/NfyMqFEc1nPz33zRPpFvxOkLbYyedLFSYXhWN0+DRleok0OB5v4DAdK+qxl7B4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X4SlE27X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7A26606A33B;
	Wed, 23 Dec 2026 14:44:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X4SlE27X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E5E21F000D9;
	Wed, 23 Dec 2026 14:44:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798037061;
	bh=gunaArP5jdnyRBCMXgCye7lmU+WrZJVfQvTlkc0kRUo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=X4SlE27XGlW9qwNz0dPuKlZ1boDrWjHNnBTEZPhKfD1bvBEZS+dqG+C6BP07DRIVO
	 Aqmh0aGg4GrOMICTgsTqwZ+xk2d9JHSjoSiw3Gljl29y1dk0lpV7SgnK9H3yYzHrfi
	 baetE5Gix99CSfv9BLT0d5EN3dKIoW29a1v13VGaoJah/X/hR+Zp72q6YgjMJggI2j
	 oSpNUewWAvq0ZiKc9Bbbnr8jxKpDXEavKWarYbN1PQZqWExCZR42qQ3FAmVuFkJ9w6
	 cAJbZAwK8bCLMMYujzgv5SWjPDnnXAmOdUWdqn0NHJj3tC2HDC7WQprZM+YPfpByoF
	 OyMgEvTrHnxmg==
Message-ID: <sashiko-outbox-286298@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 03/16] net: ipa: add IPA v2.x register definitions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nickolay Goppen" <setotau@mainlining.org>
Cc: linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org, devicetree@vger.kernel.org, linux-rt-devel@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261222-qcom-ipa2-support-v4-3-ac7b6601260d@mainlining.org>
References: <20261222-qcom-ipa2-support-v4-0-ac7b6601260d@mainlining.org>
 <20261222-qcom-ipa2-support-v4-3-ac7b6601260d@mainlining.org>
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
Date: Wed, 23 Dec 2026 14:44:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] net: ipa: duplicated v2.5 and v2.6L register tables
--

commit 1a8b65b939239da9fb235c7b384c04d1aa3f5012
Author: Nickolay Goppen <setotau@mainlining.org>

net: ipa: add IPA v2.x register definitions

This commit adds register tables for IPA v2.5 and v2.6L and updates
ipa_reg_id_valid() and ipa_regs() to support them.

> diff --git a/drivers/net/ipa/ipa_reg.c b/drivers/net/ipa/ipa_reg.c
> index 30bd69f4c147c..3e982afd255d0 100644
> --- a/drivers/net/ipa/ipa_reg.c
> +++ b/drivers/net/ipa/ipa_reg.c

[ ... ]

> @@ -110,6 +130,10 @@ const struct reg *ipa_reg(struct ipa *ipa, enum ipa_=
reg_id reg_id)
>  static const struct regs *ipa_regs(enum ipa_version version)
>  {
>  	switch (version) {
> +	case IPA_VERSION_2_5:
> +		return &ipa_regs_v2_5;
> +	case IPA_VERSION_2_6L:
> +		return &ipa_regs_v2_6L;
>  	case IPA_VERSION_3_1:
>  		return &ipa_regs_v3_1;
>  	case IPA_VERSION_3_5_1:

[Severity: Low]
Can IPA_VERSION_2_5 and IPA_VERSION_2_6L share a single v2.x register table
instead of duplicating drivers/net/ipa/reg/ipa_reg-v2.5.c and
drivers/net/ipa/reg/ipa_reg-v2.6L.c?

The two files are identical except for V2_ENABLED_PIPES.  Since ipa_reg()
validates register IDs via ipa_reg_id_valid() first and already restricts
V2_ENABLED_PIPES to IPA_VERSION_2_6L, both versions can share one table
(like ipa_regs_v5_0), avoiding duplicate definitions and future drift.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-qcom-ipa2-=
support-v4-0-ac7b6601260d@mainlining.org?part=3D3
