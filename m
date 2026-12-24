Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798125189;
	b=1MylXvWmPZ0hE9gv5H3DbiNOpUuWQ6eQc/Bqm0z6n3ozi9ib2jqFbsiFn1VG0c4eenO4
	 2Ha2LynzW/z0jXdFCEok6LvRvwEj66LYw0PgBg6x1gVjbkOPuxeWuX3IDNliYXIjOCTmv
	 TH4P3d/LPX1UTL0CK2PI01LWbnLFlOMPPas6fn4LEz7VLhDy24siFA5SKtXzGmEzxCe2J
	 s5Cez0t6ZiUO71gd1sslgbmK7MfXIERqqjKDKD58UE+F0n4GbvpnD3w3xG3y8sjkzkIPb
	 m6cNU7SfN3Jwugr65Vj4W1BnMrdSAY8B6T2y7mXuqzOISTEqiQuHJC/WuLCPcZoCSmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798125189;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=eoYXtBzb6ZspSSHu9TvBAVUGQQ70AAJ9ut2lwV1Gako=;
	b=4EnLpWwXgsTGWyyTEeuCkXSCNQnEgrmWJYsQD9ZIgEHYhu6ipoCWt6zuMzpuprHshrF3
	 6O9jPTfc8JiaHVwszJnapNrWt1YtX7I8AlfbAT7hQK+xNE1cPEErlJZkjkodQ2uEYyKur
	 9oGjtJlB3zq+vodDfLzhQyORyCtaozDXzrEXtH9twOjuCvwHGDJPEI3V6fk9LpMy3lW4N
	 kmcmXrRnWMH3B6h4sRJzz5FHgXwti8IiIJRvyF1Q9tCXwnQQekBYjUtXnia9CV3WeuxaI
	 vj4jeOZpL7y8J3B0/ZOzYaSkQZuffpqY3mlDqb4Yw1OPmNWNAtEaMFW3IjbNacBM1/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ryfu+Yoa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ns2GR7Fm;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB298606A693
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 15:13:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB298606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ryfu+Yoa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ns2GR7Fm
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOD3sGw3283188
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 15:13:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=eoYXtBzb6ZspSSHu9TvBAVUG
	QQ70AAJ9ut2lwV1Gako=; b=Ryfu+YoaxlBSuA2haooaUemO1pDRLTwZoCQaY1z5
	v9e9GATqsqgNCb/2O07K/uTFn/8Eo5QTsCvdPxC/8GhMoGAbjJIQtoszMN3JsvC+
	hF/TBszot1BVGLEHnECk0fN87ORuGnEnc3uYOMdm/IMx+iwSPln5rvYlvwBOI8M6
	ykfEXE4kp/51w7qOdA7j4Xe+z1/82F6TmzP1Lu+ewLZC+epQoIkH2MG0l8ZsC+Eg
	gQsyM/RkgocDeO7sYNH8JfDGhufLtHQcByek+v++k7tzRPVJ7fBGe6KrUlfenasO
	DAwAMuJZMmZEdLRFfPCn09aDJe9FD6w/xCKqQtGes2oY2Q==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrnw72vdn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 15:13:05 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-383ec96a7deso5258436eec.1
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 07:13:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798125184; x=1798729984; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eoYXtBzb6ZspSSHu9TvBAVUGQQ70AAJ9ut2lwV1Gako=;
        b=Ns2GR7FmBOMXzlTIHAJUOyBjHinbAj9l00pQr37Yqctrw0O9QTbggDn3hAaP9f3rwV
         42CodgHa2LWK/1wDjOXpnOD7c4nFjvsr4cYMTwmE7Qn8+ICNJEkASvU845NFwdnNe3R/
         RCbEhN6b9R/8ph4DcV8LD7q69LfixlCkRM1D/hrrc8zaYga1NiKCRxDetndsiN9Zo3uD
         Xa6Dl0IdgjqttGJtbHHjSdydIPx4NoEDdUWd3SvFlonDtpbi8ViaTf/NduAjT4D8HdzF
         7xIKUbwGp/Ea69EigVIMF1KLZWB/+9Hz96fSIZrA2ZMXca0f9CZw9P/tw+8ZB/GyWPMV
         ibYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798125184; x=1798729984;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eoYXtBzb6ZspSSHu9TvBAVUGQQ70AAJ9ut2lwV1Gako=;
        b=2uo7a3DUJPybQNYllE+V7GRP5etzkJpscJ/pfc/pu/LKlD4KgNmuTNfWmxf7KSNH0R
         PcCJ8jXMVfhwQIgCWcmIY+KfdLqGzdTtp+iJmB/fjgjTYSfqqm4NX1jZh8hBtvgkCKqV
         MQJuc6vuJOC2uUZTMFXbZeOmHXyp8tq09B0ygU7pyMPc+4FxlRlhnTyuTsEk7/xfVYdr
         aBmsYOEjk6sZ/6FNOE7pGsh3zfJNKxrHalxe3wyaDBTZiTVrdorja+rEShHuZNgjIYZb
         8us7QVQ9wcjxwmKOWydxx4sRnv6y9gjNgoNH898qpXkG78QISNZptGuhNnwpKIwx0o6e
         zm9Q==
X-Forwarded-Encrypted: i=1; AL+hErGRcYqWLdWzt5WvXEqqTOgjCHzsKK5v5KdvoqxSuQA3uR8pvzdWTbKnTGrDdH8AvVUmjHZ6XHo=@vger.kernel.org
X-Gm-Message-State: AB4q+uF0vYhM5IIUYLYyJQtu1trMiJYpZm28E4BUHE1QYcNT+yu7ApWP
	+3KOj7XmlGQmve/z3IXt48WOHu5uAFAjTG4NLglNytQjxwwWKtjQp9sz0PD9q0FuLS+Rn7bLbXv
	otYtklY/O1km605BMUT61B60oppQOJQScfUNOQZcyybqN3j6oXuwdMhXd/NQ=
X-Gm-Gg: AZFdTZeSN8OZoev4DwVRd4G/2oQ4yq3yVq4gAiYvWVpX9yUKcR/5CMAIYUWGa08yO8Z
	ADrXrHtW41MLIFOVnnbXtUEEY5HO7JT3ii83sh4N2t2AYbEna5+XF1mlc8TtSJcuteIYGHhjsv+
	Eb8hHLX3XmsOlpW3+wgCkqTGimidOCQneW/Zz0TLr7w2ULUelQEfXqMNXsBr6KyYLtjC5pShaL2
	bNKnmm8oj5D3eb/acXeFFVQuyBZW/ANPOwchLNsdWU2KV8m7Wmj2poLDEtoU6mILI7d1UuVZZTi
	NhlcINGvRIdHiZxBpkEZoOrmy5no+BvqrUcVZw2lT5PoikDe+G0vHIvoucAzg6AESQWInZM09cR
	mCfmn0MWTNoXIms9S2xz4A7QI9Zkf2hl92Nfc+jssM29fCPCWjoVgZ/2slKsmES3TzqfQ5CdCwe
	A2oaAl/e0oK/TxVe9Og/6OvoDIeQ==
X-Received: by 2002:a05:7022:281:10b0:1b6:3987:ec5d with SMTP id a92af1059eb24-1c9adab8d9emr8065754c88.0.1798125184205;
        Thu, 24 Dec 2026 07:13:04 -0800 (PST)
X-Received: by 2002:a05:7022:281:10b0:1b6:3987:ec5d with SMTP id a92af1059eb24-1c9adab8d9emr8065730c88.0.1798125183505;
        Thu, 24 Dec 2026 07:13:03 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c886csm54040301c88.10.2026.12.24.07.13.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:13:03 -0800 (PST)
Date: Thu, 24 Dec 2026 23:12:57 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Andrew Lunn <andrew@lunn.ch>
Cc: Hongmei Xu <hongmei.xu@oss.qualcomm.com>, Jakub Kicinski <kuba@kernel.org>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        "David S . Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: phy: aquantia: read AQR113C abilities from the
 PMA
Message-ID: <ay02eYwrnjBnZimV@QCOM-aGQu4IUr3Y>
References: <20261224051715.1129100-1-shengchao.guo@oss.qualcomm.com>
 <CAPTcHHR0ui0sPZ36uiuCZSi4kGDPsP2tjM1kAqwMByMGLXO3hg@mail.gmail.com>
 <ayzdlbga0knRXqH-@QCOM-aGQu4IUr3Y>
 <666cacb2-f834-4ede-8063-51c895292bde@lunn.ch>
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
In-Reply-To: <666cacb2-f834-4ede-8063-51c895292bde@lunn.ch>
X-Proofpoint-GUID: ZV1YIU96iDZR-QloSU9ZKGEZ5kkofrxR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA2MCBTYWx0ZWRfXzNv0IJ/g8LIM
 FidBT12dC8KcaxKnC3Nm8w/moAl/JEToDj3DDkrA5zqU7X3JufHDGhkVDgPpzWKei7czRH0RlBf
 JN3sxl7qaP7FuGWyFmqG6f+oHk77YLC1BwA/JvrvIoGFT3tNjdBuQLxAdHmNmtZWIGpMITvbOXr
 B+lL4ma63dvemwAdAOVPDPfPnXARbebm0gpSdCeEASdlqLEYV2aZe5KpOQQCEjPu9lKCtkRRuLN
 s7m7tHRMj2q6KQN3g1zsyzFGiZCmNaukbwIUfd9c0WvDeusY49EWfHboWGegUdt5rGWoKhT5N39
 S38PTTAdFV3Um8FheIzsU0Qw+DaeyFrZUbiw1puXtwMDmWChpIeXyM/FcfAS7w6LnjlOOKAOXWf
 bYzzsU97a5BguqwzjBvDZcaUDRDWJbPRcNDXFbgKeSFDF+y/aN/HoTe1JpID8idY95TsOobYSjc
 OLXypeL8gxOCY7nF0WA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA2MCBTYWx0ZWRfX6nOFM/fI0XY4
 xHAjUDABGGT1ghL8gyqnr0bIFUbf6ii5wowgbpqxzr6o96OvVnt4Qa/OFXLXoslQP7Q9h0qWW/B
 HWNLKIe4+Wg0JHMh9UxrjTVMVjf47NY=
X-Proofpoint-ORIG-GUID: ZV1YIU96iDZR-QloSU9ZKGEZ5kkofrxR
X-Authority-Analysis: v=2.4 cv=dNQzC+Zb c=1 sm=1 tr=0 ts=6b2d3681 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=Fh8UKyDMarCClESZkbwA:9 a=CjuIK1q_8ugA:10 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240060

On Thu, Dec 24, 2026 at 11:40:43AM +0100, Andrew Lunn wrote:
> > The benefit is that the link modes come from what the PHY reports,
> > rather than from a list in the driver. The fixed list advertises
> > 1000baseT_Half, which the PHY doesn't report.
> 
> That is not good. It needs to be fixed one way or another.

I need to correct myself here. The fixed list puts 1000baseT_Half in
phydev->supported, but on Nord it is never advertised. stmmac doesn't
support half duplex, so phylink drops all half duplex modes, and
7.C400 reads 0x9c54 with bit 14 (1000BASE-T half duplex) clear.

"which the PHY doesn't report" also overstates it. 1.11 bit 5 only
says 1000BASE-T, without duplex, and genphy_c45_pma_read_ext_abilities()
maps it to 1000baseT_Full only, while it maps 10BASE-T and 100BASE-TX
to both duplexes. ESTATUS over Clause 22 reads 0x0000, so the PHY
makes no 1000BASE-T claim there either. I don't have anything that says
whether the firmware supports 1000BASE-T half duplex.

So the difference is that aqr115c_get_features(), and through it
aqr111_get_features(), take phy_gbit_features, which includes
1000baseT_Half, whereas the PMA read used by the other Aquantia PHYs
never sets it. Behind a MAC that supports half duplex,
aqr_config_aneg() would set 7.C400 bit 14 for AQCS109, AQR111,
AQR111B0, AQR114C, AQR115 and AQR115C.

Do you want that changed? If so, I can add a patch clearing
1000baseT_Half in aqr115c_get_features() to v2.

Shawn
