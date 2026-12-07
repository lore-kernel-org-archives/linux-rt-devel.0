Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681872;
	b=YTlRHkGzDTamBh+6wNwtvN+nTXLh3LNXtURPdDLSKJBSbMdrDgyxO0LfAvExwrKZ1LmH
	 UVZ9oI58VD7Pqz1rz+3QSuW/iIR8IF2R+HjAh+gWA95+3Jtj6Z08m+R/dEw4TJWbVFAub
	 vroam/0SANF1SQcEpOlVyx2kOrf7A6KWzTi2BJqmp5+iHnF7DAP1KVu354vYYn0btJwy0
	 S3BKtKmo0q4SW2b2pPuJ9WY30JIRtjZnyCCIaThWUsXrfat+X3eVAFlFAERYfx1dk7qZu
	 EnO4v4M8wlG539UDNjFqm2SOxU32j/sDn+rmXCDuqgeyOn1YveOR+raAX/mENxhlN9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=eE4Z0FrfL3vTlzAkszagWKViMzDUIVER2tSg3yLRHBw=;
	b=jk93vPuwIHasoN34xTkKQe8ERRl8YXAy2Xh1HT3/xTlYxQ25BgNQBQhN7jOUbnq3z4ez
	 sMNnYoU6LcgVCnSQ2b++yo/4L3evIZ2ISinIcdbXa3ngL60foyMw+U+0O16/XF78x+1AZ
	 JrV1ExNXwSjSvkv2VbJs9Ye3FM78YEs54Na4Z7n5ioAKmhoCoQCC+CNNqZPwqxm8EH4eU
	 o8+iBElcoIkDifuFmusP9zahBA0yTqf/gm+e/e9SHr5JYL7xTn/gScMpzV868J2eu3nF6
	 SRxWWv6O7p2DtNCLJX8c2s407OiJsO49Oxip+fed6qGAyVGhb4bXtrGN4JgYfZgbPWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="EN/ck56+";
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCE28606A31D
	for <linux-rt-devel@lists.linux.dev>; Mon,  7 Dec 2026 22:17:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCE28606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EN/ck56+
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b41f4ca1bfso3737502a91.1
        for <linux-rt-devel@lists.linux.dev>; Mon, 07 Dec 2026 14:17:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796681871; x=1797286671; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=eE4Z0FrfL3vTlzAkszagWKViMzDUIVER2tSg3yLRHBw=;
        b=EN/ck56+M6Gk14MOKxkIFhQBrc8iWkC2h3a5LkJBibw94r+yvO2oNOlLvE9TIoDpLq
         LDAS1y1v3OVUYFdLgzg5WbjdG+JQvZJgUI8gFAouxcjw04DtFEbVlY74PwgRqkvHsgWV
         9x6gzuK1dJgPgYAE3vJokUSzJNkiFRvy1Rhx/i2DwKcRpeHGZMqEus/7g4kXPQFlILE2
         Iz9k7fJbtMNwn4sFVBxCbG5lkNJBF2cpYZfBbHSSCLgEfP7XYa1JGMJdqKqn7VJ3OwQd
         hY7s895pUj6oadpw6/jsP/aYyvwjA/PHv7uEzAnaXymdKMR67xDvtD613mINeSV1Zm//
         vcOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681871; x=1797286671;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eE4Z0FrfL3vTlzAkszagWKViMzDUIVER2tSg3yLRHBw=;
        b=rzYNmrkw7JpESRKhLD6DpqIUzAxqihmS1cCRi3TAK6RYfBG6hlNGVjasyRKpnQZl2O
         8kzPgXzv7gQWVg/A0JBq70oHpWTAC4Y0RgUhKYLscIh31jsVPQSgVTKjncqSBlHboPa0
         CPOx6D00GCFZnTzoQfCdbs5/sUHhneDDwQYU2auAiczO0erfDqjNqP8xdSTPkjbAfDFF
         xOVyisPRF4eL3gUoV1bCasetpeu2R7BEVPC/V/vxON7B+zdKk5ZnYQPZOQ2chE7475lG
         aHBLlMsXMIUGxsBJiODZTynQPzvwnfbs09Ht+2b/HtvcJMzNaJW89FNEN7UBnsZdFnzm
         Zo6g==
X-Forwarded-Encrypted: i=1; AL+hErE32pf7N5cCcLqYzRVWFYNxiMfsjJAM/Vz13dwRt9uHL24egz8AEDZDmOCU51UYyp1bkPCJpLGO9FBNKBDu0A==@lists.linux.dev
X-Gm-Message-State: AB4q+uHJzgN8JYd+Lm7M8Ff+av3KCeJqVNCdy+BJMPvY3QAvIZ2xVL5h
	ZmfrgonqGlqJ/WUo551bXVs+KF26PL58Zi1gN+C+8pxDn5+i8RN39BN2JOlv6VlpfoeChsCYDe6
	CPBDFYw==
X-Received: from pjwt1.prod.google.com ([2002:a17:90a:d141:b0:3b0:944b:61fe])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:248e:b0:3b7:e5d2:6378
 with SMTP id 98e67ed59e1d1-3b7e5d264fcmr3845023a91.29.1796681870979; Mon, 07
 Dec 2026 14:17:50 -0800 (PST)
Date: Mon,  7 Dec 2026 14:11:32 -0800
In-Reply-To: <20261105020104.2507083-1-dwmw2@infradead.org>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261105020104.2507083-1-dwmw2@infradead.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <179668083789.57053.17425982831334596424.b4-ty@b4>
Subject: Re: [PATCH v2 00/20] KVM: Use atomic SRCU for gfn-to-pfn cache,
 reinstate guest mode for x86 nesting
From: Sean Christopherson <seanjc@google.com>
To: Sean Christopherson <seanjc@google.com>, kvm@vger.kernel.org, 
	David Woodhouse <dwmw2@infradead.org>
Cc: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	rcu@vger.kernel.org, linux-rt-devel@lists.linux.dev, 
	Paolo Bonzini <pbonzini@redhat.com>, Paul Durrant <paul@xen.org>, 
	Vitaly Kuznetsov <vkuznets@redhat.com>, Fred Griffoul <fgriffo@amazon.co.uk>, 
	"Paul E . McKenney" <paulmck@kernel.org>, Kunwu Chan <kunwu.chan@linux.dev>, 
	Kunwu Chan <kunwu.chan@gmail.com>, 
	syzbot+208f7f3e5f59c11aeb90@syzkaller.appspotmail.com, 
	David Woodhouse <dwmw@amazon.co.uk>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Thu, 05 Nov 2026 02:00:42 +0000, David Woodhouse wrote:
> From: David Woodhouse <dwmw@amazon.co.uk>
>=20
> Based on v7.4-rc1 (kvm/next doesn't have the atomic SRCU flavour yet),
> this series:
>=20
>  =E2=80=A2 Converts the GPC to use atomic SRCU, ditching the rwlock which=
 was a
>    scaling and latency problem, and which PREEMPT_RT hated because it
>    turned the rwlock into a sleeping lock=C2=B9.
>=20
> [...]

Applied the selftest fix to kvm-x86 selftests (it was actively problematic =
for
my test environment, I just never mustered up the will to debug).  I'm hopi=
ng
to get to the atomic SRCU stuff next week.  If all of the AI datacenters go
offline, I'll definitely get to it next week. :-D

[07/20] KVM: selftests: Actually deactivate the HVA-based shared_info cache=
 in xen_shinfo_test
        https://github.com/kvm-x86/linux/commit/91ae78e7232a

--
https://github.com/kvm-x86/linux/tree/next
