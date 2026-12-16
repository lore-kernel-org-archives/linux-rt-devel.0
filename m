Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416732;
	b=ImMCEqsaeTkJ1RO2vnjORA5o93+In9M/fHxtlX9X80inv5/8/PmQMIc4VF/0oAmZ8JkB
	 QAkwIo8S5gAbZ+rq4P1OrXuhlmHrjRR7gOrgn/6hOUoHLqV3cxHDwUdX0qoYZwn0WKdA3
	 67+uyNKpVbf+LsEnPccKFKrUystR8JAeu68dM0u9P0hptXITKnqn1EF+HN/sOVEREvso5
	 tQRDcvjwl3y/o/ZT7ApAYU1gK/mCTt0a9RU8QxUrLrIUgmynXkXqabkecRwIY8eulCKp1
	 58SLPJ7HjWprahppV9WNFu7E2ysu/Ojqu79pXV33jxmZX97K8hxoKnJNX42Wl/JldKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416732;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=J121v9yFzWnLBLNf6RohZM6kvVKSOECrSJU/lYpwgVA=;
	b=Qmjyo0qNlE1hei7gE1Qa7sqTpzPpxfKPMltzwhiAJ4bRd5MT8qY6OSTXMj6YBlWh54h6
	 MWwM0ek0IRCPznDcXFQEgPDXStBFUqbWy+VA1Vz1H31kvlX00rl0Bzq4yNCu0A8RBexsC
	 gMvYUpmDwUToaX5xreDogWDxprYb1ahvhwLSYf25WJUYThuwVaHpfIymZ08YGJq71VkJr
	 NqPyZBbmzZyCzGjSj17/4wlxZXfKc4RV5RlN2vLnIN6DENOaby56mzPgS88pglBcgS5Cy
	 +rZm8rkFh1QgySyEZ/0VDkn4duvpDTQq1jX+qHhuHp2VzEDh9pTQ2oxeblNCvmT5T5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b="/Wf2NXd6";
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=wjmxEhvP;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06AD9606A333
	for <linux-rt-devel@lists.linux.dev>; Wed, 16 Dec 2026 10:25:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06AD9606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=/Wf2NXd6;
	dkim=pass (2048-bit key, unprotected) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=wjmxEhvP
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=From:To:Subject:Date:Message-ID; t=1797416705; bh=J121v9yFzWnLBLNf6RohZM6
	kvVKSOECrSJU/lYpwgVA=; b=/Wf2NXd6h/O0cYizqWPe2xse29q4MKzyTRE3IA7vF7u2HcXQF4
	N8btSfEoR+ffnkTMX/07yR1CKPdFLTAB6RBQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=From:To:Subject:Date:Message-ID; t=1797416705; bh=J121v9yFzWnLBLNf6RohZM6
	kvVKSOECrSJU/lYpwgVA=; b=wjmxEhvPEpy3jRjkkOUd07gnk+ozBleu/CVbF6/dXr92pz7iDs
	immsCazmtCG2S2nidpISgAo2x3X1YfcocJjIJkC9OoinCCdu5erzRgYqBkZCE0yPRCcp1Rla0PA
	sYkuwQ06pvo+LxfRpkfVwhl041a6qyAa2vL5htIHiV44OXzUVslOKuwcruhrf2pgIKW6phIaUUp
	DDBCgm89gy83CunCp3rmnP8fBEbkun6H+mgqFDU5iUtEstG+/vz/5RGAmxaTbFtwergXmAD2AXz
	1J5eAGDCmVN35tEPNvYxVz7u7q2Jr6ebvSDe4mw5k9wpVieBnP3P44cDxn9exg482Jg==;
Message-Instance: m=1; h=sha256:KkbrGRsdCuftUGcnOLSI4zrucdQjvWiJPp4cslJa
	U5E=:73AC9iO7H979+6k5ksRti2E2gCcRuty0dAUpegCEHI0=;
DKIM2-Signature: i=1; m=1; t=1797416705; d=mainlining.org; mf=PHNldG90YXVA
	bWFpbmxpbmluZy5vcmc+; rt=PGRhdmVtQGRhdmVtbG9mdC5uZXQ+,PHJvc3RlZHRAZ29vZG1p
	cy5vcmc+,PGFiZWx2ZXNhQGtlcm5lbC5vcmc+,PGFncm9zc0BrZXJuZWwub3JnPg==,PGFuZGVy
	c3NvbkBrZXJuZWwub3JnPg==,PGNscmt3bGxtc0BrZXJuZWwub3JnPg==,PGNvbm9yK2R0QGtl
	cm5lbC5vcmc+,PGVkdW1hemV0QGtlcm5lbC5vcmc+,PGVsZGVyQGtlcm5lbC5vcmc+,PEZyYW5r
	LkxpQGtlcm5lbC5vcmc+,PGtvbnJhZHliY2lvQGtlcm5lbC5vcmc+,PGtyemsrZHRAa2VybmVs
	Lm9yZz4=,PGt1YmFAa2VybmVsLm9yZz4=,PHJvYmhAa2VybmVsLm9yZz4=,PHZrb3VsQGtlcm5l
	bC5vcmc+,PGJpZ2Vhc3lAbGludXRyb25peC5kZT4=,PGxpbnV4LXJ0LWRldmVsQGxpc3RzLmxp
	bnV4LmRldj4=,PGFuZHJldytuZXRkZXZAbHVubi5jaD4=,PGtvbnJhZC5keWJjaW9Ab3NzLnF1
	YWxjb21tLmNvbT4=,PHBhYmVuaUByZWRoYXQuY29tPg==,PGRldmljZXRyZWVAdmdlci5rZXJu
	ZWwub3JnPg==,PGRtYWVuZ2luZUB2Z2VyLmtlcm5lbC5vcmc+,PGxpbnV4LWFybS1tc21Admdl
	ci5rZXJuZWwub3JnPg==,PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+,PG5ldGRldkB2
	Z2VyLmtlcm5lbC5vcmc+; s=v2-ed25519-20261206:ed25519-sha256:J5e7KSMF4Vxe+7Lj
	qHdsWXTfhX7kus+tngvDm7zavqwpDgT/13mzBoTuwxCcbkvYXUc34MPuUeY6LBM8SaI6DQ==|
	v2-mldsa44-20261206:mldsa44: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
	AAAAAAAAAA0TJDM=|v2-rsa-20261206:rsa-sha256:HElN/8SYgPIzi0ZjG276qQZVzOpW
	YKMLuaHKagrkAOY6lUfhG4n3w8u+rAre2RM7yyVVuGccit630sFL7swYWV0GsqkyTI8mQeiB
	vg6/9owQ1U+yWHInOq2+dP8e6K7pVqNw8Oi8KIpuXBNYd+Ph5Zqf54L3fhF7kqg9v692m9oF
	J65jpHnrp3HCCzxCbfUxDFaK9CsFDDYKwSfNZwCzjy4F54M6X6qCRyBS3waa8/ebH3dn5Rb0
	Ym66o0hy2TyKmZ0yeA8faQNpeiRHhcsAApwXrqKBUyxRVoFGppTz38vabF8C9k4tnNRPe2Tj
	CE+0RhpQmmwcfED/9WS8i+4ZQw==;
Message-ID: <9d39cd54-e831-4409-922d-af3c26dfcab3@mainlining.org>
Date: Wed, 16 Dec 2026 13:25:03 +0300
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
Subject: Re: [PATCH v3 16/16] arm64: dts: qcom: sdm630: add IPA node
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Alex Elder <elder@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Andy Gross <agross@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org,
 devicetree@vger.kernel.org, linux-rt-devel@lists.linux.dev
References: <20261213-qcom-ipa2-support-v3-0-1f3397d83fa1@mainlining.org>
 <20261213-qcom-ipa2-support-v3-16-1f3397d83fa1@mainlining.org>
 <645751ed-7104-439f-8e01-5d7fc382a829@oss.qualcomm.com>
Content-Language: ru-RU, en-US
From: Nickolay Goppen <setotau@mainlining.org>
In-Reply-To: <645751ed-7104-439f-8e01-5d7fc382a829@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


16.12.2026 13:22, Konrad Dybcio пишет:
> On 12/13/26 8:14 PM, Nickolay Goppen wrote:
>> Describe the IPA v2.6L node on SDM630, including its register and
>> shared-memory regions, IPA interrupt, clocks, interconnects, and the
>> four AP BAM pipes, plus the IPA BAM DMA controller node.
>>
>> The ipa_bam node shares the IPA core clock (RPM_SMD_IPA_CLK), as the
>> vendor DT does for the BAM within the IPA block.  Because bam_dma
>> holds the clock prepare across runtime suspend (clk_disable is a
>> no-op for SMD RPM clocks), the IPA clock stays voted while the BAM
>> driver is probed; this is a power tradeoff of the two-driver split
>> and does not affect IPA runtime-suspend correctness.
>>
>> Both nodes default to status = "disabled", as other Qualcomm SoC dtsi
>> files do; boards that use IPA enable them.
>>
>> The IPA node declares a memory-region pointing at a reserved-memory
>> node with an iommu-addresses property.  This reserves the IOVA range
>> of the IPA v2.x system table window (0xfd900000, 1 MiB) in the IOMMU
>> DMA allocator: the driver maps the window directly at that IOVA, and
>> without the reservation the allocator could hand out an overlapping
>> IOVA and the mapping would fail.
> What's the reason for this?
>
> Overall, the patch still has the general 'midway through LLM
> development' smell, please keep all of the notes and comments in
> your fork
>
This address appeared on initial porting. There was a context fault with 
this address, and mapping
solved this issue. I'll add a comment in next respin.

> [...]
>
>> +			interconnects = <&a2noc MASTER_IPA &bimc SLAVE_EBI>,
>> +					<&a2noc MASTER_IPA &snoc SLAVE_IMEM>,
>> +					<&gnoc MASTER_APSS_PROC &snoc SLAVE_IPA>;
>> +			interconnect-names = "memory", "imem", "config";
> In general, one item a line please
>
> Konrad

-- 
Best regards,
Nickolay

