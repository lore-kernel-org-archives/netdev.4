Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844312;
	b=Uga9TFUKxV9XrORgG1FpfMLnfiOcYtCNUS/rLX6UPD45k3J/gWAGns/0CSVH4nPVcM19
	 phLtHoA84IbYOlg4cC4o2PBmlPqvy5hNcxCM0fu1sw8368y6lEcxeAY/XtBpkQYnQGBpm
	 wICIRpj84O7qAAvFKvCvfl6SXsjFUw2hNmfL8v0d4aN+D1oohe5TbFT9d8DbFTQ1NvJDI
	 +89MmmlHG/9EZZBrCU4oZYGydoQYPOS4K5SW2C56522zWkRfdNdFoWH+33f3bnrGp68z2
	 e1bFc1lVMtPSq6Ykf74LonLpbz+js9wHNeWbMtBz/QNRL2u7KYtHqmPSSn8S8TUvk5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844312;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FMTMtdgg9boP7EJ3u4v4vOV0Q8qPIv0721y35nbdR78=;
	b=3kXPNPP+G0hcF7bC3LaSl+fGNMv2+oygAqyZm9+23ItKF/bkqurm1sXIEFG3IZ5/IZYJ
	 aTLb5ysg75FtU4T7P9fLqgfgWXPceOAdp18qojXdBLsTi1GZTwrb/9bO3J3x/TMiW/h6e
	 xVTA7aWyqVZyhXEjDVxeowow9kWtJCMfvVhxrioktIAUfF5Gb1uaObW2KrQPA5hrla3gA
	 lnrkj4CYgmHIuSUg9dyWJc8Ok3CNif1f7fvJuq0I9AjL+OVgoAntHdz+0kxBKcZow1o+z
	 Wbs132psfsxHAcKPTRjyQ7N18H+8PWN+zx2eKFpjZwopuytIH3w53hyvr6CghAcxbXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ff0JHgYs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="hf/qBk3s";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD581606A323
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 19:25:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD581606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ff0JHgYs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hf/qBk3s
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9I8Lqb513402
	for <netdev@vger.kernel.org>; Wed, 9 Dec 2026 19:25:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=FMTMtdgg9boP7EJ3u4v4vOV0Q8qPIv0721y
	35nbdR78=; b=Ff0JHgYsB1ptGU0n0IGPTttIt2R64k8hpsPHLOBsSoJkAmWV+qs
	iEfbse1jwri2Lpq8Pqg7I38/OaEPTEiex07IJGXqTnIh9WHvOFDY/TXIJlHLWm8a
	g9QAD5iEtz0xBFqCA3fxLUitDeEwXG/b288G+m2IFBVnpfmKQMYv61GQpphhhd1F
	BqWMBbHQXSMFYXoUM0YZXFCqlb6omZpeTGBn+WqGIn6VcCD1Zlk3IAIaHbmySdC1
	NPX3xE/P6cb2T0o4Ekjx6aL9hhA/QRs7EzXO5bWBfeiWjOujvrUb8swRj8l+WjnX
	AKpkM+YVodfcTMS/0CMJRRU9+aQtOCqkiag==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfc0k0a9x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 19:25:10 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e263eb939aso1400688b3a.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 11:25:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796844309; x=1797449109; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FMTMtdgg9boP7EJ3u4v4vOV0Q8qPIv0721y35nbdR78=;
        b=hf/qBk3sSwOiL2/Nre7iAuthXtA5H0VuEhyfE5UcnfCJki/g/CfaJLfSMLoDCvBXjy
         YsEc4r3r4ADcKZDhe2/FLOCT5EMUPpc4CaLxLbmI7CC9A5LmK1MRWAUrtZoTkaeekpZi
         orBZBAMMjMHqI12Lzz5CXfTUM4hwDEy5Ujfg+peACtu22obB6/RQ37p9lt8VDA2V9ZXw
         cnGqxoz5rK1weKwFSoAeYo3H4T9Icid/9NvISu/u4ie5PBR9dfgV4Av8vJ2bfhwemLtQ
         zG+sHusmsiIlZzBw18MIz0zAikBg7AZ/gCFPJrA9xkzUsWp+zmZxcddb9TQZ3bWxT1EF
         oSOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844309; x=1797449109;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FMTMtdgg9boP7EJ3u4v4vOV0Q8qPIv0721y35nbdR78=;
        b=ptcc64GfUnmmL6quoj722z2Rw/T4Ua9Q4e4NzGMe9IhYfY/5x1NGNhocZ5qxF5qUVh
         M9f044RcCTYTqnDoqhXMrKRCO6u0zKfZTlJwb36bhot1FGZChu+nzRkdp8xTYeSxyD1t
         XoRgE+Q8zcZ7gkxgexxeIaOgxLrTm3E8SuMOEx4/Xa0eTgoWFE5CssDkc1B4qmyIbsd1
         hKDlgNJPvHoOANHrDO8YD8jvnseO0MQaJDu8fXsIzoOdaUYHLWPRgtj/kup6foX8GWPP
         lKwbkRE+VaGD6zTQZZmZi7bXaIHj61eF7rSUeRf8k+aPfl46gXmblQFib8n+f3nyjjCf
         itxg==
X-Forwarded-Encrypted: i=1; AL+hErFyi23W2K0UERm0tEpekvUEZoUqgr196QPdYpFwmPADLttIVo7GoJXbyWgbrRfmJ4in4r+8DTY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFBvfR0ElN9dfKSHh/R+qhIftxT1bclmGYs7n51hy3kPSu9U9dT
	a5nvI0zcKLmErvVlq8vSfh4SlaegY2TjZXoiHor5IaziKyVvANL+oGrvgCZ/dOAZpThxVzB0LWI
	8P6kPkVwyxBYLXazDPYopgV85981nuXIvEuxJqUZzKWgqKIpaSx87NeP97Lw=
X-Gm-Gg: AZFdTZdOCbCbx7hJ6CrHs4SlkuKNtIJRWAZx48a+P6IuqE2dyqFfEsJr8IkIMOAS2YZ
	3v1lI/VAqyW3etdxXXO081A2M8T+/2G4Q1Re0YB8iUwx09Iq3B1H6DyxpVN74oSMwqhsDPxHek0
	9rRR/07/WpBKUdWXzd7KA6dz87IaaEDRge/ZqzTmUSf2Pa/tmGT/4iYO+gHnMPnI/znNbLRn6pK
	fTeQttySmtxIu7nBcxgl1RzMmKcuRrfaP3QI2sXX/M8COVhGJ7cKD18wZJuFgFXUq73VutQKTmT
	zWu48ZfizM5Cr4C9R/2gCr29uPVv0raeZDUkWo1hq8l63iGsDiBk0Givq9Htgx9gNHheXofrtrg
	t8g4s3YkwBm4xlgbDjR+07qUmBToV78pV+FsMBv0MB8gs/8pC/fFsdg87q6meqRI7nPC5s7oH8+
	TK
X-Received: by 2002:a17:90b:6cf:b0:3b7:e56e:49b3 with SMTP id 98e67ed59e1d1-3b86f504d87mr3925217a91.25.1796844309456;
        Wed, 09 Dec 2026 11:25:09 -0800 (PST)
X-Received: by 2002:a17:90b:6cf:b0:3b7:e56e:49b3 with SMTP id 98e67ed59e1d1-3b86f504d87mr3925165a91.25.1796844308823;
        Wed, 09 Dec 2026 11:25:08 -0800 (PST)
Received: from hu-mojha-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d40b83esm483569a91.11.2026.12.09.11.24.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:25:08 -0800 (PST)
From: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
To: Sumit Garg <sumit.garg@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>, David Airlie <airlied@gmail.com>,
        Simona Vetter <simona@ffwll.ch>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        "Bryan O'Donoghue" <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Alex Elder <elder@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Jeff Johnson <jjohnson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Sean Paul <sean@poorly.run>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-media@vger.kernel.org,
        netdev@vger.kernel.org, linux-wireless@vger.kernel.org,
        ath12k@lists.infradead.org, linux-remoteproc@vger.kernel.org,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Subject: [PATCH v4 0/9] Migrate PAS clients to qcom_mdt_pas_load() and qcom_pas_prepare_and_auth_reset()
Date: Thu, 10 Dec 2026 00:54:42 +0530
Message-ID: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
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
X-Proofpoint-GUID: ab6xqdbOPbgRXfWzgXe5S5oVeJC3twle
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfXxI3wh9PnujEG
 1uPNcBLicCc1C2rkD9crRTN+AVjQfKnFnJw3cFnWasXCa1qTw6s2TOv+CJurHaQB42cKlCanSNw
 9FUA7QvFcdN+EoI475YmBAFwlh6hLJ4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX93GjFPr9ym8a
 jM0FzJDva+Ffk9WKt36mCLoHWOoYpHtz1YeSB/OuP1GA5XECgvX9HOwAplEaNGfwytL6G3sA25Z
 i7SxTEsSwdjuMp2+8uy1CiuiKid7V2r8aP4dziz+3a69AsuK8DWjmHZxsS00zwS4Al50fKUKG02
 JyNmTTE2PCmbrdyD5EyNaODtvvXCkHkFIl4EGUAoUwDYSVevYOmSHiXJQs47Rl6AYfk0/uOnqHU
 ixKIg8TvS3uq2l9BtGahFn3R/LkR/tdHn4yUNw4d17zkcs+DI4uhdruMva4N+0er+MjxqhsxSFK
 mRCySMi0wORNDrG7iSAGQpAaz7YIWv9X6g+Sxx74BMfibX2bgaTnJloklgh6ERS0Oa2W61jc+0m
 L+Z7atKCqtTP32Y9vdd+BN8Woe/JSp6OiWjIkDPgBBKNyVdg/nUkxfdLCQBfRM8kXKoGkBi8hei
 PYXGzgIzgReVYIB9Vig==
X-Proofpoint-ORIG-GUID: ab6xqdbOPbgRXfWzgXe5S5oVeJC3twle
X-Authority-Analysis: v=2.4 cv=LaOpeTfi c=1 sm=1 tr=0 ts=6b19ab16 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=HLFs0uR_R7ZgEvxmAyIA:9 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090073

In preparation to remove qcom_mdt_load() and qcom_pas_auth_and_reset()
public function, migrate every user to the new PAS context-aware API
qcom_mdt_pas_load() and qcom_pas_prepare_and_auth_reset().

This series migrates every remaining caller of the deprecated APIs
(qcom_wcnss, adreno zap shader, iris, venus, IPA, ath12k) and then
removes qcom_mdt_load() and qcom_pas_auth_and_reset() entirely.

Requesting the Ack from subsystem owners to get this series merge
through Bjorn's tree.

Changes in v4:
 - Addressed Sasiko comments and added new R-b tags.
 -  Link to v3: https://lore.kernel.org/lkml/20261116162148.2864501-1-mukesh.ojha@oss.qualcomm.com/

Changes in v3:
 - Added Acked by tag.
 - Fixed build warning.
 - Link to v2: https://lore.kernel.org/lkml/20261113185009.157893-1-mukesh.ojha@oss.qualcomm.com/

Changes in v2:
 - Addressed Sasiko comments.
 - Addressed Alex comment and added 1/9 as new patch in this
   series and use the  API to other patches.
 - Commit description change.
 - Link to v1: https://lore.kernel.org/lkml/20260925155737.4161358-1-mukesh.ojha@oss.qualcomm.com/

Mukesh Ojha (9):
  firmware: qcom: pas: add qcom_pas_context_init() for pre-allocated
    context
  remoteproc: qcom_wcnss: migrate to qcom_mdt_pas_load() and
    qcom_pas_prepare_and_auth_reset()
  drm/msm/adreno: migrate zap shader loading to qcom_mdt_pas_load() and
    qcom_pas_prepare_and_auth_reset()
  media: iris: migrate firmware loading to qcom_mdt_pas_load() and
    qcom_pas_prepare_and_auth_reset()
  media: venus: migrate firmware loading to qcom_mdt_pas_load() and
    qcom_pas_prepare_and_auth_reset()
  net: ipa: migrate firmware loading to qcom_mdt_pas_load() and
    qcom_pas_prepare_and_auth_reset()
  wifi: ath12k: migrate firmware loading to qcom_mdt_pas_load() and
    qcom_pas_prepare_and_auth_reset()
  soc: qcom: mdt_loader: remove qcom_mdt_load()
  firmware: qcom: pas: remove qcom_pas_auth_and_reset()

 drivers/firmware/qcom/qcom_pas.c              | 42 +++++++------
 drivers/firmware/qcom/qcom_pas.h              |  3 -
 drivers/firmware/qcom/qcom_pas_tee.c          |  6 --
 drivers/firmware/qcom/qcom_scm.c              |  7 +--
 drivers/gpu/drm/msm/adreno/adreno_gpu.c       | 22 ++-----
 drivers/media/platform/qcom/iris/iris_core.h  |  3 +
 .../media/platform/qcom/iris/iris_firmware.c  |  9 +--
 drivers/media/platform/qcom/venus/core.h      |  2 +
 drivers/media/platform/qcom/venus/firmware.c  | 29 ++++-----
 drivers/net/ipa/ipa_main.c                    | 23 +++----
 drivers/net/wireless/ath/ath12k/ahb.c         | 23 ++++---
 drivers/remoteproc/qcom_wcnss.c               | 12 ++--
 drivers/soc/qcom/mdt_loader.c                 | 63 +++++++------------
 include/linux/firmware/qcom/qcom_pas.h        |  3 +-
 include/linux/soc/qcom/mdt_loader.h           | 12 ----
 15 files changed, 109 insertions(+), 150 deletions(-)

-- 
2.56.1

