Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634647;
	b=IE9RxeipDO0TcRFkQ9j4WgrFF43xMMjaxNs6bAHT/GjiR4TjuDol5T5NBc0kvW+HfM3p
	 fPn4OYN60TfTdMsnmTm06j1CuatuKSiH96+I8iq4QLUEYQWLk0DqBl6HuFya2tSCuihJS
	 6p3xyiXmXMImAI1wIChZU/x18EoMYX2MKbuIblpI45jHKo3UnO9Yk4g/Qd9udJnUu8w1m
	 2PDo6eqQudQ7w2lGufEixG1Vf9sKq9HybFHnHM8CzfiZOAVuWKUmRarG1w+kX2/+nbMIu
	 fq2oRhE2QvCYT7h3Eu7SNvg4VSOZ5Ke7AwSfsSxkNcpssIpUmMjZZJu8PofhXxcpbMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634647;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:To:
	 Cc:References:Subject:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=8jDr13+pWrRNbg5dXYZpcWjxU3PV9SRQxqtH4QrY4n0=;
	b=Tyg8CrHYJeefDa6gjdkK+Wad/6M0UX35yPrbejrcYW99M5Qh2iqdw8DQtwgTieQrp6Lt
	 maNkGhC14VbwMLYrmjxy6ABP1Ir6kuZc13RxFNnVGH0D0tdhhSsCboBVIoHqtXvNqx8xy
	 lvmgbeWK0E2ZmR0vtHX+xL2NyXmOFrtmKochc5PduIYQODkdNbHAVWqnZwhUe2MoUwTQc
	 q9/1UBYUfJVBMH/ecSPrFr5X0TA7HejQ2iBdKdwe9UhxOQFIOMg3NaRFM0ttx/a6Ds9Px
	 Gvr23mZpeMjLX2Stw3XzE4LC6S/LwRcS+whHW7qvjaFLrMcSDTV7/arKiEj8OMKlKVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=X7bY1aG5;
	arc=none smtp.remote-ip=212.227.17.11
Received: from mout.web.de (mout.web.de [212.227.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3F75606A31D
	for <linux-rt-devel@lists.linux.dev>; Mon,  7 Dec 2026 09:10:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3F75606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=X7bY1aG5
DKIM2-Signature:  i=1; m=1; t=1796634644;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGxpbnV4LXJ0LWRldmVsQGxpc3RzLmxpbnV4LmRldj4=;
 d=web.de;
 s=s29768273:rsa-sha256:mtMYIH0wedfdrgd4qo7+o+E+21mj
   g1w9nPQy6fs4eOoMbam33nBjVmJ/5HYBHxDaptbeT9/7wE68lpvHObv4jUQEJ8aMUZsrabLgneI
   s/yr+1TmtSVOD8HiixhhPp2DU+O42ZxWRJHApl8pT92qi61SQbq1Rj13iHEpXelCQK8MQBPeBqI
   TedJj1KpCEpDZIfDAJtvsxLdayEEz/FATHO697NNAEqrveNO4Fg36VWIKSTFRiddKMk6F4r55Cz
   gNG/XXqLZ0IsMGDthGtYhv19T83jikNxm5jJ9Gc+6+2hnj2lp1PqitFstfDXfwesWcNkbmEP2ak
   yXlNo3s03vxi0w==;
Message-Instance:  m=1;
 h=sha256:
   NwJXHvdjBsYyrEw4ekNE2JjC2cIQkxjQB1qt++OzAZo=:
   pMNHwaR5Kv3yonNe0Fi2p7fybWWc8tlSfWeuNB06VwM=,
  sha512:
   VZs9bHZxnMr8mqh/IZE1WP0t9bNA6Qia56i3Qla3bhIcEUzKizh2S8KCXZeXc8uXHy0KETHvtsZwJ8g5vSyLUg==:
   VEjG6fRrX6+JSLab2KEimUK0yDyIrWhFIW+TemJtA+78i0Fb8zSawZQJmLhpHaV0Es7l82nexWzQe2ZRxy5yDA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1796634616; x=1797239416; i=markus.elfring@web.de;
	bh=8jDr13+pWrRNbg5dXYZpcWjxU3PV9SRQxqtH4QrY4n0=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
	 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=X7bY1aG5EQIxWCxDh20vUYeZTk+DgJ7PambtYXnxdqx9jWwiUrOTcvMvrgxwwCH+
	 ZzU0K2tToMkl7epesT9LHALdcsxwcy/04Q0vJrJE4rHrxTYJwh78ou3QH5KdJaJIi
	 mGQE4n98w2ToWJZ6R1HW0Pm1SLDS3BRAPdeQ66mEcRuBPloL7JnW2anqMHoQPxK7s
	 KPoOMIufTijFuK0CykgLNcNGCHpqbDQr13UE6A3TG6bzvep4VY3AmWy4HyTlBd2Pq
	 xnDGgOvzenAcyWfy6JItd6p09+0qCkfvBECHkqmdYYly5zSYJ03JG9b4+KY/BjNMy
	 9s3966R9DSLI+7BXYw==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb106
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1MN6Bb-1xrC6n0zor-00Whwy; Mon, 07
 Dec 2026 10:10:16 +0100
Message-ID: <a9a99a20-1a30-48fb-870b-308dc87d4183@web.de>
Date: Mon, 7 Dec 2026 10:10:13 +0100
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: shanshanzhang711@gmail.com, mfd@lists.linux.dev,
 linux-rt-devel@lists.linux.dev, linux-arm-msm@vger.kernel.org,
 Lee Jones <lee@kernel.org>
Cc: LKML <linux-kernel@vger.kernel.org>,
 Abhijeet Dharmapurikar <quic_adharmap@quicinc.com>,
 Clark Williams <clrkwllms@kernel.org>, Jia-Ju Bai <baijiaju1990@gmail.com>,
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
 Steven Rostedt <rostedt@goodmis.org>
References: <20261207065439.18991-1-shanshanzhang711@gmail.com>
Subject: Re: [PATCH] mfd: qcom-pm8xxx: use raw spinlock for SSBI regmap
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20261207065439.18991-1-shanshanzhang711@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:GEavdlFe0rUGf3Q9KkOFeKtr054hd7ruYLOKR3XF3UoI2Sy4h/L
 jLzX5CHQ5K2W8j5v1hG7BMn2ItvmXHuRXWyf6RmNR/wRxtrHrgpwlE7vFGwCHnY7MbxSmbe
 5yBM5+uzihusMUhk9hnvk0YYljbihaJPVl98B0xSZorI3xbrD9Wc+faSoQp3iwJn0hWDwzO
 qZv1lnnI7QtPOkI7V7fhg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:0G70tmkvf+w=;Sz4XRU0TzpWq+skf4gjFSPyUIqU
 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
 DFyh73LKxRiE=

=E2=80=A6
> +++ b/drivers/mfd/ssbi.c
=E2=80=A6
> @@ -236,9 +236,9 @@ int ssbi_read(struct device *dev, u16 addr, u8 *buf,=
 int len)
>  	unsigned long flags;
>  	int ret;
> =20
> -	spin_lock_irqsave(&ssbi->lock, flags);
> +	raw_spin_lock_irqsave(&ssbi->lock, flags);
>  	ret =3D ssbi->read(ssbi, addr, buf, len);
> -	spin_unlock_irqrestore(&ssbi->lock, flags);
> +	raw_spin_unlock_irqrestore(&ssbi->lock, flags);
> =20
>  	return ret;
>  }
=E2=80=A6

Under which circumstances would you become interested to apply a statement
like =E2=80=9Cguard(raw_spinlock_irqsave)(&ssbi->lock);=E2=80=9D?
https://elixir.bootlin.com/linux/v7.4-rc2/source/include/linux/spinlock.h#=
L594-L597

Regards,
Markus
