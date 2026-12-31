Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798719260;
	b=Ah0lTr/AGj0pBSZHjmp3uqWuXU3npVebufDUoPalKVZ+WKDx6b408TFxI93Imx2rxVLS
	 RsDcMmQvYormgo+xFqadSR5hIPHVCTPKZC/wfbA+RP2hbfI77Xnfz3yl8uZKS37w8l0Pp
	 XbCqV1ySzSFzJMa0e8INtXVCkjA8NaK7leMjer+4SwmjUtn5TyCAgdzz0yPhLlTchpZ+G
	 ff3okcfx7j11qoWho4qSW3w2ZYHF3pAXb70urffvDO7vByTB1o4AbewHBIia6ye9qAMlx
	 Gjt2N1HU3T3hfpmkpCvTschFCUyVbwxhmEKFMD0e+qNlVvtUT6dOkA2z0il6PzsFv7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798719260;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Q373udOtzBtEAP2wj2TTBAXu45hCWUh5v44XZlkDtP0=;
	b=HE4JSVWtV9u36X/+F6KZn/+KoSzkqaK2rVvwKOwI9Stx4NP0QP4hkm12Hr7wrd81n4sD
	 FAsv73SETTE9r+Cyu8OPuwljts+tf/XlxHGGbVd//46leUntkT3ssE9Ao21x3jdpBlaMU
	 HLd+3cQjJIEMLSeh58x6mZ7QB/Y8YYD1Q4/Z4VgHJjledgRjruZ/HFIK/Aeafg2wF3WbS
	 VwFwOQqwQlUyGxZouJBS4esqr7qtrFd5kpyjGDwG+3O20NI8govc+c18EwMFiWLTvRpIT
	 DFUlsH+M6g97PNykEJorN3ACcVANzVUk5J2HL7mISpeVa6EPG3ExxsW7kJe97vr6hng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZIzQYdRh;
	arc=none smtp.remote-ip=95.215.58.181
Received: from out-181.mta1.migadu.com (out-181.mta1.migadu.com [95.215.58.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 663AC606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 12:14:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 663AC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZIzQYdRh
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=f9QMjSWYojJo0Td8RftwgMfDLShKEjLO6O7RQA7S1Ao=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798719257; v=1; x=1799324057;
 b=ZIzQYdRhj9ZN/EtSRUTrFK3Fdv7ucJu6iPwVv520/6cMsSAxZHvJS/6kpOG3fgXocU+kLhna
 GR7sDcG8r8ckS0WBre9IPMh1tSbssWf576RkR394XnwRUiHfmViijkF4wZB0yvOmninLKO7DX15
 jYvVok3rC1WbOcZHbw8IP1sI=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 4323d3d1a5d39795;
	Thu, 31 Dec 2026 12:14:17 +0000
X-Mizu-Trace-ID: 4323d3d1a5d39795
X-Migadu-Flow: FLOW_OUT
Message-ID: <b55bf408-00dc-48fa-b336-d8636cd654c8@linux.dev>
Date: Thu, 31 Dec 2026 12:14:15 +0000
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
Subject: Re: [PATCH net v2 0/3] ptp: fix uninitialized sts in
 PTP_SYS_OFFSET_EXTENDED
To: Saeed Bshara <saeedb@amazon.com>,
 Richard Cochran <richardcochran@gmail.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 netdev@vger.kernel.org
Cc: Miroslav Lichvar <mlichvar@redhat.com>, Jian Shen
 <shenjian15@huawei.com>, Jijie Shao <shaojijie@huawei.com>,
 Andrei Botila <andrei.botila@oss.nxp.com>,
 Heiner Kallweit <hkallweit1@gmail.com>, Russell King
 <linux@armlinux.org.uk>, Arthur Kiyanovski <akiyano@amazon.com>,
 Amit Bernstein <amitbern@amazon.com>
References: <20261231114826.3252519-1-saeedb@amazon.com>
Content-Language: en-US
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
In-Reply-To: <20261231114826.3252519-1-saeedb@amazon.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 31/12/2026 11:48, Saeed Bshara wrote:
> PTP_SYS_OFFSET_EXTENDED passes a struct ptp_system_timestamp that lives
> on the stack to the driver's gettimex64() callback and copies the
> resulting system times to user space. The structure was never
> initialized, so a callback that returns success without filling it
> makes the ioctl return uninitialized stack memory.
> 
> Patch 1 zero-initializes the structure. A callback that does not fill it
> now makes the ioctl fail with -EINVAL, like clocks that are unavailable.
> Patches 2 and 3 make the only two in-tree callbacks that ignore sts,
> hclge_ptp_gettimex() in hns3 and nxp_c45_ptp_gettimex64(), take the
> system timestamps with ptp_read_system_prets() and
> ptp_read_system_postts().
> 
> The hns3 and nxp-c45 changes are compile tested only.
> 
> Changes in v2:
>   - Patch 1: zero-initialize sts once at its declaration instead of for
>     every sample, as suggested by Vadim Fedorenko.
>   - Patch 2: take the second system timestamp right after the read of the
>     nanoseconds register, which is the lowest part of the time, as
>     documented for gettimex64().
>   - Patch 3: no changes.
> 
> v1: https://lore.kernel.org/all/20261226114652.3854815-1-saeedb@amazon.com/
> 
> Saeed Bshara (3):
>    ptp: Zero-initialize sts in ptp_sys_offset_extended()
>    net: hns3: fill system timestamps in hclge_ptp_gettimex()
>    net: phy: nxp-c45-tja11xx: fill system timestamps in gettimex64()
> 
>   drivers/net/ethernet/hisilicon/hns3/hns3pf/hclge_ptp.c | 2 ++
>   drivers/net/phy/nxp-c45-tja11xx.c                      | 6 ++++++
>   drivers/ptp/ptp_chardev.c                              | 2 +-
>   3 files changed, 9 insertions(+), 1 deletion(-)
> 

For the series:
Reviewed-by: Vadim Fedorenko <vadim.fedorenko@linux.dev>
