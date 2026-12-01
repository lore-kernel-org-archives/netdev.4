Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.40
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796119610;
	b=whYN9pNg4kpQPWUeXKF3AC4YajnWuPkN5K/PE6pXGAlHkzH4SC/omvyqAUj+SuZHN76S
	 KLK3AeAogCd4/ny9prwUUeESSYzmb6JwyaUNuemEJ88yeBD09jysUY/H+7kh8axgsK5Zp
	 EnZpW0b6M1HsZwzlAeoc0hOTefBrBkBWhiJ7JM3mqmbnxjgNqVAsRVONBMPI+tS+v5Jqh
	 8x4i408jEbkM4gV9EHVESygK9OKHQkQKOPXRUMcXRfdhUcds092q5IcRSFZFob9GZgKgd
	 8b6GYMHBmbWD2zMmMKD6NYBaSOswlbDqY9mKkhFb5xo8KOQJJ0IwueTCPEiqYjOpuNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796119610;
	h=DMARC-Filter:DKIM-Signature:Cc:Subject:Mime-Version:
	 Content-Transfer-Encoding:In-Reply-To:To:From:X-Lms-Return-Path:
	 References:Content-Type:Message-Id:Received:Date:X-Original-From:
	 User-Agent;
	bh=T060rLmwJGPUZy80p3DVkecwAvVo0d7+xIKX6njeaFo=;
	b=Lo/05KCLvXVIBUznGW6DTrBLEJe0gF43sA1S85AUpiiGfAWqB/Pp10bq5j+R4y4sO8dg
	 d+iUZ7iF9/jv1mzK+xVamJsVomLtVXCMmzN4iUhrPrpP2BTPLennwyoXu0Y3nclETQbY1
	 wfCLZk99/dclmmk0fHpnHJ6SJEm15X9rhjYdgEZqhFav0+TZVPrIxVv6HskJ9cxgMyusK
	 USyZsd1u/P90YyFO030f9gRbq3VFGqW2DdRWBqFBg9ETMFrMAWsVyTEOVqhaYqMuz8EXU
	 s40hNTJG8wC0VaDipdLBRmkZIwESK/oqnJ2zYrUD9jOVBfQJoKFfGpiLpdCoWz3HyXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=yunsilicon.com;
	spf=pass smtp.mailfrom=yunsilicon.com;
	dkim=pass header.d=yunsilicon.com header.i=@yunsilicon.com header.a=rsa-sha256 header.s=feishu2403070942 header.b=Lz5tKU50;
	arc=none smtp.remote-ip=209.127.231.40
Received: from va-2-40.ptr.blmpb.com (va-2-40.ptr.blmpb.com [209.127.231.40])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDA35606A31A
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 10:06:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDA35606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=yunsilicon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yunsilicon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=yunsilicon.com header.i=@yunsilicon.com header.a=rsa-sha256 header.s=feishu2403070942 header.b=Lz5tKU50
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=feishu2403070942; d=yunsilicon.com; t=1796119602; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=T060rLmwJGPUZy80p3DVkecwAvVo0d7+xIKX6njeaFo=;
 b=Lz5tKU50+CXYNnBk1nxaqrb7wxevTctE++YPDtR1l95jWni8eTp8D7KtH4z7Fll5ttGRSg
 48IA+lq8KPiNA5ziaJmDH0ZvbjRa/Y7khPWLUebbXxPRYzqQm8qR7Gtit++P2Rel5AAyq6
 /wT5/nFjtusnzczakfpkzLUzHmPSUHhYn6llAEGuAxH9NIR/xs8K5Hz0FCO2nudHbDb4yj
 BF4BW3oRS3bNCIKyRPNPu5bp1Z9pShBnqZ1qyn67FqscZCqf1x578GfazyX5efjdIzIVC+
 iDjOqesH95FeB2Ik6nZ6BVyL/ApH343DfQomLPEqjWyUKNIok+JYP4r+Q099ng==
Cc: "Andrew Lunn" <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, 
	"Eric Dumazet" <edumazet@google.com>, "Jakub Kicinski" <kuba@kernel.org>, 
	"Paolo Abeni" <pabeni@redhat.com>, "Jason Gunthorpe" <jgg@ziepe.ca>, 
	"Leon Romanovsky" <leon@kernel.org>, 
	"Junxian Huang" <huangjunxian6@hisilicon.com>, <weihg@yunsilicon.com>, 
	<netdev@vger.kernel.org>, <kerneljasonxing@gmail.com>
Subject: Re: [PATCH v2 07/11] net/xsc: add the ethernet netdev
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <8615f31b-57d6-4db5-b4aa-c6a421414231@lunn.ch>
To: "Andrew Lunn" <andrew@lunn.ch>
From: "Xin Tian" <tianx@yunsilicon.com>
X-Lms-Return-Path: <lba+26b0e9c30+440b5e+vger.kernel.org+tianx@yunsilicon.com>
References: <20261126145711.70868-1-tianx@yunsilicon.com> <20261126145730.70868-8-tianx@yunsilicon.com> <8615f31b-57d6-4db5-b4aa-c6a421414231@lunn.ch>
Content-Type: text/plain; charset=UTF-8
Message-Id: <0d411c10-e724-43e6-a1a9-8bb99344571a@yunsilicon.com>
Received: from [127.0.0.1] ([183.193.56.176]) by smtp.feishu.cn with ESMTPS; Tue, 01 Dec 2026 18:06:39 +0800
Date: Tue, 1 Dec 2026 18:06:33 +0800
X-Original-From: Xin Tian <tianx@yunsilicon.com>
User-Agent: Mozilla Thunderbird

On 11/29/2026 1:49 AM, Andrew Lunn wrote:
>> +static void xsc_eth_build_nic_params(struct xsc_adapter *adapter)
>> +{
>> +	struct xsc_eth_params *params =3D &adapter->nic_param;
>> +
>> +	params->mtu =3D SW_DEFAULT_MTU;
>> +}
>> +static int xsc_eth_set_hw_mtu(struct xsc_core_device *xdev,
>> +			      u16 mtu, u16 rx_buf_sz)
>> +{
>> +	struct xsc_set_mtu_mbox_out out;
>> +	struct xsc_set_mtu_mbox_in in;
>> +	int err;
>> +
>> +	memset(&in, 0, sizeof(struct xsc_set_mtu_mbox_in));
>> +	memset(&out, 0, sizeof(struct xsc_set_mtu_mbox_out));
>> +
>> +	in.hdr.opcode =3D cpu_to_be16(XSC_CMD_OP_SET_MTU);
>> +	in.mtu =3D cpu_to_be16(mtu);
>> +	in.rx_buf_sz_min =3D cpu_to_be16(rx_buf_sz);
>> +	in.mac_port =3D xdev->mac_port;
>> +
>> +	err =3D xsc_cmd_exec(xdev, &in, sizeof(struct xsc_set_mtu_mbox_in), &o=
ut,
>> +			   sizeof(struct xsc_set_mtu_mbox_out));
>> +	if (err) {
>> +		netdev_err(xsc_dev_to_netdev(xdev),
>> +			   "failed to set hw_mtu=3D%u rx_buf_sz=3D%u, err=3D%d, status=3D%d\=
n",
>> +			   mtu, rx_buf_sz, err, out.hdr.status);
>> +		return err;
>> +	}
>> +
>> +	return 0;
>> +}
>> +static void xsc_eth_build_nic_netdev(struct xsc_adapter *adapter)
>> +{
>> +	struct net_device *netdev =3D adapter->netdev;
>> +
>> +	netdev->netdev_ops =3D &xsc_netdev_ops;
>> +
>> +	netdev->min_mtu =3D SW_DEFAULT_MTU;
>> +	netdev->max_mtu =3D SW_DEFAULT_MTU;
>> +	netdev->mtu =3D SW_DEFAULT_MTU;
> If the MTU is fixed, it seems pointless having xsc_eth_set_hw_mtu().
 =C2=A0 I'd like to keep xsc_eth_set_hw_mtu(). Fixed MTU just means the net=
dev
 =C2=A0 MTU isn't user-changeable; the function sends a SET_MTU firmware co=
mmand
 =C2=A0 that programs the port's frame length and RX buffer size into the=
=20
hardware,
 =C2=A0 which has to happen at probe either way.
>> +++ b/drivers/net/ethernet/yunsilicon/xsc/net/xsc_eth.h
>> @@ -0,0 +1,33 @@
>> +/* SPDX-License-Identifier: GPL-2.0 */
>> +/* Copyright (C) 2021-2026, Shanghai Yunsilicon Technology Co., Ltd.
>> + * All rights reserved.
>> + */
>> +
>> +#ifndef __XSC_ETH_H
>> +#define __XSC_ETH_H
>> +
>> +#include <linux/udp.h>
> Why this header? How is UDP special?
Will remove the unused <linux/udp.h> include.
>
>> +#define SW_DEFAULT_MTU		ETH_DATA_LEN
> Please don't alias well known #defines. I know what ETH_DATA_LEN is,
> fixing the MTU to that makes sense. But i had not idea what
> SW_DEFAULT_MTU was until i got here. So you are just obfuscating the
> code.
Right, I'll drop the SW_DEFAULT_MTU alias and use ETH_DATA_LEN directly.
>> +#define XSC_ETH_HW_MTU_SEND	9800
>> +#define XSC_ETH_HARD_MTU	(ETH_HLEN + VLAN_HLEN * 2 + ETH_FCS_LEN)
> The code would be a lot more readable if you used these in the actual
> code, rather than hide them here. I can see this and see you need
> space for the ethernet header, up to two VLAN headers and the trailing
> CRC.  XSC_ETH_HARD_MTU tells me nothing.
>
> 	Andrew
Agreed, XSC_ETH_HARD_MTU is not a descriptive name. I will drop
XSC_ETH_HARD_MTU and write the length calculation where it is used:

 =C2=A0 =C2=A0 #define XSC_SW2HW_MTU(mtu)=C2=A0 =C2=A0 ((mtu) + ETH_HLEN + =
2 * VLAN_HLEN +=20
ETH_FCS_LEN)


Thanks,

Xin
