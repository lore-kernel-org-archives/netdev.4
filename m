Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797932304;
	b=PlmyjST9rPxp9/fz1//GktGJMLMeBBM3H2GNi3FSdE3f+Ryuxv2BenhzGDnL7dspm3Qo
	 hPBfiRc65PISjavWvXmNMpzXtyA9Tm56ghb2S5cBNdt2v0zCdXarc8Ux/lIYJWqtbSM8O
	 aLFSOkxRid5YS9ulKIOsy624rIyw7bd51HaHA6Q4m32UHQW621TS1JoRVwuJykgvxewj9
	 ozMHIWtaC9k5HefG5r30Brea6Ohzbb97ZGXLRDtS3u8IMU5diB00biVI2D0yqKjS5BEAC
	 a7duGjki6APlafTp3pwzcLYTlyts5NRJ/wZBwkrxQbvMFDZp6LCEVpR9BwMZtmaxbPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932304;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=qdrkk/rN2VKR05D9MG/hoXggZEHcGgi8p5fpqAx2Psk=;
	b=3vNw7clrGweyk9uxGKDLxlyUSgzSaDTgfwTyKjhUP9Nudl6bs84NqEcBfaE/+h2Mbh5c
	 g8eQaP00oOoA6O87BYcfAzStufPYTVSKIGAS0OY2I24CP6DD6mLnsdOFt30Ok029RAqDe
	 sgDhteZkdZ0L1KYheJKqcIs1a3iIvg6YVM5D7cV3/6q+5/b6lWLtQlBvWbFHWWf8gsnXf
	 f/An6JYz5A7MYtS9lnVu3hKAR+jiRIScSw5Yd7NxZ5M+EF1k6eBuYBEA8L+R09AcpO+ml
	 16TsUWOP7c/FF6x6gliqKYmV/kXgZeYSRco8mcb9WGstfWiwrOBcS+RsvC+ymKoyZlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="R/1Yvaxy";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gWjR5elt;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCB47606A683
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 09:38:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCB47606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R/1Yvaxy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gWjR5elt
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BoKX2187716
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 09:38:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qdrkk/rN2VKR05D9MG/hoXggZEHcGgi8p5fpqAx2Psk=; b=R/1YvaxyJdkTOHRZ
	cHFxla6a4QocNdpF+3PZWB/v0DgdH/04f6hNaq2GT0RpHrPpqPj0eRJ3xV191+Kp
	jQr3oaUdvWtS807q7bd/J9tBElrl8V6mhBYhNStxJHkYBHjVp9jMC6/LRdKCFa7F
	7DrP5o3q4MCTIz3Yn+gTKr7GJSS8EI7RwF5i9jsgJjOIQ7zYYDvBmKFAZNQxV/HM
	awowD74M0bTxr8lTCAy5jbN03M7bFuT/7yeIl+1j11oX1QQerZBXRD/NFbSaPCDK
	EzrtJ8igtZ5l00OhWER2Jw/K66kRIwGQGFVrNw33aaMrNGhep4vwRCsWiDlIMGFi
	PRq38A==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpc4034q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 09:38:22 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9308eafb465so81717685a.2
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 01:38:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797932302; x=1798537102; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qdrkk/rN2VKR05D9MG/hoXggZEHcGgi8p5fpqAx2Psk=;
        b=gWjR5eltp6i6DawhJLnVC+muvz6C4FY4bvqW7lgl151O9oko8F6TE317ztraJQpRIN
         1jQSZ7PZGwE9neGQssH2wQu/8g43mU0JST2wzUYvTecFpdb0zl7kZcw5DuVTHX2RDT22
         nFWENNyVUbuBK99iH1S0nV5BtAcvuMOZnyEGxDxpgshE2FFlwG5+FnE+xGB+kVqcgvyR
         X1iyx1adKpPhD8Y8EGogegK3fGVYLprX1SvWks5YnQGJSkcox4Fu2bBGf3c4OVKSzOzc
         1wISNX2LgOzEMgJ3oiZfybrK0zmdXiSheS7l0aeTqeyR3+M2uAJ/bqEFvsj/7aJGg1jr
         0e5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797932302; x=1798537102;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qdrkk/rN2VKR05D9MG/hoXggZEHcGgi8p5fpqAx2Psk=;
        b=Y/sdRkOUZjvQZHGh0NwlLEht4oM6wClxNKJNnvUENdJCuwLpH1jL04coSYOqF1VdG3
         uFen/wCyyEenavunDCFSLFBQxO7PxV+Kx/mZtVUUoqnWDR1ZvWjVn2gjgsB3ufb/a9Ai
         E6VRtZ8UrzAJVGm5b995E/0Zwa+e/8vBNzSWjI6KHX6XhBfxXDIAOCvLmgDjcWZkO2jv
         27NSH5uxoIF1YydsvFij6Zc9FFwinyt1C4SfEM6K4aPkg15rfrzTz+KPj0+P+iEr5hKw
         04n8oOyFcD/AO8DJPm2xeake8VPETMVIrTipcB08pUMeEc5FOfrxRLfXLF/g2z4c65NG
         T/EA==
X-Forwarded-Encrypted: i=1; AL+hErG7lpSLONYtC9tXVbd4odxThldYrl17YhZVf/PGcrW0MbhkG6rQxbhqgn/VkN8AqoshYHgkpZU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEWEo4fnH2G6c9U3jczl1ofikDPaZ1kzWLZLod5HtfRWvLpUF2
	AV5FkRIdcZTDiCzjHT8EwR9NNJqDU/Yb7aCKKGMQ7nG03Xlm0jbnljxVCvbF3jXS5f5kO8SiOpi
	Y6+FOCQ83zEW9ZW+HI/ddHpzFy0rYCHRmrlwnqexUBY2SxAvl9D09DHW+fY8=
X-Gm-Gg: AZFdTZehh0K8kjVfoD8INIUnfQWyjM70ZHA8iHAXdlTZ1ySXvW+snsKj51qfHHQ5Cx6
	/RQbIxli1HL8obF4sJCzG8ez3Ra/Fzmf2oTTW65vNhH9YlEw17jiWkgR31q35U0Ne4cF6NeRmk4
	+laA5p18Q14rWYfSptlLaaTdRi1PRPGVegTHCO6ZC0AZSdBi1UmrkJDSWX4dnwwGIP+xAkMLC1a
	UrFtNW+4BT6iY60iwtZsqw/+6FHemMiQ6f+iRNUGFHXsRQeCiz+XfY8aVLUAmr7tFZUQlb1be6f
	HHujLfbLKEkup66XbkUPBhG3UX5EdobO7msf6i18e4AuYMJc9Pf9stVjV0As82ziJDT4LOZuC4t
	LH731IB02yJEf5i0yL0FUMY4a5GMjZlloAr++LX24la0Zrxw920f3DlUR0MhkoWq27h75EF0pYj
	itBK8NF7/0WQjxswSaYdOArEgeKzZQsfE2AinT+0io6maCeVgQ9fDvFE2Uf2BjRpJS/j1QwwRQL
	WSLRGDnJejNOg==
X-Received: by 2002:a05:620a:4412:b0:954:517a:57d3 with SMTP id af79cd13be357-9562b5549c2mr214868985a.15.1797932302154;
        Tue, 22 Dec 2026 01:38:22 -0800 (PST)
X-Received: by 2002:a05:620a:4412:b0:954:517a:57d3 with SMTP id af79cd13be357-9562b5549c2mr214864885a.15.1797932301722;
        Tue, 22 Dec 2026 01:38:21 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:830:450:b245:c39b:c5be:3ca9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efb1526b15sm18183548f8f.0.2026.12.22.01.38.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:38:21 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 10:38:17 +0100
Subject: [PATCH 2/3] dmaengine: qcom: bam_dma: synchronize outstanding
 callbacks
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
Message-Id: <20261222-wwan-fix-remove-abba-v1-2-b46ee0968956@oss.qualcomm.com>
References: <20261222-wwan-fix-remove-abba-v1-0-b46ee0968956@oss.qualcomm.com>
In-Reply-To: <20261222-wwan-fix-remove-abba-v1-0-b46ee0968956@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
        Andy Gross <agross@codeaurora.org>,
        Stephan Gerhold <stephan@gerhold.net>,
        Sergey Ryazanov <ryazanov.s.a@gmail.com>,
        Johannes Berg <johannes@sipsolutions.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        dmaengine@vger.kernel.org, netdev@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Hongyan Xu <getshell@seu.edu.cn>, stable@vger.kernel.org,
        Zehao Gao <gaozehao@iie.ac.cn>
X-Mailer: b4 0.16.0
X-Proofpoint-GUID: GwtHDfabyza6ELJjldn6uulvzSIKnehc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMiBTYWx0ZWRfX9u4F6o/WBx2U
 RaioUIeFxac1sHaO3SKULUT2Kx/vBFc6gJdiuyLaF6FYtAxit8fOPfJupTcDy4MmcGzk/nQwtwx
 vjRO2mfes/QDSY+UalJwHUQOjA/hyTmVdVI4rM30qIXbyKuEesU61Q58GbCjKWdDoaOGiylJwTH
 RFmIROlj8zbjpQeBUEhlxj9mrPSiMH4pw+CapPTPvJqBo2oRcYrS1FrXlY1CBCUU7hnwZR68nQF
 /ziwn8D63BCKReE9HyDFxDvli2lqS+0vcpl6lfSEl+TyU8XnPd7hlIuohNkqFh+i193X4oBesrW
 CSTrQKFp1uCU0JzEQY2CiHX8ATlpMBAbLAml8HPDMkpWHfJR4eGY1cJ4MHqWozhQFf2hZ8H/4ZE
 lHGx5eNJhSt83KhWRLSvRsJnLjvcEXkR7YrcRAiQuOOMw1vrx0ZeTXAfGb/x2xSGNIxxL6VksLV
 2m6WMFuT+jnFb5vtIqQ==
X-Proofpoint-ORIG-GUID: GwtHDfabyza6ELJjldn6uulvzSIKnehc
X-Authority-Analysis: v=2.4 cv=Sd5i5fRu c=1 sm=1 tr=0 ts=6b2a450e cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=bC-a23v3AAAA:8
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=QDUUISKxfnAYl8vDM5MA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMiBTYWx0ZWRfX9tp59Gofzn9T
 yueoxQBTOkX/fqLb92OmJG/m/nr/R7dsUtRue6v+cLbLQlIbE6/eXmewF9oKrSsrJvXiwGhtSR5
 hIMU2bHZ4/NpXs7CoGTJ7oKrvouLOR4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 bulkscore=0 adultscore=0 lowpriorityscore=0
 impostorscore=0 spamscore=0 suspectscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220022

From: Hongyan Xu <getshell@seu.edu.cn>

BAM uses virt-dma to invoke client callbacks from a tasklet, but
provides no device_synchronize callback. Its terminate callback removes
descriptors from the channel lists; it cannot wait for a callback
already spliced into the tasklet's local list. Likewise
vchan_free_chan_resources does not wait for that tasklet. A client using
dmaengine_terminate_sync can therefore release callback-owned data
before the callback returns.

Implement device_synchronize with vchan_synchronize. Clients must stop
publishing new descriptors before calling synchronous termination, as
the DMAEngine API requires. The BAM-DMUX client-side publication
boundary is handled separately in this series.

Found by the author's in-house static analysis tool.

Fixes: e7c0fe2a5c84 ("dmaengine: add Qualcomm BAM dma driver")
Cc: stable@vger.kernel.org
Signed-off-by: Hongyan Xu <getshell@seu.edu.cn>
Signed-off-by: Zehao Gao <gaozehao@iie.ac.cn>
Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
Link: https://patch.msgid.link/179474327837.103840.1575327107966587170@seu.edu.cn
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/dma/qcom/bam_dma.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
index e62e411dc8f8..8cee883c1822 100644
--- a/drivers/dma/qcom/bam_dma.c
+++ b/drivers/dma/qcom/bam_dma.c
@@ -784,6 +784,11 @@ static int bam_dma_terminate_all(struct dma_chan *chan)
 	return 0;
 }
 
+static void bam_dma_synchronize(struct dma_chan *chan)
+{
+	vchan_synchronize(&to_bam_chan(chan)->vc);
+}
+
 /**
  * bam_pause - Pause DMA channel
  * @chan: dma channel
@@ -1359,6 +1364,7 @@ static int bam_dma_probe(struct platform_device *pdev)
 	bdev->common.device_pause = bam_pause;
 	bdev->common.device_resume = bam_resume;
 	bdev->common.device_terminate_all = bam_dma_terminate_all;
+	bdev->common.device_synchronize = bam_dma_synchronize;
 	bdev->common.device_issue_pending = bam_issue_pending;
 	bdev->common.device_tx_status = bam_tx_status;
 	bdev->common.dev = bdev->dev;

-- 
2.53.0

