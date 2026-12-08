Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739709;
	b=tR6NNc/J95Z7m9wSPyWkKEVLqjYFjxfOgh9KGr41I80k9n54eDbePCchxHljdLwdo5Uf
	 CQz42v0TrWOXv3lGr0AucjGglD23ZDW+xYB759I8AEqsLJ4xYvBzl3cEz8XEQG3cRTTw2
	 Y2Hht+z9656Xu5bb9iNlKnkKuTGKDSv5yCOhxy/3EUMYmZOnzHztIg5eFvVH6DQxVcKbN
	 ZeJ+ayAWWdgCxbpTWdMnYGqTg/Wl2JtA5YVB+rtD77chkBOxGcKhlkvb6S+4oOUYxef0E
	 QbnHOKO/0dcn9UW2bwSwtyexofdX8tqyFwsD+m8GG9aGpFqupSwWSLEabUzTNtUOK6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739709;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=bhnElJ81xH3FEEqLEdkxIZhWKuKOKUKMX8jMiv+wgc0=;
	b=lE/TV2iNS4BqACigrr+xFd9KXYBr00ieqDcf3qqcRVilCpkEbwHB1TNPfSsv0F3y6aRe
	 74idGSEOD61cKmGslCzRj3h52RY5z2VwkdJK9P2NVxaXWIFSSN0zUvayO0pqlhlVG5HXY
	 sHFnJnedY1dsgYMZ8N378ZGO2Yk7WwfrsQAllZK8v5S60SPj6N99NfyfFZhV+BEx9eb7m
	 mSGV0haqe3WXpFoiA/KGTyaVNEvuNqFihNIXQwQH+E1IPpXigZGVIHD4mKjnfzsu0CCH4
	 Cn9DaGYBApRXtiI58/NqeY3numxQVdan9e+a7SrRT0zOml5L/D3GA5uFlZdr98ED/0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BYBtcL58;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fKtXSnUo;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBB69606A330
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 14:21:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBB69606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BYBtcL58;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fKtXSnUo
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8DAvAe795825
	for <netdev@vger.kernel.org>; Tue, 8 Dec 2026 14:21:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=bhnElJ81xH3FEEqLEdkxIZhW
	KuKOKUKMX8jMiv+wgc0=; b=BYBtcL58xD4c3cw5/Macjd9CFsP+O9Vo81ULQSD9
	Dq9hXPwExWj1gfeyMvIUBBKmahH36eMG/tPjmSSOQsVdij73YzoG9j+WNhT+5iVZ
	8s1/6LQuGBafqZARlTXAlz9xwgydeycd9gk7SQw8rubPivHw0tzVX37lAZfsz8HW
	b5dzbwwAZNIRiF0iIqIawixHfyPO8xIEAl3/yPL4eVVUotf/KySeVXGc0t4Fkz23
	0qsFScxa/hmAtGTskdsH1XUN9UVRP/AmiOTk8iuecPZAbQg+KCVeJ7IMsxRfw27O
	jg8PZy8IWQIdSrDV3bjNTbEed+UMIUO1+la8ToYo209z2w==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee89183r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 14:21:47 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce138b2a7c7so564803a12.2
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 06:21:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796739706; x=1797344506; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bhnElJ81xH3FEEqLEdkxIZhWKuKOKUKMX8jMiv+wgc0=;
        b=fKtXSnUoWiKfi9vVxeUoZis2YIPnDPtAifIc+1Vg2rFTeqLwqefEDsj6I7FWtUAKl+
         7fhJRzeEaD1pSCxyLnTqQVYIZtl/GVOtIuZE0jF1vm3C06gRWJSRi4B4iNH3vsfwhRum
         QfIgKEViQVYTawphe4AK8bW6oswqketHZcK2/BhAdiTieAPHyR7FIWMUBSj6RXI7/sg9
         R2EfQ+wB0tKV5K1gDYoue3auQRq5TbFOybjVjD5qvOFCStvPynbJ1swQ2mrCIkJQykI7
         YC3TMEv4xmYQSBduC089pM8hJiIARxpRcet/F7qNJrFa3l1XnaupFb+lw9cDxpkz4WjX
         iiNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796739706; x=1797344506;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bhnElJ81xH3FEEqLEdkxIZhWKuKOKUKMX8jMiv+wgc0=;
        b=ohneR6ZJXgFo3InIlg2osV6QVCks5WeI8CbWlUO8j3p1qP/N3KzZEYsHG35Td4IXXB
         UFd1XINRZUBY7PuKnQwKuEl2ZSEl+bb/fRXyJiUGe/z46vCoMq1aXqtF54q9o37xCovc
         ABOmR0It3o4sXHr3DT73qLpjR7gN2oSDfDpe7qNk4AqV1HzS5JARzo54NcczHfrLZEY4
         VMmPvXzftg24GEL2iKMxfr/Q6TAnC/8W29cqqb2KUXJrJBTaIOIfULPwMJhgQKZaBEJh
         jB0YRUoi40VNz5MAML9h5cFTKVH/fiRedLvZiom7hhu/tZL7SkjE/lF4cr99bq1iLz7v
         WEPg==
X-Forwarded-Encrypted: i=1; AL+hErEQyC9mj0Tmfjw74HEdHr1EBfvo6rrmaU1Y3IDNGjY2EvdIjLpWG9urID9WmdsueaGlfVSFhB4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+BVYA6IxGq3abVJlZxMPTol19Yy704yl0cTIwvpznCPil/LndI
	HE3sXAYQmb/M9BXomewxaDmjiLlbQGw0B7ALrmt8xtgrisvFx8ZlqEIZxROC/dgo1UKr8+2zC8+
	Nl/vDnZc7CWeQ4tluEsn2zxQJYPkrgCeXjOvMb/NYm/2bzqOViQ1csLsc4U4=
X-Gm-Gg: AZFdTZeH3PQJ2PoEJxCqkWrcAQBDNA1nRAlWqb51Wg6t25Y+1qH+bsl8Gx81dio/TSW
	vkPJZA1dBJ/F4iamkfcw/Wwq4GbqNE6M8UBD7QceJjVe86lhVmOdSxu+NwHCNjCdWgs5AxoeeXD
	dF7Ock9u3Mb+dQLc7NKCBEAFeBmgq5knMdRf3YUX21KKbOX9492X3WAiHVxlozccOCsEQpYzBMo
	d1v2Dm/0c1d93c3CQY4HW+nyV6PjjFQheyHW3z8IZrK2hrH/F8rIAem/EADukOMZsgGvHt8Pd0C
	lBoZmmjBejjBMOPhLBtnQxzE8U0iYyZdD1DINdWTd5yY1KZQgufhKGVUa9UZYveIwA6fhrDZLs1
	CIx36BP9I5gZVVtQvA/sK9En1VHBVZJ4WtguYNhWdBEjcIpl/g/sWs6YrhsYaiz5YWXRCutuRl/
	a1UN3KpQVaLe0Udag=
X-Received: by 2002:a05:6a21:8903:b0:414:4a54:a4d1 with SMTP id adf61e73a8af0-41561f2f55emr12742266637.49.1796739706397;
        Tue, 08 Dec 2026 06:21:46 -0800 (PST)
X-Received: by 2002:a05:6a21:8903:b0:414:4a54:a4d1 with SMTP id adf61e73a8af0-41561f2f55emr12742222637.49.1796739705892;
        Tue, 08 Dec 2026 06:21:45 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1235643e6sm7429238a12.5.2026.12.08.06.21.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 06:21:45 -0800 (PST)
Date: Tue, 8 Dec 2026 22:21:37 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Taniya Das <taniya.das@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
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
        netdev@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: Re: [PATCH v3 0/2] clk: qcom: Add I2C and TSC clock support for Nord
Message-ID: <axgScXNuHBDHOYZB@QCOM-aGQu4IUr3Y>
References: <20261120-gcc_i2c_tsc_support-v3-0-e631872e670b@oss.qualcomm.com>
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
In-Reply-To: <20261120-gcc_i2c_tsc_support-v3-0-e631872e670b@oss.qualcomm.com>
X-Proofpoint-GUID: _2lXqyM5H_7byTHjEsnvIemaf2zc4mye
X-Proofpoint-ORIG-GUID: _2lXqyM5H_7byTHjEsnvIemaf2zc4mye
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1MCBTYWx0ZWRfX5v1nk0AynJO3
 2GaQMTogF9Pwo52g6ijD0APO/nccrmY6vm3nFuoiKJtH+SZ7dSAKIMkJ782+HUh0vGC1mIUhyuZ
 HFgdyp38ChPZqyWXZ/vVa3mR/HEYFdOirsSv4l1MWLWzRSl+mZpckGrPeTTNp6bErTiaSjonUo7
 VC11e0i7A/cLcknFOhvrwp6UwuAyvAGxqYoy10ALb5i3oivnrAIhEqapDN1pDUqEo8pN9u6Y3gD
 XI3NIRyed2+zlMtgrCXZ9ZAcaQyg0HW3ajnEJNprLAv/7ZjnjMA16/7xWhMuYGT0jkRBRxcbXjp
 sYRUaxHhhLeZX+P07gmWR+eTjPVgLxjllAxJ5GT3z/Kukxi/WGTBO5qL7sVkUHDqCq9TnxHj4Ue
 lIUeHZmqF68+oZGpqCA6v5FiD78WyQgcjrGBGm6mc3rOaJ6p0jG/vwWtIHeg1AIHTw0UJ65Mht7
 Az4+FFQJeBW1uda05ZQ==
X-Authority-Analysis: v=2.4 cv=KIvPn1Fo c=1 sm=1 tr=0 ts=6b18127b cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=gSzoxJbKySaM8ekYqmAA:9 a=CjuIK1q_8ugA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1MCBTYWx0ZWRfXzKcQ3qx78Z/+
 XNbCaEtMlLH2FbxscykMG6Bzy3gytWKRepFzIGGaRv1wGL+k1HirybDzLhYPOSN/ZJDzz1J8NRe
 MzSpzfCFtjY/Zzfx7nbFKnq0+7DT4zU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080050

On Fri, Nov 20, 2026 at 04:14:19PM +0530, Taniya Das wrote:
> The Nord SE GCC provides clocks and reset controls for its I2C slave and
> TSC subsystem. The clock IDs for those resources are not currently
> exported, preventing device-tree consumers from referencing them.
> 
> Add the binding IDs, then describe the I2C slave and TSC clocks, resets,
> and TSC parent PLL in the Nord SE GCC driver.
> 
> Changes in v3:
> - Collect review tags; no functional changes. Picked up the Reviewed-by
>   from Abel Vesa and Jagadeesh Kona on the driver patch, and the Acked-by
>   from Krzysztof Kozlowski on the dt-bindings patch.
> - Link to v2: https://lore.kernel.org/r/20261119-gcc_i2c_tsc_support-v2-0-dcb91a0b0013@oss.qualcomm.com
> 
> Changes in v2:
> - Drop the se_gcc_cnoc_i2c_slave_clk_src and se_gcc_i2c_slave_xo_clk_src
>   RCGs; the se_gcc_i2c_slave_ahb_clk and se_gcc_i2c_slave_xo_clk branches
>   are now leaf clocks with no RCG parent.
> - Drop the corresponding SE_GCC_CNOC_I2C_SLAVE_CLK_SRC and
>   SE_GCC_I2C_SLAVE_XO_CLK_SRC binding IDs and renumber the remaining IDs.
> - Link to v1: https://lore.kernel.org/r/20261107-gcc_i2c_tsc_support-v1-0-433d02972d7e@oss.qualcomm.com
> 
> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
> ---
> Taniya Das (2):
>       dt-bindings: clock: qcom: Add I2C and TSC clocks for Nord
>       clk: qcom: segcc-nord: Add I2C and TSC clock support

This change landed on linux-next as commit 2c2061b3ca5e, and seems cause
a boot regression on Nord with QLI boot stack.

[    2.312778] Internal error: synchronous external abort: 0000000096000010 [#1]  SMP
[    2.320560] Modules linked in:
[    2.323729] CPU: 0 UID: 0 PID: 1 Comm: swapper/0 Tainted: G   M                7.4.0-rc6-next-20261207 #481 PREEMPT(full)
[    2.335066] Tainted: [M]=MACHINE_CHECK
[    2.338929] Hardware name: Qualcomm Technologies, Inc. SA8797P Ride (DT)
[    2.345817] pstate: 214000c5 (nzCv daIF +PAN -UAO -TCO +DIT -SSBS BTYPE=--)
[    2.352971] pc : regmap_mmio_read32le+0xc/0x24
[    2.357560] lr : regmap_mmio_read+0x44/0x70
[    2.361872] sp : ffff8000800ab9a0
[    2.365294] x29: ffff8000800ab9a0 x28: 0000000000000000 x27: ffff000886678fa0
[    2.372631] x26: 0000000000000000 x25: 0000000000000004 x24: ffff000886072a00
[    2.379964] x23: ffffacd026fe0058 x22: ffff000886e99800 x21: ffffacd027ff759c
[    2.387299] x20: 000000000002a014 x19: ffff000881d6d8c0 x18: 0000000000000000
[    2.394633] x17: ffffacd0281cb798 x16: ffffacd0281cb808 x15: 0000000000000001
[    2.401968] x14: 0000000000000006 x13: 0000000000000002 x12: 0000000000000000
[    2.409302] x11: ffff53bf861c2000 x10: 0000000000000228 x9 : 000000000000003b
[    2.416636] x8 : 0101010101010101 x7 : 7f7f7f7f7f7f7f7f x6 : 0000000000000011
[    2.423969] x5 : ffffacd0267b2ca8 x4 : 000000000002a014 x3 : 000000000002a014
[    2.431304] x2 : ffffacd0267b33bc x1 : 000000000002a014 x0 : ffff800081c2a014
[    2.438640] Call trace:
[    2.441165]  regmap_mmio_read32le+0xc/0x24 (P)
[    2.445745]  _regmap_bus_reg_read+0x70/0xb0
[    2.450056]  _regmap_read+0x60/0xd8
[    2.453659]  regmap_read+0x4c/0x78
[    2.457170]  clk_rcg2_shared_disable+0x2c/0x84
[    2.461755]  clk_rcg2_shared_init+0x10/0x20
[    2.466068]  __clk_register+0x1c0/0x970
[    2.470033]  devm_clk_hw_register+0x5c/0xd4
[    2.474344]  devm_clk_register_regmap+0x44/0x84
[    2.479015]  qcom_cc_really_probe+0x448/0x628
[    2.483502]  qcom_cc_probe+0x5c/0x80
[    2.487187]  se_gcc_nord_probe+0x18/0x24
[    2.491229]  platform_probe+0x5c/0x9c
[    2.495009]  really_probe+0xbc/0x29c
[    2.498694]  __driver_probe_device+0x16c/0x19c
[    2.503272]  driver_probe_device+0x3c/0x114
[    2.507586]  __driver_attach+0x94/0x19c
[    2.511534]  bus_for_each_dev+0x7c/0xdc
[    2.515481]  driver_attach+0x24/0x30
[    2.519164]  bus_add_driver+0x168/0x204
[    2.523112]  driver_register+0x5c/0x124
[    2.527060]  __platform_driver_register+0x28/0x34
[    2.531903]  se_gcc_nord_driver_init+0x24/0x30
[    2.536488]  do_one_initcall+0x58/0x180
[    2.540438]  kernel_init_freeable+0x218/0x300
[    2.544927]  kernel_init+0x2c/0x1e8
[    2.548537]  ret_from_fork+0x10/0x20
[    2.552221] Code: d65f03c0 f9400000 8b214000 d503201f (b9400000)
[    2.558495] ---[ end trace 0000000000000000 ]---

Shawn
