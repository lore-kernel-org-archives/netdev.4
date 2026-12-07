Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796669083;
	b=2RKGpDVz13CXL9Rw+6Ap7n7Xa2DR+q61ahVqPPpVUM1a4Y8EYL4Q+ljmf2DdewTrzpGq
	 IzpR0yHu+2JWl/QIR3P/d5b+DEeu8ufLRey/DsOKzV+PFyJEYQm4AMSMlXM9bWPVkxmGL
	 ddIuJsS6KbhdiQPB0TFtiEQTc4QrsajLIn2CV1X7ncIaBdR8TXq6tEOZV7gf1xxEYLI/V
	 ZEESLOsdHkl7rR9dXCS/81Q6Xa41AOAq+otmkd7DwzZYET+MFGm5hC8TZxnxIznIDc+BD
	 8mD9jRkZQjTNSJh2SdqvqyohWbNqGpLVpaG8IDGgZkiqsS9O7HvEisinfEll+HMjQAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669083;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Rs246mszJ++CczOgTG/F9Q9h34BdcYk1kuX36Q1dcr4=;
	b=ktfApVecYrTe4QvyKmvnbGxQECGnJe8EQhkZ/rvQRO0LctpX77JrghdxfxXXO3lJvnmX
	 B7Dux0zx8DMReDRB+xTNE/ZQ38yOF0Dt60+wRDbRLUwHmvi+bXiRc4Q6RcFuwToXoL7XQ
	 z7zJNSyAgbtaS6TQ1MYtX23gn+PW9kVOvEYnNJtVx/dREymoUINqHmok3CJIS7uSDtB1h
	 nbC4TuJ51w/vrH5x+EPanwYXX4ICkM4PMU7ozu8nQnnRWQ+cuVoAl2sDCS4cOL3tHEvFr
	 tqVydo2/Fm16aQWYMfUmojDQZNYbel/xGL/9FzLRBuTDpLJi7hegKDX9nv0jaJwiCYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DQGcE642;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mox9mlTS;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5E2F606A335
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 18:44:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5E2F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DQGcE642;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mox9mlTS
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GVZOO1656281
	for <netdev@vger.kernel.org>; Mon, 7 Dec 2026 18:44:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Rs246mszJ++CczOgTG/F9Q9h34BdcYk1kuX36Q1dcr4=; b=DQGcE642x5ielnhh
	QFcQ9aZsxBytqJ6qmhHrifW3mp9Rusx5eRXwFeO3WAWvZWW7oAri3qC4zgNUNEIF
	zetHukC9ddYex77mOk15LoDHcVyPHtRPSrNTt7+Kh+Pvo/ZaVfUBqsLKeB/VS3BU
	ySYq9yJlGw/tIf3KY0zXUn1pyCQcIJz2tjFsuak+epzzYDQM4ovIH4fdGSXT/tFA
	tBjxUCFLhYkb9e78PSYZmzNvttHoZkFSr/mpy3xW1mK3Fua2rT6bo7eLjbGco4su
	/9iZdUlyKuQ7XkaLagGdTHNaVlf5uO45CL2IM1L0qct6JkrEyonV6hVdjD1BdOaR
	d5dWSg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdqt9k92e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 18:44:41 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94a37bdbae0so532373485a.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 10:44:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796669067; x=1797273867; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rs246mszJ++CczOgTG/F9Q9h34BdcYk1kuX36Q1dcr4=;
        b=Mox9mlTSaGGlqdDY2eR5G5LaffgsPQK3SBh2424bMJyRtXwRJwyNEBsSRbz4VwG3pE
         YhwPRrFarH4K3IYLJXnN8WVaDY4w6v4E9qg/7QyZS6+d+zhni+ZIV719aGTlHk/x0WzW
         683uoaYiaqR7b8s7T5Ycikr0En7hVbLkqD/zLzTjQgln1ZVpQkSjV1m/ufWeXAAuqzqq
         IUYpQaIZ730SDYLos84SHQ91Fnnu1aD4FKr7cIqHZnPyENKZSQGqyD/MYjUbMV249nW4
         KBhJgqemVGEnOZzLm0D2X0H0Yg6WHxB/U3IFf9Jk2D1CBEP+DrytqkPsVLYFIJ8/iDx5
         xyXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796669067; x=1797273867;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rs246mszJ++CczOgTG/F9Q9h34BdcYk1kuX36Q1dcr4=;
        b=gkR4K/IFyroDXyOgbbmYCtnrwOu2+ZHjbsZz9zwCihAz0I6AVGEKZL8kqgE+pbGQWa
         wwNiJRlwbAlvDptaegXle94sH/+amduVGccImKeWitUU4RuQEWmAc1EaIJWezQr04y52
         59Fukh5GuwLXpSCmwHYvvO/JVcdbV6oEFhsfGgKNgKcstMzuQwJxD/gGyVJ3bJT/pkJa
         7y4nH0902Lg8UsPue1hBAJBbhTuKrd1iJMrYYA2hDUu67SijS9PAvC9kdCmNhLzKchAZ
         fQHDmrqy2pIcXyDCn0O1nQiSYZnOEnVfp6Jh8PmmoTJ+G66nyjk1bBEMYXCXuCZp83C1
         24yw==
X-Forwarded-Encrypted: i=1; AL+hErF5VnXJZNndR+APweQ00Yp3qlaapar7D66fztvZoTvGxO7XU8W4RCPNc+RZZwq/1Ip0O204uCk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/yGOtvOlaJewxMPFq+qD2q/qKLwOjXBqq/miMzziNfT4ld29Q9
	LV2x7Nv3FDxcX2rnftwnQs7mt9dvrRpVPhMlbOSOVoLLttpPFauzBNCQ3KHDkqs/tkToGKP/I00
	aawMWIYUWdXh7yAuJqgcZE4j0Ht92cFxc2/K6PpLuO2AxK/RASX9OTENZHAg=
X-Gm-Gg: AZFdTZfTtxmmQnyEKgjglev8Mgc96H5u4z9aUk5ZGchyC0nzIOiQWyouY8ZRlslA7DP
	sE7PncK/mgpinCqLpXetEQB2b4a2ek6GTJuSGtRnI7jyaD6v31kFOKB8zeiQOPvFrM3ghmgLLNh
	VcCrkUpB8nzltnGlQ1Q8mMG73F5gAO1KiGbiraO0jQA84wAeJfqTdWbqDmffHGPEZr9jwhRtx8C
	Bwa1k/PMvBQ2z7OYSSB4ls2uqTNAq0oZR9IVUGRl/dtTZ9fCpNZoGVGxMsqsKurHx5scxee1W/K
	nIhUG+5fc7J22/6EN9dSXHacnumRycnd+TnH2zM3zC1+26sJ2ejjzRenhiGcO70JGD9UyQcijTS
	3oYYaJk2e6IJkehNtAHTgdpnLkwRupU4fCiFzf/MiWtkKwuUpAN5nxl1znWVXsYT5smlmVQfLlg
	cwsZnyMCZ5+CxSzEdexZ8WhruOiaU3qRs1hGpXPoAvM9t/Gx4enenH+npVMvYSm4YZ25mFGlQuE
	KLx3nUGmVgqXlR761AY6hBeKPu9FbW+ZZ6h/tRM8A==
X-Received: by 2002:a05:620a:261b:b0:93f:2d10:ea49 with SMTP id af79cd13be357-94a82dee1e0mr1690790385a.45.1796669067354;
        Mon, 07 Dec 2026 10:44:27 -0800 (PST)
X-Received: by 2002:a05:620a:261b:b0:93f:2d10:ea49 with SMTP id af79cd13be357-94a82dee1e0mr1690780585a.45.1796669066747;
        Mon, 07 Dec 2026 10:44:26 -0800 (PST)
Received: from ?IPV6:2001:1c00:c1f:2c00:fa97:33f5:8404:56d6? (2001-1c00-0c1f-2c00-fa97-33f5-8404-56d6.cable.dynamic.v6.ziggo.nl. [2001:1c00:c1f:2c00:fa97:33f5:8404:56d6])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5560a98be1sm111023866b.7.2026.12.07.10.44.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 10:44:25 -0800 (PST)
Message-ID: <2df09fd4-179f-405c-b3fd-6471978ee0b9@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 19:44:24 +0100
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
From: johannes.goede@oss.qualcomm.com
Subject: Re: [PATCH RFT 01/19] ACPI: LPSS: Pass struct device * in clock
 registration
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>,
        Ryan Chen <ryan_chen@aspeedtech.com>, Joel Stanley <joel@jms.id.au>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Andrew Jeffery <andrew@codeconstruct.com.au>,
        Billy Tsai <billy_tsai@aspeedtech.com>,
        Tan Siewert <tan.siewert@9elements.com>,
        Manivannan Sadhasivam <mani@kernel.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        Taichi Sugaya <sugaya.taichi@socionext.com>,
        Takao Orito <orito.takao@socionext.com>,
        =?UTF-8?Q?Duje_Mihanovi=C4=87?= <duje@dujemihanovic.xyz>,
        Andrew Lunn <andrew@lunn.ch>,
        Gregory Clement <gregory.clement@bootlin.com>,
        Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
        Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>,
        Abel Vesa <abelvesa@kernel.org>, Peng Fan <peng.fan@nxp.com>,
        Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>,
        Santosh Shilimkar <ssantosh@kernel.org>,
        Martin Tuma <martin.tuma@digiteqautomotive.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>, Lee Jones <lee@kernel.org>,
        Jiawen Wu <jiawenwu@trustnetic.com>,
        Mengyuan Lou
 <mengyuanlou@net-swift.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Linus Walleij <linusw@kernel.org>,
        Thierry Reding
 <thierry.reding@kernel.org>,
        Jonathan Hunter <jonathanh@nvidia.com>,
        Geert Uytterhoeven <geert+renesas@glider.be>,
        Magnus Damm <magnus.damm@gmail.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Sylwester Nawrocki <s.nawrocki@samsung.com>,
        Chanwoo Choi <cw00.choi@samsung.com>,
        Peter Griffin <peter.griffin@linaro.org>,
        Alim Akhtar <alim.akhtar@samsung.com>, Nishanth Menon <nm@ti.com>,
        linux-acpi@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-aspeed@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org,
        imx@lists.linux.dev, linux-media@vger.kernel.org, mfd@lists.linux.dev,
        netdev@vger.kernel.org, linux-gpio@vger.kernel.org,
        linux-tegra@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
        linux-samsung-soc@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
References: <20261207-topic-clk_chore_nulldev-v1-0-c6e928b44ea4@oss.qualcomm.com>
 <20261207-topic-clk_chore_nulldev-v1-1-c6e928b44ea4@oss.qualcomm.com>
 <axbjbUXrdCii_0qs@ashevche-desk.local>
Content-Language: en-US, nl
In-Reply-To: <axbjbUXrdCii_0qs@ashevche-desk.local>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2NCBTYWx0ZWRfX6G8taaHpr78d
 3soOGH+r1UlZFUXTn6HaIzk8P0jIMfrcUFQfTh21RkZ8ykQV8U4IpOFQ29xgV1LwC+YGeYdgHNF
 MV65qRfXbB9ONRk+ggCjK9lQjqLxIyI2PHgWhzNaM09slOXiEDtxdlTFiw7OLLuufetMyNpDknq
 FR0gtJqwnobwKHhNUryfl8KflXW4hwYyLDEDjsKRl7Hh2NnWRVOmp9FQtbYeIcf0T90QkUZM0qP
 Qp9GvThU3pXJdq/+Ns2rD2MYnxzShRr+7IbcZe5lBxJTI7UeXIO67eAbVHBAxC3p6oQMMwmkZ9e
 9YZK+HaUxyj0f2Igp7DQenohdO/E/zHHDcB+nHHaG7ZIgEUJC5FldVunE/j5KyfY01YZYiVai8q
 iD2uHWsUgn6VseA0IjcABMi+7BVzlBO858BTZzgEoPCRQpzlZjyunFBflwHacXZ8np447FJszwy
 qCarBB2Dvvmcu6qrFMg==
X-Proofpoint-ORIG-GUID: qHxjGB94xq9-Fuj3IKPjEH47Punc9dLF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2NCBTYWx0ZWRfX8IReC/skUHf7
 YSeNJc72sWBCDH5tik/nLrKL6+lZMo2/FV5WBIuNq8qYYkBjmu0PmQkv0N7cILoZrhuIjV1bDYn
 bh2oFnMqrx3vpcJIx+3VxFsW1ntEFiw=
X-Authority-Analysis: v=2.4 cv=eoBKXYpX c=1 sm=1 tr=0 ts=6b16fe99 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=cVjT5PipJKXvpAtJYvsA:9
 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: qHxjGB94xq9-Fuj3IKPjEH47Punc9dLF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0
 spamscore=0 impostorscore=0 malwarescore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070064

Hi,

On 7-Dec-26 17:48, Andy Shevchenko wrote:
> On Mon, Dec 07, 2026 at 05:40:38PM +0100, Konrad Dybcio wrote:
>>
>> Clock registration functions allow the clocks to be associated with
>> their provider, e.g. to track their runtime PM state. Pass the nearby
>> struct device ptr to enable that.
> 
> ...
> 
>> static int register_device_clock(struct acpi_device *adev,
> 
>>  	prv_base = pdata->mmio_base + dev_desc->prv_offset;
>>  
>>  	if (pdata->fixed_clk_rate) {
>> -		clk = clk_register_fixed_rate(NULL, devname, parent, 0,
>> +		clk = clk_register_fixed_rate(&adev->dev, devname, parent, 0,
>>  					      pdata->fixed_clk_rate);
>>  		goto out;
> 
> I'm not sure about this. I think for pure ACPI device we must have a platform
> device as physical representation. ACPI device per se nowadays has to be
> considered only as a virtual companion. Rafael will correct me, if I'm wrong.

I believe you are correct. acpi_device-s really are firmware nodes which are
also a device for mostly historical reasons, but acpi_device-s should not
be used as parent-devices since they are really firmware nodes only.

Regards,

Hans

