Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075339;
	b=PJIHxBbHMKPqPpD4qD69AjG9fnr+kavx1rGPh2P3orpb6fObR2gd3T2FSwE624WqB8wX
	 VaXNAR0GUwKk4tfd2qDYg+xe7YhHeuBlgXmYKICh0uOfLLuvffJ/53alBhqkRyjib/NSr
	 EANtD+JbKAcRDRBpwlWHzX1NNxezzCjKyo2IwsTkettZsSonancCfL0Ri00hFBztx8L6S
	 QbZ0HQAfeWo8Z8NryPhCk8lfP1wxZmfRNnvwGi9dqRsK0ASPMFjqoT6zj691sRChgUBDp
	 pHyhEjuBrNfzM0BubMx8TsDaN0i9x8vJ/ALY3el5EciDR1VU6aKoCrmuNv4pTEBi2lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075339;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=q1A5Y3HzDZDjH1D/LvxwJFrELJdnMndnVcI+qCZDi2M=;
	b=CPXBZm7uw7DGpQXmRcxUDlVewwWx0cXBiSWQSlmU2K/UROSi1PzJV8yBMZb4J3e+qYFN
	 AppNR2vcYHSTAy76ty2SVb9IKn5QTb0exkQcp8KVwqnoZGMhpDwmmdaIbpNq4anZzmP69
	 R46+k6Ele3HbNzHhohad3FDfhzIsnZhwGUTv7XUM+5X2T6oN2XG9yNsRWc+c9S3zcaOw+
	 4KPiYakwHlV1OfrvH19G7zWfStTIKZjnanG5kba+s5lK8Hs7dq9cB6rpT1BQHigOaD+QX
	 qbXroRqFfNV6Vj6Pv1lOY3F/yko1WUsIYQeSZb5OR2gUbpDntytRFUN+eXc9iV5pLXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ctgF6QDT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G1Qq+u2k;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88DA8606A31F
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 01:22:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88DA8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ctgF6QDT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G1Qq+u2k
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNJLUNA2415294
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 01:22:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=q1A5Y3HzDZDjH1D/LvxwJFrE
	LJdnMndnVcI+qCZDi2M=; b=ctgF6QDTnZyFvO21ASrS0y4ZAkKo+SFZz6mKMS6p
	QmwaOrQCdChTG62LMqXkDiJklU8avdluUWvnR6ZISXa7BIsZaFXujmd+9OJlSWAj
	XHHCHZOxDMxfDSFA6/ZuYZmDb/PKxutB0HLaVwgYxHlpEJvvmEoexAZbRFt6pnf7
	PSNrJmCQG6Kji4kClSSnbq8V78UFUB1zYgLa51QpFTfcElo3ZPsG6m/XA3aFc/OT
	HxXs2Mp6YWE6rcEC55Y8XiP/ZK9eqKff8RAuA33rqJfYXi9bTtVS3wxyYpsjZIGb
	l219hVWLQC8RhzQRpzc+LO8TwloQMyWPuIAe065Hst6Xfg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrfbcssyx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 01:22:17 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38aa7b42477so3899811eec.1
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 17:22:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798075336; x=1798680136; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=q1A5Y3HzDZDjH1D/LvxwJFrELJdnMndnVcI+qCZDi2M=;
        b=G1Qq+u2kx7WceFX2GjcCkk/IFk8R/YbbCfFrJlkH86CKBpJsuz/KXz1hvA4Mar8bY/
         X6obxs0Iw88C+bu4u6yADXLhE924pjWBvH4SBVheXRqXk++qOnOp4b83kVStv5rty62i
         ROdPGNIBt9W/Q5AQ0Av+mjtO/qGIgDNcuz/sRnaEZUqMs1QOygg33VluWpaApHHMsMPG
         xNbrrcb0ePA7sl34180+DinaqThK+AOTUDx1K1rdoLVrMBWWr3RUUVT0RJ+KGAEfsyAd
         S7z/8C77rUo5jAjc2LdZMuyYXCvOoOUHOKRhFUMHmznENhiIEIIMLddyqw/MLXPQqhGn
         UzWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075336; x=1798680136;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q1A5Y3HzDZDjH1D/LvxwJFrELJdnMndnVcI+qCZDi2M=;
        b=hPjTxT7E3JFLLTkgV7Gqj8tXaM7QqkgMgDuwqFA6EvKakmoclat/BZX6/WcXjOFEaN
         DSBQzxnPj5VfLUmnWgVNTGaYZ7KDyaV+QZvD0iHQB/WLy7bLHCZAMzihff0sBBFPBBZ1
         glUmtWpiou3u4Ik58B8HRpbZbiWBeDe2jZGMab0WLMn2jKyDobIb9CnSEN9KhnOa80lV
         /Xu1PPo3JxnDbo3hF2/G7/xCwbzHYqL7Bu2jKyWFs7X4V7e+WKxM0MQYG0yXbB5mEzbE
         R3EmLarkk7jBkZTYqr/lv4laKW8SlJd+hx3sOxjXFi4nObG3tZ8O4MrbIBHkqcHDENGG
         jsLQ==
X-Forwarded-Encrypted: i=1; AL+hErFHPWd9U3mjD/geJzVLJy231+l7ZcURZBSHWsTdkkA02IF6ec/V118ctA8Sv1I8E48s6haOIP0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFAR1b07Mp7X0hXnn3pNVJCuSQfX3LugjvQtYGxi+K6Z58ljfLA
	pXUbG9s3ZLdscvnsapNKK5DyPjAS4osV1PPlvoYLiCSUidnaiQ2FanerP48OzqM0eDe6KLmzf/k
	azsSvBVZqT1QN0QO2SaSgvkiu6DT2MdZDgIGWBfG9seXgAPw+hxF0qcHunFRanUSz55o=
X-Gm-Gg: AZFdTZe+pUPUuS7yjLFfsMIJAX04ZcqQpZsZMExJA4VxEkpPceJjEcIlGUqqrwC47YV
	zpktWb7HusM4GS+4R/xzvmXDpKpX5MWwppk7h3wU1LPJwtj/Vp01c9xPT5rnWR/CGBXNhWraVFR
	+sNouGAYOpxpIs7wdF5VYQoqVk+ETnFiV8t73f6D+tMXGdhz5M5J/+n3UDaMsItSaJJkRm3fzd6
	VowljZyVx0zAEkZrmqb3ApPLa2p/7D1Xwt/fy+ocreGdBS2Ho8tmJHm8IERhKP9H2TYczqjH4SB
	xCaVD5OyiWOosEpRO+MX7QNOxHtS9MrjkNx2k5ZOiFXEuTI/bloWf5R1Ahkl6zf7QeA9xQhz6/C
	O25ZYb/Kfaq1TOjgEGfPo9qusjDTxQsEv+2uK36Wr1rQPzk7v/GmBRvV5PGlLmUKLr9EwIEW8MO
	yXfakc3xHoLatsrT1qSabFWgHrNg==
X-Received: by 2002:a05:7300:d0c:b0:36c:a154:db1d with SMTP id 5a478bee46e88-38b181e7639mr9711104eec.4.1798075336227;
        Wed, 23 Dec 2026 17:22:16 -0800 (PST)
X-Received: by 2002:a05:7300:d0c:b0:36c:a154:db1d with SMTP id 5a478bee46e88-38b181e7639mr9711072eec.4.1798075335691;
        Wed, 23 Dec 2026 17:22:15 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a30030bsm49393405eec.9.2026.12.23.17.22.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:22:15 -0800 (PST)
Date: Thu, 24 Dec 2026 09:22:10 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Andrew Lunn <andrew@lunn.ch>
Cc: Hongmei Xu <hongmei.xu@oss.qualcomm.com>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v6] net: phy: aquantia: add get_features() for
 AQR113C
Message-ID: <ayxzwjDX3_o5HUJD@QCOM-aGQu4IUr3Y>
References: <20261104-net-phy-aqr113c-fix-pma-capability-v6-1-d6d4718e45e3@oss.qualcomm.com>
 <ayvNBqAKpXgtSYtk@QCOM-aGQu4IUr3Y>
 <1a074978-c969-4c32-bc1d-f003a60d4cab@lunn.ch>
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
In-Reply-To: <1a074978-c969-4c32-bc1d-f003a60d4cab@lunn.ch>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAwNSBTYWx0ZWRfX1hP+4Bg4Ty0W
 ZPSo25V1ldYdSdBHUobG28gMxZQX+Xk0ircou/4pTrlFq35UlgoPNDTFTj0Xslxg/jlDjspJ9Uo
 fxlyhjrAFxKGZwWrdi8r2FZWtHxT8HE=
X-Proofpoint-ORIG-GUID: yK6kfpoYbXkkF8r87og4r3G0TO1-kFY8
X-Proofpoint-GUID: yK6kfpoYbXkkF8r87og4r3G0TO1-kFY8
X-Authority-Analysis: v=2.4 cv=fp9J914f c=1 sm=1 tr=0 ts=6b2c73c9 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=-_yWzujpupmUxWy8zYkA:9 a=CjuIK1q_8ugA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAwNSBTYWx0ZWRfX+KhCVUb5lv3h
 XadcCHAbz52TymvlsBE/1KxNs9am8hN7j0GBDDbODSLkGUMEAgD/Zyb1FC3wsmqPpe996et9XjQ
 xL7AwFt62NImM1kiSHZRv2iP2MQYqxPY0JiJF3byyXvFZKUopQyXEHtJrrl9oAmPsgzo9NY6My0
 Kf+Zp0uWtiYDvRimQy6NIFTMEw4KREM62OJbP1GuLMYyI2VpvNzEpKfBBXFV1/WH7SHXoWmAawC
 I34iBvbQL3uQ89Xo/jfsdrrHnkQYMaxEkZRTiHZZnfwZNnKL9wNvGTCs27yPRS7oqb1kXp20I1k
 oJ+CWzSWE6zLalSLG25xZf+WNOR4REU+iyaaWVHpoh+o3JblN3+31ANatVx8wyEGj1S3gbctFmZ
 A9LLx1JJp2Fo8Z0zndf4UQpxVZPbo6ysP3FybIdwclX7MEiwIbxzWPXu8+XXC8TJDRPlpdbC4jo
 qKNbxtb58PI56r9YVVw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_06,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 malwarescore=0 lowpriorityscore=0
 priorityscore=1501 impostorscore=0 phishscore=0 spamscore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240005

On Wed, Dec 23, 2026 at 11:33:20PM +0100, Andrew Lunn wrote:
> On Wed, Dec 23, 2026 at 09:30:46PM +0800, Shawn Guo wrote:
> > On Wed, Nov 04, 2026 at 05:59:13PM +0800, Hongmei Xu wrote:
> > > AQR113C does not correctly report its supported speeds in the PMA
> > > extended abilities registers. Without a get_features callback,
> > > phy_probe() uses genphy_c45_pma_read_abilities() directly, which
> > > produces an incorrect supported mask.
> > > 
> > > Add aqr113c_get_features() that calls aqr111_get_features() as a base
> > > (which uses phy_gbit_features as base and forces 2.5G/5G that the PHY
> > > misreports) and sets 10000baseT_Full explicitly since the PHY also
> > > misreports 10G.
> > > 
> > > The AQR113 likely has the same issue since it is a closely related
> > > variant, but this fix is limited to AQR113C as that is the only
> > > hardware available for testing.
> > > 
> > > Fixes: 12cf1b89a668 ("net: phy: Add support for AQR113C EPHY")
> > > 
> > > Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
> > 
> > This patch is now in linux-next as commit 184ee52965c3 ("net: phy:
> > aquantia: add get_features() for AQR113C"). While bringing up Ethernet
> > on Qualcomm Nord RRD, which has two AQR113C PHYs, I found that the PMA
> > abilities registers are fine. The missing speeds came from how the PHY
> > was described in DT.
> > 
> > With a PHY node that has only "ethernet-phy-id31c3.1c12" and no
> > "ethernet-phy-ieee802.3-c45", the PHY is created with is_c45 = false,
> > and without a get_features callback phy_probe() calls
> > genphy_read_abilities(), not genphy_c45_pma_read_abilities(). The
> > Clause 22 BMSR/ESTATUS registers on this PHY only show 100M.
> 
> Many PHYs which can be discovered via C22 but are actually C45 call
> genphy_c45_pma_read_abilities() in there .features call. This is more
> robust than assuming the DT author added the
> ethernet-phy-ieee802.3-c45.

Fair point. I'll send a patch to make aqr113c_get_features() read the PMA
abilities instead of using a fixed list.

Out of curiosity, has a generic fallback in phylib ever been considered,
e.g. a driver flag that says "this PHY has C45 MMDs, use the C45 abilities
read even if found via C22"? Or is per-driver get_features() the preferred
way?

Shawn
