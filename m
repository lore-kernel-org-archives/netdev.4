Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489749;
	b=mzWlP55T8SkeFRUhFFizRisrq9p84BK4p/VEB2tDGn3BQ7aB3DIC0m9U0P1MOhrH73Tu
	 gOSE3sfQWeG2Bgsl9yMz4MI8AeIECH+F5YipZ8rYBbeTzgrF2JH+xs6ldevsU4XlTOeKY
	 yZcR11fN0qkEDwjpN6fchpatT8A4uYr72cLlHTqEEOM6jiK5NHRci9A3FGHHgXOsVnRat
	 1nMiz22KWKmJrBlY+pryNfctL4tpE+ZUx3Ii2iwgv5U14Y1QYM4smr1t9UiiPZyNZwt5i
	 lR1Mmu8NEU9rnaXRBxlGNQCm9wfxrZg2PwbeUVFUtkUsY1twKujKi1FVvIpmb6GdDTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489749;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9q7oc+1RkrLFopK155+sMwigWSAN8lZTwWxRyGMh24c=;
	b=ENlkm3Gz2r9zmZLgtuqWC93bpCregVw1wXADykXJEuAKITjiMuryz5muz1vg41iS2jnx
	 bdQwMYCthwUL3dJeNwMX7oRDSWN335DM/aJsW3U9oD9+OsOR0l5o2B+vFIk4gVIQbKVO0
	 a8lnAVmxBrFPEJOTDiLw/6+UArOZzww9fN1YIgji8HTWtlhc4XTnJn1og3sqhFVhCx0lj
	 WsvGNiF8M+9xLbcKUV4TnXX3yF1Pw7AqGw8q1Cb3DIGoQ6eN+D46vPeApuTspFoEa9EKm
	 VLOgbv2JTyY48DuCm3CLtVcLSt6kHZq2oA5aE3TBxliBN/ZQL3YmEWPH3OJORkhvLkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AAbOci2R;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="fBIgs/si";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BDDB606A321
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 06:42:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BDDB606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AAbOci2R;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fBIgs/si
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bR2P2402210
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 06:42:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=9q7oc+1RkrLFopK155+sMwig
	WSAN8lZTwWxRyGMh24c=; b=AAbOci2R1027bxU72PXvB4QsRcsR+Mb6zhZxXz/A
	VTiVzLqpdmxjqWDARsCSA8lN5u+CsYFoeSa3by8R1IP4i+pHkBZKcZ/jnwhV2D03
	LohRBLDxRDSsQNyXACC4EztowteShcCGO3XiBiO7UzrHc3h3xulxRWcGJggBjnTA
	p6rC95uK14TWXAFjCKdDwGJSq9DNFsqsDJ6wlV8V6AcQz26woPs3V4JVWjMPK7L4
	IQZP1YUjjlPZCg2adFJ3RUDD41i1hW0g2eo9zh+vWaV7pzhD3uJWe0Qgbr/OQ6tr
	KWuS9NRVeIHnka3TIlCp5Mjd/US1AF+PSfqA8VrZrRNb9Q==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hggrx4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 06:42:28 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b5dd3ea77eso389382a91.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 22:42:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797489747; x=1798094547; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9q7oc+1RkrLFopK155+sMwigWSAN8lZTwWxRyGMh24c=;
        b=fBIgs/sisbrfuPPvG0ob4CGCUznKvI9xQF2I3exVgQJmiyATchhBL0Q/84eMBIFffk
         h1ZB+czqgsVSA42DHyxbmjbfvUJCvz9gaYlLb3an9rX8SzaUCJTw9lcK2I6hwP0M6t8s
         cN+J6zZJbwhbudRCwCVxOo11Ty/Ia31jxuECMkTnhYQ29uv8r/FxuIl+t7VmrEg6AVZq
         KmpSxhKJ29Lf0tcccXSi/OyxhBgKKph++4hdM8RtD0VUqljxRtkycP84dvWn9+REsw3m
         Txbd/QgcvHqdp3iPazI68QmsRUn1qlx/dpfJZGmHio+I0MLJxWCmZcVHfgXwQksDl9IA
         El4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489747; x=1798094547;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9q7oc+1RkrLFopK155+sMwigWSAN8lZTwWxRyGMh24c=;
        b=TlmNXrpHxeXmz11efVDHTfVEobZn+z8OjgX/V9Omn5EVKSQraZcCJGjuyWKlO5vkGZ
         omf7CPXNtzZgWV7bhLhq0gYRG+xuYUX0RkJ7/2pw9rzsP6bWpX9MFOApwUJ5ZzFg7FWt
         no6idOYXNNoC6SXB837XKhLAkt5sjt3CjVICwS3DKvwDeYpne8Ww7JkBQ6TIdaNk1oxR
         Tk9gRXVCGyg+MrxosNKY50AXNvMg5tmOfftlJm+w1+4Uc4L0xabobEgwzEnaC1++5qID
         E1kCTyxLHlJ4W3PVWTEVIHzsqSpxIj5esfll7GM/JumDhfGZas1cg6zPO+N6DBBI/jnz
         Q90w==
X-Forwarded-Encrypted: i=1; AL+hErHO1sqCUADgF+GFeBjeFutx9YxNfI3UwuYQ+c8BdM0dNEoPH8VHtlglXxo4LVU9zMuGeRsdENs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLsrTZbKHs/by3KJ+xmypqa0Ao4z4M2/r+HgDcOA4cYdnr7jPY
	dL8nBckvQkN1GB0gGDI92K+yWsE9VLAFKIMauPTnJtYGAVd2QBwGwCHV62Ou76tkt+4qff5wM7G
	V8UD/Qn5ktYnFzX7IW1q2eA86CuazqN9qfZwLFEeIC+rz9M2NWoLVa3VwWds=
X-Gm-Gg: AZFdTZciM/nE+oW34KoTniJN8cMVp9UV5hFQtNBB065E4DOSRi1j1ekUOlS1FrWwsXE
	YblyeuS7INRh+eJRSbSJSkvg8FYV+E2LsZ3F4h0rkgVs/xZY3tEbHOWWtmc1zsM7DpOj1WGUkyg
	T5O3jJH/qseUB8VEza0eH3hjqiU/HLxccxWdXjlHXiKcYwBYj2w+yLJnIJsVo2ecRdVipt7Mevy
	7hd4VAc+0VqLL72m2YlD7ZBUNbiOkkejkUUcEasRiVrl6dLc6aIStGU1vTNOWQdavHrYm77VhpK
	1j1rsxxe4PntYL+KhWg9dRu7PrP7hdxOT1DClNbsCgsaGLs8xWetJCOuMo8w0UeI1eLPBmokt/p
	3QgFa1ogc7AaEjMB3FHx/myLH5WBKlUv3/n/o8feQ1yIlx8zwxSwFqO0c3hIiUdoCA24s19eMZg
	==
X-Received: by 2002:a17:90b:540c:b0:3b9:47d5:4c41 with SMTP id 98e67ed59e1d1-3b96f55a249mr636301a91.6.1797489747138;
        Wed, 16 Dec 2026 22:42:27 -0800 (PST)
X-Received: by 2002:a17:90b:540c:b0:3b9:47d5:4c41 with SMTP id 98e67ed59e1d1-3b96f55a249mr636266a91.6.1797489746583;
        Wed, 16 Dec 2026 22:42:26 -0800 (PST)
Received: from oss.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbba1asm14555464a91.15.2026.12.16.22.42.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:42:26 -0800 (PST)
Date: Thu, 17 Dec 2026 12:12:16 +0530
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
To: Andrew Lunn <andrew@lunn.ch>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andrew Davis <afd@ti.com>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net-next v5 05/10] net: stmmac: qcom-ethqos: add
 DLL-bypass for PHY-managed RGMII delays
Message-ID: <ayOESFhBoDzuULDw@oss.qualcomm.com>
References: <20261214-shikra_ethernet-v5-0-ea0221089a80@oss.qualcomm.com>
 <20261214-shikra_ethernet-v5-5-ea0221089a80@oss.qualcomm.com>
 <3f400afe-e157-480c-a08f-e77e979d590a@lunn.ch>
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
In-Reply-To: <3f400afe-e157-480c-a08f-e77e979d590a@lunn.ch>
X-Proofpoint-GUID: putNPnrQZ_CdF1un726ZWymbsqPWaXMZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfXzNio3hH5c1hX
 wxGbmjcKU33O/r9s3vXainhTWeXagORg/aU9zwHbfgEaaW3P94mIu2PmBPA5RVX+FyppQenED5n
 3OI/ay/f6Qlqp1MdbrahFUDYcLIJigzy2Mfbg67UmmR/rlhyaSHg+ZjpgABd+9VSK1HX0F7ocZs
 noSP/IbDtRrjpilA+ECvLMKI9iT8ZlP+CcRvROaojClHJuxk00yoiVvwl42JLAFk8mdlW7IiH2n
 L6sCuJRWr9I/h0MinjjMUABwQIo6nwCIxaro2jXbMVZAly156DeGp6dlWlPZ9OzhAphDDgXrx5e
 65XSCura6KQ4/kcbokkaq5E+wilB1iSrljRt7bkmBfHDFYTjsHw08JCPq9f/hQHwAFoK5JABp9+
 2L1eDHipfHu6dh1NBpgRRma/T2RchuJIp+eLAD5FPdldA5ay37VlaJcqSybutEebX0+9k6kWoHu
 GoQfKEg/4jSqAzgDL7A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfX+/qmnbaYO6T+
 VhkP9fX9rLAuv3osrUa/34+cStZW4cMNfaCd4DrhLCSMhJX8AS64txu54lXCSCi34eBT3f82oAs
 2QVcwi17Jyg6C0zHAFfla7CSNw7jcIo=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b238454 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=2_h2fYecv1F4Ojg9QoMA:9 a=CjuIK1q_8ugA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: putNPnrQZ_CdF1un726ZWymbsqPWaXMZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170026

On Wed, Dec 16, 2026 at 09:18:06PM +0100, Andrew Lunn wrote:
> On Mon, Dec 14, 2026 at 08:23:12PM +0530, Mohd Ayaan Anwar wrote:
> > When "rgmii-id" is selected the PHY supplies both TX and RX delays, so
> > the MAC must not add its own. The driver currently falls through to the
> > generic DLL initialisation path which programs it to add a delay.
> 
> This is only part of the story.
> 
> "rgmii-rx" and "rgmii-tx" mean the PCB provides some of the delays,
> and the MAC/PHY combination needs to provide the other deal. "rgmii"
> means the PCB provides both delays, and so the MAC/PHY should not
> provide any delays.
> 
> > +	if (!ethqos->data->phy_managed_delays ||
> > +	    ethqos->phy_mode != PHY_INTERFACE_MODE_RGMII_ID ||
> 
> So this is not fully correct. The value of ethqos->phy_mode should not
> matter. Just don't do delays at all if phy_managed_delays is true,
> pass ethqos->phy_mode as is to the PHY and it should do the correct
> thing.
> 

My bad, I got too tunnel-visioned on ensuring that all boards use
rgmii-id with PHY-managed delays going forward. I will do what you
suggested and just check phy_managed_delays to determine if the MAC
should be in no-MAC-delay mode.

This also means that I will probably remove the following warning (based
on a Sashiko suggestion) in the next version:

+	if (data->phy_managed_delays &&
+	    phy_interface_mode_is_rgmii(ethqos->phy_mode) &&
+	    ethqos->phy_mode != PHY_INTERFACE_MODE_RGMII_ID)
+		dev_warn(dev, "Only rgmii-id is supported with
PHY-managed delays; configured %s\n",
+			 phy_modes(ethqos->phy_mode));
+

	Ayaan
