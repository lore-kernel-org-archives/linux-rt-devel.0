Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797301820;
	b=uJkY5kYnytOMDCjOfwncsEWZ15keH7Irs8FTflRkwKK39QMijfM4XPiLh+/Q8wAi7u2L
	 xqz18Ty3Tt6/ERYaUK/0tT40SdKZmbXyrwrFN2aQpJ1roGPl0kwH385K1dGxUhfCICgRv
	 PnwArTGnqAwM9EAQdYuqXwvLmd30RDRKj0KmJ5gqAMl0RS/QA2pZZ5QeGuTB05Au7kOMw
	 IslXzPnvBqb16snExU4htLlhOVKews++pesxKAOJHaUTl7BiOE/h+UfrzUQG/36GAEggK
	 8QW+ju9ReGIyKDdYHE4f+3bHF0k0PA5ghL09Ybb7GL5khfl+XXVF4cD59zKEeaDdVDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797301820;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Reply-To:
	 Date:Message-ID;
	bh=3Xbqi4jQ/Rjr7TzIK81u7HxRmandQ5f7RzEoaUHfl9I=;
	b=KOacJP5SRhebYgUvR4REPFHW84nJeAKAqb/fZqpkcSi1a6nesy8RWMisQFkbUgkHV7Hg
	 1CN6jMyiI5MGCjG7MAx2FX0zxLFZwdFxV7Tg/vlyODx6dutf05hcIFo3BEyaFpq8DnMv3
	 2qG7JVDGw9gIgFTYhINpt1Sp9X1uk4oF/TM+q67m0+l5XOhzwrrkncZNZwcwSV9mYK/Oo
	 dwmr1B2vUfwLKXVZtCB13kSaicO2tGVA/HlvWHUrYI4HpE5vkgLBavnZPtpRwkc9c0YY4
	 XYDXg3J5t/mIY0x79u+mZwSS8k8tXKqu5ioZm+o0RMyKF/eVouGdQ7EGj57+/WJiO5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=c98iB53+;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47F68606A31D
	for <linux-rt-devel@lists.linux.dev>; Tue, 15 Dec 2026 02:30:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47F68606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=c98iB53+
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38a18d15c4cso295635eec.1
        for <linux-rt-devel@lists.linux.dev>; Mon, 14 Dec 2026 18:30:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1797301819; x=1797906619; darn=lists.linux.dev;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3Xbqi4jQ/Rjr7TzIK81u7HxRmandQ5f7RzEoaUHfl9I=;
        b=c98iB53+WJgGnhuB4/3cFKhLfMB7nGA0ftuVtbivLZcGxNbde9sOCzFWuXJmbtRri1
         rhAl5p5sJfp4Fls+mjSflL5U5beGlWpkgQNwJalZbu6kaO3MJZQfhFmC1rofgM5798dm
         XKpcvxHEuccpVkYTWxf6sLqMvLaen4+vr6sXFgvJ8ZbaJkQbYQmW2BzRhXz/I+yS27r2
         9xS6lSi1XzENveKEGrV9rsL1DYs+aDbQCunZ+8a5uArDpoUOqv5lGxFXPDwTvh2Qdzgl
         R3VA33uJk7/IMASGqf0CrhmQ+OdmcWC6GrYPON7VgTD3bNyrmSpBvPg12ZNLgRUEAZjH
         e4Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797301819; x=1797906619;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3Xbqi4jQ/Rjr7TzIK81u7HxRmandQ5f7RzEoaUHfl9I=;
        b=FHpvIi+m4FGNpH6A4HGBgSmXCKu40+PGwLMAxY3EhD2NG/m7ra+clYUehMR049PUhA
         c/+ndd5RuIKAqXumpDQ4KL9czXVhE8IYNa0KZKzQtzqgmfIy9xT5z6Tyx1BJTsCpNhUo
         UZ1I18Ovo4MNp+vm3OEA5AnEe4NXDp97sLTIgU3E66Lt9FEjX8VsdnwRN0t5aOfWcwWp
         OYFzY2BViugPcHFv79Nqkfd4wCyHmP1yvRaPoSb3kqmzXmk7d1E2823fF6d8ItIs2EWD
         o9ZhnOZAcRSkRiXXJxByWhNyqhFCsHUJ8zud7QFxSK9quoVn4ciHyWepRPohNH7wWw4T
         XH/A==
X-Gm-Message-State: AB4q+uFYX9dE1AAXIXCtbUO7vmWToVqwOM73r9j0Kbga2icGUcfBlS4l
	JywgTui70XhxbeqjH/cWScOeUblI+PvPU78H/94CGhT+Umvsw5j5yOBYf3hE5KC3CfY=
X-Gm-Gg: AZFdTZcPeIezAYiOuY1b5kSmWFTkL0ZJOATZaMzRPlyMfJYnBYomZX4jNOwis/eIAI2
	m2fEdzQJ5T9b6dOXF0GmlMyP/vom/fW1D03iXMG1QUKEJ+6EgP50+/o4Rk4pDUuUq4QrNb31mWG
	OAY5sr7YtYSBqoh50WlpkpA76CxFfY2hokErS71ImQ4uKqeqYVeuOikCGvBG5o9+WG1v6a+TESt
	adjCAjMzoeSlnaiwW/+XHZ5mz1H43Kq4X/oKk5Dp3/YeYLv/AjQPmgDl6daiJlAgbMm3B4Fs3KA
	1Snrgc3mEC4akoVh5P2jB/BQjDDpz+TPxRZNFouUnuhO7T9nF+urTbTlybtuYsd34MNMZXijGPW
	kj+kd80MLXUNmitIZF6Fy4r+mjtHxMGn6ItryF5RRv3MNQSj9bvgtUYx7HgFBF0V2MvnvkRy99R
	SGxW2jskXmFHuWJ1DfQAX1eFDzK+KHCbOGFqLZOu5K+uUbJ6pq10dpsuKe8aNhTHwS1kJ0FoGm2
	8cHy8aDXtrKqw0hm574zyBGY09XOxadTnCcO2PklhS8fM5vOihjYbqdkeZ4mqcREXW6FJzOZiwd
	EtiTQwP31EKWx+PmEfpYL9FNNLZBcVH8ikDhCy7syoo=
X-Received: by 2002:a05:7300:2146:b0:387:2fe5:907b with SMTP id 5a478bee46e88-38a40b6a3d7mr902338eec.21.1797301819238;
        Mon, 14 Dec 2026 18:30:19 -0800 (PST)
Received: from 9d4d863af3b0 ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419c9fa2sm1342464eec.9.2026.12.14.18.30.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 18:30:18 -0800 (PST)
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
 64d7a2edab0e232661d9941db3f16aa3f49cae63
From: KernelCI bot <bot@kernelci.org>
To: kernelci-results@groups.io
Cc: linux-rt-devel@lists.linux.dev
Reply-To: kernelci@lists.linux.dev
Date: Tue, 15 Dec 2026 02:30:18 -0000
Message-ID: <179730181817.229305.1064269342325451223@9d4d863af3b0>



Hello,

Status summary for stable-rt/v5.10-rt

Dashboard:
https://d.kernelci.org/c/stable-rt/v5.10-rt/64d7a2edab0e232661d9941db3f16aa3f49cae63/

giturl: https://git.kernel.org/pub/scm/linux/kernel/git/rt/linux-stable-rt.git
branch: v5.10-rt
commit hash: 64d7a2edab0e232661d9941db3f16aa3f49cae63
origin: maestro
test start time: 2026-12-14 18:13:30.684000+00:00

Builds:	   25 ✅    0 ❌    0 ⚠️
Boots: 	   23 ✅    0 ❌    0 ⚠️
Tests: 	 1911 ✅  120 ❌  324 ⚠️

### POSSIBLE REGRESSIONS
    
Hardware: rk3399-rock-pi-4b
  > Config: defconfig+preempt_rt
    - Architecture/compiler: arm64/gcc-14
      - rt-tests.rt-migrate-test
      last run: https://d.kernelci.org/test/maestro:6b206eb61849c4b8721c370d
      history:  > ✅  > ❌  > ❌  
            
      - rt-tests.rt-migrate-test.rt-migrate-test
      last run: https://d.kernelci.org/test/maestro:6b2074341849c4b8721c86a7
      history:  > ✅  > ❌  > ❌  
            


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
