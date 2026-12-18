Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797564519;
	b=nZ88/Bf1Y3a78poSCNO0vP1vXrLHeWYS2L4Y8CSSXUgpX2iQ5qGymTH9JJ1/9DzC+wgx
	 C1es7o/nyEuKKexF3J/q/HJkOKw+jzBcEPR5zDv6E9naSmPjNUlm05787ZEkY5adsM67l
	 9CgJhxcq8mk+9HxwdUKnCTX+fTCwdpQYXJ5O+repPSC4PEoOGQ0mdePkbhBFIDHnZljgD
	 2dOFEi4DkpQ1m8FsCFVsEbykledJhCNFLv1VeadmRLUG1zZHJbLM92hvobrObsAyR6Ozl
	 JHkuzMzsf38Asw7v0iqc6ua6UzPT5Y8898QyFn9hVhWOt/p9V939d8kK6u5I+MRrNZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564519;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GvDBw1Hhn/Mini/GPO319NOKd9NKW5JJhxLBKmOcYfc=;
	b=GMe3VV+krv0BQ9LDxN77uo/x5DaSl6CFW9v1SU3FzgSjqufT+8AKjreTFYV4DSMy2e0c
	 ZPh2+EPoRE6D6q9NR5auTpTcF4UTIaxwPryR3dXn8s+fxw5Je5CBKb+soFBJ59mXqVEdj
	 kHrV38gUquzdhANBOgm+11utI6jgT7GSLC5mRvjnz7hB/x2/m+bbOkGYxhHFO8ZvpTHK5
	 Th1FFZW4XDV+qGZx8UEKL7igxOe/lf7p9fxnbhr2Wl16izOKBCDJLmWNjHWYBPMLTPH5V
	 1yt5zIvru2PM8in0Hx6Hp964AY16/yVpfVc8avQfMeZdxt2bM6NuNA2SSUd7dMn+C0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nhozkfoP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TED2BCj+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E5E4606A32C
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 03:28:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E5E4606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nhozkfoP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TED2BCj+
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHNu5XG3644297
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 03:28:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GvDBw1Hhn/Mini/GPO319NOKd9NKW5JJhxLBKmOcYfc=; b=nhozkfoPYrhjO2R+
	J8jMUnuYzP+5OtRXutRJvFagRnK5h7ly6wYxljutilk1LZb89aLwqdqv/UUXTPXf
	GbFZ10+dmzUPivYZHQ3WN1lXBec82MFq0GbihWcYpOUpqKfeqHSxvk2cwZXOXZjC
	TXSYD1ccotdnAcDLZRE97kB95NVwnn82MFoMIpK1MRxr4lTlXg6woEfRdMxO3CkD
	mQh++1cpOWUBdRZ/VptKJ686LlUaAYgMh3ivKCIHGBbpW2r6eBQ8aerTivP1gmD4
	xH0EdDUrO0CIgp9nB3j/mCcA/00W70/R59zVJ2uoGhOFrX3aMOPiFAeYI7+30oH6
	1HbTtg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7h9k10-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 03:28:37 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f17334f36fso13967275ad.3
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 19:28:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797564517; cv=none;
        d=google.com; s=arc-20260327;
        b=IQDwxlsohP6BLe32pdHF3dtLSDnVoAwHOdVNz0gSbsx4wLPmAOdPSIiZgXR8Kmospb
         DY4OvjV0eLpDHWrtTdBjvfvVtjDLrBgj3xb09AWFJ7lbWsK/wcm9L/Q/IXwB3I6jU9Jr
         eVnN56fEwAGzgMwrrmSBaUYX+smJEHFyyDNYu4gLMBeJkRkivdeEgw14/oMi7vLKPnov
         Gs3TfmeR544sTLPMRxXbVyYJANHfshVRzESQ6nPr9QLWFmtB8FoAIlAZlzZAj2hOCbIo
         T0tN72rEfKSs1rPl2gJGbY3QrLSDAQvXYWTQYKSR8LztzvexmmGaeuzbqbHVURKLsnm2
         TSJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GvDBw1Hhn/Mini/GPO319NOKd9NKW5JJhxLBKmOcYfc=;
        fh=s3NOH9DZHJwjGLDnkOy+4KEa8ejofDtT1dmnu1mgkTI=;
        b=KVCXoiC3JG/JpB6H7H1JtVZ8+NqIONo8U1karlKQzqqHZwaUNmS8t/LNKRKCGn7vQE
         v7/KkLlYznZUH9f3EIkXSKkZXyau+y+TDGLhnyL1kWUAc/yRt2byMDMmFyH10YL9Evbs
         m0A4UjqvBJ4PbCUPZzYDTN+xIwoZmbpQ5LQnM9T9k/dXOOc0nmFuwXv9ix0DecShfyDN
         2yCbYM/onfMEyOL4Il/uMsFWoQb0Jp6+4Ab/H/RzZ11Sz1xFbVdwICmPTwSSTkSw36UQ
         ftPB2JiFNmGsnOlxrtjnJ4Bz5hECQ0Uh8T493lCYr7KCSJGsJcs3dWNKb1h+dKuJPHFn
         6Drg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797564517; x=1798169317; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GvDBw1Hhn/Mini/GPO319NOKd9NKW5JJhxLBKmOcYfc=;
        b=TED2BCj++xPoHhSDhEoRLS9W5bKgYuajyoCka0hDjRvOOS4zN2kGuSgopXNmxWD05z
         rcnNAldVD6VKKA24PjPOw+Fn/7TY3oIw6WKpOLHZowK85clSO4x9MvEeVBN/sfU5Wl0R
         i9Ir8iPehDUwh7RF9HtD3c2McZELhO6JCyDJo7/5RPYnLYeHoSM/pX0n8ivkibzvGsLw
         v48FgCZtpTE59MFMTctGvxXR/vMaLxkB1TU5v4au2Ct3arylp8o2IJigTbr/No108kyl
         25aNJQqU93JvoS3ULceqfjX8OKhlzjUXQVR8L/cVxYDv2X4fY8/yK/wlWLobHSXbw/zE
         p5Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797564517; x=1798169317;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GvDBw1Hhn/Mini/GPO319NOKd9NKW5JJhxLBKmOcYfc=;
        b=0UclYk8a82CZ4jkEcy4wQVHto7pXq4rytLJbGM1VkvrT7lsZPeFkOrt8Q+6MeVGq0P
         Xb1VBN26frBrekpagdkF8pPScOrjKSnX6nJ6G3y/lzkeC/UTeVaNK48xQWLG2f3RQ7zK
         KAbNpazgX3FJ8jGtVTNgb/ca3jVVWbZGU7TzHWOS5ogVOYeGdJePiQWTG+t2JCCxX1CC
         FrPTGuN+dclHdGAf52CzY5d7yRZGSkYVw3BkEOjYit87KHXeco0CcTVvvS1wWsCGy0mi
         7/EOSHjRalJdm+gcZWQ2G7mi39/gzCAWL7VFXagQh8FUHBpdoMSigYNDc/6xuphzdCE3
         DAiA==
X-Gm-Message-State: AB4q+uHWbu0RRP7QGpZcCxkMo4xLwLHZW3ALOUO/ELiNP/+1P5BkA267
	9E04dpXtSlsM9GG+EUmPx8Ot7ovjYqwb+nlmPPtXTiHlcwwr0AlMB7ILtpVgiVZHK6DTEIMRwIr
	yz2AzKdHLi10nuqbSj4dQvjgtlpS6HaZdfLcXMjaWvCOfaiFXuGX8I89zw1HeQASsrsLLqjtNwO
	GVKAwbtUuZlelSlWFKiNoOShoBdOwScAYp5Q==
X-Gm-Gg: AZFdTZdTUOZ7RZMFtdjK12Xq9pVTFx919t7TdmDQP+EAr6SXWcN+nGun48SEY0HbkDf
	EI4Dc89Gku7M5qKgKrvGSmyFHCbjSlhNeoLH+N/1U9HautnsQNFpEZ5+A287v4YSmifijIfUP/a
	Ow4m0hctvUXzlVxuMpIiz5JB9aE9YxIQJd3hJf9azJG5hyfbS3qn2pv/QQVp5dGmjd1LgK
X-Received: by 2002:a17:902:cec3:b0:2f5:63ca:fd98 with SMTP id d9443c01a7336-2f56b6c1163mr7039245ad.65.1797564516987;
        Thu, 17 Dec 2026 19:28:36 -0800 (PST)
X-Received: by 2002:a17:902:cec3:b0:2f5:63ca:fd98 with SMTP id
 d9443c01a7336-2f56b6c1163mr7038945ad.65.1797564516483; Thu, 17 Dec 2026
 19:28:36 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214044029.39567-1-zhangfei.gao@oss.qualcomm.com> <04d2e8f2-abc5-49c2-a4ce-47c4fb9b4970@bootlin.com>
In-Reply-To: <04d2e8f2-abc5-49c2-a4ce-47c4fb9b4970@bootlin.com>
From: Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:28:24 +0800
X-Gm-Features: Aa3M54qRdl12eNgXOxL5J1Z7ejgUl9lzxIAsdwks4idzmqnx-ym3D2xxhwUsiRo
Message-ID: <CAFkd8hu-UBsd_+rF06eTKhr3R9uiGrvW4LLdBf1kOnSqzARNVA@mail.gmail.com>
Subject: Re: [PATCH] net: pcs: xpcs: wait for USXGMII rate adapter reset
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: netdev@vger.kernel.org, andrew@lunn.ch, hkallweit1@gmail.com,
        linux@armlinux.org.uk, davem@davemloft.net, edumazet@google.com,
        kuba@kernel.org, pabeni@redhat.com, Jose.Abreu@synopsys.com,
        shengchao.guo@oss.qualcomm.com, bartosz.golaszewski@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxMyBTYWx0ZWRfX0tEyvUE/E0vK
 igxXYh2y56daoOti0BYWd2rExk+VFZuWboGVY3kEanvHSy3FRq4wScLgkDIDrXLOZPoYdN2QKu8
 4V64Txga1ek0NEEal88Xp4skp6QyKEm/yI0psVjoj9EmQeR87ulvFs2YHi/1HvyfUaEi1sVs+Rg
 5wBv8yUHIdoCcnnRmNdDeVpOB74DrVc32D5lUODvqrUnXZCkAHWvtBj5Hl89JaO/OsdHoZnEqdT
 XEFTOekLFY9Z/AGtBoVOmP+sJLFzptlnN4zfwjC1GRETDIyTjrAFKfEnzzum4z4JRgXvroO4T7A
 5rShQLXlXvPHd0lR6HMyL2k0UlFSKPoXtYf9vJqvlLgiOtZgRegztwhwyblbVXCgdl06iWuT0IK
 AFoeUJlnHAQqolQMZX+Ki3CG+scy/yTGBL/2f1B4c6NE9dfmRaS+LROcjCPUFMPukS80REDDE80
 3Oxg/LExIuFs5hFGX4Q==
X-Proofpoint-ORIG-GUID: AVAcmrxFBFnnOYpaKiBisqg7XyGXGx5J
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b24a866 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=P-IC7800AAAA:8 a=EUspDBNiAAAA:8
 a=8z1sRYE4LW9QL9Y7wfMA:9 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxMyBTYWx0ZWRfX+nItOD3a1W/c
 gWAV4wvmkrNIr7VsbUYQSlnIgrTpXo7vqZe5iW85ymjNQiJnjNvCwEPZPfBCaUXaq4tMoO5/NCE
 7QQ1jc6KP5I1Yvnzwxma3335WcIinP0=
X-Proofpoint-GUID: AVAcmrxFBFnnOYpaKiBisqg7XyGXGx5J
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_07,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180013

On Thu, Dec 17, 2026 at 10:39=E2=80=AFPM Maxime Chevallier
<maxime.chevallier@bootlin.com> wrote:
>
> Hi,
>
> On 12/14/26 05:40, Zhangfei Gao wrote:
> > xpcs_link_up_usxgmii() sets USRA_RST and returns immediately.  The DWC
> > XPCS databook 3.41a, section 7.6, step 18, requires software to wait fo=
r
> > this bit to self-clear before continuing the USXGMII link-up sequence.
> >
> > Without the wait, the PHY and PCS can report a valid link while the rat=
e
> > adapter data path is not ready.  This was observed with an AQR113C on
> > Qualcomm Nord: the link came up at 100Mbps/full duplex, but the receive
> > counter remained at zero and traffic failed.
> >
> > Poll USRA_RST after setting it and use the existing error path for read
> > errors and timeouts.  Waiting for reset completion restores receive
> > traffic on the affected system.
> >
> > Fixes: fcb26bd2b6cab ("net: phy: Add Synopsys DesignWare XPCS MDIO modu=
le")
> > Signed-off-by: Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>
>
> This looks legit, however you're missing the target tree (net vs net-next=
)
>
> Can you resend accordingly ?
>

Thanks Maxime, have updated in v2.
