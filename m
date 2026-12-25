Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798170931;
	b=bACBlELSG82OD7bM6aNU1B40tHXfec8EzEUSpSgiFR0ALyBsP4VMPANuO+8WUwKPn22+
	 JhiPTGf0OsaQ3Jr4JAgSiw8iEf5D3Bms67ZfGnFuq1wRL5sMWOBhZxOByJfhD599PeEuT
	 O8SSKxp0d1fdx96XNMQSuBEkMZMqmxw2dzjVD0BzcyzUPgYXRtqUbtxoeBGgHsFA0iPlh
	 D+RYLhM86/5drHFx90ZErYjWZTU6XV/AOandw8oJjrFyNfs6IzSu0NIInXzcxq2rcfVfH
	 JN9V18hj1u67DC3Jrk7UOB4ktY5edywwYl/HOtcWtyT/g9jwq0ZiTbjsF5ohg8nhSTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798170931;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pogAfNBHG4lSu+kMi1MFBg8h6B3PcpmOuv46EbRSbWc=;
	b=jmI1vixPLMz1CNTfG6xBoj/sexGdEdL0BRV1J0qDKUdzB2duska6Ca3mXKgepLQtbJsq
	 uwRMGXLP2TJ2jeQzWCH0vVTsvDjzua9gG3DYb4tEeIkC0AAurzMm7IXohNkiSrC7ab3/Q
	 T38Py+zJerDmtLioFwgit+ozesNDDMi60+rVHGRMAnv67scwJSUhUNwBmf7qExuUEwgpo
	 kzvNOhPmmQ9zA7HqgBZPJEEcVfGYkFUOWxb59t1U0Zmqk5LLzfF2A2Dwl/WyPvF2iyyPS
	 c2bsf481hVzpmlS6pXhay0SufELzqijVzUtM//alR/dzJ08nRtpCs792SSA1RWAOUGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VhOGB2Vo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="UXnoNr/0";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6079E606A31A
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 03:55:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6079E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VhOGB2Vo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UXnoNr/0
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP0Rj2D2984103
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 03:55:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=pogAfNBHG4lSu+kMi1MFBg8h6B3PcpmOuv4
	6EbRSbWc=; b=VhOGB2Vo2RU8+CcxezZCd8xwBli0qmYXsNQOlPGg1XgHU66Bc8n
	i6EkdWRJ/PgXkyYUQoDBfI5W1wDrg4ozBjsoF6dXQnrEcSlxx3BJpJf6B3bdM+il
	i65pYYH958alzcM3xSlS9UQT21PpsszHwMdW3HCH5WNxhHm+3zlzQFHXSlKXqggm
	DN+tj58rFBF0LdTFW9yb9B6B3Ih6w5bVhigXTDtUPN6Ych9euSzyTtL7Ga52SFIo
	F+2twmctbqsbnaWsIA75hqj8OlTY/pu6dq6V4VJXoQrmV8+R4h3OkJ0AQPvpT/cx
	6zGOEcIutxNhiFGCn8vRDGI7Phh08X5Fz9w==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrmamvqwb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 03:55:30 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38aad61c18cso11215923eec.0
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 19:55:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798170929; x=1798775729; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pogAfNBHG4lSu+kMi1MFBg8h6B3PcpmOuv46EbRSbWc=;
        b=UXnoNr/0qfqvqcn3mJbW96cM9eZ7y3twi1XlABKj5nWHUDnVuvybVVUDVLegds2iAS
         4TEGMHNtxBV0x50idAmVvNuAk/7iCc2QJhcmdAYFveSU2lBy/Tg/ScBqfEByorpuB/vo
         LuvSrpe3ZvbQHeIzelKn35rd4+o/VqaNj4R3bPk3tjXHu/G9XuMMy/PQMVecZbsjKiSd
         3hKawws2d2rbyMcZzIM5IEXf8Q2ngOqSVa56w08bxrB0C7y2NcEslV/93QqUN1FV3czW
         zCXUOfHsLWDgebqfcnR/6bNmpoZBrjWSOI6E+0jRd8EdjuOd++ek+vPVJ5I2/h7xeKFt
         4tTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798170929; x=1798775729;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pogAfNBHG4lSu+kMi1MFBg8h6B3PcpmOuv46EbRSbWc=;
        b=Ze5ZT52TW6gTk1SSvEumqP5DUkVDIrTmtgpjK44sQwxkcEQtxSOp1ruHWqB2+d5fiT
         htn+VkseTHA4oi6Da5Ejw3S0RdgSGfT9085dTUIYAnD0mu0hU7rHxTL49WnUZc8zJ4OL
         2mk2sX52VOGbV9oJVG+7SnNeeRNU9L7atMRgiKMuYPm2dVHSaHGoogUuSCOak8G4XQc0
         PQ1aXwZD5P/kgs3mD5JFUbBqTOy4GNGa1LdVuHc9ktT2NN5BQNNn9HVRFA54/+QN5vN/
         oLhlcST4tuPdlGxnDLas2eu6qf/j1KyziYIxA1ro60NFEzDCnG2iPLto7ZzpOA5tCXgb
         CnyQ==
X-Forwarded-Encrypted: i=1; AL+hErEsdAKWBHO1R+2dWVWn2m1kWgdKbx3s9JsJVErf22zOEtsRLdSu1VQjAv0Ducv7arZ2kn8dZIo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGsl9d8vLgros8du7PsAFxh8F33liawPTmLPcuPGRs0VfjcGiT
	5mJGcPxNQuYXmYG+tslqbM/nRZSWViww/JRh4gmBbXR1kuYNEiuarRNp3mMCC9QHj55SfTQGSy6
	CDzBoV3ewWanNEVyUliSrJOoslOHFrBGz42VOUgllK7z7S6dNhxnAVOBNXD4=
X-Gm-Gg: AZFdTZdh//ZqsEG61ic/vCKvSirrT1j46kQkAOupStxn83nc5QZH4O1ZodRAYZd+hZN
	jXNh/SqOE1OSQVp3NdFK7F0q2uvFyqqod9F0y1KstszW/w9C8HBTQyiLATVpoYahkZkwnlEgkhZ
	r7fqPbal7FU5rZKA/Rl1OVILAmHpDIF52EMgQxRBaO08WnW83mAdC6KDKC5Xk4daFqRiok5fc1i
	GX+mZB9lGNdzHo3i2jaVje6jlOPzVRTazWhE7ONXhinlburdQkh7d9dzCkvDGKzAdG5aVQWKRJC
	tlagegRVWQa/awEAb+8FpmzeoYk27gAkgRu02mEZaSrAFHcgkarbZbYE6d6XZvdDXAA4c19DmgP
	9iSl61nCpS3kJBz7sX/vjVq2cLw1rRmjKMBHnaiHUbM/cEnI/MFN0B66eewmimxH/3SL61F8lCz
	xEPceAJkezVY2p9ud8ldYRPWqlYCkUQ7VZw6ZIFHySnsA=
X-Received: by 2002:a05:7300:fb85:b0:38a:c08d:78ea with SMTP id 5a478bee46e88-38b27b00436mr15821350eec.32.1798170929089;
        Thu, 24 Dec 2026 19:55:29 -0800 (PST)
X-Received: by 2002:a05:7300:fb85:b0:38a:c08d:78ea with SMTP id 5a478bee46e88-38b27b00436mr15821320eec.32.1798170928543;
        Thu, 24 Dec 2026 19:55:28 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm54277095c88.14.2026.12.24.19.55.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 19:55:28 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>, Jakub Kicinski <kuba@kernel.org>
Cc: "David S . Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        netdev@vger.kernel.org, Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [RFC net-next 0/4] net: phy: let C45 PHYs found via C22 use C45 registers
Date: Fri, 25 Dec 2026 11:55:06 +0800
Message-ID: <20261225035510.1254120-1-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAxNSBTYWx0ZWRfX0ZuXTfMFM99r
 qJOABW7U/tEL0BHrP4KmLXAeOz4uUigb51JS+oiclPngAIpkyDtZ1ufLTjRE8OLHOXeljbWwGmT
 b0l1BQdtjKBd+Gb0fZE3a8JkESX+DZM=
X-Authority-Analysis: v=2.4 cv=ULBIjyfy c=1 sm=1 tr=0 ts=6b2de932 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=LaRNyzEwz3bGLXQaLAQA:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: YjnZCQ32LgK7da7muu4_l5DZ8mwdNKm-
X-Proofpoint-ORIG-GUID: YjnZCQ32LgK7da7muu4_l5DZ8mwdNKm-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAxNSBTYWx0ZWRfXztel5ltkFoLP
 2Kyi2FRFnq0lID77RYp0k2ljdtYX2UDxLQ0X3vWGm6jfk0VC+xGWvhRPKGvhGseasuT8Oe0hhfF
 oFwusgGW+1mOJHMo8TpYSFdpZCVF3UI5asnPoJEGuTNoKphFAREMIdHwkN8IN/6pXF/WZyg1WGi
 NRVJAvNvn8IXYomgiTKaPanbo6HDQQYJhtEEpr4xDxVAVbdYWgrEkgiw3952yymJ6ZpKwqAnATP
 hV8Bw+NbcoP8Rzb7yYeAQjp87IZ3ZIE5LwGl6IXfLuklrZN/wKMH6WwXFUf/w1uZRVcSgx9lLC/
 dFRpGG7iFggSOudoB9BzsVfJV0I4SNdi27YKkvy1xj1FjvsbQePU6HAHbJQMQgj0IaIVM8AvZWw
 WmZQoT6Ko9zXpBfOJzA15F/GwIS3OQ4IlGu3RdjQvtxAAonyvS/4bXCDwgiJ/jBoBgohSjMGO5w
 lqJPegYB3imtT5nJpWg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250015

phydev->is_c45 means two things: MMD accesses use Clause 45 bus
transactions, and the PHY has Clause 45 registers that the core should
use. A Clause 45 PHY found via Clause 22, e.g. described in DT by PHY ID
only, gets is_c45 = false. The core then treats it as a Clause 22 PHY,
and drivers work around that in get_features(). Andrew described this
as a hole in the current design [1].

This RFC separates the two meanings:

 1. adds has_c45_regs for the register space and uses it where the core
    chooses between the Clause 22 and Clause 45 helpers (abilities,
    autonegotiation). has_c45_regs = is_c45, no functional change.

 2. adds PHY_HAS_C45_REGS. When a driver sets it and the PHY was found
    via Clause 22, phy_probe() reads the devices in package from the
    PMA/PMD through phy_read_mmd(), i.e. over Clause 22 indirect access,
    and sets has_c45_regs.

 3. phylink: the SerDes-switching assumption in phylink_validate_phy()
    checks has_c45_regs.

 4. aquantia: AQR113C sets the flag and drops the mmds_present
    workaround.

is_c45 still selects the bus transactions and still decides driver
matching, module loading and the c45_phy_ids sysfs group, since those
rely on IDs read at discovery, before any driver is known.

Open questions:

 - phylink's MII ioctl emulation (phylink_phy_read/write()) uses
   is_c45 for both meanings at once: it remaps C22 registers to MMDs and
   issues raw Clause 45 transactions. Should it go through
   phy_read_mmd() when has_c45_regs && !is_c45, or stay Clause 22?

 - phy_read_status() falls back to genphy_read_status() even for
   is_c45 PHYs. I left that alone.

 - Only the devices in package are read for a PHY found via Clause 22;
   c45_ids.device_ids stays empty. Is that enough, or should the full
   ID read be made to work over Clause 22 as well?

 - mxl-gpy calls phy_get_c45_ids() in probe for the same reason and
   could use the flag instead. Drivers that call
   genphy_c45_pma_read_abilities() from get_features() need a
   case-by-case look, as several are real C22/C45 hybrids.

Patch 4 is on top of "net: phy: aquantia: read AQR113C abilities from
the PMA" [2], which is under review on netdev.

[1] https://lore.kernel.org/netdev/4738a6ae-22c6-4535-b772-ad2829418726@lunn.ch/
[2] https://lore.kernel.org/netdev/20261225023230.1236116-1-shengchao.guo@oss.qualcomm.com/

Shawn Guo (4):
  net: phy: separate C45 register space from C45 bus access
  net: phy: let drivers declare Clause 45 registers
  net: phylink: check has_c45_regs for SerDes mode switching
  net: phy: aquantia: declare Clause 45 registers for AQR113C

 drivers/net/phy/aquantia/aquantia_main.c |  6 +--
 drivers/net/phy/phy.c                    |  8 ++--
 drivers/net/phy/phy_device.c             | 50 +++++++++++++++++++++++-
 drivers/net/phy/phylink.c                |  2 +-
 include/linux/phy.h                      |  4 ++
 5 files changed, 60 insertions(+), 10 deletions(-)

-- 
2.43.0

