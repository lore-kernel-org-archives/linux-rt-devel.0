Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869821;
	b=mcm613CPXdjHWwIGy2g9JkEtFebmudvkw+XDgspLEBF3NXI7mlTUcnvMbQb70DsPvZxm
	 l3ZAJUd2q2sIQCyQ6vqSx0aSK3dvzrmqi4zgR0VLwRBjnF6NM5SSUZSlLwUJSAi5HTwrC
	 3jvZF7JNO2d53i4G+qA08dRimKau5+pz/3wcVNzX7p3ciXGiAqrqoOXoRR7BKsIDEbaPF
	 fo0ZLlUtc20mfGZHGp6V463SxWqtwuZntRrR0NUR0t8Qqb0Q+QuKkA/nvgsF9BnstKPa9
	 pmBbBIJH6DehXEl+knI8J5PcEmB4dwpF6W2sV7GcB7NEYaBkBFGIBeYGilUIEAlxUKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Reply-To:
	 Date:Message-ID;
	bh=VNDgJFNRFvF3f3Kb6TIkdMEonVP6fg/OaiCfbGQtQf0=;
	b=QLqXw+KQNGZGMtvtch3VRfW9eKZJFvNXn+OXU0QIDQLlT2JFNXFZt5KpDmV4Y0mr+pbE
	 oVLMBfm9YArboIz0aKHNWmTjqchS4osgYxJUMjclcEzDl3C2yHxlVvtIdSs8QjCwA3+Rr
	 iC0x9qIZcOh5M5SmRmtoix26jte51oSivygw7/ab1ANZtSSj8LxxessoYy/xEpvtNiDBL
	 ncnrUOB1uQHEbMkjqB34XsvlGifz8h4HiYO7D07W78WqNxkChTvQC/hdrwS9fmaNAEVlG
	 HwKUDfILeJKLefluO/cok4p7Xd39dnhfrnf8ZF8Wipvui+1O33MXjmR4ytF9CbCysGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=RJyDk673;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69827606A6A5
	for <linux-rt-devel@lists.linux.dev>; Thu, 10 Dec 2026 02:30:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69827606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=RJyDk673
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-385c497bf94so3524528eec.1
        for <linux-rt-devel@lists.linux.dev>; Wed, 09 Dec 2026 18:30:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1796869821; x=1797474621; darn=lists.linux.dev;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VNDgJFNRFvF3f3Kb6TIkdMEonVP6fg/OaiCfbGQtQf0=;
        b=RJyDk673IgTYXUCDvf2MMBNlfvILNLp/vKlOrtstGG1SRP7dHxB5EiGamUtEHoWCeA
         bi/XM5FXq9bDF+RpJjXn8gZrIU8PSwtw3crwGuS3pYe8rNlAKQcUM0htbh50dy6p6tEl
         FsAaunT19TVBOYvOYBNxX21MclQT3HCPKy1paolTUtAr2NULfJX7DuUwuhrix7D1dD/o
         nPnfwHDoR345cxbdZhCHl/f8EHQX16u5MfmwWBnPk9kkXEP5VCGca/O4Ojd8xdnMgC7w
         JKCh/8Tdnl3j3PzPlMzWcmAW+lkWiRRJYNkNpRRuz+Z6/93t66XH83utGDAydJx0PaE5
         fAwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796869821; x=1797474621;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VNDgJFNRFvF3f3Kb6TIkdMEonVP6fg/OaiCfbGQtQf0=;
        b=lJ7KVxqPDjEfJgzxZnm52ionEIeXHQ3p6OX/C42FWsvmEmfMOhZCgOl9RYFDgUa7lq
         FKa38pc5fmTwTQ6y0inxQSW4Ah6/uy1A/i0PZJddieopZeukxyPG5FWYVqkT9VpwS9dt
         Zs3hOCG3U379MAhOywioCNI/Jzww8dNFigiEEe0M77qyNwlNRzc89Yxa/XLNV88lzSyb
         7YAR0F5V4GT4pjFHTMwb7i7nPBGHsNJzvJ0cPGAGoMZHuyN0KWybAA5kBgu1apnJ96KX
         xhyhMnBpO9Ci61ZoygqDn51Bk2gcIcVzcupOMlHeJuIqrBgBRQF5Ha+kIlmcwI8GvO9H
         DKTw==
X-Gm-Message-State: AB4q+uHroRZxRNAnfs/qE2T2V66RXrV4ZKiqdqKHVfEMmsCH0A/psLOn
	NN16TZwmE1LQr/WdLqd6J8ukQKLlPHjG6iAbiCfwdhNGtnE0VF5kwmalprx2q2orcb4y5NSg88Q
	NTOQw
X-Gm-Gg: AZFdTZfmPf+3T+olW85prMII0oWBTEHcwVn/nczs7g96MS2cOdhIRddgkbNM8Jp3yJ6
	XzvapJp0iYXhfrcsQIfW970vOihDftt2KzEnCieEOL3/TBuz+SiC4jvyy0wvF76mo/7aNVLgZld
	MQ+rgwDTk0NQ7TG38Ds9gaNvni800PEdgnCnhwky+s6NczCHTYX9KvbJndJD/zZoDrNhKzVwTdP
	inXtWO8l3VrjeHHzw5eKlrauB3xmOz9tt8bNgfKUYjFo561HBRCVvZ59QTaicQl/xvesl97bIgR
	poIZ2wADfOkAMIkheyx7S9L154MLSXFfi/AZbDAdTvm0lBxdqSXIA3q73G1y3Dq7aGXwAzMyOuj
	ZfMlTsK6Yydtm9vm9kL+k4Wqr1BVB0sl6KR1R5NQQ+rtfWzwQ7VP44uVCoHLUNaA8gvUUG42VsX
	i9zeSK/PH3x+m2DL17NfxjXlDRuMtiB5+Z76gKVGlHk/rvV6dH+q1THIsFu7/cWOlw23LYR0Tm+
	aCk2O4a3XlJKHErxXepaXGnmi4X17oOJxZ8W6666h2hNudFMhp74Flyj0vhIcPDJa64Qf3S5fG5
	xDtt1T2VkCGJe+I/9y+yeA==
X-Received: by 2002:a05:693c:6312:b0:369:fbc1:89c2 with SMTP id 5a478bee46e88-389bc4fc8bfmr4814470eec.8.1796869820568;
        Wed, 09 Dec 2026 18:30:20 -0800 (PST)
Received: from 87d7d9e895fb ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef23cdbsm12372052eec.4.2026.12.09.18.30.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:30:20 -0800 (PST)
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
Subject: [STATUS] stable-rt/v5.10-rt-next -
 994e2129e3c2221dda1b44a529b00d0ab42ad4a6
From: KernelCI bot <bot@kernelci.org>
To: kernelci-results@groups.io
Cc: linux-rt-devel@lists.linux.dev
Reply-To: kernelci@lists.linux.dev
Date: Thu, 10 Dec 2026 02:30:19 -0000
Message-ID: <179686981959.12637.14946139061541196848@87d7d9e895fb>



Hello,

Status summary for stable-rt/v5.10-rt-next

Dashboard:
https://d.kernelci.org/c/stable-rt/v5.10-rt-next/994e2129e3c2221dda1b44a529b00d0ab42ad4a6/

giturl: https://git.kernel.org/pub/scm/linux/kernel/git/rt/linux-stable-rt.git
branch: v5.10-rt-next
commit hash: 994e2129e3c2221dda1b44a529b00d0ab42ad4a6
origin: maestro
test start time: 2026-12-09 12:52:52.414000+00:00

Builds:	   25 ✅    0 ❌    0 ⚠️
Boots: 	   28 ✅    0 ❌    0 ⚠️
Tests: 	 1841 ✅  120 ❌  290 ⚠️

### POSSIBLE REGRESSIONS
    
Hardware: meson-g12b-a311d-khadas-vim3
  > Config: defconfig+preempt_rt
    - Architecture/compiler: arm64/gcc-14
      - rt-tests.rt-migrate-test
      last run: https://d.kernelci.org/test/maestro:6b1970b41849c4b872da69a0
      history:  > ✅  > ✅  > ❌  
            
      - rt-tests.rt-migrate-test.rt-migrate-test
      last run: https://d.kernelci.org/test/maestro:6b1971301849c4b872da983f
      history:  > ✅  > ✅  > ❌  
            


### FIXED REGRESSIONS
    
Hardware: rk3399-rock-pi-4b
  > Config: defconfig+preempt_rt
    - Architecture/compiler: arm64/gcc-14
      - rt-tests.rt-migrate-test
      last run: https://d.kernelci.org/test/maestro:6b1970b71849c4b872da69b8
      history:  > ❌  > ✅  > ✅  
            
      - rt-tests.rt-migrate-test.rt-migrate-test
      last run: https://d.kernelci.org/test/maestro:6b1973bd1849c4b872da9eb7
      history:  > ❌  > ✅  > ✅  
            


### UNSTABLE TESTS

  No unstable tests observed.


Sent every day if there were changes in the past 24 hours.
Legend: ✅ PASS   ❌ FAIL  ⚠️ INCONCLUSIVE

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
