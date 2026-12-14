Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263019;
	b=KZbmqE4/MrvWoDbny2VJfYF9oeFN3ir93IcXk18buBN1GUtR7Qjgtvb8rxLfn5aoSeBL
	 L3DIkMJ3th/rGzpg3E96Ls36l3MnyLGG4CF+WhFfcLZgYv8W+gASJJeqFCOLT/p0LUj8/
	 vlzI8UKFvXkGk91cB/+yKFEJSRuZEwoDNEa6vfn+r+CuSEATv3e1qTZoK9/z1CQv6LI0h
	 29XG+HVPNopy6RYngDOM8vQO9vRVT7dbiIzgG88e2DwcUvk/axrjWR9daZFzf9gfsd7V4
	 J9ZwJEXWVnvyfvv4sHh9gznn5FwzyHLGplBShNo2bn5bL6+pupMrIiovUEKiBUh+Gkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263019;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mEkuRxwVKE+mZag+kx0uUQaLgpCYY2qQoVWkREZWSYw=;
	b=hL5B/73NFhVv5l4dJLWI8GJawuMcjRmziiSuOGUekGQrWrl/WqwUiLt1AzXmYQyKdcWM
	 vyhYbnMpHhD553z3r203mAtTU+EaQVvCUf950uTYt+Mx4hODaDKiDbW/mM9f6JI80ofBt
	 Wt/3fpIANRmeP70/57zF+fk/WSI6f5qUAwiB4IZmgZyarD/M+iLrxmh9C48kKTKXL8+nw
	 A20dq31iwb65e71Uw1rIS3gQAhqsUgr/EstZdjqMYVOT/W6hLed/YlfHjVFCyL0kNNmiZ
	 BQ0ZmmZy1ZizGvqHfbg7msm4J1ez9yREzVLbn+KCDdam+u3+iDAZyg6nviR9GAhfIvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V23L7CAh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE7E5606A31D;
	Mon, 14 Dec 2026 15:43:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V23L7CAh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B2AA1F00936;
	Mon, 14 Dec 2026 15:43:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797263018;
	bh=mEkuRxwVKE+mZag+kx0uUQaLgpCYY2qQoVWkREZWSYw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=V23L7CAh/1SO8boU26HRK5VfdONakFAl+K83GDYWnWtHauGwrpqvrsXQx0cW8sa8+
	 dVDMK4pIxMvNdoBb9xZxZyNcNCi9yBaMBxc87yxO70NkdkYn1iNG6q5Zx+ilkPKbgT
	 /vyqdO2laKsytmGOY8MrRY/kfySimg0G7RAWvwHQP3P8ZqJxFRaKqkH39oPubN/X+i
	 2gm3jlvn4snU54eIGb2eCjj2c2URGnikd3L4nKEYSD/PbkROhLU4oht4MmG1W2TVBF
	 GCAL8jKhgQSAFXGzzm/n4LM+a65v1r9NRQxfoU3pfUccmDogt5BT2uS6OAf9h878Al
	 TSa1+YcE6bT1A==
Message-ID: <sashiko-outbox-268909@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 20/58] selftests/sched: Test the root domain rebuild
 in deadline_bw_test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>
Cc: linux-rt-devel@lists.linux.dev, tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, linux-kernel@vger.kernel.org
In-Reply-To: <aaa2f53b002e852a74bb4c00d009379f11b3f35b.1797258820.git.mathieu.desnoyers@efficios.com>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <aaa2f53b002e852a74bb4c00d009379f11b3f35b.1797258820.git.mathieu.desnoyers@efficios.com>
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
Date: Mon, 14 Dec 2026 15:43:38 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] selftests/sched: hotplug_departed() 0-lag race and
  asymmetric-CPU failure
- [Low] selftests/sched: main() possible-CPU check skips suite over 1024
  CPUs
- [Low] selftests/sched: death_zombie_hotplug() omits mv_state[0] =3D -1
  on error
- [Low] selftests/sched: hotplug_sleepers() omits 0-lag wait on setup
  error
--

commit 64d8d71fc1ed3b2f7b70fc001b21ab6e6294aca5
Author: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>

selftests/sched: Test the root domain rebuild in deadline_bw_test

This commit adds eight test cases to deadline_bw_test covering root domain
rebuild accounting and sched_setaffinity() versus sched_setattr() races,
along with a possible-CPU limit check in main().

Link: https://github.com/jlelli/sched-deadline-tests

> diff --git a/tools/testing/selftests/sched/deadline/deadline_bw_test.c b/=
tools/testing/selftests/sched/deadline/deadline_bw_test.c
> index 3463364e9b460..e73c54c7f9811 100644
> --- a/tools/testing/selftests/sched/deadline/deadline_bw_test.c
> +++ b/tools/testing/selftests/sched/deadline/deadline_bw_test.c

[ ... ]

> +static int hotplug_sleepers(void)
> +{
> +	int base =3D probe(NULL), after, i, ret =3D KSFT_PASS;
> +	pid_t pid[4];
> +
> +	if (base < 0)
> +		return KSFT_FAIL;
> +	if (base < 22) {
> +		ksft_print_msg("needs room for 22 probe tasks\n");
> +		return KSFT_SKIP;
> +	}
> +	for (i =3D 0; i < 4; i++) {
> +		mv_state[0] =3D 0;
> +		pid[i] =3D mover(MV_ASLEEP, 30 * NSEC_PER_MSEC);
> +		if (pid[i] < 0 || child_up("a deadline sleeper", 0)) {
> +			while (i >=3D 0)
> +				reap(pid[i--]);
> +			return KSFT_FAIL;
> +		}
> +	}

[Severity: Low]
Should this error path wait for the reaped sleepers' 0-lag time before
returning?

If spawning a later sleeper fails, the already-started sleepers keep their
30% deadline bandwidth in the housekeeping root domain until their inactive
timers fire.  Because main() runs hp_cases[] back-to-back without rebuilding
the root domain, the immediately following hotplug_sleeper_switched() can
probe a skewed baseline or fail its initial CPU offline.  Adding
sleep_ns(3 * PERIOD) before returning would match the normal teardown and
hotplug_sleeper_switched()'s error path.

[ ... ]

> +	pid =3D mover(MV_THROTTLED, 40 * NSEC_PER_MSEC);
> +	if (pid < 0 || child_up("a departing deadline task", 0)) {
> +		reap(pid);
> +		return KSFT_FAIL;
> +	}
> +	sleep_ns(PERIOD / 2);
> +	/* Not asleep: its bandwidth stays until its 0-lag time. */
> +	if (set_other(pid))
> +		ret =3D KSFT_FAIL;
> +	cpu =3D task_cpu_of(pid);
> +	if (cpu < 0 || !cpu_hotpluggable(cpu)) {
> +		cpu_set_t set;
> +
> +		/* Out of the class now, the task can be pinned to hp_cpu. */
> +		cpu =3D hp_cpu;
> +		CPU_ZERO(&set);
> +		CPU_SET(cpu, &set);
> +		if (sched_setaffinity(pid, sizeof(set), &set))
> +			ret =3D KSFT_FAIL;
> +	}
> +	if (ret =3D=3D KSFT_PASS && cpu_online(cpu, 0)) {
> +		ksft_print_msg("offline of CPU %d refused\n", cpu);
> +		ret =3D KSFT_FAIL;
> +	}

[Severity: Medium]
Can hotplug_departed() silently pass without exercising the root domain
rebuild when CPU offline takes 50ms or more?

With a 100ms PERIOD and a 50ms sleep before set_other(), at most 50ms
remain until the task's 0-lag time.  CPU offline can easily exceed that,
letting the inactive timer release the departing bandwidth before the
rebuild occurs, with no elapsed-time check to skip as death_zombie_hotplug()
does with ZOMBIE_PERIOD.

Also, on asymmetric-capacity systems, base_off < 4 is only checked with
hp_cpu offline.  If the task runs on a higher-capacity hotpluggable CPU,
taking that CPU offline while the 40% departing bandwidth is still
accounted can fail with -EBUSY and report KSFT_FAIL instead of KSFT_SKIP.

[ ... ]

> +	mv_state[0] =3D 0;
> +	pid =3D fork_child("a deadline task that exits");
> +	if (!pid) {
> +		if (enter(cg_q, getpid()) || set_deadline(0, ZOMBIE_RUNTIME, ZOMBIE_PE=
RIOD))
> +			_exit(1);

[Severity: Low]
Should the child set mv_state[0] =3D -1 before _exit(1) here, as mover(),
sleeper_on(), and departed_owner() do?  Leaving mv_state[0] at 0 makes
child_up() stall for its full 5-second timeout and log "the task never
started" instead of failing immediately.

[ ... ]

> @@ -4909,13 +5702,26 @@ static int read_online(int **cpus, int iso)
> =20
>  int main(void)
>  {
> -	char buf[64];
> +	char buf[4096], *p;
>  	cpu_set_t set;
>  	int i, ext;
> =20
>  	ksft_print_header();
>  	if (geteuid())
>  		ksft_exit_skip("needs root\n");
> +	/*
> +	 * The test uses cpu_set_t, of CPU_SETSIZE CPUs. With more possible
> +	 * CPUs, sched_getaffinity() fails with EINVAL and CPU_SET() drops
> +	 * the CPUs beyond. The last number of the file is the highest CPU.
> +	 */
> +	if (read_file("/sys/devices/system/cpu/possible", buf, sizeof(buf)) ||
> +	    strlen(buf) >=3D sizeof(buf) - 1)
> +		ksft_exit_fail_msg("the possible CPUs cannot be read\n");
> +	for (p =3D buf + strlen(buf); p > buf && p[-1] !=3D '-' && p[-1] !=3D '=
,'; p--)
> +		;
> +	if (atoi(p) >=3D CPU_SETSIZE)
> +		ksft_exit_skip("CPU %d is possible: a cpu_set_t holds %d CPUs\n",
> +			       atoi(p), CPU_SETSIZE);

[Severity: Low]
Does this possible-CPU check need to skip the entire suite on systems with
1024 or more possible CPUs?

Before this patch, deadline_bw_test only called sched_setaffinity(), whose
get_user_cpu_mask() accepts masks smaller than cpumask_size(), so all 47
existing tests ran when possible CPUs reached 1024 and online CPUs stayed
below it.  Only the new sched_getaffinity() calls in sleeper_on() and
affinity_vs_setattr() hit the nr_cpu_ids check, and deadline_rebuild_test.c
already avoids the fixed CPU_SETSIZE limit with CPU_ALLOC().

Additionally, this behavioral change is not mentioned in the commit
message, and buf is 4096 bytes here while read_online() uses a 65536-byte
buffer for sysfs CPU lists.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797258819.gi=
t.mathieu.desnoyers@efficios.com?part=3D20
