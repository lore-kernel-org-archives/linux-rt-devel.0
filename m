Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869820;
	b=yi6yHT3svvbnk5uLsGPSJZQmwGbVMzWMgBS4oqCdgJvisfvJxDEjZ1TPcF3KipH3Me4z
	 BltDFPgtH9s3cu4quBtVLkxdK/cPLgYxXWto1wE45ocmjf/H5534CoWs4Z0tBDNh4J1LA
	 rSPswCBSKljZ1knnIyUOwWDH+0zY0Bib/YlQM0g/F7+ga+cKBNlDCONaN2JUZZSF8jzj+
	 L5djgTBBCKeorMsanxAC9nDlvSIXLNoS6CJ6fZ3+AQOFphs7yPPCuKoKN6sel06nxCPwC
	 S/72Umk07YTiIzFcrliTsu2oMJw+IcDC3Ve2wE1KQdsEUt19Q0RLbnXl+YYzsf0xjhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869820;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Reply-To:
	 Date:Message-ID;
	bh=fNFiSWgVRpWYgS5bUto4VgYvSEiMj0QnRF26MyJbBu8=;
	b=P/LvnEc2l7G6aDl50eYk4iuU9iWHb36Memg090bATs5YS1L+BrBZ0sKBOZ4f7T4ihQ/x
	 ynv0AQnvcXPEmyuKcSJ/g3k3II0vM2Krr5dYZwADeJZraa9fnWpim9hhDbHrzuY2PZPtK
	 k5doj+mkI6BxBGAUsOHzJ0dTsOahhwXUcNM/oDYtTu3SW1xO4wMyLqPIgjGZgUBcwuoXz
	 gqGzGNoxYJrbgWRsDXP3q54KPTEoTZD4oSszZdC5lp1uM2sUMsPrPI3GAqY05SyWdXXNz
	 SNoGdgMY10wVThrQ4bktCDl48LHCcqYrREkpVpvd2KWGB6383lvLxRfuD0CnSSGXHNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=KaQLWAV1;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1BEC606A690
	for <linux-rt-devel@lists.linux.dev>; Thu, 10 Dec 2026 02:30:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1BEC606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=KaQLWAV1
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38190551625so2540935eec.1
        for <linux-rt-devel@lists.linux.dev>; Wed, 09 Dec 2026 18:30:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1796869819; x=1797474619; darn=lists.linux.dev;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fNFiSWgVRpWYgS5bUto4VgYvSEiMj0QnRF26MyJbBu8=;
        b=KaQLWAV1PfQsOCA+PN/Q5owryXloshOMSMnp6mqFKuP8/SScDGXaIwQCuKDCX92GyY
         GdhisM7+Pcw7IDKooKD4DRFB7QKltvdOj5FPlNrntmTBhBgZ3CliTz9rLPXB3XIpTUA3
         8gtnR+d2nK8plxJy/qs2hCKf7ZnPihC3sU4MK9Q5hBKxkNMZuU2S1iug56lMBHvJAAlD
         w2WhZiwSzV0At05Bd8v0fhi/tTKU1466a5sJgQzJHkhynsLuqm0AQi6F+ixsG2+kPlBp
         wBMz1KVfikkmIa0HXkVnwj7t06K6hDN3DXEOQQs8KgLjjoiAHobwgPZJEB2yytedZkOU
         bNMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796869819; x=1797474619;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fNFiSWgVRpWYgS5bUto4VgYvSEiMj0QnRF26MyJbBu8=;
        b=FMgCjRK47OqPXULzznE6vx10TbLaMOPEmhhYmyMHD1rCAWf6k5x5w6xMFKlP6rpIOk
         coGvUt1XyZgUuAuv7xSJdOLVs4R2h62/JObYU8fB3iRQyy+liroXfh5hzQ6Lbb05T1Nb
         LJ7p38iWFPDTYDcpoS60Tk9bMF2jH/+LDHZhR+dBtTk5jbfeFmyTIIXQCGtfHYUgSIAz
         bxRweNg9rKvx/iLfvSv42U3DERZQg1AOcBdm4W1IjU9tCpmqdDR0xYRBvZo3OfU6+g7w
         RHj7u1wcug0qR+3SE9TFQmH9KgHMmkX95XUZ6RkXjAnu3f7j/iWNf4gGMRp1xhPtGGtN
         wixg==
X-Gm-Message-State: AB4q+uHLPCsNS1im9UcPYEZ0KtLw7/XMp0ZEpujFvgpDEZCJBMwnBe8x
	cYvh+05rIfuUGhn9/b01y//NHEmNbjWvYtYeH8cL9Hn556Fv4LMn1P0B/xOt7C/3I2CH6u9Wbz9
	DMldR
X-Gm-Gg: AZFdTZfxubmmE9y9KCTl2rlm3ZSeg72GwKn0v3cmVCRW9mCZ8zI/rdydy+jN0GjAAfA
	NpADdHgJ307TWxFxkQFR1VQGClAdetBEtBpku4DYpflj5J9z+CcWhyh4i2B8Jr205sBDwuZd0M1
	ShvKRZSNGo00L/So5uli8hoakVlH7nOryIhyQsAiInH0apjNK582ZtK14UnTjRpfv5UTtc0c8rr
	XGv/M/4Rm6Kp3Ep6c4pQopIhmj2a7Ov2Fj/JkcR5cEzick1s33Y8HD0BsdGuIdclcRej8FjD3L2
	X5qjLemUdSTh7T+EFxqmm2iO3xLxRmiTG8/MWPBMY3yIgimViWMD+8RPbHcRcY/FlHLfQeB6mAa
	70EwL9YIbg/I2jlZsRFf3J8pWQcjBtiIxlGQm7nTdYTfsDDK1qVaYx/z4BGLg1Jovif1W+yDZZj
	4pRnOV7Eg8ShlAZ4qW/QH9iz3kkkpNcMXNuMs2cE2zGeJcja1s1IW2JadZ9U0a1nNRnjn6N071p
	JZzy5DEjlzh+9waPnFZX1wquFrk5cAZm6AcK1qJJWrq6IqBgsDUh2X00F0Dc0PtH1CEQOaAZe3r
	aby/ex7+a13FONPcuEw+yg==
X-Received: by 2002:a05:693c:8942:20b0:386:1e2e:ce0a with SMTP id 5a478bee46e88-389bc5b8a46mr4534031eec.27.1796869818796;
        Wed, 09 Dec 2026 18:30:18 -0800 (PST)
Received: from 87d7d9e895fb ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befa229dsm14676021eec.17.2026.12.09.18.30.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:30:18 -0800 (PST)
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
Subject: [STATUS] stable-rt/v5.10-rt -
 7e969ba4cf2e31d3b9651215b29b633c785fdd63
From: KernelCI bot <bot@kernelci.org>
To: kernelci-results@groups.io
Cc: linux-rt-devel@lists.linux.dev
Reply-To: kernelci@lists.linux.dev
Date: Thu, 10 Dec 2026 02:30:18 -0000
Message-ID: <179686981796.12637.7390867985764378115@87d7d9e895fb>



Hello,

Status summary for stable-rt/v5.10-rt

Dashboard:
https://d.kernelci.org/c/stable-rt/v5.10-rt/7e969ba4cf2e31d3b9651215b29b633c785fdd63/

giturl: https://git.kernel.org/pub/scm/linux/kernel/git/rt/linux-stable-rt.git
branch: v5.10-rt
commit hash: 7e969ba4cf2e31d3b9651215b29b633c785fdd63
origin: maestro
test start time: 2026-12-09 12:52:51.957000+00:00

Builds:	   25 ✅    0 ❌    0 ⚠️
Boots: 	   26 ✅    0 ❌    0 ⚠️
Tests: 	 4116 ✅  318 ❌ 1566 ⚠️

### POSSIBLE REGRESSIONS
    
Hardware: rk3399-rock-pi-4b
  > Config: defconfig+preempt_rt
    - Architecture/compiler: arm64/gcc-14
      - rt-tests.rt-migrate-test
      last run: https://d.kernelci.org/test/maestro:6b195bb41849c4b872d9b397
      history:  > ✅  > ❌  
            
      - rt-tests.rt-migrate-test.rt-migrate-test
      last run: https://d.kernelci.org/test/maestro:6b195f441849c4b872d9f0a3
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
