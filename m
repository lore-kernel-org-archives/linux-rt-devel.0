Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797610476;
	b=0/Bbp2pr4curokFTdcFR2qzuo7w5mCiz02HAMwEQDajyNlnUn9I+ud/DfHZbVsnozoQi
	 hsdmCFksGmsExYnWT7zhx4S3UGIiyfBHNbLfj2dL9sjVuZ6AuYkCy18zG7CWsTwZrnDEJ
	 E10SDyDU7Pyem0eik585h45TgdGH3x6wVdz6GnEUavIerBWrkg7tGhg0zu3KFQJwxQ4RY
	 CQaGoE7PdKLqqPIg99aPi2yhSlARvk8BdeQMwAJl5k6HaFXlKTndK2b4ofN0tgSEHITxI
	 i27J45BuCBmbSmjPRf/VvP8T8wt5cfTXoX7tKtRJu37WCIBJcsxYZ2aSKh3qcT/bDOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610476;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZHduBXt0CUqtrCHFrlk6Phss6xZCqZYjq2Um6SRAdsc=;
	b=LVbsQn19uUggBgB2E+HPVsMNfcORgaV6UDC9n/NuSoNLPCr0nFiy11Ws917qflXnTFEb
	 jyYUfy5avOAVcNI/Uxvgr+h2M9TsxNKfzEMp1Mo1hqekEGYlzvs0YOCTVKK73kZP3gvLu
	 ewIR2qGrZCt5yayX9K602Ic17SE+Rv4fjsNGwrTUir48157X1YPMsg5HCgsHkscve6aSV
	 RtbGWcrkU8Nc3bgu84b9lSW1tU+b3DeLsdPAogsdnPGKiHfdjKwCPKViCkkRQQnuCuRfb
	 nzoVY/QT/7jW9Rnxea/e5aeWxMyF2uqGVmzk5y0Opw9FfmtlFvbNz3udLMQwa+0OJHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cCZLqi5m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29AF5606A32F;
	Fri, 18 Dec 2026 16:14:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cCZLqi5m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F52D1F008B0;
	Fri, 18 Dec 2026 16:14:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797610475;
	bh=ZHduBXt0CUqtrCHFrlk6Phss6xZCqZYjq2Um6SRAdsc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cCZLqi5mfdAu7UW9E+zvrM8qffSBRIIc/ZVcbCNXZgB+D7rICtU6W+X62mMMb2iqw
	 2ROpUcds/dQyKsjWJgfAnT37QzWb1DFMW5vpzP/IRWgoqRFwWPQypOwE4PSa8vTKJj
	 uzIHoB0RYx5bOMSIMRnsQWtshZq5h7NcccD7n4jc/mdMvAqIcpOldqVYHk+i2Fx3u/
	 xSycmKaLfFJM2ltuckJIVJKBf9E29GbiYV6Z8DxPj9m3JOJLQo92jhWkoTJaZijaHQ
	 uXqZ5ZQS89tHGkePhHjNj14ph/Aw+NsoNrNDegh281Atjp9bDzsQmwAiFo7YuL5AZT
	 W8B5NckWaBZBg==
Message-ID: <sashiko-outbox-278154@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 17/17] selftests/sched: Test that an offline CPU
 stays out of cpudl
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <9ff2acca6a37e252035ccd8421e0439745fbe821.1797608828.git.mathieu.desnoyers@efficios.com>
References: <cover.1797608828.git.mathieu.desnoyers@efficios.com>
 <9ff2acca6a37e252035ccd8421e0439745fbe821.1797608828.git.mathieu.desnoyers@efficios.com>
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
Date: Fri, 18 Dec 2026 16:14:35 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/sched: hotplug_dl_isolated() fails instead of skipping
  on RT EPERM
--

commit ff790da8a949050d31b3e0ceaf79e3829006c860
Author: Juri Lelli <juri.lelli@redhat.com>

selftests/sched: Test that an offline CPU stays out of cpudl

This commit adds the hotplug_dl_isolated case to deadline_bw_test to verify
that taking a CPU with a queued fair server offline and back online does not
leave a stale entry in the default root domain's cpudl.

> diff --git a/tools/testing/selftests/sched/deadline/deadline_bw_test.c b/=
tools/testing/selftests/sched/deadline/deadline_bw_test.c
> index ffdd8918f1b08..d1fa05e34c226 100644
> --- a/tools/testing/selftests/sched/deadline/deadline_bw_test.c
> +++ b/tools/testing/selftests/sched/deadline/deadline_bw_test.c

[ ... ]

> @@ -5417,6 +5418,243 @@ static int hotplug_server(void)

[ ... ]

> +static int hotplug_starved(void)
> +{
> +	atomic_int *st =3D HP_STATE;
> +	int err =3D -1;
> +	pid_t pid;
> +
> +	st[6] =3D 0;
> +	pid =3D fork_child("the spinners of the CPU to take offline");
> +	if (!pid) {
> +		pthread_t t;
> +
> +		if (pthread_create(&t, NULL, fair_spinner, NULL) ||
> +		    rr_on(hp_cpu, 1)) {
> +			st[6] =3D -1;
> +			_exit(KSFT_FAIL);
> +		}

[Severity: Low]
Should hotplug_dl_isolated() return KSFT_SKIP instead of KSFT_FAIL when
rr_on() fails with -EPERM under CONFIG_RT_GROUP_SCHED?

When the test runs in a non-root cpu cgroup with zero RT runtime,
__sched_setscheduler() rejects SCHED_RR with -EPERM while allowing
SCHED_DEADLINE in dl_wake_cpu().  hotplug_starved() collapses -EPERM into
-1, so hotplug_dl_isolated() fails instead of skipping like server_client().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797608828.gi=
t.mathieu.desnoyers@efficios.com?part=3D17
