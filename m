Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332260;
	b=vC92N1n9S6AQaJWiW7TEOM7CJPYfYvcEEces810xIvbyyc8PUrwkOE6ssjCUznbot+7j
	 wpu8SJT8pwOQcJ+I+syTcxJ9PQlUUBeq4Q3QmYjWvjNo/ZVKHTNb3SP1axKejJKYguwGW
	 mASSziMGwMNCllMcmuP9GafTWthRMImJOJPSkT6LewZ2jNm86EK7sKXn4jn7GTNYyghGT
	 rCGa8yx59lmI9HLjv6BP20B1gKEK4llaqTD6HglqeTApu/ANnsxgRJpfkUI//nLcyRJgG
	 ukx2TheG78L+0TuIL9DMQG+1xQ50KlNZdWPCnFaSThYdRtQezWYVazWi4Vh5ht2RAyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332260;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=nfkpJEr/mvx4x9cyTgveZK4WFxde2Xt+WmyNbuM1Eeo=;
	b=BvewHNNVMFeTQkOfjnCdA2q9RRDRVbfGXmd+3fbEd9PsrwbXS8cxzcmmXnCsS7BIXlyt
	 dfGmrTBlogM0pnVbk1ZaInkW3SgL6BsldtnGvWSvCzTxv2SsCxB3bPpvuGcJ9XivQPUL8
	 4MCmDI0OfmYNFn4u9LjjIhbTE0bLGc5g1POwV+ahB3EnCW5iiuCsG15zu1ueWpDQ/yyJ8
	 +LiJ7Sl+9XPtDrcK2U3lJ6G/6Q9BOSbt2djSJ5tLmpvCGptgzkrsRJmwGzSUFfZ23B2Pm
	 hOBKMJ6wudfqY6c7kO0XO38Beawy7c2Mw5MvL1xZgWCtoOtJ/9NnaNr17xalmnXbxuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nyLmAZYb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="D4/LhP7y";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFFB7606A322
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 10:57:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFFB7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nyLmAZYb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D4/LhP7y
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFA6sCx144710
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 10:57:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nfkpJEr/mvx4x9cyTgveZK4WFxde2Xt+WmyNbuM1Eeo=; b=nyLmAZYbNYoTcD1K
	xWvj4taTXFfHBLDxBMhqCOBBLnvhyOhBqXx6deOxXCx49VyR4GpEnVa3OMzSXFA9
	PU7ogFotAHdpdqoBcgAs1sNq3JjoJVA5JgHeJmLJ7QYCvnDfkHtUlWQKG9qKgiAO
	PDY898ymrqFyrVJfEX31RDk4rTb7Kme5LS0zG+xBsZ+lS1oK/D9RxElUr7EUpoUa
	T91m3qx3HDyahrouc8p/IZxLyrqootoloAGr0Aqcy/RWVY+koNaq2etmrIfNC6q2
	NSZSkmL7bnFKe1XIbrsSBgDUQVJwXfq2LgJEP0Dwayz+zMlbY7makxHx7oY0ttbi
	DFEZhA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mhfss-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 10:57:38 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5602cdecf95so681701cf.2
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 02:57:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797332258; x=1797937058; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nfkpJEr/mvx4x9cyTgveZK4WFxde2Xt+WmyNbuM1Eeo=;
        b=D4/LhP7yH1HncD18QVLZX4ZtEEIwKfLkNMO8p/XpYQc1zE7jMiy6FCajDWCi0bSEzq
         iG/VZ1Ge14fLVROW/ZJEp0D28orJ7fZOvaioEDbPKknQ242ceFRDgQm5e5z7qKmE7FjJ
         41pCo8VK10HUAjDbHcrEJay4q8A0qIb5i3wvbGoHMoC7R5G7nuYQgZsk1lrD5wwn7XHb
         7+7pYw9FuMDH4QkTvLf9mlkuIo6V82n+n1FVhgjY++H6rP53PmMYrLxDXp+trysJeJog
         5Z6ZrdDRg/pwxL3xpWsL6ukJ34I5e2Dj7Xs0PDOddvW1aiE6o9piJa0iObodEnChJHnz
         ZPcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332258; x=1797937058;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nfkpJEr/mvx4x9cyTgveZK4WFxde2Xt+WmyNbuM1Eeo=;
        b=Vmf8yhOK/3AbSB2h8Iyfi+RPzJzKP1FRnASWjSPgYh6juHPlKYpwEWv6zyDR5NfeOP
         NT6vEARkd68J5sizFjKMupiUE/jer3AhS9iEVIUGR7lwzduHpJgs/1uFrDx3NtKCbLSU
         LS3qXhOqoS8MkH6G73xo2NLRh00KHgxOZZPcK7YE1OkztBwUzy51sm9YzqHDQmeqyLls
         5ukXTMBjS+eqQ0C97qJqheQ/IF0uxwHp0oQyNt8oYRYNPNRQgfaOidCRDauD9KLqz0Gs
         T/UKrka8RiKYpTSEnVr7rfa/6fIulDTs1AgR/AH2T7AH5xwQEuInOPCfTmCcWGYIOyTR
         qprw==
X-Forwarded-Encrypted: i=1; AL+hErEt2Qi0y7ho51RaZExaZr1FJLVTcronGVwypja+qnYHYDJhbl2PeGZEz6vWwic5PFj8LpumtLk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEoAopU9g4+GPSLojB5IJi+WutfpqWHpUr+z7AlpM9/8rMPVRX1
	PxeqRzOPD1h+I1l+Xwugwai/w4SwKE6XwAuWPB+EAZTv/ebCGC38gqZkxQGn6eRWSAnl9KMOYsb
	kCFWFz578iW5pEDBBmzYxz5ICvfBqHGsBdA21b1ExRZitDT7X5ArQKpr/vLk=
X-Gm-Gg: AZFdTZccEh0MknKlOhD6QWofzLxrrzLvHHFzYJq5OVlf55dVjYyYLEkTIRvzaczE2jc
	8iActIB2OGZjg+tuX0wr4bkkmaIXCXzeV9xWb+2vVqXLiYM+C89hKVd/Yy5YUOmGPxcyilLcG1e
	lSwlOlzqRRYO0UW1j0Dw3RUpM7NIzzvKCrhk8dW+CZ6jA3P9J1IYKHyc01ylnKtkgGXHC26TJ/a
	fCwVpiv92eJX96Zah/P0dY1LjMR6DRAKU1Fl8dwZsMROkF29lGCxchq9U/yvavxcDAlMO1dI3V+
	m74BZqaw6VUmKUGb54DYtWkIBL9eb+QwFVvgQOxi2rUFoE7FeG8nGXGBtpIlVl9n6k3L4S7PVyY
	AstSJ8UjXSDzYbHBKGrCj/jGfvMvuMJBaWmPijSuauw8flPdnzjjtySoljnRfHiY9YzRtezY=
X-Received: by 2002:a05:622a:e48c:10b0:560:25fb:d98a with SMTP id d75a77b69052e-5603014eb19mr31108571cf.2.1797332258131;
        Tue, 15 Dec 2026 02:57:38 -0800 (PST)
X-Received: by 2002:a05:622a:e48c:10b0:560:25fb:d98a with SMTP id d75a77b69052e-5603014eb19mr31108151cf.2.1797332257554;
        Tue, 15 Dec 2026 02:57:37 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5657363ecesm45424866b.2.2026.12.15.02.57.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 02:57:36 -0800 (PST)
Message-ID: <a1894d6f-d310-42cf-9860-703ddbd60133@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:57:34 +0100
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
Subject: Re: [PATCH v5 2/3] arm64: dts: qcom: qcs615-ride: enable ethernet
 node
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
 <20261215-qcs615_eth-v5-2-9866182bb24d@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-qcs615_eth-v5-2-9866182bb24d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: E0z0URSSVrLJ7-qkvXRrIkF6VJzgAS4J
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MyBTYWx0ZWRfXzK9DM81inXYR
 rc465iM2Ke6wa9Pd9zUDl2qb4CX93MFqeT+s74jaclv3gCvT5oo2A7TyWiZcTSbUFBJCwET4s1/
 SCgJ2FCPOA225haocTVa8CP8uXqvmGxVUzBnBstg93oY+PVNe1h0IHQlFQj8USkno2CQNvXp6b+
 zS2VcDmi+c/cyNAcK3voSTjRYCpgaGrgGPZVV3vA5oGkwni7Jv67o5mAQNAs6FBZmd0XHC1/M7a
 6klHtXD9hsKRrllUmKkyWfXIVMeXlBaIZG2zoaUESvzAg0Qq1LEiPTswCRXWTOoioIyKbMkZlFN
 HXoV8zZLFpLDkHY9jmthWn47XJ+YqzAJki/Xyse5JpnsLWGf5I7aozl0tNJ91rsjpNPPnWlj2EA
 eGV1eHbuMDVUOM6XjI4yNIIU1GxIz5kAnezVPpKfj/JrgqfnniyoCjdJCNZINsiFEw1NrX8Cozr
 J5GFS13RuXjOMM4iHoQ==
X-Proofpoint-ORIG-GUID: E0z0URSSVrLJ7-qkvXRrIkF6VJzgAS4J
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MyBTYWx0ZWRfXyCYde3PBcyNE
 w+Fca2A/Gsnn1P3x4uzdVF8N7kV8HU/4w40SW6+dPxlNlFpN0J8ADRQkE4pYlHeCp6vXEuVxMZO
 t9WQOe4YhvLumBgvkbWqUeLIrcFLSfA=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b211d22 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=MR-o3SfDeBAtyNWsad4A:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150043

On 12/15/26 7:23 AM, Mohd Ayaan Anwar wrote:
> From: Yijie Yang <quic_yijiyang@quicinc.com>
> 
> Enable the Ethernet node on the QCS615 Ride board.
> Configure the RGMII PHY and the board-specific interrupt, reset and PPS
> pins.
> 
> Signed-off-by: Yijie Yang <quic_yijiyang@quicinc.com>
> Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
> ---
> Changes since v4:
>  - Use level-low PHY interrupt rather than edge-falling.
>  - Removed MTL config and pinctrl states already defined by talos.dtsi.
> ---
>  arch/arm64/boot/dts/qcom/qcs615-ride.dts | 48 ++++++++++++++++++++++++++++++++
>  1 file changed, 48 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/qcs615-ride.dts b/arch/arm64/boot/dts/qcom/qcs615-ride.dts
> index 142dafb04324..56a226906b6d 100644
> --- a/arch/arm64/boot/dts/qcom/qcs615-ride.dts
> +++ b/arch/arm64/boot/dts/qcom/qcs615-ride.dts
> @@ -346,6 +346,33 @@ vreg_l17a: ldo17 {
>  	};
>  };
>  
> +&ethernet {
> +	pinctrl-0 = <&ethernet_default>, <&ethernet_phy_intr>,
> +		    <&ethernet_phy_reset>, <&ethernet_pps>;

Wouldn't it make more sense to bind the PHY pin states to the
PHY node below?

[...]

> +	ethernet_phy_intr: ethernet-phy-intr-state {
> +		pins = "gpio121";

Please keep this roughly sorted by pin index

Konrad
