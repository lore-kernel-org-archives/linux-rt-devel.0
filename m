Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869855;
	b=jIYierRw4fIQUbqly1NvJZ9SWXCNPmbgHPgvCvzTDeNXktWIuho1MFqh5c/lClspQHuK
	 ZPRTT84X/9YOPTJ9soHYTkgnPUt1Jcxcgh9rStfg857m8X/tvngIvBBYD1y5fzeJc5OEG
	 VBURYZ7dkvToaD4y9iZANIt0IJqFJvkpPyu2LZPsdv7bPSYMZv7AEBUHKOo/NNwSDbBBf
	 myFqwqjIfSNfFu+6KRckUuUWqbc82zEoM04o8FF9CSzuVF4hU5w/wQ0uuDjM3i4gvvyGh
	 +ipH97fbK2wwOM7JUsw5Wbzwu1mEr64nERnJ0bY3QqHqSZ+uTv7vfRDqrM3MeQvu23A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869855;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Reply-To:
	 Date:Message-ID;
	bh=MOxI8xDikyoReqd4bpzTxNYSrsXZpmYQcTKy9+/mXbU=;
	b=ScEJWSYQbPCP6N1NMm9inNnt3L4zv0hOXD0Mn352TxJx9awnQ6YAGiYsmJkiuG0+91Ti
	 pFw91g8zrhqwRqphIUbZhFcEvROtsY0UF4l5y1RA7uXgdpB5zLIQfyXTVQv2cWkn5+8gW
	 zJRC/UB0a0zoKtFDGy8tyaXsvganz3vhNqtloUvSBn48FPD7bQDejPcAo9xUUXnEbUPKm
	 GQrGdmC9dkpoHpDpkWooRNU36+nMUH5+V+h5bE8as+H8JXHcPxFKljH7uFHxITOQLZy43
	 TS4uihcfJgJROoXDb00pn3bUwzhtdJXHVD/63UCt0ZVcZ2cHjNxu2Mi/G3GausD+GnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=bLdNt9vj;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD7D2606A31D
	for <linux-rt-devel@lists.linux.dev>; Thu, 10 Dec 2026 02:30:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD7D2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=bLdNt9vj
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-3282db206d3so363907eec.0
        for <linux-rt-devel@lists.linux.dev>; Wed, 09 Dec 2026 18:30:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1796869854; x=1797474654; darn=lists.linux.dev;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MOxI8xDikyoReqd4bpzTxNYSrsXZpmYQcTKy9+/mXbU=;
        b=bLdNt9vjhSRuGEyGC0jUuWlB03bGRmwxzSmaeDXC0aXS2S4ATwPoc4bxxUta4udsNr
         X9GjbylERYOUxKLs3BFjwhDxXe0tT938aQBjIL8/YnmBahNjV3dIM6I2G77vvr23LVvx
         Cime0FrWHmCp17Kjw3bhll0E7nGiYdCSSlMiBjdiZ8Jb4dLw6ZWMEwuSv5jVhgt8PLYH
         0vimhS6rUqG1rqHGEEqa+2uVI5WVOoHd0SexieUitZd78Ls48sYxXX0pV9wT5kYDYYV5
         /5L8n2Dw4PbSQWXZcxpvhvql4oUFXP/j+me+eSEUeh+C/jQaemm6rfOw39JqBoAb9X0P
         zJrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796869854; x=1797474654;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MOxI8xDikyoReqd4bpzTxNYSrsXZpmYQcTKy9+/mXbU=;
        b=DQurVSybvC90Fl6FYXUlFteho0B7N0se3ZLxZ3S7PJWOL9KUqnwuPw2v996RxLxGTv
         BnRQSpXTit6zbIVr0NWgpvOE8ksglQwJ0ICwosihwX1fnTKsanT14wG+MeX8xtxgxYVE
         v4nsTjMPU5Asc9okcO9wiv5XJhaBKVWBzZ2xyGyEef8eExGg43uWw1lkQgxkUuA4PIB0
         hjhrqukFYHf2G99i9f37PTkYInB5QNJBQlZ1Zb7m49C1tpKMK6S2k/qvrdOdtkCYNyBt
         uo4hHRZRRGLgUdj1fjpd9IMH+KDvUFE14yLTFvf7C9LUNvGeME8wmKMQEZG2Hj8BOtr6
         1KpQ==
X-Gm-Message-State: AB4q+uFnWbDVAt29fCTK4cfhAWT8fHtdV6VFI3GrIGlVINqmKhEDMF8E
	iD2kTN1FChHL3hU6j/ZgwrcIPz8Uv+qt64Rt5fbIOtl0twcfe2006zxNfdKfgrOIR5g=
X-Gm-Gg: AZFdTZfoyvBQxkqEq0zySHuqW4JXYAfFGgT/DzQwL/lXksoaJx2l2W/Lj4DIEwNP04D
	YnUtiSVMth4U+Ml/5y+RefS+m6e3+3+vtMd5Csl3ff1HLuSDOYbAjpLPr3kdHiIauzrKrB62VbY
	eg193UBfLTSug/PR6F1Xkp+JNAFC8GzvrmSu0SvRJ/VGGssUEYVBkFuFl/o8v8qOje83Y4an/Bq
	Su6H39TpwhUHCK98EmKWUqkInL2IvrHUZ5xZg7m/ockczfRebHzDRMZ8UTcyKNnTFwd0NRo0MsX
	4sBiB2tDv7DNwIE8Gp+qb9BKeWbueY5Jc8UZZPsYS53LTqCbzFup55TEtaC4JxyiccJF1cJ/Q2l
	EOqFOBsjrDUCy4YGAj8Qkq22aA1x8lkPp7MC3+FiXZaRqPDWcO5pRcfqwzC6DxE80ws5Ig8EK8Y
	FzqpMIeKLEQyag+wDRLoQlXbeOEFkcjipzD4OqQNfr5xPzjc87bSdMhLFuRJoKz3A4ARdnwm1wf
	Fiy5W+eoiadlaIghEyocmDTHtTTVbXVp7bsn28TdkjA5+kWRcD8EnJfMWjvvhIbTV0Gb/zGiIjP
	qNk5whyaje7+1lF2kBeq6A==
X-Received: by 2002:a05:7300:c4c1:b0:387:4fda:8134 with SMTP id 5a478bee46e88-389bc3b8ed4mr4790756eec.39.1796869853643;
        Wed, 09 Dec 2026 18:30:53 -0800 (PST)
Received: from 87d7d9e895fb ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef24cbcsm14443635eec.5.2026.12.09.18.30.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:30:53 -0800 (PST)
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
Subject: [STATUS] stable-rt/v5.15-rt -
 de72facd9b71a2293f800f871fa7a0871d315663
From: KernelCI bot <bot@kernelci.org>
To: kernelci-results@groups.io
Cc: linux-rt-devel@lists.linux.dev
Reply-To: kernelci@lists.linux.dev
Date: Thu, 10 Dec 2026 02:30:53 -0000
Message-ID: <179686985281.12637.13680903875664879300@87d7d9e895fb>



Hello,

Status summary for stable-rt/v5.15-rt

Dashboard:
https://d.kernelci.org/c/stable-rt/v5.15-rt/de72facd9b71a2293f800f871fa7a0871d315663/

giturl: https://git.kernel.org/pub/scm/linux/kernel/git/rt/linux-stable-rt.git
branch: v5.15-rt
commit hash: de72facd9b71a2293f800f871fa7a0871d315663
origin: maestro
test start time: 2026-12-09 01:30:10.904000+00:00

Builds:	   25 ✅    0 ❌    0 ⚠️
Boots: 	   28 ✅    0 ❌    0 ⚠️
Tests: 	 2086 ✅  121 ❌  125 ⚠️

### POSSIBLE REGRESSIONS
    
Hardware: rk3399-rock-pi-4b
  > Config: defconfig+preempt_rt
    - Architecture/compiler: arm64/gcc-14
      - rt-tests.rt-migrate-test
      last run: https://d.kernelci.org/test/maestro:6b18b9d41849c4b872d5b777
      history:  > ✅  > ❌  
            
      - rt-tests.rt-migrate-test.rt-migrate-test
      last run: https://d.kernelci.org/test/maestro:6b18bc911849c4b872d5e2e8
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
