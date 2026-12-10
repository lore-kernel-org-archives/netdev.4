Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919612;
	b=l0ulhT2GCGysnfN6XPJgJHeCa9e4QR710ef8tVshK5BPRQ89j8u5s39Ajy2M8WiYjy2K
	 bfHtpU+fbjgmdzCkER32qGxu30t+joDb3GNK9vyZn40m0065Uyj8panjek3zS5wzRep94
	 Ge1vmv5NVHpAVofLm4wcFzuGyluPc0mjqTOPSMPn7G77ctcpmC9zqQLueH1Jdnu5p0IVq
	 Xenv/B/r+Q/GGzsdzuzBu0xO7uePWvJGPxvA7GJa8Yes7hWyCH7+ou2VkC9VRzaB19Zdh
	 O2IQ/ZmUhnnWKTef+z8+OvGq2R92Uf9BsLZIaci9P8T13eIIkE44oJXOpp/GPUFeVOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919612;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BkgxRUgJKH2WE6sKHCkvQRs8yBbPJrBG1whZadU5aMQ=;
	b=lNDZbSlhuhBPWU5hqsww8WyocHD5IohedoKpDwxHmnN1Nc1JCNgry0E3+N1AzgA2XBZI
	 5gtaYPtsKCh74Lb2+5VhcXoR4MZG8bylN7TJ4Z88EMu7mehtb4RTVf5Vtl5XoSPoT4SGH
	 ZXckPdR2ehHLGIt2yPeQPUHb0HSRl0XMWzQNvAGW9wmitHuRPCxcewPlVjf+DFYvXiHcQ
	 rr0rxaQjbnGk/5o9wgGlkZxexA84Sj5gtqebZgal13cFfzajR4s+bwHTNbQtI5FW0jRtQ
	 /Pa19mPt9Y1Ev2nO7nUxsVZOCyXpD1WGERxuJv6QZDlynOxjb2TvxR7PEzkz3HvnTDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aTAfLnQX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b+G4ryvc;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACA84606A334
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 16:20:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACA84606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aTAfLnQX;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b+G4ryvc
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAFweqO2667640
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 16:20:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=BkgxRUgJKH2WE6sKHCkvQRs8yBbPJrBG1wh
	ZadU5aMQ=; b=aTAfLnQXEsIwR8ccdk7JEqNs3Q6V3VpV/yvniXa+imrgzxlET6n
	5h+zH0CjhOxk1axIQRMSjVge0ecr8g3KbYNTcFDCIxvPMKjUId9xG1hBGdHzEG9b
	8UFBDhz/qTVG3QuFHAtzyCcIgG8Z4ul7m94lKhRo1WL0jd7dUm9RkDfS1KXdrKg/
	BQTvH8HOdIZluywagkc4w4YPFSB7LmcTN7Vnq5aU2Zt7zwnE7oc3pNDHcFZkvUeF
	etk51/mkiWkHhIxyXGxXwPrmkRWJ+MIGaw5epLzEx+zvLUUQRAeqGNa7wNwdEK8U
	1Yl71OkXpGoznDmhDcE5ZSTOtsVOeEH0uaA==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jft7s1h92-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 16:20:11 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7db29d66e9eso7453137.3
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 08:20:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796919610; x=1797524410; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BkgxRUgJKH2WE6sKHCkvQRs8yBbPJrBG1whZadU5aMQ=;
        b=b+G4ryvc7hT55tmt8Oo98qyOOvV7YKFZMkOa4SoejUVV+IRJl8bUgahpwluzk660bA
         gn10xxoUvDqFX+U27YyulqsB75ba2G9DZLBdubbyELeOP7AlNKOGhw6dVfL1A+mrJS9n
         GdytA0y/1Hja0YGRbU/OyFB9QOxXE5rMlDdX2VVMP7NOmH6lIfKuj/s+Ib4T3vmf1nYs
         0XZ0HylQNI5kdH6bezcKRK9C9kEUNekqC5aQwmiQioiyr/tiicpF7smJYovqebYPFbl3
         MD9UrBIVhf0/qhOPRLQaO0oXavDvUktWmssa9xghc2riePqD54+EdPFxJKXjft3e3/xm
         lDDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919610; x=1797524410;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BkgxRUgJKH2WE6sKHCkvQRs8yBbPJrBG1whZadU5aMQ=;
        b=gbw7G9Tc6ZIKMORbKTfv5xHX6mut/nhlt4BDO+XDDB6lDBPbqV7f7XL8PddIXKva8p
         51a8ikGqgAxkiWNZ448V/Y4i1BKxpZRZb3PlFDZf06GNzD9Wv6pzLaHejABorBtDao0i
         OE+YR3ERdhMYKpIJcbdoQ+ruoIT1DdeGaT5G6l8moQzsWlcxVrYzyymwp10sD89KhHFA
         bQnGUliDOfL3OVEiWv//D2aEFb+I0mN+x/YDisXY6/ACno/ifSqBYJVVMiKDXyfm6/Jf
         z2dZGhUzVoNgDudyaG1hkaS+UBxzkxWgwesKU0CwPdX4J7A9WCpzMoysZBgCzFjvSiI4
         +eyA==
X-Forwarded-Encrypted: i=1; AL+hErFFXZ9wn3t4Uf8Ufy+PTE1TexutkOrblFO/Eq3LPoKJt21njgl8gvucUyI/hPQrMylAQp8EUyU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHtrtMH53YwQ/DzTmtSeyR2SW6Lw1vvMnJPPtC/EGvUiZTAssGW
	U4bHH+HfKMvR6LYPDi2ty8JSo4bwirWf4PLRLRGpPx3wI9whZcMDtPENRyIOg/Faonn5txQjw1B
	kBG2yn+jgDmDF+WEG45R4mkbX9ahye54KPErUw0Zlrg+pSEmyk3OM4oCM6k39rbTYt4uL/u5L
X-Gm-Gg: AZFdTZdbvFCQVbKSxoegc+V+RKDudPhEwVOt/Gb2QFfLy9McQP8zat54cW+86rqGieW
	S361tnOksvgejtz+uXycQAFt4elZMd3WBk168nBd5WfX98hOgwkx+5fAyOzXnGBAyGlvNmLM9w9
	mli7TdwTuBx9CJeWvGqmN4yX5xia1UXmusI5Eo7u4XHHB2FZ/nn+lifGmobvg+cB/TmAQeeCMFa
	30zhGrx+VcbCDIAmnLkENgzCbo3X961/go9f4DmfIIFYip5lES+7yqQ7SrTqPwHAgJWEYzWNswS
	ts3omE1IswOmmDTw21HAFvdfoyFz+CEWeUzo6hMvIn+qE3rtOIofrZ3SqN7uu2DhReuIDb+uz6g
	UUP7uMSddLgdKOYEo7Mv9q7DB0WLGGHp0/ORzNvL5+LvspLjSnI5QOYrVy0ZD4rzCREBS1veVa2
	HRm7lCcF2833Md
X-Received: by 2002:a05:6102:6f09:b0:7db:38e7:a6f2 with SMTP id ada2fe7eead31-7db48ae3123mr2903975137.1.1796919609776;
        Thu, 10 Dec 2026 08:20:09 -0800 (PST)
X-Received: by 2002:a05:6102:6f09:b0:7db:38e7:a6f2 with SMTP id ada2fe7eead31-7db48ae3123mr2903957137.1.1796919609226;
        Thu, 10 Dec 2026 08:20:09 -0800 (PST)
Received: from hu-yabdulra-ams.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0291f151fsm14497640f8f.39.2026.12.10.08.20.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:20:08 -0800 (PST)
From: Youssef Samir <youssef.abdulrahman@oss.qualcomm.com>
To: mani@kernel.org, davem@davemloft.net, edumazet@google.com, kuba@kernel.org,
        pabeni@redhat.com, horms@kernel.org, willemb@google.com
Cc: linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org,
        stable@vger.kernel.org
Subject: [PATCH] net: qrtr: ns: Increase the maximum lookup count
Date: Thu, 10 Dec 2026 17:20:07 +0100
Message-ID: <20261210162007.2679571-1-youssef.abdulrahman@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2NCBTYWx0ZWRfXwelXlOtsrjnT
 gmlBMhr2kxHJbXdjXMevZwPQqjX4KJlrDuwe4BBgvP0hE0vfXC+BbOiZzHpmU747owDlxO6d/dy
 gIZ6u5ggsfUH5eJzAeemA2o3VU6m76+p8E86abdUxznOXh2xKSXTMoyl5C+EFiOigEVeqwm84Kw
 QzNwYcM1mKKtXh/AyMT5TWlmU/y6Eb8tGbTD/fjK8yBly1m2ToboOqOE0mc5FzygXKLssqbc0KR
 +uPqkuOFUgmX5gs5hBIOfrsBvkfe0R2+NyB5s8q1uXH6+dB9HPzT1nE7DgXh9xqNOG2J/LLtIUM
 7PMilSMf5hue/Pmiarnn7XFyBxBH4aC5Mq3sR1VosxfvuDjkuxk8+XjvIi4eRXICPhkViExtGGO
 MP7D0VEFZ5zcy3ifwAUD/f35gscRFcm6wbIjSPggySz4Z+ry9sBBfHbI/dR2Srv83Fu2nLB90nD
 pNanXciHCSgyBKTW+JA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2NCBTYWx0ZWRfXwT523MNzftrV
 KrYQSsyviSaWx3FBf7fzq6HFzBWcrES7qiwiCUJRuAi2kNQnW1kQ4sC/4h8bQKOpu3cbXotWM8t
 kIvqK0gabSK2UT+73vHgF+Vc3lMe2eM=
X-Proofpoint-ORIG-GUID: EsRRvi12wqYSVVTpbhV1xF2UtvD-qIWV
X-Authority-Analysis: v=2.4 cv=FuaQbGrq c=1 sm=1 tr=0 ts=6b1ad13b cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=lEZcicUrnMNybyKWiBAA:9 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-GUID: EsRRvi12wqYSVVTpbhV1xF2UtvD-qIWV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 malwarescore=0 clxscore=1011 phishscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100064

The current maximum lookups of 128 is not enough for large QAIC deployments
that can have 384 concurrent lookups done by the userspace to look for the
advertised services on each node. Increase the limit to 512.

Fixes: 7fc1c937b6b3 ("net: qrtr: ns: Raise lookup limit to 128")
Cc: stable@vger.kernel.org
Signed-off-by: Youssef Samir <youssef.abdulrahman@oss.qualcomm.com>
---
 net/qrtr/ns.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/qrtr/ns.c b/net/qrtr/ns.c
index 8209573221a5..3bac0e569612 100644
--- a/net/qrtr/ns.c
+++ b/net/qrtr/ns.c
@@ -78,7 +78,7 @@ struct qrtr_node {
  */
 #define QRTR_NS_MAX_NODES   512
 #define QRTR_NS_MAX_SERVERS 256
-#define QRTR_NS_MAX_LOOKUPS 128
+#define QRTR_NS_MAX_LOOKUPS 512
 
 static u16 node_count;
 
-- 
2.43.0

