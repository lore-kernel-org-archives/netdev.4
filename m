Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796211561;
	b=H08zD8dPT1GeqUVVW9C8+HLGuf6m8x0cR8EtCDKxJUN7qFFU1xmgwDF39yeYwvCxKSlJ
	 5UlRq5uRDkSo1S1xho6ZlLYtIHgD66h2PPH261r5k0vZ48sHU3XgzlOyx+Au7VrsJGt08
	 tsKa8wF2Wm/dmmALH4DokZc8iFU6iVToPiPJs/w9QVlFzCEZ0ZSmOdx4sk7Tnl4lyGiVP
	 9R5D01C65w/psXTxOD0M/doCcn14VRS/NVTuFPztfOAdnLf2clAMrVZdDqExBxb7cL325
	 QWT4381M8CbYmbsgo11KyaU127Onh9TN8oxYFZKOHKb6cR1DaqMzADKZ45OU/rGXZvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211561;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mOzjkULak+RQZcyn1BhLGKx9+35uErIkB9hLm0XIi98=;
	b=GbaC6r8UQL9jNRmmBmMLBYKoVA6SfXNMFshp7fOO5q/iHEiOKKmyFMS165/mGklqBv35
	 4hafOFk5h7J/rRgjRtbQiqgoCOMFmkGMfeF52ztT+8KpJoD7V8GWsHDzLoCH1HFNJXQ2R
	 ZKXJ0aYaVNg4Im1ByCcQsNxZcBm+Ue+tEpz3ptPg7gC6qGgTBd6bAaaVgXGtORzDHo8Ay
	 5cHVMDOS+jq93SwbBGbL+WS4m6jJ83MAVwALexxYFbMJH41hNdgHRce1eibvNliVnSsxX
	 KFqyqvjhIBfHAi3ZfhqneJ55DmifCo/QdS9ERFG859fOGOpLRYujLq7Cezl3lCGiCHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZpEjI9sd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QbpShydG;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 126ED606A329
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 11:39:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 126ED606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZpEjI9sd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QbpShydG
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p8er3684754
	for <netdev@vger.kernel.org>; Wed, 2 Dec 2026 11:39:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mOzjkULak+RQZcyn1BhLGKx9+35uErIkB9hLm0XIi98=; b=ZpEjI9sdn/iUUXti
	JiVLug3cHYF3jvq+KBhnjyVsdO3a5oRjSn67CvstP9iGkjzuVyKXMyI/fGvR+GFB
	93IvfxRnwzWBAuiWsaJXdt/lB+WUR2PKdJL7G7q1p6s+ApAvicjJ+x8UhhYmFogJ
	IfiLFYQWkzKSRKGRKypx9h0QT1ul9jtpynw+6dw0ledMpFcANnCDpyNJOIBWQnhT
	60u/I/B0WBKRZXl21UFoom1TD/eNKb+asp5q2PxGX4k5U8rC1CeJ6ZM+0kum3o+k
	bUgS7zlq84ZO5jss/529gKevPt/Rfem4ebTGODNNoSb3fTvTGU1CoMotRDq56ffV
	icjtew==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k1bchp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 11:39:20 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55b9c41fc3cso34112071cf.0
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 03:39:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796211559; x=1796816359; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mOzjkULak+RQZcyn1BhLGKx9+35uErIkB9hLm0XIi98=;
        b=QbpShydGASN8WUxfIl6HbJBD/S1fKjLfNVwms2LQ3KBN3yNWzSG4sc3Pc/sx3bt9IG
         mcW3+tPR61KizS76HLZqhSV+9ElONGKQoLY0fpKE6dww5dJ+BrKzgKBEhx/7VPc7/WTU
         gzcSZbykrTcw050e1UXsBHjd5sPHKOyfabY5lF5SRocS0gL/vUWErEEKWEmYQQpA/v/Q
         qM35ADQBIPIdA/rTKzQzLgpOO5g5mrKuwQ1Cie0h1M/5iwTT5QCg715LxnDYJKijrRdK
         d25C/GdOXi8bgIKptHspQfg+Ge6uSz+i341hX8IUiAIueOjQftMdQqJQjz7sz7ipwlxJ
         i27g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796211559; x=1796816359;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mOzjkULak+RQZcyn1BhLGKx9+35uErIkB9hLm0XIi98=;
        b=pqeQU4Dx1v5MzIG5BAlVJ3tv/xPEwh0EgV5bEeXI+ET/Ep97yiLUk+/pC0Ywzc4FhF
         vOUhmtEiWw8mlnkLrcfoTRkEZru/L2EH4uSORU+EoDrEPP3HMP7BUEUU/kGhKZjy0EiF
         5+n9IoNYXE/7napkITvb0bxuGpEBT4RItIu9DE8D3tlSdQ9zh7L4Uau3ZVRA6M6N/3BX
         Qgzh+bJenPOOgjEoi69d2EaF6RjztFog7E1vh98s4Fi7j0QGrm9c8rQY2iIZ2nCBx3oB
         4M7Jqy2B1SrSVqdlKOhJwtLSCu8ITJVGifg9hKxHMMaCf7QDS//xs8+AGakHqfBbClWz
         w7+A==
X-Forwarded-Encrypted: i=1; AL+hErG3IpopsY4Nf/VwyT6cNfFg9g7rUiXrCUvleUa/d2IGJcWSJiGvc0ezySQvhBlnlxbyOV7s/z4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9GKmACrdbBez3XkoIk4FffVWaSc/0OTdfK9GpgBvjOEQEBJNJ/
	qDeuwtEjl2K2+xkFEfeVjjW3FpARAxwwgqNuWKKKkAxx+g6EVt0g/mCg6wKKcyjGPLqsA5qtFpR
	V4gccSxbfgo6ZmJEs7Ipoy25zJvPesrG6Yy0YPtcm2Enfzqpgi6nrIyGSjDk=
X-Gm-Gg: AZFdTZfs8z/NF5nOsFDdfy48hUP+BRNQq+4pqTzr1yYYNowsHVX7LNt6LB4scC+HkqB
	9WNqCPSV6jRm5+vcukTFJsAVPciX6GSXnEYO5/n990AA+IwTI/n24NRJre6Lca4sCjTv7VxnMdM
	wF2GixbCze5qYarVO0El1mJdACvq6s8ZUWWSIC9JQwXfaU+NtpAgInVdZIWFTxi57JnNz3dsRXI
	zlq36sQVVD4VXhSYvloCSIhMrr3vyW3fZbjbhSBTy5zdY5/luhdX4wgwQMXO2UVXFtrVWKUV6jV
	NeuyFZZdnFyE3Xzp6j8q3g3i5zZYpz+00SdUZylZkbNbMjmZOS2l4TUv6soAYjYLi68ndDCnKL4
	7dqi6Tr8HomeDIxziurkNH9dtC6JpOAOosIsoe2ztxNEMgztqbwOxbw5IrkHPOaeV3Tv6LQ==
X-Received: by 2002:a05:622a:e31a:20b0:54a:a0ae:795b with SMTP id d75a77b69052e-55d76a3601dmr685425291cf.3.1796211559473;
        Wed, 02 Dec 2026 03:39:19 -0800 (PST)
X-Received: by 2002:a05:622a:e31a:20b0:54a:a0ae:795b with SMTP id d75a77b69052e-55d76a3601dmr685424871cf.3.1796211559061;
        Wed, 02 Dec 2026 03:39:19 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8ce16sm1317105466b.37.2026.12.02.03.39.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:39:18 -0800 (PST)
Message-ID: <6af5da6d-28b5-4cfe-af44-85ff1034bb29@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 12:39:14 +0100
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
Subject: Re: [PATCH v3 03/10] clk: qcom: Add a driver for PDM GP_MN fractional
 clock divider
To: Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Richard Cochran
 <richardcochran@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-gpio@vger.kernel.org, netdev@vger.kernel.org
References: <20261124-b4-pdm_clk_gp_mnd_v2-v3-0-98db26a87500@oss.qualcomm.com>
 <20261124-b4-pdm_clk_gp_mnd_v2-v3-3-98db26a87500@oss.qualcomm.com>
 <6we47fk45276tlk6xnfbwytrnhxbfs6jld7ywtkcqa5yoqcpn4@g4ixfloipunm>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <6we47fk45276tlk6xnfbwytrnhxbfs6jld7ywtkcqa5yoqcpn4@g4ixfloipunm>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: bZMGe2C9hnLP6ZlDLQs19UPj5U0EybeF
X-Proofpoint-ORIG-GUID: bZMGe2C9hnLP6ZlDLQs19UPj5U0EybeF
X-Authority-Analysis: v=2.4 cv=F5DC5ahN c=1 sm=1 tr=0 ts=6b100368 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=DmLa_iL47MCeHTWdcScA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0NiBTYWx0ZWRfXwz0y5thqHS+8
 S+ieInXNXEa0F1QQxrOkUZO/pudnKWMsR3DbmcgVm5zWo5AdrPBd+yQMquy9u2fLNeEYvIaB5aH
 ufIyVMooBB7HVq9gcy5snx5H5h02jAEq2EdCPoR9iuljtx8QOB/jRC6gu2OSOilGRoGSsMbqHcu
 hRIvHS5SrddL47hiaUp21i7aHC9+tOUpY0LZ0s1FK/eLAMyUYM4czzhhvrzn0nlpOLFJTwiAaSG
 A3FkfCUss3IBuvi2xVtZiQUmfdcH8DmHGj28UK1IhTGHsUz/lUvJsFGI18l9MMb8m+KPQ3Zgsxb
 o1KAAPMrfJrrYatgdbDUmQkayAtJzJbIndl4ifphKRIkMjRl4hVHgMYskaHbAFGH0xWW6uecSD0
 PX9OA24lHC0hqENCw24858OvIy5Q2RTeZhrpt01lbHTzeVxRDaci3BffUDohz7h/DK+r3aNjb+6
 YSE8/YpGVTkrjOzSIvg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0NiBTYWx0ZWRfX+gaWhWp2w7Zw
 7mgYnvBTh7vCN/tjTXQeX3aPW7eqpYlUKKOO+s8Jlv0ewF3uhHVFOg5qpR8LLMwAPIhrTMQ2Q3a
 CGQ60vuB7lkkf3qliYMTw0Cp+/yJwpY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 impostorscore=0
 phishscore=0 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020046

On 11/24/26 6:54 AM, Abel Vesa wrote:
> On 26-11-24 01:21:34, Taniya Das wrote:
>> The PDM (Pulse Density Modulation) hardware block on Qualcomm SoCs
>> contains a GP_MN clock divider that produces a fractional output
>> frequency from a fixed input clock (typically TCXO4):

[...]

>> +	/* Set default rate if not already configured */
>> +	if (!clk_get_rate(clk)) {
>> +		ret = clk_set_rate(clk, 19200000);
>> +		if (ret)
>> +			dev_warn(dev, "failed to set default pdm clock rate\n");
>> +	}
> 
> Why are we setting the parent clock rate from here ?
> 
> And then we just don't do anything with it.
> 
> I think this bypasses CCF clock tree and that's not good.

Right, isn't this just CLK_SET_RATE_PARENT?

Konrad
