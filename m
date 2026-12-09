Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844341;
	b=B8BoW2qVaoih5F0eyn1x4jbyK2yKzU8kc/VaLTSyrO7WPZJhtoEWhnxzQQ6yC2D/4/TL
	 uNiNMKPIr4ykAA7RQrp+NJiKJsWLrUy0O6iUQmKkDHpaLlkSm5yFj/ED1wtGQ6DMuPslF
	 LeaEzcb7yYtkf0hSScPUytvY8Hqaay6OQTpPxPmqYkxCQh9qeF/XpG/JR2AsShnPy3O5u
	 qt9TLHYvcCzJAh1HhO7TWydIVHAS662V1TgN26VRK9OwY2Qj56F7RgpKy8gC4cvvXnGt6
	 ALQC5f5mOfOtq75I73/R6kJZHomyQz/1rVJFkJQtwTF8Hzkcub66GG31z17OMfwghsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844341;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=raA8N23KTyt51Uo57ZWV4DhwcUMb75H8CO2sfTWj0lg=;
	b=GStdME7P76boCpEYGFmCp3B15sXEhw+6S8A0g9uDCU7oj4qGgrWKXY8cByMxm4p8EOhf
	 Mq1p4DgUWFJnOIY29MAGj+VffMX+Xj6XVare1mc4TINyo1bHp3HCMAwENV5St73F22VRw
	 oQB3/VqU9cJSnK6R4x/juHX4V+uQ4y3UHx4DCsESKtziO2iyIgzZXO8usc0fXDnhJiRRF
	 WuZB62nS2YEQexXWwdq583uzfVlAA5opDmxXzvhyXzaGfDspjVbXHB955vy6rth/lJNt9
	 nEjrQaCkROXW65icc9/k3a9FGuOYapJNY5TS9I3FAnAadBlDaVgLcwBWjfRlTEVdbAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H5iSf9Vo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hRa3N77V;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A5ED606A32E
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 19:25:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A5ED606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H5iSf9Vo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hRa3N77V
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9If76N008136
	for <netdev@vger.kernel.org>; Wed, 9 Dec 2026 19:25:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=raA8N23KTyt
	51Uo57ZWV4DhwcUMb75H8CO2sfTWj0lg=; b=H5iSf9VouDzspnm6Izpb82yMAIs
	zhjtV+FHuLqoJ5wm2NWkFkB/W3HezmvvzWFT0EBmwMvIHxjw6rHxnfA6GVEWtCOm
	uwK+2laLWiwScFYgz2jRl/dcQENWFYeaw9426Y3UILqRCBjXrZbq3fK4QVh6zTft
	3bwSaWN1jZb4Cqy5WQBB5ujYDFRDgE2L6R9yBdOPo2U8Fzyq2IRdBv3/b98WmTrC
	Ip1pthT1fKVK97PfMjcAOalEEDz2+DqWGmyMnA0ExRHBxdom79onNRvhE264w6p/
	mkt2Cnt1fgCWYEu/HR2uw/mIFIT+7Rw/N9q2rUGkQCKkFN8PclO82TB+YTQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfcg005gy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 19:25:39 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso1062804a91.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 11:25:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796844338; x=1797449138; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=raA8N23KTyt51Uo57ZWV4DhwcUMb75H8CO2sfTWj0lg=;
        b=hRa3N77VULkn7f6RGfPpPhPyyj9wQ7Ew0nnWtAJK0/NKcYCYoaDx8d18rvi3Rah4Fg
         bYIF2K1fWPd8byNCQwZsjybUHJn/RSmn6StdG5BXYQPrHcxjjA2nZ1OpL2lAmIP9/LL/
         Z4m+1lUY14xgKepSI6s0gm4puWqN871PazcNJnE/ZYo2uaRKg3wjG6+SYXr3WHpNtBOa
         GP7AXg3powiNVCVcfr58CG4FYlO+rF4WRU2aoSGA9u4Ws6O4c3+LW96YVfo3Xd6kJafI
         wJ90+8yK0/Ev1+oWB0t9sK561CO7o12ojDOuEPDbjanaB/WYluFbpdeEEMTqRFZYUUfu
         tfbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844338; x=1797449138;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=raA8N23KTyt51Uo57ZWV4DhwcUMb75H8CO2sfTWj0lg=;
        b=gSGlW9P7IGGPlGlqtDuMexV4qFyJK1qtCiK52dxV8lXK/GMFGyNuXmSYb/kzIqx/Y0
         ryHOMjKQB6E2+JylVBpZ4Uc1eFeVfDI+1i3fd/ekYKsD8cOmUM5Q6hshbJ6u26wWX7re
         IOz6hLwiq4aVRhUiu+8WEJkHTBDJkF6XommpuEXMx8gtCKIHUrmuws3M/R+sfxQd0ve9
         +FYGQM+/O1x2mgySGVOWrhlllN3iML/1cqxBDhAR3qMWmQhxMezLUs/LLkJMnwb0J/gR
         igE3Taayd/xFG0L5A5I4V/5UeUSGRKBPM2sSISdnWFPMg2HJRiYo2fhCSXnr/UME1bVq
         PlGA==
X-Forwarded-Encrypted: i=1; AL+hErFilSi3KnYGwIW5YWQLxJK/i8oao1XjYig06qklE0GSQhuk3Wmg5R+lfD/APfKHFAmZqKtz/m8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFTvihwmteK98ynuNTgGkitdNmlLsb4hl2RTPBVSFdVnICPn8ZW
	qcbpQq5GG4HAsfjbml9BVIitAeCfpbyJiQYu2BhQMOduiSHLauk9f1fdzzxQNF/T6RqbZ46jFHw
	Y0vX2dsfpRpXzUIdcE5a1gOGADDKH+nITahkzRnnV6Tgcewsq5JkPBQF0Vbg=
X-Gm-Gg: AZFdTZfdZOR2Bnm9v9TxrQ8HyGlMhVdmztIWqUnCObCGTRQW5QRxlVhN9ryRvf+8+B2
	t416MTS1w2sRSI06vYP5RxA1ert0yzWhBr3Rn55CFzpns1dD9EU6kVVwJIIcqwNRq7v7gVZUDbs
	Clz4ekFg7XwUgV06rwGEm7+nlS0RZEn/fXHe1GhuCPeoMwZnkpYKjSo/3dpIm+3LqATsOgkFRUO
	Z2+2uVbojJioO0Y1lp2xiIGk6pjmSsYCz8WzH2bHKMTht8khIVZjiOurGxT+lB/41g64h5XOw8N
	+TaebTQPplYOBZ0IMeDG8wMpNDfZxguoH+JDzcuPzsmeYOkvmcqXf1TYhv3kwZKkt4yhweu+CbU
	M3YAMK+GWyFlz8ZXLFG3GINEqqf7w88Oe8INGz/OuRZgz9lBkGj/qF2+Rd8NZosz8SXpkFpLjTj
	ZQ
X-Received: by 2002:a17:90b:4c4b:b0:3b4:a797:4dbc with SMTP id 98e67ed59e1d1-3b86f6db0e1mr3953871a91.32.1796844338301;
        Wed, 09 Dec 2026 11:25:38 -0800 (PST)
X-Received: by 2002:a17:90b:4c4b:b0:3b4:a797:4dbc with SMTP id 98e67ed59e1d1-3b86f6db0e1mr3953828a91.32.1796844337615;
        Wed, 09 Dec 2026 11:25:37 -0800 (PST)
Received: from hu-mojha-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d40b83esm483569a91.11.2026.12.09.11.25.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:25:37 -0800 (PST)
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
Subject: [PATCH v4 3/9] drm/msm/adreno: migrate zap shader loading to qcom_mdt_pas_load() and qcom_pas_prepare_and_auth_reset()
Date: Thu, 10 Dec 2026 00:54:45 +0530
Message-ID: <20261209192451.2978605-4-mukesh.ojha@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
References: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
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
X-Proofpoint-GUID: ohHPjte1G78ZCdfQhZqI5tudU58vVxn5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX0AAj0zAYb7KR
 d/Lqxg9SK5TE8IZqkfQWvVFPRI64HOROOhJHg1rgkiqLblvScKrbEDzpxj5ThwFPdDuU0kkyIMB
 Hkz7h0mnTuR4TR2WQhEDl+NIP0cHHTxiE2UG3Fya/T+zO4S9CPB8H/wkmShtPm/hg/NBmNb+xuz
 MEgBqPFBTndJqa4Thlty3fWl0Oskj49+tGqZhM3dTDLWf7xruiB05KxADRGF3G3Mm+Z88FpIwgz
 JjuRL8RQSl35d7KVGZzPkO/vYWIjRL7LsGR90D6qMLLxxg1qY6dS5YzIkAvm2+1JEunV2FC4fX+
 h+L4JKfh11ZDJJxg3Les4z4ik05yuWg9b8iZI29vC3nwwmZsRDXH+7Kinlv3wVUH93MahuFt0DI
 FSY80FiVJnPptIcUHoyS1z2Uo2QaDXT9PK6GPBcOLzzZq37NSHybx9Ew7Aq577nvJI8EZhWihyf
 fW8JX1k4YaC7izn8B0A==
X-Proofpoint-ORIG-GUID: ohHPjte1G78ZCdfQhZqI5tudU58vVxn5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX56aIifyBiA2x
 apTN2izdim7coVvnKgEvR7MC5xdXzZD0OHJKtu5LTupV81+YW02BkrkdymCjauRrHcq536FvnNs
 5y7z+sHSV5eDPyhuI4E+5Hzy3+E5z2c=
X-Authority-Analysis: v=2.4 cv=FoiQbGrq c=1 sm=1 tr=0 ts=6b19ab33 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=zg618T-2U28-L6wfSYIA:9 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1015 impostorscore=0 adultscore=0
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090073

zap_shader_load_mdt() calls qcom_mdt_load(), which bundles metadata
initialization, memory setup, and segment loading into a single API that
does not expose a PAS context.  zap_shader_load_mdt() also calls
qcom_pas_auth_and_reset() for TrustZone authentication, which is the
intended behaviour.  However, a new qcom_mdt_pas_load() has recently been
introduced that works with a PAS context and can handle everything
qcom_mdt_load() provides, along with additional functionality such as
shmbridge creation and retrieving memory from the shmbridge buffer when the
same remote processor needs to run while Linux runs at EL2.

Replace both with qcom_mdt_pas_load() and qcom_pas_prepare_and_auth_reset()
using a stack-allocated struct qcom_pas_context initialized by
qcom_pas_context_init().  zap_shader_load_mdt() is guarded by a
'static bool loaded' flag so it only runs once; the stack allocation is
sufficient and avoids any heap overhead.  The manual memremap/memunmap
pair is removed because qcom_mdt_pas_load() handles memory mapping
internally.

Signed-off-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/adreno_gpu.c | 22 ++++++----------------
 1 file changed, 6 insertions(+), 16 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/adreno_gpu.c b/drivers/gpu/drm/msm/adreno/adreno_gpu.c
index f527ea1aaab9..63a572a15620 100644
--- a/drivers/gpu/drm/msm/adreno/adreno_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/adreno_gpu.c
@@ -34,11 +34,11 @@ static int zap_shader_load_mdt(struct msm_gpu *gpu, const char *fwname,
 	struct device *dev = &gpu->pdev->dev;
 	const struct firmware *fw;
 	const char *signed_fwname = NULL;
+	struct qcom_pas_context ctx;
 	struct device_node *np;
 	struct resource r;
 	phys_addr_t mem_phys;
 	ssize_t mem_size;
-	void *mem_region = NULL;
 	int ret;
 
 	if (!IS_ENABLED(CONFIG_ARCH_QCOM)) {
@@ -121,39 +121,32 @@ static int zap_shader_load_mdt(struct msm_gpu *gpu, const char *fwname,
 		goto out;
 	}
 
-	/* Allocate memory for the firmware image */
-	mem_region = memremap(mem_phys, mem_size,  MEMREMAP_WC);
-	if (!mem_region) {
-		ret = -ENOMEM;
-		goto out;
-	}
+	qcom_pas_context_init(&ctx, dev, pasid, mem_phys, mem_size);
 
 	/*
 	 * Load the rest of the MDT
 	 *
 	 * Note that we could be dealing with two different paths, since
 	 * with upstream linux-firmware it would be in a qcom/ subdir..
-	 * adreno_request_fw() handles this, but qcom_mdt_load() does
+	 * adreno_request_fw() handles this, but qcom_mdt_pas_load() does
 	 * not.  But since we've already gotten through adreno_request_fw()
 	 * we know which of the two cases it is:
 	 */
 	if (signed_fwname || (to_adreno_gpu(gpu)->fwloc == FW_LOCATION_LEGACY)) {
-		ret = qcom_mdt_load(dev, fw, fwname, pasid,
-				mem_region, mem_phys, mem_size, NULL);
+		ret = qcom_mdt_pas_load(&ctx, fw, fwname, NULL);
 	} else {
 		char *newname;
 
 		newname = kasprintf(GFP_KERNEL, "qcom/%s", fwname);
 
-		ret = qcom_mdt_load(dev, fw, newname, pasid,
-				mem_region, mem_phys, mem_size, NULL);
+		ret = qcom_mdt_pas_load(&ctx, fw, newname, NULL);
 		kfree(newname);
 	}
 	if (ret)
 		goto out;
 
 	/* Send the image to the secure world */
-	ret = qcom_pas_auth_and_reset(pasid);
+	ret = qcom_pas_prepare_and_auth_reset(&ctx);
 
 	/*
 	 * If the pas call returns -EOPNOTSUPP we assume that this target
@@ -165,9 +158,6 @@ static int zap_shader_load_mdt(struct msm_gpu *gpu, const char *fwname,
 		DRM_DEV_ERROR(dev, "Unable to authorize the image\n");
 
 out:
-	if (mem_region)
-		memunmap(mem_region);
-
 	release_firmware(fw);
 
 	return ret;
-- 
2.56.1

