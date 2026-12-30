Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798635918;
	b=j3hYtJsmbedZImQH0lasbbahcz9tQAmAem9/XiS9SKhgjm21Po4dEGLd+pqWKEoY6cDU
	 5L+nX2ZcGmP71ExqMzka8h5np1BZk89azCDAFU6LIbN0Gj3Sox4KrI6IoPzWFSQTilNwD
	 zqyrUWuWbSodYhQp0dIy4tK2fLhcQYTBPYFKenS4Fp2Fhm7d5Ec9qp0BgotdLt56EuAy8
	 lPugFy0To4aggVc/+TlMXcL/lEX5LwzeSSycqlttBmhAObOVaqGEjvHUQfJce4jmSiIPy
	 jX7fUyaXM/1QmCGJ02Tl1ss9dJox3jB/SoRd6zxjyBsT0u9sE2bqyxofeKR01eHLEXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798635918;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VmBxVnceg1DeBrYRuvGt1051PlTag6m/ew6NzpZZ638=;
	b=rTp4GohnIYctuBuVPNLWWSeRV3l2yxNsMyMRNB2x4kdW+Nm/fGzRjif/0z1JBoNi3S6K
	 ouvUBc8M/g2i/CUSnIhviGV+rZBsLhkw6nfcjuMVfrfyoZBmTbB/jhYG6sR7iWP6s/ijQ
	 32uWSZrGqb+u5BJJ//QNZd9nDwxSN5GQCCCdZdUIi+45R5pbecjoKunWbjLY7iXyMuZ/2
	 KkUR4HOmvQScrMWc6aRnWgcpZylESs2WhYbevkPS4XMD6XI57oDipc8e2MXy+zauGlbnC
	 nFn5mIzRMZAnltHAew8yEg+caZd9QYiPmu8Ecf5gCnasmYEfZwRNjGNmb4TSNAMH2/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OR0uBiFV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j42tE2X9;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4BDC606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 13:05:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4BDC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OR0uBiFV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j42tE2X9
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU9mqhO1903819
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 13:05:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=VmBxVnceg1DeBrYRuvGt1051
	PlTag6m/ew6NzpZZ638=; b=OR0uBiFVOFsB1E4USKMABtnfYt7NIZWvblHNzyij
	TgFLfxrwJy7ZTb+FR0VGSgsmmIYdsixBge2N2xLOLx6dn9mNKyawHm/MrWjbl0BY
	qfISVnRsjcvWry/LcQhIJSUhAKD34DDMhPHNr+g6b6Q3XaSr/HdCLsfZPIs1rxN2
	FrSWC5Q/uVOKHjvrc3TI/kZ1NipSRTzXnloKXYqdYSlLv8dPK9m/t2lOp4cr5BjE
	SwJTV64JslX0Ihfisr7lWO/DSAHpiWp3mQuzXQoznDbaB5SWT0vtHbeCXWnKZOsV
	md0Busm91heLXBom8tbpZfpqCEx4cGwsr60lSXXqJp8KMQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvsa41qsy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 13:05:16 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bbf18761e5so4377625a91.3
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 05:05:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798635915; x=1799240715; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VmBxVnceg1DeBrYRuvGt1051PlTag6m/ew6NzpZZ638=;
        b=j42tE2X94ycpG/nHniO97jfZeHpP4jos9753fe09qXr47QK9ejLb1kWFe3sdnV2ZuF
         a04uyJloxY8FRTAH1RMILTC/kVp0/ZMCb4niATNbmHEieulQV3+WXjDz72VMHSmCOwU2
         bakJ3Wb7xFVsa75OBMW66NHdcEazAQUmmGBxiDttTawe+rT3zpdGCSiLpKDyHb84YWpj
         sRwFS8ctoz4e3bN+nSbghQp23pT88WmcZ+p8jIAMyvqM+bONbeJ/00G1QXrF4SGh5Eyq
         3Dp572D9HlFwNsrc3S4rS3cyOGI7umN/0EzTBPc4oaviz9ECzHzvfZc4Uc6rtii1IzKk
         eHrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798635915; x=1799240715;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VmBxVnceg1DeBrYRuvGt1051PlTag6m/ew6NzpZZ638=;
        b=mbaIPxI9GF4vd6E19VV5sqdSaJggcyJKicHxW4Ddyp8TbRnsY8EzfvNPDp440E1YZq
         OUl8EFC+3Jze3RZ/OLBlhpf2Fpvz6vYRcV2CX04xwA20XTQmfZsSx0hIvvTjiNy9pKGB
         y9erQzE0PyhlYArT5o1hyDLjnuxjpRsNb7Tq7w66Aik+mseEty81Hi0iyuP+zhHRe5BT
         ABapY4jlJLldknrxrUtgwHPXFqt9uEDzK1XOW69a8ibbk/rqc2kN98DTtP3lLX1EMoUj
         Aa37yob5nBlbWOzJrBa5lNkWxHvnsEVCocSePpOote9Ab8DQGp4eTTKVYu8cqYb1gAy9
         3gAw==
X-Forwarded-Encrypted: i=1; AL+hErEizmBVXbgxtVJnLwXADOA1qqIaqqQ6SGfDqrxCddTL3HTH/BKrirubwVDo75INaRCHtWqV8J0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHUVzQKfC3gVPQUEkziE7BaU+R48AsZWuaKzRC6WePEgq9T/0C
	Mv+n7JF0NWGZWbjFDvg9HkbcqoJin4E/PbHCARwiz20a/+cYfvSl71bsbm2opVT9cTIqbRwv0td
	YIzQrZ7BP4IVn5JnD42C8MBym//lgSjobQ5VD7m15Z6fa178qtCR1IUXm/lQ=
X-Gm-Gg: AZFdTZdTKF407hz60jST4AMueGyk66eEHQbBxi01xJJ2obvRBvVeo56gqhkGMsnH2Xk
	AjgcCQOST3ex5dkC/IvEDPNLI17sk8IalEvxa7wHWJv7DTfCgu1gSVqmK0apP5X4vFR03+zCACP
	XuQdsQaLzu2tc5G0VvVbAwI67r0qKaLbGz+ildv6yGDwhsEcA+KIqgIJpVOlpXlgR5qmkTFhMnW
	mefXh7YGWa64otrjqJlPJM6e9wQP1QeTI6sbLjXmJPAdYRMzN4/gV+03vunnFVoxkjqcylaYSLI
	nC8QkR2wqtZT5P7ydEudMQZDapNvaO6txjRWqUH1miKqedP6dTjbLIPVgSp2nmshctHzxMwyLGa
	xDhaIYCo3zosKhyX3SSXyssTMBXlh8UfpkhnERG7bS8lCIAjfDVWbi7Jv3zOOMmmtlJB5Kw+TVx
	u2GDyMYcxRxktzd3xKAvq492Y=
X-Received: by 2002:a17:90a:b90:b0:3bb:762b:4858 with SMTP id 98e67ed59e1d1-3bbbb0e8a12mr12446160a91.17.1798635915004;
        Wed, 30 Dec 2026 05:05:15 -0800 (PST)
X-Received: by 2002:a17:90a:b90:b0:3bb:762b:4858 with SMTP id 98e67ed59e1d1-3bbbb0e8a12mr12446128a91.17.1798635914397;
        Wed, 30 Dec 2026 05:05:14 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.na.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd5be0efcsm43194805a91.11.2026.12.30.05.05.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:05:14 -0800 (PST)
Date: Wed, 30 Dec 2026 21:05:08 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Andrew Lunn <andrew@lunn.ch>
Cc: Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>, Jakub Kicinski <kuba@kernel.org>,
        "David S . Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        netdev@vger.kernel.org
Subject: Re: [RFC net-next 1/4] net: phy: separate C45 register space from
 C45 bus access
Message-ID: <azUBhKU2CS_glXG-@QCOM-aGQu4IUr3Y.na.qualcomm.com>
References: <20261225035510.1254120-1-shengchao.guo@oss.qualcomm.com>
 <20261225035510.1254120-2-shengchao.guo@oss.qualcomm.com>
 <c662f946-821e-4c76-a833-2c25f1b43c49@lunn.ch>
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
In-Reply-To: <c662f946-821e-4c76-a833-2c25f1b43c49@lunn.ch>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA0OSBTYWx0ZWRfX5u1Wbc8GuUjO
 EuTa8t+/YVGS7kdAFtU483YJR7osGYEp3mKuOChYpTlGnasO9NOiqZYInuUkRNd96zYVAwjsr3m
 5U+FcCVhm085eBG2v3o9hZTjzZvCJSR/FDorE9PZWSddkv9Cg/UVk4jmQ7dmT2fbvM9zhQUK3S5
 EYQW2Kf+r+nRydL8W+2KZiwlDmSkbmhusLaZI8yjhJiuToQ4T21sTKTr9AIo6ygKCdQock3/+Ad
 1DCakwqKU/2ZmGI+bvSz+ztLYrNAFeMO0kt/qcNubmsIOmmfPcC3RKE3hN2J+ieA6lIuCiB16qI
 OrYg5vPd11K93Cm62AVvd8opo7poGw6b3Hk0nuXxmLPfGjP7k1/BzRI7Zc3pdbwalgj3EaynX/H
 d6qzi0MPFk+75PfBXxGBWJippAgt3mwrK0vlcGNUcrFvVq7kLhEqC6wIwXqrIaNL13Y9eUPOnNs
 UP34B1xy567h+YpDPLQ==
X-Proofpoint-ORIG-GUID: hJl86UTri_3gC9xrR5BNsVcfKPWiwHDi
X-Authority-Analysis: v=2.4 cv=GN2dgeNK c=1 sm=1 tr=0 ts=6b35018c cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=11hLKUHtS9xE65USuwIA:9 a=CjuIK1q_8ugA:10 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA0OSBTYWx0ZWRfX07lOMJFBPtmE
 2+4jO5g/kVVv78RzAr7s9V2c4vICqDLRdE8MROyrsOwHF0ad0YXNcIzgIhajF5moz/Ujq1b0fR/
 Ne3mjUGZZCGDV/2FQybQhUknij2+qWc=
X-Proofpoint-GUID: hJl86UTri_3gC9xrR5BNsVcfKPWiwHDi
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_02,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 clxscore=1015 spamscore=0 phishscore=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300049

Thanks much for the comments, Andrew!

On Fri, Dec 25, 2026 at 09:57:29AM +0100, Andrew Lunn wrote:
> On Fri, Dec 25, 2026 at 11:55:07AM +0800, Shawn Guo wrote:
> > phydev->is_c45 says two things: that MMD accesses use Clause 45 bus
> > transactions, and that the PHY has Clause 45 registers which the core
> > should use.
> 
> It is a while since i looked at this code, but i also think it is
> involved in choosing between C45 over C22 or C45. And this is a PHY
> property. An MDIO device such as an Ethernet switch might implement
> C45 over C22, but that would be proprietary, where as C45 over C22 is
> part of 802.3 for PHYs.

Right, that is what I meant by "MMD accesses use Clause 45 bus
transactions", but I should have spelled it out. is_c45 is what
mmd_phy_read()/mmd_phy_write() pass down to pick between
__mdiobus_c45_read() and the register 13/14 sequence in
mmd_phy_indirect(). I will say so explicitly, and note that C45 over
C22 is the 802.3 mechanism for PHYs, not something generic to MDIO
devices.

> A Clause 45 PHY found via Clause 22, e.g. one described in
> > DT without "ethernet-phy-ieee802.3-c45",
> 
> There is also more to it than that. Look at mdiobus_register(), which
> none DT systems use. It scans the bus, first looking in the C22
> address space, and then the C45 address space.

Indeed. mdiobus_scan_bus_c45() skips any address where the C22 scan
already found a device, so a PHY with C45 registers which also answers
C22 ID reads always ends up with is_c45 = false on a scanned bus. That
is the same hole as the DT case, and I will describe both.

> Even "ethernet-phy-ieee802.3-c45" is a bit ambiguous. The binding
> says:
> 
>       - const: ethernet-phy-ieee802.3-c45
>         description: PHYs that implement IEEE802.3 clause 45
> 
> Clause 45 documents both the bus transactions, and the address
> space. So what exactly does this compatible mean? Use C45 bus
> transactions? Or that the device has the C45 address space, and maybe
> using C45 over C22 is O.K?

In practice fwnode_mdiobus_register_phy() turns it into "use C45 bus
transactions", since it is passed straight to get_phy_device(), and
the register space follows from that today. I don't plan to change
the binding in this series. With the split, the compatible would keep
selecting the bus transactions and also imply the C45 register space,
while PHY_HAS_C45_REGS covers the register space when the PHY is
reached via C22. Does that match how you read it?

> >                                          has the registers but needs its
> > MMDs accessed indirectly through registers 13 and 14. The core only sees
> > is_c45 = false and treats it as a Clause 22 PHY.
>  
> > Add has_c45_regs for the register space, and use it where the core picks
> > between the Clause 22 and Clause 45 helpers: reading the abilities in
> > phy_probe(), and restarting, configuring and checking autonegotiation.
> > is_c45 keeps selecting the bus transactions, and still decides driver
> > matching, module loading and the c45_phy_ids sysfs group, which rely on
> > the IDs read at discovery.
> 
> This is a good start. But i would also like is_c45 to be renamed to
> make it clear what it actually means. We are in this mess because
> there is a general lack of knowledge about the logical separation
> between bus transactions and address spaces. Whatever is_c45 becomes
> should make it clear it is about bus transactions. And maybe it should
> not be a bool, but a ternary?

Agreed. Before I do the tree-wide part, does something like this look
right to you?

        enum phy_mmd_access {
                PHY_MMD_ACCESS_NONE,            /* no MMD access at all */
                PHY_MMD_ACCESS_C45_OVER_C22,    /* 802.3 Annex 22D, regs 13/14 */
                PHY_MMD_ACCESS_C45,             /* Clause 45 bus transactions */
        };

        struct phy_device {
                ...
                enum phy_mmd_access mmd_access;
                unsigned has_c45_regs:1;
                ...
        };

The third state would cover C22-only PHYs without registers 13/14,
which drivers handle today by pointing read_mmd/write_mmd at
genphy_read_mmd_unsupported()/genphy_write_mmd_unsupported(). I would
start with NONE unused, set by nobody, and convert those drivers
separately, unless you would rather have just two states for now.

mmd_phy_read()/mmd_phy_write() would take the enum instead of
bool is_c45. Outside drivers/net/phy core, phydev->is_c45 has about
15 users (phylink, sfp, phy_package, marvell10g, bcm84881, mxl-gpy,
nxp-c45-tja11xx, realtek, hns), so I would do the rename as its own
mechanical patch at the start of the series. The bool is_c45 argument
of get_phy_device() and fwnode/sfp callers would be converted in the
same patch.

Since nobody has commented on them yet, the open questions from the
cover letter still stand. The main one is phylink_phy_read/write():
once the two meanings are split, should the MII ioctl emulation remap
C22 registers to MMDs based on has_c45_regs and go through
phy_read_mmd(), or keep its current behaviour?

Shawn
