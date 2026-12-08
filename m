Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796729759;
	b=xn36UW4LqytK1+irF89m9K1XET1WC1mBkBGOqEXLNNFc/zzLbq/GAmXKYQn3Moc0rg3O
	 5CkP5eUshpdN2E5JxmXGtO/tbR5oSuL5pW/quuNtrxR7J24pgD0tcbaZTU3ZsMKniHmSC
	 sBLyEsWGawTlKL/O6+S/G9Qp6ziyyKmg5Eztn/mTbfNJMd9npnLrkgKAwo/yd640+HcWO
	 e6Vpajcmatm/Dw0n4Ob3inyi3MmPKxlrOqTgi2Ves2tAFbK+n1gYeXAn8TI7FUthc44pX
	 SOmNvxV9RVgSCIx+TxOLV0INcLPmV/l1fUoxEWsdQWn9f/AICqTTV+/DYLduKKNgnEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NCvmZcLa5ma7rBLCVXFRsHO0HqIV1Zwt4pLOvP1t23k=;
	b=R3ZGFmL43+D4no1k9sej8C5MWS4+07gv/AiUnw+CAeZAoZEV7mFsLMElbATVg/6Qx5DV
	 xOWMwa/dtBE5uyvGh3FpVGnCJYIK0gVjn4Mjd/yuB6J4YOyVxKxtFnLAzWsDWENUml1oJ
	 PW2OCVahJ6SQZIGXCuFSenpeC5nktXDnnMtyBWg1oCHMIibGVNL2QEmWMmvrzTO8s04on
	 PX1Yv96H7HCpIE4R5/MQRwfgKMeOs841aJcYggk+nnilHvHjv/6BPfE8CnwsEBsj2LAmq
	 TSLMF+K2ghlP4thoi8uFsrtZ3N+9ARvudEnY0VdIBxtNdtJQaGz+TNdq56vnPYUxxCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vq5lQHue;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE7A5606A681
	for <linux-rt-devel@lists.linux.dev>; Tue,  8 Dec 2026 11:35:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE7A5606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vq5lQHue
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-55c48582654so41655701cf.0
        for <linux-rt-devel@lists.linux.dev>; Tue, 08 Dec 2026 03:35:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796729758; cv=none;
        d=google.com; s=arc-20260327;
        b=e0wGX8W51HZqWqeZKsJuXsSFBe0YcV3dYUiR7agDyhsJNRFMPRRe/V1TycJsnsLoNX
         SIFmCgchx25Ew2AgaPsyPPz4BbMjbRCVDFkOeZWqcVud9RTqBxuOH2GR22CCJpRvRxtG
         H+Vx8Wj5uRHUwCMt7l/j++TKwKSLf0e31ITMCNGHbbcpVGcEEk0ZpzmA5cx7FP9Bq3om
         DkVkfJ2TdrIOaDPzIu8gbWN4yxEtR1JmzUoZ3283+mxh4NAD00OaPLmECTEhunB3bqgt
         ZqqKADH4HGL9LuzCVefeyBfycytf5mE99sz2NngpQmlXrrZz9cVyrhFsq7SQgPizguNb
         y47w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NCvmZcLa5ma7rBLCVXFRsHO0HqIV1Zwt4pLOvP1t23k=;
        fh=W37tkhiEzl3+gle2qh4oBa+k/6dg0CmIG7C9VTCSIl4=;
        b=TQFv3kKsxdfV4xkqII1tuBTBH+P8Zjf41UvFFFGYKd83p4bp1jpB6mSfFnGrJvv7Vg
         fY6DaehaE+suuZ/aOKbVYG9LpyrXOsvDSk0FJ2HnjtAL1YfeqAQoTlm8JcH6oU6M+eGd
         1x8cV/gTOFsEV3zkqPTz/HwojqZoGzYtjQnr8/SoDzRv0aiqmqmbMZ8dvwmvgX9aGUqL
         +1Gnl3mDX09rQWeo5hpHsqJ5AR0ha88u8h4XII4UubRnuFfrF0C5bZfqEKm1chNTP6MS
         KTWmHzxuIZ6cbMNYbz+3Zj3rYTqo4fScsW6PS1xlylgtBeDQgcWFlpmgCRJCa/pEZxJ2
         tvLA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796729758; x=1797334558; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NCvmZcLa5ma7rBLCVXFRsHO0HqIV1Zwt4pLOvP1t23k=;
        b=vq5lQHueJAsnzC1CPf/lkdtengJmTbzqhBI7daY3d0J38LPYoLXS5vh5kTnLTYrEo7
         v+X11QG+tmPE9AsOdUHfIz0VvvXrj6yjAc4zmkWemC/bypALMD/6DYGAwvCytnvWuYaD
         Q2/gZ7k1iIpjb1EvVM0XC4APKFqtXGrA8MRebOawJG0ijQUOnY+HVV9lfmD/Cxk5GIrS
         JqBewJiO9HwLaPFamA7+6/OC75+6dRYFAcp0ZBWYsNg7RjZ0itdwxaxfJtB8+VbSWTLO
         GXpYC/XW7z9X5F+P46iTaCgPbxQURy/5bCLGXK+IEtt3aNZau4IcBIIp0i7vVItVjeUY
         Emlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796729758; x=1797334558;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NCvmZcLa5ma7rBLCVXFRsHO0HqIV1Zwt4pLOvP1t23k=;
        b=OmDpwRl7Rb1UX6L0xbRPwvdI/Wgy8zCVhQngPl/fpRjwcCG4y/xD2oazDdmsSIrHiw
         Y99kv6fvuBj6HG//PCFoVxIXuK/xjSmYK0j7PtRqW21TwdF7wra2buTAkmwDmso/kGdW
         AUywULmvCrf8UuvQAtFXIXJoh8uK7qTxEQuEXNHP9+lqpWhgwyI8vo/bbOwUKCGPRsn+
         cw3ewkdb7r4B7lly+VVdygNNuuwU/i58QdKjSTy6te7jTX7e8m9LOvDL52OrQczd7JQJ
         4Iw3y/bIZ+47ig9WNI6qqQtQB06jzzIQLLnqCeM2Ji5fLuWncty2NDIPcb/RnTvFq/nC
         bfww==
X-Forwarded-Encrypted: i=1; AL+hErFEFI1I+hDjCp6PhUB0Hme4n5TyvFuPJkFpgP6z0VnHphnmRabrxmHRSVMblo1a7lvpLsOLtKcBGq6YTv7SZg==@lists.linux.dev
X-Gm-Message-State: APuU4Z+++M6OwGQ5xZdaUHPL0fEMuVTtMbxIxC1sxehHEUceiOq9PmJU
	7Si1o3gkvFOIqgNIp1O8fE3d5pH3pmVQdI+6MqwHCH5YgsDb3FKdOLxNHwf7E69U9pjvJnqfXTO
	wQ+lPxeqeHnxRC8LWmV+ZQw2crQiDcMpLHnqlatb1
X-Gm-Gg: AZFdTZdQ42iR9PNdGy0UM8IIZElpsl2oVx9ODX6eEFWs5jUrfoKNabLE5iC26cAqJc2
	aaUSq6ZdBODHATSNEpFnoZIsSDNSAxs4fq0oWA0/tNWBYbk4+lhE9c2qZSuP4HSVHKM5Kk8E9r1
	l3rDV2qcd3dNWc+ubhMsauu/mWgo3YUdeS4Kcjo4CQNnx3vD9QMCzrthfYQSDJtqU91kQq3xpnK
	kuEwOguzCBwEbRri4qu05lj7m+BOKYoiT5nGijbLTg/vzQNNv6krsqIUDSRtEI4aHDigoISW3oY
	pt714hEXashCdlQvZXWzZSP/hM8paJC5necYvt9DvAg8AlQJksacQXqA/w8d/V4Eph7jp0G5fsq
	Q3KSCauu0BWG5RyNKQ5FZQrTxt3VE8jU2U8gcnlU/PeMLZbKjOTrZQmI0HBk0VMpuS+KiYJ9LqE
	eYdGv7eRESQvgx5QSCSw8ZN7oVCkmtkLbwTJ63znFIwicWSvlUeyAcvCXygc6Tw/dUdSMly59q/
	mjA5FR3Tdi4jqLqarZYHoF8TpxduOnw8fCwD24TWseAcxOBDpUo
X-Received: by 2002:ac8:5e51:0:b0:55d:2caf:ae7c with SMTP id
 d75a77b69052e-55e389743a8mr204977141cf.19.1796729757647; Tue, 08 Dec 2026
 03:35:57 -0800 (PST)
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <179669705250.774863.9125163998941440313@52d83ede7c60> <20261208112420.Jg-uAaAU@linutronix.de>
In-Reply-To: <20261208112420.Jg-uAaAU@linutronix.de>
From: Ben Copeland <ben.copeland@linaro.org>
Date: Tue, 8 Dec 2026 11:35:46 +0000
X-Gm-Features: Aa3M54rELP62hw6UgHXeXb6P2VBeUmKuPEUqY2QEsWBjIthIXpY4iWgyhWHq5sA
Message-ID: <CAL0q8a6QGnipSDdJ3RmO+UuKS4PTrBUwm_gfarGdQn7cjFUXMQ@mail.gmail.com>
Subject: Re: [STATUS] stable-rt/v5.15-rt-next - bd7f1ebcb59fae8fdc6e8b966c645c2ab0aaded6
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: kernelci@lists.linux.dev, kernelci-results@groups.io, 
	linux-rt-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, 8 Dec 2026 at 11:24, Sebastian Andrzej Siewior
<bigeasy@linutronix.de> wrote:
>
> On 2026-12-08 02:30:52 [-0000], KernelCI bot wrote:
> > Hello,
> >
> > Status summary for stable-rt/v5.15-rt-next
> >
> > Dashboard:
> > https://d.kernelci.org/c/stable-rt/v5.15-rt-next/bd7f1ebcb59fae8fdc6e8b=
966c645c2ab0aaded6/
> >
> > giturl: https://git.kernel.org/pub/scm/linux/kernel/git/rt/linux-stable=
-rt.git
> > branch: v5.15-rt-next
> > commit hash: bd7f1ebcb59fae8fdc6e8b966c645c2ab0aaded6
> > origin: maestro
> > test start time: 2026-12-07 14:09:37.063000+00:00
> >
> > Builds:          25 =E2=9C=85    0 =E2=9D=8C    0 =E2=9A=A0=EF=B8=8F
> > Boots:           26 =E2=9C=85    0 =E2=9D=8C    0 =E2=9A=A0=EF=B8=8F
> > Tests:         2488 =E2=9C=85  123 =E2=9D=8C  134 =E2=9A=A0=EF=B8=8F
> >
> > ### POSSIBLE REGRESSIONS
> >
> > Hardware: rk3399-rock-pi-4b
> >   > Config: defconfig+preempt_rt
> >     - Architecture/compiler: arm64/gcc-14
> >       - rt-tests.rt-migrate-test
> >       last run: https://d.kernelci.org/test/maestro:6b16dec41849c4b872c=
12919
> >       history:  > =E2=9C=85  > =E2=9D=8C
> >
> >       - rt-tests.rt-migrate-test.rt-migrate-test
> >       last run: https://d.kernelci.org/test/maestro:6b16e1c41849c4b872c=
149e1
> >       history:  > =E2=9C=85  > =E2=9D=8C
>
> So it claims that it worked in the past but looking at the config
>         https://files.kernelci.org/kbuild-gcc-14-arm64-preempt_rt-6b16c4f=
c1849c4b872bfed24/.config
>
> There is no PREEMPT_RT enabled. The cyclictest values are also high.
> Looking at the build process and everything, it appears that this old
> kernel (v5.15) needs to disable KVM in order to enable PREEMPT_RT on
> ARM64. This should be also true for ARM. This has been "fixed" at some
> later point=E2=80=A6 But the older kernel have this restriction.

Thanks, Sebastian; yes, you are right good spot. I will put a PR up
now to disable KVM for these targets; it will be in our next
production release.

Ben

>
> Sebastian
>
