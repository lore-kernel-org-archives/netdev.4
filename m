Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585672;
	b=k6EnnvoeYJ0cSI5+I78YKJy3sqVw7DeykPGL8KJCDVpnlrgoFlh7sEAROgyhMV6wwPWO
	 U80bbADkiNeJBVac7P12Rr29K2jz+Rauh+iwKRayb2NA0EqR06vx5d9BFuQigS5VE6Rdn
	 iMk/MX1w7H17ISKYOW9qSCjwnNxTCLTgamo/y/TO7p+n/xOzaUNaywL5U9mdEcJeeglti
	 PfQl093VfXnhJ5LeDItIdCQh3EjKCeQgW+7gIlsrXpTto6XLmPi287wbFSWBCUUA2jmEn
	 lIzFIfOtnK+oEaydV7vpJpVmHbDv7UFXQCwCR0KdJN7Sms3tyGrrlNwrMIgbKvJZNWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585672;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SSxuOL6oWmQxYA3fG7tQHvSrD+jAx6QsRzzeYF0u2/s=;
	b=vrDL2Rti4ck2G7DF9rLifxYoh9S/Qo490UqL7aBCZ4CtpQKlenT6yOTddKl1gUc/L22H
	 3V+JHjJiUgTT6zNGG+XKShx8Dp+n8b9qEgNFjeFe62RKvTbmjHZIKMcZn9qhLvnvN+uZD
	 VWmwgfhg5roTClEpc9lxk0W7qB0FEq7XdVjlQDaaPPA0cW33v+/OhIHXgo/Bv/OKC6d0y
	 g92HtHQNe0eUcGFHH0xulISB2zDDXgxFknzNriRhLQzQ5//rc6XkD+vfIBlEnDVIIULO6
	 GRTAvXcS/gYam8Dh/Z93TeByge5nvxuT7ZE+uSTabcPqSpTpIQytZGbxTaC0Rmbp0iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JdfeiJRe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iY50033b;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EABCF606A331
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 09:21:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EABCF606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JdfeiJRe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iY50033b
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q8mA2015411
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 09:21:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=SSxuOL6oWmQxYA3fG7tQHvSr
	D+jAx6QsRzzeYF0u2/s=; b=JdfeiJRewWrcR8FbVjVtU93XEll0LU322YHgO+UM
	6PlX2LwLjKSYZPs2dqzUTtw9F5pBrFKQeaOKKn3DQ+yLGa4iriCgm1cgfq5Tavee
	tzECz9spqQhmyisnUJLdGnzSYSDVJ1Jm6Xp/tdGXgqCc+LG+Udhd3z2UUuTJb86E
	ZIokpnZKbsp6flt3YCg4zr2PZGFfiZdbl4oT/A3GRy06shcitfmpgNUHykhdlhBj
	3mG+vs/uQjl5EMDlkNItqakVx4N5qUI3fprIPoiJIIPLfgxS+fvg7cnRDTNMcBmv
	CnRiu1FTxIq+bGaBit1x5L3Z4HfPmQF8PFf7OPmcfTJWWw==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7aax7f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 09:21:09 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0651873abso19153025ad.2
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 01:21:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797585669; x=1798190469; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SSxuOL6oWmQxYA3fG7tQHvSrD+jAx6QsRzzeYF0u2/s=;
        b=iY50033boibYrq+QrP0gZjXEoy+RLnkqt78uE3R+zJBBD57Wckmxu+pawgUbX0KXHl
         2pTWvWnwpjZ2GqBj8gpMYWbVAME3GLrCrbPF8mklEvQ7EJOljBxfzQpIjNSACGMNj6lE
         hj9YxIVrDHgHxO+Nc6uZxyH9MwZ4m6oemDVFnnp+khkzobOvBbenAG1CgonwpXAEK2si
         pM6hLmsCYGH0sqUiwqdnmf2aMSXp8icvwYvP0crHoWguiOoDCJ+amZ0qTF1zKw8BLsPU
         WmOMgEQ1YnB9tUTxqDqlHhwN+vAPYaSc222Uka5J6xmxukOg49KmKKQ+oJ2JCnyCnmWK
         XdVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797585669; x=1798190469;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SSxuOL6oWmQxYA3fG7tQHvSrD+jAx6QsRzzeYF0u2/s=;
        b=UuLMEIAPILa44x4fhoghPD5nYKG577t575ZCC6oAMyasa6fF8sOrNhu216kYi8MgTU
         KcQS7/pC0S+LY1fufSu32wRObBI141Oacv8BOngbIB/DAQTDFbb/et/0tYrhQw3oJI8K
         PccnAy0sSVDF7kgt5whWpfXeYhkgRUsWM87Yv3+L579f2yD/Jg6JY8mhds/782RfuV5q
         Poif+V4IlVJ85oeOlLF+AkpFKCiG1xO7RQS5mDoNEqyAtfXUfpuhhBXFOYq1cBuTHEiG
         J6yVyKlS9/DCoaD2DEhRsPdVrxFCsjECL/RAUMpzlK1kApOcZeuxOIm2I82Mg2ndqO8r
         qcBw==
X-Forwarded-Encrypted: i=1; AL+hErEmj6EcQvBhdlry1e6uIlTXclrQ0FL9troB7bN6tWQyU5A5sUn1ysfKdWx30HZ5IHjQF6Ug2qY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqWpdNRhdGezNiixSO5kYIniwFov85aUrDcuvx82AEKw95F96b
	8I5yC7h8iulA+TI7FBeSC2YYZZKp4JpH5sSVgfZeSjGc8b1HXkdS8KL4rCfPpfz/X0KRV7CPIIJ
	j0obPmK1gCPt5ojYGTKi/Vx3jWAM3/kE+8a1wn8E6GelWuKV3eQNfpNoT3iE=
X-Gm-Gg: AZFdTZdLypDZYoEKAQKR2wQbxzzxMLp8ASjta86b2jHa5n9gBJA+HVYXtds2bJlQZRS
	2jHeDbDBv2k3Jwml9nePjNXNcHavo4AgqGbsbqG1BwBApwsdMKi2To27BFvyFZb5fzKQLAFWtC1
	ii29lP93ODnPmec9TYalnyU9cNOFRSubkm7nRPJra47kYIj6NF9t+wROJAMVZh1n/1X90kfhku2
	KKh/xQqtCFgshi2NF57l0sksTbscTysw64eTBfVWHB7jnxp1IEbMZw1MqI5VybqAWJU5EUialoS
	51QdaxeB2sDs9kWi2D6fjZhkKS+x/LlEAulbulah8hV+ToTO6XWZwNbMUmAsfdhAZ7BC81Z0iTZ
	sTPdms5vBCAtkbJEyaMyVL64D3y3Swbc7DI+EhgA+Yi+SAJrRmZH9XBMxMw2iNDnKiqxrI9e4IQ
	==
X-Received: by 2002:a17:902:ce10:b0:2f5:23f6:4282 with SMTP id d9443c01a7336-2f56b6adf64mr14080555ad.56.1797585668502;
        Fri, 18 Dec 2026 01:21:08 -0800 (PST)
X-Received: by 2002:a17:902:ce10:b0:2f5:23f6:4282 with SMTP id d9443c01a7336-2f56b6adf64mr14080025ad.56.1797585667812;
        Fri, 18 Dec 2026 01:21:07 -0800 (PST)
Received: from oss.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f52bf8788esm60865475ad.11.2026.12.18.01.20.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:21:06 -0800 (PST)
Date: Fri, 18 Dec 2026 14:50:55 +0530
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
To: netdev-bot+sashiko@kernel.org
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
        kuba@kernel.org, pabeni@redhat.com, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org, afd@ti.com, andrew@lunn.ch,
        hkallweit1@gmail.com, linux@armlinux.org.uk, richardcochran@gmail.com,
        andersson@kernel.org, konradybcio@kernel.org,
        alexandre.torgue@foss.st.com, peppe.cavallaro@st.com,
        joabreu@synopsys.com, maxime.chevallier@bootlin.com,
        mcoquelin.stm32@gmail.com, lorenzo.bianconi@oss.qualcomm.com,
        netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net-next v5 05/10] net: stmmac: qcom-ethqos: add
 DLL-bypass for PHY-managed RGMII delays
Message-ID: <ayT69+S3yuANx14Q@oss.qualcomm.com>
References: <20261214-shikra_ethernet-v5-5-ea0221089a80@oss.qualcomm.com>
 <179753000205.3147.3982694006368345416@kernel.org>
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
In-Reply-To: <179753000205.3147.3982694006368345416@kernel.org>
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b24fb05 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=4AaRwo7DHhY4PtaQh5wA:9 a=CjuIK1q_8ugA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNyBTYWx0ZWRfX3hkXp6hmQJzg
 gg0YaXpAIFZskKARNdhqTrrULpk31fwTLkyYiUxLcG2gXpimCFYCujTSST4c4/fjivKpDVa2sud
 3MXH5baqKs7qlWdgRmq7wYtbMEcJrWc=
X-Proofpoint-GUID: PoeKM-ucyZ6jNOmDO5MaEqmWanWORqB0
X-Proofpoint-ORIG-GUID: PoeKM-ucyZ6jNOmDO5MaEqmWanWORqB0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNyBTYWx0ZWRfX6+So2jtKuk8Q
 Mwh1ceoyZoZ2heIcNqJzGNR89lmwvE8hJsOoGBBbnlNSrUY8gZVbtZSHR3EYzipqm7VxGfux1Ql
 N7UaSc3mSjT+pKKrxtjOIcUdbDca9ed1TLVkvPuu3qr/smWfVjsyjhAG4ZdMF4Y+9yXNpwWjmjR
 Ox04HiwEQ6IE/+RNpv+gYSjEbQNc+vykyoYx5p7xZAoH83+IyKIRh8x96No2nL6fOJ10gSAx9iT
 xIPcLQZiWJksbaBQofVx1/AxM2SgX5HYusvud0VaAm8PZXUjCGF7AvZkxqvsAWDECEm7hkXY6B3
 4OFAyeyZdIG7AjmvR/Z65vY26jmQUU9DBdFMnh8VnDsTP0Th5CIk7ux7+C7Am1SjhvzoJJC8Xdh
 VlChgNNGm3AIJjyt69kqBkp2E2r8sbhZmEamNqM88ssnr19zChZ8TojGZteyaSWqC0Y28Gb4Dke
 n6GVBCxK/nFpje5DtPw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180037

On Thu, Dec 17, 2026 at 05:53:22PM +0000, netdev-bot+sashiko@kernel.org wrote:
> > +static void ethqos_rgmii_id_macro_init(struct qcom_ethqos *ethqos, int speed)
> > +{
> 
> [ ... ]
> 
> > +	rgmii_clrmask(ethqos, RGMII_CONFIG2_TX_CLK_PHASE_SHIFT_EN,
> > +		      RGMII_IO_MACRO_CONFIG2);
> > +
> > +	if (speed == SPEED_1000)
> > +		rgmii_clrmask(ethqos, RGMII_CONFIG2_RSVD_CONFIG15, RGMII_IO_MACRO_CONFIG2);
> > +	else
> > +		rgmii_setmask(ethqos, RGMII_CONFIG2_RSVD_CONFIG15, RGMII_IO_MACRO_CONFIG2);
> 
> [Severity: Low]
> 
> RGMII_CONFIG2_RSVD_CONFIG15 is GENMASK(31, 17). At 10/100M this line
> therefore sets all 15 bits of a field the driver names as reserved.
> Does bypass mode really need the whole field set to ones?
> 
> Everywhere else the driver clears this field. ethqos_rgmii_macro_init()
> always calls rgmii_clrmask() on RGMII_CONFIG2_RSVD_CONFIG15. The POR
> tables also use CONFIG2=0x00002060, where bits 31:17 are zero.
> 
> If the programming guide only needs some bits in this range, could they
> get their own names? Another option is to write a documented value with
> FIELD_PREP().
> 
> > +
> > +	if (ethqos->data->rgmii_config_loopback_en)
> > +		rgmii_setmask(ethqos, RGMII_CONFIG_LOOPBACK_EN, RGMII_IO_MACRO_CONFIG);
> > +	else
> > +		rgmii_clrmask(ethqos, RGMII_CONFIG_LOOPBACK_EN, RGMII_IO_MACRO_CONFIG);
> > +
> > +	rgmii_setmask(ethqos, RGMII_CONFIG2_RX_PROG_SWAP, RGMII_IO_MACRO_CONFIG2);
> > +}
> > +
> > +static void ethqos_configure_rgmii_id(struct qcom_ethqos *ethqos, int speed)
> > +{
> > +	ethqos_set_func_clk_en(ethqos);
> > +
> > +	/* For rgmii-id mode, the PHY should add the required delays.
> > +	 * Therefore, power down the DLL and program it in bypass mode.
> > +	 * Program the IO_MACRO as per the settings recommended by the
> > +	 * programming guide for bypass mode. This will ensure that the
> > +	 * MAC core doesn't add any additional delays.
> > +	 */
> > +	rgmii_setmask(ethqos, SDCC_DLL_CONFIG_PDN, SDCC_HC_REG_DLL_CONFIG);
> > +	rgmii_setmask(ethqos, SDCC_USR_CTL_DDR_BYPASS, SDCC_USR_CTL);
> > +
> > +	ethqos_rgmii_id_macro_init(ethqos, speed);
> > +}
> > +
> >  static void ethqos_fix_mac_speed_rgmii(void *bsp_priv,
> >  				       phy_interface_t interface, int speed,
> >  				       unsigned int mode)
> > @@ -524,6 +589,12 @@ static void ethqos_fix_mac_speed_rgmii(void *bsp_priv,
> >  	unsigned int i;
> >  	u32 val;
> >  
> > +	if (ethqos->data->phy_managed_delays &&
> > +	    ethqos->phy_mode == PHY_INTERFACE_MODE_RGMII_ID) {
> > +		ethqos_configure_rgmii_id(ethqos, speed);
> > +		return;
> > +	}
> > +
> >  	dev = &ethqos->pdev->dev;
> >  
> >  	/* Reset to POR values and enable clk */
> 
> [Severity: Medium]
> 
> This early return skips the "Reset to POR values" loop.
> ethqos_configure_rgmii_id() only sets three bits:
> 
>   RGMII_CONFIG_FUNC_CLK_EN
>   SDCC_DLL_CONFIG_PDN
>   SDCC_USR_CTL_DDR_BYPASS
> 
> ethqos_rgmii_id_macro_init() then changes a fixed set of IO_MACRO
> bits. Is it safe to assume the other registers are already in a usable
> state here?
> 
> These fields are never written on this path, so they keep whatever the
> bootloader or a previous kernel (for example via kexec) left:
> 
>   SDCC_HC_REG_DDR_CONFIG: PRG_DLY_EN, PRG_RCLK_DLY, EXT_PRG_RCLK_DLY_EN,
>                           EXT_PRG_RCLK_DLY_CODE
>   SDCC_HC_REG_DLL_CONFIG: DLL_EN, CDR_EN, CDR_EXT_EN, CK_OUT_EN
>   SDCC_HC_REG_DLL_CONFIG2 and SDCC_TEST_CTL
>   RGMII_IO_MACRO_CONFIG: INTF_SEL, MAX_SPD_PRG_2, MAX_SPD_PRG_9, GPIO_CFG
>   RGMII_IO_MACRO_CONFIG2: RGMII_CLK_SEL_CFG, CLK_DIVIDE_SEL
> 
> The commit message says:
> 
>   The retained DLL and DDR delay fields are outside the active timing
>   path while the DLL is powered down and DDR bypass is selected.
> 
> The existing has_emac_ge_3 10/100M sequence suggests otherwise. In
> ethqos_fix_mac_speed_rgmii() it sets BIT(30) in SDCC_USR_CTL, which is
> the same DDR_BYPASS bit:
> 
>     rgmii_writel(ethqos, 0x40010800, SDCC_USR_CTL);
> 
> ethqos_rgmii_macro_init() then still programs the external RCLK delay:
> 
>     rgmii_setmask(ethqos, SDCC_DDR_CONFIG_EXT_PRG_RCLK_DLY_EN,
>                   SDCC_HC_REG_DDR_CONFIG);
> 
> If the EXT RCLK delay stays active under DDR bypass, a leftover
> EXT_PRG_RCLK_DLY_EN would add a MAC RX delay on top of the PHY's
> rgmii-id delay. Is that possible here?
> 
> The has_emac_ge_3 POR tables also use DDR_CONFIG=0x80040800. That means
> PRG_DLY_EN (bit 31) is set at reset, and this path never clears it.
> 
> Later in the series, shikra_data (has_emac_ge_3=true) and qcs615_data
> set phy_managed_delays=true and have no rgmii_por table. So no baseline
> is ever written before this sequence runs.
> 
> Should this path explicitly clear the DDR_CONFIG delay enables, the DLL
> enables and the INTF_SEL and MAX_SPD_PRG fields?
> 

The DLL-bypass programming sequence explicitly programs every register
field required for bypass operation. With the DLL powered down and DDR
bypass selected, the retained DLL/DDR delay state is outside the
active timing path. The remaining untouched fields are not inputs to
the documented bypass sequence, so neither a POR table nor additional
clearing is required.

The RSVD_CONFIG15 value is also part of the prescribed speed-dependent
programming sequence, rather than an arbitrary write to reserved bits.

	Ayaan
