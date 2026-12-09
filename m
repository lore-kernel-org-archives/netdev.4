Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844370;
	b=K4BOrgyv20vRMRb+4mD49bhHu5agl644LqTiCtzctp5ofZGtbnw4lZ4r2F0ZP67NsROh
	 9BOvFwFerwvMsqTqLo+cdMAH8J0GpIHg9bYnXUDlnpeqTKZlX36UHBqgzufXJ0BGZ9u66
	 ROr4VBrULujvh47etysM2+MnZJof+Sn4Rc7YhqFOmbr8n6hKnkg7oW9ZFlpTSjKkYATQB
	 NXhvQ2BoLcrxjfuv//hYX/1ph174HKsKMv0dQgHvchZeCeasZ7/xa7VbVEM9LoPCYYeWt
	 PnSAqC5BNO9uUmtFnnf3q5+JV7Ccdrpct0iD7CmnkBnoUkk38t7TgUNuyoNXehA1gLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844370;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=JurktW9Q5Pa3K2PMRnJ6T6NUgglHBY2GYZ8Ud45Fl/c=;
	b=BPmRjJGkI2KxuGxFbqodHIvrlHdCNRhcrZ37TGFNb4y9Pcnh4ND7UZZAYshwnsvN/Rxd
	 eSziZS4sCX77VxBjgxRF8mIZNs6N69KwOApAQl8NbOg8gs1zHBBKU4hOtujvv5ZKW3oNk
	 1KJihhitKdtrN7kvZXT5q8CpqUCCWkg4yGy2u3D4vEf/8tk1OswOxY3HySFRZGAplV02j
	 ciQiNhfjpbqS6jFa37VWTkk5hQ7SjNLvxZNRnsskrmFjQ3Opo0DgpVY85avQhQTkGZu0e
	 MabUIpGqPfQ+CmdqR3z6KOxoPbF4gYoBMEpZoGyMayxnH2bkl7M5e+/l76mlgr8XEgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jbNXNDP6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eMc0YmdS;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEB78606A325
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 19:26:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEB78606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jbNXNDP6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eMc0YmdS
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9If76U008136
	for <netdev@vger.kernel.org>; Wed, 9 Dec 2026 19:26:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=JurktW9Q5Pa
	3K2PMRnJ6T6NUgglHBY2GYZ8Ud45Fl/c=; b=jbNXNDP6cRsbi/EFq/QzjdJX6qE
	0kZmQ4xzigM51BMVJwM9Dmv737ag8Psb89riNWyTmXUXY7b/gDil0L5BEMXQUxnM
	fuE/kzTCAiZIjwqIeKLr34qULKF9iGKkYDzSfV9oBtPmW9dOAuLmRWmuIvRsMwFV
	3eFRhBh6dAEQp2P/DZpO3N0zpGu9y6crJxhduYn2QAupS9lM089zXsRn4/bk9gUN
	yrW8BOABGuQzSWLOJvK0Zh6zD5ngdWW1ATpl4kVd8vnqBpnBfsymTZlYzeaTKAx/
	VZRvODetj1OR+pHpWomQ8idzSUzP+ZBQUi3CCwbRF6rlbx1uCecL26vCiaw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfcg005kf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 19:26:08 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b539019e1aso1123931a91.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 11:26:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796844367; x=1797449167; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JurktW9Q5Pa3K2PMRnJ6T6NUgglHBY2GYZ8Ud45Fl/c=;
        b=eMc0YmdSAHliMFBJvLEbQLuDhn6zdRenxRH4D8sut8iNGJIrRFiOZ970alyDy2RmAM
         yXaK4V55vaEgm3serOIf4bXjGNb9TcLmYoe1goiI6wJbyswk6tJ0U+OJ3ZqNkDa1GHuW
         U8dFA3N8HlkLgE76ELUV0HpwKeweODe2Ya+jUO1PoVbdJ6ktlH1jGiYntTkzY37hoqaW
         Ci+Y+mGGBd85qwMZAr1zZFotU2Z3Vky5Ihjod1NDers1don6Tk785YHWNIdfOTx/KkIJ
         P6cIo8A2j1fziT3MeYAN9H54qc4XaSxw8FPgpiqYxwtNdFuW2+okzoMSVP+2NpdNRh6L
         BpuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844367; x=1797449167;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JurktW9Q5Pa3K2PMRnJ6T6NUgglHBY2GYZ8Ud45Fl/c=;
        b=zDwKGFdve7sQCgc1HERCx1V0c1bY6HlOaqHhP4ZeoNNeb9vEhkeh4ZIm/hJK6HM2QW
         JCV3iPWyC+NvnRfNMTxrazwmNxIPeUODMoUAj7M2PGmExhhZIZKhB/em3ln8k4ZIGazA
         ktnzdFK8j35xfpxyd6B0q6k94hMP5w/I0T3OfaVnVu7hWCz6M1FqQJZoqldyjABbLPKx
         +SZQTvRxEiAVYxvFXnLK62yFKOlM4EjA+/X5Wl29coWpxN7YC2pL4QI3Js/PNZww+P3F
         rcygstldb3J+5qfTQe4rodpDaeAxUD5i/OhpWbbbMH7BiHvkBpSGwddetDG3KhtzbNjx
         VnUg==
X-Forwarded-Encrypted: i=1; AL+hErHZESdIli2JlCl4ivOSOnETkxahzYvIHhvcdUw6ffPerMNmwJYCCXA2USBjRcmptFWpGWudRBc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkz7FozMb+upsk6MKua0Lvwk0WP3He5SO2TWtUO74HH+lVhXf0
	L2WzbpQnZgbt87x6kqddWy2h+/qJDkQK7haBb/Xt1Jqugkx8TZ6Wu3Hdiq0CHGNykARufK4sYrX
	4E69S0m4OheDCYHknvmdxfGQkZZUMAOn7GUt+pl0axZt4jWRHwHY/Tazw6/I=
X-Gm-Gg: AZFdTZcwQhXYkD3nz89WHNWy1pd5PtqRloyZOj+DuYLqRx8aD1lXQZWw5n2mup1P8I/
	EDkhBB+sTpHD3mVuM4fm28quiJ5QYG15zYDUmIxWxTZGexpUlZtBa+kjYiVCXdA5O+uZTZsOUt5
	87+FCmPGZhgpWFNsX3cuk8M6rZzMMutbgjxfMcLfPZiJXEaG3owjMfIWUljloE8aUV4GtHkodDl
	iaZ2PadXFGRRFJq+io/N7aEnMKDDgMKV54xYsDT3akZ2EznMFZ+67DpIN3NRoZkmawgxi54BFaY
	8SxvJA6qIzfNrV8u8QmK3q4AgZyZ0hn7BPRcaUQoKfBiLzPtvc/YT3A0DQ+a506qDvfJ+/NXAKM
	5BegQbxDQ2A3dVgMHtsjhVthz9gnukioo+Ey63fOw7c/40eFXPH1UMkzk98/X2kemgkHLGRuLgo
	Nq
X-Received: by 2002:a17:90b:590d:b0:3b5:29e:11a1 with SMTP id 98e67ed59e1d1-3b86f748988mr4316023a91.53.1796844367123;
        Wed, 09 Dec 2026 11:26:07 -0800 (PST)
X-Received: by 2002:a17:90b:590d:b0:3b5:29e:11a1 with SMTP id 98e67ed59e1d1-3b86f748988mr4315988a91.53.1796844366508;
        Wed, 09 Dec 2026 11:26:06 -0800 (PST)
Received: from hu-mojha-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d40b83esm483569a91.11.2026.12.09.11.25.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:26:06 -0800 (PST)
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
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Alex Elder <elder@riscstar.com>
Subject: [PATCH v4 6/9] net: ipa: migrate firmware loading to qcom_mdt_pas_load() and qcom_pas_prepare_and_auth_reset()
Date: Thu, 10 Dec 2026 00:54:48 +0530
Message-ID: <20261209192451.2978605-7-mukesh.ojha@oss.qualcomm.com>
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
X-Proofpoint-GUID: jrsMLDGztNTmzmJBSQhSdbDL0UlFLIZe
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX1i6geb1PbQR4
 5HM5vDN694AHwtgO4mkPMowOXJnxf4wcx93Rzy8Py3tzmgmwBr9QjIgAlEV8kk2YSBqaGjsK3MD
 /N0Mu/jGsoiPcfFpoDqb+/mypRuaENvpF+9VUumvglv+sd0lnI+PPOg9p1acbrqSmQMIH/4qCQ3
 XFHx+ouZBixEbL7gwVjD/KIlS+/bBlexSj5GUABO+Y0U/kkisels6zG419uNfOdy+9CDNIiR4hA
 URgvzkMpHZHXgZeaR0U5SDYYh23fKyF3avobBB9l83imm66ABwyZWoi3Rk9Nwqb4FhNuCPh0mHx
 lGMxgLyJIwXV7YAr/I+6HOaCUhV2tpdVWe6PYutuMtxDPgD0DbEoYYJT4n7/Fz/RYvH4BzFut9A
 Kztinv+gAy2ZHMqUCkAKadGxSp9mkK4dloGoWKl/gP93pBo/eTIlUBYJE2oieEXiJmg/7Q+dKfj
 KE4q5vrEZHgQ+6mY+pw==
X-Proofpoint-ORIG-GUID: jrsMLDGztNTmzmJBSQhSdbDL0UlFLIZe
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfXy1tO6vvcovuf
 kMjko3A3tVyEZTlXwbqRvYoBk7iRh7adT8iDaNdr+aMbJuG1KIrucMcmeQ5/I+qxGk74UT+n5/A
 9mtVD10zIQeIoLFWoojNyNGmmoQ4QWY=
X-Authority-Analysis: v=2.4 cv=FoiQbGrq c=1 sm=1 tr=0 ts=6b19ab50 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=ee_2aqc6AAAA:8
 a=EUspDBNiAAAA:8 a=P8P2WCEqvqb6tQ3B-mUA:9 a=rl5im9kqc5Lf4LNbBjHf:22
 a=VOpmJXOdbJOWo2YY3GeN:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1015 impostorscore=0 adultscore=0
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090073

ipa_firmware_load() calls qcom_mdt_load(), which bundles metadata
initialization, memory setup, and segment loading into a single API that
does not expose a PAS context. Later it calls qcom_pas_auth_and_reset() for
TrustZone authentication, which is the intended behaviour. However, a new
qcom_mdt_pas_load() has recently been introduced that works with a PAS
context and can handle everything qcom_mdt_load() provides, along with
additional functionality such as shmbridge creation and retrieving memory
from the shmbridge buffer when the same remote processor needs to run while
Linux runs at EL2.

Replace the open-coded memremap()/qcom_mdt_load()/memunmap() sequence with
qcom_pas_context_init() and qcom_mdt_pas_load() and
qcom_pas_auth_and_reset() with qcom_pas_prepare_and_auth_reset().

Acked-by: Alex Elder <elder@riscstar.com>
Signed-off-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
---
 drivers/net/ipa/ipa_main.c | 23 ++++++++---------------
 1 file changed, 8 insertions(+), 15 deletions(-)

diff --git a/drivers/net/ipa/ipa_main.c b/drivers/net/ipa/ipa_main.c
index fa26f36f64e5..883bafbc67bd 100644
--- a/drivers/net/ipa/ipa_main.c
+++ b/drivers/net/ipa/ipa_main.c
@@ -585,12 +585,11 @@ static void ipa_deconfig(struct ipa *ipa)
 
 static int ipa_firmware_load(struct device *dev)
 {
+	struct qcom_pas_context ctx;
 	const struct firmware *fw;
 	struct resource res;
 	phys_addr_t phys;
 	const char *path;
-	ssize_t size;
-	void *virt;
 	int ret;
 
 	ret = of_reserved_mem_region_to_resource(dev->of_node, 0, &res);
@@ -615,24 +614,18 @@ static int ipa_firmware_load(struct device *dev)
 	}
 
 	phys = res.start;
-	size = (size_t)resource_size(&res);
-	virt = memremap(phys, size, MEMREMAP_WC);
-	if (!virt) {
-		dev_err(dev, "unable to remap firmware memory\n");
-		ret = -ENOMEM;
-		goto out_release_firmware;
-	}
+	qcom_pas_context_init(&ctx, dev, IPA_PAS_ID, phys, resource_size(&res));
 
-	ret = qcom_mdt_load(dev, fw, path, IPA_PAS_ID, virt, phys, size, NULL);
+	ret = qcom_mdt_pas_load(&ctx, fw, path, NULL);
 	if (ret) {
 		dev_err(dev, "error %d loading \"%s\"\n", ret, path);
-	} else {
-		ret = qcom_pas_auth_and_reset(IPA_PAS_ID);
-		if (ret)
-			dev_err(dev, "error %d authenticating \"%s\"\n", ret, path);
+		goto out_release_firmware;
 	}
 
-	memunmap(virt);
+	ret = qcom_pas_prepare_and_auth_reset(&ctx);
+	if (ret)
+		dev_err(dev, "error %d authenticating \"%s\"\n", ret, path);
+
 out_release_firmware:
 	release_firmware(fw);
 
-- 
2.56.1

