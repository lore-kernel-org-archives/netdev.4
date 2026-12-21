Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829069;
	b=m5h5Rn8S83rPMzhtO3K8JwGHL2oSlgPVrpZ16DEk6eesz2iw9Bfbc4BjRpz5RuYrzA3s
	 DsQTqWHEu4UrTIpSWpuMMaN7i/UANI8sdyNZVTv+pLKYYqkzMdiB1NEdHPJTqFTGa+OX6
	 sjX8V6S7jsuzHggDeNmnxrW/b3XFrQywLYzvtlZP1qLb1RtnT7Xt467WF49FQlRym9xyT
	 orzC7NgzLmM1u9ni8ODv1nmdTpc1tYnRgRiqa3K5lUW0skUJV3WRb+VmG2tO5ZhottIwp
	 UgOTuvE8Eo1upheuAVJuER/lwcmo5WRXlO+eJJX9M3wov7ilDtFyA98OuBsDez2Crmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829069;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YyA0GHGstf4BdZ9v7CX8uRq1j17QjN6XPM/nc9DPeiE=;
	b=D0y+KMqWg6Ix+tDGnfcmhEYw5yBiBcsm7Z+ocDzajZUL2yydxAz2W7xu67tUnGVzcShF
	 jB6UZ61PN0KCJVMVcyGm7YhTPnvPPgGYUAHNmhe7EPCNM8neSqnxD/iYIcb8FzthA8QEp
	 7M2NB5GtWLvq20V/ZM1x0abUn1u14XR1a19GPmh0YJ18ZfNCbzKFVTpwJe4S+vNhR+NhL
	 JdA7yjGuU7EqrTDBqh+Cp3c/9svdScPbUt3S2x0INJCNGKj2F7VQCeumBXexkzlNlhFD1
	 HnXJG9Klmw1mq1YSMJWg5izwH/59Xcz0yOBycCsgFf/LxVp3B4iVc9s2TyZuRKVtHzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="F+p/YHdG";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GcOZ+VWL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1AB2606A332
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 04:57:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1AB2606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F+p/YHdG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GcOZ+VWL
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4ab0D3666141
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 04:57:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YyA0GHGstf4BdZ9v7CX8uRq1j17QjN6XPM/nc9DPeiE=; b=F+p/YHdGuiZFyas8
	w4HgpLmJLjJYH8utAS8fUjQ1qTrTNHQLkRYACBx9rKN2g8pkxRqjCmvaQo4xnsNH
	aWD4zdkrI3E3+bUcss5tnH5BzPim9gPna5NeF2hTwjrMCRvHj4uxCJ8uK6kizOhY
	SaM4aWjAMIeGASlgZptJ8BdgtNUxq9JXQwrrzNrPY9cnlq6lXT4gMrFDMI9V/hrt
	zZ4VXrIKN8EOS+BHzsId2iMbQtxkywO4ejdnu+oaS6NCpadMQ/PQn9UM0wOkiI5n
	36sr2k2INpDYoJL/uJsr+focLe7IAfyQrZSehGeO58YUmRe2d6smtIRnF7eNF5Oc
	x5po4A==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnf9nw20d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 04:57:47 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b92ffca1d0so3330507a91.1
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 20:57:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797829067; x=1798433867; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YyA0GHGstf4BdZ9v7CX8uRq1j17QjN6XPM/nc9DPeiE=;
        b=GcOZ+VWL4b/xieFd/ekZFC99r2HB500ILNnNWHy8E5VcxHk4aGVVgUa7CngHTC34ut
         bXZoZg9lZPT1gS1tDyuFhEGB6JemxaKgW7IQQnFhKoRwDD51i7WjezdG0VpL89XMv9c+
         Vb1hLdM9+hpEbhTZkDkUdTLoJdtRv+UttBjx+acw4LlgfNCxUpL49E1kd8IYy5zxcnEF
         CT5C3M5/nVMVEMwS3IE6AL3CLVfPdYIxmzdARG6QgGiZCDtfKfCr/JtcVKCW+js0X0oS
         E+/9+tU0EYLT7CWF87hUrfFHtXjpAeSRYgk047hPY4ZoZEZGfit7EYEEABYzu2RKo1BF
         aUzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797829067; x=1798433867;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YyA0GHGstf4BdZ9v7CX8uRq1j17QjN6XPM/nc9DPeiE=;
        b=g2E2oAa+Y/HEQbLSg6/dhMLXSyNVoEjSJ1FdJ4o8NV4A5u1hyBL5bAE+gE5JPAubFM
         apsynBoBpxe7gygTdzggPvNgvCSDE04RDpKDETiPHEyphU348CE2vnSwKmpZ6t5l3PNo
         VsLOgxS/iDGwvR/Do8G83SJlUtN+Pbl9xCOkj1S/vLFeadEeBX+fFLm2sZgoxVmJVR/t
         ZQduOWhg6hVKmzEW2e/1mU4swKavOli5Ghv5002qy397NlMilu3/EI3OzUOmXeA10CUF
         HmXdVx7DRKYy10yl8w+xw2QFXMjT3fgWXi91G8pNd+CuL/pb5w/opR2CiOwWOUlpeg69
         5L9g==
X-Forwarded-Encrypted: i=1; AL+hErHhCxMYna1uIRdYSUNe6d3WTgtysSeT0SG1egCwJp42Rpq/MXmrOhkTksoB5WeLWhkm9uIR82E=@vger.kernel.org
X-Gm-Message-State: AB4q+uFTXV5QvNA1GK2MROImf1ew9Vyx9Y0I3xq99ZA00jkNyPhFUUri
	oWJz0L/WYsE1HGDxAYZrVAvxx6OARfRfMW9RrSeUomlXDALQxZHFEVV8AnfbrPv+fRY8DLur5dk
	AkxIn983ZUHQkY/XXqO2qnugUvlMRHTYl/ApEgzPFpCB5nxVkfFUJMiVCXkg=
X-Gm-Gg: AZFdTZcvt46zYsOsLgnLgczo3cKDOD44aL6PDLm1xVCzjoGko1M5//1q8N++D5TPB5u
	k8FvE67pEWr1hvU+Y1wmzOfcXk+xMJOe2ZeelNXk0vxyaInrEtCbiEPrS+59oFb9qWBmv46U2uk
	fTs4/AtU8YJ0CdTXvQPW87V67FVS/tRSJ2/O+RVpfRrdKZV+z+PnK8FWwXDi6r+hAlrTGKPylLb
	S5J35Zq1oJIC/sIf5vbi3sdDH8zHsPRU372xJZOnltAL4q/nNO9lzkg49Y7Swa//rnwG4ERTeIg
	hKRybj4UoFy6Ep3NH7MMAvbDiq3ov3XbAIlJc9NbJA8XyVD2GZGchpbBSBPEoeL/AyooalKsBgt
	w03Pg3KANarKZEDx9UYKDFuTyd0j+wBlvGKDxmegZ6cTqOkxPE9txUyGvy5dH9XYmCKPeO+RLw7
	wACJeNRQ0pWthCMwuYIzKMqZn9UI7pL/5NwT+HmlqTxaYxkvdv
X-Received: by 2002:a17:90a:716:b0:3b9:c48b:953a with SMTP id 98e67ed59e1d1-3b9c48ba080mr2919558a91.32.1797829066820;
        Sun, 20 Dec 2026 20:57:46 -0800 (PST)
X-Received: by 2002:a17:90a:716:b0:3b9:c48b:953a with SMTP id 98e67ed59e1d1-3b9c48ba080mr2919518a91.32.1797829064831;
        Sun, 20 Dec 2026 20:57:44 -0800 (PST)
Received: from [10.133.33.172] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9893a2793sm9371820a91.1.2026.12.20.20.57.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 20:57:44 -0800 (PST)
Message-ID: <182f2186-36e9-4718-8f52-5f8528298f32@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 12:57:39 +0800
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
Subject: Re: [PATCH net-next v2 0/2] net: mdio: Add AHB MDIO support for
 IPQ5210 SoC
To: Jakub Kicinski <kuba@kernel.org>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller"
 <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Andrew Lunn <andrew@lunn.ch>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King
 <linux@armlinux.org.uk>,
        Philipp Zabel <p.zabel@pengutronix.de>, linux-arm-msm@vger.kernel.org,
        netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, lei.wei@oss.qualcomm.com,
        quic_kkumarcs@quicinc.com, quic_linchen@quicinc.com
References: <20261215-qcom_ipq5210_ahb_mdio-v2-0-3f94c718e1d1@oss.qualcomm.com>
 <20261219142621.37f6c251@kernel.org>
Content-Language: en-US
From: Jie Luo <jie.luo@oss.qualcomm.com>
In-Reply-To: <20261219142621.37f6c251@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b28b1cb cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=Z36gonn0r07qtq3M3AkA:9 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: eeKtW94O8hXa8QY0_Jr14GsYlqBEMkmF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxMyBTYWx0ZWRfX/3mumSbUve76
 SyEJlb+ZkMfaqgwLwzBSeCJg9Xb57gBMy0UDbcqPzjptd6KtToUdd4k/dzHgZEAPhqAnzdQQouA
 9wqVss7k5fIZ0AJLiEg4x1JaX0sgAs0Bk9LVF0zeumTCVK1C85xLLWzuDlHs8alQQpHAmv6TxxI
 j0YNyh4mqtXuMOztyERiMmv4JMgyubY2lJJtAM3YHCCB0DEjLDWZAceJ4S/MLXeGoUHg6F7hPhm
 SZJhcuChcGzBOKjoSdJ0u9wrdUpB8zBwQCSTWMlpW25b8QmEujIbrrd+3hRzRLj7gWycE3Yhmje
 mzb2nS7doDnFzdqgk3zeff7ZhfklHfTbas2YoA6wiKqVdWkvX5Qw1GmDl8UmGzPXHb3q24Kx0tb
 qHyIndCja5MhibAeAzp74jDEu6LbpvNO1FQz+wrplJNkZc8lqKrF+Ipu2z33gvLtOaD8AVG4MIA
 5+5r5CICRrGJvB+uUOA==
X-Proofpoint-ORIG-GUID: eeKtW94O8hXa8QY0_Jr14GsYlqBEMkmF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxMyBTYWx0ZWRfXztZkdy9Fy746
 GCpwj2cq/2TV7updOZxNEeJ6tSab143WhdQKeNqYWADMY3AGvGugiWBpGjMU9ClyjBpB8x60FeE
 DGKCVbw6l0HeiKOMHOaIRj9C7hQlH3s=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 bulkscore=0 malwarescore=0
 phishscore=0 lowpriorityscore=0 adultscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210013



On 12/20/2026 6:26 AM, Jakub Kicinski wrote:
> On Tue, 15 Dec 2026 02:15:07 -0800 Luo Jie wrote:
>> The IPQ5210 SoC integrates an Ethernet PHY whose registers are not
>> reached over a real MDC/MDIO bus; they are mapped into a 2MB AHB
>> register window. Each 16-bit register occupies one 32-bit word, and
>> bits [20:18] of the window offset select the MMD (MMD1, MMD3, MMD7,
>> MMD31 and two debug ports) while bits [17:2] carry the register
>> address.
>>
>> This series adds a small MDIO bus driver that translates Clause 45
>> MMD/register accesses into offsets within that window, so the PHY can
>> be described as a normal child of a standard MDIO bus. The PHY address
>> is not part of the window, so the bus serves a single Clause 45 PHY at
>> address 0.
>>
>> The controller takes the AHB clock and AHB reset for register access,
>> plus the system clock and system reset, which must be enabled and
>> deasserted before the window can be accessed.
> 
> Please repost this after the merge window. We seems to be missing some
> acks, and it's late to add drivers / kconfigs in this release anyway

Understood, I will repost the series as v3 once net-next reopens.
Thanks.
