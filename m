Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796727998;
	b=tMxFs2/W0q15YDkhchKfhgj/XtF2O+RSwkAUbimtcIJBcptLwiCTnW3l0fBhXSec1x7J
	 woYuVZAOWHDILIr5PRUvqzPor53I3sNBQmqSSabWPgtkXd6BTBpqLx9hJdKQdWY8nLSgi
	 AHGEzFUmcMyS5WH+wvhS0JaWaNw/fG4hRT2U3G0415t8WM/XvKUstVdd7gMWZI6BR0Rs5
	 r0VDq8IhCaJ2tEPSElK6SeNoHc8woevpj8U1hvdjxFfIVax/gZsjKZs4zAZleqyurl/c2
	 o+7kRyv74r/ur3Fi0PibObcLXeSPAFBjlk1j1brYvlqKHXwc4btKj0mmQPvmiJCoFKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727998;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=r6ZexG4rmZ8cAVw0pUtIcQFfESepZmtA/GZsUns5sZk=;
	b=l7QsToBKl32Jq03xnqb8931o73dOVD14dKTVb9mvD2WCsfwXXanYEUUcBQe6OUIVdt4V
	 Ri2hWqh++qzcHCJiVpFbWsyL36j41Mz+eKIOvLPYizl10iEFWvNHeDGQuDy+Lcist5E8c
	 1BYOf7SApwQapeI6Dfh5vKzaDIW0lDnfcN0dG6Bka0ORZqkbZZBy28CyguMtIWiKxgHWK
	 cguxA565ewcSKunRblK8WaZeePdc/qwwNYbHI4ktTcS8WLXgofEFO3r9W8/l2pADSFjs4
	 ngHa+xjVMBuTR+nyrs9CZ51NjgkP0GuQ1d1ukGLZvDi820bU5juHmGZboMlN6e7Da7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=UVtNYUi3;
	arc=none smtp.remote-ip=212.227.15.4
Received: from mout.web.de (mout.web.de [212.227.15.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D016606A31D
	for <linux-rt-devel@lists.linux.dev>; Tue,  8 Dec 2026 11:06:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D016606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=UVtNYUi3
DKIM2-Signature:  i=1; m=1; t=1796727995;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGxpbnV4LXJ0LWRldmVsQGxpc3RzLmxpbnV4LmRldj4=;
 d=web.de;
 s=s29768273:rsa-sha256:bGPtfuozUXJEcumn/4vNJilktzEa
   RSki1zqxVFRG22QelrSdNPaTaD6Srk4lxMVNm1CxyNhnORwXHOOcGyehfW1QYXKKrthvMVlLsoS
   KsVQLt8lCvdsoz8z50rR/PYxHWNXTNk7MI70xaVXKD/g5JS1MRW8arvTMy8SA0sQsppxiGdAJfB
   Og0zMn5Y57C198vB/iBylaBmXa0EyXap9wPVWT9daGuhki5Q6j4KvjDzN2oGGRKIwnrAYtXfnkI
   GPzOukTCTQ2ciDikKi8zb7IPxDna3elyUv1JJR5Go+a8kuCVvqHfAOjpzVm0ltvRiPoNDB1/RPg
   JvOpksalSyOuIA==;
Message-Instance:  m=1;
 h=sha256:
   r9NidNa/6sz7+6nE7mXjDT3xkbrJcWcPmhJuoDwOB6o=:
   4hV0ZpN1ASVUPkCGi2HnTU542Y/LKdOP/dPcH4TYt18=,
  sha512:
   3fPnfiqTRoOrI+JBwfnRJCeeLlrXLlSUYAdieZvPD84AWUSKxOK+7uuV7AOuNmm59WvgNvCG4EdvRwvCO36/GQ==:
   N3K+OwB8sXJIdQIj+beWrOYXypDA1LaxkbopiHQVwMDi3dxz28nveD3MSdr0vCqvHBkyVvQuNyICSJRD7wDHIg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1796727944; x=1797332744; i=markus.elfring@web.de;
	bh=r6ZexG4rmZ8cAVw0pUtIcQFfESepZmtA/GZsUns5sZk=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=UVtNYUi3qGL1BaXCet/Kzh3d5mtEXKxIv2zLeeLoKEVcIYENUTqs46fHegn+76/8
	 7HA6Axy1/5TvFa+72QihYUpWvUTkVjjOLG+DM6YGbU3I7d82Z5FNYbgQt1+yNqfot
	 iCnAV4W26Ac7hlUx1nzakmTfatg3kdI2n2GaQekIK3qEcjG9sDpDp+D4xKRqvCvDB
	 aeSXrXfysZtTlytVz0HEHp8xrVHxAw5SaosDJuF+NA0Wg2CvTye65BthjFk81Bw5Z
	 55ULUZH96dFq9MeyzDYa+de+5BaeZ+whXlhjcLY1PrsDp9cWtPrDZSqG7akjbOwcX
	 IfXy3dlfhtHiba9G4A==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb005
 [213.165.67.108]) with ESMTPSA (Nemesis) id 1N4vNQ-1yZ8a338zM-00wpCn; Tue, 08
 Dec 2026 12:05:43 +0100
Message-ID: <d7f436eb-6764-4e59-b082-2d38da91cf6f@web.de>
Date: Tue, 8 Dec 2026 12:05:32 +0100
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
Subject: Re: mfd: qcom-pm8xxx: use raw spinlock for SSBI regmap
To: ShanShanZhang <shanshanzhang711@gmail.com>, mfd@lists.linux.dev,
 linux-rt-devel@lists.linux.dev, linux-arm-msm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
 Abhijeet Dharmapurikar <quic_adharmap@quicinc.com>,
 Clark Williams <clrkwllms@kernel.org>, Jia-Ju Bai <baijiaju1990@gmail.com>,
 Lee Jones <lee@kernel.org>, Sebastian Andrzej Siewior
 <bigeasy@linutronix.de>, Steven Rostedt <rostedt@goodmis.org>
References: <20261207065439.18991-1-shanshanzhang711@gmail.com>
 <a9a99a20-1a30-48fb-870b-308dc87d4183@web.de>
 <20261208090406.214377-1-shanshanzhang711@gmail.com>
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20261208090406.214377-1-shanshanzhang711@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Provags-ID: V03:K1:xSHjWDZW4rGSyJVy1OtccsRvBjuJaRyQ2dmUk2ibA/CFgp69Wjp
 LIuU96/dLOeGgurKw4C5jtUK0IkeqN8YL0r+yV8+kVI+n+nh/n9sReQ/2ht/MBeMUSNxuPj
 l7QTnW1nazxU0e1G26P29JCrHMydFKqzqiZbkbwb9rLRayMK6I2fIBWsxCtJffEdroTBA5s
 iXpEqIX+OO5mj2pOjFHkQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:FEWJiTfA3F0=;xRHthqLj5LJwrS+ywStXFdmAqcB
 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

> I would use it in a separate cleanup patch that converts the whole
> file to the guard() API.  This patch is a PREEMPT_RT bug fix and I
> want to keep it to the lock-type conversion only, so I have not
> applied guard() here.  I'm happy to send a follow-up cleanup if you
> think it is worth it.
The desire is evolving also for wider applications of scope-based resource management,
isn't it?

Regards,
Markus
