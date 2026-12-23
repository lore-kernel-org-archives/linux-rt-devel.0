Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798027641;
	b=KZvH2oWmXHrhoBMrfAKbs8jVl3IWFQAMLUvMxt0wdevAMI1o1tL1LYWobjbBQ1fSP0X3
	 JY/5VZRMtywzabyIHxCMj0BFvE20PQ7alAA8izhn9pbp18r/TVN97sImE1xxDlJISdloQ
	 F3OD/KWknd0tdCdWQrLy5I7jrjJYWELODfVeA7untObh7GjInEL0Kwvl15Vs6cd3oDbfI
	 00K8LgVvIBx/e16Afdzh76pJY91n8Rjh5YyhnXC2rl/UJDdJNhcalZ3cKH++xIr+wu7NC
	 ZEUlAilwLcPw77rMP1cqkmR+SDOyR3q7DD6Ot/SOsB2cvkwOfGV9OSsltDYDbzgN4hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798027641;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yKzsT1JFTNb2GT2cVhUALcJ95oL9FiYBA25lYC4vIBw=;
	b=jaDCHtwJGwCKwz4JWwiR3KbG/wqOeLdZH26Q9gV2DfbI3PLSwUASLE43w6ZJAf9MnpiK
	 bkR0leXtp03g8VBr76xPhum77/Lb/bI84U02rHD05RVblfNYWuOR72ol7rnxjWwo93jb3
	 m/nwAt8rGJqUJEnlP5knh4EuxwHaadY3BzIIyr+RGZ8fImPKfCOc00WB0ReAiu4Vi9/ek
	 mFVXYa1DSI7Cw63CMbecjMWYpyK09oS/2unGv5jkWNmA2aIvmWpaPArJBJcNIigrbODll
	 vFsjh3x7lu/JKxQbj6YNM1E0c6szZ+lPQGyzdJIZrMoCOIfUNdxWyXigLwkkhDMvI5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ls/NURIR";
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4433606A31A
	for <linux-rt-devel@lists.linux.dev>; Wed, 23 Dec 2026 12:07:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4433606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ls/NURIR
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f76bb5e893so13119175ad.2
        for <linux-rt-devel@lists.linux.dev>; Wed, 23 Dec 2026 04:07:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798027640; x=1798632440; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yKzsT1JFTNb2GT2cVhUALcJ95oL9FiYBA25lYC4vIBw=;
        b=ls/NURIRhpPqIPFqNBl+Hwo5YG5uTTzIMtyUfOXoxweifrnyV2Zb0Xsnyh84hoQRNp
         doj/Sg4uhlZ0aXVgW8v3VPzehRATLXfDHE4wqybbhNCoHCUzJ6wCBDDgxuYR5kKX0Zhi
         tMrLG0N4CS8EZxoKlXYE6mu0anvD9OinGg2P9k5bWDL0JycLHBJpPLPPvz4RT11SSuy4
         mdju2djY9L9fK+ZdrGxnGJGUKPdFGrjLayS+1t/GgWwRgM4bnLXw85zmzvtl3lQ0jlAD
         PAGWqwsVFtvuXAoJvUrxx2Hro8U8GrYd5I1zDIxclRVOOZzSP6BD+wKy5K4iEkbeW9Ie
         AAmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798027640; x=1798632440;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yKzsT1JFTNb2GT2cVhUALcJ95oL9FiYBA25lYC4vIBw=;
        b=Sn+U/LNJ7/6DOOebfGfV3NU+etAxX2DwJQ3PJmhaHN/O+IT8qw4uYleFM5OIwjV8yz
         W0nFuy+tjUZUy3AHaAlpantEAB5E/4fbriL1PNp25GA1jihfOh1ZCLUFxa/IHzu539Rr
         UBSBE9UCFu8VhomrLw68pbC1ipCA+FKRPRnzK0q/qwy200FCGObJSWW5mkoMgQ/++/CL
         EP0qdriBe/Y/pvyeb9RD1sauya4lSIU93TcVgEY+GnIs8aZtdzsMUej7XqmTEtErDRsG
         y78scoX8rt0b8MQdVZzx+2fRgWbiEwUpegfuZXZLMciCVmyOGer528V4IhA/SiCCY7td
         jDJw==
X-Forwarded-Encrypted: i=1; AL+hErFbR6F7ExJETNDScFo5OMj/CU3xj/Q9Py9N1mDBfRKFthLSLyBSnQXNo0tHtwcqoL4cyVP+lxVgdRy/QSXWiA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFEzP7cz/2Pqo/yk2LbPzvCRnrUpgFizSYtnXdipH4w9thcbrs1
	Ar/DCMVahFtDUegrf6OfrnSYwAZmJkEiOBojON8PCuzTT5anD+QiZ1xt
X-Gm-Gg: AZFdTZeglUvG4iHpm/Vql3Yy1VSBLihyC0nLO1wBGYL0g07AT6EEEH8FbCUxDXLpeWz
	UCb8qrKaPNrgvXBhs+CTBkmty/DsYfqbX9wZNpAtFG7sKPLgew3K8hg9FevOfeCWQblpoDle9CT
	DPVKhVNw3ez/nzeOS1GmVst76ckeNf6uR3x3Sel8YFA8h1m2Df6mqYCCCnT0KV+aANSeDSPKAsO
	oXG5k42L5TvA/LI2RbIiPHh4UKyiwxmEYb1TLyVFXyt9tNzrVeTKn+GgBoaj+skS80x1s9RJjmE
	JqWqhaRHhiwdyO4V9GHjObGv97L63yGaDM8z6bg4IfhTHJNXVHozs942LswLI3lrC3miF5KcyOX
	D2UMie8cGNNrnpGgH3X31uA7rL1vF2aCMhX8YYZ3NsKNTAuvcaVpRMZZW3YbreMz3GB+zY5lzRe
	VMlbgZHpkpPhMir3x1vaygYfd9xYVHXXq7IfjIxsuMEXjeb7MrGGgbm7qO8a/KRN3f3uwnFSEac
	JXEGZ156Ckpd+VRkT7acDGJxMoi9+MAlOtgXMni2LSrH76R3eMOSCreg1yinUIe8Lj4+mJG+w20
	L4YLL5mNmloXkALMGW6d3bD4TWDVe1eKllwN7wYvLKkSmh8Yt5J/7wWekUe335QkIlhQ/7/wTGM
	5FAh3YSJNhzSKcrRT5bC0R1SxWb4=
X-Received: by 2002:a17:90b:390a:b0:3bb:9913:8d8c with SMTP id 98e67ed59e1d1-3bbbb6b90d8mr5150913a91.55.1798027639943;
        Wed, 23 Dec 2026 04:07:19 -0800 (PST)
Received: from li-1a3e774c-28e4-11b2-a85c-acc9f2883e29.ibm.com.com ([49.207.201.152])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb830e7970sm15982865a91.15.2026.12.23.04.07.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:07:18 -0800 (PST)
From: "Mukesh Kumar Chaurasiya (IBM)" <mkchauras@gmail.com>
To: maddy@linux.ibm.com,
	mpe@ellerman.id.au,
	npiggin@gmail.com,
	chleroy@kernel.org,
	ritesh.list@gmail.com,
	sshegde@linux.ibm.com,
	bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	mkchauras@gmail.com,
	msuchanek@suse.de,
	yeoreum.yun@arm.com,
	renzo@cs.unibo.it,
	mchauras@linux.ibm.com,
	bwiedemann@suse.de,
	agordeev@linux.ibm.com,
	sayalip@linux.ibm.com,
	frederic@kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-rt-devel@lists.linux.dev
Subject: [PATCH V4 0/2] powerpc: Support for generic TIF bits
Date: Wed, 23 Dec 2026 17:37:06 +0530
Message-ID: <20261223120708.1426612-1-mkchauras@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This series switches powerpc over to the generic thread_info flag layout
(HAVE_GENERIC_TIF_BITS).  powerpc already uses GENERIC_ENTRY, so the
generic entry code already handles the arch-independent TIF flags; the
only blocker was powerpc's private bit numbering, which conflicted with
include/asm-generic/thread_info_tif.h.

Patch 1 selects HAVE_GENERIC_TIF_BITS, includes the generic header from
asm/thread_info.h and renumbers the powerpc-private TIF bits to start at
bit 16, the range reserved for architecture use.  This unlocks:

  - CONFIG_HRTIMER_REARM_DEFERRED, which defers re-arming of the hrtimer
    interrupt to the interrupt return path via TIF_HRTIMER_REARM,
  - CONFIG_RSEQ_SLICE_EXTENSION and a dedicated TIF_RSEQ bit,
  - TIF_USER_RETURN_NOTIFY.

Patch 2 fixes an issue that enabling deferred hrtimer rearming exposes on
powerpc.  SPRN_DEC is level-triggered while negative on Book3S and
MPC8xx, and timer_interrupt() does not always write it (e.g. when
should_hard_irq_enable() is false).  Previously hrtimer_interrupt()
reprogrammed the decrementer before returning; with deferred rearming it
only sets TIF_HRTIMER_REARM.  SPRN_DEC can then stay negative until
interrupts are re-enabled on the exit path, causing a spurious nested
decrementer exception, extra cpu_base->lock acquisitions and, with
CONFIG_PREEMPTION, preemption ahead of rseq_grant_slice_extension().
The fix writes a positive value to the decrementer in timer_interrupt()
before running the clockevent handler.

Tested on powerpc (POWER11 pSeries CONFIG_RSEQ=y +
CONFIG_RSEQ_SLICE_EXTENSION=y + CONFIG_HRTIMER_REARM_DEFERRED=y):

  * tools/testing/selftests/rseq/ -- all tests pass (basic_test,
    param_test, basic_percpu_ops_test, syscall_errors_test,
    slice_test via run_timeslice_test.sh)
  * tools/testing/selftests/timers/hrtimer-rearm.sh -- deferred=1
    events observed; no new dmesg warnings
  * Boot and basic workload testing shows no regression

Changelog:
V3 -> V4:
 - Added patch 2 to keep SPRN_DEC positive across deferred hrtimer rearm
 - Used generic TIF_POLLING_NRFLAG
V3: https://lore.kernel.org/all/20261221125502.609880-1-mkchauras@gmail.com/

V2 -> V3:
 - Rebased to latest powerpc/next-test
V2: https://lore.kernel.org/all/20261027074710.129819-1-mkchauras@gmail.com/

V1 -> V2:
 - Commit message updated
V1: https://lore.kernel.org/all/20261021144453.232372-2-mkchauras@gmail.com/

Mukesh Kumar Chaurasiya (IBM) (2):
  powerpc: Support for generic TIF bits
  powerpc/time: Keep decrementer positive across deferred hrtimer rearm

 arch/powerpc/Kconfig                   |  1 +
 arch/powerpc/include/asm/thread_info.h | 41 +++++++-------------------
 arch/powerpc/kernel/time.c             | 39 ++++++++++++++++--------
 3 files changed, 38 insertions(+), 43 deletions(-)

-- 
2.56.1

