Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797210949;
	b=lUMP/bBU0KCY+NiEiLNV74MyMOa40zCBL4bL0OoNVS/v86CJAPs5tsCypEVrICVq3+0e
	 fq/2PbYDOkFiN+UKe5LYDVEKgGvGukx87skXFVeuvgjA0QUIijjUxMil0jvotUvDasUtW
	 boUBw2TMjpuZciIm8EHs5GWNZqMoj7PF5TComkKzR547gzV6Sjn8yqXVl5Et6cHdbiLPb
	 ieC8ckOLjoF5o9tbo+yxwUR97gNCt9qjwLEUtbA99onEnHcb1JfruYbCF6fdG1yJyjP3P
	 0sAYz6lfT/sAvGufdYYJF/vQqKt7Nc6XObQFvOU+OY3vVjpbpute3AocZEEqgOyHt4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797210949;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=9za8oN6lkeiLHbFycgogDYBitqMBwJxWR1Em5r6Gpvc=;
	b=fF02P9ulVGEvCifbl/CRLPLUoEvoQMXMfkL2nQ/S805SDHQ4Xh/hvD485d+/Tz2ihTfC
	 tRcQK37GETA7jtordvsyiH7gcPOr2cBJBz58pnsJ4F3mbjg+py8Q5OHKKP2nX0kx9EsQ3
	 0Wqfpr5qB3w1/t4kOakF6CANG3fGdbe7NtWo2LxnJ7TMBdv1HYA5v4vXkrs/6kPDy2mo5
	 JtJ0G6f6ulOBxsg8lPlayx314NXLhOj/euBanZ24Y929m8PI5NMlBUVZ3tmF+QIGm820C
	 Zj2VKznu2klyqC2cIkkbVBoQ94iGr0gqRPenxuL2RwNEB/zocFicuRajK9WzWNk2YWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=motor-comm.com;
	spf=pass smtp.mailfrom=motor-comm.com;
	arc=none smtp.remote-ip=115.124.28.1
Received: from out28-1.mail.aliyun.com (out28-1.mail.aliyun.com [115.124.28.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80F68606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 01:15:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80F68606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=motor-comm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=motor-comm.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.08503708|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.134508-0.00242152-0.86307;FP=16296163451728462936|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045005058;MF=kyle.switch@motor-comm.com;NM=1;PH=DS;RN=7;RT=7;SR=0;TI=SMTPD_---.kN1eE9E_1797210934;
Received: from 10.10.26.192(mailfrom:kyle.switch@motor-comm.com fp:SMTPD_---.kN1eE9E_1797210934 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 14 Dec 2026 09:15:36 +0800
Message-ID: <1f699708-dd5b-4f72-9e90-453edee6d4ab@motor-comm.com>
Date: Mon, 14 Dec 2026 09:15:33 +0800
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v18 6/6] net: dsa: motorcomm: Add support for
 Motorcomm YT922x
To: Mattheus Happe <mail@tioan.org>
Cc: Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>,
 David Yang <mmyangfl@gmail.com>, ming.xu@motor-comm.com,
 wei.zhang@gl-inet.com, netdev@vger.kernel.org
References: <20261202084022.3716891-1-kyle.switch@motor-comm.com>
 <20261202084022.3716891-7-kyle.switch@motor-comm.com>
 <0b8be4512cf3413bbeb6f9df270dc89b@tioan.org>
Content-Language: en-US
From: Kyle Switch <kyle.switch@motor-comm.com>
In-Reply-To: <0b8be4512cf3413bbeb6f9df270dc89b@tioan.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 12/12/26 01:08, Mattheus Happe wrote:
> Hi Kyle,
>
> the YT922x switch ops in v18 still have no .port_max_mtu, so DSA keeps
> the user ports at ETH_DATA_LEN. On a GL.iNet GL-BE14000 (YT9224) this
> caps lan2-lan5 and sfp at 1500, so for example PPPoE with MTU 1500
> (RFC 4638, needs 1508 on the port) cannot be set up.
>
> Going by the register layout in your yt92xx SDK posting (yt_port.c,
> yt_reg_922x.h), the limit is not per port: the GMACs share
> GMAC_GLOBAL1[31:18] (0x80580), each XGMAC has XGMAC_WATCHDOG_CTRL(n)
> (0xd0008 + 0x800 * n), and JUMBO_CTRL (0x210228) holds a global value.
> On my board all three are 9216 after reset.
>
> I tested a small change on top of OpenWrt's copy of the driver: read the
> three values at setup and report the smallest one minus ETH_HLEN,
> ETH_FCS_LEN and the tag length as .port_max_mtu, with a no-op
> .port_change_mtu since the limit is shared. lan2 then takes 1508 and DSA
> raises the conduit on its own. The patch is here:
>
> https://github.com/openwrt/openwrt/pull/27110
>
> Could the next version of the series include .port_max_mtu (and
> .port_change_mtu) for the YT922x? If you prefer to set the frame size
> explicitly at setup instead of reading the reset values, that would work
> for me as well.
Okay, .port_max_mtu for YT922X will be added in next patch.
>
> Thanks,
> Mattheus Happe
