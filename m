Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261019;
	b=Pnt7koVrIxUSvAEa8tOZE2EZeViTcgRvSGJj+kig6BF7R9YNfSdc0mZfv60Y5T3OpyOF
	 ZIXdsYZFilPKetEIxRB+ylegKj4evipJu62VwhymtkHXTSrs4GI10Z5fGBMiTtqLbAFMZ
	 o8JzfJk0iUxEaItcCtBBmw5VcJQqSkCamvPJ+9dFv8Gzo6m6GRhcupsMy6jskksrViRgS
	 umSQZimXeRIbcR6yAA2izjHUfPyzVBM6e6W4UZawKY3efNqw9D1ONl3Q1pvmE7SJ0sAoM
	 edP7v9QqmcUfZ+5x3y79AYCOMIj4yAVWwRTL4Jp3cdWFm1I2jhgaaMLbesKec4FgWYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261019;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=RR+4bzqzB36zbQGbbxFc1dzn9jLbdZOrtH90hpXmiuU=;
	b=zbMewFytGH5BFW++W66AJRBJq6XuoHFT/ecH/r9ROV5a7TJIgeREO3kPf8KQFc4vxVT9
	 pf4T1YnsAszjZAI1w9xmzouzcob+IkAErDiH2df0vyJ/l0KuLMaFaRyV40iQEANtkdomq
	 m7/ifzVth5NAm5RAnwR0QiItmC2OGeXD4ARVJSD3AjQIX3NwVQSbMgP/05V4aJGqHvOxw
	 eLYVeaSqLqwIi1TGm+T0JjQDFOZfj6iuACJYuOk0o/tKa3HmF79mwFbqFSscbQKP3EAL1
	 zTpd4JiZgpjn3JGVddo+AbHegvkJ3yOYva9XrxjqMcwszhIq490MebM9I616Gt6uhnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MOLaSiRq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dbrR1som;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92AEA606A327
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 15:10:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92AEA606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MOLaSiRq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dbrR1som
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDk41n2297944
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 15:10:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RR+4bzqzB36zbQGbbxFc1dzn9jLbdZOrtH90hpXmiuU=; b=MOLaSiRqRvdgoVt8
	yMkMyKSUP4SE1eqhcjGi6a1Om53Gh+puC3EaUVTpSouO+JuVjaUEm/JxCmidRTLa
	brH3HxVshqcScjdpDARvHx8+JU7vKDxXGo7ywWBZHo7KcmlrjIDc7RvAd7GON/jM
	Fo8WAlLOSW+M6yUl2375ArjV+IhilQRKkAqctIXnAvL25Iba3ojl7ara6KZFtRv5
	P86NX8VtJDaOV/nuAeEHAuuAEp0ZXcmuskSngYtVuQAHcKnsiwjSZ4RoM2DrTeEd
	WMYaN5Ef2OCzq7eKBjXj7ZcbpjxCR8E2Y/3jGVxBmH4geiOT4BdJaoC4ceIag8ia
	8YJsWw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdnu9ans-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 15:10:17 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-30bcb065bfdso4957823eec.0
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 07:10:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797261017; x=1797865817; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RR+4bzqzB36zbQGbbxFc1dzn9jLbdZOrtH90hpXmiuU=;
        b=dbrR1som5J2dGjmwbwVOq9hG8cGGTCnJGu8xdmilFPjKePt/gGNwr/TgUSc3lMXaiI
         ZhnC+5NAPb97cmJ2I3iqUWGYCQAzEHmPGTUM4m0E6MVIbKcIChOmNwWyceb3Mfsfg24H
         5okVx9l5kjs5ltnAOBhGILMRBX/13Ya6Cv3IlcWCpHEXXzU+CXo0UnrxnPaPgxCzet5E
         xiYD+7e4KgXzq2DcdY4cE17U4s7ErA9krOS9ERl4gVengzZmr1IhEj8jJVD0gROAgD/z
         EC25ZacDAt1g7DbVqrUNk3yZXhl+IZ1JlneH1AM/0Bg1uwC93Idl/HK3fylqTOgosJ26
         68dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261017; x=1797865817;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RR+4bzqzB36zbQGbbxFc1dzn9jLbdZOrtH90hpXmiuU=;
        b=aV3pcBK43PiW2K1RB54YmKqSpnQnI/ROkmTWRKydOopMNMJ5tl6nNBNhWpONFnVFk3
         H5p58He2mlGyYYJOdBO5cKh17GdDucmnIKepHMCO+BIiKCRw8t21PAABV2Q6NTt0sINz
         7cNqiamYOVYVBpIN/QMZyY8E2jctucgDnFSaJtPg9IqxPYQqporBq+mx+R6BuKad9NuA
         0g4Po6jRrnHZXQBrRxMhrSD6OGQ7FdJTjff2l5BIy37jJkLPTJumDroRRzUXnu3bhYBT
         +4SjiD2K2UiPYK/RNiegiDkDPFuCSA2BwCVf85j25MFtlDI50x3GxCcHeVCld96eCsml
         mQjA==
X-Forwarded-Encrypted: i=1; AL+hErGlyVB3BWvLzmnMxZDa/KBTcp3vkLxSnLCIMCUuZJL7U10dXSqyHT/4Tb/w0nbDRTjOocd7kuE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGze+jFt/NHDkfM9HDmJLfaIFu6E+Z9WQ27KzXAd805GcwJpv9O
	Zbj0kr3rcdkpak1sHH4Hz+wK2pXjI1HQL3dejjrwj6bv+KQ40KfitjeIAUJPleAKJiQco26rgl3
	l8Ynrqxmg/E1kQITJn8nq4jjsEj0H7N46bwU9KU7DB0Ffuv5t/gyVQxDlG/E=
X-Gm-Gg: AZFdTZcu7RVLZqc7qy+tL3HDM0nW4MzBKzPtUC+kShkCd5JPSBRGcC0zSX3rJDWO46p
	0HYAXGJU552tmgspEJOtS8rmlqm1qiBILOGgj4YDybWfcTVckMG0jCAMf2MhBHw4H06yTbRCVIz
	4tKnnqD+giV5isOUEVpXUa0r7giqMqcWLNt6xHn3QcfbKTs8D/jy4r8e3G6ALAkIFZBxMGSScyo
	Kk9md5O4exdJPENhtN4uEIT0sefEoF3vS3yt4x5kwg9n8t0PiDIoe98VfEdi1OXi2IQQcsa7z/6
	9QhPM3ln1vEx06Ka0j3PCpPCMqLnqRxgNyE4reFpS2d/apaiDrfxVRHMxU8QQ97COXe/guqi2HP
	5Rt7eUJi5tP5+DOUsd9L3XaAnk6U5RLA4s3nd4WZ9KagwCTh77YbxZEFb+r62igoLyEr74dlved
	Cg8GMQ9bSUDN6dN403j7FOQQMrGTZ9DtXorKOaTzv2wvaZ
X-Received: by 2002:a05:7300:1486:b0:376:b957:bfb with SMTP id 5a478bee46e88-389f63ca450mr8814395eec.17.1797261016291;
        Mon, 14 Dec 2026 07:10:16 -0800 (PST)
X-Received: by 2002:a05:7300:1486:b0:376:b957:bfb with SMTP id 5a478bee46e88-389f63ca450mr8814363eec.17.1797261015592;
        Mon, 14 Dec 2026 07:10:15 -0800 (PST)
Received: from [10.227.105.111] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f6a2sm26090868eec.9.2026.12.14.07.10.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 07:10:15 -0800 (PST)
Message-ID: <16e8c6b4-d9db-4a0e-8d18-72f7d3a4694b@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 07:10:12 -0800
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
Subject: Re: (subset) [PATCH v4 0/9] Migrate PAS clients to
 qcom_mdt_pas_load() and qcom_pas_prepare_and_auth_reset()
To: Bjorn Andersson <andersson@kernel.org>,
        Sumit Garg <sumit.garg@oss.qualcomm.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>, David Airlie <airlied@gmail.com>,
        Simona Vetter <simona@ffwll.ch>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab
 <mchehab@kernel.org>,
        Alex Elder <elder@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller"
 <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Jeff Johnson <jjohnson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: Abel Vesa <abelvesa@kernel.org>, Sean Paul <sean@poorly.run>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-media@vger.kernel.org,
        netdev@vger.kernel.org, linux-wireless@vger.kernel.org,
        ath12k@lists.infradead.org, linux-remoteproc@vger.kernel.org
References: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
 <179717849287.1234987.9934051881040464121.b4-ty@b4>
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <179717849287.1234987.9934051881040464121.b4-ty@b4>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MCBTYWx0ZWRfXxvJkVVPagKRI
 OymwYfaCZs6tygXLYs/csVJIDQ8Qrs6tmI1uHCcazPGuzkOGEMe7QKrJ8VrbYReaazWv90Gx1EZ
 MbSFrVqtLGPbxyfOzGG5jrlmdzfC9Xzv3GWrNavHUZ7R3nDs8ORyDnJRtTwIA3n4jnAI+haFFl9
 kbyrKfFd2x9mS+n1JbKtkfigFoDOloeHTznsHE7EW0fazmXM0+HK+m+BsE5wEojsuzulbPaOyr2
 iBRcy9XEZvDz1iW1LkJzHhpBKXE951ViVxuzeZg2ys97GDlTgo9gXCL94xU4Wc37mZnyxIhH168
 RsDcEs7kxXcCwM8dmFJzfWQQOgk22itRNmiwBviLerr9gJMdOvbOVwLjb/ZoXJGtFytrYUa8H7w
 0gqPjpYEtuwzYstLoHDngtmTgCOX4cKBtyqYjZrf5hQHHzdBD2ikIzsYAfhOpXDcDurzoxRnnGP
 I1J7v80n9aCmpb6EMPQ==
X-Authority-Analysis: v=2.4 cv=KqzYSmWN c=1 sm=1 tr=0 ts=6b2006d9 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=mKAEt_WvBhxFOPF00ysA:9 a=QEXdDO2ut3YA:10 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: xufJ3RyWjzmChVI1tLm8tCDygSikv0OP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MCBTYWx0ZWRfX5PyR6rzb1MF5
 4rIPaFyM+bO4UuBKa5bXwTbnn6r++48XdCNjDol/Dl1u2Q94tl6Ex3EUMlY0Xk+V5Q8ir3XlyC6
 Hi0V1j9OdKD2rOvD1KRvidRPYYRVLX8=
X-Proofpoint-GUID: xufJ3RyWjzmChVI1tLm8tCDygSikv0OP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501
 bulkscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140060

On 12/13/2026 8:14 AM, Bjorn Andersson wrote:
> 
> On Thu, 10 Dec 2026 00:54:42 +0530, Mukesh Ojha wrote:
>> In preparation to remove qcom_mdt_load() and qcom_pas_auth_and_reset()
>> public function, migrate every user to the new PAS context-aware API
>> qcom_mdt_pas_load() and qcom_pas_prepare_and_auth_reset().
>>
>> This series migrates every remaining caller of the deprecated APIs
>> (qcom_wcnss, adreno zap shader, iris, venus, IPA, ath12k) and then
>> removes qcom_mdt_load() and qcom_pas_auth_and_reset() entirely.
>>
>> [...]
> 
> Applied, thanks!
> 
> [1/9] firmware: qcom: pas: add qcom_pas_context_init() for pre-allocated context
>       commit: ca0bc77b0b8a8d9714a42c1fb2596ab90392ee76
The cover letter says:
Requesting the Ack from subsystem owners to get this series merge
through Bjorn's tree.

Will you be taking the rest at some point, or do you expect them to go through
the individual maintainer trees? (I've acked the ath12k change).

/jeff
