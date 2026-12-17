Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522770;
	b=xj+31DtNLiqbriVTaXQQ7Kv02HWXbDO5rQl55diuW4CPzxNEvhqc9enLlVWWmTsy/7AG
	 BNqWewOrevlv0XG1TCmxFa8ez5OtPqXAtkFHgEEi4xD3n0HcNU3cUbJ4sDGEIn+zdEMce
	 KpHtkuRwJ2ASBxfaOd/WxyxqIutgmBnopHlomGTBMRxG71HAs9wS3YNDw2xEVqZlmdRSX
	 5zpt4ehlmcvp/wzlTG7A0Yh8VSvKRBDwBTut27w201nokmryaqAC0nBYHctEGvI7b8WH3
	 /RebGDBTDestgXX3tL16MfEBt7iymDsBjFR4u/Ls9jwspD8835Vv5ykY7dOoLNmWusA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522770;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QG5fQeiiBYVEFBouvbCGUI6UtT+QU0vJeh5jfkeA0rA=;
	b=FFVOsQkeu43EXE84IUltkaQvw1vjU16mVvfozW40pbwOALSAr9l7vNQf+ui0MyvEd0MR
	 LER5Zy4+FBElnSbUrg0vr+duBHRqNo5Mh5hi2v2Vqy1bToC1bI711+9gOC/O24XHIjD/P
	 DLrsX0fnRxDuxRPT9CqVQ9m2x9cdxDyvoptc+Qr6p70fI2kK0/Ko0z6zCuvpL0BCVu7Np
	 gDILYX9my4HBZwJoJIIQeZ5jSQHVFEm6tQvkZhzsbcKEhPl8cVPGxvejn9V093kCWGVUl
	 YUdV6cYZhn3adaTse6D+ytdqE43E6p5Lj5Oyis+MVaEVk6VToCaQb3/YHeWTG8CUCWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="ogkm03T/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="GJ/+Iabn";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A646606A323
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 15:52:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A646606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ogkm03T/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GJ/+Iabn
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHFccnr3862700
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 15:52:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=QG5fQeiiBYVEFBouvbCGUI
	6UtT+QU0vJeh5jfkeA0rA=; b=ogkm03T/IkbuIIVAyNKFvs/KL0sth01stwjsTx
	E7nsaU9Awb8N/BWGx7teSb7sSyPeshwpePy+geWvBuFCSqBS1Nbm9G819SvcFeAg
	z0wgtNcCv3dPwqV5D+FXVX2vcAPEHE+dfSbfNssx6XYNY4hTbWZsnMNwNI5xB2+A
	xHndjWtY/1GtEQyP/Lh/Wof3PqiL/nsWh7K4Tx2g4mzKlt6XafIjI0OeOPT+7UNz
	Dmt6nNkuBntp8ZjXJK+8ahPIJVenMOKIhk52o6e+Yx/0x3znyfVknFskQmoojN/J
	dYE05X7A7VMylj+iUolRoAt7O1gNPaDAJBSdpiIlN40NaPCg==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmhq689wu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 15:52:48 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7d2dffa1186so92964137.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 07:52:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797522767; x=1798127567; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=QG5fQeiiBYVEFBouvbCGUI6UtT+QU0vJeh5jfkeA0rA=;
        b=GJ/+IabnZl5DY302gA0i4qMpEn77HqO8zC5tXqvoxCOT9SMu2LsJBWBy7lu0ZKY7tm
         7QpS8ypSLp0BnYbLEaG8Xp8QxqaaWnpnKJY5Ble1HrmEzmhMYaTu5rl3FUJIjUosrdKT
         Xh1Lh+Q+kmTOqiW6UJ0dvmJOklpEgGbns99a8YMG2hTcKkp3O2I7lD2EI8VjET4erzHm
         q6UDPJFYUs7cAEjooKDFsUNw4Hyk5kX9pRMseQfygHpd5gDgtXSWSFR0m8U8bt5/qaS/
         WD/CuNC+PvvaFX/Mo6HYqGJowEUaC+WffFP6Law07pj8G2S1JhrEVuSKaRBSvODMI3Wz
         VaHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797522767; x=1798127567;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QG5fQeiiBYVEFBouvbCGUI6UtT+QU0vJeh5jfkeA0rA=;
        b=Sofraqt1FT36XXWsFBGfQvvocHWajK0u3RdxmR/WDzrjVTN8jyLh3QaQZ7Aslrh0Lz
         PCqwZyAj6t+dn7zdEgwSkZ2AhR480/3bbHzxiZd1RAmHdN/H2prS7078OvuBq1vMwjDX
         7TYxkbTFan/U8/fq14JiFoc9s6Uvde6Oau9dv8tr0YQMWISrvFvzip2CA0CYj0pp9cNp
         hhRNdZ8TFUbbMb4Quovq31J2z4n3I2Vv1AIIEN6QTdvubt2kzdyhmH+aDeA5OaHXyNRY
         WBF52Szb7W978vjZxbpmiCO761aRegsqhNycq1bgrykREmdQN8Lkxu4IseY3U2d7UUfo
         u/zw==
X-Forwarded-Encrypted: i=1; AL+hErG9VsmC+v4LPUmZ5qEzt3BpKU/9DNtkq4juZhghziwa8BL4BUFZ0dZFIl9UhM/QkKDA/IqItKg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFyKexf/e6OB2/gy+tO/x99f9bHCb8ZvhcV/uJgFVYlo5qce5kh
	O8gvBOOsEgSe98U0fMaBHneYY9Qp+jKW/DhK9XIPQCzIvAAeb10uQW6L5L7pBbxdNhMB/ZP1JFf
	GA4xdSdLlQV4+ejrnYNLhkwZBVCQ5QTvy4Zb0jz7dfSl0HX4AHEhLqvAlBB8=
X-Gm-Gg: AZFdTZfV4L3/O3sJxzKU+G8Jca18iL1J4p1p7C9YugtxcZ6KkYVKFd6kp15OXjcy6ku
	RKeZ4pU071IgvzN+/ZVBPegLcA4Q46fLCsCWsAJwFR8dr+4EiQjtHEn/CzVqH4xWs19NeSy0kea
	ou7Kj/t5TvbKxl4k3QTcX2kFL4GY1rxt7EA0lZqGCIbJJZdiUWqSpd6outmcNp7AbGU/2ETPPvF
	vHrovb5yWHKaX0BBS0IDHe2zpg0VEZcxQ6jYL4wBcWiEzy32qT128IofFqHxCp52cWLsAzR6yaP
	eYuDYUI8UJ5keWK5WASl/ddkBw6FtMFYWTZ4N0p0pAImMPb0h8WUde9MstYV9LIokyGSZvNskyz
	f2Tj4qjKVt/eVK+aX6sGaghx7R5eJfvC3Btmtg51TcmofMIj0K+csMo609JNxYYZlAhUyJWI9dO
	eHbZ58CGXNt/f9XvbFYs7XfiMAOrEn6ti5Tr9zi2OQwrL0Lkf71W63xCBdb0Fio3qBRuSU8/x9z
	A==
X-Received: by 2002:a05:6102:5486:b0:7d6:e716:8e05 with SMTP id ada2fe7eead31-7dd6becee31mr992186137.5.1797522767316;
        Thu, 17 Dec 2026 07:52:47 -0800 (PST)
X-Received: by 2002:a05:6102:5486:b0:7d6:e716:8e05 with SMTP id ada2fe7eead31-7dd6becee31mr992169137.5.1797522766730;
        Thu, 17 Dec 2026 07:52:46 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41d11dsm16432468f8f.44.2026.12.17.07.52.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:52:45 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH v2 0/5] clk: qcom: add the Main and South-East Global Clock
 controllers for Seca
Date: Thu, 17 Dec 2026 16:52:40 +0100
Message-Id: <20261217-seca-gcc-segcc-v2-0-09f0e80870ed@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAEgFJGsC/3WMQQ7CIBREr9L8tTSAgaAr79F0QeDTktiifCWah
 rtLu3czmTfJvA0Ic0SCa7dBxhIpprWBPHXgZrtOyKJvDJJLLaRQjNBZNjnXyp4eA3KjxdnoAO3
 0yBji5xAOY+M50ivl7+EvYl//qopgnHGujJJeW7zwWyLqn297d2lZ+hYw1lp/nK/cDrMAAAA=
X-Change-ID: 20261215-seca-gcc-segcc-defe0861386f
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        netdev@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1914;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=pRd3gYF8PJmqBIXsu5yZ5+ZVjm8K8ztFDGj2lnmWaII=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrJAVLDuAdoU81FSE3mawSJA3Lyx0pm/0mJq1hk
 3qYZ4fE1caJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayQFSwAKCRAFnS7L/zaE
 w9cDD/9QVZzSkpu4NMZaQk+fgjsGzPqCGRbvDTNiJdIUgmb2KVUW4pZezawGYxb5TXW14qE/7g0
 HC/Ynky1QR7AjjC+CzAV/Y0gwOYyC53vIg9rM0bttVeXN+mQs1/CpZhzSYp8IcnzNtmCbNq9fxF
 11Wkol80i2LKk8TNxNAapv5RxjxoK8gaCIuzLvb10cRJQIjXD9gPWrtmtSuSkAuqssbKNHamA9c
 BLSezxpHKzcGee6CskHdz5/tt4Dck9lJyl9154eow7BkqlqKLYwS5UftLJ9Jxzs0UclIcu4f8Es
 c2jKNf63B+IIxHHD6/7Yz2MxipSRlfOniyaNbZ4/uXk3u4Wjijbz8aeGPEslhq+p7EjI5bOnG+y
 d/BA5MqlvqxXQXAvvNCqOD9u85rkvob0a+nHo5rxtwC8Hkb/VJuXTwdpHEXf8Dl4Yz904HgunXm
 OxTdqewjNIE0f6GrnyB6Bj0XOT/K0HeJ0jX1vj4i6MzfR4Qy8BNSCaIaSsgf+fcy08RhfUnT88T
 xK8Fu6TorJ0CktaHdJZIdrG+JksEIN2lZ9wDDDAa6Wxu0EYvARmdrdhD8g2lGXwCnx7lxgAunLu
 LnI09xD2ZWt53zmRzEeQF4pxMkDyMgQGx3Mq8QTnUeH8GYIWnoEy7RKbB/ok9f837POfXlA3a5W
 B6DeBkpMcGaQ/Sw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2MyBTYWx0ZWRfX5s18TKKsLg1w
 iOI8zJjLSJdHLzW7x9Fma2ln3ZfHYg1YHt0V2u6OWJ1QcpNtg3wGn9NxqstiSAMHhDiQT6nDxR0
 /coIg0cswbwV28W4bLafucJ4AiBKBBAgiQfWgGLM1xKeMyeZwDoip565iaiN0QMfcgYgrr2X3n2
 SMVIjAENFK+7bVBnYu0dINnI37tQhr8ezw6p82j5G3i38jpjh4BKVRoqPK37EyZvKdCT6k4VKTd
 2QTajgoVwR71bCTn19VRYwuFLuq/Pg0zOsWo2xFuz7cBqyxwheHOO2QIb4xCmfj8ctL+o4OLC7P
 cWX/carBlA3RQun3gIn0UU+0/xWqz1nfPpkOmqHBx1D0+y4HTqCzpvLtHyOBvnx926CA7wsjDc+
 a/Jlvii3+VlTMfhu6Z/AXgjWGZ5+caionJOALcukusfgIyi91GImzrDDBcNCaPQ8EWiI1BOfe5u
 H8DqGHRgkJ0fWOcXcWA==
X-Authority-Analysis: v=2.4 cv=fK+sTpae c=1 sm=1 tr=0 ts=6b240550 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=rCkIDCbRJlG8v-UPw7UA:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2MyBTYWx0ZWRfX7/KS2NLJa42w
 KW9VbIJGJvEFZiCr92LRZFCG82/+cpiHipksRSyOaMY/ut3gTPKCzFhFswYdJAVAgczsS1tRhCt
 EIC+gvpMKY0j0vd2cztzACD19wM/3l8=
X-Proofpoint-ORIG-GUID: tli_byOEXAA6P0mtwPczmDJ1dzcuehJC
X-Proofpoint-GUID: tli_byOEXAA6P0mtwPczmDJ1dzcuehJC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 suspectscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 spamscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170063

Qualcomm Seca is an automotive SoC with 12 Oryon CPU cores that's a
slightly less powerful cousin of the Nord SoC.

Add DT bindings and drivers for two more modules of the GCC on Qualcomm
Seca. These were not needed for basic boot-to-shell functionality but
will be used by later features.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
Changes in v2:
- Drop the standalone GCC binding and driver and reuse most of the
  existing code form Nord
- Add a patch allowing the CX power domain for Nord GCC and requiring it
  for Seca
- Note: I'm leaving the RCGs setting CLK_SET_RATE_PARENT as is as this
  is what all other Qualcomm GCC drivers do, it's out of scope for this
- Link to v1: https://patch.msgid.link/20261215-seca-gcc-segcc-v1-0-005852d6ae90@oss.qualcomm.com

---
Bartosz Golaszewski (5):
      dt-bindings: clock: qcom,nord-gcc: describe the CX power domain
      dt-bindings: clock: qcom,nord-gcc: document the Seca GCC
      clk: qcom: gcc-nord: add support for the Seca GCC
      dt-bindings: clock: qcom: document the Seca South-East Global Clock Controller
      clk: qcom: add the South-East Global Clock Controller driver for Seca

 .../devicetree/bindings/clock/qcom,nord-gcc.yaml   |   21 +-
 .../devicetree/bindings/clock/qcom,seca-segcc.yaml |   57 ++
 drivers/clk/qcom/Kconfig                           |    2 +-
 drivers/clk/qcom/Makefile                          |    2 +-
 drivers/clk/qcom/gcc-nord.c                        |   87 +-
 drivers/clk/qcom/segcc-seca.c                      | 1007 ++++++++++++++++++++
 include/dt-bindings/clock/qcom,seca-segcc.h        |   68 ++
 7 files changed, 1237 insertions(+), 7 deletions(-)
---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
change-id: 20261215-seca-gcc-segcc-defe0861386f

Best regards,
--  
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

