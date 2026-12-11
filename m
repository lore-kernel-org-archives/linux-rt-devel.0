Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797010624;
	b=qlToz3Y8WUMf2gbyCDVaEsLWQKrp3eKVm6xlnxpgEObp0ug80Q4Fk/1qPkYTrcrxWno0
	 YIS4+hUqOZoEeUBciH/a7ewIO7Xg173fsftkMtXraIz/Q1rqVjDbl6+FQm9u7yYVmri5A
	 65K/0Vcy+hjv3Kb0KswrxH67CMgBRXTaCZ5OTkQ8yooW3FxdPv8CVZXgqbngrQvt52qHD
	 VSuv13pD+iqCCckgdPA7PzfToe/LyX95TeSUbSSVHY6zONuCFUihX+ihNK5NuPEn13Y0i
	 QcSBQ41uVg6N9vuRylrF00MGMnSnvjgeAAnOocas27QzUjA2XCe4CfCYYko1nKeG/fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010624;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qqTtY84mMf9yk6uCNHU1F8WNwW34Dw2eUcxH/e55B9A=;
	b=exK0r7mnYjKjohTArEiHkaO73yiwZF1KE0/+a+5FIE0eleqATj03ALuzSurhKWTJysu1
	 zB/zHGH3j4qeEltAK/k4a8S1B5tzx0YElJft0htKLZTVIVLiutMhwKnaHKkb4qG2gw2RW
	 L/OQY3+6273JbpqeEZ+vzyO8PWLINDO7L4ygW67zEu0tzr0JJ+mEhlAjlG7r30pcEG+I6
	 jyUnK9LefiFbfgRIEgexuPxVbad6HDZI9xRWEV3p/rE8vpBy76moAEJvBa5K5SX4yAmBM
	 Z+9ihgpkLYcDc1sXv1RArzWdVDYG+ijOeCZwCyEJBv+o4NXr0gNHNsct8hbpRb7alqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xs8GjDBd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72EAE606A31A;
	Fri, 11 Dec 2026 17:37:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xs8GjDBd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC2F31F01563;
	Fri, 11 Dec 2026 17:37:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797010624;
	bh=qqTtY84mMf9yk6uCNHU1F8WNwW34Dw2eUcxH/e55B9A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Xs8GjDBdYBP078Wr2Q58Et4Ia1CaUGdyvRf8s1pgVWKMmeYedr6C8jHXPYOgftCqB
	 me847u0sH1dVg2DzbZPGJKcg56A4Dyp9uQ6+dwKsiv4TA7PtGHwVI5XHUN1b2qwize
	 Zrxar+Bv3OtIyYdFo9PftOxvIhfX8f5lYOQtaAGDhrbdIuTCn11H/zqPLSfiR9aLgg
	 13fr8iTqH/Gf/EWE6D3VWrjhgRk6649DpdoNjzzelTzwc5hS1ahZ/KZ7UpWbe9M+7n
	 87Co8/o2claMfj/pp40zSt2yjZdK6aFJEWeiJDaSMpsGSDdDXhR3vc2XNDQAHvDj6C
	 lh7f64SCpnqnQ==
Message-ID: <sashiko-outbox-264150@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 22/58] cgroup/cpuset: Wait for an attach before
 rebuilding the sched domains
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <816f204b3d3491943873c081697d2a23504bb7f6.1797008330.git.mathieu.desnoyers@efficios.com>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com>
 <816f204b3d3491943873c081697d2a23504bb7f6.1797008330.git.mathieu.desnoyers@efficios.com>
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
Date: Fri, 11 Dec 2026 17:37:03 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] cgroup/cpuset: missing context-analysis annotations on
  cpuset_full_lock()
--

commit 44e3f48550eb15af9df0e3e1989c486fde2b8578
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

cgroup/cpuset: Wait for an attach before rebuilding the sched domains

This commit makes rebuild_sched_domains_cpuslocked() and cpuset_full_lock()
wait for an attach in progress before taking cpuset_mutex, and converts
cpuset_write_resmask() and cpuset_partition_write() to call
cpuset_full_lock().

> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
> index 850ccca3a44dd..e5176ec7091f7 100644
> --- a/kernel/cgroup/cpuset.c
> +++ b/kernel/cgroup/cpuset.c
> @@ -296,17 +296,21 @@ void lockdep_assert_cpuset_lock_held(void)
>  	lockdep_assert_held(&cpuset_mutex);
>  }
> =20
> +static void wait_attach_done_lock(void) __acquires(&cpuset_mutex);
> +
>  /**
>   * cpuset_full_lock - Acquire full protection for cpuset modification
>   *
> - * Takes both CPU hotplug read lock (cpus_read_lock()) and cpuset mutex
> - * to safely modify cpuset data.
> + * Takes cpuset_top_mutex, the CPU hotplug read lock (cpus_read_lock())
> + * and cpuset_mutex, to safely modify cpuset data. Waits for an attach in
> + * progress before it takes cpuset_mutex, so that cpuset_attach() can re=
ly
> + * on what cpuset_can_attach() set up.
>   */
>  void cpuset_full_lock(void)
>  {
>  	mutex_lock(&cpuset_top_mutex);
>  	cpus_read_lock();
> -	mutex_lock(&cpuset_mutex);
> +	wait_attach_done_lock();
>  }
> =20
>  void cpuset_full_unlock(void)

[Severity: Low]
Should cpuset_full_lock() carry __acquires(&cpuset_top_mutex) and
__acquires(&cpuset_mutex), with matching __releases() annotations on
cpuset_full_unlock()?

cpuset_write_resmask() and cpuset_partition_write() now lock with
cpuset_full_lock() and unlock with cpuset_update_sd_hk_unlock(), which
declares __releases(&cpuset_mutex) and __releases(&cpuset_top_mutex).

Without matching annotations on cpuset_full_lock(), builds with
CONFIG_WARN_CONTEXT_ANALYSIS_ALL=3Dy emit lock imbalance warnings (or fail
under CONFIG_WERROR=3Dy) in both callers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797008330.gi=
t.mathieu.desnoyers@efficios.com?part=3D22
