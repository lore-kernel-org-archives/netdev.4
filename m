Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259700;
	b=COOKSTpzqcYgBVOjMTO/5RijOOvGlM2OtU5Q7Uoez3lMYXVlycFhw5nYYcMwkwYgBUHL
	 jWSNDW4FwKh4z1mMzU8CebtqWo0JBBg8vHti2XxlsmB8uaASrajOC2c/qIX/JBk3jLMCg
	 jEcJZW/N/ZfvHbfzldUGGivVkWchEFC83YWXr57DTCoSnZTS2xUwZ+UQMIO/b5jkbcC6y
	 +NkJWEsXAIEbqG1y2z71n5T0/DjRnqWwAnBHchccutByrTHbz/LL89YOcwc87VEnXzXkr
	 H0TYhduAyZFrZSaaj1A+H1pcFPVsZYEhe60SXNFFcyyuIW897QXoZp1K39aKXy2QXFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259700;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ypUGd0rikbsXB+8zAwiK2Z/Fsqfwuy65xHQVhJvMoIw=;
	b=5XgP9scOVi7i3DO5oHEgtNPyti8JLmYubgb+kxdwNK8KLDhxNGhXKp3Po+QR/WUMB6SU
	 Rr/m5FOfe7qZys7UaXikUwhii4ODkXNIP94MAf3kegl3lLhX20m6bKqrHi8vZhyM9b6sM
	 RDT7s7S/07qEztNJFRGyTdeFoqaJo490Hs75xYr5Gvbu0MGuK7LLPxgIMnXqcL9qHbH/J
	 GRwrtZ3tubM7G/enbHblJGzIvZYQnhGYw6knPXVhi6jwfQx1Ua8RccxSkj0F80/qRM7oI
	 gAweQWgxjXW2I462lUc5fGQ+lpg0KQA6veKlN7XD9lcR9Fo6VonQfO4Oe0Yq7FeDkSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HQcW86TX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j47RC7zs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7764C606D367
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 14:48:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7764C606D367
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HQcW86TX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j47RC7zs
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjt7r3671930
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 14:48:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=ypUGd0rikbsXB+8zAwiK2Z/F
	sqfwuy65xHQVhJvMoIw=; b=HQcW86TXvo9P/EXoQhvxO1HlL9R83UVOxZoV5SOT
	nLZ2nwTzzc2oiX1GMml3Ui74FtKxgRSq/0YKVQOUSZ1u1tfvCI27YL61du2txWOP
	eWpgsx1iAyw7mlTQ0uk93iB4I1t27rRi8RFXpUjBua7lobJstAeOfpBG2EdTofuH
	n2m8lL9ltRELz90+ka82PQJ/MPnBR/CXPegZGb6vVZlobSeU9I6CPEnAIWV166e8
	UYpDeXcBh+NYvL9pLgdzz/0W54il3lnzZnnbQPF0nMHbBVAKw03TzGso2nSTpTn/
	kjgG04Tk91XnJ1ZCa0qeLYQ+3IxTrR3wBn6Q7XP7kBMmiQ==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf1krt6q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 14:48:18 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8b60129a46eso3684444b3a.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 06:48:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797259697; x=1797864497; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ypUGd0rikbsXB+8zAwiK2Z/Fsqfwuy65xHQVhJvMoIw=;
        b=j47RC7zsYo1lEMNtflIVoRXYwzC3q28FNybeBsEE5rZagr9XLoIjeR/g1HEBqLKo9J
         7F2wzNVx/qLw4lpsXafmHBZLsuZX1pykYJhbiqorHv/bptk9IWp4fZcn8K9tdiV6FPia
         KNGJntUr2SbLXpTZDaLut1cyKhLR6BLdFcGFjcWkZTZz4Rtbi4As5N7PqhUX8HRCAM6J
         MJD+7EOZ9G1iRhW0MCzJ6Asjf7B9VBbx3PRaTOvN0LeemKrmPoHNciO11ruMf3tV4p3+
         zYESt8MxknbsnYX2YLTBSDbimf+IbZ7fWEgTZ68apfipe2km1fQjAZEbs2dpcWl1UMaa
         B+5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259697; x=1797864497;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ypUGd0rikbsXB+8zAwiK2Z/Fsqfwuy65xHQVhJvMoIw=;
        b=p+R+DUkUXXTznfVWgq+lp3yNysAob/cygO9UB68UsgNgMvlJvOw587C3EmggQHqqYO
         Nadq3WEEJFCbNPhzRxKdqUYBYH8FWZ+3+4vWL6InNUWZYdgqUyzlMM7I/v29KVkNtff5
         fh0mlq/lqAPFpCHwvQRmKsd1EIwVHbkfMe8O97hhFkKdttC+nII4id8Ezu5+tIqipTHT
         /4D+CX9emalWRlfCvEvWm7eLfAxvQW7ZnApz1mqRfPDfUERlMzgUDRx5l3+WPZ+I64oY
         Dhl3E8HsYmC1bpE8ib8f8b/Cd0WnFgH/StHNxGT2/tLZWrghDP5DyfybC99mEmfA+QM6
         emmA==
X-Forwarded-Encrypted: i=1; AL+hErGO2L1743ShpTIIgJ7PNLw9UkCcMQglJjHbndt6Nd5544AjGU51N999RELqC78I/XGPkdIT9tQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfleAw52ArxUSAnENRRvEoInvyWpdhE2u/+eUyusAP93dxsxPz
	h8f+NmEyf6zlN84mOSwOTWX94f4a9GOWP2rGPo5frHdFpSkD7eag+9Zz0CAz63IkvpwQ98ciXYz
	tbUYUcns86dK/WvcwiV8AxuS1PsxLoiM7IlxrPSqjk9TwFq7Xi/sTPoishII=
X-Gm-Gg: AZFdTZdmmh9X8nfk+Zn0MlIWJGwFjx0ZJO5UjV39OndokBR7yMO3huizA7CPYq75/8z
	Ky3yAHpVfBGQLFBK4b80kxo10aocxqrXoxcbmu8Hnbq3TtDO/ao1qXq/743gMPV2MPh7tz4tIn7
	IPezDL1PmJpY7adoBJmLwuDi41vsXRqaU8zXEy7IyV0y0tKCU7vvnuDo7sQNKPXE/X9e8Bznlix
	07cWucCf4kU6smnuuu2m2gYXartvOO/vsuxIGG1Apu3tA/B10t8b+exe95V1KxnyyPhkMqRtorL
	I/wEl998YWKvO3TsMyPgRCCg2iGOznOxiCi4arFIoyeoQpqqq/v5NFbFZdWVFX+yRRiLILoYIkt
	WH/E+6h/UWtW8Pcl3TdOjeMB29j8Nt6fIsAxJ9rg3t6nQ2H4IIVRb2VFjRfuD98c=
X-Received: by 2002:a05:6a00:1301:b0:8e9:3df2:d542 with SMTP id d2e1a72fcca58-8e9e9fe7a60mr5212466b3a.14.1797259697142;
        Mon, 14 Dec 2026 06:48:17 -0800 (PST)
X-Received: by 2002:a05:6a00:1301:b0:8e9:3df2:d542 with SMTP id d2e1a72fcca58-8e9e9fe7a60mr5212404b3a.14.1797259696472;
        Mon, 14 Dec 2026 06:48:16 -0800 (PST)
Received: from oss.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea4564a883sm3845732b3a.47.2026.12.14.06.48.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:48:16 -0800 (PST)
Date: Mon, 14 Dec 2026 20:18:06 +0530
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
To: Rob Herring <robh@kernel.org>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andrew Davis <afd@ti.com>,
        Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net-next v4 03/10] dt-bindings: net: qcom,ethqos: add
 qcom,shikra-ethqos compatible
Message-ID: <ayABprw8u0XkM2rf@oss.qualcomm.com>
References: <20261117-shikra_ethernet-v4-0-c41902e5f2fa@oss.qualcomm.com>
 <20261117-shikra_ethernet-v4-3-c41902e5f2fa@oss.qualcomm.com>
 <20261118190745.GA198891-robh@kernel.org>
 <awLTl77S5Pj0Maok@oss.qualcomm.com>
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
In-Reply-To: <awLTl77S5Pj0Maok@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OCBTYWx0ZWRfX4wZhqQNfwFJz
 S5MFcNCZsm7CbXRRAf8fHDcISHmEvhLxyRLdzn8MOwjOXbaD28y+4QKoYTwRbZ8qn0NCcLmOS16
 cIF/UYV0yQF1l27qq+24gMoQdbPqcE4U3R+X28aWdIoDxPFXDf38xuhJZKoeV8gzFCjHDPgdsbM
 s9mOmzXUM8i0KzzD/G7k1i5rLaKB7h+kVtLi/66OA2WMzTYSvYOX0wr/P5knM2fhmws3ES3UXsf
 7rpnboR13C1TUzS07jziu9fiVGgoS39c1x6rzwRWVzqboPi/P2HpGorMwdwdZJCdikf1uRe/yBe
 du6bQT3Q6FnZmhFDnf9duUEG+TdlXjavGqYKf1kBKqftZ9+wvcY0CQq/fBKNmnCYyw6hhYT64Rb
 oepEZlce72txaf5zmDTIvrd1eO93krg5r0sbcCvgCqmlS9Ho0PcN11ZzllVravlhur65JPSET1H
 EHy1zQSm0yLHySPbHtQ==
X-Authority-Analysis: v=2.4 cv=VpS2kO2n c=1 sm=1 tr=0 ts=6b2001b2 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=zJRZ7n9hHp0yZA7PVPgA:9 a=CjuIK1q_8ugA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-GUID: OjCt2HY9PWEm3iPwl2G3IJs6ylmTZfcK
X-Proofpoint-ORIG-GUID: OjCt2HY9PWEm3iPwl2G3IJs6ylmTZfcK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OCBTYWx0ZWRfX9KghiTQQdeKy
 +VYHN0j1AYMuLhChBJsrhCnswocJ2QgC033HFhcPSLgLNWWoC1Uu574MHhRdkiTsCeSXfrT7Ciz
 GeGF1VZQojLGCAvh4xjcYWx9ZL92oc0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 impostorscore=0 malwarescore=0 bulkscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140058

On Sun, Nov 22, 2026 at 05:06:01PM +0530, Mohd Ayaan Anwar wrote:
> On Wed, Nov 18, 2026 at 01:07:45PM -0600, Rob Herring wrote:
> > On Tue, Nov 17, 2026 at 02:15:23PM +0530, Mohd Ayaan Anwar wrote:
> > > Shikra's EMAC requires two additional clocks for NOC interconnect
> > > access (axi-noc, pcie-tile-axi-noc) beyond the standard four, and an
> > > OPP table with required-opps to vote VDD_CX to SVS when the NOC clocks
> > > are enabled.
> > > 
> > > Add qcom,shikra-ethqos to the compatible enum and use an if/else
> > > block to constrain Shikra to exactly six clocks and require
> > > operating-points-v2 and power-domains, while leaving existing
> > > compatibles unchanged.
> > > 
> > > Add the relevant compatible to the binding document for snps,dwmac as
> > > well.
> > > 
> > > Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
> > > ---
> > > v4: moved operating-points description to the top-level, and added
> > > power-domains as a required property for Shikra.
> > > ---
> > >  .../devicetree/bindings/net/qcom,ethqos.yaml       | 54 ++++++++++++++++++++--
> > >  .../devicetree/bindings/net/snps,dwmac.yaml        |  2 +
> > >  2 files changed, 52 insertions(+), 4 deletions(-)
> > > 
> > > diff --git a/Documentation/devicetree/bindings/net/qcom,ethqos.yaml b/Documentation/devicetree/bindings/net/qcom,ethqos.yaml
> > > index ef520f810577..6bd4bded650a 100644
> > > --- a/Documentation/devicetree/bindings/net/qcom,ethqos.yaml
> > > +++ b/Documentation/devicetree/bindings/net/qcom,ethqos.yaml
> > > @@ -14,9 +14,6 @@ description:
> > >    dwmmac based Qualcomm ethernet devices which support Gigabit
> > >    ethernet (version v2.3.0 and onwards).
> > >  
> > > -allOf:
> > > -  - $ref: snps,dwmac.yaml#
> > > -
> > >  properties:
> > >    compatible:
> > >      oneOf:
> > > @@ -32,6 +29,7 @@ properties:
> > >            - qcom,qcs404-ethqos
> > >            - qcom,sa8775p-ethqos
> > >            - qcom,sc8280xp-ethqos
> > > +          - qcom,shikra-ethqos
> > >            - qcom,sm8150-ethqos
> > >  
> > >    reg:
> > > @@ -57,9 +55,11 @@ properties:
> > >        - const: sfty
> > >  
> > >    clocks:
> > > -    maxItems: 4
> > > +    minItems: 4
> > > +    maxItems: 6
> > >  
> > >    clock-names:
> > > +    minItems: 4
> > >      items:
> > >        - const: stmmaceth
> > >        - const: pclk
> > > @@ -67,6 +67,8 @@ properties:
> > >        - enum:
> > >            - rgmii
> > >            - phyaux
> > > +      - const: axi-noc
> > > +      - const: pcie-tile-axi-noc
> > 
> > These sound like inter-connect clocks. Shouldn't they be controlled by 
> > a interconnect driver?
> 
> On other platforms, yes, the EMAC AXI clock is only a gate, and the
> interconnect provider scales its rate along with the NoC.
> 
> However, on Shikra, the EMAC AXI path is fed by a dedicated GCC RCG:
> 
>   gcc_emac0_axi_clk_src (RCG)
>     +- gcc_emac0_axi_clk              "stmmaceth"
>     +- gcc_emac0_axi_sys_noc_clk      "axi-noc"
>     +- gcc_pcie_tile_axi_sys_noc_clk  "pcie-tile-axi-noc"
> 
> This RCG is outside the Shikra interconnect provider's control.
> EMAC DMA does not work unless all three clocks stay enabled, so the
> EMAC has to hold them and also scale their frequency for the line rate.
> 
> I am hoping that I understood your question correctly, please let me
> know if you were asking something else.
> 

I will send out a new version with this explanation in the commit
message shortly (along with the other suggested changes), hope that is
fine.

	Ayaan
