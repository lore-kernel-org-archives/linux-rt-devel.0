Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263305;
	b=XaON1QI2s3ZHBLIf/LqF2picXjdOFFFOXwMu0OtlDlSZDRTS4SrCub06wDIm0I3RzVrt
	 SEAPEGLc7G418OdBiGCBSbhDAtNzvL92gPL4lCaoNK9Ez2dfRysvM71NZ6NdbMUHAGKmR
	 Jco/GoQ+nhGKSRsryVFmOajuF6Cpe+VEhQYyXIgHAUpI6Hqgu9U5r2+LYBGPV2cEMiixR
	 ILXqE4McvHX+VhBkhmUPxb6JVlTqZgpWX93ANSnx9c5dCJaDdNLMPqlsX6puPt8gucegD
	 bZiNK7qwHUcSe1kputGw5CtGTCeUDbKmJXI13Oi42fWfHJroo79+MHGgpqKKtFEDq6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263305;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ianq92WsLsKI7OWlo0tUwkAnVJSpi6Dlvf0v3Sh6mkE=;
	b=RpBcig5/72Whv1IEjM50cUPHeGLxcnLMqLMnobqTic/ECN5Z7v62ByG5eGKMiQp9RVH5
	 AKizHZJ19po3g68kCeqHnkQ3Q4bHn3WwkSQAHTzqAgnoRqTKF7BRgGbyYEL9cmzWbpWSP
	 6DzPXHB2VBmwh41bksdySPfyxjjTe+yLSOwgSAn00gbOuC1q1BB4tiTbedv70zyYot8fq
	 xUkt/Rj4tZ69r8fRKPX2qZunfNJUtR6EbKPc5wvfIXq8VWHchc2cLWB428okpX7E8f1t2
	 4qeozlu4I2dCOUQ2icqQi/spGfkZkI28Wa2G96EYE1zwrxdA8wwt3w9Qwwvuake2yEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZTN0oyOV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2051606A31D;
	Mon, 14 Dec 2026 15:48:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZTN0oyOV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11EB61F01564;
	Mon, 14 Dec 2026 15:48:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797263305;
	bh=Ianq92WsLsKI7OWlo0tUwkAnVJSpi6Dlvf0v3Sh6mkE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZTN0oyOVkLZl/1IGmcX+ZhDmoch++GibyvGRmQ94d6sMYRQKgpBnHiVutOGQ7Ds0p
	 yJc3vV+4Bmw05mNOP3sP4I7SigLDhAUtMKjq9shF1kjKWnKK79ZTLvFPdxYcFCGxVx
	 UQ5cUlke96dNIdYfSHewH8m2EmlxpY9PLIm3s4x1u1ww5yKTA/alp2CxW7pRLoT1ct
	 UAAXeCSzJJ50BiNa//DtmhNq3nNgRrU1MwoBQG14+H5zhwwjSm72pjzKazH7ETTany
	 9SGZSbU5+4Fzfp7SNA4LQPxk9mUNgSlzInXDoH4cLTbC5J3cLOvGLV3LAE25HmjhlX
	 aXAeXMAa0lKIA==
Message-ID: <sashiko-outbox-268923@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 22/58] cgroup/cpuset: Wait for an attach before
 rebuilding the sched domains
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <ba33d270a3c06d84aa1e677cd1a3c148c1a4b39c.1797258820.git.mathieu.desnoyers@efficios.com>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <ba33d270a3c06d84aa1e677cd1a3c148c1a4b39c.1797258820.git.mathieu.desnoyers@efficios.com>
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
Date: Mon, 14 Dec 2026 15:48:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] cgroup/cpuset: missing context-analysis annotations on
  cpuset_full_lock()
--

commit e44c023ea331fea9ea350924576dba87504828e0
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

cgroup/cpuset: Wait for an attach before rebuilding the sched domains

This patch makes rebuild_sched_domains_cpuslocked() and cpuset_full_lock()
wait for any in-progress task attach via wait_attach_done_lock(), and
switches cpuset_write_resmask() and cpuset_partition_write() to call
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

cpuset_write_resmask() and cpuset_partition_write() now call
cpuset_full_lock() instead of locking cpuset_top_mutex and calling
wait_attach_done_lock() directly.  Both still unlock through
cpuset_update_sd_hk_unlock(), which carries __releases() for both mutexes.

Under CONFIG_WARN_CONTEXT_ANALYSIS_ALL=3Dy, Clang's -Wthread-safety check
sees both callers release locks they did not statically acquire and
reports lock imbalance warnings (or fails the build with CONFIG_WERROR=3Dy).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797258819.gi=
t.mathieu.desnoyers@efficios.com?part=3D22
