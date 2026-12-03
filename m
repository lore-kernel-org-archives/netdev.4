Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796301428;
	b=YFc9bipj8Y+mFvlwe9KnvdDMGVBaqWeDj5Am/ZQB4o7ULbRlBvrKU8rifOj+HhikVDJj
	 TR/2XyjjOpqPTfJ4ZeYOEVeN/qO/PuAZy/G0EGWywe2jbNBHnCXilmKg2Us5kutppynIQ
	 IFEGv/1iD3NTtcdCuugu/rgARMYi8B9VLR/XE5MR1AdRdhlOjFXUcb3k6k81MlEog1FzO
	 BTHIfQDPaTu5spXifkpUkn0fu+qZ8dKSKLKNzUVvuy3IVM+9BmbDa5EskyVIi0mZ/hstw
	 lEoP+YcH4Gu075tqsGJ5zXYOM1PwlfQF1GcWd13EpZy5OHfMJ9pYjMdERqV04rYFKvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796301428;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KFAj8nDJ0TMPORC4j7hz/7WSgnR+3O22VMLTYvHM6CY=;
	b=YixW7Px/vwh3C8JF+Y9/AccfWkNwMkiBuU4qQwOO4a5EuCENmAfO8zHoaOHYw2KzOIMA
	 xjOyTNbXg07yNmVKK9uxku7sZtFF+EWzi0UvLT/vhRlWAoT6bJSAaObSI7San1fFdA/hj
	 dFUQWrugIxiTZThI804xEIgRMvq+LWe4xep5LE/Aa1Evu3tZ2MhHE9bOsQaHC4myWzzjW
	 pBpxCfPWvYTd2eHvfW5yD3Xyk3NGWe/xKI/amYEa3VdEsUo7NN5YxSP6LICrvMEXoZ+kg
	 gzx9hNtol1kwbQoIyV3dIwdf4H94afdJ+OQXICCECSrzifPEOWPzEghmsagObSVr1lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SPCHnF+m;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EcqDW0WO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D41C606A330
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 12:37:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D41C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SPCHnF+m;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EcqDW0WO
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AG7SV1873640
	for <netdev@vger.kernel.org>; Thu, 3 Dec 2026 12:37:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KFAj8nDJ0TMPORC4j7hz/7WSgnR+3O22VMLTYvHM6CY=; b=SPCHnF+mYYJSzR0A
	HJO6EXsZGVGNuC3wHYwbQPuKul3FWVqEhVZrhYbx2Ce3RDGQ1azsk/dXiOvWqSZY
	Ms8JJjD2wr0yNKLeZqNqD8tGixPNJ1PcVqRbWvic3D6pH15tiYnHFZ3k6e5JUvim
	XCbF8L3aAYweUbjCENF00flHTnj+HnEBcGCtewpZj37O4PEav90dAYffs1UOBj9X
	Z6XPPh1PSvtnpfLuLlYpRkuzDgxcaCfnFHfcYUR9ft+TZTpwuOVPGkR3oJqLThCc
	ERsHTLANatXvZvxS2glzqf6KeZYgSKB/lPtOlHvzFwqVeyWA2142VkpiVcle00X9
	LtRZWA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3f29fds-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 12:37:06 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9495a4540f2so112066385a.3
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 04:37:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796301425; x=1796906225; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KFAj8nDJ0TMPORC4j7hz/7WSgnR+3O22VMLTYvHM6CY=;
        b=EcqDW0WOV7d4Y9MbZMCxt9ZrWFUMcGTIWF0UfIpzVsZiPGir/2M2UnoB5sgv+eG8ih
         MYzRlfVU8Vpohr1A2Jt8/tAuLdisgW+wozJ8zEIFFj0wd9px/lI+sW0AO73BzLj8lT3c
         vKy+OYypyhGM6/+fkCBA89S3wf9ulsAZRAgTFugR3nrI66vOkb6272d47aQjYAnhH7vU
         w5l5cMcaxQoDhxj7w7EkwymzlaU73LGMfygEWc9QhlxzBqvFpHa85FwPxvCRAla0B+pA
         d+2s5Em9DR32rbE4Qa/pXOiBAa56fD5xdQqP6AOdy+eAbfbUcZPdbm0IGw+pQXFJIa4L
         lvIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796301425; x=1796906225;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KFAj8nDJ0TMPORC4j7hz/7WSgnR+3O22VMLTYvHM6CY=;
        b=B7jCfzp+KgyxO1JFkSayi3bjsG4g6bH+TRKoOr/v4LSmqCncIC6c7Rmgf+wwuhoSOk
         5aBsMlHz0r9vkdwg8thjgGokMEKb0T9XLXAH+cFsnv4D2BJrvjTisYJ5XMxXJVeDSIMc
         jTlppZ5QMoBO7NsLHY3OeTT4wrKtmQ72HbULi+evuTFuFjA9M4TwCIOSXURu6HkUDx/6
         r4A7LnRTERAWGe1LqUBZY+EPg+rCwRL9pAgGwnp7Z85Nh/6UtYToqOSQZ5dj6PrjE1x3
         0dkoH9LxvoGxkp7sDYs8oH5WqlpJaLjwGAUCWn3DflLZXD3N9ouPqhgcI6tsylnRKbek
         yj7w==
X-Forwarded-Encrypted: i=1; AL+hErGuDo1/BXWYtislCLCugCA2wCa6C6JxFoXBO7Xv2DJrFkQ4RuDN+HjgxveVaF6Hp/QHGfcvnRk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/7OHG+ZVocd/thr4FKJ4tG5Nl8lrIMKPrg4/hHLfCZECU8/W+Z
	mvS/q+/CsWR42pzo5WfCpsvj1aQeAj6W7t/zlyP/O44IMO8gynByZ/PLHFreZ+6VGxvCAZfgwLo
	zpsMwgA8RpGiQqe/EexFae7Cw6kq3wFTk9qdlSIBUynWUJZV0cuPFYRsf65U=
X-Gm-Gg: AZFdTZfZglPCj4+IjNURJogdddN7+llQWxkn+KVrpnmYhL2a8aWNf/dUBnYkm6sL+2z
	2/w5adnJISbSsAv2lZY0m1QMPOFRcu4nyhdMGhxQQKIUuq06xW1wxeB/4H/T/oySKpeqBW2EAUm
	KUb6/QYHBsQPPJJyGMcpjvl+D2Guaqvex+EDPq35of7l6KAfx3U80aOjmyyjFS87RhKW68HSyHD
	QZlQ7mHrROu5cGnt0TpsxCz0iUpZ+FQTokN58AwlsoehCwIm5Osz59MYP6n5GypWDmyEUP6V+Lx
	n0bXxC7tr/GMWGkCkJJJw0MU9wmY2KiQ4Go2AGGGspqulDcm+Xc0u1aUdQXFrAWxixrqQ20l8jC
	MTlTwRj6JxnF4GhEaTOaF/mOUj6t/z49B2OAzMr5py5yzIiWwCR0laGD2zfH6TEuCj2OPVw==
X-Received: by 2002:a05:620a:318a:b0:949:7a4f:1604 with SMTP id af79cd13be357-94a747037acmr313601585a.5.1796301425211;
        Thu, 03 Dec 2026 04:37:05 -0800 (PST)
X-Received: by 2002:a05:620a:318a:b0:949:7a4f:1604 with SMTP id af79cd13be357-94a747037acmr313596885a.5.1796301424776;
        Thu, 03 Dec 2026 04:37:04 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae67bd3sm1444823066b.27.2026.12.03.04.37.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 04:37:04 -0800 (PST)
Message-ID: <d7ac05c5-2dfd-4181-8872-182a910ad368@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 13:37:01 +0100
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
Subject: Re: [PATCH net-next v2 2/3] net: ipa: add IPA v4.1 register
 definitions
To: robertijtsma@gmail.com, Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Alex Elder <elder@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261126-qcom-ipa-sc8180x-v2-0-89eba621da95@gmail.com>
 <20261126-qcom-ipa-sc8180x-v2-2-89eba621da95@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126-qcom-ipa-sc8180x-v2-2-89eba621da95@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1MCBTYWx0ZWRfX2mi3Byh2qLbG
 TKT4vlkwQh2H2AY6AAPI5VXxWY4o+HYMoRhguVFhDDbPvix74tKAo0EEXzh7LRAhaXrALvWQLmh
 Jm50/SUGCv+WMdp3wazZBJOtAtZ7my6QQM5MrQQ+aFUfayybNZv+qo6My0A+cHPcWwrbtNwuUm4
 I8Is9R+H+ff9kg33QfpP3MgECPwSllzzO8aPFn/xhyDLPqly7UAlHa6FZFYUOgXfUgUl6nf6wqb
 N1MqUj6ppMpmROD0j+XIY9tveoAvAhjDh8iF4RZLm7izGDMBhtRyMJCNrqeWVrnb978EpSDgqFi
 XUFPGDb6fKu0/6VHtDbrAKpLG2fbdTsIJvtewvMRinc+YCcuv3nwnPJcq2ynsey4KU3vibo8loa
 34Rlg97RXsCLdDtH6ZCooA4njzAChsmnE/3sbFjiqog+F092VwfVG+jFaeLz+5Bur59b3/mgvnH
 Xc7frdA1aqw8EYiKlFg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1MCBTYWx0ZWRfX1hYJQ7BDSPRE
 IaBigUTkJSnbdazzOexFcrX+TnnwHXhNEJpmtAupg2nYJK9k6lWsNtVl3mkXdxuKb+TqQH7WG1R
 PMGGEA4aG0WpI17+r01LfRgsNt78wVc=
X-Proofpoint-ORIG-GUID: T7BMw1h_iYNMAeeSfJ8nTg76LbYAo6Ra
X-Proofpoint-GUID: T7BMw1h_iYNMAeeSfJ8nTg76LbYAo6Ra
X-Authority-Analysis: v=2.4 cv=QYPzLcbv c=1 sm=1 tr=0 ts=6b116272 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=pGLkceISAAAA:8 a=CJwFIsqYXYCRT-2xNzIA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 phishscore=0 clxscore=1015
 impostorscore=0 malwarescore=0 adultscore=0 bulkscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030050

On 11/26/26 9:14 AM, Robert Ijtsma via B4 Relay wrote:
> From: Robert Ijtsma <robertijtsma@gmail.com>
> 
> Add the IPA v4.1 register table (ipa_regs_v4_1) and map IPA_VERSION_4_1
> to gsi_regs_v4_0 so SC8180X IPA v4.1 hardware can be driven by the
> Qualcomm IPA driver.
> 
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
> ---

FWIW I am by no means an expert, but I threw a clanker at this and the
downstream kernel source and it was happy.

Konrad
