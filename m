Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583222;
	b=f5rNeN8SbEg/gSk/3T3skgR4E+IHY0CizHC0kYpVSNf5y/e2g96lheKfKCfccfy8l2R7
	 GJkI21Uiv6NfjRpRyrwSc7CHzm9/vhmkSnJt+LRaUuWNOA3N28AitmKRfPfJ1Xl0Z5H5s
	 QrVCajDePkXZszpX/22hyQ1mWiA0fDejl+ZScEvPDEn8XmrgvjYqn0F2FdhmpyE+eio3w
	 yohmQt1Fk7lPYFqRID0Xbqm2i5NohDNMez3xl8YFqrDlLUF1Ajr2veQ+ndTnGoPz0tIL5
	 9Esc9JMCnNe/nwyKhuPTlNbl3/pn07N82IJmqBEyYtypDvtD1xlCwpHwd+xexcKWQsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583222;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cA067+foT3nkR3qXghLwVZnRywMN4yOtMp9bpHqg04w=;
	b=OxHmXHm0ZbN3qTAU0tN36525bu06OudhK3mRFX83bjNU2uqY1/y62SkWJ8Zi2M11sSyp
	 LKn6bj20eaWc1h3ro6Zwbn4H7GLwbYDsYZNQ010QsMIO1CpQy27tgiCCmPVbg6vXQz8c6
	 KJyggJh2bERmp1cBJn8xr5kCRwLk//Fgtc2L3gG7z5AJ/zgPONAjegCYaTyLrUSGiaNNs
	 wxdBuAL440PS+fQDN1bMxCZSwa6CRIqaCePfKlTpm8BnthTN+pY5jLolhXFhkOzuNcHbr
	 wP9Vj/PN16EdNjxU4dRoJrVKyuyRm9HnwhmpVIRhOQe++O66ifWuZNu8Wke8BKk9UTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H0aAJa9m;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZMLRHcHl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34D52606A683
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 08:40:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34D52606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H0aAJa9m;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZMLRHcHl
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QCLt480264
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 08:40:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=cA067+foT3nkR3qXghLwVZnR
	ywMN4yOtMp9bpHqg04w=; b=H0aAJa9mh7t+a5s9IShAv3+3f8AZuIboMnVSFsN4
	wJTVQMrRP5du8gXYAF81RfQD8VnL4ag0ghoHAaTTWnszfiHn3e975p5XzNw1j8JK
	VXcp3NYKkOu2Em/JlYkWzNNPzS9modDZhWv2iKOhKp/BSsZ9h38LhNGOEfGt+o/L
	LWMtc3YSEuWe9Z9mmVkuBZLwezxFpp3g7S48T7KdLCGtMH86Xu+qzQQGdZMuqsm+
	y1IfbmQXYx7LnCvn9zWQZJgDvd5i16oBDzHe4qlYaYi1W7ou4lt/Kfv2YheA+/wa
	dijZ0hUlsb4I8mzRHwBu2py3lHc0FyzV/JNp+3+dEjHJYw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hasa7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 08:40:16 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9308eafb465so466143285a.2
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 00:40:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797583215; x=1798188015; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cA067+foT3nkR3qXghLwVZnRywMN4yOtMp9bpHqg04w=;
        b=ZMLRHcHlAomeyieyB1/RDkwisYeqNQs5QwFDOpjNP6dO6UNUomJ8TX0MsOw9qBgGKJ
         RskG4OHR9drqZ2HAgccCiY+hq1heuDbfccMf/r7elRh6hcDii3cXih0vlWiC+HfYtaKH
         VM6v6Hy1pksu+Jm+8oIw+cHb4cz0toF9ImCR7qQ9h+scoa4CGH/l5s9b851SWHrDMU+V
         NYEd22w1Ltu3Nqpf9relsdE8NyfamdVmDlEEB5dfw+LaIULCXAFI7Rp63vOLbYuvOFaQ
         roK4OJX3KMp/p/Wrvo9Lz2JsrQtJ3fb9ZCuRkU23bRRRZ+8+F27GWczvgMfwtppMWXOw
         78lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797583215; x=1798188015;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cA067+foT3nkR3qXghLwVZnRywMN4yOtMp9bpHqg04w=;
        b=XE7YYiE95asgSryVVz/Tv30BHfCWRWAKxHhUUOgK+tAJMjtbX8aXGMjl93CxDJL8Gn
         3TmpwNfxK9S+I3IN3mnecfU2XUw8IY0mFZQ/sqA+vqsBbAl1NLazXYRH4iALrsKN7sNs
         aeH+eZgl7AHkAlJj1lFL5kblK9hX8WNKtFPXBOEguP2Hc3qfA5GhMVvBK1PHxoi1ZfV1
         ljhNrrtch70IzJ1YLJgHSCnAL5Eq/Bkqcqr8AI5JKFpqTTNot1oxeXz3YRhi/n/AW3p2
         u7i2kC/XKw4zEU4SyHxFxavTklT0dXmGYQHiyV0tQ2ycN+vf1s7xmvyO2xYGEP/w79A3
         B/PQ==
X-Forwarded-Encrypted: i=1; AL+hErH8s1vcaNuAGKOLYeQE8P2Yqtd3oj9uzwpblxqTWKteSdKcWp17UBjxRA6ZnQfAzgAhjT/Rang=@vger.kernel.org
X-Gm-Message-State: AB4q+uENEYcKD/FlUAsqO80F7U7HOCPdRM4IRcvG8jKolbi7TBrrOicy
	xAoSoqVf4tKYonjciUgZPJpdkC2qwsIM6QB6OAR8QDCSJyVtePdtsy8XNHK1qoCNDzCInJs1lB9
	UhhW1k5cSPh20qNPgN/oSgA6QMV0SI0zbE1hQqR6hlO3WANI5VV1cZbhJNME=
X-Gm-Gg: AZFdTZe4XZRj6cV4zQ33lyNcseds8J/3mIlTMSHEQXKUmlh8xz3kBHaeNyg8ibYgVci
	A9z0VxHexuKn2o0Dff4DVA3/KZLQnNZ2R5dNtzelFWM0/gxtuW0BICAECllCspfPWTwDkCY2a56
	qdiRJBtco8+Lk8tjrcXcbRSjhWY1XsRPIVQ2ObWZv3RebSGPSthgTuxBMKjD/krDPCnaEvA7qEv
	gXbHRKk/lDOPGKOZNHFctd4Ap7r2Kl7AmtCQLWrau0vzc1Xocg3eqggHgd9FW6Ofj+JUBOEp4kk
	RULHZU0rnOCVi6CwAybBsxwJdLp/lNUl5yhpI7an7ehmFQBmA7HO39lbiak22JlUGlqM1poXGve
	gFL+AOqEJOnyFK/VD3BYZLRQqkqT/lCDVHBIMkB6LQj1ULYIsAlLh9N0KdHk+RYAySHa3Xrf/Mk
	I=
X-Received: by 2002:a05:620a:a493:b0:949:744e:12f2 with SMTP id af79cd13be357-94f11ff6e04mr701593185a.22.1797583215308;
        Fri, 18 Dec 2026 00:40:15 -0800 (PST)
X-Received: by 2002:a05:620a:a493:b0:949:744e:12f2 with SMTP id af79cd13be357-94f11ff6e04mr701589985a.22.1797583214598;
        Fri, 18 Dec 2026 00:40:14 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcacd4sm225047205e9.9.2026.12.18.00.40.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:40:13 -0800 (PST)
Date: Fri, 18 Dec 2026 10:40:12 +0200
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
Subject: Re: [PATCH v2 5/5] clk: qcom: add the South-East Global Clock
 Controller driver for Seca
Message-ID: <nn7xkl5q7eaxj7tk4q522cihnvnmiwjj3ow2ibtdjzvpc5xlmz@joqrodbmx5kp>
References: <20261217-seca-gcc-segcc-v2-0-09f0e80870ed@oss.qualcomm.com>
 <20261217-seca-gcc-segcc-v2-5-09f0e80870ed@oss.qualcomm.com>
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
In-Reply-To: <20261217-seca-gcc-segcc-v2-5-09f0e80870ed@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNCBTYWx0ZWRfX9xKQOROu9xYq
 B1/h2k7tOJ1+1xbvtUaSeh7x75iza3YdBi7ctqCT7Sxf764r5s9DextOqDKoZKLMD2LSTkyO7HD
 e9hOx1cvAdCJcrl0qjCaTDHrBHHOGBkyqAZnZQEQsQre3x14p1eCXGKK2bN3eqUzd6UPy9pFEyH
 ec6ZxgsAkNU0K+R7VssV8RINb25KFGvNNYH9IOgE8bPOl2zH7vqN3+ShgdLvX9DTaq1CS139XJ3
 dTx4ZisPZPY5i8teER6tR8/vEj5NZdHdE3trZ75HfFAObAM5tCFeVd+3FoCBw98Qwneaio2rBxX
 j8w0h3sp2wIFk5cLLxC/MkB1rJ+PDGm3agLOG2WUvQcXuLBk+TKDoOBOoVn6sx4clQl7cIxxKCb
 kH3DhBymNdqQsPk36WV7pFKiF+55jvrkaMnhUYCHG15vEpMwX/DC3AE24iBNH7Va1/IY4heURMQ
 /N/+n116bKSrDbyjRcw==
X-Proofpoint-ORIG-GUID: YTNZH9l-JGebPVRpSV07ES6VgpKO5BSJ
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b24f170 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=kOp5AsfOnlXlPjYRC6MA:9 a=CjuIK1q_8ugA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNCBTYWx0ZWRfX1tDkuxJQWCgs
 z/BKOMWhVxRPImjFJrveIdXbPbnDqULoHN0FiYHl+XZ1WUr02+47wYL1eCpapPxsf/hPG2klU3l
 XPW8j/1ynjC0dOL2f8vUOTFKZkdo6nw=
X-Proofpoint-GUID: YTNZH9l-JGebPVRpSV07ES6VgpKO5BSJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180034

On 26-12-17 16:52:45, Bartosz Golaszewski wrote:
> Add the driver for the South-East module of the Global Clock Controller
> on the Qualcomm Seca SoC. It is similar to the Nord one, but it has no
> QUPv3 wrappers and no I2C slave clocks and its PLL vote register is at a
> different offset.
> 
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
