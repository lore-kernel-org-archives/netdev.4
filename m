Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987295;
	b=376mcxraa05vWN4QLG5qecCrfEf41gBXIaH6k4xF/P871JkUqgxSTZObN/EuA5CxgkBi
	 DUxhMc0raZWPItkwG7GLNLDxYiIemMSTq184u/s3NN1HE8BIS4jnafzlimE7ZBxA47Xdx
	 GiFk/LpuYY48VEj8zIgIdmqLYU+bQamV4lizerJFMWPejy9SKUfaXAdL6CWDChzhA9a4A
	 jodEnlvRx0nvGce3MY48XlxTJnHesU5h2a/PhYLhU6A5/hx3SRuELzTD+yFo1nkvLy1Li
	 UsV/FTi6qf1hlP93vpdrpbcfPO42fCxIG7i/FGF2TTT5e9hx+PL61ACRXudxfDfOJgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987295;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bCWyK1UrR117+KYRvsoO7k8VvNLah/df+KxZvY07o30=;
	b=hM+hTEXRpoJB/OyuS5M38J7wykTyIZUtIWNcOPOtbgA+35W4vLF+N3my5hRVqmYDQPMe
	 XudusdSpcYo9nmNhyYzAqMCxPwwk5sx7YMUPT6E7118q03YV9mDk1iwo0R6aqoVSCOdJA
	 VslABg2fCZbdTPOfdoFBF9GH7uQHbAmolOfvvCfWg5gZ+fXtvdTGNjqnt1mshuN7tD/yc
	 sHLFm7Ray5neQnysf/Pq27N2bYT+yngOJ7S01avg89ox6iY+uTbCK08pYHOqOAdRpKGMB
	 ehgONPkO9GHCJxwnqvBiHGCr3iihf6f35KJAL2I5h6HMbCGgDxYabtb21M+MycNxhXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R1TBHSM+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=btWWiK3B;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D40F606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 11:08:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D40F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R1TBHSM+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=btWWiK3B
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pQbP3882595
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 11:08:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bCWyK1UrR117+KYRvsoO7k8VvNLah/df+KxZvY07o30=; b=R1TBHSM+M0lW0AAT
	W2XEc1GfT/CuCcbdsheODAjHAKss/Nl6ORA/z68llIKSzNxhZ2NExJSlLCpYbIto
	nqxFH68NVMoL+0Lu7j2GugqR3m4acgXgFk97e+tFYzoWlYEG5KCFakOUmIR4zTsq
	A/L1Tui1S3ZeCApDQtcL/i24KACC0ZKmlER4yf2DVwujtA7CzeQmH4+t6dbvcAE2
	LOcWk4Lk1UrEUigajs22rat24HxFZPPiqUGFt8SfeUa3uGYmmIkb38CKXVB4ZhNz
	awSkZH+aWE7tYMiup8/z/RdB2aYG6+7f4QM82mPSU6dnklNNynF7ejMT6dnN2ROq
	+6mmyg==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbsv11rh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 11:08:14 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdb8e8bccdeso625392a12.0
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 03:08:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796987293; x=1797592093; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bCWyK1UrR117+KYRvsoO7k8VvNLah/df+KxZvY07o30=;
        b=btWWiK3BuE+Nm/CcFHuc/irgMmBIXxQOuuzxnw7Xx0SV/CEz5FzI3MUDwrkw/M3Ebv
         MN/JhLdBDr4Bnl2/5J9xiLznqSXxf5FUtMOSH/t1QA1fZG5mZQuqvJvs1+Ve1FLPeymU
         WFJcGFVg6FwQgbWwmtpxuQkagFYxxWnLAH1y0Uim294zWbcXUNmFsnnqFKIlj/zLQj5I
         PW1zqTNmZzaE+9G7uTY7NLrQ7fHJ26cUo2tK/vF4Ado8Sec7JYnsQr2JMx8PEGp+p75U
         vQALzFj7aIUZDZcKlENAwErtirI1Kdu+fKmgtCT8VsKuLcee/jruqnOKjVT9ny1nTLu/
         AIKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796987293; x=1797592093;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bCWyK1UrR117+KYRvsoO7k8VvNLah/df+KxZvY07o30=;
        b=fSbZB/FIlq21RLW1RAFE4t7SfkZQFAIg2w4jzSeTx1h2bWwpUXN7U4lsvIzEM1WlmD
         Vrv1fTDhItPKWWounI/FomkauITXeDy6geo58nP42OlIijIjq0nAwlGaDVkDgvTqbTRR
         oYCyX/tEUYrn5yxugAkGjTCBeFdWIDI1YJVjxtgqB3p8nDy3VmuUaEB1gNm5zriX5dIO
         jW1nji/ae5w5EQsJ86IW9Amv7FlJ/ez+Z2q3g6HXI5j4vjOeUNZSXDN4H2UHig8k2NmT
         x2dRP45GDQ58/y+eSW2AzzTOAc2IXaTYNC5l0y//WQZ3eegFyGQ9tLMihRsCX69jxn4w
         KI1A==
X-Forwarded-Encrypted: i=1; AL+hErFyJPqFbh0UBBq5QJX5ojuC+RpDksP/gwtG3BJYhLcumllxh4JtafAkBi2fxP2ZorK4MtU5VxI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFm5vrCnwZ5azpVEnud+Wb7Hsv50X04EW3E/HkA9NJPNGQe+bft
	pzFEd/KRHWEa8uQkX4FVe43s7mC7d5LqEBK70RcUjkrQDRnWVtcOD4DEoW67YgGCRflzwGOGoEL
	e2FvZwxWxM3pagmbMoNC27ySpYw/m+SigNs4v5gUXd8smsHRxOOIp/JjSqB4=
X-Gm-Gg: AZFdTZcQ1TilAqvKx5qnwaG7wAvotDnfL593971rlttXvR1Rbulokd3X53BnfFJ+AHa
	KIk7C8oXGuLbsVwnQqrV3XiQXPWDXq0Q4A4Y5U72HfIQQiUPcjQa2eN8cU5oV3wRNzfusugzRh5
	7zm0IE5yVyOypobXD1OGDpV6jvbj4mzH3s8gJPAhHtTAB/UtfYddILZcgerDRe4fl1YymGQsv3D
	YE0pGj93NlPFxbnOpAhnXGZXZ7Xc62tu/vywZUyNMiDRdHp+/x4J3BykAcqWuE7y2vc34rwX1ph
	mpZheMQG6GwGVt7avAvNKyh6pedX497A8apR26vGx155W/UhjgHTmsHXcSyEU9O9rL40bbLLjcf
	QN5D+HZBdhvYhkh0g9JbW2fRgLKwm6mwpbJm7tQfRHRxNUX4PCPigGv2UcjuKp7nVTS/WPyG/nt
	n5zPOmKiM=
X-Received: by 2002:a17:90b:4e8f:b0:3b3:b704:119c with SMTP id 98e67ed59e1d1-3b8ba7fcdddmr1813088a91.37.1796987293456;
        Fri, 11 Dec 2026 03:08:13 -0800 (PST)
X-Received: by 2002:a17:90b:4e8f:b0:3b3:b704:119c with SMTP id 98e67ed59e1d1-3b8ba7fcdddmr1813064a91.37.1796987292939;
        Fri, 11 Dec 2026 03:08:12 -0800 (PST)
Received: from [10.218.31.237] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf487facsm3207893a91.5.2026.12.11.03.08.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 03:08:12 -0800 (PST)
Message-ID: <77c5008b-87a3-40a4-8b28-ca54fc500e96@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:38:06 +0530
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
Subject: Re: [PATCH net-next 3/3] net: wwan: qcom_bam_dmux: enable QMAP if
 supported by the modem
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
        Stephan Gerhold <stephan@gerhold.net>,
        Sergey Ryazanov <ryazanov.s.a@gmail.com>,
        Johannes Berg <johannes@sipsolutions.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller"
 <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, linux-arm-msm@vger.kernel.org,
        dmaengine@vger.kernel.org, netdev@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
References: <20261203-qcom-bam-dmux-qmap-v1-0-abc2e80a03af@oss.qualcomm.com>
 <20261203-qcom-bam-dmux-qmap-v1-3-abc2e80a03af@oss.qualcomm.com>
 <CAFEp6-0y_p6uERq-RG0ivxijGyF3ROYs-R-PeRFh0Ry38ifLZA@mail.gmail.com>
 <8acb1731-4ab5-4a4d-a275-ba0099eb917c@oss.qualcomm.com>
 <CAFEp6-0foqcPHsqqrpfsh8ZFSZNY7Scb8q_R_qd2sGfJjj9ycw@mail.gmail.com>
Content-Language: en-US
From: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
In-Reply-To: <CAFEp6-0foqcPHsqqrpfsh8ZFSZNY7Scb8q_R_qd2sGfJjj9ycw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: 31u8I4eEOlimHiVnx6_7-7VRL5UBCD_Y
X-Authority-Analysis: v=2.4 cv=EttHPicA c=1 sm=1 tr=0 ts=6b1bd99e cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=e5mUnYsNAAAA:8 a=EUspDBNiAAAA:8 a=0GLngEZdF33bXnjAhpcA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=3WC7DwWrALyhR5TkjVHa:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NCBTYWx0ZWRfX/xmpRYmcYZ9U
 k9pKIgLszwq+Vd3fbvWd2a673BrQe4xTTpaQDuoUz65wQZNCwmN2je3G3dwyyqy/DSpxUk5WNmo
 sZyt1WcVqdTKsTpflcZu2qjRqIIqlneqji5WP5F45R9oiYJvKD7FuHQ9nwr5p6DAZNj0teyrgtb
 MmIp0dMSjnhVza8RSqer1SXX/MMgmgOa5xttEfIya8GazsQUEBg3JCdrlv6IsGA9i3LALVrseHY
 QdcZ1RWpFQ9JayTJ01B6h0lThom+lofNm2W9Zd1Tyy/Ods9O5J/FFYYABSIgKf1nj425PsM2Vtq
 v6+nOawm+b0MkF3Y+ZZXnZ8qQvWVLHipBMYSVFqY9AWLhVD6RncULzc1vicGueKtJkEnAmX8fbK
 c1xYnv9vY9Em8GUAeL1Dp70ekEVvK/2EG0jfJWPs4sHQTTeQ+W/gdqxCj25iXg9onXKcEPgHTxO
 4bv/xtnWUN4Yb++HxRw==
X-Proofpoint-ORIG-GUID: 31u8I4eEOlimHiVnx6_7-7VRL5UBCD_Y
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NCBTYWx0ZWRfX8kJuguC+cqjQ
 z+V2Xw0bJNlf8sAv/ArK4gH3JiCyCd8pcKbMBI9OScmJ6ShPPoP8W8HKZoI3r6tzAbH+wdVaubs
 vnEO+LxkQXWc5h6QeAFdlsqn56cZsrU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 adultscore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110044


On 11-12-2026 04:24 pm, Loic Poulain wrote:
> On Fri, Dec 11, 2026 at 11:36 AM Vishnu Santhosh
> <vishnu.santhosh@oss.qualcomm.com> wrote:
>>
>> On 04-12-2026 12:52 am, Loic Poulain wrote:
>>> Hi Vishnu,
>>>
>>> On Thu, Dec 3, 2026 at 5:11 PM Vishnu Santhosh
>>> <vishnu.santhosh@oss.qualcomm.com> wrote:
>>>> Newer modem firmware can use QMAP to carry several data connections over
>>>> one BAM-DMUX channel, with the rmnet driver handling QMAP on top of the
>>>> BAM-DMUX network interfaces. The modem only enables QMAP on a channel if
>>>> bit 1 is set in the signal byte of the OPEN command it receives. The
>>>> driver always sends 0, so QMAP stays disabled.
>>>>
>>>> The modem sets the same bit in its own OPEN command if it supports QMAP.
>>>> Remember the bit for each channel and set it in the OPEN command sent to
>>>> the modem. The modem always opens a channel before its network interface
>>>> is created, so the bit is known by the time ndo_open() sends the OPEN
>>>> command. Firmware that does not set the bit is not affected.
>>> How the user side knows it has to use QMAP/RMNET vs using the
>>> interface as raw IP.
>> Checked with our ModemManager team on how this is handled in userspace:
>> ModemManager selects between QMAP and Raw-IP based on the multiplex
>> property in MMSimpleConnectProperties [1] (for example,
>> mmcli -m any --simple-connect="apn=<apn>,multiplex=required", or via the
>> driver default in ModemManager).
>>
>> When multiplexing is enabled, ModemManager configures QMAP on the modem
>> via QMI WDA / DPM and creates rmnet interfaces on top of wwanX;
>> otherwise it uses wwanX directly as Raw-IP. Echoing the signal bit in
>> the BAM-DMUX OPEN command is a prerequisite for the modem to use QMAP,
>> but does not switch the channel away from Raw-IP on its own.
> So, does this mean that a channel opened with BAM_DMUX_OPEN_QMAP can
> send and receive both raw IP and QMAP payloads?
> If so, please clarify this in the commit message and/or an inline comment.
>
> Regards,
> Loic

Yes, the channel can still carry either Raw-IP or QMAP payloads
depending on the data format configured by userspace (e.g.
ModemManager). I will clarify this in the commit message and inline
comment in v2.

Thanks,
Vishnu

>
>
>> [1] https://www.freedesktop.org/software/ModemManager/doc/latest/libmm-glib/MMSimpleConnectProperties.html
>>
>> Thanks,
>> Vishnu
>>
>>>> Co-developed-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
>>>> Signed-off-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
>>>> Signed-off-by: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
>>>> ---
>>>>    drivers/net/wwan/qcom_bam_dmux.c | 12 +++++++++++-
>>>>    1 file changed, 11 insertions(+), 1 deletion(-)
>>>>
>>>> diff --git a/drivers/net/wwan/qcom_bam_dmux.c b/drivers/net/wwan/qcom_bam_dmux.c
>>>> index a7d05b1b8b1230d1d54e9a7abcbc16a16681797e..9e82a30b16a68d786cd7523a8d6a8bb52dd9fe89 100644
>>>> --- a/drivers/net/wwan/qcom_bam_dmux.c
>>>> +++ b/drivers/net/wwan/qcom_bam_dmux.c
>>>> @@ -32,6 +32,9 @@
>>>>    #define BAM_DMUX_HDR_MAGIC             0x33fc
>>>>    #define BAM_DMUX_LEN_FROM_DMA          0xffff
>>>>
>>>> +/* Signal bits in OPEN commands */
>>>> +#define BAM_DMUX_OPEN_QMAP             BIT(1)
>>> It would be good to make the name reflect the field this bit belongs to.
>>> Perhaps BAM_DMUX_OPEN_SIG_QMAP
>> Agreed on including SIG in the name. As Stephan pointed out on this
>> patch, bit 1 of the signal field is the dynamic MTU bit
>> (DYNAMIC_MTU_MASK downstream), which the modem requires in OPEN before
>> using QMAP and 0xffff-length packets. I will rename the macro to
>> BAM_DMUX_SIG_DYNAMIC_MTU in v2, so the name stays valid if full dynamic
>> MTU support is added in the future. Does that look fine to you?
>>
>> Thanks,
>> Vishnu
>>
>>>> +
>>>>    #define BAM_DMUX_AUTOSUSPEND_DELAY     1000
>>>>    #define BAM_DMUX_REMOTE_TIMEOUT                msecs_to_jiffies(2000)
>>>>
>>>> @@ -90,6 +93,7 @@ struct bam_dmux {
>>>>           struct work_struct tx_wakeup_work;
>>>>
>>>>           DECLARE_BITMAP(remote_channels, BAM_DMUX_NUM_CH);
>>>> +       DECLARE_BITMAP(remote_qmap, BAM_DMUX_NUM_CH);
>>>>           struct work_struct register_netdev_work;
>>>>           struct net_device *netdevs[BAM_DMUX_NUM_CH];
>>>>    };
>>>> @@ -247,6 +251,8 @@ static int bam_dmux_send_cmd(struct bam_dmux_netdev *bndev, u8 cmd)
>>>>           hdr->magic = BAM_DMUX_HDR_MAGIC;
>>>>           hdr->cmd = cmd;
>>>>           hdr->ch = bndev->ch;
>>>> +       if (cmd == BAM_DMUX_CMD_OPEN && test_bit(bndev->ch, dmux->remote_qmap))
>>>> +               hdr->signal = BAM_DMUX_OPEN_QMAP;
>>>>
>>>>           skb_dma = bam_dmux_tx_queue(dmux, skb);
>>>>           if (!skb_dma) {
>>>> @@ -548,13 +554,17 @@ static void bam_dmux_cmd_open(struct bam_dmux *dmux, struct bam_dmux_hdr *hdr)
>>>>    {
>>>>           struct net_device *netdev = dmux->netdevs[hdr->ch];
>>>>
>>>> -       dev_dbg(dmux->dev, "open channel: %u\n", hdr->ch);
>>>> +       dev_dbg(dmux->dev, "open channel: %u (signal %#x)\n", hdr->ch,
>>>> +               hdr->signal);
>>>>
>>>>           if (__test_and_set_bit(hdr->ch, dmux->remote_channels)) {
>>>>                   dev_warn(dmux->dev, "Channel already open: %u\n", hdr->ch);
>>>>                   return;
>>>>           }
>>>>
>>>> +       /* Use QMAP on our side of the channel only if the remote supports it */
>>>> +       assign_bit(hdr->ch, dmux->remote_qmap, hdr->signal & BAM_DMUX_OPEN_QMAP);
>>>> +
>>>>           if (netdev) {
>>>>                   netif_device_attach(netdev);
>>>>           } else {
>>>>
>>>> --
>>>> 2.34.1
>>>>
