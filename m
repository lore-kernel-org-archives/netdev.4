Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844322;
	b=vmZxvVokUVKvRU6ZjaadqVCYlPefC/ICKwqMTc8kfFSqUmDMwfXTnSXXQHCcyzZ1ekn7
	 1LGgCkGiIrLUhVyWeETBpFwvh4WE8p3QbqbmXCspKfUtlHd/nehXl3ZjwXoPzi54PIifE
	 e6EK+03Kss8woxVzFI3Z8uEt+VmG8t8NAkUaD1fK7SPw3XSNpzOkXhjmqMj6R4QDd1W8o
	 6PlN4dvAZaF5Ukv4bDHmChjKj0PJfHNyC73QIXs8wxV07SmjsQOF8v01Kap+iRMrR44v9
	 xyVE7CWp8nm6Q0Gu3FBJ/bvzvmLdJT/YRryvLmHi1mDHxyVUcM004ISYWC1LsavpK4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844322;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=RL9ykVM85/xp8v6sFJcy89c8U84qQx/CCW8YQHnvcBQ=;
	b=BElNnwKFKunRMk+eKuaDLgTZyFMjnFbWS3D1bKxklKjfkd/QY8wRA+GZEYTTMCmvhrXm
	 8mtDhIgnBCpInrNcZu5XOBgiB3EO8PVmgE0bNSqMIpGHAYl9+shddmCCDsVoNRx72OTpN
	 Hbtqe/4UGU5CPBIRktkK50sMSAR6mzVIokvVMuG9qBf7ISrcSP0AWL3VsTKvdJ0fbyKQn
	 OSBCmNQe8T6QWfpFn5KBG8Vj9p9SLF46wIMP6+TCQgZnQIXa72Ut++2HVA7P9V7F7VtwZ
	 OkGbRLhmSfsKIGxnW5w2YjVDsoYMdIKAWWJqmyxBeQV+BYiK5E1rGJ7Envh/ubvNYLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iNJVaI5d;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TDxmcuyq;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86D29606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 19:25:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86D29606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iNJVaI5d;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TDxmcuyq
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9H9UgR3135482
	for <netdev@vger.kernel.org>; Wed, 9 Dec 2026 19:25:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=RL9ykVM85/x
	p8v6sFJcy89c8U84qQx/CCW8YQHnvcBQ=; b=iNJVaI5dwrg874I9g0X1fGaVZPJ
	edDtKGa2iQC3xoG/USuinATy6g0t+eSiM8jOC84rubPstRkiwJ7Y9B9p91Gpa2W2
	Se8lK1xdPogdqEyWBWFKlFBgdzW+9pWpzvlqyjqv5mOAmSu0Azvnf3qEekep3R+H
	vASttRZokf3hBgz6g1dxl1oNa5lWvpj9pUNcKQahvt/VVq7SPEGKDM+UWslnLnun
	TXZviL5dyJGnkcr/FZFDL3hCBhR8IMYKKsCmQCa0PB34DlSs0PnndP7NuT2a725C
	4YNq6KY0faCMg60xwHK9g36EGrb9P3goFImA/jDakpiwfmYcHSCc7TcSMJQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb520p7v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 19:25:20 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b421417c3cso1218540a91.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 11:25:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796844319; x=1797449119; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RL9ykVM85/xp8v6sFJcy89c8U84qQx/CCW8YQHnvcBQ=;
        b=TDxmcuyq7zWpibRuvnHYbBN+C3JHlJ46zwz4BJiIL6HaysZurOXQlE+ScHOvu4SvNO
         JHRT9ttjaSmRXkqhcLenjqQi0wNS/OkYji1PeV5YD3CuQwzcPL7A18/s834LTTNk0fZn
         PvGG4GdRpVGVYKnhNxsIR8SYoAvmtgLjlmiSGgLTFCszL47IMlUJkLF3H1RQmLDCPskD
         tUPolQweFw1EJOUz28KoOrzDyKboP9WeC5j/BKpcON2/k9+MDvojkdHIqkhYuhZpTyqk
         /TyTU6d021kAwQQSsm5Qa1QbAKmMGHVm4US6dlGT3d5NsrBOfBn2eZcXxFeFAsRBwqEJ
         IYxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844319; x=1797449119;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RL9ykVM85/xp8v6sFJcy89c8U84qQx/CCW8YQHnvcBQ=;
        b=ati7ph1GhSLKHoUv0R1K5Sd2euWkpbbfh70rL/Vi+kI1AlwhEfmg80OhBuKm9WpA/L
         iQZshkhBp77PNLAVf1joKKobGHV6VIAk94Y7/ZNCxCLMMjOoOiDJkX3tHMdKiYMMRoZo
         EtRFZ5kKunwXuCqo6mJZ8bgR6ZHJi0VUmTUaL6z2NBdSTaS5MvDvukfma+XQGaciEucX
         OiReor/wfJOF9syEXaESVQ1UonxECFvpwU3iPq8/jDNQZ+9+vEGWcQHEueCm0G/hSILd
         KPtVteRdWHpKQErYqYOLavsQWUvVMwQJUZtlOefG0342/WH6NykbZXrv/C/gYgYdo5hm
         6CnQ==
X-Forwarded-Encrypted: i=1; AL+hErHPCWu+KJkXljZMiVEp6TWzLRcZLp9KRtdgcu1ng/FbEhcy0+gR1BMEgba/PTu9B5IreXIlxh8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfVQjStAmgIgOwL7db0ZstCqwStPTMHZ0a0pPIPztXiPspIu+D
	yd1lp/djzSKLDiX87EtKKRV5z1FjkfPrHY27PhIPaazqPXD8SUul4OtE40a4j6spKJbz8cwThR7
	eCn3wB2YesLUF6bPXdwtsXd8KLq0vxJU7Rja5x1MD+qnAPf/u4/bJwNdAN3U=
X-Gm-Gg: AZFdTZfFFx01PuWT4mUuz9bJQNQ9tE7XFMy1/h1MJ3kYeUPP8R/83VFahytlsTKLHIG
	vdC66EPj8UGIEGu+ZJUuiJlhUDD01fjHV+cuDXb4LNF8DU6cXNADR742RsDXvmnvP7JfQ7olZVr
	V1455p95I6YmnzsdAsA/4/F8uAOnnn76yRWaL+hUuLYSLS9q0notEgll3+/vChLSzGR3WAluNLB
	5aJpblJU82RRzMDzNCQJt8UDwDa+FKxjn5ofdfRVUoOutGV+fmDZk3k452p2ibWLspIba0I6EQ2
	jYKVy5lkhUu4Te0VFBINiN/P16Hj8V3RyS98He9Hjh6Bkir7BmYugMkOT7czv/GUlQcKlq87JVQ
	f5LE/UmLJfyInZyoBMWD8hw1RXITu/iLxjhb06OxJGS7Jh1I9YK7sVwdO/WDgf/1qXxkhUV3Lfh
	l0
X-Received: by 2002:a17:90b:2ec4:b0:3ac:c005:cf07 with SMTP id 98e67ed59e1d1-3b86f35a6afmr3561760a91.42.1796844319428;
        Wed, 09 Dec 2026 11:25:19 -0800 (PST)
X-Received: by 2002:a17:90b:2ec4:b0:3ac:c005:cf07 with SMTP id 98e67ed59e1d1-3b86f35a6afmr3561720a91.42.1796844318829;
        Wed, 09 Dec 2026 11:25:18 -0800 (PST)
Received: from hu-mojha-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d40b83esm483569a91.11.2026.12.09.11.25.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:25:18 -0800 (PST)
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
Subject: [PATCH v4 1/9] firmware: qcom: pas: add qcom_pas_context_init() for pre-allocated context
Date: Thu, 10 Dec 2026 00:54:43 +0530
Message-ID: <20261209192451.2978605-2-mukesh.ojha@oss.qualcomm.com>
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
X-Proofpoint-GUID: YoJ9lTs_k_oE98Iu50IXscUOE6GsneWn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX9H2a4mHsHXi9
 EwaPbOl4zQB67ow7KYpq2j54xrKcrEor6K5NeUZVA0jFsP+v9WVSSc0HtLzgF8p5tF+yudPFdcI
 RGOqXr4FakT6N9ei37wbIAh2bn/SdLu9sDoeBXzRp78tIpKjy5CnXZOhZ2+e7LGZay709N8PscO
 +rIvjt17XNnbnePYKXtfSk9vHMd8gVaKJR52mGwwD7QgAfyxbXMK4ThUTQ7JohF1D6S+WcAJT5n
 wQ9UkRkqc0IEi6mBZMd7mFBgHTvZs5HpBnJIqT0VqaWdSDcH9oqhuZy/dbbYabcxVQv5j/Dj9IN
 Y3uqbZWGB1z6LGDLtxt3GwtjHg4cl2V5z1Ao0K8P0r4KqQT+ZTORuCkcsGAA8PfVJ0L1O7ez8se
 JAKG3F4j0lyKX9HA4hTdQOA1EOFH+M9Yf4mfDRa6ulaDftfa+/cl24hy9yVS22fJHgmOgyQMIAf
 MomrN3y4EBugH1NRH8A==
X-Proofpoint-ORIG-GUID: YoJ9lTs_k_oE98Iu50IXscUOE6GsneWn
X-Authority-Analysis: v=2.4 cv=GZSCDgXL c=1 sm=1 tr=0 ts=6b19ab20 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=ee_2aqc6AAAA:8
 a=EUspDBNiAAAA:8 a=A8JJMgtFIkyHT4jqAlUA:9 a=iS9zxrgQBfv6-_F4QbHw:22
 a=VOpmJXOdbJOWo2YY3GeN:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfXwLxcuoCLorxX
 G0nKcn7hjuqHrqtMcX0qwfMqt5SNVKkW6IlQGjo8Kl2CjVWKUiElui1MLGx6LpsVmoKqMjdCwaF
 lqbFrej8CoCkygmlyTnZZI+HfcHvvDY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 malwarescore=0 spamscore=0
 clxscore=1015 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090073

devm_qcom_pas_context_alloc() allocates and initializes a struct
qcom_pas_context using devres.  Several callers, however, either live
entirely on the stack (short-lived helper functions) or embed the
context in a larger structure that is already managed by other means.
Forcing those callers through the devm allocation path is wasteful and,
in the case of functions called on every power cycle, causes a devres
entry to accumulate on every invocation.

Add qcom_pas_context_init() that initializes a caller-supplied struct
qcom_pas_context in place using memset + field assignment, with no
allocation at all.  Rework devm_qcom_pas_context_alloc() to delegate
to qcom_pas_context_init() after the kzalloc, so both helpers share
the same initialization logic.

Update the kernel-doc for qcom_mdt_pas_load() to reflect that the PAS
context may now be initialized by either qcom_pas_context_init() or
devm_qcom_pas_context_alloc().

Signed-off-by: Alex Elder <elder@riscstar.com>
Signed-off-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
---
 drivers/firmware/qcom/qcom_pas.c       | 26 ++++++++++++++++++++++----
 drivers/soc/qcom/mdt_loader.c          |  4 ++--
 include/linux/firmware/qcom/qcom_pas.h |  2 ++
 3 files changed, 26 insertions(+), 6 deletions(-)

diff --git a/drivers/firmware/qcom/qcom_pas.c b/drivers/firmware/qcom/qcom_pas.c
index 567b8e64ffd6..7fb3eae7cedd 100644
--- a/drivers/firmware/qcom/qcom_pas.c
+++ b/drivers/firmware/qcom/qcom_pas.c
@@ -14,6 +14,27 @@
 
 static struct qcom_pas_ops *ops_ptr;
 
+/**
+ * qcom_pas_context_init() - Initialize a peripheral authentication service
+ *			     context for a given peripheral
+ *
+ * @ctx:	  Caller-provided PAS context to initialize
+ * @dev:	  PAS firmware device
+ * @pas_id:	  peripheral authentication service id
+ * @mem_phys:	  Subsystem reserve memory start address
+ * @mem_size:	  Subsystem reserve memory size
+ */
+void qcom_pas_context_init(struct qcom_pas_context *ctx, struct device *dev,
+			   u32 pas_id, phys_addr_t mem_phys, size_t mem_size)
+{
+	memset(ctx, 0, sizeof(*ctx));
+	ctx->dev = dev;
+	ctx->pas_id = pas_id;
+	ctx->mem_phys = mem_phys;
+	ctx->mem_size = mem_size;
+}
+EXPORT_SYMBOL_GPL(qcom_pas_context_init);
+
 /**
  * devm_qcom_pas_context_alloc() - Allocate peripheral authentication service
  *				   context for a given peripheral
@@ -39,10 +60,7 @@ struct qcom_pas_context *devm_qcom_pas_context_alloc(struct device *dev,
 	if (!ctx)
 		return ERR_PTR(-ENOMEM);
 
-	ctx->dev = dev;
-	ctx->pas_id = pas_id;
-	ctx->mem_phys = mem_phys;
-	ctx->mem_size = mem_size;
+	qcom_pas_context_init(ctx, dev, pas_id, mem_phys, mem_size);
 
 	return ctx;
 }
diff --git a/drivers/soc/qcom/mdt_loader.c b/drivers/soc/qcom/mdt_loader.c
index 0d55e9e0af3f..c6ec67e1da09 100644
--- a/drivers/soc/qcom/mdt_loader.c
+++ b/drivers/soc/qcom/mdt_loader.c
@@ -476,8 +476,8 @@ EXPORT_SYMBOL_GPL(qcom_mdt_load);
  * firmware segments (e.g., .bXX files). Authentication of the segments done
  * by a separate call.
  *
- * The PAS context must be initialized using devm_qcom_pas_context_alloc()
- * prior to invoking this function.
+ * The PAS context must be initialized using qcom_pas_context_init() or
+ * devm_qcom_pas_context_alloc() prior to invoking this function.
  *
  * @ctx:        Pointer to the PAS (Peripheral Authentication Service) context
  * @fw:         Firmware object representing the .mdt file
diff --git a/include/linux/firmware/qcom/qcom_pas.h b/include/linux/firmware/qcom/qcom_pas.h
index 6a5a3860f174..d80aa2b43def 100644
--- a/include/linux/firmware/qcom/qcom_pas.h
+++ b/include/linux/firmware/qcom/qcom_pas.h
@@ -36,6 +36,8 @@ static inline void __iomem *qcom_pas_ctx_map(struct qcom_pas_context *ctx)
 }
 
 bool qcom_pas_is_available(void);
+void qcom_pas_context_init(struct qcom_pas_context *ctx, struct device *dev,
+			   u32 pas_id, phys_addr_t mem_phys, size_t mem_size);
 struct qcom_pas_context *devm_qcom_pas_context_alloc(struct device *dev,
 						     u32 pas_id,
 						     phys_addr_t mem_phys,
-- 
2.56.1

