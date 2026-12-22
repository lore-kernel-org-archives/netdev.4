Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797939413;
	b=TzRDs1iCjvsi3Kfze6/5igwBloBrtOLSZeSZntTnbD5j7MqtLocWfggI78GLOUyz+mYR
	 L/uTAqtcdlgTvvj95Xcr8MDDLoYdjZKiUbv1RqpzcD6gJFPFRL3tL1Am3cOQoSzi+okZe
	 KhK8sNQC3UhsAuJ2NGK3iVbyF2gWqcSScLBAUnh5kX4xyyWN/6TdqyRZHrH5tQfueDSWC
	 BiaiI0Wh9P7kobMS8KdnCzgc+SRZH1UfVokPX/Rs54Z/0EkL9PMigQ3oDeGRYf7/kRmRz
	 zQ2GdoGhKkZ2HMnY0xzYLT+eF1neeinpE4wg/VNasEcieucsB4zs9QjSoSntLv2Ue5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939413;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Hf5guWocBGjnJvUvGtc25DU/UbiHv1XVsg3V5qgY/Fo=;
	b=sSgrp/RLyGK97l2vQl/DfODaM5Qr03/Ysy7XBTsBDwZUcHFKJ8tbk3Tk2skRFUlPXRhK
	 LFPydT1r4X9H3wpocWRGD21JK0GZHuzrDBeXN5CeHVLJpw+iA9erSbrG7wlNjq8y/INQI
	 Sy47b3sSkOYLS6GCnY2BJS9ngVb/R+04Ju7ycvMhZJldMZNVVD3ERWyXk9PWGhafBqx/G
	 lJTtPak0UbDkE1rIgwDKSIpij2gO7+EG6NxEBg4K86zsG/Zm35FvzNZxjx0HjY8OwKnnF
	 DIL71oY10gbhbTQbo1Hry50PSpPaEJngVx2X/uegp9tJFxp0ND69BTgyXFKhm85PqnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="AWbD9yh/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WHUA5Ff2;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09F26606A68F
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 11:36:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09F26606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AWbD9yh/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WHUA5Ff2
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BMto1077807
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 11:36:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Hf5guWocBGjnJvUvGtc25DU/
	UbiHv1XVsg3V5qgY/Fo=; b=AWbD9yh/7Scwh3s7V0hOHre96Ut/T78T7e0M6NcH
	hrcNG+oJA6MWlIqLnM3+gSbus3mdvt5uWntF/gkEZbGnIv03qjWKTFILtRjNPbre
	sAtcuxGN/5UrSHOPThOmfzbHI91UqwnFa5uM+VHDwUQjlM/R7RoIFYV8C/cvOeti
	G++k+yTOy6K3xmP1T7dWXfmESZ2Ifzzit5Dwm8c44fZkyNuzbmpo1hSgyeT3cozh
	cunxfi2HbBYzsFL51oP2Aa+wlSnN3+ouR4w3dtdoPiVtlft/KFGIGR5waWd6JDGX
	3WTOlIwvAcCPHDopFxDell1+iHhzAPHcszElezAfcxttpg==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqa0ub3gc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 11:36:47 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-30bcb065bfdso1002312eec.0
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 03:36:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797939407; x=1798544207; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Hf5guWocBGjnJvUvGtc25DU/UbiHv1XVsg3V5qgY/Fo=;
        b=WHUA5Ff2Qrg0rHRIr+yliKlgeCLWE/fD74l730dETV3UXYRE2OmQqOZGpW4uvCgLrk
         Knv4rTe/waiwatzmgAGS3RfrNjtt/TNYQQmVyPsB4kii97e89XlfOGBVev0EH19vGYQP
         wSG2TwNHSZ9uIcodPMsL3ZDkeoekL0k+3hZGG9uUd9ZZZw309WsICvrCnaSbVLzOGQ6u
         eoG8Lin1LOUtHxWDj9MteavAKcReimwWXYc5TtXnVY9Ti8RGlWOTgiCHEEQ8Q7xSlTjF
         LmFOjUD2pST/o6TMXTs0eQocb2TvkQhGPOl1JV7wraGNlh2Lt7W6tBMSgw2rGeIGDqyq
         qHyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797939407; x=1798544207;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hf5guWocBGjnJvUvGtc25DU/UbiHv1XVsg3V5qgY/Fo=;
        b=WewSuCSiFQHWcpMQU3KMJzHtUxAp0tXi96D9PU+qayosMf9aJCnlbYsiB8NS5cLhi6
         bhgt13EmX2vi+7tQhc3azDxiiCQnvLE3488nVTsLwEqvTcV8rWhbDaZR3aAbSqaKvffI
         FgxG/PFkBDXYLAhh0h3sRPC3avgjcVVV4jWsCeWOa9LKsfmw6GFB+7vaKzGarO4MovrC
         b6RENvm0c2Fs02Rc8JW5VQNebGnr6BTGz+KIUJRQNLMmmt9DzMRab90gDGcUMtHxzM0/
         G2DLgucqjJ3q1f/hsdNhyAMZPZU16Cp5V2YSHt5HzTwZZK8po82wHjAwWmDuYquEMc+o
         3G4g==
X-Forwarded-Encrypted: i=1; AL+hErGJKlSP62SKEXwiUv1b+MdRKMUwP+YK6sk7HInoiHTJUUEx1RIwODMSNoS7aTe0Fxxi5Mj+FuM=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4PzKlj426KLcRMHsXqW/ETvcOOGsn5NB3bsCWyQiPkCMm+TsY
	UP2CflS6A9yrYwks2C3ghi6qHuyCm/kT1kMI9vEPN2mq7DrEYrvvLED7nk8e5k8nFWD14GQK2vL
	h6mCGOfZLD0oXRDPlNhxDHUiQLthPAJokcqDSSXKGF5bzbZPSoFsojt8mGD0=
X-Gm-Gg: AZFdTZfh02ndFQT55fCBQLeDnwOU9sDIw3O0ILnfNqwfT0zZDkHDvj5hrZEkA/Xf09E
	g7pmP7Gwlj466YhDcVdJnroPdwFIM/W2zKJFGGIKJjMVchgMT1v0ruq7zmbuB56M6l4mlDLKeJG
	P22VKMk8a4Y72dfTcqVJ/s5yZ5rc8rc1Gj8gUuxzmFMn7n7CI5PW1647zj/5FymE48oSZGevScM
	+t/AtPbRCm2YpDqoYJ570kK4zFmLVFMZxZX36zMJnloWVx++KqcZj2rUvfFiP66uflXtay7Pp2Y
	8pC3QlTpToutWFvHkHptJnZB0Qy6GgKmLiNDspFWuI+U6raGwVW3sGGkqYgsXG8rH4gNhcpM8hV
	/1bfaYQf9D75jgupjufe3AlvUnolay/LcX7XzAh3KvYx9o8/mnoVGaj9EUJLgk6IzfywvefImoI
	4QH7OvY6pDgTfHvkYKxSKYEp8xrQ==
X-Received: by 2002:a05:693c:8949:20b0:387:4726:abb3 with SMTP id 5a478bee46e88-38b2787d8d4mr1552352eec.29.1797939406418;
        Tue, 22 Dec 2026 03:36:46 -0800 (PST)
X-Received: by 2002:a05:693c:8949:20b0:387:4726:abb3 with SMTP id 5a478bee46e88-38b2787d8d4mr1552326eec.29.1797939405836;
        Tue, 22 Dec 2026 03:36:45 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a300527sm35333534eec.6.2026.12.22.03.36.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 03:36:45 -0800 (PST)
Date: Tue, 22 Dec 2026 19:36:35 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Serge Semin <fancer.lancer@gmail.com>, Andrew Lunn <andrew@lunn.ch>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>, netdev@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>,
        Jitendra Vegiraju <jitendra.vegiraju@broadcom.com>
Subject: Re: [PATCH RFC net-next 9/9] net: stmmac: qcom-ethqos: add Qualcomm
 Nord support
Message-ID: <aypgwxAGLE6RmffH@QCOM-aGQu4IUr3Y>
References: <20260923-qcom_xpcs_nord_emac-v1-0-4b1c682af70f@oss.qualcomm.com>
 <20260923-qcom_xpcs_nord_emac-v1-9-4b1c682af70f@oss.qualcomm.com>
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
In-Reply-To: <20260923-qcom_xpcs_nord_emac-v1-9-4b1c682af70f@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: qyET4G9CeB8HdvxFtjVJJhXxGY2rx1Pa
X-Authority-Analysis: v=2.4 cv=XNil2ghE c=1 sm=1 tr=0 ts=6b2a60cf cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=w0clWalz_IrJ20n4SzUA:9 a=CjuIK1q_8ugA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzMCBTYWx0ZWRfXwlwKYa/jMcTp
 hnxyIrSj84FssQU3yO/Zwv7YkdR4oGfS0YxtVtTVWoSkIfqAiKMuCT32QgiEw+MFow9LQ13vvO1
 mlbOAaqW1y84YCcGdAXMs9gniCKDr+A=
X-Proofpoint-GUID: qyET4G9CeB8HdvxFtjVJJhXxGY2rx1Pa
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzMCBTYWx0ZWRfX7v3s+Ml236Xd
 o4DN/0xV9ilmRQ7h0jPGq+EW2wsDIZrwLclEZTj5mf7YbxVChWSKQKMQpTqT1mnGdimq2SfZ1rT
 81UO7NpRRd1itoSRZdgNiw5OPxSdtUedto4rx7s4nyKcY8JShOSnEl7UM5c7iEdBgRLH4o+knw9
 0nyiCAZ3/JneaUA7SySbfUcJSecDQTW5LEhr3oEZWu5RSePpGumkn6oah0tFKzG7FxOcVm1Va0o
 dwVsxLVj14SSNkWJplaJTtykHL+u/4JMmwK84ZPd2Ifi2WJxtK3iqhLb5v9GH48Xi4gole9IuKg
 ainmvoBehc7WvJVs8yxdq0f9KCHhxvCDhWYvIM8bCYNSf32xs5xgYgcLViWqGJ3S1S2tdxab7/8
 Q3YHd6fFJeVlGuNYGzsoQKWGnZDmizLCkIsT7boljsOM8egpX5nyzy44WZP2T9x40qU8p4oLiQZ
 FTMPHNPGAY3+Pzy4hhQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 adultscore=0 phishscore=0 clxscore=1015
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220030

On Wed, Sep 23, 2026 at 06:37:35AM +0530, Mohd Ayaan Anwar wrote:
> Qualcomm Nord provides two ETHQOS controllers based on the Synopsys
> DesignWare 25GMAC IP.
> 
> The Nord integration uses platform-specific MTL queue, DMA channel and
> timestamp register addresses. It also requires wrapper programming for
> USXGMII operation and an EEE clock vote for PCS link-up.
> 
> Add the Nord platform data, select the DW25GMAC core, describe its
> register layout and configure the ETHQOS wrapper for USXGMII. Also add
> the platform-specific loopback control needed while the MAC is being
> initialized.
> 
> Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>

Hi Ayaan,

I've been testing this series on nord-rrd, where eth is an AQR113C
connected over USXGMII with in-band (Clause 37) signalling. That
exercises EEE, and I'm seeing a problem there.

Once the AQR113C negotiates EEE with a 1000BASE-T link partner, the
XPCS receive path breaks:

- on an idle link, the MAC counts hundreds of RX LPI enter/exit
  transitions per second (mmc_rx_lpi_tran ~42000 within a minute
  of boot)
- SR_XS_PCS_STS1 shows the receive link repeatedly dropping
  (latched-low), sometimes with the fault bit set
- traffic stops, and most boots end up with a link-local address

What I tried, on a failing boot:

- disabling MAC TX LPI (ethtool --set-eee tx-lpi off): no change
- setting LRX_EN/LTX_EN in VR_XS_PCS_EEE_MCTRL0: not reliable; it
  recovered once when written by hand, but having the driver set it
  at config time didn't prevent the failure
- clearing TX/RX_QUIET_EN in VR_XS_PCS_EEE_MCTRL0: the RX LPI
  flapping stops, but the receive link stays down and traffic
  doesn't recover
- disabling EEE so it is never negotiated (STMMAC_FLAG_EEE_DISABLE):
  10/10 boots good

Some observations that may help:

- With an external PCS, stmmac assumes every PCS-supported interface
  can carry LPI, so EEE is enabled by default on Nord.
- xpcs_config_eee() only programs the VR_MII EEE registers, which
  read as zero on Nord in this mode. VR_XS_PCS_EEE_MCTRL0 is left at
  its reset value (0x899c: LTX/LRX_EN clear, TX/RX_QUIET_EN set).

I'm not sure whether EEE over USXGMII is expected to work on this
XPCS integration, or whether it needs extra PCS/SerDes programming
(perhaps related to the "eee" clock this patch votes for). Could you
take a look?

Shawn
