Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799579;
	b=O6G8gK0aITPaslMyqUSLMvIDouRXjRvlwu+4gr9WO5eUTzXr0sQs1o1UVVDXbv1VxqXF
	 UFI2pxaR1pMBEj4Vh0y3KJo5yZziybhgQiaDoW57ZWnhBcQNZHMU4zFmk1D7/qC7jxMwY
	 2VDmOJVGz8rtQcsaWK6BOy0ShZHCTOhAkV7jiiICG9oARkgGzOsvY/clZG3XA7s0IM5yi
	 Qc4BKqctkOp4pooOFO/idlPUkpt42VKg8NxFdFI9bDpbPVS8nDYuSpNWd+D3pvigjm4DS
	 HFwb2noTE1Vd/oZ6uC08cic+4cYbD4rjUCll1fWjFlafaVsgmLC64x93BYoc5UYAx7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799579;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Z+9fVhB51eyHI9BqN1m8f/z8TkS9wOGmOqDpTaISC9g=;
	b=kPXal04Nlz1zsGQDh1LlaVlKi90UJTT84/DRw7+G7LD8KUU3ZFdtVaHwc9pvWeIxzx/p
	 V/Jo86q6qMFYEs90WLqPLWLFf9HI5r8ccRXgpu0tse0bYG2K1ix0eLhxkFam32mrRJad1
	 8gvQFNqw+AX6UzeMK1EfQD0iLvsyuno20BOKz+wUWqhwGwvCiL2BBqEWBP6YUc88ZGhsC
	 UlwiQy4z6uk8U133plTr0+3MEQQ8MQ9c42q3Lvi8TyDQ7wnLYzdDEbeasxXXLTIC3wBhK
	 f84aZdcfShw7EvZjzZE1dwzvEz3ZlD4rfKqeZIVNi1pnyrzr1sqNYuEIQICXMI17FnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZpNFJOsk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UQ06edyp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0E7A606A33B
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 06:59:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0E7A606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZpNFJOsk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UQ06edyp
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B95pGP62460227
	for <netdev@vger.kernel.org>; Wed, 9 Dec 2026 06:59:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Z+9fVhB51eyHI9BqN1m8f/z8
	TkS9wOGmOqDpTaISC9g=; b=ZpNFJOskouh6p3cLgSoS+PEP56ksc+ITUMh/dqBS
	sarx2dcr9hbKJLsAXDqWriQcwy2+qLtqCPACss81OHqDKASwQbXUc6Pz9iDv77lg
	GDgDquQ/ACTBMU31BoBMroJrC3FuLyfV0W5qS/PmF8VtrXUwfEbe7DF6BB5HaKDK
	tBaJXYbRpUWOMN7Glk6ZS/ptl+oUnbOYNh30+wX3W55Z1lMO0aZmu6ue2QaM3PXY
	kBdvx5T1jV7TtONmAVg5mqUK8nEAPdLx+IITUVpEVDyzdOQXKAFM25mY3q+8DbuA
	LPkh3oo9YAeUQJ+2ALPK3Z8ldaIEdESCfIl2xdq5xNIPgg==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf173r79h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 06:59:37 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f1426c0ee8so6170665ad.2
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 22:59:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796799576; x=1797404376; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Z+9fVhB51eyHI9BqN1m8f/z8TkS9wOGmOqDpTaISC9g=;
        b=UQ06edypTVCYeS+VwuTuztVedcllG9lLzSMAOPXdRSUcVsI9sWLM0vP+t9Ve+BBIVe
         mm94sL+AMKw7DS3LbPL3URUnuk3btdRpJQyHM4D3D+RLVqcIbqDfDScJL8eS0Z4LfSWo
         pBHfqnCxDja8941YbRxtC/rLJFXoum92y4LrKYY6QBeM9TRZVjK2PisPAugDe7RoMv8G
         5y6Uu3F+VgNXc9cDPVvzm5og8bzXJfkFl5k8NwBYOBYa24OJc5PP8Bq8Zv08P8LGIBUQ
         P8MDPp981gxwBL6Yl5kIFQbSnj/E+onxV/aYVZr8aX1Cm0jJrq8JWGufxBjYSc9JgPVd
         K5gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796799576; x=1797404376;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z+9fVhB51eyHI9BqN1m8f/z8TkS9wOGmOqDpTaISC9g=;
        b=oBNw5iPmVd0V3jep/5FGqwOyww0eezIOdnW73SSrvwLCNR02NVh66wc9M5XPOgToIf
         2oqVBzi57aDUJ94oJJjm88Y5lOund6U4qxHSthKxkDp4LedzFEcf9bO/MceKOEHep1LV
         lriPQkq/2U7RW5sKayPhgmlWePmQaXbYFZx965Y7YQhqG8B92FEP98pOKl690qB7EmN7
         Ua0/t2+7DUGgUbW+TRC5Ab7L6eg/6vK93B9gn36G35JBrbX3dTisKl0fbN0j24jGUr/I
         XpkZhc4SGxZ+iCjGpDgTnUnA+ZIk6so46amGTisjmLysLs6BjqdStNSct0kmUdJssL6d
         xOVg==
X-Forwarded-Encrypted: i=1; AL+hErH2EGRvjnrAeubC/ok+0d29dHlv0yDmIelSaGc9Ri2ZpE+OoqcZotWp3xueolRUEWFtAIy4seE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxTfOn9LEvDRQvrcT4bHsAPQq1eoi3u9P5uipXMsIIWwp9uN6I
	XyATw7RbJTgzCkEQwIrKPPPmQ3ND6dxBszX5VayHn7zzCHdbTXUdujq8vsRzwE3fiZUj/QWAj16
	PeC7RfaqA9gJpPjiNktCfR3CJBFTOa6a3LAfigRvmrpHfj73HAZJCP9x8vFs=
X-Gm-Gg: AZFdTZceAjwYf3thr5wVv6SVTf3UJNOruVrJynpHicqp9zMEWTC7au5wkU5B+yOMfB+
	0frAKZeMwvXgRVaOHtt4o7WI98/ENRHjQZOXN2vSHTaWmsCqUmglyB5v8I14On7YEEI4AxUoC4y
	u3kX9vtTW3Xiq0wBgwURG8gw6eCNUjbWu4suQeviKIfpifhQQqbDTDLHuSdqF+7h3Z+XsaotXIo
	giPmsVRy/XffBB/ZG7PVxliPmltInPvb58BnkXWeX0Y/BlTz1wJbp4kp1B+JysrsfeluxJjqwuI
	Cr1bImGyTG9X/k5PLFJd0XcSX8/v+lqMGEylCQuIURryWrXMvAYxRT2itfefdsFQJziw9tFDiwe
	hTCGF44MbZ0KsxG0i97VIE+mayLg3j38e3P9TEWgreTJ9OkYv1/7QAiur/DH5EdkloBEddVcqjb
	xU/raVHpCn7GvGwg==
X-Received: by 2002:a17:903:3c05:b0:2f0:4ebf:84e3 with SMTP id d9443c01a7336-2f42c54b1b0mr18685965ad.60.1796799576517;
        Tue, 08 Dec 2026 22:59:36 -0800 (PST)
X-Received: by 2002:a17:903:3c05:b0:2f0:4ebf:84e3 with SMTP id d9443c01a7336-2f42c54b1b0mr18685725ad.60.1796799576063;
        Tue, 08 Dec 2026 22:59:36 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5eb2sm9287265ad.23.2026.12.08.22.59.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 22:59:35 -0800 (PST)
Date: Wed, 9 Dec 2026 14:59:27 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Cc: Taniya Das <taniya.das@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        netdev@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: Re: [PATCH v3 0/2] clk: qcom: Add I2C and TSC clock support for Nord
Message-ID: <axj8Tzw0zqHSzPX6@QCOM-aGQu4IUr3Y>
References: <20261120-gcc_i2c_tsc_support-v3-0-e631872e670b@oss.qualcomm.com>
 <axgScXNuHBDHOYZB@QCOM-aGQu4IUr3Y>
 <CAHUvh4=UKpw0eHvZb8U2tMnMEf7h+DLtuM8Z_Hkw-=PV7tdHbQ@mail.gmail.com>
 <f7bfc7ab-2bad-4eb6-a429-1e633e8cf11e@oss.qualcomm.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <f7bfc7ab-2bad-4eb6-a429-1e633e8cf11e@oss.qualcomm.com>
X-Proofpoint-GUID: WS3iDFLOiKK-H_zgg5OdkECs2jHoo0Yx
X-Authority-Analysis: v=2.4 cv=Ut72pOwB c=1 sm=1 tr=0 ts=6b18fc59 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=_6UmqAuYYrxgAQ3xH3IA:9 a=CjuIK1q_8ugA:10 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyNCBTYWx0ZWRfX1sZUIRn76giw
 DEg2gFphwKzme5LTKD9NA8rwFAOfgi0UwB7FztReFdne68ezO0oE6zTzeKL25VP/TBCNIjSwfjF
 x0CzBtSMpAAYLoS9LFcmYnVT3AftVb8=
X-Proofpoint-ORIG-GUID: WS3iDFLOiKK-H_zgg5OdkECs2jHoo0Yx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyNCBTYWx0ZWRfX+1z+1BXufYFn
 IRg36VINCM9Sevv3mFHvMTyIcV54vlQTY/du95/Ex1jkO+u5cu5qkd1CDPbOahGDMsZ4n2Q8CDU
 oKM708XwVH6lZKCNSkH2zfXc6mzS5aTKlZAVxjX/njfuU4nduTiysVuv1bTz4Y7QgwvZ6Qzr6ZL
 jR89tHDSg4itfBd3Umj27QZXlZxqK0M8OMFZYUy5o3V09JcXowK3wK1drca3MFmL7I1uaEsdexZ
 QZcZgLI6x8Ro/K8QCZX0Qx/Yof6qnH2B67q/6JZaN4DAGPcjPdUmRYQ+/QLLqYqf93jcAG7/P7E
 xNr08Ufeasx+LjjpgEVDCNARBQ1FNNEEk3dsv3PxA8KlfHfjvbwBrQrUuZcBQRhX9DRLhm6cFft
 T5CJVIHFb55T1uzDz0jSXM9dONifHx+9L31HnFmQcB3y5aHx2ZqHM9R6+ZC+UgGX/35Y6O7RQtZ
 VAZr0kiYLB/UukhMORQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 bulkscore=0 spamscore=0
 malwarescore=0 adultscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090024

On Wed, Dec 09, 2026 at 07:48:25AM +0100, Krzysztof Kozlowski wrote:
> On 09/12/2026 05:44, Taniya Das wrote:
> > Are you trying with the latest build combinations? The policy is
> > updated on the latest builds, so please give it a try.
> > 
> 
> 
> This was reported as of next, so it is latest build, unless you meant
> patches merged after that next release?

Taniya sent me a private message saying that I need to move to the latest
Meta build, and it helped. So there is firmware counterpart change
needed.

Shawn
