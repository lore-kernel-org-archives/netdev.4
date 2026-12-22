Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797907450;
	b=l9MEIlJ/QOgniEVCT7jMWrqFyLW2/9HFmwH9HREXn9fMGtBkEVvjsMhRhs88zdrbcUIm
	 Y9c0byPjZHORICD5OFMXrovqgoeaiCGUPHsjEHPrYgREEXapbnZ460/DT3If6riw0sCqE
	 f19M3vq+no+bPm5duFfYsScBw6/G7PJE96lUn4VO8C8KhZaks/eFgTRXREj7In2/kt7uT
	 nGR6myzDEWw6nTRFqNTXelbNGylK/NzYSNZXI4AiMQxw4yketVldRp73Ad+NK+TYgtAmY
	 mj0a7CXiwvdxi7PW9U7TyB/BR87yOdP5yAcchAgQ/bMsnU5Q3GmXhHUx8m/ZOoq78Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797907450;
	h=DMARC-Filter:DKIM-Signature:To:X-Lms-Return-Path:User-Agent:
	 X-Original-From:Cc:From:Subject:Message-Id:Mime-Version:Content-Type:
	 Received:References:Date:Content-Transfer-Encoding:In-Reply-To;
	bh=d/acxt8lqlheRK5UjKGSUUfVO0VlimWS1wPV14sbZqo=;
	b=bKClD+tS31AGl61MGc5jrvAsLLGfiefa7+bfBRdXz2py/t6kv7In3Zp0z89f9/uhODFF
	 g21nRTFC/fJ687hcE6EB8+IG17w5Dy/R8tpCRsiHF1mk9BFHg+D+TgvDo3zAQpoeP9H6n
	 7ncoi3VlCL4OZpPRovdnSfxJIcxTD87qNH7BFLW+og+Le+8rga2CyM+itaiB8lp9Nb3yo
	 2NXgDlDI3bwQ/3XWfXfuhvM+MS7a1NnuM3lOLNsbTK9yPlyLIBHJ3cxQHdZAP8/5ueRUJ
	 5IkKP8qqeoGHc2aUv4WVJptE24Q7pasnrXXc13Nim6obJj2uwpCqLVcLA4fE7CXxqJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=yunsilicon.com;
	spf=pass smtp.mailfrom=yunsilicon.com;
	dkim=pass header.d=yunsilicon.com header.i=@yunsilicon.com header.a=rsa-sha256 header.s=feishu2403070942 header.b=YCTGhR5K;
	arc=none smtp.remote-ip=209.127.231.28
Received: from va-2-28.ptr.blmpb.com (va-2-28.ptr.blmpb.com [209.127.231.28])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0A68606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 02:44:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0A68606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=yunsilicon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yunsilicon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=yunsilicon.com header.i=@yunsilicon.com header.a=rsa-sha256 header.s=feishu2403070942 header.b=YCTGhR5K
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=feishu2403070942; d=yunsilicon.com; t=1797907444; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=d/acxt8lqlheRK5UjKGSUUfVO0VlimWS1wPV14sbZqo=;
 b=YCTGhR5KmGUXZGbivj6FStuBOCV/8SD1KgmSjX30xLMq/aIX2w+TTGjmc/IWHPYusfcVVw
 0oYLFFFdjJjoTOgQXC9BoaN1dxbvGIBjLbcZpWHSy6bGkDN6voGL1eze0cloqLFxKUwErY
 XlUf48r+C7Mc/k8hqaTg4NNxuP7YsVQP9b4pjbszu36M3OLbZYKY474ynoEDtZi5aK8XEH
 4jeOsHA4yp1T6ie6xncfYFiJWLOyYkbm4RgXbEVzdA+0FC2WXZgnRKWo5kj7yPnA+Tbf0s
 iK0enAzT6d5tjSFUAueGDV1SOnfkv0+FgkFYkEqAnyYVeXXOz3sw/23T1Dc7IA==
To: <netdev-bot+sashiko@kernel.org>
X-Lms-Return-Path: <lba+26b29e3f1+b0d86f+vger.kernel.org+tianx@yunsilicon.com>
User-Agent: Mozilla Thunderbird
X-Original-From: Xin Tian <tianx@yunsilicon.com>
Cc: <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@google.com>, 
	<kuba@kernel.org>, <pabeni@redhat.com>, <leon@kernel.org>, 
	<huangjunxian6@hisilicon.com>, <weihg@yunsilicon.com>, 
	<netdev@vger.kernel.org>, <kerneljasonxing@gmail.com>
From: "Xin Tian" <tianx@yunsilicon.com>
Subject: Re: [PATCH v3 01/11] net/xsc: add Yunsilicon XSC ethernet PCI driver skeleton
Message-Id: <96018f9d-a431-4c5c-aa40-29bdb8084b04@yunsilicon.com>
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
Received: from [127.0.0.1] ([180.152.18.210]) by smtp.feishu.cn with ESMTPS; Tue, 22 Dec 2026 10:44:00 +0800
References: <20261208120454.692010-2-tianx@yunsilicon.com> <179708466236.3148.12238239895784396353@kernel.org>
Date: Tue, 22 Dec 2026 10:43:58 +0800
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <179708466236.3148.12238239895784396353@kernel.org>

On 12/12/2026 10:11 PM, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] xsc_pci_init() in
>    drivers/net/ethernet/yunsilicon/xsc/pci/main.c turns on PCI bus=E2=80=
=A6
>
> --
>
> net/xsc: add Yunsilicon XSC ethernet PCI driver skeleton
>
> This commit adds a skeleton PCI driver for Yunsilicon XSC ethernet
> devices. At probe it enables the PCI function, requests and maps BAR 0,
> enables bus mastering and sets a 64-bit DMA mask. At remove it tears
> that state back down.
>
>> diff --git a/drivers/net/ethernet/yunsilicon/xsc/pci/main.c b/drivers/ne=
t/ethernet/yunsilicon/xsc/pci/main.c
>> new file mode 100644
>> index 0000000000000..5686fe595c035
>> --- /dev/null
>> +++ b/drivers/net/ethernet/yunsilicon/xsc/pci/main.c
>> @@ -0,0 +1,146 @@
> [ ... ]
>
>> +static int xsc_pci_init(struct xsc_core_device *xdev)
>> +{
> [ ... ]
>
>> +	err =3D pci_request_region(pdev, bar_num, KBUILD_MODNAME);
>> +	if (err) {
>> +		pci_err(pdev, "failed to request %s pci_region=3D%d: err=3D%d\n",
>> +			KBUILD_MODNAME, bar_num, err);
>> +		goto err_disable;
>> +	}
>> +
>> +	pci_set_master(pdev);
> [Severity: Medium]
> Is it safe to turn on bus mastering in xsc_pci_init() before the function
> has been reset or its DMA ring registers have been reprogrammed? Nothing =
in
> this patch does DMA, but the device can bus-master as soon as
> pci_request_region() returns.
>
> The device keeps ring base addresses and producer/consumer indices in BAR
> registers. xsc_reg.h defines them as CMDQM_HOST_REQ_BUF_BASE_{H,L},
> CMDQM_HOST_RSP_BUF_BASE_{H,L}, CMDQM_HOST_RSP_PID and CMDQM_HOST_RSP_CID.
> Later patches in the series show that this state survives an unbind and
> reload, or a kexec:
>
>    - xsc_cmd_init() reads the existing PID/CID back from hardware.
>
>    - xsc_cmd_handle_rsp_before_reload() handles a response PID that is
>      already ahead of the CID at load time:
>
> 	rsp_pid =3D xsc_get_cmdq_rsp_pid(xdev) & XSC_CMDQ_INDEX_MASK;
> 	rsp_cid =3D xsc_get_cmdq_rsp_cid(xdev) & XSC_CMDQ_INDEX_MASK;
> 	if (rsp_pid =3D=3D rsp_cid)
> 		return;
>
>    - A comment in xsc_cmd_cleanup() says firmware can still DMA a late
>      response for a timed-out command.
>
> At the end of the series, xsc_pci_init() still runs in this order:
>
>    pci_set_master()
>    pci_save_state()
>    xsc_cmd_init()                 <- reprograms the cmdq ring addresses
>    xsc_cmd_version_check()
>    xsc_cmd_query_hca_cap()
>    xsc_reset_function_resource()  <- firmware function reset
>
> The driver also has no .shutdown callback. On kexec,
> pci_device_shutdown() only clears Bus Master Enable and leaves the old
> ring addresses programmed.
>
> Suppose the device holds or retries a pending DMA write, such as a late
> cmdq response or EQ/CQ/RX traffic from the previous instance. Could that
> write reach the old physical addresses once the new probe sets bus
> mastering again? The new kernel may already have reused that memory. The
> source can't show whether this hardware actually holds or retries a
> blocked write.
>
> Would it help to move pci_set_master() after the rings are reprogrammed
> and the function is reset? Another option would be a .shutdown handler
> that quiesces the device.
>
> Separately, the commit message says probe will:
>
>    "enable the device, reserve and map its BAR, and set the 64-bit DMA
>    mask"
>
> It doesn't mention that probe also enables bus mastering. It also calls
> pci_save_state(), which can fail probe, and xsc_set_dma_caps() caps the
> DMA segment size at SZ_2G. Should the commit message mention these as
> well?


 =C2=A0 Hi,

 =C2=A0 Thanks for the review.

 =C2=A0 We would prefer to keep pci_set_master() where it is. The command q=
ueue

 =C2=A0=C2=A0 is very reliable, and under normal operation it does not leav=
e any=20
residual DMA
 =C2=A0 behind, so there is no case where the device reports new DMA after =
bus
 =C2=A0 mastering is enabled. QP, CQ and EQ resources are likewise cleaned =
up
 =C2=A0 properly during release. If the firmware has already failed, that i=
s an
 =C2=A0 abnormal condition that cannot be recovered by reloading the driver=
; it
 =C2=A0 requires a power cycle.

 =C2=A0 I will update the commit message to add the missing descriptions.


 =C2=A0 Thanks=EF=BC=8C

 =C2=A0 Xin

>> +
>> +	err =3D xsc_set_dma_caps(pdev);
>> +	if (err) {
>> +		pci_err(pdev, "failed to set DMA capabilities mask: err=3D%d\n",
>> +			err);
>> +		goto err_release_region;
>> +	}
>> +
>> +	bar_base =3D pci_ioremap_bar(pdev, bar_num);
>> +	if (!bar_base) {
>> +		pci_err(pdev, "failed to ioremap %s bar%d\n", KBUILD_MODNAME,
>> +			bar_num);
>> +		err =3D -ENOMEM;
>> +		goto err_release_region;
>> +	}
>> +
>> +	err =3D pci_save_state(pdev);
>> +	if (err) {
>> +		pci_err(pdev, "pci_save_state failed: err=3D%d\n", err);
>> +		goto err_io_unmap;
>> +	}
> [ ... ]
>
