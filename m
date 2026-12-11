Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796968743;
	b=XWLg09ruFykSCI1AypDkPlrnpvIf2Sv5BYvAEXK9XDLJQiDGLRrwLLH+32sczZl3DOJz
	 1E3uMgxXFxlhx0qMR1dKD4WZ7N4m4bSk9ZxOM5LUff1bc/5gvbbJi458aDnnepiIOChYu
	 eF/B6hrYBd3QzVCvCYW/KbBEkBUgPcZRt1xPOiRKq8CCv+JCVJECBgb3CAn+R3eesogem
	 iSWdM40RBebSxW4PQ9FxmKWhkm+xw9zHwVEkO8TcfHqbR+/ETlanNL6Y9rpZZVUbtuyXc
	 m00BHb11Rmsj7GgbjAmIUHeYZfNDl/1IvuVJTQmM1jfJJBTYRErPEKkSaZFAu4vRbrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796968743;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=1gUo9NoTf+rbTK+IEDk798+i2u2QZ0eMhsUrm6BKTWc=;
	b=L2uNCrBuHy4kK2xA28TfFcgMEtK1CGg5NQUzWj0EUwT+NZfWhFsPJQdxqXjR/0x736c7
	 76mxmg28p97XPfTWzNSAON6FlmZ2H0QC4AZkotFaACokC4tZji8HZf4e0CgvgpvXXM15r
	 FnUOCE+SAMoF32pUWiv6VOMIyH1lcP+EuyCcUhIbcSDAUdM/oi6S4TqCT7NBPhrS+mMK7
	 NKhrBC0gXM5+oTGvZ/HcMpnkhcNRiVpYjz2uqhGaIILiMPA5e3NESKTDe2Xf10AfMWR6n
	 MOcujBKVxI75yiuVuAnjJgA/jcEQAjmy5wOKJpN7DEDf0yn7ypEnRvfsmVr6SnOhd8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=si2fj6Vr;
	arc=none smtp.remote-ip=74.125.227.130
Received: from mail-pj2-f2.google.com (mail-pj2-f2.google.com [74.125.227.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6DBC606A327
	for <linux-rt-devel@lists.linux.dev>; Fri, 11 Dec 2026 05:59:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6DBC606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=si2fj6Vr
Received: by mail-pj2-f2.google.com with SMTP id d9443c01a7336-2f45440bab6so1130065ad.0
        for <linux-rt-devel@lists.linux.dev>; Thu, 10 Dec 2026 21:59:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796968742; x=1797573542; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1gUo9NoTf+rbTK+IEDk798+i2u2QZ0eMhsUrm6BKTWc=;
        b=si2fj6Vr5bWveuH9Ti2W1cNpc5q7gqsSXZErAmlpfQLByWnpXdL5SeoTYrFSY8s0YA
         flQP1fsPbit0HGuwvISn8tpvsaM2UeEZPLlrMxcY7AioadXXbJKBG9jsvBLLXnIASbC7
         1+Hot9eCjhCthI5H8o3X7UanzHSXgAOstKB4lYrs/l/dsMEp39msxs0tCNZITpaUeJjA
         rx2Nklob1bj0EqpsepNha+WyoZaDHuukvC5eKuS32rTrX1/sPQL5UZW4N8u9ivdfe2gG
         q58ujB5rVBg+02XM6h79seT0Jh6zBlO7L2yfvwU4Uc5QkuILZ4DFYzP0p9a0xMMVbWWX
         iAVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796968742; x=1797573542;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1gUo9NoTf+rbTK+IEDk798+i2u2QZ0eMhsUrm6BKTWc=;
        b=AbQuXiZmJLpdY/JUuUBzVXBk+RoWMELpg7VZYyhcbuARb9BU6XUqD7Ckpl+A3wYGO+
         4jQRuBwttAbyVjdxfRIfDNTRlUHsF6+B32e3P+6/u8oqd9It+u6j8wxUBpxpieltHl4v
         b/XVP+nTyTnDQ4Rhx9MjUf+vqec3hyRZEFvyF3um5rw5/JbQI7yQTVtZFTbU8tZTagD9
         9ZymxxmttFLIht70yxTdVY/fhRCeTv1fDjTNncTMVFbjy+QquvlA0N7+Epjx1nn3mqOB
         vH53ifjASWvfsiU9/NAokkk+gPb/WWqo5GwY+d9AkWKwA70uotkJ3Br4XW69V3fC2Fvi
         o/ag==
X-Forwarded-Encrypted: i=1; AL+hErE1tzai5s5sKmhs2bxSQLadi9Ocu0uE8xODZJmBvqV2OqWMh9C1FLjBBBabZcZJHtGAPCZbMNqxV3QPVkQFeQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGhnT4j3ZrkGPLuNHc0nMzpyJPk8oW2e6JrpMRo+Gwim/wbrxd5
	zZwwY0EVtKaw89ivG2rIX24U477oXnNyqz3Sh46490V2FJx+VJ9HbrH1
X-Gm-Gg: AZFdTZelxgK1Dz4xXd/Ip+P+lxy+du+hqu7gIBT0wPdM+g4h/GzZqe+FV5eR/v+mq+a
	VcK92nJ2nlrMkmVTzSytPkalrbB4vyU7Ki+VwcFrA4iFnZkBtS6UAb8cCVHvuOgF9DpgbG2wS+H
	Sh7wc99hvcsDkLp2Jr8eN5eF02hLy4Y/HqkVKOO8xEFOIlvTwOXG0IEE3J3R9LEX36IogXvlble
	AElpPqVGVsssktRDFNlwt/9Tqvscp8hjBYY6+POoQC1/K+ZvlyUQF5mJ5guDnB1qvPVU3hfoQV3
	FEwMrZ224FeWCXtJeOA5+gl3pkbgk08lEXIxyjNoreUUM7Pfq4hJkWl+K8Yo/8whXIbuh1UZbbZ
	BmA/weEqsfE+zhHk4kJJDi4KBiY2VRqsWdjsunfZOUpHO4fp9mCuNgH15URdVe25wdMXjCKSLhs
	oVsHkN83DxT+T/WU7bbledAJIt1Dcce5M/AfGEsX/6ksa8DG4vnEhcO0kVeCfYYN+A1Vm/x1uRh
	R2WUCn1OSKUyaXAY8hX/LUwiWAqA6xgKllQAWb/uJ8vGcZkmatAu9SNVdPj0RnnpXE3TJhRD9D0
	Wd09rjkSpEH69r6FyDHl4rXxZiibWstBAtBjymJvzAygFqa9wpKfiaZ3KzXqCoqXnnqciU3sgD3
	OjnMXCIYGAxbcSmAZaqP/vXqiHqjP/obAcVB63wu1P8YCyw2kHBCxsJ7IcLG8bLw=
X-Received: by 2002:a17:903:2442:b0:2f3:df56:bd90 with SMTP id d9443c01a7336-2f47bc4e620mr15767025ad.52.1796968742073;
        Thu, 10 Dec 2026 21:59:02 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a3413sm8673475ad.46.2026.12.10.21.58.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 21:59:01 -0800 (PST)
From: Aveline Noir <jm5905938@gmail.com>
Subject: [PATCH v3 0/2] HID: picolcd: Fix output-request and framebuffer
 locking
Date: Fri, 11 Dec 2026 16:49:36 +1100
Message-Id: <20261211-hid-picolcd-locking-v3-0-c86b731a50df@gmail.com>
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/2WMQQ7CMAwEv1L5jEXjAge+gjgkjmkMVVIlgJCq/
 r0JHDnOanYWKJJVCpy7BbK8tWiKFYZdBxxsHAXVVwbq6WTIGAzqcVZOE3ucEj80juhEDj3zkcg
 w1Oec5aafb/Vy/XF5ubvws6Wa4WwRdNlGDm2q0f1ftCqwrhvGZT1QogAAAA==
X-Change-ID: 20261211-hid-picolcd-locking-bee40cc5221c
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 =?utf-8?q?Bruno_Pr=C3=A9mont?= <bonbons@linux-vserver.org>, 
 Clark Williams <clrkwllms@kernel.org>, Helge Deller <deller@gmx.de>, 
 dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org, 
 linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev, 
 Patrik Jakobsson <patrik.r.jakobsson@gmail.com>, 
 Steven Rostedt <rostedt@goodmis.org>, simona@ffwll.ch, 
 syzbot+912222e4cb82423535fa@syzkaller.appspotmail.com, 
 Takashi Iwai <tiwai@suse.de>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Mika Westerberg <westeri@kernel.org>
X-Mailer: b4 0.16.0

Hi=20Jiri,=20Benjamin,

This=20series=20moves=20PicoLCD=20output=20requests=20out=20of=20spinlocked=
=20sections
and=20fixes=20a=20deadlock=20between=20the=20last=20framebuffer=20close=20a=
nd=20the
deferred=20update=20worker.

I=20rebased=20v3=20on=20hid/for-next.=20Commit=207e1b58bd6d36=20("HID:=20wi=
imote:
initialise=20rumble_worker=20once=20per=20device")=20already=20added=20repo=
rt_mutex
to=20struct=20picolcd_data,=20so=20I=20dropped=20that=20hunk=20from=20patch=
=201.=20Patch=202
has=20the=20same=20code=20as=20v2=20and=20now=20carries=20Helge's=20ack.

The=20driver=20builds=20with=20PREEMPT_RT=20on=20this=20base.=20The=20runti=
me=20results=20in
the=20commit=20messages=20are=20from=20the=20earlier=20baseline.

v2:
https://lore.kernel.org/linux-input/20261120-mail-picolcd-v2-resend-2026112=
0-v2-0-d7531fa8061b@gmail.com/

Thanks,
Aveline=20Noir

---
Aveline=20Noir=20(2):
=20=20=20=20=20=20HID:=20picolcd:=20Move=20output=20requests=20out=20of=20s=
pinlocked=20sections
=20=20=20=20=20=20HID:=20picolcd:=20Avoid=20framebuffer=20last-close=20dead=
lock

=20drivers/hid/hid-picolcd.h=20=20=20=20=20=20=20=20=20=20=20|=20=202=20++
=20drivers/hid/hid-picolcd_backlight.c=20|=20=207=20++---
=20drivers/hid/hid-picolcd_core.c=20=20=20=20=20=20|=2046=20+++++++++++++++=
++++-----------
=20drivers/hid/hid-picolcd_fb.c=20=20=20=20=20=20=20=20|=2056=20+++++++++++=
++++++++++++--------------
=20drivers/hid/hid-picolcd_lcd.c=20=20=20=20=20=20=20|=20=207=20++---
=20drivers/hid/hid-picolcd_leds.c=20=20=20=20=20=20|=2031=20+++++++++++----=
-----
=206=20files=20changed,=2091=20insertions(+),=2058=20deletions(-)

base-commit:=2047d0d5ce3cfca63a04eabcbeef7086d06240ff97
change-id:=2020261211-hid-picolcd-locking-bee40cc5221c

