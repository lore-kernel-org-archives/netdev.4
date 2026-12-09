Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796798917;
	b=UXjIcM86MmjmKRBG7aKKTh6I7Q9n/dE5tiPQ+I/EmdIRlFyoACUY1R16jZ6nRc1zNIjT
	 6pl3GudY5J/lLaUoQZStJuPAvGOkJ0bQ2NO/xLOpKomZq1AczSzdDYh/VoJUT32XXNQl8
	 2mVbXP86z3O92SKM93OtEjWHrbMYnc4fI3NN0vnk0AuD6Jk8PUQlgf+6lRzL4GXkhjqb2
	 OBgRISfUjW3eL+OdGP5L0hIOnTmBp+P3VS1IFwVt8uwn2z9yqqLRUI5vJsCsjydmBiOe4
	 IEZPDSqm8ouwj0S5HD52p/m98yW2xIWLtaPBJ5QSVf3Qfq2lAh3XkjUbgip+o9kzPcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796798917;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=00JtEoozL37JWghRflF/5N+64DRbrWoZbO9QVbEzXSc=;
	b=J8Mds3z18K+zm9l9RdhfVhTSsuKv6hU3RM+X0s5EEmEtvZaTlTYaE1bvfErzqEBVWBaW
	 XfWsUeopaqBrEcLIvLCUtbQUzZ0Hz17XYlB025CMMO1dh+rLPaLUr2+rLljbK7trzS4b4
	 ybTrt4qE3+vRI/1/fTMwH5v6K6WVvJicej0l/o9usudv27MoZDSLvYOnDFu2TfquQI5jb
	 Tlzayoavq3bdVSCd+TwkLb/pigXploirkbHo0WR9rSi/xkz0dGioQaFL6CiRn/xKhE8Id
	 apneiNd7iZOkKE/iFAHVwAwHj++mIM61/x5Ii2dmF0fy9225qz0d6DLHnbYUr4y9Www==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="NMzBn/u6";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HKEIOTeM;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86856606A32D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 06:48:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86856606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NMzBn/u6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HKEIOTeM
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B94Fhm63770063
	for <netdev@vger.kernel.org>; Wed, 9 Dec 2026 06:48:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	00JtEoozL37JWghRflF/5N+64DRbrWoZbO9QVbEzXSc=; b=NMzBn/u6tBJNq0qL
	k1kZ2me6X9f+ffoAdrPhnS5gZZrhnWTOj/0eQujVyqhYH3QlV+Delx8pg+0u+j4w
	MhJXeFFV0OHs9Yt49q6ftzyFvmhjRZZKEmWeCf4uwaphXTcxfsOdrNJIOLLs6NUk
	Hic9wZtu/JIPIdXb2bT3D+D3I5ui5QDZJavnJIQYTkzBVI/01FpMh9+EQL/g6Gtn
	hvEfJwKpXzKpmVX9Om8GUjihUE0BiahqL4WDyIc4zWYYR7fa6DscdWFByEN33qQ/
	NzIY6wo0FOWnDwABbGCUl9orflBtScGdDXPoZftywu6C+6kCsuHGAz7Ksk32LwtJ
	A+Zw1g==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeresa2r2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 06:48:35 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8d3a6306dadso673757b3a.3
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 22:48:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796798915; x=1797403715; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=00JtEoozL37JWghRflF/5N+64DRbrWoZbO9QVbEzXSc=;
        b=HKEIOTeMSH+M/VZ3LN5P0viJJ/4IrTXPHrqsuc+Ukn5hDldfMx4z9JbzFR8rWZS68i
         WxF34Go2Yw8tgiAMBeSVaHDP1B8PVymJhZpeob7hjl9RlomS4H557ocxyW3mUOoRnOwD
         7jUH4OJ8ESasj+iF/iDIZntVL2/YVLD8i3oT8n4WHcbg+2MFtOlcM8ca6UV8FbN8Nem3
         LPyLMrAzdJEEVcBnqW/v19Jnv0ahneXpb2SvHVjsQ1XHtUGv3loZhGTszNfZbj526I6f
         6/0erPOymKAI25g1CzybQKzqA1ZZodxvctuH49x7Ezaa2L4t1yEnH3oeSGyG8o8ukF1l
         cwYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796798915; x=1797403715;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=00JtEoozL37JWghRflF/5N+64DRbrWoZbO9QVbEzXSc=;
        b=SCc26OsWnn+7CQEb/uEOb3Rzcvab/i+mqVBFOfGCdRDN7frRL0vrdp26Za4HcGloLt
         fC0/92zpsjp5GxrdJmW8GvxOXeR3tlm9HYAVrEt1jT9B8aI1+8jwH7z3+knp4issPEV7
         Afs23KGGsbenSVbXxGl+fHY36xkbIeTDmHNM6t46VP3Rv2JafoXG2HwCn3Rlnre0koo+
         HSJUXH789tbtpyXfc8S/JRnaag5UU2zonmkB8bDqOzuUWVUf90DpYwUeYm+ULX27AMpk
         Ni5lLibMmGhe5rOLDL+4FIRE4ZBYIhcQ7P8bWmTAqE8Sw9j+wkInMIj3Te2T5DfYKQ7s
         gFaQ==
X-Forwarded-Encrypted: i=1; AL+hErEB/1zOQzZdr2Y4h3xw4FPmgQEBlPMP6EvInsv5t1G4IMEa5BMg9oVWt43tWBk49DU+Hyy88fM=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8QPzUP778uYhHowFIayIsmBlPU9bo7BtxOpJ3AqOsI0+VfwC0
	mbVthIFnrzu56GUAoNH9024owxFOg5YZXLDqmWuJq0FjQ237ecoPVW8yhNOvl6VS626W2UC0u/A
	xD69Vt+EF9oVo1w2MjSWDOEKwdtOhu97M9E0H15SY0x4Lm0cjp6YnOICgmzo=
X-Gm-Gg: AZFdTZe42DrON0+eSFuTulp3OnNxwV3MAn/d7ALTQHYQ+tDHAE2a7tYZVbcFvkS2rDV
	Xyc+5k0LLzjjhrWU0h941fVmW+KzyfLmBUlTXr8UcUWWp5zwDjAV8pnq9tTgVQ0L/kGN3FEETc+
	S5O7D3K+xoi0XzQQpe+czwjp+6eGKe1KcOOh/PW6JQ3+AYutl6/M3RxDENK8pyuE+aTsmM/NSvZ
	1f3EiTS0NWWADZnc2IyhL+WOM7Fpr3Be1g2elBr3TdBWjmnKwwFhTZ5F5L3f7nvDIjkGkULd7jo
	jukSdZ9qmO/mPDbUPP3XprIXvbAbIKBdSEXQrxFE2bRUqxgfghmUGYVjbg03GqASX0d32VFPP/k
	LZiW4yC0spPQQxhO3fJkeZV5CgRvE28AlgBN86gGFyc+GJU1EuigGEOhaLeiVq97382iyHgPl2r
	JOYKGhqpoTAqipJ3g5d9yR9PwvR6iNrhyucg==
X-Received: by 2002:a05:6a00:1749:b0:8e1:9359:d4c0 with SMTP id d2e1a72fcca58-8e4ff5de490mr2023835b3a.23.1796798914808;
        Tue, 08 Dec 2026 22:48:34 -0800 (PST)
X-Received: by 2002:a05:6a00:1749:b0:8e1:9359:d4c0 with SMTP id d2e1a72fcca58-8e4ff5de490mr2023810b3a.23.1796798914358;
        Tue, 08 Dec 2026 22:48:34 -0800 (PST)
Received: from [192.168.2.85] (mx-ll-171.5.52-41.dynamic.3bb.co.th. [171.5.52.41])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc86859esm1029507b3a.48.2026.12.08.22.48.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 22:48:33 -0800 (PST)
Message-ID: <f7bfc7ab-2bad-4eb6-a429-1e633e8cf11e@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 07:48:25 +0100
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
Subject: Re: [PATCH v3 0/2] clk: qcom: Add I2C and TSC clock support for Nord
To: Taniya Das <taniya.das@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        netdev@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261120-gcc_i2c_tsc_support-v3-0-e631872e670b@oss.qualcomm.com>
 <axgScXNuHBDHOYZB@QCOM-aGQu4IUr3Y>
 <CAHUvh4=UKpw0eHvZb8U2tMnMEf7h+DLtuM8Z_Hkw-=PV7tdHbQ@mail.gmail.com>
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <CAHUvh4=UKpw0eHvZb8U2tMnMEf7h+DLtuM8Z_Hkw-=PV7tdHbQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyMyBTYWx0ZWRfXzmVIMbPiPCYc
 Rt9H1pg7rSS3haHuwqcVrlxfT4/TnIyHAoIGgf9N50ZbyZ8hImuS3wWpB6wkbpoOjIQ6s/18abz
 HNMYYeq1szbkTItGjdQsezIIyPHorO8=
X-Proofpoint-ORIG-GUID: vDBYH8RUw_Sz1qfyfwt1B4ziXaoR05rn
X-Authority-Analysis: v=2.4 cv=brvZl0ai c=1 sm=1 tr=0 ts=6b18f9c3 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=xlTNmU7augWXnt7T9n0q3A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=JAnspNoV8rqVRTSscsYA:9 a=QEXdDO2ut3YA:10 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyMyBTYWx0ZWRfX6xbjHENxpWDi
 tFKfnYYcABbKLeqaygaNy6GzBAn0KDhZVU1EfI8mBQOrzqmvBnFYubNe1p23Q2nmnno0JvBtVrP
 ZIiAii/1HNjTCyywaP+LjzxBrday4DIzQqUcVmHjnmErdTTmsTgiscuX1cxazWDFkbK7mmWuLx+
 15tORadTMjh2E/Rp8RGY63oAcMsA8fYJ193h7Ju8xqdddTCYZBJOe7bpx6sRuMf8IZM6tp6/YfE
 ktmvaNA7yNIEiJ+Cd7ixtScI06iXQlyGO6wgHI2piwvFLMEn78S1anW97SM20Ck6Nqx8VjzvoXB
 /fIXM+v+aZkcOP4vsEMPmW34pi8uIgmqMQqRG3ZE7yDXfgl+VyccNEzagooKGcp23zIcrR2qVS+
 vjMU8ZqhLtdd3SOLl8lwhowzjSRsAQzKUzarbHpngdn5ddh3gFl6jJtU0AA1vT0gacVb3bPGBMN
 N7jupoqt/GPMYFJNdfg==
X-Proofpoint-GUID: vDBYH8RUw_Sz1qfyfwt1B4ziXaoR05rn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 phishscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 impostorscore=0 adultscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090023

On 09/12/2026 05:44, Taniya Das wrote:
> Are you trying with the latest build combinations? The policy is
> updated on the latest builds, so please give it a try.
> 


This was reported as of next, so it is latest build, unless you meant
patches merged after that next release?

Best regards,
Krzysztof
