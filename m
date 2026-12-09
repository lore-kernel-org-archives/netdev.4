Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843505;
	b=omE3jaxOHYVdaBqcf7+se58HedOr+Up9fnsvikkPFKDX7l0oqjFlD+CVmAQ6FwTm92Zu
	 1fGHoxreXAgjEwbMQxNabhRuXP5fei34TlsA+KOkuOB03I7fFdDjifAw2JnFXNPgoGVu3
	 IX5v3PgLuninN+qewzRmgS5XqxD7CsRLhkLvv6uYLezQwJgQc9mEUs3xdL78UXVB3iV8D
	 OSS3O30bGNr87PVOKmVtm+HnJJmdTOTNVuYnFoU562iP4bh/EKpdEe+mbUr1Fj2aYKvDR
	 gRMV/3LFArguTUiM5+HDWY3rPwQ8SbMAhTByHbuRPM+LUiB/viXgaYX8PMReX4eK/zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843505;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=DKQ5+9hnnsoPej6oz0LhKVDyGYf9scAHRWsYwsYORCY=;
	b=tMkeH45W2uqjByXivjrErzDKyhZqUPfNbvhaeeX6F2mhS/DD6QcpDmn6ZcTm4ht1ltQD
	 w75RmE+kKKjC5U78JqHd99t8xh+1MVVpTul4fpyhFCpcT1exJ1gFZW306enshEWicQkir
	 p39WHGaUyHuIO40rNRbNYRdYVIyd/c/BUEBbDLV3DLmYXwbiG6jNrPxyG7Qh2bsVGbZiU
	 pVNNnyJ8uDjQ645xzmozSE7WEMAyNlYmFIAuhZRenQRwC4Awao59nFVWeJpIAEoLkht02
	 hoH3kOlMFKgQu8FobnW5B2DJaZW6pJJ5/Gg1Pqo7sEGm9WUwdD9SIOrspkzax5pVbZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jyyPfeex;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VaKp0oZP;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81799606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 19:11:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81799606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jyyPfeex;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VaKp0oZP
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9Fsnp8724978
	for <netdev@vger.kernel.org>; Wed, 9 Dec 2026 19:11:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DKQ5+9hnnsoPej6oz0LhKVDyGYf9scAHRWsYwsYORCY=; b=jyyPfeexAdulC2FF
	t+UArB/OYYFHUfQwdIDxE3pI+xZbVx8G2j0Kh621yb4U98sfOknJC68zqS4um5RF
	KE5zNMbG36PG1cbhbgqHOPQuP5WNy5pakNHml2/u7kfVjJMVel6WVZ6AosaL1BvS
	CkjJJD0c8F98mLhCQ2Y3NaN+cHkjFTq8lV8Bd0un5IGQleNw1R8uBfiWlZl97nN1
	pSN77G3aqDS+BL2tO3FW7swHgQaeu4XfWHx6fchl8EAQ8tvYPl3dYhHXLJ0vTGro
	4W5bkU7p2Vvpv/lmwgsC/yTXXOlnQxPCo165WPJkfgnXSimGgDFJ5NmVEdW9hedg
	ECx3sg==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf591a7b3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 19:11:44 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5d5ebd4f4so2894686c88.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 11:11:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796843504; x=1797448304; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DKQ5+9hnnsoPej6oz0LhKVDyGYf9scAHRWsYwsYORCY=;
        b=VaKp0oZPKMVBR9eKixe2ylMlSke/q0SERuNdozKnft6ZQheehHYqi/Imuxma5A+pGz
         owTGqhXK+0HvROMUZOvQ9CAWZg79upIUYurOCkZoEJdpSMAYFpWGqIVfck+/bWGCjx0e
         Wpk6Dew0TGPLOGA0C1o7MFTiGa8rQUgKYguXdq3OQjJ3jzroi60OtgriI+Kc82MYk+pH
         gbBLRSaE0ENtEA6ZmOR7uyAWd6mn3Kh2ZhvWZY1iNHC4vpQ7kL8iyHTozAEJhk3a7UGB
         3V3SRiJ8K3Qcjx0hXTbuwkaRCt+3QDEntwLeO7pXoq8ZeeDFb61lGkFgK2RkoJ8CNq8M
         nCSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843504; x=1797448304;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DKQ5+9hnnsoPej6oz0LhKVDyGYf9scAHRWsYwsYORCY=;
        b=xKG7HcnBQ9wfg4tL8wuG0Th+TVZZByg2cLvDzpzXYmDtp6VsQlXlWOCxApxjEKccmT
         TtXZhdfTCspmv7Wys/IgoBUapUjHpncX2j442o85DX1fQ4W5U8KnGkDzI8u+RSVv3oYc
         QiJEVN14PRnkk16QbkhShKVFiT0XijSaOjVMpaTUd4Bw7lpG797DF896QzoLAn3vrk5+
         urbMM8KTKzbuK5ndf428QIlTO3lw4pU9kZ4RI0FnbVe9NYk/d41bkQDcdDyztf4DYe/F
         eJwKHh2uyyPwhF30ziBUCp9Tst07lUhgdK+/on+zzG/pf9Gxsvd38Os/aNaxLAjMWldz
         smuQ==
X-Forwarded-Encrypted: i=1; AL+hErGWzVS16MIsvW5x+fOsbGEvSkG6RgIGZhC+gOrgkNJtc9preRtMiTRCJuAad75B/7f4pT70qMA=@vger.kernel.org
X-Gm-Message-State: APuU4Z83RL2Y7LNTzJBjMcvzA+/0Rsy15jOn+Wq488kkm0W0MgfxO13h
	t8+xphJC4hrQVSIBpIt+10LQenruMGh/C1mjXdH2EKmdauNkLF5SqrVxW/8lPXJ9qZtVtowwqVn
	4KSDcnzi/TsG9hO8ghJb4OIzC4ZSqOoIQjxu5arXxvfTlSL7fFltG/fdd2Eg=
X-Gm-Gg: AZFdTZfNUE4EPfX7NDPpiG1pWaY5aKacZCngLNteHe2Ul45QyZEn7rALqBoOk9mmWXI
	xr+vhSj4pvmZfm1uouNHJVlgS3aRTdZRrEtalpTZSy3X3+sj5gwj+OIQII+6P/INaPJzkQHSS+g
	7iyBRQIRDgfqNbaQFKdvl7kcQOXFqxt/daCfkr6L88PFShPOZXxc6Md6MT+AZXDm+fadRcrByr2
	JobHOwNDIcieCqdbke0S+zO5c9Mvj8ary3hGDCv0Lh2qlvBFuyo3MJBrx6iuFs02ABQ1ms/BC0w
	rIIloiv8Fx98xNHIFa8SQLroLm2qwt2YHQmE4cev3RYeOOAMwSOXqqeO40ziUpQc/PJQUa5B+cJ
	oBKEWUKl1ruV9b7iYPPkkpB0ErODK96grkkoPdJBduJNT9jqlo6Cs51ynK+hPBBy7FOu+jdYAaq
	IsgXP47C4A/5g=
X-Received: by 2002:a05:7022:b1e2:10b0:141:5281:8a41 with SMTP id a92af1059eb24-1b5fe8139c4mr2724942c88.9.1796843503793;
        Wed, 09 Dec 2026 11:11:43 -0800 (PST)
X-Received: by 2002:a05:7022:b1e2:10b0:141:5281:8a41 with SMTP id a92af1059eb24-1b5fe8139c4mr2724911c88.9.1796843503142;
        Wed, 09 Dec 2026 11:11:43 -0800 (PST)
Received: from [192.168.1.148] ([68.248.129.193])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6a2b5bsm9689780c88.12.2026.12.09.11.11.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 11:11:42 -0800 (PST)
Message-ID: <340705ac-78c0-45f8-9aed-515bb0eddd86@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 11:11:41 -0800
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
Subject: Re: [PATCH net] net: stmmac: xgmac: fix RX split header length on
 multi-descriptor frames
From: Sagar Cheluvegowda <sagar.cheluvegowda@oss.qualcomm.com>
To: netdev-bot+sashiko@kernel.org
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
        edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
        mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
        Jose.Abreu@synopsys.com, netdev@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, lorenzo.bianconi@oss.qualcomm.com,
        hongmei.xu@oss.qualcomm.com, abhishek.chauhan@oss.qualcomm.com,
        sarosh.hasan@oss.qualcomm.com
References: <20261125192531.1940982-1-sagar.cheluvegowda@oss.qualcomm.com>
 <179572118090.3135.17761933543011019663@kernel.org>
 <918490e9-21cb-4ca1-88cc-f9e1507d920c@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <918490e9-21cb-4ca1-88cc-f9e1507d920c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: OAeUx0wQabj6YzCPcIJHN2VA3x6pm4cs
X-Proofpoint-ORIG-GUID: OAeUx0wQabj6YzCPcIJHN2VA3x6pm4cs
X-Authority-Analysis: v=2.4 cv=B4MsQ+tM c=1 sm=1 tr=0 ts=6b19a7f0 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=djYDpCgIitZxdph7ACYjJA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=JL5vLYDMviJG9gMARocA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MiBTYWx0ZWRfXxT4j5a5vlj7n
 hHjwH3O/hMU5bEg/Cn4HF34NX+HNl74h4UYXxYVOZL3zAbbvBRvDlmubSqDVypU26GOe8vgmyrL
 p2n65Z3btL+1UlbOxH+bB6zNOtn1szo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MiBTYWx0ZWRfXwUf3F3ujBAE8
 vo2VxUZ4lacb6ccC4aj4+p9TWRtKBKYcoA2h8m2bvxEu9/HeDlTpV6gm8HRiaQYy4nu4FrswpvG
 QDlEtwGWfMBtXcBqdiDii2sdHeeLYGFbLm5d5utYtLzDAPYEz7hH312bMrfUN6UB1XNZ0inUOQj
 CROBlovu9fnOSdv1WE/3EISbxJkmIL1x9OhNVlnaxpKWfyo/lME/Zd7nkfqD+QyZKA2ANA4qRib
 vjGAsm/kri5wmhD7Q67E0zs3eEEMuz2aXht9WdeZMa/Xr7kknyiRV+MvuniaB2h55f5oIB47vpi
 Nvj6ya/toGyVzJei181JHONVZ9eqyToJoBOH88REzvH0e3ySydqi6L2Bp4v6vVeSa93p0Z+i9cF
 6OXG6/4Wxped08BQgqFtFVinGtAfSTp+c1dwbvoN2qjGh8l+LCX/rNS1jjV1U8b5503tUey4Fm4
 +I9OSE+YC7Mxbn9d30A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 phishscore=0 adultscore=0 impostorscore=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090072

|On 11/30/2026 12:33 PM, Sagar Cheluvegowda wrote:|

>> A stale read-format des2 is a page-aligned DMA address, so it gives HL=0.
>> That leaves the question of what the hardware writes to HL for frames it
>> does not split. Does the databook guarantee that HL is either zero or
>> accurate in that case?
>>
>>>  		*len = le32_to_cpu(p->des2) & XGMAC_RDES2_HL;
>>>  }
> Yes. The databook description of the RDES2 HL field says: "This field
> contains the length of the header of the packet split by the MAC [...]
> If header length is zero, it implies that the MAC did not identify and
> split the header and both Buffer 1 and Buffer 2 are used for storing
> the packet". So HL is only non-zero for a packet the MAC actually split,
> and then it is the length of the header written to buffer 1.
> For the two examples:
> - Non-IP packets are not split with the L3/L4 split mode used today
>   (table "Header Payload Split Support Depending on the Packet Type":
>   "The DMA does not split the header and payload").
> - For headers larger than the buffer, the SPH bit description in
>   DMA_CH(#i)_Control says: "If the header length exceeds the receive
>   buffer size, the DMA does not split the header and payload".
> In both cases HL is 0 and buffer 1 is counted as dma_buf_sz, as before.
> Commit 96147375d49f added the L34T check because on a single-descriptor
> non-IP frame RDES2[1:0] holds the AVTDP/AVTCP bits and not HL[1:0]. This
> patch keeps that check for FD=1/LD=1. For FD=1/LD=0, the "Header Length
> Availability in RDES2" table says HL is in RDES2[9:0], and L34T is not
> valid on that descriptor, so it can't be used as the condition there.
>
>> [Severity: High]
>>
>> This is a pre-existing issue, but is this des2 read ordered against the
>> OWN check in stmmac_rx()?
>>
> This is pre-existing and independent of this patch, which does not
> change the descriptor read ordering.
>

Hi,

I replied to the AI review above on Nov 30. The first point is
answered from the databook, and the second one is pre-existing and
independent of this fix. Is anything else needed from my side for
this to be applied to net?

Thanks,
Sagar

