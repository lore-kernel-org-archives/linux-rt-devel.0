Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.240.192.165
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797837177;
	b=aBFB66IIbUzEcPwCgCGCq7MrdF9cQvmv3XNZr+WBXlTMHfn8XKDefArt2obrDyp5Vohf
	 F07yufYHdHadjnc7Q1fPwtJZBcWbqydeRCNRVXcj2w9G0mHSUM7OmvukHXGTBTU3Tsr6j
	 VazptwXdbIaZouOq0yjVOLIxmumTj5QwiibRiiDq+mr+Jx+fsDZYtbc5tezgguc/dRDdG
	 8r5lR7J9jt7HsFkz/npDIKCRs+T6P6qsCs671JiRBUuZgkKjDgbPYcfn6VJyOq02kuLsj
	 L+heRZQjVLlgBBLJ0AVRTDfW8I1v0WEypsniinFp8mjkrK4oDXNntb5tZdfbmgTZGaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797837177;
	h=DMARC-Filter:Received:Received:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-DKIM-Results:X-DNSRBL:X-SPAM-SOURCE-CHECK:X-MAIL;
	bh=/G57FRC9m7qFLnaXBl5KGMZP06WNOyfDYRI0fTsQ0g8=;
	b=TwwIr7NMUUyFuNaPfRH7wGa+OQ6ovHJvzeTcX29osTVHlIN28/dYU9YZgncq4XrHtsZ8
	 r68kLSXHXaQZowJUNqd/WNTu64fvTBssaoZtVz1mz70lzbwEthW0zkYDUQREu13BiQ+dj
	 NRCCC7PMLvBrXCbERGYtWViSLT7UO1ySNbF6USrOA8lDI7p160jHzGrilAQJ8RbAyVCGF
	 fzIbqVpde5lU5qjwTm8PYX7BABuGZZCvPyghFbsbQK+6prNp1fidD6XKyPt6yHuy8Usod
	 20DM/gBzxUpuaHVNXJsqId7+b7RLhL0ay3e+x92RvzdqX0vWo+pO6eOK/hCFfUhSeGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=siengine.com;
	spf=pass smtp.mailfrom=siengine.com;
	arc=none smtp.remote-ip=43.240.192.165
Received: from mail03.siengine.com (mail03.siengine.com [43.240.192.165])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5C2D606A31A;
	Mon, 21 Dec 2026 07:12:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5C2D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=siengine.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siengine.com
Received: from dsgsiengine01.siengine.com ([10.8.1.61])
	by mail03.siengine.com with ESMTPS id 6BL7BU1p000559
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Mon, 21 Dec 2026 15:11:30 +0800 (+08)
	(envelope-from yao.yuan@siengine.com)
Received: from SEEXMB03-2019.siengine.com (SEEXMB03-2019.siengine.com [10.8.1.33])
	by dsgsiengine01.siengine.com (SkyGuard) with ESMTPS id 4jt8VV2WY8z4W7GW;
	Mon, 21 Dec 2026 15:08:18 +0800 (CST)
Received: from SEEXMB03-2019.siengine.com (10.8.1.33) by
 SEEXMB03-2019.siengine.com (10.8.1.33) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 15:11:29 +0800
Received: from SEEXMB03-2019.siengine.com ([fe80::23e0:1bbb:3ec9:73fe]) by
 SEEXMB03-2019.siengine.com ([fe80::23e0:1bbb:3ec9:73fe%16]) with mapi id
 15.02.2562.058; Mon, 21 Dec 2026 15:11:29 +0800
From: =?gb2312?B?WXVhbiBZYW8v1KzSog==?= <yao.yuan@siengine.com>
To: Peter Zijlstra <peterz@infradead.org>
CC: "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
        "linux-rt-devel@lists.linux.dev" <linux-rt-devel@lists.linux.dev>
Subject: [RFC] sched/core: Large discrepancy in reported CPU usage on
 PREEMPT_RT
Thread-Topic: [RFC] sched/core: Large discrepancy in reported CPU usage on
 PREEMPT_RT
Thread-Index: Ad2RFYtr0YUkvjpsR2+ibZ1IzEU61A==
Date: Mon, 21 Dec 2026 07:11:29 +0000
Message-ID: <5d30931cc8d747d68e3210ea2c16e682@siengine.com>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
Content-Type: text/plain; charset="gb2312"
Content-Transfer-Encoding: base64
X-Mailing-List: linux-rt-devel@lists.linux.dev
List-Id: <linux-rt-devel.lists.linux.dev>
List-Post: <mailto:linux-rt-devel@lists.linux.dev>
List-Help: <mailto:linux-rt-devel+help@lists.linux.dev>
List-Subscribe: <mailto:linux-rt-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-rt-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-rt-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-DKIM-Results: [10.8.1.61]; dkim=none;
X-DNSRBL: 
X-SPAM-SOURCE-CHECK: pass
X-MAIL:mail03.siengine.com 6BL7BU1p000559

SGkgUGV0ZXIgYW5kIGFsbCwNCg0KSSByZWNlbnRseSBub3RpY2VkIGEgbGFyZ2UgZGlzY3JlcGFu
Y3kgaW4gQ1BVIHVzYWdlIG9uIGFuIGFybTY0IGtlcm5lbCBiYXNlZCBvbiA2LjYuODctcnQ1NC4g
DQpUaGUgc2FtZSBhcHBsaWNhdGlvbiBzaG93ZWQgMTEtMTIlIENQVSB1c2FnZSBpbiBhIExpbnV4
IGd1ZXN0IHJ1bm5pbmcgb24gTDRSZSBhbmQgMjEtMjMlIG9uIGJhcmUgbWV0YWwuDQoNCldlIHJl
cHJvZHVjZWQgdGhlIG92ZXJjaGFyZ2Ugb24gYmFyZSBtZXRhbCB3aXRoIFBSRUVNUFRfUlQgZW5h
YmxlZCBhbmQgVFRXVV9RVUVVRSBkaXNhYmxlZC4gDQpJbiBhIHBpcGUgdGVzdCB3aXRoIHRoZSBy
ZWFkZXIgYW5kIHdyaXRlciBwaW5uZWQgdG8gZGlmZmVyZW50IENQVXMsIHRoZSByZWFkZXIgc3Bl
bnQgYSBtZWRpYW4gb2YgMjAgdXMgYmV0d2VlbiBzd2l0Y2gtaW4gYW5kIHN3aXRjaC1vdXQgYnV0
IHdhcyBjaGFyZ2VkIGEgbWVkaWFuIG9mIDE2NyB1cy4NCg0KSSBzdXNwZWN0IHRoZSB3YWtpbmcg
Q1BVIHVwZGF0ZXMgdGhlIHRhcmdldCBycSBjbG9jayB3aGlsZSB0aGUgdGFyZ2V0IENQVSBpcyBz
dGlsbCBpZGxlLiANCklmIF9fc2NoZWR1bGUoKSB0aGVuIHNraXBzIHRoZSBjbG9jayB1cGRhdGUs
IHRoZSByZWFkZXIgbWF5IGJlIGNoYXJnZWQgZm9yIHRpbWUgc3BlbnQgd2FpdGluZyBmb3IgdGhh
dCBDUFUgdG8gbGVhdmUgaWRsZS4NCg0KSSB0cmllZCB0aGUgZm9sbG93aW5nIGNoYW5nZSBpbiB3
YWtldXBfcHJlZW1wdCgpLg0KDQpgYGBkaWZmDQotCWlmICh0YXNrX29uX3JxX3F1ZXVlZChycS0+
Y3VycikgJiYNCisJaWYgKHJxLT5jdXJyICE9IHJxLT5pZGxlICYmDQorCSAgICB0YXNrX29uX3Jx
X3F1ZXVlZChycS0+Y3VycikgJiYNCgkgICAgdGVzdF90c2tfbmVlZF9yZXNjaGVkKHJxLT5jdXJy
KSkNCgkJcnFfY2xvY2tfc2tpcF91cGRhdGUocnEpOw0KYGBgDQoNClRoZSBtZWRpYW4gY2hhcmdl
IGRyb3BwZWQgdG8gYWJvdXQgMjAgdXMuIFRoZSBtZWRpYW4gdGltZSBmcm9tIHNjaGVkX3dha2lu
ZyB0byBzd2l0Y2gtaW4gc3RheWVkIGF0IDE1MiB1cy4NClNvLCBJIHRoaW5rIHRoZXNlIHJlc3Vs
dHMgc3VnZ2VzdCB0aGF0IHdoZW4gYW4gaWRsZSBDUFUgaXMgd29rZW4gcmVtb3RlbHksIHBhcnQg
b2YgaXRzIGlkbGUtZXhpdCBsYXRlbmN5IG1heSBiZSBjaGFyZ2VkIHRvIHRoZSB3YWtlZS4NCg0K
RG8geW91IHRoaW5rIHRoaXMgc2hvdWxkIGJlIGZpeGVkIGluIHRoZSBzY2hlZHVsZXI/DQpJZiBz
bywgaXMgdGhlIGlkbGUgY2hlY2sgYWJvdmUgYXBwcm9wcmlhdGUsIG9yIHNob3VsZCBpdCBiZSBs
aW1pdGVkIHRvIGRpcmVjdCByZW1vdGUgd2FrZXVwcz8gDQpUaGUgYnJvYWRlciBjaGVjayBjYW4g
YWRkIGEgY2xvY2sgcmVhZCBvbiBsb2NhbCBpZGxlIHdha2V1cHMuDQoNCkkgYWxzbyBjYW1lIGFj
cm9zcyBhIE5vdmVtYmVyIDIwMjYgcmVwb3J0IGJ5IFJhZHUgVG9hZGVyIChXaXRoIEdQVCkgOg0K
aHR0cHM6Ly9sa21sLnJlc2Nsb3VkLml1LmVkdS9oeXBlcm1haWwvbGludXgva2VybmVsLzI2MTEu
MC8xNjM3NS5odG1sDQphYm91dCBpZGxlIHRpbWUgYmVpbmcgY2hhcmdlZCB0byBhIHRhc2sgdW5k
ZXIgc2NoZWRfZXh0IGluIGEgMTYtdkNQVSB4ODZfNjQgS1ZNIGd1ZXN0Lg0KSW4gb25lIHRlc3Qs
IHRoZSByYXRpbyBvZiBjZ3JvdXAgQ1BVIHRpbWUgdG8gbWVhc3VyZWQgYnVzeSB0aW1lIGZlbGwg
ZnJvbSAyLjAwIHRvIDAuOTYgd2l0aCB0aGUgZml4Lg0KDQpUaGF0IGZpeCB3ZW50IGludG8gdGlw
L3NjaGVkL2NvcmUgYXMgYjI1MTM2MGNiMmU2ICgic29mdGlycTogVHJlYXQgYW4gaW50ZXJydXB0
ZWQgaWRsZSB0YXNrIGFzIGlkbGUgaW4gdGlja19pcnFfZXhpdCgpIikuIA0KQnV0IGl0IGFkZHJl
c3NlcyBzY2hlZF9jbG9jayByZXN5bmNocm9uaXphdGlvbiBvbiBpZGxlIGV4aXQsIHNvIEkgc3Vz
cGVjdCB0aGUgY2F1c2UgaXMgZGlmZmVyZW50IGhlcmUuDQoNClJlZ2FyZHMsDQpZYW8NCg==
