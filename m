Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796697054;
	b=kzTBow29LF6jUiakuUF3hH+qsDv9VNiLT3eP1UHd9ExV7PyLAo18uLrxAybr+cJi4oXG
	 RCr9gQ3+ZKaSIYViLDGR7Qy89dXs/Cgl25pfjrhcelq5rrBFHfSihbVDZ6sHkY/elT/9a
	 U+tfWkzOqurTmNdMueFz5WIxMPb0uXv3ydA36BGj5/LNcMVe4WH5N1zp2+kwGzqtrjESq
	 z32ZaaBiQYm0x738pllj5hqHEVY/4XKOaHU0QR5kwZorAliq+cAKpSA6dUKp4aB4bdoTD
	 +YWXvIYmwHdeoiBJobC+/Sq3yhhITvw8PB8ygFjPmTgjLrh0O081cjsB8dPZM2Jik7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796697054;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Reply-To:
	 Date:Message-ID;
	bh=08MU2tLfSb2DP0v+wNI7aj+lR3cOph3GzMWCFs+kLko=;
	b=fl1Qz4wZyDIbo9TaV5JR2ACahaEv2uWcTgbWd5KRRwa8kIKqiIBuz4vO9xk9lyO3irac
	 Sco2mxtJhk4ID8XVOv8wcVNe9yI0WhsHOJRIbQsDk+9UlvUJSaUgC5Xt6dy8+/tPI17lM
	 bX5SyyUl1hv9PtZ768hABo8U+9QJQFDfQW1TpjyI5olpUomGKMHA0cm5w/rjYA2XHetlH
	 f97aZvBC8bjibdhf6BPCcQpIbAOU01Q3StYkeUX8ixOYcldlusMZ6GXylyarfXivBPZno
	 129oUwrYknGRSNw7JeAp4Lxgote2zcXF6guit8/I9mdpuLmmsElonhjtOdVb6e1iSVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=hFRhWuct;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71207606A32F
	for <linux-rt-devel@lists.linux.dev>; Tue,  8 Dec 2026 02:30:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71207606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=hFRhWuct
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3869f03af6aso600082eec.1
        for <linux-rt-devel@lists.linux.dev>; Mon, 07 Dec 2026 18:30:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1796697053; x=1797301853; darn=lists.linux.dev;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=08MU2tLfSb2DP0v+wNI7aj+lR3cOph3GzMWCFs+kLko=;
        b=hFRhWuctt5OeAzZ3v5Ez+KpQfEmOmQTdhe7IvnvG/Z4S5Qopkb7v4c9veldJwsXpTp
         1YCYd1d2/ANPqVcr8KgDH5A1s6lXT6qh7uK/fiPTjHVQYe7wbcSb6dYv+5wn7i0HJDds
         yzlZjMT3fFxM8lorZAedQ+3XHoLNf05+Yj/3F39pd4QLPCYPyZj9mH7N5CXe+mcyVxm7
         RdtcjghAA3Le/yWYNOMgvBZDyfglK5txTqt4RAh4eJ98w7iapNRICbS84k8oxRnoglRm
         gVf3lmaGqgEHuWp5utyEAgBZIPPN1L+2yfANy8pkdlAg836N8PwNwIkpll+K6/dcgfEw
         x3BQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796697053; x=1797301853;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=08MU2tLfSb2DP0v+wNI7aj+lR3cOph3GzMWCFs+kLko=;
        b=vDiUmuZYCswIwBNnrUEAr78AO288weglzaWyT72fRbjO8h8cmiQ6cg6ER2EJr0OwzL
         +AuIiQotxAqN3/J4OgW9++IrV82heXgdmC0i7fFn8l3flhPN0B/+f8mKQ8Nk+9DGBU4t
         CppxCEvosJmAaB59X/Qr4KHQ4itBEJoiMl8bS9ZRYZ8dH9Nl+SCgy6ltAgLjDHoilKu9
         fH8cAeWSJVwZWemU8vY+RTLglxZ5rYt1wcUx3yfKc5Vzz4sxX22rVKDTKI67G33mj0wL
         3nyajligEN2oupqCXURF8ELtnJfGxE1k+mvOEPoLyDa8KVy/Fzq+2nXnJcY5/Na08Mwy
         xvpA==
X-Gm-Message-State: APuU4Z8wk+85YsUhJywgLXgYTGbNDnshogLbf186KALB7ptgqmT5m/1z
	AU5w5mSHoSJbS/wq+SeRfsr2hCoB/FHXm9Uwj1z3VhzLWEYfKsBZ8fRbeumfHHky20NG498Sdv5
	hS3t0
X-Gm-Gg: AZFdTZef9AC9ZZEmoAVQh8dYQwVSkWxxogHAmFGwWvckVGFULo0btdThgQctnRpJKDj
	y8aFc4MmiVO/rRoHz/W6OcE4VCRoc+iMe81uXGFL7VAs8P9TwMLNwJaBAoaRZWoqtIrJIpdFwjO
	InC09c3LeYpocypyYnfTp/P3GJAu+pdmbk8y/LAXAbBWejrEQDnOqB6DbzMsh/sCcPzjGV+nK0W
	Ae6LX77R8g3bIJMQ4V1Xelus8XDXVKyeoxB+0QsM5qrrdKct1WIno1h7PhLk5WHc5+52rnuxMJP
	SGkVIpV3/YCZv6KBaHbenC8h1bOMsrX/VyB58REOvI7b0nUqae29vpD1m9lP//HLEzB3hhvHq22
	5TeIzjMjc0SLfdyMjmgQH13juSddi17kKaUv6vCdxvyYPo07IUM4JTTkQKVkh8+0d8zYzLIvA36
	OxcETjupyFdOKOVbMXR2YP9f3cF/7ZGh7So5DgSh19nu5yy+qz+KrjLVpC1tHzw9U5hqk5PEhad
	mk1kb82ypJJmgDwVHMfoulGaJkvd+WbQaxkija/HOtVW8U8kg/I4lBJLgiZtaga7it3Y0p+3t2K
	73qc2XSn+bb8UfRUgMk0iQ==
X-Received: by 2002:a05:693c:87c3:20b0:36c:a3ae:936e with SMTP id 5a478bee46e88-389abec31eemr1261008eec.5.1796697053323;
        Mon, 07 Dec 2026 18:30:53 -0800 (PST)
Received: from 52d83ede7c60 ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207ac8csm52293122eec.2.2026.12.07.18.30.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:30:52 -0800 (PST)
Content-Type: text/plain; charset="utf-8"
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
Subject: [STATUS] stable-rt/v5.15-rt-next -
 bd7f1ebcb59fae8fdc6e8b966c645c2ab0aaded6
From: KernelCI bot <bot@kernelci.org>
To: kernelci-results@groups.io
Cc: linux-rt-devel@lists.linux.dev
Reply-To: kernelci@lists.linux.dev
Date: Tue, 08 Dec 2026 02:30:52 -0000
Message-ID: <179669705250.774863.9125163998941440313@52d83ede7c60>



Hello,

Status summary for stable-rt/v5.15-rt-next

Dashboard:
https://d.kernelci.org/c/stable-rt/v5.15-rt-next/bd7f1ebcb59fae8fdc6e8b966c645c2ab0aaded6/

giturl: https://git.kernel.org/pub/scm/linux/kernel/git/rt/linux-stable-rt.git
branch: v5.15-rt-next
commit hash: bd7f1ebcb59fae8fdc6e8b966c645c2ab0aaded6
origin: maestro
test start time: 2026-12-07 14:09:37.063000+00:00

Builds:	   25 ✅    0 ❌    0 ⚠️
Boots: 	   26 ✅    0 ❌    0 ⚠️
Tests: 	 2488 ✅  123 ❌  134 ⚠️

### POSSIBLE REGRESSIONS
    
Hardware: rk3399-rock-pi-4b
  > Config: defconfig+preempt_rt
    - Architecture/compiler: arm64/gcc-14
      - rt-tests.rt-migrate-test
      last run: https://d.kernelci.org/test/maestro:6b16dec41849c4b872c12919
      history:  > ✅  > ❌  
            
      - rt-tests.rt-migrate-test.rt-migrate-test
      last run: https://d.kernelci.org/test/maestro:6b16e1c41849c4b872c149e1
      history:  > ✅  > ❌  
            


### FIXED REGRESSIONS

  No fixed regressions observed.


### UNSTABLE TESTS

  No unstable tests observed.


Sent every day if there were changes in the past 24 hours.
Legend: ✅ PASS   ❌ FAIL  ⚠️ INCONCLUSIVE

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
