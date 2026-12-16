Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423993;
	b=nBuxvBk5PioVemO0VSRJle6QCrSutVgKTYxC0wY3fWIUGBaFP9Jgil41fXm3SU6XqblB
	 qPfp2RNhKYyllVHDTgEiiVnRdJKqie6iLICNuxGGG2NlXyUUIyE+R+ligsBJtPxZPhFYV
	 Fm9alSaPBMFqjHuscdDOibXlmbIwvNl04DQgaUoaz/14u9CAyk50la1R08NDWJ6ehvFMW
	 Jfu+t1N8OlOXXQWNEcQauojGIlH2/xXHfN5w7YXtrlxYyQQ48VzUIHehns0hYZoCXbJoB
	 vnftpgHRB8DBl75RP3aHwHiWS54YgcPJAiDd9VHxPfH+NddXFB2xbSfMxepEyePiyDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423993;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=XAfYPKB8WGuiUzm+MEROZGxrNhlP6ABPiVA2+fwSdfI=;
	b=Z12BoD5zDatEPhqPpf16ky2Sm1kb0BA1G39kUpDoXGR4pOtC32SDxgCR8BJMLUtmRwCV
	 xf0XvM0WmOyjL/cJ+5L9REKRUXMEi/+pNzMjXnc9hw1+nGaL/TkbwvZay/PxxenXAu5hk
	 bqijvudCj1fdhY6IfCPuhHrRfNmK7WqUVc+jfTFKxf2iG0qxuwDLhuAowGnWh7g2E/UjF
	 h4ruclzOLSp93qXo8hV4zMGi20usC5RdLOrJOWhzvbe6XKShL2rHPTkaHhV8nAH6Ugvon
	 0PBQyV1SmsaboNIWbsKpe8YwGZQ2G5dMMRP8Ms/Fm5o9OrJpZewzgkaU/af7q8AAsZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HubM43qz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fvvK7oDU;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAC7E606A322
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 12:26:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAC7E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HubM43qz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fvvK7oDU
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbE7b3909878
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 12:26:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XAfYPKB8WGuiUzm+MEROZGxrNhlP6ABPiVA2+fwSdfI=; b=HubM43qz/gSj4a25
	NCdvjXyYfhYFdHFhNMcutRLXLoxXlnx+GmU3wpMnzLCTdKxh2zPk6tqJvzx12Gwb
	fX+LuK6+kkLf9GAnypI7bqcs5SjhhkK6ymR36zQlUlCtXNiAWcXPZKL9wb2TfDXY
	vpS+/qjWBlInE0sxHhKmjFGkuSw4eK148yf8qn9YgMaeWEN9N+m31bmWlcybL2+f
	wmoP9kdSuXYenZN4oTXy4p4qN2uLFJPBISyPuqbnRY76YR4Wzp+NhRxaeb+YLy1S
	L5u3O6OG9+xzM/46ik9NOIBIA6OJApRl4oOtsjdA3P+u38ajEOlkc+IQGNoO8RtD
	DtRSmA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkgmh2p8u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 12:26:32 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b3fd219d07so1898907a91.3
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 04:26:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797423992; x=1798028792; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XAfYPKB8WGuiUzm+MEROZGxrNhlP6ABPiVA2+fwSdfI=;
        b=fvvK7oDUyDnxgmQ18u7U/TiMAyZCO8d+DKytswbb8zsfOFa3DMejOX5zc6ecIXkfmz
         XZJCqLYVysSvnPTPVM8yLRkckC1Pl2IH/XfC+b+v8qrsG9WvReFw+6t+jgSrJe3G651s
         FjIlBlWcWVk4Xm5YPPmYk40uTIl+J9uiZNOFo3CLzOvvOaZGj6WNeX59kdEsAbrvt1MT
         ZVuM+aeMEpWSplslXO35xt1RLJuJ46XWLp5AYUXi9BNUUJVgKt7FgVSxhbxIZQvbHVqw
         YZEcgEpbgxB68jVOsQP29//GWPCr3hfvrTO8R2kx0HsQvhnwMxmx4AaCL8DH7rOpxJSZ
         aE8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423992; x=1798028792;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XAfYPKB8WGuiUzm+MEROZGxrNhlP6ABPiVA2+fwSdfI=;
        b=O26QqlApb9+M30OWm1TvLXU90PpQ0IIwX3rr+cbn90wa66rOKwwvKJSgB8WU35OdZZ
         N5myR8j4aj6CL2AIa4DuJXQlDUvV2RLb93QaZIjZ5DanSrIFU1junyRyJSpZRnJ0WKbu
         FaQ1GLv9DxfkbOEWcIFAbsO+IeuoJo1i8A4wB6pqOaYoaRxTanZfibUkNwWQrLqNtjV2
         v2UnL/8YWNBQ5iS28d/YjgQAOilItOcRNiLWES5b3xMnZyX7V4X5Ec//EtEIqpvjapA0
         DnEFnkuBhX3MI6qBJIS03564nMCK5YZ/cH7njwQEaQMGAGORbMWiKFKUBrG0lMI+ZQgF
         BrSQ==
X-Forwarded-Encrypted: i=1; AL+hErHTo3sGzDl+O58iYXqJn7+1CLk+WFUfDg1bMNmeJck6rQ9KjgnshSHC4swQ5l3MQXyV7+jQ810=@vger.kernel.org
X-Gm-Message-State: AB4q+uF0BCowUAyba55XrXHJ0nsrRa2sh+EpYxDQ0EhKMnHw0YVHSTYY
	SAURAnQf6EvPiZ9++0Dnlz6W6zB4RfBp2w1Sa/irLxBxRrGcPPGMMuz7qkZSCK/425OAC8cnUyC
	1QRQLe79hlqd65kXbUsv/XUziBVdLm5YzCD/XIu2EVXXvOhBrh/1wpEAzUmo=
X-Gm-Gg: AZFdTZf5eJa8GjfQFMwGVQPB5hxXrBmccjVt6wNjEW/JUcHsDky10cSq0M6oDW0jU9Z
	V7/MLBwOGcgob5vM2M2V8uZY9ZWhQrU0BzclxDvsL1RWNN7z33aIgYxBw3Ufd2yWwRLq0KyDYy+
	kwtaZdLtEbKV742dpUU1OSiSDgfCkngufaSKKqgrKiXzEQGhipjWqMHV/j+qLZzoiLqzUaIEZAu
	7BfSyQA+ah9GL56gnrEaPlPLsm9WcG/yYxPIHsspiHxJDKHEUyu5X8fTLhgA4nqLY5gf3RX8+Yg
	LM6gqZfhkbq31IMoKuDm1Oyaq3Nkx7hZAc9E3co6/QxLx8RvGKPkBmHjTcgUyy36pRmv8PkJQ6M
	SvhMlVWnvx5mn6gGUKsr3wbNxIqnlaQWRmQ1l+m27bPDMjKF9T8E/X+nEpINb7ArpDe1ZUeiEmM
	F6EORS2IvPT4dwftc=
X-Received: by 2002:a17:90b:1f8d:b0:3b0:a37a:230a with SMTP id 98e67ed59e1d1-3b94607909amr2244303a91.25.1797423991342;
        Wed, 16 Dec 2026 04:26:31 -0800 (PST)
X-Received: by 2002:a17:90b:1f8d:b0:3b0:a37a:230a with SMTP id 98e67ed59e1d1-3b94607909amr2244256a91.25.1797423990599;
        Wed, 16 Dec 2026 04:26:30 -0800 (PST)
Received: from hu-imrashai-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b935319f81sm10253467a91.16.2026.12.16.04.26.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:26:30 -0800 (PST)
From: Imran Shaik <imran.shaik@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 17:55:42 +0530
Subject: [PATCH v3 07/10] arm64: dts: qcom: monaco: Add support for TSCSS
 node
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
Message-Id: <20261216-tscss-v3-7-28cc093b4321@oss.qualcomm.com>
References: <20261216-tscss-v3-0-28cc093b4321@oss.qualcomm.com>
In-Reply-To: <20261216-tscss-v3-0-28cc093b4321@oss.qualcomm.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Eric Dumazet <edumazet@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Eric Dumazet <edumazet@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Imran Shaik <imran.shaik@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-GUID: _Fm9M4WH-RyhA_bEiNeOTC8pLgrHCyiJ
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b228378 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=03a50ROZyo0H9j-jB2QA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: _Fm9M4WH-RyhA_bEiNeOTC8pLgrHCyiJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX7StaYIm1KCFL
 P1MbkrTqVkzc/eV+6qh4jC5C+oUYrIEuxB2K/5Tmrpz7ZSq2KIi1DiFULbbQvO3nqqcZYafPUzv
 GcntjcvH+eU+K4EDH15ZuDMwcY+qWLg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX2mGVa2Mp/crO
 QBXSn14T2JW7CJsl0Rr6/xpPCyEIxtzsak1Xvf7iLu51f5Mo0S6b2Cq6d6e1MMK4wwvUs1iTjEF
 wLyFSDNdsimMPwE7keloDZZsBnGRmheqvCBUl4WcprgenWxswiv1u06XFb3ObZie0/OJnFNs6lq
 XhP++BmvhyxXTX1fLZ+owkq4c5xxLFI5CbmZB6ZUDyVVDJJvGKewQIsz9kZxPsOysGgXmeeL5pU
 egeMqbnEK5K/aS0slRE23zAvcnfuY1TbQxN0uh8BqhFXrOowZqs77Oc+ZvpXwzhoJvVCCCpFxUG
 G+pkEWgAK9kheb2nwJRFvWIQDvjT4gf39hoIVD6gBRf9DF40Op3lm0C4VSHrWMPTOGdD55Uh/e2
 HNfQyOUsgeUT8tDPvo4yp9mp02G7tbeo44xidxMV8+TpNGrhX9oZqn5TXLpyzFtPyHsrod06ktX
 2zJ+DnSQXBeETVrwr4w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 adultscore=0 priorityscore=1501 phishscore=0
 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160049

Add Timestamp Counter Subsystem (TSCSS) node support on Qualcomm Monaco
SoCs.

Signed-off-by: Imran Shaik <imran.shaik@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/monaco.dtsi | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/monaco.dtsi b/arch/arm64/boot/dts/qcom/monaco.dtsi
index a4943cbcc96c..c3ccbeb769c5 100644
--- a/arch/arm64/boot/dts/qcom/monaco.dtsi
+++ b/arch/arm64/boot/dts/qcom/monaco.dtsi
@@ -2684,6 +2684,19 @@ pcie1_phy: phy@1c14000 {
 			status = "disabled";
 		};
 
+		ptp@1c80000 {
+			compatible = "qcom,qcs8300-tscss", "qcom,sa8775p-tscss";
+			reg = <0x0 0x01c80000 0x0 0x2000>,
+			      <0x0 0x01c90000 0x0 0x10000>;
+			reg-names = "tsc", "etu";
+			clocks = <&gcc GCC_TSCSS_AHB_CLK>,
+				 <&gcc GCC_TSCSS_GLOBAL_CNTR_CLK>,
+				 <&gcc GCC_TSCSS_ETU_CLK>;
+			clock-names = "ahb", "cntr", "etu";
+			assigned-clocks = <&gcc GCC_TSCSS_GLOBAL_CNTR_CLK>;
+			assigned-clock-rates = <15625000>;
+		};
+
 		ufs_mem_hc: ufs@1d84000 {
 			compatible = "qcom,qcs8300-ufshc", "qcom,ufshc", "jedec,ufs-2.0";
 			reg = <0x0 0x01d84000 0x0 0x3000>;

-- 
2.34.1

