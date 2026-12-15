Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332171;
	b=EeBz44j+QOc51a8+fBnIbePMarow33l0Xd0wELzsPzNcKn3FWqW6ujsO5K8Ai8px8AWD
	 PX0u3bcvdD1lMyrG1U3ug/yknv7HWAYI78vKhUqe+YnyX3/NmdlakmZVmuk5yAFSnFo1e
	 TyGdvDFMCCR9MZsoBZbDkuOCRrXBgqAjPdoEmExGuvd4Xni+iZdPPHSWecA1udFpRapFu
	 qtR61ohMg7fREw9Eht6Qo87Ieuk496rJemNGdiAikY7v3S7tem2sAndNeceDJ+ytuiYwg
	 sPee7AmswV2NAthg86D6qP+YMcJ0YhYvYXE5y/1+02CxUU63/Bx0PZmuvE6X/eL7iyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332171;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=V7Qx3H7zv47EHb3ThmlFVfPlQc8U+/z3kb4RVtJ+YXc=;
	b=5asTLjRn0Ie2Hzk6LwNoHtoN/HDw2BggMyIbcpNARFMLo936GJg3TQKCQ9UQpTNGccES
	 qapBakacpJ2FhddyG6wL3K+ryHeYEZyU7nKQnHbmh/MJEABXttM8U1kO4d+VYfgdQO0Hs
	 2/xLXgQK9eAWnbHqI/SFtHx72DV2cusep9VFIN6h2rCDc7WpsY3VuUJZCVztROnjKPU0X
	 dJrOb6zSGN4tejTc98MQq5szDIJYkQkLFcKcflNWYF0lUzlfwLHUOmRUyZ3JfDBEm89BW
	 FhilsIFAWUTTNX05NHrpMEhWPkAWTyHGVpYEmtYjX8sTGvdFohHSQP576P3MXb0KfEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pqX+odEM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C7VgWnJU;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1E9B606A321
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 10:56:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1E9B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pqX+odEM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C7VgWnJU
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9ARab3215753
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 10:56:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	V7Qx3H7zv47EHb3ThmlFVfPlQc8U+/z3kb4RVtJ+YXc=; b=pqX+odEMewbFhP4o
	uD7NXmEt/5SBgDR/JkJOa2Jl709JPhS8FRLNX18/JreQU3cF4fd25v/pp7yoqN5y
	2dYPN9ZTxJnJPOzaEFdCBoyPd2trtHxEelDyDOa+9xGXwfh5sdqJ+o9ia78lrTcB
	5mTOhhY/QNInMuHMmK8/HV+UfDCjiCVrnLIZWmaTK9wgNobpJEfMbyugnIgUJC3n
	0c7WE+BF3RCl0vfl1NMpwBzzaGtJzZsCcIqsI81H11NvnZT2R1oG7QuMAWBjK3fD
	e7WiPPE9ZXQ0aqcU4Xqgem06Q8UKuz9H80D/T4e3HJbjgaf0TeAJkI2prFOtOK7v
	skxtlQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gtwnf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 10:56:10 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94b17eb5792so18102285a.2
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 02:56:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797332169; x=1797936969; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V7Qx3H7zv47EHb3ThmlFVfPlQc8U+/z3kb4RVtJ+YXc=;
        b=C7VgWnJUhjcY/FyGWk3yvDh3/c6Ktv83KvQf8SJx1I1TVMAs4wj3qJYOUEY0qxosuF
         bFbS+86uIIE/p+Cjfndmssnh7DBUFglIM7xOiRObS+X9PT6Lf8ZnwtGxhyLD1SII/aM2
         A2SEV3mcWzyIbctrFZxoh/Soo84IIegkmuzbfLaQNdJNogp/jkxeAfJCkY2cj36BUS1b
         q9SUxs+O2MLO3WKs9LG22MN/iulO9MpoJ9lltDtYK9hxFRpLB/nw/x6Gkni1LKTDoXep
         z+CzRLgL6TqvuFPPAJyasmd7PE+z5q+naZTugPKS8Rs5xZPvGmNvJC6dnHRoa7zrH1U8
         KLjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332169; x=1797936969;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V7Qx3H7zv47EHb3ThmlFVfPlQc8U+/z3kb4RVtJ+YXc=;
        b=R0kFdt56vvGkSakUxV+zOns6UPrrv7Uoc+GnKL92rRsTy7QTfrItF+uqRLKuQXzmmx
         gmVq+ht4XkYacTZnB+oRU6xEPLnAf2XKwWtxIHmz/mWKFo/pEwJ+C6ACfaEE/bMQYO+h
         F2VPQ5RsQ29zibV2PXsoRxpVq7IVsbYn5ZBDlGpiKBOiA/bigG47BXgru+dxtxZbSLT9
         LasrNch6ANrahvvQbNIIj7Z8cYNJ0deVexHzFJ0rNugUVbHHnwbEUt4AXzWdGjZhX1A7
         rBWkGnEx75asBfaaPgeGU9fqPO8JhLT14FSDL4a+vqmD0Z1WctiJnpE623fyZCPzrb/r
         550Q==
X-Forwarded-Encrypted: i=1; AL+hErHCuMNaBXNwvFOXaMbz13toAKwYxWJC80E6KhwKe7gbw7w/W45uMYjKPcrtavZ8jffQNOGZZXc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Lfr90vMEpglFqU1ih6RQ3xES4zhsJiaPjAoFyaA2cBajNAmvZ
	UdxHD6DteL9URhT0yNsgzZQil7IPF6RGLtaEpv4iVpmiHC9oqM3fVtreGOZvfvE3cgEfVDCYhk2
	EIeak5FuvLWoyH4uOuIN8Ne1WPgMR/bhiQGBMAaJbG2YnFihygB//QKDajN4iMrHHKGg=
X-Gm-Gg: AZFdTZc49QS0MhQJs8zgDh84KhqYGRtZ/1XshetWi0r9hy1hOGQtheBFFLJCjGZRFzO
	gj29K0pykuPr889KBvbxR0c8643+mzdfV75P2LagVtLx+/dPsFtHcrgtk6KPWv0DufG4KcBARPh
	qgnZiGJq/lotObnJBO7sDaCSFt7+Ydzq8Li00bU4dj+wN91E4a5jw6o8PnRqFwM9naRzjcsSItr
	nK79pcMscC/S76MFK7MYAcG4iY1FTkdgd3MEr4pH5pHFJ15h+bJ2sJ8DDW1KbMh5XT1Ig8g36HB
	qBfCorkERvlKndCs/qzu7HB1LUrUT9tPWDAk8husz1SNZ7/Q9sgToMzRXAdqdtfjsObfMC6jlp5
	B/O7uZU878ZMZ08rpLGg6WaolFROpM2ZImjHmEyEbVHvOXv7S19lDEVn/HDLYoNHDURibatY=
X-Received: by 2002:a05:620a:2e3:b0:94a:3a7c:f21d with SMTP id af79cd13be357-94aef1bfbd3mr2249344785a.1.1797332169115;
        Tue, 15 Dec 2026 02:56:09 -0800 (PST)
X-Received: by 2002:a05:620a:2e3:b0:94a:3a7c:f21d with SMTP id af79cd13be357-94aef1bfbd3mr2249342485a.1.1797332168692;
        Tue, 15 Dec 2026 02:56:08 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b28470sm557320a12.19.2026.12.15.02.56.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 02:56:07 -0800 (PST)
Message-ID: <a2a1279e-9ee3-439c-860d-8d46d3596342@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:56:05 +0100
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 1/3] arm64: dts: qcom: talos: add ethernet controller
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        Yijie Yang
 <yijie.yang@oss.qualcomm.com>,
        Yijie Yang <quic_yijiyang@quicinc.com>
References: <20261215-qcs615_eth-v5-0-9866182bb24d@oss.qualcomm.com>
 <20261215-qcs615_eth-v5-1-9866182bb24d@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-qcs615_eth-v5-1-9866182bb24d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MyBTYWx0ZWRfX29HMAE3k9KEU
 5YLa4dXWzT6O4ZeR2P8a07la9EslsyAiBF0VsNQoCXDWtqThf58ei+z6Fqvplp1mq4TVGJiXu35
 AfliJXat7TIAdov2x8DqW9qrJubEb0k=
X-Proofpoint-ORIG-GUID: Wk6FQ-nOA6bPT36vhQJi-b29X70IWimI
X-Proofpoint-GUID: Wk6FQ-nOA6bPT36vhQJi-b29X70IWimI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MyBTYWx0ZWRfXwfu7f1N+MSlS
 t5NGccLrRFYwlQcN8c5TxvMS7+NubwqP5opRxAWrc8SNUTpqUD9ud9htyCv3acSwLSEO4CUcEm1
 xBdWMJOSoz20NH1Lil73ZpO5KbjFzPCKHNd2IF03K7XDqkjIgOzOmF4Fo45gJieRkzN5+T4Ag0b
 8KnIqe7wHVUVxoeG4h6FTrNKepA21ocF/9eAZ+6boM1JZZBkkSRUTeuqdfim6No4oIVu39Ohe+N
 NDsBxI+RNgWfFGJ2v2GJkHYlh+bMcWE+XWpFABJnvApnaDqFnGI4j/Pwqt93PXDdoDMKZXLrDzk
 A5aUeKMRgGfr9grazhgUk9V715vwRITN2vwCfqXAHF4LGzBbLtZcwHy6mLU0Vq88l5gQzqC7kCz
 Qt6zf9TaDbWhU3MJSqM0f73YKAwsirs0pdPjRDu90aEvuJKnK6GEeqsWAElBDEsEjKWNEVI0ktL
 5nmBfpluKtj5bVNZ+og==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b211cca cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=EuTBLmSbXJQZNHQ0zrEA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150043

On 12/15/26 7:23 AM, Mohd Ayaan Anwar wrote:
> From: Yijie Yang <quic_yijiyang@quicinc.com>
> 
> Add the Ethernet controller node for the Talos SoC, along with its RGMII
> pin configuration.
> 
> Signed-off-by: Yijie Yang <quic_yijiyang@quicinc.com>
> Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
> ---
> Changes since v4:
>  - Rebased onto talos.dtsi.
>  - Moved over the common pinctrl and MTL queue setup to talos.dtsi.
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
