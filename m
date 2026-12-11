Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796968765;
	b=FAxVl8Uyz2XO1jnyVs9SrCoMoXWNhsUQVcr96v5Mky7ZVp2xjZjHdmAKM6y+Yr2qFysn
	 VD/LyAmT23/D4P84Fq3ztzhi6xdBpJJH3sn78x6dCTo0kpqBTUnvMlpraQVZh9Ms9o99Q
	 ufWu3wyS92nnRs//NkGAj+L39ozjkB/wKlB3z8vyWAdAfolTsHGaNHC4TD5gUPOWpNfl2
	 zT/+QQMQ/e9qRF8JIVEShu9ugA3FEf5MZDavRQ/vgDq1feHPAnI+mR5NX72NvK9gzuvGO
	 eeFYiD0TPjorXtc1ukUNdOVxQFPcxGOd1Sr2msWCYvnuIR+n/kJpOHuPx9kgTKnfuTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796968765;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=EkPWzbB1NugWz6ZlNk0OZZinGwGVzLaRDiWKHTczv8A=;
	b=yt88IJjrNWo6bBA5ukD04aNIp+PpxgOi7SOPJS98oGRmHkm+pf1yl+SGbAsVbZ2IMHpY
	 fbm9NA56xRvv+bihAekTz6r+bezfHWBq9rFLZgijJi4JPb/arKEaLeeu0oU8EqCpqI2mr
	 aNCkAcpvi97oXGyQOMYnwbW3CHJ5UZdyBi9/ce/30h18/4vVAw3ldhn78aTJsgpfLFyg/
	 3iollxShW20KV9uyV3eiRuD4F8XTo+TQrE84YnPuGe5AwNmoNoQP/lIK30YrZsDeVc+n5
	 UcEI0PXz8W3zwwJA90GT3vnWTMHVQen6n6WlrNxRk83tSlHYsD2rhc+2uuQlBT64pMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QcnKEQGt;
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ED58606A31A
	for <linux-rt-devel@lists.linux.dev>; Fri, 11 Dec 2026 05:59:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4ED58606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QcnKEQGt
Received: by mail-pj2-f10.google.com with SMTP id d9443c01a7336-2effa00323fso985075ad.1
        for <linux-rt-devel@lists.linux.dev>; Thu, 10 Dec 2026 21:59:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796968764; x=1797573564; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EkPWzbB1NugWz6ZlNk0OZZinGwGVzLaRDiWKHTczv8A=;
        b=QcnKEQGt3s5Urgxe3OaI+dMpfVEN3da9RFYU1NSu9kXjKAVm/gAPZ54nXQEqqSpr6Y
         JqM40ewl25Iji4vpaF+VG3ox0jG4Ac1dATGovsfc206pdUulPxdGZsg3eOGrSk0ZcrzD
         ErW6IYdNNBLJe1ptNEhad54SaOrU37iUONX15k7SxU/qDllmkhG/eqc5svBcOko+4zZa
         yKZxktENM6DPZq82zyBizx/mcS79z4gxMpCwqzm98CFg/DFLTBDGlAleOue/2CbcId1x
         UNplXXV8oYHsQf++4r64Nt/0jqZMO+4mb1+OXk0Cj87VLTtFPNTTju5zqJzrB252DBDz
         gh8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796968764; x=1797573564;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EkPWzbB1NugWz6ZlNk0OZZinGwGVzLaRDiWKHTczv8A=;
        b=TRiKRV/YOXWi/xdva21lgPmaXqFFOCAz0maYTuMvJIAG9GKtD6+zbXd2dITOW1c3F2
         4glGHtp5TnI+5TWl7DUj1Dwg9Y7o6m6SYp6Bmn6zY5+AtQOyRMoDMtRdX0yATm52Uab0
         j6JfxrmoG3a4cVkmo2U45XhABds1ZGomjNEMbpvSL0dIWBzp7V2W1NFpYxbvRsPRAjtJ
         /PBnOGJYASSSyoICuEiAHOF1ad8CJAk235jL7vCKQIItVlRHqZOCPELW54L37L3rzTdy
         8g3BfKef8zJZ5nrt1TCIQjV57Ow0SA5qqQNz2jc3eJYpw1hw8m2SZKdq7MUDfcRj3BEo
         375w==
X-Forwarded-Encrypted: i=1; AL+hErHlhvyXI++pzDiUpSnJUpq1BfXeZQS2R5lFZ/yEqnO7GmyLgp9xXTApvzJLDWJ8tBWdSbo7WkWYbPRVszB6PA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFU1z8WIXtOYHblWrA4lQ9/J7SnrAe09EDZ4tM0v6B6HdXITYfX
	5plBqoweGIF112sclZX1Tq28ueJoibnTizYKyfTzoPnPoTqo+A1sHtEl
X-Gm-Gg: AZFdTZc2LXQmK2AX+ky7Dnmy0+SkCJoXqeymwV2PNLHxjSU13XEoiFQU90VjBi0jGJA
	zDFhZGtFwPBsJsQzeQuWPej9dZO2zdv/Mdns8+kYuJ9CG/IWOYOgdx/1GhMi2pDwl9Em4HRjrrL
	YW4S69KUYjuQ4Fo+tfmGNN5XCo11KnPmg5s0gOD5g9udNb5dVGqNQPXcXlky2rZgD6zLkzvcsgu
	d9EnYCNWFpFlbPNbWBaiJ2rHavlAK6K3+pktZB5xtc9meo/cYqcAFp4Vt8FnHVxjCrUt6DBsPsY
	gSCFtxRoJ5ITcYye5vsTzJlUI32fqDHsr8eLKKuTgxf2U9o5HtzV0x9dtBCAxMcB4RjB6ovmOsd
	f+6uYF3YxPZ19IQ+fQRxwQhd2uVWDaW9HxjOpIzyPFNK8Z8GqRGst8UDzpPFfbjbd8f0+mQzQnR
	ERmBsZCmy5PB6fJR5Ow1ppw72YEVzyJjVOkArJDK8fV1m7vHT5RrwVcaI9IB1cBNoTwsZybt03S
	z/4r4Z91PzsESxNWC0zmcktEpXtNrtQzdno/XzE6491Mi3kSxJfIRVO7i6E6Rj4xisVcYZryBjW
	4WAaG8YGkswNK5Mx5wg0TE44uBl8hCW7xeEty1MdPT8hTSVlLVAfZmMz6tQPiPapY6KBK9wRdKD
	8wz8XOlyJXGLhI3A9YmeGdtOkoRkwq+edk07kqIRDKyKUYFKu6bOgn+7uBkrhwcs=
X-Received: by 2002:a17:903:380d:b0:2f0:4f8a:c166 with SMTP id d9443c01a7336-2f47bb13c5dmr13771095ad.56.1796968763472;
        Thu, 10 Dec 2026 21:59:23 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a3413sm8673475ad.46.2026.12.10.21.59.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 21:59:23 -0800 (PST)
From: Aveline Noir <jm5905938@gmail.com>
Date: Fri, 11 Dec 2026 16:49:37 +1100
Subject: [PATCH v3 1/2] HID: picolcd: Move output requests out of
 spinlocked sections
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
Message-Id: <20261211-hid-picolcd-locking-v3-1-c86b731a50df@gmail.com>
References: <20261211-hid-picolcd-locking-v3-0-c86b731a50df@gmail.com>
In-Reply-To: <20261211-hid-picolcd-locking-v3-0-c86b731a50df@gmail.com>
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

Creating=20a=20PicoLCD=20through=20UHID=20triggers=20a=20sleeping-in-invali=
d-context
warning=20in=20picolcd_set_contrast().=20The=20driver=20calls=20hid_hw_requ=
est()
while=20holding=20picolcd_data::lock,=20which=20is=20a=20spinlock_t.
hid_hw_request()=20can=20allocate=20with=20GFP_KERNEL=20and=20wait=20for=20=
a=20reply
through=20__hid_request(),=20so=20it=20must=20not=20be=20called=20from=20th=
is=20spinlocked
section.=20The=20same=20pattern=20exists=20in=20the=20other=20output=20path=
s.

Serialize=20output=20report=20updates=20and=20requests=20with=20a=20separat=
e=20mutex.
Keep=20the=20spinlock=20for=20status=20and=20pending=20replies=20shared=20w=
ith=20raw_event(),
and=20drop=20it=20before=20submitting=20requests.=20Serialize=20the=20faile=
d-state
transition=20with=20output=20requests=20during=20removal.

Use=20the=20blocking=20LED=20callback=20and=20protect=20LED=20state=20updat=
es=20with=20the
report=20mutex.=20Move=20framebuffer=20reset=20outside=20fbdata->lock=20so=
=20the=20new
mutex=20is=20never=20acquired=20under=20that=20spinlock.

In=20a=20PREEMPT_RT=20QEMU=20guest,=20the=20original=20syzkaller=20reproduc=
er=20triggered
six=20sleep=20warnings=20with=20the=20baseline=20module=20and=20none=20with=
=20this=20change
during=20a=20four-second=20run=20(214=20iterations).=20Five=20rounds=20each=
=20of=20concurrent
LCD,=20backlight,=20two=20LED=20and=20UHID=20destroy=20operations,=20with=
=20and=20without
persistent-open=20framebuffer=20writes,=20completed=20without=20BUG/WARNING.
Physical=20hardware=20and=20suspend/resume=20have=20not=20been=20tested.

Fixes:=20d881427253da=20("HID:=20use=20hid_hw_request()=20instead=20of=20di=
rect=20call=20to=20usbhid")
Reported-by:=20syzbot+912222e4cb82423535fa@syzkaller.appspotmail.com
Closes:=20https://syzkaller.appspot.com/bug?extid=3D912222e4cb82423535fa
Signed-off-by:=20Aveline=20Noir=20<jm5905938@gmail.com>
---
=20drivers/hid/hid-picolcd_backlight.c=20|=20=207=20+++---
=20drivers/hid/hid-picolcd_core.c=20=20=20=20=20=20|=2046=20+++++++++++++++=
+++++++++-------------
=20drivers/hid/hid-picolcd_fb.c=20=20=20=20=20=20=20=20|=2023=20+++++++++++=
--------
=20drivers/hid/hid-picolcd_lcd.c=20=20=20=20=20=20=20|=20=207=20+++---
=20drivers/hid/hid-picolcd_leds.c=20=20=20=20=20=20|=2031=20++++++++++++++-=
----------
=205=20files=20changed,=2067=20insertions(+),=2047=20deletions(-)

diff=20--git=20a/drivers/hid/hid-picolcd_backlight.c=20b/drivers/hid/hid-pi=
colcd_backlight.c
index=204b43b64537a3..9fe27437d26f=20100644
---=20a/drivers/hid/hid-picolcd_backlight.c
+++=20b/drivers/hid/hid-picolcd_backlight.c
@@=20-23,19=20+23,18=20@@=20static=20int=20picolcd_set_brightness(struct=20=
backlight_device=20*bdev)
=20{
=20=09struct=20picolcd_data=20*data=20=3D=20bl_get_data(bdev);
=20=09struct=20hid_report=20*report=20=3D=20picolcd_out_report(REPORT_BRIGH=
TNESS,=20data->hdev);
-=09unsigned=20long=20flags;
=20
=20=09if=20(!report=20||=20report->maxfield=20!=3D=201=20||=20report->field=
[0]->report_count=20!=3D=201)
=20=09=09return=20-ENODEV;
=20
+=09mutex_lock(&data->report_mutex);
=20=09data->lcd_brightness=20=3D=20bdev->props.brightness=20&=200x0ff;
=20=09data->lcd_power=20=20=20=20=20=20=3D=20bdev->props.power;
-=09spin_lock_irqsave(&data->lock,=20flags);
=20=09hid_set_field(report->field[0],=200,
=20=09=09=20=20=20=20=20=20data->lcd_power=20=3D=3D=20BACKLIGHT_POWER_ON=20=
?=20data->lcd_brightness=20:=200);
-=09if=20(!(data->status=20&=20PICOLCD_FAILED))
+=09if=20(!(READ_ONCE(data->status)=20&=20PICOLCD_FAILED))
=20=09=09hid_hw_request(data->hdev,=20report,=20HID_REQ_SET_REPORT);
-=09spin_unlock_irqrestore(&data->lock,=20flags);
+=09mutex_unlock(&data->report_mutex);
=20=09return=200;
=20}
=20
diff=20--git=20a/drivers/hid/hid-picolcd_core.c=20b/drivers/hid/hid-picolcd=
_core.c
index=20d73e97c8b853..9d6bf75aba3d=20100644
---=20a/drivers/hid/hid-picolcd_core.c
+++=20b/drivers/hid/hid-picolcd_core.c
@@=20-77,7=20+77,7=20@@=20struct=20picolcd_pending=20*picolcd_send_and_wait=
(struct=20hid_device=20*hdev,
=20
=20=09if=20(!report=20||=20!data)
=20=09=09return=20NULL;
-=09if=20(data->status=20&=20PICOLCD_FAILED)
+=09if=20(READ_ONCE(data->status)=20&=20PICOLCD_FAILED)
=20=09=09return=20NULL;
=20=09work=20=3D=20kzalloc_obj(*work);
=20=09if=20(!work)
@@=20-89,23=20+89,27=20@@=20struct=20picolcd_pending=20*picolcd_send_and_wa=
it(struct=20hid_device=20*hdev,
=20=09work->raw_size=20=20=20=3D=200;
=20
=20=09mutex_lock(&data->mutex);
-=09spin_lock_irqsave(&data->lock,=20flags);
+=09mutex_lock(&data->report_mutex);
=20=09for=20(i=20=3D=20k=20=3D=200;=20i=20<=20report->maxfield;=20i++)
=20=09=09for=20(j=20=3D=200;=20j=20<=20report->field[i]->report_count;=20j+=
+)=20{
=20=09=09=09hid_set_field(report->field[i],=20j,=20k=20<=20size=20?=20raw_d=
ata[k]=20:=200);
=20=09=09=09k++;
=20=09=09}
+=09spin_lock_irqsave(&data->lock,=20flags);
=20=09if=20(data->status=20&=20PICOLCD_FAILED)=20{
-=09=09kfree(work);
-=09=09work=20=3D=20NULL;
-=09}=20else=20{
-=09=09data->pending=20=3D=20work;
-=09=09hid_hw_request(data->hdev,=20report,=20HID_REQ_SET_REPORT);
=20=09=09spin_unlock_irqrestore(&data->lock,=20flags);
-=09=09wait_for_completion_interruptible_timeout(&work->ready,=20HZ*2);
-=09=09spin_lock_irqsave(&data->lock,=20flags);
-=09=09data->pending=20=3D=20NULL;
+=09=09mutex_unlock(&data->report_mutex);
+=09=09mutex_unlock(&data->mutex);
+=09=09kfree(work);
+=09=09return=20NULL;
=20=09}
+=09data->pending=20=3D=20work;
+=09spin_unlock_irqrestore(&data->lock,=20flags);
+=09hid_hw_request(data->hdev,=20report,=20HID_REQ_SET_REPORT);
+=09mutex_unlock(&data->report_mutex);
+=09wait_for_completion_interruptible_timeout(&work->ready,=20HZ*2);
+=09spin_lock_irqsave(&data->lock,=20flags);
+=09data->pending=20=3D=20NULL;
=20=09spin_unlock_irqrestore(&data->lock,=20flags);
=20=09mutex_unlock(&data->mutex);
=20=09return=20work;
@@=20-224,18=20+228,21=20@@=20int=20picolcd_reset(struct=20hid_device=20*hd=
ev)
=20=09if=20(!data=20||=20!report=20||=20report->maxfield=20!=3D=201)
=20=09=09return=20-ENODEV;
=20
+=09mutex_lock(&data->report_mutex);
=20=09spin_lock_irqsave(&data->lock,=20flags);
=20=09if=20(hdev->product=20=3D=3D=20USB_DEVICE_ID_PICOLCD_BOOTLOADER)
=20=09=09data->status=20|=3D=20PICOLCD_BOOTLOADER;
=20
-=09/*=20perform=20the=20reset=20*/
-=09hid_set_field(report->field[0],=200,=201);
=20=09if=20(data->status=20&=20PICOLCD_FAILED)=20{
=20=09=09spin_unlock_irqrestore(&data->lock,=20flags);
+=09=09mutex_unlock(&data->report_mutex);
=20=09=09return=20-ENODEV;
=20=09}
-=09hid_hw_request(hdev,=20report,=20HID_REQ_SET_REPORT);
=20=09spin_unlock_irqrestore(&data->lock,=20flags);
+=09/*=20perform=20the=20reset=20*/
+=09hid_set_field(report->field[0],=200,=201);
+=09hid_hw_request(hdev,=20report,=20HID_REQ_SET_REPORT);
+=09mutex_unlock(&data->report_mutex);
=20
=20=09error=20=3D=20picolcd_check_version(hdev);
=20=09if=20(error)
@@=20-268,7=20+275,6=20@@=20static=20ssize_t=20picolcd_operation_mode_store=
(struct=20device=20*dev,
=20=09struct=20picolcd_data=20*data=20=3D=20dev_get_drvdata(dev);
=20=09struct=20hid_report=20*report=20=3D=20NULL;
=20=09int=20timeout=20=3D=20data->opmode_delay;
-=09unsigned=20long=20flags;
=20
=20=09if=20(sysfs_streq(buf,=20"lcd"))=20{
=20=09=09if=20(data->status=20&=20PICOLCD_BOOTLOADER)
@@=20-283,11=20+289,15=20@@=20static=20ssize_t=20picolcd_operation_mode_sto=
re(struct=20device=20*dev,
=20=09if=20(!report=20||=20report->maxfield=20!=3D=201)
=20=09=09return=20-EINVAL;
=20
-=09spin_lock_irqsave(&data->lock,=20flags);
+=09mutex_lock(&data->report_mutex);
+=09if=20(READ_ONCE(data->status)=20&=20PICOLCD_FAILED)=20{
+=09=09mutex_unlock(&data->report_mutex);
+=09=09return=20-ENODEV;
+=09}
=20=09hid_set_field(report->field[0],=200,=20timeout=20&=200xff);
=20=09hid_set_field(report->field[0],=201,=20(timeout=20>>=208)=20&=200xff);
=20=09hid_hw_request(data->hdev,=20report,=20HID_REQ_SET_REPORT);
-=09spin_unlock_irqrestore(&data->lock,=20flags);
+=09mutex_unlock(&data->report_mutex);
=20=09return=20count;
=20}
=20
@@=20-537,6=20+547,7=20@@=20static=20int=20picolcd_probe(struct=20hid_devic=
e=20*hdev,
=20
=20=09spin_lock_init(&data->lock);
=20=09mutex_init(&data->mutex);
+=09mutex_init(&data->report_mutex);
=20=09data->hdev=20=3D=20hdev;
=20=09data->opmode_delay=20=3D=205000;
=20=09if=20(hdev->product=20=3D=3D=20USB_DEVICE_ID_PICOLCD_BOOTLOADER)
@@=20-603,9=20+614,11=20@@=20static=20void=20picolcd_remove(struct=20hid_de=
vice=20*hdev)
=20=09unsigned=20long=20flags;
=20
=20=09dbg_hid(PICOLCD_NAME=20"=20hardware=20remove...\n");
+=09mutex_lock(&data->report_mutex);
=20=09spin_lock_irqsave(&data->lock,=20flags);
=20=09data->status=20|=3D=20PICOLCD_FAILED;
=20=09spin_unlock_irqrestore(&data->lock,=20flags);
+=09mutex_unlock(&data->report_mutex);
=20
=20=09picolcd_exit_devfs(data);
=20=09device_remove_file(&hdev->dev,=20&dev_attr_operation_mode);
@@=20-630,6=20+643,7=20@@=20static=20void=20picolcd_remove(struct=20hid_dev=
ice=20*hdev)
=20=09picolcd_exit_keys(data);
=20
=20=09mutex_destroy(&data->mutex);
+=09mutex_destroy(&data->report_mutex);
=20=09/*=20Finally,=20clean=20up=20the=20picolcd=20data=20itself=20*/
=20=09kfree(data);
=20}
diff=20--git=20a/drivers/hid/hid-picolcd_fb.c=20b/drivers/hid/hid-picolcd_f=
b.c
index=20a016dd9ca847..1ddf9d954107=20100644
---=20a/drivers/hid/hid-picolcd_fb.c
+++=20b/drivers/hid/hid-picolcd_fb.c
@@=20-91,7=20+91,6=20@@=20static=20int=20picolcd_fb_send_tile(struct=20pico=
lcd_data=20*data,=20u8=20*vbitmap,
=20=09=09int=20chip,=20int=20tile)
=20{
=20=09struct=20hid_report=20*report1,=20*report2;
-=09unsigned=20long=20flags;
=20=09u8=20*tdata;
=20=09int=20i;
=20
@@=20-102,9=20+101,9=20@@=20static=20int=20picolcd_fb_send_tile(struct=20pi=
colcd_data=20*data,=20u8=20*vbitmap,
=20=09if=20(!report2=20||=20report2->maxfield=20!=3D=201)
=20=09=09return=20-ENODEV;
=20
-=09spin_lock_irqsave(&data->lock,=20flags);
-=09if=20((data->status=20&=20PICOLCD_FAILED))=20{
-=09=09spin_unlock_irqrestore(&data->lock,=20flags);
+=09mutex_lock(&data->report_mutex);
+=09if=20(READ_ONCE(data->status)=20&=20PICOLCD_FAILED)=20{
+=09=09mutex_unlock(&data->report_mutex);
=20=09=09return=20-ENODEV;
=20=09}
=20=09hid_set_field(report1->field[0],=20=200,=20chip=20<<=202);
@@=20-133,7=20+132,7=20@@=20static=20int=20picolcd_fb_send_tile(struct=20pi=
colcd_data=20*data,=20u8=20*vbitmap,
=20
=20=09hid_hw_request(data->hdev,=20report1,=20HID_REQ_SET_REPORT);
=20=09hid_hw_request(data->hdev,=20report2,=20HID_REQ_SET_REPORT);
-=09spin_unlock_irqrestore(&data->lock,=20flags);
+=09mutex_unlock(&data->report_mutex);
=20=09return=200;
=20}
=20
@@=20-187,13=20+186,16=20@@=20int=20picolcd_fb_reset(struct=20picolcd_data=
=20*data,=20int=20clear)
=20=09struct=20hid_report=20*report=20=3D=20picolcd_out_report(REPORT_LCD_C=
MD,=20data->hdev);
=20=09struct=20picolcd_fb_data=20*fbdata=20=3D=20data->fb_info->par;
=20=09int=20i,=20j;
-=09unsigned=20long=20flags;
=20=09static=20const=20u8=20mapcmd[8]=20=3D=20{=200x00,=200x02,=200x00,=200=
x64,=200x3f,=200x00,=200x64,=200xc0=20};
=20
=20=09if=20(!report=20||=20report->maxfield=20!=3D=201)
=20=09=09return=20-ENODEV;
=20
-=09spin_lock_irqsave(&data->lock,=20flags);
+=09mutex_lock(&data->report_mutex);
+=09if=20(READ_ONCE(data->status)=20&=20PICOLCD_FAILED)=20{
+=09=09mutex_unlock(&data->report_mutex);
+=09=09return=20-ENODEV;
+=09}
=20=09for=20(i=20=3D=200;=20i=20<=204;=20i++)=20{
=20=09=09for=20(j=20=3D=200;=20j=20<=20report->field[0]->maxusage;=20j++)
=20=09=09=09if=20(j=20=3D=3D=200)
@@=20-204,7=20+206,7=20@@=20int=20picolcd_fb_reset(struct=20picolcd_data=20=
*data,=20int=20clear)
=20=09=09=09=09hid_set_field(report->field[0],=20j,=200);
=20=09=09hid_hw_request(data->hdev,=20report,=20HID_REQ_SET_REPORT);
=20=09}
-=09spin_unlock_irqrestore(&data->lock,=20flags);
+=09mutex_unlock(&data->report_mutex);
=20
=20=09if=20(clear)=20{
=20=09=09memset(fbdata->vbitmap,=200,=20PICOLCDFB_SIZE);
@@=20-232,9=20+234,10=20@@=20static=20void=20picolcd_fb_update(struct=20fb_=
info=20*info)
=20=09mutex_lock(&info->lock);
=20
=20=09spin_lock_irqsave(&fbdata->lock,=20flags);
-=09if=20(!fbdata->ready=20&&=20fbdata->picolcd)
-=09=09picolcd_fb_reset(fbdata->picolcd,=200);
+=09data=20=3D=20!fbdata->ready=20?=20fbdata->picolcd=20:=20NULL;
=20=09spin_unlock_irqrestore(&fbdata->lock,=20flags);
+=09if=20(data)
+=09=09picolcd_fb_reset(data,=200);
=20
=20=09/*
=20=09=20*=20Translate=20the=20framebuffer=20into=20the=20format=20needed=
=20by=20the=20PicoLCD.
diff=20--git=20a/drivers/hid/hid-picolcd_lcd.c=20b/drivers/hid/hid-picolcd_=
lcd.c
index=20318f19eac0e7..a1fdbfdfdef4=20100644
---=20a/drivers/hid/hid-picolcd_lcd.c
+++=20b/drivers/hid/hid-picolcd_lcd.c
@@=20-27,17=20+27,16=20@@=20static=20int=20picolcd_set_contrast(struct=20lc=
d_device=20*ldev,=20int=20contrast)
=20{
=20=09struct=20picolcd_data=20*data=20=3D=20lcd_get_data(ldev);
=20=09struct=20hid_report=20*report=20=3D=20picolcd_out_report(REPORT_CONTR=
AST,=20data->hdev);
-=09unsigned=20long=20flags;
=20
=20=09if=20(!report=20||=20report->maxfield=20!=3D=201=20||=20report->field=
[0]->report_count=20!=3D=201)
=20=09=09return=20-ENODEV;
=20
+=09mutex_lock(&data->report_mutex);
=20=09data->lcd_contrast=20=3D=20contrast=20&=200x0ff;
-=09spin_lock_irqsave(&data->lock,=20flags);
=20=09hid_set_field(report->field[0],=200,=20data->lcd_contrast);
-=09if=20(!(data->status=20&=20PICOLCD_FAILED))
+=09if=20(!(READ_ONCE(data->status)=20&=20PICOLCD_FAILED))
=20=09=09hid_hw_request(data->hdev,=20report,=20HID_REQ_SET_REPORT);
-=09spin_unlock_irqrestore(&data->lock,=20flags);
+=09mutex_unlock(&data->report_mutex);
=20=09return=200;
=20}
=20
diff=20--git=20a/drivers/hid/hid-picolcd_leds.c=20b/drivers/hid/hid-picolcd=
_leds.c
index=206b505a753511..c6ae8ace1d3b=20100644
---=20a/drivers/hid/hid-picolcd_leds.c
+++=20b/drivers/hid/hid-picolcd_leds.c
@@=20-29,10=20+29,9=20@@
=20#include=20"hid-picolcd.h"
=20
=20
-void=20picolcd_leds_set(struct=20picolcd_data=20*data)
+static=20void=20picolcd_leds_set_locked(struct=20picolcd_data=20*data)
=20{
=20=09struct=20hid_report=20*report;
-=09unsigned=20long=20flags;
=20
=20=09if=20(!data->led[0])
=20=09=09return;
@@=20-40,14=20+39,19=20@@=20void=20picolcd_leds_set(struct=20picolcd_data=
=20*data)
=20=09if=20(!report=20||=20report->maxfield=20!=3D=201=20||=20report->field=
[0]->report_count=20!=3D=201)
=20=09=09return;
=20
-=09spin_lock_irqsave(&data->lock,=20flags);
=20=09hid_set_field(report->field[0],=200,=20data->led_state);
-=09if=20(!(data->status=20&=20PICOLCD_FAILED))
+=09if=20(!(READ_ONCE(data->status)=20&=20PICOLCD_FAILED))
=20=09=09hid_hw_request(data->hdev,=20report,=20HID_REQ_SET_REPORT);
-=09spin_unlock_irqrestore(&data->lock,=20flags);
=20}
=20
-static=20void=20picolcd_led_set_brightness(struct=20led_classdev=20*led_cd=
ev,
+void=20picolcd_leds_set(struct=20picolcd_data=20*data)
+{
+=09mutex_lock(&data->report_mutex);
+=09picolcd_leds_set_locked(data);
+=09mutex_unlock(&data->report_mutex);
+}
+
+static=20int=20picolcd_led_set_brightness(struct=20led_classdev=20*led_cde=
v,
=20=09=09=09enum=20led_brightness=20value)
=20{
=20=09struct=20device=20*dev;
@@=20-59,20=20+63,23=20@@=20static=20void=20picolcd_led_set_brightness(stru=
ct=20led_classdev=20*led_cdev,
=20=09hdev=20=3D=20to_hid_device(dev);
=20=09data=20=3D=20hid_get_drvdata(hdev);
=20=09if=20(!data)
-=09=09return;
+=09=09return=20-ENODEV;
+=09mutex_lock(&data->report_mutex);
=20=09for=20(i=20=3D=200;=20i=20<=208;=20i++)=20{
=20=09=09if=20(led_cdev=20!=3D=20data->led[i])
=20=09=09=09continue;
=20=09=09state=20=3D=20(data->led_state=20>>=20i)=20&=201;
=20=09=09if=20(value=20=3D=3D=20LED_OFF=20&&=20state)=20{
=20=09=09=09data->led_state=20&=3D=20~(1=20<<=20i);
-=09=09=09picolcd_leds_set(data);
+=09=09=09picolcd_leds_set_locked(data);
=20=09=09}=20else=20if=20(value=20!=3D=20LED_OFF=20&&=20!state)=20{
=20=09=09=09data->led_state=20|=3D=201=20<<=20i;
-=09=09=09picolcd_leds_set(data);
+=09=09=09picolcd_leds_set_locked(data);
=20=09=09}
=20=09=09break;
=20=09}
+=09mutex_unlock(&data->report_mutex);
+=09return=200;
=20}
=20
=20static=20enum=20led_brightness=20picolcd_led_get_brightness(struct=20led=
_classdev=20*led_cdev)
@@=20-87,7=20+94,7=20@@=20static=20enum=20led_brightness=20picolcd_led_get_=
brightness(struct=20led_classdev=20*led_c
=20=09data=20=3D=20hid_get_drvdata(hdev);
=20=09for=20(i=20=3D=200;=20i=20<=208;=20i++)
=20=09=09if=20(led_cdev=20=3D=3D=20data->led[i])=20{
-=09=09=09value=20=3D=20(data->led_state=20>>=20i)=20&=201;
+=09=09=09value=20=3D=20(READ_ONCE(data->led_state)=20>>=20i)=20&=201;
=20=09=09=09break;
=20=09=09}
=20=09return=20value=20?=20LED_FULL=20:=20LED_OFF;
@@=20-122,7=20+129,7=20@@=20int=20picolcd_init_leds(struct=20picolcd_data=
=20*data,=20struct=20hid_report=20*report)
=20=09=09led->brightness=20=3D=200;
=20=09=09led->max_brightness=20=3D=201;
=20=09=09led->brightness_get=20=3D=20picolcd_led_get_brightness;
-=09=09led->brightness_set=20=3D=20picolcd_led_set_brightness;
+=09=09led->brightness_set_blocking=20=3D=20picolcd_led_set_brightness;
=20
=20=09=09data->led[i]=20=3D=20led;
=20=09=09ret=20=3D=20led_classdev_register(dev,=20data->led[i]);
@@=20-159,5=20+166,3=20@@=20void=20picolcd_exit_leds(struct=20picolcd_data=
=20*data)
=20=09=09kfree(led);
=20=09}
=20}
-
-

--=20
2.56.1

