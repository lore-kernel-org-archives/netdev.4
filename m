Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038484;
	b=2MLOR7hhhOLDaLXvL0DFeb9regK8CK1OnmGn3QxzEebpTbCE/pxjD+FG7i6DpTpUjlwl
	 N5ExGl89S7+czIe6Mn9JqdOFhjDMmGcpjktnhg/+lCZf2zOBRdC1YpQ7HtL//JyrBUG80
	 nVA7c+Ll71wfBkw+MadM0DVDG6b+oBluOyP7UE3/3rCKBr32JLQNPzMvguL9CrI+CFkXV
	 gG/+NAluqj9a9FpXedOQ6fJR2BpJedwApVUeg00qbXGgrb4b84RLKbMcbHm4Wbv8hkaET
	 zHmu/qbGOe3/tZYqu86+pE6jeL2KD5+JcR76k6mTdtCcD2MZhJHWOriSQuP+2RhnnFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038484;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BmW9t6NAwuGfiDemEeza4RbC1CJJ6mjEv73qp6cZdqI=;
	b=wk9Ie64CvZOSkvRpO3xkB0H6Iy4JGAq/1Dq59KrdMYwyyyXjOA8xjjd6g13A4XkesI7e
	 Ul8QXAGO4OQB4QoKPL+4uTEnbjUgY7fRoyx3SG5eqe1X58xbeF5Pid8RgsmAe2G+tUD4u
	 VZJgQUQk+Kn65fsutXyIyLAwz8O+y7PrPqpACkWRy0UB0s4gIx+aUaEglkSNfath5jp+u
	 wUgMtXso7QYrrzHykGPjsgxd73c8SAUwuhzDkXaE6oqDUyNUXLlCMR4U2EbD9Dnk6Tj5K
	 ZcLrmzTlPp/HZ1McglY1Gkz0bQQBsn6sHhc+xMmup266sFNWfoprvel/ziHinCkTE2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hFu4Bfyd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kBILEIxh;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FDF2606A32A
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 11:34:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FDF2606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hFu4Bfyd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kBILEIxh
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9UnPU2283334
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 11:34:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BmW9t6NAwuGfiDemEeza4RbC1CJJ6mjEv73qp6cZdqI=; b=hFu4Bfyd6xOHg/Db
	zxfv7rdhPZeDo0OuJdhGeGg72QwNgsg4LlKNk0G1s4oNxi5pLVMj2Z7gW0CZ8Nbm
	TOEb5YGFp53ItosHgcVgD0fCYi1uJh5rwXNvC2tn14I+V7SAHWhq5pepzeukARWa
	OkJFt+0xwF9eBDyYNn98yMTYAZA0eNwn33N07uGAV9RC6RWTdy5yE12C+tZQCBbf
	yDruSaZ38SD6cbBJV5v3y9jgl2zRDXXb21lyn1H3HYKYyVarv69ePjfSDDYVPBiL
	nb9Fq6I4Jc/H4qZQq0nRkkBKb7YhMe61kHzow5dF/fp37blVNkWkG92R8fggV2uB
	HEX0/A==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j95ndrs1w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 11:34:43 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5ee4ca14454so426091e0c.2
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 03:34:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796038482; x=1796643282; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BmW9t6NAwuGfiDemEeza4RbC1CJJ6mjEv73qp6cZdqI=;
        b=kBILEIxhJFOYl8n1yFo0+Y0mbEZKiyj4WWdk90gOK6KKEimsJLiL1asEhwlK9Kfwtz
         A9PtPbVpkRfF6rh3Xbqw8n5p3P62boSFc36ReeYBOSmCjxa5hV9wh3Xmu/eG/NoO3CbK
         3g+19sV7WKIrwnclBZnzpFpxF60qmZJ/pcYcaegH1zaXEjkrRDB/ZfdbP7JZft5uNja5
         T/CVGJOMUnNyWCJnkBzk0MCQR2SquUEJsIVkfl8nLXwZOFjlFXma3yV229FbNEyLyc4z
         xf1sea1IaJUye0SkWwe+SmsqLQA3R3Ww2j0y2AgNVrtuSOPm5ZHkd1uXa4ehcNFedtqy
         hJDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796038482; x=1796643282;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BmW9t6NAwuGfiDemEeza4RbC1CJJ6mjEv73qp6cZdqI=;
        b=2v+gzm639pdZgYvMFDswpNNgkTZNKCuhYJYp6elq4xhZg4K0HbJmlGoJuMXQ+YkoGJ
         gkKvFxOXbXcQ/1lY563I3SarxePcEuUBx5lloIMPDkYa/dOP/hK6xoK3OI+DoWq3e8bt
         ApRZlceWEVxU7Ut3nPwoE7GxcuZL+GELGnVYd0+aUczha0WMzK6wIhxwBk5Ml4J4/0x4
         pb1uMDJgQG8WlMoFSiEo6Nvt9QqwBDS2I/PreIPG0znAwaBmM1C6JG+25d7vLt60pFSS
         Lbz2b+xMBlVgvyte/jd503d2TZK2qr+SyLlUnP0HuzkvzUfYDg9SMNnjR63AvAj7DfP6
         F7Qg==
X-Forwarded-Encrypted: i=1; AL+hErF9CqPnir/xgA3w70DBNgb7cpcklKZhjGLNYmI3LhIwD+tAU0M6uUcZ1l+AiabKGdzWkzgYLF0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Lf+aHB1+qBObKyOpcW8ZHwMnAMUmEBLMaMbbMS2y1gTItblUv
	B9Yc+mWdTj8k4O8o5AZcDNbJu+X5crPXKdIc/7BfxAjiHbqoB8KB6R3YzwWRwuRMTP7jr9LXtNm
	wRSjhJJKy0M5Rt9aLOz++lDqVr7XT1VeF+0cB2KSD7voCyCWIa7+4V6K+R+4=
X-Gm-Gg: AZFdTZcMHZxkeJDPcu2zKzSim0141t/MGLhbh8poYDk1bsZ5Gfjw+pmB6Z16RahY1SF
	fYE0657oYbagnK/k166PmGmgRwUi+bt04Js3JU4Dv1whcutaJHIuL2Ky1gU1tuauVfpe798ddkW
	4I8mwBfhKPcONVtxkm7xJlg9nONcJwY5myb601wFlUQHAU3U2XRx+1eGr9V8QkJCeXOf7sKGxxu
	cUvzEn26DlCMr/zpUVUYqqTRC1VZz/zI/iasqPqhtzuDLWxkchQY7G9M1yws84sJP+wSb1SxvzT
	MRWgxcIAzFGlyKSEX1W8LoMoj69IOKWss8ZjbCg2uRSfHMpsGJVYgKRqCnLGIIZjMr3lPNcCU2u
	NJHXVbpbSDbC5PVtkxrHiIiNGvz26aY67W3qhYk+vh7qja0FRBBe3efLRnh1Qwqp+9T5kgCI=
X-Received: by 2002:a05:6122:464b:20b0:5e9:397d:b197 with SMTP id 71dfb90a1353d-5ee8af551bfmr24137166e0c.3.1796038482533;
        Mon, 30 Nov 2026 03:34:42 -0800 (PST)
X-Received: by 2002:a05:6122:464b:20b0:5e9:397d:b197 with SMTP id 71dfb90a1353d-5ee8af551bfmr24137145e0c.3.1796038482077;
        Mon, 30 Nov 2026 03:34:42 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae66053sm1149387466b.19.2026.11.30.03.34.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 03:34:41 -0800 (PST)
Message-ID: <0dae7ebd-26a5-41d9-ad93-4c6c705e244f@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 12:34:39 +0100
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
Subject: Re: [PATCH v4 2/3] arm64: dts: qcom: lemans: Add LeMans Draco EVK SoM
 platform
To: Gopikishan Thawre <gopikishan.thawre@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Kishor Buchi <kbuchi@qti.qualcomm.com>
References: <20261123-lemans-draco-final-changes-bringup-v4-0-dbfc15cd0883@oss.qualcomm.com>
 <20261123-lemans-draco-final-changes-bringup-v4-2-dbfc15cd0883@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261123-lemans-draco-final-changes-bringup-v4-2-dbfc15cd0883@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=BPgmP1QG c=1 sm=1 tr=0 ts=6b0d5f53 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=euxRR8iBoOeD3wgwRVMA:9 a=QEXdDO2ut3YA:10 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-GUID: yn9DKom-oYQmRxgnPXl5U8u9iuXVyCR3
X-Proofpoint-ORIG-GUID: yn9DKom-oYQmRxgnPXl5U8u9iuXVyCR3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0NSBTYWx0ZWRfX35XfXCEGDuxP
 EKajbbs3ykpvF0UoJauIZCd/MDBk5z2Wr1DTrjLQOn2LEEMqYEERZ6sk+ok8hVWJMuQMoTgDYi6
 7qyYrbp66BzDwv7yFK+BBB/VLds4Rek=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0NSBTYWx0ZWRfX9MjVrq84t3aw
 7PCw8RmV7Uof4WFYsNbUP6pi+O/C/JdFGjg4plcp2HBKHaAmx8YhtGomQerW+L75iSI4d9R1VVA
 /7y0drj6g4Uvi1MQWGLrIjTqOXBMQAGH4nAIL+Uba04n2bKOuZN6tBpnv/5k8RcsP6fWPrjXjBZ
 QXgPRTd8bZnUMRuSZtGNVIyc2kbawDyRh6AZlV0NEfL5KkxL0x8Ow4vgSF+DKXRtDV1FiU1a0WV
 5Eodl4KXqybnuImwE99tq+GwTIra9YCQQK2LLPCIFP8vVEgICBoqq2kKeeZnAWzuaJc+D6UVt4b
 imL6DP+E5OWa0M2Vf+0bKUYGpeCIkSJxWc6DYZH9Jzrc9PxTYmfjO59Kr2PfvceNJxMgGygTfDV
 +NkWY2Pi7+ZRcSno5QRNMeBOOud2rUkYMZdKDDJ6QjkA7gA46WvECYiWlevVLHuwXd4dtjmSooJ
 j3DrTj4F6aUogfH+1Cw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 suspectscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300045

On 11/23/26 11:53 AM, Gopikishan Thawre wrote:
> Introduce the device tree for the SA8775P/QCS9100-based LeMans Draco
> EVK SoM. The LeMans Draco SoM is a compact compute module integrating
> the SA8775P SoC, three PMM8654AU PMICs, and essential connectivity,
> designed to mount on carrier boards.
> 
> The initial SoM device tree includes basic support for:

[...]

> +&usb_0_qmpphy {
> +	vdda-phy-supply = <&vreg_l1c>;
> +	vdda-pll-supply = <&vreg_l7a>;
> +
> +	status = "okay";
> +};
> +
> +&usb_1 {
> +	dr_mode = "host";
> +
> +	status = "okay";
> +};
> +
> +&usb_1_hsphy {
> +	vdda-pll-supply = <&vreg_l7a>;
> +	vdda18-supply = <&vreg_l6c>;
> +	vdda33-supply = <&vreg_l9a>;
> +
> +	status = "okay";
> +};
> +
> +&usb_1_qmpphy {
> +	vdda-phy-supply = <&vreg_l1c>;
> +	vdda-pll-supply = <&vreg_l7a>;

Sashiko points out the supplies are swapped

Konrad
