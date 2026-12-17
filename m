Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797537097;
	b=3585NKem0Crpl+0/CX7UHWAQWteeJ7cF9MGaE0DZnRXlfFmblE4wse/46egQpxKqEBFb
	 cO5+EuRyot/uCdz5q2GGuwvBl6jTPiksc9Aa615zjCEJ0jOVE8F5WZGNMbatlS7ZHc1GU
	 UfG83RJT+rQZJY++IzobjN9WCbe7FP2gvUFPYL4ayqoSnTtcMqa6GBtkSu0FSvCuu7GfA
	 Y1Pit2fYoDZMywwfQeCt3IJ95kV8BYjcpfsDbH6jL85Zve5tMwm6e6JHDfUUmdwa7cBBN
	 Jp+26ll93qRZQeA+RSvHlkSGJJQgIdJBlrm8r5SGHAgNzpiQoBToXf0qWDy1TxMjSsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type;
	bh=/qXl5aWp3cCZbKZ0iLSsei1Frua8K0IQXEhDwUzMr+g=;
	b=XUvOixv2cw/yWS2qbtMkph/n/LD09qbMWO8r4fpGESXO9AAokcB8RqHLIAsctuh+SJqx
	 kcS0Mh9UFiBg9emdX1gUfJenbRN3LJQyTWXnuFNINLSCjGf/7upeXamPzOB7kZghNgbo1
	 6TDnMfY1FOseVBDbnwN6nFNXgRq48lBPAx/dJkpfUYlrp8/AdVGIpY7a5iwDtAonIN/Qk
	 KI0fKUFU680fbbnpTiRwgdzsKnx8FxeC8KBtTVKgVklrnhV2YF40TSETjUlBWaOCiEdm6
	 tZX0n622Nb23jmDWiDv+wROoSjX/bip35S0m3HQmEbwRrNAJFHIrGyAAA2y1gpWg8Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=D8J3wooa;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E8BE606A31D
	for <linux-rt-devel@lists.linux.dev>; Thu, 17 Dec 2026 19:51:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E8BE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=D8J3wooa
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c55e81a5ecbso213260366b.3
        for <linux-rt-devel@lists.linux.dev>; Thu, 17 Dec 2026 11:51:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797537096; x=1798141896; darn=lists.linux.dev;
        h=content-type:in-reply-to:autocrypt:from:content-language:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/qXl5aWp3cCZbKZ0iLSsei1Frua8K0IQXEhDwUzMr+g=;
        b=D8J3wooaBUCxRqQPQmVOi/asu2yxQRPe0N+945JxxxeeOEO4egVtoCt05PV7owS4zn
         m0jHQXfVfiChBOO6bvW7SNAi+dIsCADhUMhSgvWpav58D9eHREXCepAc0kawHK4QGdhm
         rU6qFRP4rNzlB9iPNWc1ImAmzwVkFE9QR9zXFQ1eXe76FOjxtvQ5U6EnJV0zQAYIZAX5
         R2YrQhBH0YubjdtiKGFdrMTArbsaoXbR1NtFSmRNMf6vhvtoTNdRyeP4fdz9vv9hnGzf
         zkWDtRW2XWgEKhlhENs/HEN3vleeWjQ8yJL2uQY2Vzj4oryrRkTT6wtu3mWgH0F3oNUl
         vU7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797537096; x=1798141896;
        h=content-type:in-reply-to:autocrypt:from:content-language:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/qXl5aWp3cCZbKZ0iLSsei1Frua8K0IQXEhDwUzMr+g=;
        b=JyMSv9gf7e1ZI4H/ly6cXtN5ExGVGUSL3DZyB3lerhvRVUX6eqEbfD5h33fr6H+Q2T
         bQYhN/GFKvtRfuYWPtMDmzJxetLKDwiMNm17aRP0YRNcSiZVbtANWYyyqHUC2uYw5BnV
         Wc1vhl4SB2PaswiyowtTk9/kX7/kdUeu8DkIPoIP2w9HxWbs01MVJwzawvV5OpL+F8wI
         MJicHQCUMebWVrDwy64d/JID1OEsQKcevKH2GxPDHamVWYo7aGZavthISRSO0zhkFQR7
         h4msa11U+zG+x0vE32rX+yYsM05FNb/F0OJ4IFBERTqw107xvFqxd/2JFTWkk6uzjxlT
         pAHA==
X-Forwarded-Encrypted: i=1; AL+hErFAKdfDmbMU6qCA/DT3P0HdXJCvpF70CO9N3lITq3PRsAFVhJtYbx8fHQh9+3WHpAIyqvF9edaAEFLLyR2zhA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFsnpEiCHwtNni2ZxuOk+onLLOpTGQ2+PHf94EBxnWbs65yGEXJ
	gQCERwl1F0GyjeYtsHADvH5ltgfEVUEWfFpaT2zXTD/cjhnDJ9XUnelxBOPBI3G4e0c=
X-Gm-Gg: AZFdTZdcpBclv/q7S7uZtCgmJrM4jUjMu2LYneVg8eAuhMeRTu89zKfGJMWV+HdYkMv
	rNYC6+I8F2fPsfxg6Al+Iw4mxiPLsC1OQ5xT2ipXycak7rnKocLVI+IQWg5Ar5Nlf/KOx8dx+cW
	JTuKWdV2akqhE88dMhcfwhNgOuHeqgeEM0DjMMwnpkvFHaCn3Vpajkq55YM9LREVO65Akg0P6NB
	77Ki55TDYEiUg/NBEo8YraL/ujnF0vjPbJEGSk6V2b2Q+TUNlqEvra9qF/ZSGKVfTmb2Hw9WOLV
	ON5UsFfOlUj/bvg2FlPPmtlPoDhYGQB4q0oiT4E8O/Qyudm18pVQyKtDj87A6qq7SY5Sh8WwPGu
	s3gGx4oXpF5qiHmKXIro9KiVFZ5ggHknc8dMFi89CEPQIhzMzBiCVAiKNWSTlpqWl1PPTT3hxju
	qzMYv1vWuiSW1tO4HF3Z+3HmZywi5+f0CuziVOZlL++AIEjccHyxTjbT/CW22FSFZskQ/Veg1a2
	stl8/3Xa6Jn2zGmLQXhK6Vjvurht2l+cP4JL37sZwVVcbvcPCX7Xp05tSkAKmsAEF36vtJVRtkj
	6oDR+D0oyUZ7RSPnvyvGtyqt8FsVeEC5LSOZUx+LPKd7lhmdDCrEakoUZV5SJOOF2hXvZgbhLez
	MAdTHdq8GPOvGk9WtFU+acJ1nTumlaJuWSjDCG/6lxxklZWVs2cGhz1h4+EK/M5mqOMc0KtrbLg
	==
X-Received: by 2002:a17:907:72c5:b0:c50:6bfa:3235 with SMTP id a640c23a62f3a-c56a3788d31mr204152966b.45.1797537095726;
        Thu, 17 Dec 2026 11:51:35 -0800 (PST)
Received: from ?IPV6:2a00:12d0:afa3:c01:92cc:e257:77ba:97a1? (2a00-12d0-afa3-c01-92cc-e257-77ba-97a1.ip.tng.de. [2a00:12d0:afa3:c01:92cc:e257:77ba:97a1])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecf3ccsm206200366b.56.2026.12.17.11.51.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 11:51:35 -0800 (PST)
Message-ID: <ce2c0c75-f09e-464b-9ccd-db917a922134@suse.com>
Date: Thu, 17 Dec 2026 20:51:34 +0100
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
Subject: Re: [PATCH] xen/pcifront: make sh_info_lock a raw spinlock
To: Bjorn Helgaas <helgaas@kernel.org>, Sasha Levin <sashal@kernel.org>
Cc: Stefano Stabellini <sstabellini@kernel.org>,
 Bjorn Helgaas <bhelgaas@google.com>,
 Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>,
 linux-rt-devel@lists.linux.dev,
 Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>,
 xen-devel@lists.xenproject.org, linux-pci@vger.kernel.org
References: <20261217183002.GA2764120@bhelgaas>
Content-Language: en-US
From: =?UTF-8?B?SsO8cmdlbiBHcm/Dnw==?= <jgross@suse.com>
Autocrypt: addr=jgross@suse.com; keydata=
 xsBNBFOMcBYBCACgGjqjoGvbEouQZw/ToiBg9W98AlM2QHV+iNHsEs7kxWhKMjrioyspZKOB
 ycWxw3ie3j9uvg9EOB3aN4xiTv4qbnGiTr3oJhkB1gsb6ToJQZ8uxGq2kaV2KL9650I1SJve
 dYm8Of8Zd621lSmoKOwlNClALZNew72NjJLEzTalU1OdT7/i1TXkH09XSSI8mEQ/ouNcMvIJ
 NwQpd369y9bfIhWUiVXEK7MlRgUG6MvIj6Y3Am/BBLUVbDa4+gmzDC9ezlZkTZG2t14zWPvx
 XP3FAp2pkW0xqG7/377qptDmrk42GlSKN4z76ELnLxussxc7I2hx18NUcbP8+uty4bMxABEB
 AAHNH0p1ZXJnZW4gR3Jvc3MgPGpncm9zc0BzdXNlLmNvbT7CwHkEEwECACMFAlOMcK8CGwMH
 CwkIBwMCAQYVCAIJCgsEFgIDAQIeAQIXgAAKCRCw3p3WKL8TL8eZB/9G0juS/kDY9LhEXseh
 mE9U+iA1VsLhgDqVbsOtZ/S14LRFHczNd/Lqkn7souCSoyWsBs3/wO+OjPvxf7m+Ef+sMtr0
 G5lCWEWa9wa0IXx5HRPW/ScL+e4AVUbL7rurYMfwCzco+7TfjhMEOkC+va5gzi1KrErgNRHH
 kg3PhlnRY0Udyqx++UYkAsN4TQuEhNN32MvN0Np3WlBJOgKcuXpIElmMM5f1BBzJSKBkW0Jc
 Wy3h2Wy912vHKpPV/Xv7ZwVJ27v7KcuZcErtptDevAljxJtE7aJG6WiBzm+v9EswyWxwMCIO
 RoVBYuiocc51872tRGywc03xaQydB+9R7BHPzsBNBFOMcBYBCADLMfoA44MwGOB9YT1V4KCy
 vAfd7E0BTfaAurbG+Olacciz3yd09QOmejFZC6AnoykydyvTFLAWYcSCdISMr88COmmCbJzn
 sHAogjexXiif6ANUUlHpjxlHCCcELmZUzomNDnEOTxZFeWMTFF9Rf2k2F0Tl4E5kmsNGgtSa
 aMO0rNZoOEiD/7UfPP3dfh8JCQ1VtUUsQtT1sxos8Eb/HmriJhnaTZ7Hp3jtgTVkV0ybpgFg
 w6WMaRkrBh17mV0z2ajjmabB7SJxcouSkR0hcpNl4oM74d2/VqoW4BxxxOD1FcNCObCELfIS
 auZx+XT6s+CE7Qi/c44ibBMR7hyjdzWbABEBAAHCwF8EGAECAAkFAlOMcBYCGwwACgkQsN6d
 1ii/Ey9D+Af/WFr3q+bg/8v5tCknCtn92d5lyYTBNt7xgWzDZX8G6/pngzKyWfedArllp0Pn
 fgIXtMNV+3t8Li1Tg843EXkP7+2+CQ98MB8XvvPLYAfW8nNDV85TyVgWlldNcgdv7nn1Sq8g
 HwB2BHdIAkYce3hEoDQXt/mKlgEGsLpzJcnLKimtPXQQy9TxUaLBe9PInPd+Ohix0XOlY+Uk
 QFEx50Ki3rSDl2Zt2tnkNYKUCvTJq7jvOlaPd6d/W0tZqpyy7KVay+K4aMobDsodB3dvEAs6
 ScCnh03dDAFgIq5nsB11j3KPKdVoPlfucX2c7kGNH+LUMbzqV6beIENfNexkOfxHfw==
In-Reply-To: <20261217183002.GA2764120@bhelgaas>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------7bDvYqzIe2ejQIkUUDASJCyd"

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------7bDvYqzIe2ejQIkUUDASJCyd
Content-Type: multipart/mixed; boundary="------------dMpi4jV0AL2JqgUjPXgYyWtZ";
 protected-headers="v1"; hp="clear"
Message-ID: <ce2c0c75-f09e-464b-9ccd-db917a922134@suse.com>
Date: Thu, 17 Dec 2026 20:51:34 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] xen/pcifront: make sh_info_lock a raw spinlock
To: Bjorn Helgaas <helgaas@kernel.org>, Sasha Levin <sashal@kernel.org>
Cc: Stefano Stabellini <sstabellini@kernel.org>,
 Bjorn Helgaas <bhelgaas@google.com>,
 Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>,
 linux-rt-devel@lists.linux.dev,
 Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>,
 xen-devel@lists.xenproject.org, linux-pci@vger.kernel.org
References: <20261217183002.GA2764120@bhelgaas>
Content-Language: en-US
From: =?UTF-8?B?SsO8cmdlbiBHcm/Dnw==?= <jgross@suse.com>
Autocrypt: addr=jgross@suse.com; keydata=
 xsBNBFOMcBYBCACgGjqjoGvbEouQZw/ToiBg9W98AlM2QHV+iNHsEs7kxWhKMjrioyspZKOB
 ycWxw3ie3j9uvg9EOB3aN4xiTv4qbnGiTr3oJhkB1gsb6ToJQZ8uxGq2kaV2KL9650I1SJve
 dYm8Of8Zd621lSmoKOwlNClALZNew72NjJLEzTalU1OdT7/i1TXkH09XSSI8mEQ/ouNcMvIJ
 NwQpd369y9bfIhWUiVXEK7MlRgUG6MvIj6Y3Am/BBLUVbDa4+gmzDC9ezlZkTZG2t14zWPvx
 XP3FAp2pkW0xqG7/377qptDmrk42GlSKN4z76ELnLxussxc7I2hx18NUcbP8+uty4bMxABEB
 AAHNH0p1ZXJnZW4gR3Jvc3MgPGpncm9zc0BzdXNlLmNvbT7CwHkEEwECACMFAlOMcK8CGwMH
 CwkIBwMCAQYVCAIJCgsEFgIDAQIeAQIXgAAKCRCw3p3WKL8TL8eZB/9G0juS/kDY9LhEXseh
 mE9U+iA1VsLhgDqVbsOtZ/S14LRFHczNd/Lqkn7souCSoyWsBs3/wO+OjPvxf7m+Ef+sMtr0
 G5lCWEWa9wa0IXx5HRPW/ScL+e4AVUbL7rurYMfwCzco+7TfjhMEOkC+va5gzi1KrErgNRHH
 kg3PhlnRY0Udyqx++UYkAsN4TQuEhNN32MvN0Np3WlBJOgKcuXpIElmMM5f1BBzJSKBkW0Jc
 Wy3h2Wy912vHKpPV/Xv7ZwVJ27v7KcuZcErtptDevAljxJtE7aJG6WiBzm+v9EswyWxwMCIO
 RoVBYuiocc51872tRGywc03xaQydB+9R7BHPzsBNBFOMcBYBCADLMfoA44MwGOB9YT1V4KCy
 vAfd7E0BTfaAurbG+Olacciz3yd09QOmejFZC6AnoykydyvTFLAWYcSCdISMr88COmmCbJzn
 sHAogjexXiif6ANUUlHpjxlHCCcELmZUzomNDnEOTxZFeWMTFF9Rf2k2F0Tl4E5kmsNGgtSa
 aMO0rNZoOEiD/7UfPP3dfh8JCQ1VtUUsQtT1sxos8Eb/HmriJhnaTZ7Hp3jtgTVkV0ybpgFg
 w6WMaRkrBh17mV0z2ajjmabB7SJxcouSkR0hcpNl4oM74d2/VqoW4BxxxOD1FcNCObCELfIS
 auZx+XT6s+CE7Qi/c44ibBMR7hyjdzWbABEBAAHCwF8EGAECAAkFAlOMcBYCGwwACgkQsN6d
 1ii/Ey9D+Af/WFr3q+bg/8v5tCknCtn92d5lyYTBNt7xgWzDZX8G6/pngzKyWfedArllp0Pn
 fgIXtMNV+3t8Li1Tg843EXkP7+2+CQ98MB8XvvPLYAfW8nNDV85TyVgWlldNcgdv7nn1Sq8g
 HwB2BHdIAkYce3hEoDQXt/mKlgEGsLpzJcnLKimtPXQQy9TxUaLBe9PInPd+Ohix0XOlY+Uk
 QFEx50Ki3rSDl2Zt2tnkNYKUCvTJq7jvOlaPd6d/W0tZqpyy7KVay+K4aMobDsodB3dvEAs6
 ScCnh03dDAFgIq5nsB11j3KPKdVoPlfucX2c7kGNH+LUMbzqV6beIENfNexkOfxHfw==
In-Reply-To: <20261217183002.GA2764120@bhelgaas>

--------------dMpi4jV0AL2JqgUjPXgYyWtZ
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

T24gMTcuMTIuMjYgMTk6MzAsIEJqb3JuIEhlbGdhYXMgd3JvdGU6DQo+IE9uIFRodSwgRGVj
IDE3LCAyMDI2IGF0IDA4OjA0OjM5QU0gLTA1MDAsIFNhc2hhIExldmluIHdyb3RlOg0KPj4g
UmVhZGluZyBvciB3cml0aW5nIHRoZSBjb25maWcgc3BhY2Ugb2YgYSBwYXNzZWQtdGhyb3Vn
aCBkZXZpY2UgaW4gYSBYZW4NCj4+IFBWIGd1ZXN0IHRocm91Z2ggc3lzZnMgKGxzcGNpLCBv
ciBhbnkgdXNlciByZWFkaW5nDQo+PiAvc3lzL2J1cy9wY2kvZGV2aWNlcy8qL2NvbmZpZywg
d2hpY2ggaXMgd29ybGQgcmVhZGFibGUpIGdvZXMgdGhyb3VnaA0KPj4gcGNpX3VzZXJfcmVh
ZF9jb25maWdfKigpIG9yIHBjaV91c2VyX3dyaXRlX2NvbmZpZ18qKCkuIFRob3NlIGhvbGQg
dGhlDQo+PiByYXcgcGNpX2xvY2sgd2l0aCBpbnRlcnJ1cHRzIGRpc2FibGVkIGFuZCBjYWxs
IHBjaWZyb250X2J1c19yZWFkKCkgb3INCj4+IHBjaWZyb250X2J1c193cml0ZSgpLCB3aGlj
aCB0YWtlIHNoX2luZm9fbG9jayBpbiBkb19wY2lfb3AoKS4gVGhhdCBpcyBhDQo+PiBzcGlu
bG9ja190LCBzbyBvbiBQUkVFTVBUX1JUIGl0IGlzIGEgc2xlZXBpbmcgbG9jayB0YWtlbiBp
biBhdG9taWMNCj4+IGNvbnRleHQsIGFuZCBpdCBjYW4gcmVhbGx5IGJsb2NrLCBiZWNhdXNl
IGRvX3BjaV9vcCgpIGlzIGFsc28gY2FsbGVkDQo+PiB3aXRob3V0IHBjaV9sb2NrIGZyb20g
dGhlIGxvY2tsZXNzIGNvbmZpZyBhY2Nlc3NvcnMgYW5kIHRoZSBNU0kgcGF0aHMuDQo+PiBP
biBvdGhlciBrZXJuZWxzIGxvY2tkZXAgcmVwb3J0cyBhbiBpbnZhbGlkIHdhaXQgY29udGV4
dCBvbiB0aGUgZmlyc3QNCj4+IHN1Y2ggYWNjZXNzIHdoZW4gUFJPVkVfUkFXX0xPQ0tfTkVT
VElORyBpcyBlbmFibGVkLCB3aGljaCBpcyB0aGUgZGVmYXVsdA0KPj4gb24geDg2IHdpdGgg
UFJPVkVfTE9DS0lORy4NCj4+DQo+PiBNYWtlIHNoX2luZm9fbG9jayBhIHJhd19zcGlubG9j
a190LiBUaGUgc2VjdGlvbiBpdCBwcm90ZWN0cyBjb3BpZXMgdGhlDQo+PiByZXF1ZXN0IHRv
IHRoZSBzaGFyZWQgcGFnZSwgbm90aWZpZXMgdGhlIGJhY2tlbmQgYW5kIHBvbGxzIHRoZSBl
dmVudA0KPj4gY2hhbm5lbCB3aXRoIGh5cGVyY2FsbHMsIG1heSBwcmludCBhbmQgbWF5IHF1
ZXVlIHRoZSBBRVIgd29yay4gTm9uZSBvZg0KPj4gdGhhdCBzbGVlcHMuIFdpdGhvdXQgUFJF
RU1QVF9SVCB0aGUgc2VjdGlvbiBhbHJlYWR5IHJ1bnMgd2l0aCBpbnRlcnJ1cHRzDQo+PiBk
aXNhYmxlZCwgYW5kIHVuZGVyIHBjaV9sb2NrIGl0IGRvZXMgc28gb24gUFJFRU1QVF9SVCBh
cyB3ZWxsLg0KPj4NCj4+IEZvdW5kIHdpdGggc2xvY2tkZXAuDQo+Pg0KPj4gRml4ZXM6IDk1
NmE5MjAyY2QxMiAoInhlbi1wY2lmcm9udDogWGVuIFBDSSBmcm9udGVuZCBkcml2ZXIuIikN
Cj4+IFNpZ25lZC1vZmYtYnk6IFNhc2hhIExldmluIDxzYXNoYWxAa2VybmVsLm9yZz4NCj4g
DQo+IEFja2VkLWJ5OiBCam9ybiBIZWxnYWFzIDxiaGVsZ2Fhc0Bnb29nbGUuY29tPg0KPiAN
Cj4gSSBhc3N1bWUgSnVlcmdlbiB3aWxsIHBpY2sgdGhpcyB1cC4NClllcywgd2lsbCBkbyBz
by4NCg0KDQpKdWVyZ2VuDQo=

--------------dMpi4jV0AL2JqgUjPXgYyWtZ--

--------------7bDvYqzIe2ejQIkUUDASJCyd
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsB5BAABCAAjFiEEhRJncuj2BJSl0Jf3sN6d1ii/Ey8FAmskPUYFAwAAAAAACgkQsN6d1ii/Ey8V
vwf9GhAF73eTg2NTC2DFcW/u2f+5v2BT3NdRcxHh9KpK87nUIIfsup8X60yBVB+iPYfPS7a/ZdSC
X17NAhBVOex3SivYcWqmwZpurURT4YbAr9k4GUdRechrj9nzCTcccs4HPyZ6Hm13WS0bv8pBjuWu
4pbn6Eq8/q7fPvKqZoguKeVKph1ThqL9rFbqpj3OAJsjo9ajcgdL1m9yqnp6jd2C/oUw3hrUUTZI
voEgkLes3/ExsIWrZMF2CNXcuJgi0xFEUVTBnun+BHET1JvXEOX4IT4QtHSvj+wd2zLbxkT0M9TJ
xiJoNqyjp1qRPVGuAI6KEGVnKINsdMAFcuWfpDPgvw==
=Zh9+
-----END PGP SIGNATURE-----

--------------7bDvYqzIe2ejQIkUUDASJCyd--
