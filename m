Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.38
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797907666;
	b=2RjqweuAhD6rwGkBcfuLh8UAOwCeDBeJNhI3uIjpkApjafv2KQzUqYAgXL+ZudKyWxHA
	 SruqA+KJnpffOKT1uZSTVIVCLdz7M68Qo84wD8GKeMM6mzB9TlzNKl0V8bqDjs17ULcPd
	 XfSfgP7ZmqeHGc7MlRDBSb9WZDJWYnti8orGPWnd4vcizgUvNPSQ799EYIzr9UnXBb2ip
	 C2ZzMERIq7drQC0vh+1ZsLWkFxvLrwveVCMY13y08Gpf578ja0FZypflVjGoqL5zVc8y9
	 eATUVSLKxpdqYjiQSNTRo4opo/3FL25MRxvMhjSsAGUtvI8xNkrq0jA4Hnk7TLdRDPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797907666;
	h=DMARC-Filter:DKIM-Signature:Subject:Content-Transfer-Encoding:
	 Message-Id:Mime-Version:X-Original-From:X-Lms-Return-Path:Received:Cc:
	 Date:References:User-Agent:To:From:Content-Type:In-Reply-To;
	bh=vAphrxd7lGQ7Q74nsDq9GwDVoeMX3ea2bsyK+r9K30Y=;
	b=y0zLjRE632AIfMiMTVoHSL99rGz0iID/E4C2AdZcZhh5Ma2OzRtJMz2pifyFEc4JqkgG
	 X5u9GkFiVCXoDttv7+GJz+GlLSEQh77cdwJvFsqwAWZW2oXUVkxZA5iOB0G2cbKyzXYDC
	 33A8sq1xdT3oW7Tm3oLwdt2cXax/Wst16aF9orTfLKvN6e02WHsz3m3L3BJ+Q5yvBxhb0
	 yoSEiqSXm/RDGC50S+UgYlmBGLVtzJYFSE0NNQSYYGR8nSsSlVJblbVMSf9j+i3Fd7XQ9
	 L1Oj5nlkX0/aLB1JW9VzSowlGW7Fz6oZ7iPBTmNiUIUvJYtgrjhL29GCWnE5/NdmcLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=yunsilicon.com;
	spf=pass smtp.mailfrom=yunsilicon.com;
	dkim=pass header.d=yunsilicon.com header.i=@yunsilicon.com header.a=rsa-sha256 header.s=feishu2403070942 header.b=MUX1cuPX;
	arc=none smtp.remote-ip=209.127.231.38
Received: from va-2-38.ptr.blmpb.com (va-2-38.ptr.blmpb.com [209.127.231.38])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5940B606A337
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 02:47:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5940B606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=yunsilicon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yunsilicon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yunsilicon.com header.i=@yunsilicon.com header.a=rsa-sha256 header.s=feishu2403070942 header.b=MUX1cuPX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=feishu2403070942; d=yunsilicon.com; t=1797907660; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=vAphrxd7lGQ7Q74nsDq9GwDVoeMX3ea2bsyK+r9K30Y=;
 b=MUX1cuPX8yLTvMFnuykPUL2Bwoknw5ZKr4x108p1ei5schioLKnfuZjf+XlYsZZiv1rtRv
 ctaixAbjd2SarL+fjg7alWEZtzRyHam5ZmlklP3RaWpy6MjpxQIRgSSuaxI3n/4s4EHg+0
 aVml8Ksxxt6/YPs0yO4zYMUveMXUzEs2VXd/EqMG1l0p/+uoQ+N/es6ikG+r4RDZjVSfk4
 t8JvhYoOf5dz75/M7NR1Y2DHpvnAljP7f4IlO+Pdi3/BnPu+ZJ8oFpDAPh+cNs7NhoeSOY
 seoacLYJC/IPoLTbMcnp3SQVVTBPIpSmv2S8J82VzDdTZYpJyyfLBgL8JxZChg==
Subject: Re: [PATCH v3 02/11] net/xsc: add doorbell and cmdq MMIO accessors
Content-Transfer-Encoding: quoted-printable
Message-Id: <70091d22-c805-4b6e-ab1a-ee2f5cd94c55@yunsilicon.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Original-From: Xin Tian <tianx@yunsilicon.com>
X-Lms-Return-Path: <lba+26b29e4cb+8df258+vger.kernel.org+tianx@yunsilicon.com>
Received: from [127.0.0.1] ([180.152.18.210]) by smtp.feishu.cn with ESMTPS; Tue, 22 Dec 2026 10:47:38 +0800
Cc: <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@google.com>, 
	<kuba@kernel.org>, <pabeni@redhat.com>, <leon@kernel.org>, 
	<huangjunxian6@hisilicon.com>, <weihg@yunsilicon.com>, 
	<netdev@vger.kernel.org>, <kerneljasonxing@gmail.com>
Date: Tue, 22 Dec 2026 10:47:36 +0800
References: <20261208120458.692010-3-tianx@yunsilicon.com> <179708466368.3148.18382797266360644587@kernel.org>
User-Agent: Mozilla Thunderbird
To: <netdev-bot+sashiko@kernel.org>
From: "Xin Tian" <tianx@yunsilicon.com>
Content-Type: text/plain; charset=UTF-8
In-Reply-To: <179708466368.3148.18382797266360644587@kernel.org>

On 12/12/2026 10:11 PM, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in ca=
se
> you want to address the nit picks below when you respin.
>
> Low priority / nit picks for your consideration:
>
> - [Low] In drivers/net/ethernet/yunsilicon/xsc/pci/doorbell.c, the
>    comment and the macro name describe bit 31 of the CQ doorbell word=E2=
=80=A6
>
> --
>
> net/xsc: add doorbell and cmdq MMIO accessors
>
> This commit adds doorbell.c to the xsc PCI driver. It contains helpers
> that build and write the TX, RX, CQ and EQ doorbell words, plus helpers
> that read and write the cmdq PID/CID, buffer address and error status
> registers. The helpers are declared in xsc_core.h.
>
>> diff --git a/drivers/net/ethernet/yunsilicon/xsc/pci/doorbell.c b/driver=
s/net/ethernet/yunsilicon/xsc/pci/doorbell.c
>> new file mode 100644
>> index 0000000000000..25aeb1c8de26e
>> --- /dev/null
>> +++ b/drivers/net/ethernet/yunsilicon/xsc/pci/doorbell.c
>> @@ -0,0 +1,134 @@
> [ ... ]
>
>> +/* doorbell words */
>> +#define XSC_TX_DB_DATA0_NEXT_PID_MASK	GENMASK(15, 0)
>> +#define XSC_TX_DB_DATA0_QP_ID_MASK	GENMASK(30, 16)
>> +#define XSC_RX_DB_DATA0_NEXT_PID_MASK	GENMASK(12, 0)
>> +#define XSC_RX_DB_DATA0_QP_ID_MASK	GENMASK(27, 13)
>> +#define XSC_CQ_DB_DATA0_NEXT_CID_MASK	GENMASK(15, 0)
>> +#define XSC_CQ_DB_DATA0_CQ_ID_MASK	GENMASK(30, 16)
>> +#define XSC_CQ_DB_DATA0_ARM		BIT(31)
>> +#define XSC_EQ_DB_DATA0_NEXT_CID_MASK	GENMASK(10, 0)
>> +#define XSC_EQ_DB_DATA0_EQ_ID_MASK	GENMASK(21, 11)
>> +#define XSC_EQ_DB_DATA0_ARM		BIT(22)
> [ ... ]
>
>> +void xsc_arm_cq(struct xsc_core_device *xdev, u32 cqn, u32 next_cid,
>> +		u8 solicited)
>> +{
>> +	/* Writing DB_CQ_FUNC arms the CQ either way; this bit only selects
>> +	 * between arm-next (0) and arm-solicited (1).
>> +	 */
>> +	u32 db =3D FIELD_PREP(XSC_CQ_DB_DATA0_NEXT_CID_MASK, next_cid) |
>> +		 FIELD_PREP(XSC_CQ_DB_DATA0_CQ_ID_MASK, cqn) |
>> +		 FIELD_PREP(XSC_CQ_DB_DATA0_ARM, !!solicited);
> [Severity: Low]
> This isn't a bug, but does the name XSC_CQ_DB_DATA0_ARM describe bit 31
> correctly?
>
> The comment above says that writing DB_CQ_FUNC always arms the CQ, and
> that bit 31 only chooses arm-next (0) or arm-solicited (1). The bit is
> also filled from the solicited argument. Both of those conflict with a
> name that reads as an arm-enable bit.
>
> The EQ doorbell next to it uses the same naming pattern for a bit that
> really does enable arming:
>
> xsc_update_eq_ci() {
>      ...
> 		 FIELD_PREP(XSC_EQ_DB_DATA0_ARM, !!arm);
>      ...
> }
>
> A later caller that goes by the macro name and the EQ pattern could set
> the bit to 1 to mean "arm" and get solicited-only events instead.
>
> Current callers, for example xsc_cq_notify_hw_rearm(), pass
> solicited=3D0, which matches the comment. If the name is right and the
> comment is wrong, then passing 0 on every rearm would leave the CQs
> unarmed.
>
> Could the macro be renamed to something like XSC_CQ_DB_DATA0_SOLICITED?
> Or could the comment be fixed instead, whichever one matches the
> hardware?

OK, We will rename the macro to match its actual meaning.


Thanks,

Xin

>> +
>> +	writel(db, xdev->bar + DB_CQ_FUNC_MEM_ADDR);
>> +}
>> +EXPORT_SYMBOL_GPL(xsc_arm_cq);
> [ ... ]
>
