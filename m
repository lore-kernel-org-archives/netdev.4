Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798543282;
	b=ja9bC2dkWXo9k46nVnQi+Y3S/sMWVGAWzg4jOIpapZsXeM/Myuz9LWUauJYxeU5iUjRg
	 PYXy/qjLdkbtaBqsdXsMR1pVZDJiDm2khbXDV7I5b2Le0Z7s/zRhYTVm8LrVwqOs09Cr/
	 +Hk9eLLjPS2MJZ4Er9J3uprEQCrPLOgBDzqDEV7eAowmYOsUReDSZybCyj3jCBaGn0mQa
	 Zcx84TLS7j90RBR6EgPswHFet4MBAm6+bTsCszsAbDTMsN06Djy/vWru2f1q1DCobIe+X
	 T4pSQd+dAI+ZY13aXNEWdnHuobrOvQD3rc3uhaJnN4J0x16HczWvaNHC3lICwGZdg/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798543282;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=IkhNls96dK0wCRIBLLwZ3wgfHI36BobO6bAlxGd0F+E=;
	b=Q/ALWUDKmHyulLmG/BEKXPTNtlzJsMzp0eQU1Z6tmUPQdoS8+s7T7J45avcgJz0qMVzs
	 a9TH79P4x83WWucNfylYz3kpKbjet58f4LzTnZ4THxa7I+GQVYa4jz0XNObZeqs/pYpos
	 gZoAthcfm3DCx8YoeAxCL4nOFsp7mAk9IwA6dYXBpYcXb5AUGng0SFyJYuEt3s0Td/rG0
	 Y9FCuf2i2bTtvd5NhWB9Uz+vZAeotwskKOaL7SD1wPavkVovq6YJArwGx4wPdojMrfwMg
	 NYDeTz1PditntFO1RW/xaoTw2V9+V3xmOwGHlz6pRx+hURvhnMqKDbczmpmNmD+ltpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jn6P7KBl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D9tSKWSN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 552A6606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 11:21:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 552A6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jn6P7KBl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D9tSKWSN
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT7kZ8G3492459
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 11:21:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=IkhNls96dK0wCRIBLLwZ3w
	gfHI36BobO6bAlxGd0F+E=; b=Jn6P7KBliS49pcfRCLDNgfkuscap4tJDUwrfzW
	yIa+xg/H0ZXvenmXes1YiEx/aFw0N9cCGxkBmIPSpQTM/KkOg7MFxY6kZFhVnnLw
	cnRWeFWY8xwaDxnlGA0EL0OWqmqqtLlRqFRvPV36uST5EpWHewD9RNYRbX17SjIq
	6yeO/BeCSw2drwhZQZskLQRoln0mqeJMjY0eSSDC/I/CPglbkXqjzv/GKnf7o+74
	ISxwdk4dXWdQO3ObOqrvGGOzRhyif58ilNnby1VQGy+DreSBzai7FcD1felQsX8q
	rkKQrL4zHoKfkI4kMmMvigyeOl5TXc4KJVKeBS1gbtP1Vbog==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4justrb41h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 11:21:21 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f400b34631so88845375ad.2
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 03:21:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798543280; x=1799148080; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=IkhNls96dK0wCRIBLLwZ3wgfHI36BobO6bAlxGd0F+E=;
        b=D9tSKWSN12CS6KXVKlXYcoCUHOX0HFPVFeJ7Dk7z5UkMF7lQVFChmYHYJA8pBUBcKl
         t7GDmbY5jy65NZTtr+hA1mStWUFpTIFPPP/FzqQIcnWmY5WX0gekPokS3dv8W3ECq79j
         8SkGEyyKftjubw5S08hRyOnVxuj9XXIPXDajINyi/iLER0UJZ3/hcYEEkzhlgjBUiRcP
         q00ZL0DhXIPCenUEhaqpCtLdiKaRbccqb0fmBXvu5qiCXrAfslhQZeS6PDT1lunSza2U
         InpryxnuYzIyf+A1UdZbeMKkiAFu0EQ3c27ucACKXALAa0gaat+U3CfWkIjVYNKTaMTi
         ExjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798543280; x=1799148080;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IkhNls96dK0wCRIBLLwZ3wgfHI36BobO6bAlxGd0F+E=;
        b=DWKlviTnNXkBFPXlSf7z8rzz/ws45YVKIJ9+kIbD7/cjXAYtycswg9mv6zHsJ3KLmd
         /avxpZtez0aO2cPTC2L0cgIWWz6ba3sJDKTU5ff2iERdH4e79aTf8fPOk4MCAtD84fcV
         1yAbFvHZEmklidNuGO90FmMLp45MMSBs9jklI+/q/FretJ7bt2RSYz7wlISJRutKrJ8A
         zCj/eEuJahrfsL909xHmjKzXOTDHV8ZGkFBES//B9DIsXkHgaD3KIdtevTAze53KiPjo
         cXvuU+y/YL5e7MGsKGU8via9tChfP2PlfLAVpUu145o1Pz8KLPVz7YgREIScA4Y5RUUq
         E0yw==
X-Forwarded-Encrypted: i=1; AL+hErF32MUZZPs/QZD17zFvCtJ9dq7sYAZUU2EmMFV4SETZYz1nAxFLIxCkDeUyRuKZGpBV+TipULA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHuwx+Msjgcu+U9mMyKoSmfFMMvMiiR8hEeuUCjt3PYk2hoxlCJ
	cYAoDS6QM9eYY5BfYLrhNz/M9SqH3+2YGt8V2JZuamR236apeiXetPgbvpXSVbk7uEyfoEaxniN
	Xupd0eWjkunVBYV2A43la9Nb6dmgcbK7sfHgQPb0cS2OIOsE5XdvAPZvWqZE=
X-Gm-Gg: AZFdTZf+XADUWG/E3OEmEC0R5o2vthNYf27eS9XEd728Ge1UID7fT9e8mNzlaHipFbV
	ve4gwdv32rG7706bhXdvpAGShIEP3FfQ2U0aWq/+X1bG5cF4Q7FlTdTTbw508Wro5hj7Uv5hWR2
	ZdE6Z0oSsDsO94jin1cy3cMyKhoMdKqsQqxffSMytFPEImnClYgMQLBSFVSxJZ6B+I5fgKg3xas
	zuJ7eo2F3bz/zV9EFvv+pZzy5Iqf9pFyhReZ6Skv/uMDtf+muYbr/94UubiI5qHHR0yCm1f9Op7
	R4UbO5ZTQzHiGm/VmmbCDaS3PdefQy4RTVwh/HTbYDmon3bjqRzfOnJMh70+4+ySMFq4S6GW34n
	Cv1ecn51dfuc58tCODSrFM03l7iI5wlgPCmtYLzskjCbnFJ89GzQnc9WljFk+iLve20+UTzbAe2
	36RUnTo++9+5PuLkuO
X-Received: by 2002:a17:903:46cf:b0:2ed:8bce:aa38 with SMTP id d9443c01a7336-2f77210dd4emr195863365ad.3.1798543280216;
        Tue, 29 Dec 2026 03:21:20 -0800 (PST)
X-Received: by 2002:a17:903:46cf:b0:2ed:8bce:aa38 with SMTP id d9443c01a7336-2f77210dd4emr195863085ad.3.1798543279747;
        Tue, 29 Dec 2026 03:21:19 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7a4f45381sm113590845ad.14.2026.12.29.03.21.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:21:19 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Subject: [PATCH net 0/2] net: stmmac: fix tc offload RX stall and gated
 register access
Date: Tue, 29 Dec 2026 19:21:10 +0800
Message-Id: <20261229-stmmac_tc_fixup-v1-0-d3f8e69453ed@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAKaXM2sC/yWM0QqCQBBFf0Xusws6ZFm/IiHrNOYEbrKzRiD+e
 1s9nns5Z4NJVDFcig1RXmr6DBnqsgBPPtzF6S0zqKJjTXR2lubZc5+4H/W9Lq4h37TVYTgxj8j
 WEiUfv2KHIAnX/2jr8BBO3xb2/QNrmZeZeAAAAA==
X-Change-ID: 20261229-stmmac_tc_fixup-52a5804b7ccf
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Jose Abreu <Jose.Abreu@synopsys.com>,
        Richard Cochran <richardcochran@gmail.com>
Cc: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>, netdev@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>,
        Abhishek Chauhan <abhishek.chauhan@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798543275; l=2059;
 i=hongmei.xu@oss.qualcomm.com; s=20261217; h=from:subject:message-id;
 bh=HmtOIKyADeMbsV2bRodwjMmZ/pWe/vtheFhzjz4Ip+4=;
 b=0Pb6kELZnfjC/ioXggpckKA1Ky587Kfbfrsc9aJXVHtQLnZpv+MY48fEP3O1/voSAeO13L5Ok
 hi9thJUfnsSAoGDjCA/jMtGgQoWdvLVuqgvQmsF9+CY6v44ITe0jmqO
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=rqnNBxkrL56yI2aoxg/FO85i7+bfMvJ7L9H6/wWidic=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA0NSBTYWx0ZWRfXzUCFeTGc6mrC
 8GXbrZ5cxjUe4+kGOXIQfRAlV38LD2V4ybbZyrcfGD8xR1i2fISZ201VxclCAzwc0Qy9CNduLkO
 aGjH3j1QGmoW91d3EL/PsaxFANpqJgM=
X-Authority-Analysis: v=2.4 cv=OojaWC/t c=1 sm=1 tr=0 ts=6b3397b1 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=ffGvJXY-v4IQiLLo8H4A:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: jAGxD_KemRYmIw_HZNp6aGFfi8LQ4mTB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA0NSBTYWx0ZWRfX26yeYp4H3Dwj
 grDDPz+J70S53Y8CjYBeEzYlZB4YGECMFoY52TbAPa+JlhoCicaqQNq2E2TYDMW/PkUwdsxCNzS
 8EwUb3XF1nTlWKKxdiJVW36xnb/9sniScdoZvNRYteOZOQkAu4x9LkKpHHfD0kEL+r0Zsxb4MCK
 9ANGagZSoJYpWDUXbxmhtDwwN4ET+P2TtGWhNBLpUNA/arbqwRIZodk9S1iGTnNNP0BSUD4Qa5d
 fi9CWAf6YaGgElZFSbhRjZjcTkb/FvlbVOs33VP8NwXnzWnK3XFl/0hMHBOO490jixY7g8SVzbx
 +rsP9tGRmwJdeZFIweF5wl9i3Vz4NbS3KRibKoWaPgQTAPEWkZLH6QSgMUD0PICloijaaBGtvQL
 e97weCTzoQxrzERR1u3WeUxaLybeKrQ3fsnENMsolvV5jeYSOEs6DD71rw+NNd0Laj9FyQvh6T2
 epLQNDjyoXyR4y+tEMg==
X-Proofpoint-GUID: jAGxD_KemRYmIw_HZNp6aGFfi8LQ4mTB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 malwarescore=0 priorityscore=1501 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290045

This series fixes two independent bugs in the stmmac tc offload paths.

Patch 1 fixes an RX stall after tc block (flower/u32) programming.
stmmac_setup_tc_block_cb() disables and re-enables NAPI around the
filter update. If an RX poll uses its full budget while napi_disable()
is pending, the core completes the NAPI instance and the driver never
unmasks the channel's DMA RX interrupt. After napi_enable() nothing
schedules the poll again, so RX stays dead until the interface is
reset. Adding and deleting a flower filter in a loop under line-rate
UDP traffic reproduces it.

Patch 2 stops ndo_setup_tc() from accessing MTL/EST registers while
the device is closed or suspended and its clocks are gated. On some
SoCs such an access causes a fatal bus error. It happens on CBS qdisc
teardown after dev_close(), and when it races with stmmac_suspend(),
which gates the clocks outside RTNL. A new stmmac_hw_accessible()
helper, called under priv->lock, guards the register writes:

  - CBS: if the hardware is not accessible, only the cached queue
    config is updated. stmmac_hw_setup() applies it on the next
    open/resume.
  - TAPRIO: REPLACE returns -ENETDOWN. DESTROY still clears the
    software EST state, so the TX path does not keep enforcing a
    stale max_sdu[] after reopen. It skips the EST/FPE register
    writes, because the controller reset on open/resume clears them.

Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
Hongmei Xu (2):
      net: stmmac: re-enable DMA IRQs after tc block setup
      net: stmmac: don't touch gated MTL regs from ndo_setup_tc

 drivers/net/ethernet/stmicro/stmmac/stmmac.h      |  1 +
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 30 +++++++++-
 drivers/net/ethernet/stmicro/stmmac/stmmac_tc.c   | 67 +++++++++++++++++------
 3 files changed, 78 insertions(+), 20 deletions(-)
---
base-commit: a786e9f71866ac875e994e166e555e1da57042c4
change-id: 20261229-stmmac_tc_fixup-52a5804b7ccf

Best regards,
--  
Hongmei Xu <hongmei.xu@oss.qualcomm.com>

