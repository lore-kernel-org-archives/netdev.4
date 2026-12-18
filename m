Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582892;
	b=PYSsBXjVxfNJG3wbrTMtmEUViGMqDJ83IRQEGNy7WXCGjeUU9Xt+Mzn9GeQOoJPUAhfP
	 vmHqjkXBChE2gdh6FGJSSxrphleN6f2joKasQWwaN+Yr1FEK1WWh9aFsfu6h8PGUdMM/M
	 0mKUKX70IFEL8+us/iDoKjnjgjx/TcBtocDw3TWsmloi2jqWyaV1cOQprCfPk68UagkZ/
	 6IFnKP3saFjBes0BoqrYw+8F4wZpJrAoTCZi6mbKoHJNFk2CrTD99nbM1ZMKXExSlKdi1
	 DFp/3AX5BVZRaaSiysLodH2LnhyDTztGmZPJUhz/+8mKBxkCQg0H2bVwe4HtY/y+5rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582892;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=cxtaQ4+UhOXP3HfeRAzLwYKOqvNCMPZ5wPinK28UhqU=;
	b=pmLkVMATtYidBimmSs//ftTl2huXp7NwbTmXPmxmPi3tERywC6Tg2vHqXRTDK8Mc7341
	 U1LsTcRchrbS39arTGwTFOndQNrVLsLzBhnkVCB9IS7pFPOsUexPnaBFSjE4R/KWFxwFs
	 T0PStdN2o7HRSTp7eI8uaVfMHCb5aUniIjVP+sLI6mrdce5GXic6PJrD54304rT2/GNTE
	 aPjvBmZzMZrExmjsIp+BaHNy+JVQ+jawP35xmO17lo1tIG+rltquXH9n/Jd+tTEhrAlGE
	 4to9Chwq1jpN6Y6KDcM764IEFAkjjZ8MEHMLgrSw4JkGNsv0aB7t/QgCa96Ea9Rcgaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KStEU5l5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="dKm/Z9qf";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 458EF606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 08:34:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 458EF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KStEU5l5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dKm/Z9qf
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Qf823767996
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 08:34:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=cxtaQ4+UhOXP3HfeRAzLwYKO
	qvNCMPZ5wPinK28UhqU=; b=KStEU5l5jEN12RyoannMgmL8H6NjCzalyEjXKmuG
	B+jlveJ9uG0kFV8WBhp7PGOVv96xwrhfcWWXLLWbv0KD/LYNwpnG3csQLujRgF+8
	1jIBSkqvRZuqpOsTkM8abFHGgDv+QMyLZmiw3wdkhdniSAZJyv6KYDVYXcLVHq96
	dkqPsmNtyhQ48BgbBQL7N/pUqFi45WLwXmexWKUExqw0W27f2nYoppe0qgjyM5fU
	NNQejMAy1leXzON9NxW9OBJOrdqZJ/nTXyZF9MuF1M8sFXH8qmkm3x8nrKPTYiIv
	E6g7rks8/TtioBEUZvNIEeCRSDxOTjI27DYl3zCjUP27yg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90uu47-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 08:34:51 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94e09c4d687so305406885a.0
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 00:34:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797582890; x=1798187690; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cxtaQ4+UhOXP3HfeRAzLwYKOqvNCMPZ5wPinK28UhqU=;
        b=dKm/Z9qfIg6ZIZ/SleqO4NOJpIozMaJtgOiFKDhq30pManLfbZBlu0vpY5OdUIc4y7
         R6erpKn9vomqiWcV0vBEmx6eulcHOmsDtBSfauMF+x3p9aBvAigDfqfP+4dI54srIxVz
         0SMugRaxhTFdDBjgxyHrzwZ1YWuR6UheaKFHCPvQXKwkSSmreMfECIlsdN+aU+OlRIro
         0f2nHBH/8S49i5fCH/kVvY6/QmVp8uyIoyUKu/ZijRX8qFlQY2YPA/hk9nmv3xnlZYNy
         +Iof6vQgP0DO5Fh+CfM71WP+Uklu/+qL8krZPQDitTJktom+cO2avJBj++WRf9O6eZcr
         jpOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582890; x=1798187690;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cxtaQ4+UhOXP3HfeRAzLwYKOqvNCMPZ5wPinK28UhqU=;
        b=eQDBP+me5AcqzPZziwKLAR0YwqtOyEb1n5OtMm9rKu752FVDBb8OmplgdPSq9BVPEx
         lFhKUnMMQDqsPhoZ/nMQVQZO258ggXYj0aq8Jbta/+uhDwf1v10preSo81XIkt3uyAIr
         DTt+WeVaXw9VUG3l4CVaa90MiVfT9GAgleWydhvuOqVmMcCzlPnNLlNonpeu4N8xJv2f
         4Qx19Zl2LXQ+w8qN5ZnDSiZ+Vn5G7O7KSafcFsRGEibMj1l6m3d4nWmew5VleSEKJdBX
         n5qzT+hCDLdAAlbTwPXFxkFDw7ihlargCTM8yHyQKQm1alZ+8+GhCWVSGIQdJKLIXaoU
         U1gw==
X-Forwarded-Encrypted: i=1; AL+hErF6Q3COQfTVs2bF4tYxhurXIkp/q/mEEDYi7DiPDqDzXwja1xQVxu6jRltNrJLBD1wae2zqoHc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHh03PnPjMMVtDtYD/B0rqje8qUI0UrUtVCWPivsWp3Tb/wygNl
	GxNHDg/6FxDy0KqJM79Sd6J30CvXhfNJrNKj70BpTq+GMjvFhAhtJavByw+ilvGpKRAK91f7SZk
	0ncJelscFi3jopFOEIQ0UI1VbTgJhK5CYoK0Rk9PIK3rbhEtAcgtmHZaUrPM=
X-Gm-Gg: AZFdTZfTfoKo2dSGtuD7GUv9KgLSgVkrVbyQG+Lx4+PuGeFLaWVQ6xElb3gS/W+zC2r
	9MQc/t+qWfsRzeIRdTg8Jm4+4VT14Oq+Qeyu3FnXLKhiT+WeYk2ThbGIegn+mK9U5Jly+JPeDD8
	u+9oHpbDNo7byLqaSkjJt0gl3rr3RBNte2MizdaRboyNK12UWaWLlIp6gwsRUiApxk7ohV3tMKr
	L2h2eEABTwnM6EzeR5DCICFSukPb6F0ZeQ2WCxMKYMeX340KPSPmw+KhsY9yJme+0CYVmal6rXc
	70WvNtgbr3PrRTc1VSICCVCLk6sxk2i1oKf18gZ81n2LJSKekuNqzpwmrF+enBmyfTgSTrOMANW
	cueWhF8rKXPFnNKtTZxH+yEE4DDCWrG657cFXNP5K44DzcMj6BmtHAaff2kY6I+oVg7rWT3xhR0
	A=
X-Received: by 2002:a05:620a:298d:b0:94a:a844:53dc with SMTP id af79cd13be357-94f11149ce6mr911903085a.29.1797582890374;
        Fri, 18 Dec 2026 00:34:50 -0800 (PST)
X-Received: by 2002:a05:620a:298d:b0:94a:a844:53dc with SMTP id af79cd13be357-94f11149ce6mr911898185a.29.1797582889712;
        Fri, 18 Dec 2026 00:34:49 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46c0163sm25924695e9.3.2026.12.18.00.34.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:34:49 -0800 (PST)
Date: Fri, 18 Dec 2026 10:34:47 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        netdev@vger.kernel.org
Subject: Re: [PATCH v2 3/5] clk: qcom: gcc-nord: add support for the Seca GCC
Message-ID: <7nl2naerwyg7spw7dldslq2wxzklupg7x64swinz2mu3mhu7m7@dfmuxxosj5bo>
References: <20261217-seca-gcc-segcc-v2-0-09f0e80870ed@oss.qualcomm.com>
 <20261217-seca-gcc-segcc-v2-3-09f0e80870ed@oss.qualcomm.com>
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
In-Reply-To: <20261217-seca-gcc-segcc-v2-3-09f0e80870ed@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: qaCGfaUPpEh036zS3TzbjBJDhTe3qMS7
X-Proofpoint-GUID: qaCGfaUPpEh036zS3TzbjBJDhTe3qMS7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX8rK962/V19nc
 RTxU0hF/YNyetn+YItdAo/L4t7Fe4S7myDB8emeX9KnI1uyXgSRorG/Iks1gEIBMizv5G53Me1J
 yy2ssNZtGU5q1FRLzU5IbYc5GN0iQtqShxTD3tFHnErzXiGIStDl0MREXNHW6a6tT2Ks4oqo76j
 zGxY0gomH2vPueKPrWZbMZDluF/EeN4JYWgpBRHIxRqYGWIK2kKikjHbIUvFv+Gat9/78cxvBJm
 6fH+BcBpFPn8Q4QQ92pvqRJ/KlTx+iPMf8ArFnNe/t5YCEOD9wikhJWAKRBT8CCNCRmn3pnSkVA
 e9cyRnpWH+Ywfgi8oam0IKNdbOamaFafNZFLG6B71PFORlw+nuDnvd400VEmF32TIqY5OoCdsL1
 JCsFDKMpqzf15YLh6Y8sObR+ih57Z74QPRA0rn1MbU/TtU42FgX0dQkp6xrp3zW0N1pkYHmjyoe
 0Qh4JY34ncIA77wMsnA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX+cStJzqc+L5v
 Kod0WgXe3/xUcdp0kRL4X7yZXFGq7sj8v5XUzXdQC1qxkC0g4liV/79DkAAhJPjHHl4i1nA3tZk
 jescfGm0+LV32Fb5Y1tQNcWNIof4I/0=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b24f02b cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=Wk1nfZ5mIQiLytPbbT0A:9 a=CjuIK1q_8ugA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180033

On 26-12-17 16:52:43, Bartosz Golaszewski wrote:
> The main GCC on the Qualcomm Seca SoC is compatible with the Nord one,
> except that the QUPv3 wrapper 3 is not part of it (it lives in the NW GCC
> on Seca) and that the PCIe link AHB and XO branches are at different
> offsets.
> 
> Add a Seca descriptor which drops the QUPv3 wrapper 3 clocks and reset,
> and uses the right offsets for the critical PCIe link clocks.
> 
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
