Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797927925;
	b=W0+lQgUALHVgZ5V7HsVoQ0WhEPhmZrj6t8zZ4rjIlAakVk40aBkiAt93FGYmP3C6Wzl0
	 VhHdyy05cLgseKxo43i15/LwdlM4A25NRMthVKfi15G7SA/Yos/u6RzHJlwJqzNYn2bO5
	 T4GklFhExI2C6c+irjbwsJ09a1G/pZxJFjZn/9yAQmivMOVSMRRwOx91EIqz6BHTGtZzh
	 2ur02WJSy9QNxBsquVwV+ktdGKYn7LAsJhL7nb/OwoMtx22Vg9qBI0ZP0r7JUcSnwFxWZ
	 W+rCxQxHApGn4hzVTs962D6ODm0LUXNG8UXa2e2h8mGXY7lG+BqlawWunFnfs4v4YhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797927925;
	h=DMARC-Filter:DKIM-Signature:X-Lms-Return-Path:Mime-Version:
	 Content-Type:To:Cc:From:In-Reply-To:References:User-Agent:Subject:
	 Date:Message-Id:X-Original-From:Content-Transfer-Encoding:Received;
	bh=3RT6JWBfZAKaahJWGlaELrfzay9vrJes7M7ueDZZYDw=;
	b=q1exE8QmyggqCiKIPDKF9DMR9aUNYEeEhsQkdF9CG9gDN5wS5XHv7lE8B1xGLTmmXxgY
	 0ZnOV8hIaPVKxd6czBSik3k0f6e49ymo8N7grcZSFt/g7ZQN/ey/gxG0vn9D5+mtfxGBM
	 8e4MiMpySOXJsHLQLz6wX+2K30qjx8ZHyzmVT9N1f/QSY1lqg8erQSkF2MK85OgMpPzPd
	 xn1f3eS6+9V0oAelH3n12l5EFRo4DdnP2rxzdfyV1akiR34k/cPpjgkx7Y0OGaSjL5vz+
	 IZRWrurf2WY97fCL1FqbCGM3yjk2Ekq39SZ9+TJztUOJXUnkBhNxZR2GlfLp7Qeimdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=yunsilicon.com;
	spf=pass smtp.mailfrom=yunsilicon.com;
	dkim=pass header.d=yunsilicon.com header.i=@yunsilicon.com header.a=rsa-sha256 header.s=feishu2403070942 header.b=c05zcMFH;
	arc=none smtp.remote-ip=209.127.231.19
Received: from va-2-19.ptr.blmpb.com (va-2-19.ptr.blmpb.com [209.127.231.19])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C77E606A339
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 08:25:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C77E606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=yunsilicon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yunsilicon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=yunsilicon.com header.i=@yunsilicon.com header.a=rsa-sha256 header.s=feishu2403070942 header.b=c05zcMFH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=feishu2403070942; d=yunsilicon.com; t=1797927912; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=3RT6JWBfZAKaahJWGlaELrfzay9vrJes7M7ueDZZYDw=;
 b=c05zcMFHBNxFEO+2DnmjHZ1v0+59FSUvdV3emAItGuFoWreepgXf+dJQomL4IlGMRd2kx6
 J15LIBocEqebptFn55VOQnc9zY9/b9EqdhgROF7XG7VKtDTaeYyIsDO1VxJZAxR1DWgkfF
 lZpPpaZLSbKDUtjBLm7Pf68oUeThBuS0PIODX5LNTVJ7ueS+EssbrmLx94UyvFxtU07fh4
 362dj+Czfl2799c6X3olqdmg6vQsvSkoAiGB7ifvnSScOHLQUnPWzZmrx9Bq6LBLY7aSBq
 rBE/CDKmYvRGxRd/NNCvLIBEi80iiC2niuy1lck6dmKzMJvSrMHTyf80CWvevg==
X-Lms-Return-Path: <lba+26b2a33e7+fcd2d8+vger.kernel.org+tianx@yunsilicon.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
To: <netdev-bot+sashiko@kernel.org>
Cc: <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@google.com>, 
	<kuba@kernel.org>, <pabeni@redhat.com>, <leon@kernel.org>, 
	<huangjunxian6@hisilicon.com>, <weihg@yunsilicon.com>, 
	<netdev@vger.kernel.org>, <kerneljasonxing@gmail.com>
From: "Xin Tian" <tianx@yunsilicon.com>
In-Reply-To: <179708466625.3148.430712742411896847@kernel.org>
References: <20261208120503.692010-5-tianx@yunsilicon.com> <179708466625.3148.430712742411896847@kernel.org>
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 04/11] net/xsc: query HCA capabilities and reset function resources
Date: Tue, 22 Dec 2026 15:59:49 +0800
Message-Id: <c63870ba-1423-459c-9e50-90fc934f1d52@yunsilicon.com>
X-Original-From: Xin Tian <tianx@yunsilicon.com>
Content-Transfer-Encoding: quoted-printable
Received: from [127.0.0.1] ([180.152.18.210]) by smtp.feishu.cn with ESMTPS; Tue, 22 Dec 2026 16:25:09 +0800

On 12/12/2026 10:11 PM, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 1
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] xsc_cmd_query_hca_cap()
>    (drivers/net/ethernet/yunsilicon/xsc/pci/main.c) sends QUERY_HCA_CAP=
=E2=80=A6
> - [Low] net/xsc: unvalidated firmware shift exponents in
>    xsc_cmd_query_hca_cap()
>
> --
>
> net/xsc: query HCA capabilities and reset function resources
>
> At probe, this commit queries the HCA capabilities from firmware. These
> include the max CQ size, segment counts, QP depth, MAC port, MSI-X range,
> PCIe number and PF id. It then issues a function reset so that a rebind
> starts from a known state.
>
>> diff --git a/drivers/net/ethernet/yunsilicon/xsc/common/xsc_cmd.h b/driv=
ers/net/ethernet/yunsilicon/xsc/common/xsc_cmd.h
>> index 4dc650f836865..b9ddacc8b9d9a 100644
>> --- a/drivers/net/ethernet/yunsilicon/xsc/common/xsc_cmd.h
>> +++ b/drivers/net/ethernet/yunsilicon/xsc/common/xsc_cmd.h
>> @@ -17,7 +17,9 @@ struct xsc_core_device;
>>   #define XSC_MAX_NUM_PCIE_INTF		2
>>   #define XSC_MAX_PF_NUM_PER_PCIE		8
>>  =20
>> -/* hca_cap mbox version */
>> +/* hca_cap mbox version; firmware fills msix_base/msix_num only for
>> + * requests below V3, so the version must stay under it
>> + */
>>   #define XSC_CMD_QUERY_HCA_CAP_V1	1
> [ ... ]
>
>> diff --git a/drivers/net/ethernet/yunsilicon/xsc/pci/main.c b/drivers/ne=
t/ethernet/yunsilicon/xsc/pci/main.c
>> index 021155962244e..62c0188b54a7f 100644
>> --- a/drivers/net/ethernet/yunsilicon/xsc/pci/main.c
>> +++ b/drivers/net/ethernet/yunsilicon/xsc/pci/main.c
>> @@ -29,6 +29,61 @@ static int xsc_set_dma_caps(struct pci_dev *pdev)
>>   	return err;
>>   }
>>  =20
>> +static int xsc_cmd_query_hca_cap(struct xsc_core_device *xdev,
>> +				 struct xsc_caps *caps)
>> +{
>> +	struct xsc_cmd_query_hca_cap_mbox_out *out;
>> +	struct xsc_cmd_query_hca_cap_mbox_in in;
>> +	int err;
>> +
>> +	out =3D kzalloc_obj(*out, GFP_KERNEL);
>> +	if (!out)
>> +		return -ENOMEM;
>> +
>> +	memset(&in, 0, sizeof(in));
>> +	in.hdr.opcode =3D cpu_to_be16(XSC_CMD_OP_QUERY_HCA_CAP);
>> +	in.hdr.ver =3D cpu_to_be16(XSC_CMD_QUERY_HCA_CAP_V1);
>> +	in.cpu_num =3D cpu_to_be16(num_online_cpus());
>> +
>> +	err =3D xsc_cmd_exec(xdev, &in, sizeof(in), out, sizeof(*out));
>> +	if (err)
>> +		goto err_free;
> [ ... ]
>
>> +	caps->log_max_qp_depth =3D out->hca_cap.log_max_qp_depth;
>> +
>> +	xdev->pcie_no =3D out->hca_cap.pcie_no;
>> +	xdev->pf_id =3D out->hca_cap.pf_id;
> [Severity: Low]
> Is log_max_cq_sz guaranteed to be small enough for this shift?
>
> It is a u8 taken straight from the firmware mailbox, and the shift is
> done on a signed int literal. A value of 31 shifts into the sign bit,
> and anything of 32 or more is an out of range shift. Both are
> undefined behavior and UBSAN will flag them. The result then lands in
> the u32 caps->max_cqes.
>
> log_max_qp_depth is stored a few lines below with no range check
> either.
>
> Later in the series, xsc_eth_build_queue_param() uses both values, and
> its clamping does not cover these cases:
>
>    - BIT(xdev->caps.log_max_qp_depth) is evaluated before the
>      min_t(u32, ...) clamp. On 64-bit, values 32..63 truncate to 0, and
>      larger values are again an out of range shift.
>    - min_t(int, XSC_RQCQ_ELE_NUM, xdev->caps.max_cqes) and the
>      XSC_SQCQ_ELE_NUM variant compare as signed. A max_cqes of
>      0x80000000 becomes INT_MIN and slips under the upper clamp, so the
>      queue sizing that follows is computed from a bogus depth.
>
> This only triggers with firmware that reports values outside what the
> hardware supports. It is a robustness issue, not a security one.
>
> Still, if the firmware never reports more than 15 here, as the reply
> to v2 suggested, could xsc_cmd_query_hca_cap() reject anything above a
> sane maximum and fail the probe? Could it also use 1U << or BIT() for
> the shift? What upper bound does the hardware actually support for
> these two fields?
 =C2=A0 Agreed. We have added validation of the returned values in
 =C2=A0 xsc_cmd_query_hca_cap(), so values outside the supported range are
 =C2=A0 rejected and probe fails.
> [Severity: Medium]
> Can pcie_no and pf_id be trusted from a V1 reply?
>
> In struct xsc_hca_cap, both fields sit in the V4 part of the layout,
> after the V1 fields and the V2/V3 padding:
>
> drivers/net/ethernet/yunsilicon/xsc/common/xsc_cmd.h:struct xsc_hca_cap {
>      ...
> 	/* V1 */
> 	__be64		max_mr_size;
> 	__be16		max_cmd_in_len;
> 	__be16		max_cmd_out_len;
> 	u8		rsvd_v2_v3[36];
> 	/* V4 */
> 	__be16		vf_funcid_base[XSC_MAX_NUM_PCIE_INTF][XSC_MAX_PF_NUM_PER_PCIE];
> 	...
> 	u8		pcie_no;
> 	u8		pf_id;
>      ...
> }
>
> The comment this patch adds on XSC_CMD_QUERY_HCA_CAP_V1 says the
> firmware decides what to fill based on the request version. That is why
> the request is pinned to V1.
>
> If the firmware fills only the V1-era fields for a V1 request, these two
> reads would return zero or stale mailbox contents, and nothing would flag
> it as an error. struct xsc_outbox_hdr has a ver field, but
> xsc_cmd_query_hca_cap() never checks it before using the V4 fields.
>
> Later in the series, these values are written back to the device in
> xsc_eth_open_qp_sq():
>
> drivers/net/ethernet/yunsilicon/xsc/net/main.c:xsc_eth_open_qp_sq() {
>      ...
> 	modify_in->req.qp_out_port =3D xdev->pf_id;
> 	modify_in->pcie_no =3D xdev->pcie_no;
>      ...
> }
>
> On any function other than PCIe 0 / PF 0, could the raw TX QP then be
> set up for the wrong PCIe interface or output port?
>
> Does the firmware fill the V4 region for V1 requests? If it does not, wou=
ld
> it make sense to check out->hdr.ver here, or to get these two values
> another way?
 =C2=A0We have added a check on the response version in xsc_cmd_query_hca_c=
ap()

 =C2=A0 before using these fields.


Thanks,

Xin

>> +
>> +	kfree(out);
>> +	return 0;
>> +err_free:
>> +	kfree(out);
>> +	return err;
>> +}
> [ ... ]
>
