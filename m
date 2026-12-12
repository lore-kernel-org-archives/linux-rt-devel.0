Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065491;
	b=M5md2m9kfAcNBX24wA1FwKEKFxSp3mg/4jvnQZqLFkD1esgrX0KC7dBprVOMtI19Q8un
	 X8A2WaD+hE2RftUauO+3MdD84dZY8hkZyNycHrSEBXVyboi51LiJI7mvZt2+Fn3lZcmMT
	 KrOpJt+MDwMB4MMbV5gcD+Kw1wFYFpc0J8SGj/K90l1PCmmIqHJNwFxNMJlw8QcLn8/kk
	 RKwUTYIr0COEdniXzvMdU1cOBtVWvKZdvrGIssTXPLyGK2IF+JmuNIMT/Fkj4wd0Y/Xus
	 W9iYUYYtgFfoEhsRIeoWvxEFzjab//6iyG9aondlSJi7oxzAqfrI5SNAWtSBzt5iq6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065491;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LkxkbbMt58oTYcQqV1pNmcgH30TTi6+268PrrY7gNCs=;
	b=I2FErgyYLk4T39keSqgWFk5IQnJ0SV1daeB5Lx2/46Ul8EYw+B26t8J3jQKsb54FnQX1
	 XwvnB/d7AtH7vCnGm0mqHqhtrb5ox/njH9kZ41oXhuy5Rc2dyusKu35ANUnKc/41RqDHj
	 wxPQtELSGgAVvDTalW84VVw43aVOsudyxvqxIjcg0NdVJ8aHiYHXnWTJksXA4De+whoZq
	 jzlOY24xY2Y/22hoYBuHRPF2rxfX1LzJh/fJFDOeXCJZROKL24Zo4d1oU5Zdp9m+YJvRT
	 ww6F0QmL7KZGvRWbcIRFYpeMSg1+jhuGFUP0vzCN8xUieTLD6QcwcBu98phlAD/Zzng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qnsvObqS;
	arc=none smtp.remote-ip=74.125.227.132
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00418606A329
	for <linux-rt-devel@lists.linux.dev>; Sat, 12 Dec 2026 08:51:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00418606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qnsvObqS
Received: by mail-pj2-f4.google.com with SMTP id 98e67ed59e1d1-3b426133d98so583384a91.1
        for <linux-rt-devel@lists.linux.dev>; Sat, 12 Dec 2026 00:51:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797065490; x=1797670290; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LkxkbbMt58oTYcQqV1pNmcgH30TTi6+268PrrY7gNCs=;
        b=qnsvObqStSG+nBfcnis7rxhuBZNs8jH9smbRbfwR39SxwVQ4LvMSotyjtGANbV4kpu
         9ACx3Q18ika0etUmo1wMxIqp0/tC4P0/VQaoF+Sa3DzF6K4ijig3FIBHks/crxMCYQJ/
         MisNWQyIVH4x/8/15Lb4AACyTkfwpb1WqZ8N6GGl1GCT0cTXF6OzcqtCtTjmLluqadJ6
         nm0Jr/MlSFE/E4Rl3PoHQYN/PeeDehsJ26k8s1Ta2N95u8BUJpcJC4pViiOxj2J5JA2H
         JDJjydq+UQmi7gA5ZwSN7LM3N5m9KfRsUQFQF1x9Tvg7+28t4QaGJJ7CayzfcVebICui
         P2Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797065490; x=1797670290;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LkxkbbMt58oTYcQqV1pNmcgH30TTi6+268PrrY7gNCs=;
        b=GhjhGo6rLcyUneVjloZ1GpscAFITjZIhTHtp/yLSdYGC4IU/gwe37UocB4u4bqWTpc
         R4Rjfau4DbK8WFEuMg+hVP8toAlVkiRI4DwG1duchpbzouo67rJmo7wc/uSFZ1JIwbET
         kfmWxFNWM8HmF7FqbbxAJf9ZxUiCIQr6ONHMEJXOwYU730D7A8UB0bE2oHYJdSmM6YVN
         qi0sF9ZB2oM94dnoV4fCytMqARbjcOVQDYM27Jyl5t/hKKsSFIA6rCyy8U3p2vmeapBV
         ohsVW+6BK239/ueix+dCfcfL3lcCVvp6W0OvNnt1wZocuTjK0LWO31iB5Ps1S7Y4Y7wq
         ZSjA==
X-Forwarded-Encrypted: i=1; AL+hErEu73RgPPvoTV08i3r/SPAH+8Do0bbjm8jQtBZQ8SKB9gbv+xbk8fgYqRqdWZvEyPyzAcudWv6BL/QcJSYqrA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGAsuxIwqHdrLkKb3w/gjrxyDEwOy1ipC6cTc+udvBt9C3/R3hu
	lDFzhdWDhqm0u2RkNlimkMfvI03dfhKeMB70NnJkMiaSUP4I2yvLclNs
X-Gm-Gg: AZFdTZdkB0Va7fYHL+Ehs+rsoqpkP4b7GWtgl5n6Qg4rZXt/XXNjqDE4ZK1dkNfCynH
	wiHGWXC5/b78s7TeOrzqbzvCKlQfV5NQaZ3Gb99zqArYGLk6aFU0KX1qm3EebmOPF+NVNRt9Z5R
	pppmXeGSf3GzaVcAmRYAVPNoMy9BkiHXgCK8AXnowqO7d5vKK5wmX+mfofDayiZQOn4fjCwtLpX
	4NgdQTSQzhvLV+LvAngLdG4Jjdj+J0R16f9F0/eTa6aq/VOo046VUVi+EuGKIRmeywsQSoyMX3S
	Jy7pilhR1Dc8nGt5MIPZ4Vk2fpLTQp164z+EQl2fwLZimpOVlkgvMk/+U4r2zTM1ygSD0VajH2T
	hV+CdEJvuuY2/G4FSiZhaQSjuPoAkTEMxOPRXh4fXl33e5++bijtHkM/KHLnZCN2maZSQpUazdq
	+VEHDHtLk9NSla2vsdNuFQmRXy1gqJ8cHpUXlufQ26Y+QuNU7Mzukd2svaHL9yuaZOmatzLNHl/
	b8bsHI5Gi90a0Ny0gbxdcrC5OcZXM51L/g5N6wxO5YZl87D1jkXIaZbbdYLa2R2rdJO1hFNVkhh
	IiFB8up7Iutx1u+obPLzcNV91f7SwrjUrJ2nXQpt2qEl2hdeyPN3m+F+ckZg5w==
X-Received: by 2002:a17:90b:3f8f:b0:3b1:64d3:f308 with SMTP id 98e67ed59e1d1-3b8ea02d948mr223665a91.43.1797065490313;
        Sat, 12 Dec 2026 00:51:30 -0800 (PST)
Received: from shan-YTG-XXX.. ([23.151.104.235])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4ad4943ffsm1806125ad.6.2026.12.12.00.51.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 00:51:30 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-kernel@vger.kernel.org
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-rt-devel@lists.linux.dev,
	mfd@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH 0/3] Hi6421v600: Make IRQ chip access RT safe
Date: Sat, 12 Dec 2026 16:51:15 +0800
Message-ID: <20261212085118.67875-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The Hi6421v600 PMIC IRQ chip callbacks run with the genirq interrupt
descriptor raw spinlock held.  A static-analysis report identified the
driver's private spinlock in that context, but source inspection shows
that the private lock is only the outermost problem: the parent regmap
and the Hisilicon SPMI controller also use sleeping spinlock_t locks on
PREEMPT_RT.

Convert the SPMI controller transfer lock to a raw spinlock, select a
raw lock for the PMIC's fast-io regmap, and replace the redundant
private driver lock in the IRQ chip with regmap_update_bits().  The
patches are ordered so the bus becomes atomic-safe before the regmap,
and the regmap becomes atomic-safe before the child IRQ chip relies on
it.

Base commit: c283b6cbdd9c ("Merge tag 'char-misc-7.4-rc7' of
git://git.kernel.org/pub/scm/linux/kernel/git/gregkh/char-misc")

ShanShanZhang (3):
  spmi: hisi-spmi-controller: Use raw spinlock
  mfd: hi6421-spmi-pmic: Use raw spinlock for regmap
  misc: hi6421v600-irq: Use regmap update bits

 drivers/mfd/hi6421-spmi-pmic.c      |  3 ++-
 drivers/misc/hi6421v600-irq.c       | 32 ++++-------------------------
 drivers/spmi/hisi-spmi-controller.c | 12 +++++------
 3 files changed, 12 insertions(+), 35 deletions(-)

-- 
2.43.0
