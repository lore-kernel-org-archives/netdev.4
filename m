Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329798;
	b=D2zBjRghFybWRzALpfCF6bzIt1ucojvZ4TWIFIuooo5dy0Jxwl+mz2uq3mWrHWBKblCb
	 uSb4JyJauqH3wvefzhDn8t3zDeLA0tBiWcWc97HmQeeBglC8AWCkCXUsRp8yvQdQlxX2I
	 1qJVsqkuNMu/RAc5rv4JTwIGmUbgPyP29pfSExzB45YlogI6WaCuIQcgIe4tI4zrwpDtP
	 84kjnNpMcGqNSGyuxAKEBO1qZ4jiuG4c0Sql8N3IuReABWQU475HOoimzIXug0unVqPL6
	 KbtlnlELb06c9JEfXrLc8G2GwmDbDsYEGZQ4g/2RaidOS/mB6f6W3J6qJqZnUCstpnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329798;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=W0xVwDOq/V9w5OPol4DJ64zUpGdYl85BTTC99v8lo2k=;
	b=VYRfSVCvx9MA1DuOcSWTF426hxkWiJwFsqQS7lSWC3yJjZvjHUipb8rZvEKLQmx0gX86
	 m+X8VcN8ki6mEmcYOeL+euECNlIlD6MbLg1SRGR7u3RqPUFYOsxVfaPVu/OUvbGIisx9g
	 bT3TYnYWlmX8Yvaw2+uSTUqZP2oOz4iggFJVHKl3mHfGnM24zPxufC3KDn0cBl6Y7lRBw
	 1BeLmU75g8Bq8Q46u3YCIqVGFROEAsZu9lUEu975A0az7gBtwy7A+VLBL0pObrpqJ+SRL
	 AG2G9dwockKVaepOUl1BzRi6t2bybuB93GjZYcoJb1SvwMHkmPoaWwIUW/kUYTyg/8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GceZfOAY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jIvw9Z92;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40086606A31F
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 10:16:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40086606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GceZfOAY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jIvw9Z92
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7U2ma2433795
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 10:16:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=W0xVwDOq/V9w5OPol4DJ64
	zUpGdYl85BTTC99v8lo2k=; b=GceZfOAYcqOyXV8uEDwk6wLA5M/bqCaKkA7N7J
	cJccfYP8JT4ENGbpDZCfANZ5IjXa++B7HzEl/sMPhqrjLB2qiyuvBp+vfede5Mo8
	Ob3KY9tsZkhyB08cRkaEt0in5/RwZeCHCXukNV2aQsJkMC2SgAV7Duqox+zKof2f
	AFeMQ1epr9XD0wZ0NdS8R6PkTd4BZvLjrQew3pLNzS+fTr6whVAmaHIyLKS8OjMh
	Vmi6l5TKa6/HglOw9xD/J16PAof4ujDvw1iVU3OOUtrfNMSKh3ZyTMbDdLXoY+JO
	VoUKLXGluH+qC3Nr8judMgYd6V9XCBhtX63MVBaintwwKj3A==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e0rpe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 10:16:36 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5d5f5190fso382965c88.1
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 02:16:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797329795; x=1797934595; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=W0xVwDOq/V9w5OPol4DJ64zUpGdYl85BTTC99v8lo2k=;
        b=jIvw9Z92sw/W5/oPHdnZeY88sNOE6RJMNd0+lsXCnnZ8S+5Q2EMM9ugxSl05BQzPlv
         mW3WwoVGL/gCK9peh3BWyHvAE05RGvolxz7Cv3ncIpzRJ2ib3aEgfmF2lRafaYGtjeDe
         HxX3INoMD3+5cGYHCNdoMMj08CIc7K7W/hIjkzowFXuB4Vs163aUN2mV0l53x0AejxTO
         Eigiq6jFetY9oWH3Q4vop58bFdskh2hBt/fimzNMzLyH3sTLKbxLmT5HFp3PqWBiakII
         VO33hpfXBgOGYT7dcTT5fdHkSq7xdK+Hf6Hdr6BFciMXzmnBkElyzme2ryypt6rtPIaD
         i6vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797329795; x=1797934595;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=W0xVwDOq/V9w5OPol4DJ64zUpGdYl85BTTC99v8lo2k=;
        b=Bu8VxcaFJ+7NmX9uUaiE0QoQoXHGX9yevraLhHkBgRsGGlft7Rl7Cu2ZZJL6TCBlwJ
         BL6MnCagKMYAucsizXMq14kbEFKI6AkDCLwgjP3/sbOlHL248J/CamFuKR2/PYvDES+C
         Qlji2DntfahHJhZE/8njJMJuMZ/BXLBaS8iVFqmWAKSOjVNhjlq3vrQvBilM7WFzN7eA
         4BNQKy+gvGTEkiQtRRYi52tLPnT8ZeBePjIEuQq96oe1UDd1lXKlevOf73/b9+GGMKg4
         6Oa+vNn87pPlqIDNPZ2uCFUHKDA9Pgj7Z/9lAZ0GNlFIQ4eYRWQdSO1dfl2uF/EYjAoY
         BrBg==
X-Forwarded-Encrypted: i=1; AL+hErFfACMBtAV0YiMSiWqmV+Q0n5YO2odTj26Rx0Lwk10NeT/uXeLY3ajPjZKV/4fT608ha64LytQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Zh6e1ABIA7Eg37mPXeokmH4D1IPlzu8Zu4WLAc8PT6hTjF9Ai
	/A0mejUXes11ooT3uOHlGw6s+vl9vMRbK+BTGoufd0WvAeCw+MyFUS+qpH1qkBN9JG0fr1DwIbA
	n9/XSOKEVDxjFW1W/yOMEZppw9G5/jgmG0WkcrnB/gQ1ESkjnKuScL2l021c=
X-Gm-Gg: AZFdTZe3Pd2W7Th5uq1rouIyXc53sjfvaoAAVl3GrMogipsrssxRmxAmq8sCroYvOL5
	+c2cHIvqr+D8TarDvL4FwvyhoFaMvEntQSeKDw2uyqrkm4juPE47g/R5dUbbLOG3M7V7wSVNNM4
	BFDwTgwNaj/yTPlSTyuu5x0ct420DzrZI5RBxGnsk8duWXZLHWEZjidKfjLAdvRLOP066kxSJjT
	ROWSNsxWRCLiHhhQgojZuXtS4C4Ercx0SPPCE23BO6VWw3V9DeD6k7VlnfFZOgE1RyzcmYeHb9Y
	XX6o4z5UHMtitWNdd9DoZCYw2gpqqw/fSsruBbhke/DhK9hMZ93+IUj7h4E8MAmej5DDykRmkUI
	/dbRBbQvd039SGW35noh7IpnYPssCsR7ciHfgq7ndBlc6TlWIBnqIvidtXKls8MLYMgreehc/6q
	TjT59Py/PpxwxZxf2d
X-Received: by 2002:a05:701b:2312:b0:1b5:b04:139 with SMTP id a92af1059eb24-1b78384b178mr1388694c88.0.1797329795436;
        Tue, 15 Dec 2026 02:16:35 -0800 (PST)
X-Received: by 2002:a05:701b:2312:b0:1b5:b04:139 with SMTP id a92af1059eb24-1b78384b178mr1388672c88.0.1797329794822;
        Tue, 15 Dec 2026 02:16:34 -0800 (PST)
Received: from hu-luoj-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a9f3sm3168854c88.2.2026.12.15.02.16.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:16:34 -0800 (PST)
From: Luo Jie <jie.luo@oss.qualcomm.com>
Subject: [PATCH net-next v2 0/2] net: mdio: Add AHB MDIO support for
 IPQ5210 SoC
Date: Tue, 15 Dec 2026 02:15:07 -0800
Message-Id: <20261215-qcom_ipq5210_ahb_mdio-v2-0-3f94c718e1d1@oss.qualcomm.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIACsTIWsC/4VOSw6CMBS8inlrS3jlU3HlPQwhBZ5SIy20hWAId
 7fgAdxMMpnvCo6sIgfX0wqWZuWU0YHw8wmaTuonMdUGDjzmOXJENjamr9QwZhzjSnZ11bfKsKQ
 VhaBMUJJyCNnB0kMtR+8dNHmmafFQ/hQ31S9q/F67ezvlvLGf48KMR+LP2owsZiKlHOsCL5L4z
 TgXjZN8B3sfBYBy27Yv2cngnd0AAAA=
X-Change-ID: 20261211-qcom_ipq5210_ahb_mdio-3d797e57e342
To: Luo Jie <jie.luo@oss.qualcomm.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andrew Lunn <andrew@lunn.ch>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        lei.wei@oss.qualcomm.com, quic_kkumarcs@quicinc.com,
        quic_linchen@quicinc.com
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797329793; l=1996;
 i=jie.luo@oss.qualcomm.com; s=20251128; h=from:subject:message-id;
 bh=puq0++jDNsAn65Si4W6rwtyPHxh6rlw7gXc+S54fk3k=;
 b=PuY9339rzWTjKkGVV5Hoo/ciJNs7LSxF98RBS2knaBWxouOi3yXqWmjcPZbGL7tsf6i5ehWwh
 xPJEaFXPiBjBATOvnSSzabDhHUI+QmZdmQ66tfVLfFVmoy+cJBP0ri8
X-Developer-Key: i=jie.luo@oss.qualcomm.com; a=ed25519;
 pk=gSsYMDakxtd6UDFYDdA9y9yjIs5Etp5GK/3DoXWPyS0=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfX+v3cTTmM4b0n
 nvXoTpQiTrRPYPMYq3TqnbwihYjlc3OdK3Ws1duhlbNvyGYvHm/0GBI3aq+MyGjHppZ4DOMHla2
 IrhVIcmm1svIMdIWswFE+mIBSAL+pgE=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b211384 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=tjBcdYvHYE-aS3iDw9QA:9 a=QEXdDO2ut3YA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: yGQiftTNS00aqxUncCE_fv7mcceHAqSa
X-Proofpoint-GUID: yGQiftTNS00aqxUncCE_fv7mcceHAqSa
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfX5TnPBH5qSpoc
 FAQ8wr6ukPmyJyI+kNhrfKzJUN5qfBBYrWuYdCoVk72371kE+m6qu1TdvNoHuH7mxrFYogbxHS8
 lrOyn+aUFQnVFua5eid1JXbfGptfptRRHVOALccikL6PDDy/XqIQLlNq3XPRJ8EjCGjnEe/SLW8
 zJ2Tk/wHPbMyJq243rBswAhHMUEzMyy+WrHSCLXewP0ZQeP6Hd6gtSy2nQEt1CUsESJREd5UaPe
 Xm10B2g5LSja9tzEbq28UyFlnSKaFf1c2du7O+fDVu3rtch6LjG7YxbXqLW+Gz7Vi1DPpU2FBKr
 H3gUGvCtQUx8ZEerNqYxOq1OKYX7iTAqUQD22MPHqnbH5uGSZaOpowVHLmO6RLCG9HZdZ2n9Wth
 Wh0/6wo655oXUuDKrNXYVm0HoU4+3P5CQd2jRNKyrFs+G1zTZkSs3HnZojtwlsgZJHI5TXhlunY
 dFiBo86PPHOpYdpmO9w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150040

The IPQ5210 SoC integrates an Ethernet PHY whose registers are not
reached over a real MDC/MDIO bus; they are mapped into a 2MB AHB
register window. Each 16-bit register occupies one 32-bit word, and
bits [20:18] of the window offset select the MMD (MMD1, MMD3, MMD7,
MMD31 and two debug ports) while bits [17:2] carry the register
address.

This series adds a small MDIO bus driver that translates Clause 45
MMD/register accesses into offsets within that window, so the PHY can
be described as a normal child of a standard MDIO bus. The PHY address
is not part of the window, so the bus serves a single Clause 45 PHY at
address 0.

The controller takes the AHB clock and AHB reset for register access,
plus the system clock and system reset, which must be enabled and
deasserted before the window can be accessed.

The patch series is organised as follows:

1/2  dt-bindings for the IPQ5210 AHB MDIO controller
2/2  AHB MDIO bus driver for IPQ5210

Changes in v2:
- Validate the register window size (2MB) at probe and drop the
  per-access bound check.
- Check that the PHY node is at address 0, as the binding requires,
  and drop phy_addr and size from the private data.
- Link to v1: https://patch.msgid.link/20261211-qcom_ipq5210_ahb_mdio-v1-0-74e61b918ae2@oss.qualcomm.com

---
Luo Jie (2):
      dt-bindings: net: add Qualcomm IPQ5210 AHB MDIO controller
      net: mdio: Add AHB MDIO driver for IPQ5210 SoC

 .../bindings/net/qcom,ipq5210-mdio-ahb.yaml        | 102 +++++++++
 MAINTAINERS                                        |   7 +
 drivers/net/mdio/Kconfig                           |  10 +
 drivers/net/mdio/Makefile                          |   1 +
 drivers/net/mdio/mdio-ipq5210-ahb.c                | 231 +++++++++++++++++++++
 5 files changed, 351 insertions(+)
---
base-commit: 078098e3d3c79b629bcc59bec0ee7f3f260b4d93
change-id: 20261211-qcom_ipq5210_ahb_mdio-3d797e57e342

Best regards,
--  
Luo Jie <jie.luo@oss.qualcomm.com>

