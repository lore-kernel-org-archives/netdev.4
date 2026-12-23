Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798032655;
	b=a2TGQtUMRiAZKNY0oyfd1GTbvKmIItbSCs9JSHpalOkechgKdVru/SCkdPm0mMW2H32t
	 0PqpW1FeHlKfCCgEO0h0gOe1eZdxR+4eZlnGT/Dq7v12IlNlZcyWgCKokLX4NlXQYVXTi
	 TWvTt6o0Vd2z2ZxSlSJhRkA2/uEdFOH531DBq4sIITv5eTrjcjsijkfwCr0KzYocBOLti
	 hJ1Im3Wy62GMaasRbyqo8YPBQr74EBgTJI3c0QvigAPI6sAc0usixJpFT4wZrqeEbt9lu
	 edq3OR5eGpzNy0m/Pnzehq5/MXTTqbcz0IFEgvcS3xISnNutRroqp3dMq1aRQxEUBtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798032655;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=iwdK30TshvHtw8ByYd5fURbU/tKyDgTWcaZG8mjsaSY=;
	b=GTEuIuqRa1CueTduLvBSAyufBnJ5WXeImGRDjQgr3+b+16e99FnvvA43D8lAdm8n4UPY
	 dBV/bvjHYMZNUDs0DQ6izMrbHK6X3/AScNz+xwXGiYkZ4Om41nRGxKbT/KHOGRft2JO0+
	 /ZzKOah0sf8zFYF+5RYQO0ShWPbrp8+dW9bYfrTo2jA6snkKmhq0WBDuEuM26FFre0X4s
	 oFkZeipV2PLQCitpgYc/G11Dxq/gsbDFiq8AB29oUnMhXr5W568CShp6g/nisPeIUV6tj
	 RUKoW/B/E+MHyXuxBNJU630rvFpE9XpG7477DXr0mfZHzXjW7CxIfEqZXC3a/dWy3QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PavPgwJY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="W/dBP2u/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DE3E606A336
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 13:30:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DE3E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PavPgwJY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W/dBP2u/
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNCaL9x2804024
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 13:30:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=iwdK30TshvHtw8ByYd5fURbU
	/tKyDgTWcaZG8mjsaSY=; b=PavPgwJYX2X70w1G2pix5r+If7xPfyRC7gJFr0ix
	kGsy0QchFywrAjwnwDKNAU5KOQurzS1FvE3E3AtOOqTVAUxXCzK08KS08I62gAvF
	M06wqdvLHZDxdeFAqRjH3tvq1jQrZWPjoUuepxXSC97D69Qu5Vr7WBl0U3Yskouo
	RDEugy/SL5GZWmi9J1FBmwidjGbEzZaFt0rEm+8iTXS71/ygJaK95HYJ3f6G1C4r
	cVay61kBp/VoTQF4wVBXUNHX9Fy3ZkxDZCSSA97lRT2MUySbs7Uk1LVsANt3gV/W
	hEQHSjbHWMUBDbtgTxmOS9AHVOg5YbKxdRdYpWrO1liapg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr9st97nm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 13:30:53 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-375bac6bd21so1985966eec.0
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 05:30:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798032653; x=1798637453; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iwdK30TshvHtw8ByYd5fURbU/tKyDgTWcaZG8mjsaSY=;
        b=W/dBP2u/8ZXrDPAuzv/UisCUuYInad29W3xtS0Y+D3upaRxVjmIdFKDIr+0h8WDI5v
         c/rc5euBb99qMV3CLfsrHrVukarsRLUs0Qh7SBKRV3CuX+wxApvPwGh7ssEEd2Yt+nN1
         vjm5RlohMwozyw8VgBFSWV2mjOj/DSRyrRzUACjKu0H5Ej/Jkev870HqlRn/yapf1sgd
         gl9+cNqi8E8KvDZPfdj9shMDefrF/9Qrkct67QBlakvnyzommIK0UlSCZbXcNLM936sh
         WkUyjCjat2EDw9pCHE/EPeBAfPDRPZ03Z22/snh2HPmxgXBNoZbw5KP08cOWoryi5Oun
         IEDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032653; x=1798637453;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iwdK30TshvHtw8ByYd5fURbU/tKyDgTWcaZG8mjsaSY=;
        b=ud35yvQh8Va0iZF8tJCqtWSnO8/a8y6MULZuDNU6b9a+vzUlj3KRUMpVMW9PRcBaP2
         ltSTjPAjMkw0sYRKUq3hHYWG1XGF2NpQEAcGH+q/TcKOyeuR+99tiro5PBm7oKS8x3HV
         JyOrS3XtWHMVbzv4vLWTBmuW/k7yOudEqfRF/QoyALRopLbwssKOHIia4/IyTTmKFFyU
         rBnqu4TguMXGpDS1WRABUBYqWAUcc/0Xpf2jxwtVB5yx+pT6Qjb0gq0BPRkBRW2vJeJ4
         BrmMd+Xd9aCN29IAiJ4XepeWJRbncySSloyiFkY0qregVJgGx2HHcjcx7oNngWLOShuN
         ucuw==
X-Forwarded-Encrypted: i=1; AL+hErHmQW22Ur/xZ+u5z0bn0y9dBFML+ovtm+rEwkeVvsbtITFDQu7G9TaZdRP3ViQaUhH6kFdv3JY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQVnbd1EnIZ7SIPxy+NXZqFQonPCM7XZL4BFu39yMiXOYdYvBB
	HZIB27XVqOvqUo/Wa1G9flNhX5+nIL+szvn3S4iAych3ehdlXGxwnTGi9enUsOWF3ZzgD1VtgQu
	Cofi1pOPAqlJ/y9PZskVRMtyNB7CrMUy1wQsNOlG8bnRnBFzjn6thZsXioKU=
X-Gm-Gg: AZFdTZdqfyhZE+AqlC0+YAumlvsG1J4He8fpbgN7OcZ3Mtys2vkWkzVd+npcS6PJfiS
	mwaVFxYNuc9+HONnXUArOKebWYTWtT2VSGWIDkU8ACvUyU6PIMFKjTG9SP3XQ5lCb/c/e89qtDL
	rd/QXpxD17T8AY9LRyh2V/lz5YmnU77HaQtXL8kmJ1mgjJsQ4Du8kofu7HQsyqUiUH5ey281WP/
	cRXM0Ol9jSoDHRvVt8i8AN7lHp9nBidZFkU8EMl10ew5WvtjD413XOxtLtkPewCXALYez/LUmL0
	v9Vs1cw7KXUk0bSziELqvHnW03P1k4IdGe/4KEaDwOHDsX5dXhZtd3BR1Gg6qkJHg2j+bacxRkD
	P2gpRgY6S6AfE27kvf7jTcbXNndH6ZAT0zv1+UAawLLhLc9C11QwHjJCzWamopnFfLJPlVyBzlD
	AE7/YuT56IkI0HpFOwGo/64Jx1YQ==
X-Received: by 2002:a05:7300:115f:20b0:36c:a3ae:936e with SMTP id 5a478bee46e88-38ad4a4aeedmr6640090eec.5.1798032652501;
        Wed, 23 Dec 2026 05:30:52 -0800 (PST)
X-Received: by 2002:a05:7300:115f:20b0:36c:a3ae:936e with SMTP id 5a478bee46e88-38ad4a4aeedmr6640061eec.5.1798032651878;
        Wed, 23 Dec 2026 05:30:51 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160189a4csm40720333c88.13.2026.12.23.05.30.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:30:51 -0800 (PST)
Date: Wed, 23 Dec 2026 21:30:46 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Cc: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v6] net: phy: aquantia: add get_features() for
 AQR113C
Message-ID: <ayvNBqAKpXgtSYtk@QCOM-aGQu4IUr3Y>
References: <20261104-net-phy-aqr113c-fix-pma-capability-v6-1-d6d4718e45e3@oss.qualcomm.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261104-net-phy-aqr113c-fix-pma-capability-v6-1-d6d4718e45e3@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA1MSBTYWx0ZWRfX3qY77WoAuI/t
 9SmtFn/VVN4MhrYJMJJFdhvxzIP5fseL8wAPL2f4YKY8Oy8S7miOh619//JdpS4oAWarGsx5kF/
 Z1SSrTlPbOqjh+BhdpTGkPoTdfEGLXs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA1MSBTYWx0ZWRfXzptLICWqh5dJ
 MOOKLHOAT727BHifIHCFHijm6tcSm8n2e8aB6HLU5q2uOx+Os2ZXy00JY5ncftpR3acfVT+8mAq
 wntFmtJdywYEqxsDZ3ce88sEFWLVthroxtYoEfqXPfxVRcnCuzFvCXuAwzYS4VtAl6JGM3sZ4nq
 DsAmDmNTqRZLQRCT5MJrqQx62IswsXaEcKRXzPo9+kvknMsuo5V6/otFGgxTsl4Ryv76CdED99d
 ve8tknXm6rm8p6LBr8qmgsMa60+W9Zm/0U2q0ewg0MPCuhZYq6p3YkWB0K+NrxXlA5PdwAEB/F7
 dSoDrcwPFqPdiywAXCLgldzP47DU89ciCQV0Vl81Ar4uiaCD4Ih1D6J4+wkr0qGZHSaLfF+wyIN
 eGrw0YFc2J7tluKtdxQpG0XEAZ6KRNMR2bw/EegaB8DTZQ+w8qGWvLaQna7A3Cbl3/V51AfT8Z0
 zIkLxlvGLPc8Qo/mYmA==
X-Authority-Analysis: v=2.4 cv=Tv1zFzXh c=1 sm=1 tr=0 ts=6b2bcd0d cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=bDIzALO1IsuO5KxUeL0A:9 a=CjuIK1q_8ugA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: ePzBLfxhldNUfIqecaNOE2MM5iYgy2A6
X-Proofpoint-GUID: ePzBLfxhldNUfIqecaNOE2MM5iYgy2A6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 spamscore=0 impostorscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230051

On Wed, Nov 04, 2026 at 05:59:13PM +0800, Hongmei Xu wrote:
> AQR113C does not correctly report its supported speeds in the PMA
> extended abilities registers. Without a get_features callback,
> phy_probe() uses genphy_c45_pma_read_abilities() directly, which
> produces an incorrect supported mask.
> 
> Add aqr113c_get_features() that calls aqr111_get_features() as a base
> (which uses phy_gbit_features as base and forces 2.5G/5G that the PHY
> misreports) and sets 10000baseT_Full explicitly since the PHY also
> misreports 10G.
> 
> The AQR113 likely has the same issue since it is a closely related
> variant, but this fix is limited to AQR113C as that is the only
> hardware available for testing.
> 
> Fixes: 12cf1b89a668 ("net: phy: Add support for AQR113C EPHY")
> 
> Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>

This patch is now in linux-next as commit 184ee52965c3 ("net: phy:
aquantia: add get_features() for AQR113C"). While bringing up Ethernet
on Qualcomm Nord RRD, which has two AQR113C PHYs, I found that the PMA
abilities registers are fine. The missing speeds came from how the PHY
was described in DT.

With a PHY node that has only "ethernet-phy-id31c3.1c12" and no
"ethernet-phy-ieee802.3-c45", the PHY is created with is_c45 = false,
and without a get_features callback phy_probe() calls
genphy_read_abilities(), not genphy_c45_pma_read_abilities(). The
Clause 22 BMSR/ESTATUS registers on this PHY only show 100M.

With the PHY described as Clause 45 and without this patch, the AQR113C
reads:

  1.8  = 0xb301
  1.11 = 0x40fc  (100BTX, 1000BT, KX, KX4, KR, 10GBT, NBT)
  1.21 = 0x0003  (2.5GBT, 5GBT)
  3.20 = 0x007c

and genphy_c45_pma_read_abilities() reports:

  supported:     100baseT, 1000baseT, 2500baseT, 5000baseT, 10000baseT
                 (plus 1000baseKX/10000baseKX4/10000baseKR)
  supported_eee: 1000baseT, 2500baseT, 5000baseT, 10000baseT

The link comes up at 1000Mb/s with EEE active. Everything works just
fine per my testing on Nord RRD board.

Hongmei,

Was the DT you tested with missing the Clause 45 compatible too?

If so, I think this patch should be reverted. The callback works
because it doesn't read the PMA at all: it uses a fixed speed list,
which also adds modes the PHY doesn't report, such as 1000baseT_Half.
Unlike the AQR111 and AQR115C callbacks, there is no PMA misreport here
to work around. All it does is make a DT without the Clause 45
compatible look right, so that DT never gets fixed. No in-tree DT
describes an AQR113C yet. That said, I propose to revert the change.

Shawn
