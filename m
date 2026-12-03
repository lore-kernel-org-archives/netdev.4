Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796314269;
	b=BMU2RLTqrAJI0JBKjAuPFS+OmEo7/dwUjodcRXT+etSZAhSMrmBCyBseAWJ4W7ZhHoBU
	 dDxXTrpSO8Dzv1lTR5VngR7Y5B/8Tf599hwiFo7It3qoaAXx9JDMKlzW8TjSZH9/JD7V8
	 Q8YU1f8ikQph0q2vUMeVQ4V6ayBFKv0wEyIamHroZx7fosfxPtkUFjbNBalKeSaQ60ng+
	 xHD1+i+bBLFXW7Ffz4QGd/tXBKDQ8r5DT3KcU9opWZnpORXu8B/0q4jm/AJ1V1sKiWNsJ
	 5fy5On8BtiINP+jBPUE6TxRZvdk3EJUGMsfhZS4I66Bev6yva+lYq1cH1MdDWgF5ygQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314269;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4VBGEnrwjZU+Nq62m5JnuuutLPfK5pJRLcvsjsPqkkY=;
	b=Dx24I2G9jlCGZx2ScfZU4hWzCROobBbySoF7nbzhZhmSXTDo/8QTlQO8EzTKZ92CKL/C
	 +KtrN0Hu7ElmYCNXzXmclgdpN/csVjcuXY85NC2xt8pvFVvacqoh48sZjheLZPqdm3+gL
	 /t2lNyH72jaxd49CCTEDtY9AYRAfwIi1xxiVJneclSyXLKnD0B7yoroFZl9SVFsXoX/Ff
	 NI4nrbvY6q7vb6P+xnO5G+5Fkzf4s13R7PDVRbrvHlYRzx0AktRfaGLiIJ3WXoLYSt4vT
	 RLftXYvVryWmmqgGH9MOlGVLI/r3iANnwyATTHpoPw6uS9wFQUDvbb90/VVDgJCBRRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KWC4Dygp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=II14T2GX;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56C10606A32F
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 16:11:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56C10606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KWC4Dygp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=II14T2GX
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FmJnn3444737
	for <netdev@vger.kernel.org>; Thu, 3 Dec 2026 16:11:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=4VBGEnrwjZU+Nq62m5Jnuu
	utLPfK5pJRLcvsjsPqkkY=; b=KWC4Dygp/zGXVoryeGbUbRGbmDfSyjOnh+YfPa
	KxiCWeXbsuF/f8BqO9HE0oaYpDsECkET6x3vKPzQUv7/UN2Scyybp97WXS7FHySX
	tCkrk4ShLCPM7+Ud7yEAI04G7/FtC5BxzAeCTuVdZlNmvIxnTlk9Kk2hyRumxMAE
	zsxLlEUIs3HSPUDDeSHEXr3ogN1jJ0FO/14SBV+OOL55u6ITRi+NcHu+UgX3D9xf
	/M4JJ5cYXoSp3NKpdBhpYEX2kAFBCvLHio6PSVFqqA9hHhLk/dWsmKngY0nIlyYc
	D7yowAL7b4dMPgV8CrHho0w5HeWYy8n2Cl0aiQTe4w+8iOow==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb28gaqkf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 16:11:08 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cde75c957a7so806942a12.0
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 08:11:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796314268; x=1796919068; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4VBGEnrwjZU+Nq62m5JnuuutLPfK5pJRLcvsjsPqkkY=;
        b=II14T2GXwkYJDggz9nwDsDvdmWWqXdTDOZKpbA9pXzaq5FCQsZKuytTa2nwjbhgBmq
         YQOxD6fyVQs1Qq5dKEoF32ffPP27HaLVaGUub3oHViPOvF32BKHzZyEanv1AQdpvw4Bv
         BLHBUEcd8JpmxmsU3B1uNgR9a4a/yDnUbxDvVbR31VdTmkxxNH4Lb30GaWOxvXOROsY6
         JepXJPkSBDKb6DDVFLbDGW0LRTI9V+yzdnDQ/Fvxe/i88nI5Xr8DB6GsLx8EzBt7U/o8
         WwAF8RWg9BYOxar05NHAA/nSHOmwwec/VooFN+zQ5UpdgaXi7APkWiB2jIQFskrP7+0F
         uEJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796314268; x=1796919068;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4VBGEnrwjZU+Nq62m5JnuuutLPfK5pJRLcvsjsPqkkY=;
        b=WJ1FnJwHA7rg0B6XFonPbxdRG8FN31WEZF5HNm7NhJt04DCfTDAtq55aJJ7L7VZNIl
         Uo+tWYo6ADQmb3aEIpIXtWNc6lMq/xX2rjIpY314Q4EZzLhk5YX/ee7YXe9kcFKOlONp
         qICntbeQ4O3KQe8kp7KxkL/AtjYxFzjmoz5yB6LZL6IOBnfhLtu1CJObmhK4cpQnKwBn
         saFlljQckOjWDZQ9QGlRX3ZgDbnUfEkTVnAWup7GnMxZ6/qO0xmPFMbLud4BHwSQFyB/
         QGH2zeOciN2qHI2Gyg14+QkT3B3lvoMs2NJ5UGHXY8TEdO8V5DneNUZBmGDgpxXyn05A
         FX4A==
X-Forwarded-Encrypted: i=1; AL+hErHBQFSqcewKEzkq4VvHEqRSoaqQc9ZRiXXSXxfEPXlJWc8HSQv9OCelwJRRO3ISjT//+aay7i4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9dQdBWTof2oMEI+iT9SVNzAhD+tSV/ZOeEjZuEcSgQaVENC/2m
	RGs62n+H+8GfcmpOjo+19NnawxP7XnqFg+KU0wNPlZicrRPU441TiuSucmF08CjMS33J9ARSAIH
	a07cSXNYnD8Wcq0x6F85pSxbGrNjnQjLpJsjLhqtFoyGN5+gBE4WVTJFES6A=
X-Gm-Gg: AZFdTZez2KcIX+iq8RKg6wYpSBRBz3R608NEyT4WUCfJLTwF90e6z8x0cKSh4DUV7s+
	L1xbWZDzU3DCaqbsfZ7CzwsT//4TTzKcYXJrm2n54sw+HRsFF8CtaMr226Zv/vNP1VjuTL20/0O
	tWeJ0poJ/16Us8kXukZN2r6m0tmZnI8A5864iuZG1hMVobZ/z60bD72obSf9By6HPIbeBocRjdk
	GF7nv6S12z+CIQLrnf+YtYwGGSmI4Vaj57RJETIFJM7uTTTtgahhmdZIYEkVxIRTomiF6VsSpVZ
	M9vIa+ikxQ/S6K9c8iKHBfk43lJ1qXem9hJwNspFy1vbM9Jx8Gf3NfIlSEH73mqm+7A8UwiXubF
	QG2TPXbpNURUPMjaGuu30/VIHtOt+pKocKPu14E+lne5dkdsng0trfGzdn/mBOO2Jgr5M9f6o4H
	9qUYBtBpb3RA==
X-Received: by 2002:a05:6a20:2446:b0:408:3e4b:799b with SMTP id adf61e73a8af0-413f7376e56mr2083611637.20.1796314267854;
        Thu, 03 Dec 2026 08:11:07 -0800 (PST)
X-Received: by 2002:a05:6a20:2446:b0:408:3e4b:799b with SMTP id adf61e73a8af0-413f7376e56mr2083575637.20.1796314267341;
        Thu, 03 Dec 2026 08:11:07 -0800 (PST)
Received: from hu-vishsant-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87343f726sm25011676b3a.36.2026.12.03.08.11.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:11:06 -0800 (PST)
From: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
Subject: [PATCH net-next 0/3] net: wwan: qcom_bam_dmux: Add QMAP support
Date: Thu, 03 Dec 2026 21:40:51 +0530
Message-Id: <20261203-qcom-bam-dmux-qmap-v1-0-abc2e80a03af@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAIuUEWsC/x3MzQ5FMBBA4VeRWZtEG9ffq4hFMcMsWrRIE/Hum
 rv8Fuc8EMgLBeiyBzzdEmRzCSrPYFqNWwhlTgZd6ErpQuExbRZHY3G2V8TDmh2rpm655rL5MUM
 Kd08s8T/twdGJjuIJw/t+0o1/Pm4AAAA=
X-Change-ID: 20261201-qcom-bam-dmux-qmap-6879f7f485ff
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
        Stephan Gerhold <stephan@gerhold.net>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Sergey Ryazanov <ryazanov.s.a@gmail.com>,
        Johannes Berg <johannes@sipsolutions.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>
Cc: linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org,
        netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>,
        Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796314262; l=1628;
 i=vishnu.santhosh@oss.qualcomm.com; s=20251203; h=from:subject:message-id;
 bh=BD6aIzsmX588R5LcIT5+i7sgty9xhc7ZZ3YJfgxAFRM=;
 b=izA5LxWXTwEx8+qGQXm0sdX5QCNbCPQ/bQipF1QJkNVfQQ1fs1gRlWJTSJpvMY0M5ksHLRd56
 857Jyp5Q74MBTPQ582I0XV46HSoCG21OVkQepLoMFBAMATIGKkyoIdt
X-Developer-Key: i=vishnu.santhosh@oss.qualcomm.com; a=ed25519;
 pk=G8/AJPecB1feGI7wxArGWGN0PPGQS0GUaD4THQCbdis=
X-Proofpoint-ORIG-GUID: IAh9TObb3ODWcOBrBRmd980VEv0Dextv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NCBTYWx0ZWRfX9QfyZmlSAfO9
 dGfFpOOvnROFY7T/ApnyrZlR1GMTOcJsXGwlVZVBoN/jy6W5W0tCJIYllquMOVnfl4yhEhZwuvZ
 yLEFxs8IFM9i1WQjCUOQjGTNmP1JS6XRZnICe8Cmvv5bAutXFJONhbKXLQ0UIYisTdO6kqjVmxW
 UBcql6QyNfMyyqEPSkkkWhyj7P0ffrtC6puhaScQYb2UxbckO7wKCpIAjAaYFpGJ8iqGCdbeJEA
 Y9bwPaoxT9CHNAlw6XUVQsqVR+mN56hgzuRr0+mywXHv5WT77UX3TyGBojBqW47s+YQLrGKA69X
 QZigT2o75C5bl7M0N7pPZQI8qBM0kVVeQ6aS74JsjGYEyQ6GK51U08YaadyxxpewtLmpAHeghH0
 cFAIb94GEUsXD9xNsNcfjsALceAQzsZgShrnzcth8Q/qtb/b841uWho4fEwSC/nJv3YpSPyXNX3
 W/Qgi4IG5mejtUWHEXw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NCBTYWx0ZWRfX1TLZvYUGvygY
 v2fqqzbYH20QLc2FgOChCqtglmenRiaxL6PVBs9cZOUALTpF29b2M/UqGL9O9vLMtyP7i6d/sbT
 SAJYiMqGySN2dm03LZ3Nt8EuiL9oQi0=
X-Proofpoint-GUID: IAh9TObb3ODWcOBrBRmd980VEv0Dextv
X-Authority-Analysis: v=2.4 cv=Za+IpcVA c=1 sm=1 tr=0 ts=6b11949c cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=b1Mqds1u8HVsHpZKM9oA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030064

Newer modem firmware supports QMAP as an additional multiplexing layer
on top of BAM-DMUX. QMAP is handled by the rmnet driver on top of the
BAM-DMUX network interfaces, and allows multiple data connections over
a single BAM-DMUX channel.

Two changes are needed in BAM-DMUX for this:

- With QMAP, the modem sets the length in the header of DATA packets to
  0xffff, which means the payload covers the rest of the DMA transfer.
  The BAM DMA driver does not report the size of completed RX transfers
  today. Patch 1 reports it as residue through callback_result, and
  patch 2 uses it in BAM-DMUX.
- The modem only uses QMAP on a channel if the OPEN command it receives
  has the QMAP signal bit set. Patch 3 sets the bit if the modem set it
  in its own OPEN command.

Patch 2 depends on patch 1. Vinod, if you are fine with patch 1, could
you ack it so that the series can go through net-next?

Signed-off-by: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
---
Vishnu Santhosh (3):
      dmaengine: qcom: bam_dma: report residue for completed RX transfers
      net: wwan: qcom_bam_dmux: use DMA transfer size for RX packets
      net: wwan: qcom_bam_dmux: enable QMAP if supported by the modem

 drivers/dma/qcom/bam_dma.c       | 53 ++++++++++++++++++++++++++++++++++++++++
 drivers/net/wwan/qcom_bam_dmux.c | 50 ++++++++++++++++++++++++++++++-------
 2 files changed, 94 insertions(+), 9 deletions(-)
---
base-commit: 34d30f9e1f2d8cb25c12ae48572143411a6d278b
change-id: 20261201-qcom-bam-dmux-qmap-6879f7f485ff

Best regards,
-- 
Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>

