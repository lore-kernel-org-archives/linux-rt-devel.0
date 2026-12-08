Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796729070;
	b=qy+vrtNeNzKuxheXFnhtk8m5DKWnS0Pr+u68vFmbBEFbir5K9N82/OTRY9Zj/Z2HqyZF
	 BRHzzHQPu0N+wsYUJE/CxjAJylBiUnofZueDG3zxOtU3yEviU5yox1AyIuOEW1/MaWvGS
	 +Hj8wzlX7k9tt0a3QsDKF6JYZsHSa996fXoxkajfM4EuBEl+mveRhO0B0amtGoir50E12
	 r+ixx01wBwRvPqXdEoKko8+6iYBeTkflrYULOlJ/Ets57E9XDxRVRkCdIvgXvRzQFEfQO
	 u35uQlEQqT4WCxLI1SNHyPkAycTuk3eS1j/UJfk4tUsIGqo6eXAEhGXanzfyRlJaLZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729070;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=7GmXHSVTp9TN1TRE8A1P4qw4ohz9HAKXU2RDp6Ka6gU=;
	b=BQr+BHYnWnR3XcMybXeDliltkEy6mUS4HIbErc6gS0ASwWq7OquKJjsEKWpUFNeB7MLO
	 T1nm0rm1dCNRJqsnQzvFVUx1L9r9hP6VUksKk2qM4GaKAyFdpfPLMBqY385bZZ+W5fKaJ
	 85r/YQbcjvs1T9klWeYnlo9oVa32pO85VjP1d6gDq6W4Adyzfz+9l5o3HM5Hk/tuH97/z
	 UXHXgKY8+c4cojv6kmmZBUwpzAa/gaxDXec7bDOT79vTYuafglD+LR5tAlsOUagXeXYVa
	 6v7vCtS0N/b79m4ipSBwUl/os0Y73jkpVOXFq92A2FQyTjPmBBPVQlGQemB4VOiXr2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=olvvcx0i;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=+DLh+Dg2;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87BAB606A31D;
	Tue,  8 Dec 2026 11:24:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87BAB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=olvvcx0i;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=+DLh+Dg2
Date: Tue, 8 Dec 2026 12:24:20 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796729062;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=7GmXHSVTp9TN1TRE8A1P4qw4ohz9HAKXU2RDp6Ka6gU=;
	b=olvvcx0iJC1aqIBtuatF2zKJNDsQOZ7POPs0yw4A3XSVgzkkAr92lq/NV73Cpl1q+4UKwl
	t8XCKkR7BOjOU9vMIwNZfc36jKBCjklf7UADe3vQTw4dPlrkSe0PlNCB3duTLmR5qNQddK
	C/8ZOlrk/Yy17ldseyn6MFf+jGZdT4jM77b1m6zbW2t6ITb+8RIjICEc/6FuT+vnUniGor
	n78/rdh4n8qO9hYU6McWHpvGQEtwk9XXaIf0eZM+Of5VIjkMeeN4WRYeHTBeFXQgeWuhVs
	DyLbqsHKjKh06PySmsqQ6Df3Ic0oVZ9PvGpXDWd57swz+uZPGCrAKjFCnVYNCQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796729062;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=7GmXHSVTp9TN1TRE8A1P4qw4ohz9HAKXU2RDp6Ka6gU=;
	b=+DLh+Dg2+yyIFNVNa5OvIZgPYfhTmB+JIFKiv6mKPtTEYp1zSkFfXAfZKiGCKmMawPuTio
	Iw+3DO79cKHbMGDg==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: kernelci@lists.linux.dev
Cc: kernelci-results@groups.io, linux-rt-devel@lists.linux.dev
Subject: Re: [STATUS] stable-rt/v5.15-rt-next -
 bd7f1ebcb59fae8fdc6e8b966c645c2ab0aaded6
Message-ID: <20261208112420.Jg-uAaAU@linutronix.de>
References: <179669705250.774863.9125163998941440313@52d83ede7c60>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <179669705250.774863.9125163998941440313@52d83ede7c60>

On 2026-12-08 02:30:52 [-0000], KernelCI bot wrote:
> Hello,
>=20
> Status summary for stable-rt/v5.15-rt-next
>=20
> Dashboard:
> https://d.kernelci.org/c/stable-rt/v5.15-rt-next/bd7f1ebcb59fae8fdc6e8b96=
6c645c2ab0aaded6/
>=20
> giturl: https://git.kernel.org/pub/scm/linux/kernel/git/rt/linux-stable-r=
t.git
> branch: v5.15-rt-next
> commit hash: bd7f1ebcb59fae8fdc6e8b966c645c2ab0aaded6
> origin: maestro
> test start time: 2026-12-07 14:09:37.063000+00:00
>=20
> Builds:	   25 =E2=9C=85    0 =E2=9D=8C    0 =E2=9A=A0=EF=B8=8F
> Boots: 	   26 =E2=9C=85    0 =E2=9D=8C    0 =E2=9A=A0=EF=B8=8F
> Tests: 	 2488 =E2=9C=85  123 =E2=9D=8C  134 =E2=9A=A0=EF=B8=8F
>=20
> ### POSSIBLE REGRESSIONS
>    =20
> Hardware: rk3399-rock-pi-4b
>   > Config: defconfig+preempt_rt
>     - Architecture/compiler: arm64/gcc-14
>       - rt-tests.rt-migrate-test
>       last run: https://d.kernelci.org/test/maestro:6b16dec41849c4b872c12=
919
>       history:  > =E2=9C=85  > =E2=9D=8C =20
>            =20
>       - rt-tests.rt-migrate-test.rt-migrate-test
>       last run: https://d.kernelci.org/test/maestro:6b16e1c41849c4b872c14=
9e1
>       history:  > =E2=9C=85  > =E2=9D=8C =20

So it claims that it worked in the past but looking at the config
	https://files.kernelci.org/kbuild-gcc-14-arm64-preempt_rt-6b16c4fc1849c4b8=
72bfed24/.config

There is no PREEMPT_RT enabled. The cyclictest values are also high.
Looking at the build process and everything, it appears that this old
kernel (v5.15) needs to disable KVM in order to enable PREEMPT_RT on
ARM64. This should be also true for ARM. This has been "fixed" at some
later point=E2=80=A6 But the older kernel have this restriction.

Sebastian
