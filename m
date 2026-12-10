Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900465;
	b=HH8s79O8oKDHB+U2pEwd7Lx69zuslrA2upWLnnqTeQTJzx4sUpK/HvdkXiNLHFAN+9Te
	 rQzWG/a3Lrx1fyLHsfYnlqs+o2K1qdNO6Cx2d1YqbxOJ5eJjmgL/+cqLFbk9+hKRolEDd
	 rHoDHkE82Ho8AzvDddY0T03E/0ukdt1BFJ7XCM3RIwia0gUC/xtMHx9FaZP3UeXJAYyzu
	 sHoq0m5v4OqqDzLeesvLSdMiUx7izxV4C45kJhyDgtIsh8ol2gWislw2xSD3Xb0aJRFLJ
	 kdLfBVNw0EsBGJ0VV60STFddwCYdsN844OxJfn02Z3g9/HzokjWCpI1qUNGM5KqM13w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900465;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dovOz9rbqn29xKycUufg5zawpACyqgPOhE9Hg+ZW12M=;
	b=hu5NVGvdyYSC0fRFVutv2aMo/jdZE/dHoEKyt+nzpiwS1+SLymnIQUVSdfguFOyNka7g
	 D9J8+yaaoiho+cIUBFHwOc6rWNU0uerfqKNQc0gOp1Gumun2mnGy0Fnir2cuJUJ0sMBpp
	 4ueSU2OYA1q3pNPJSwhfrhINjHWqVjvJzgpD42Rn4Bkmq4w3SXF3gfdkz4oTtccdLoQ2a
	 ahtqR0uMMRXbl1mZypArZLsy/lSMMc5zICUd78yAvN7Tuzlhz9nsolVppo+vIgFaqlrxf
	 iEjHrQzZOSnxFJqIj6RVXbFiVIAoDV8uow6Apb6hNpWnKyFxYXtNHS5nDBIy3dSUl2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OzahCEwQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WKgl+GoE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F075606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 11:01:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F075606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OzahCEwQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WKgl+GoE
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7OCPF3749395
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 11:01:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dovOz9rbqn29xKycUufg5zawpACyqgPOhE9Hg+ZW12M=; b=OzahCEwQHo9/XcbM
	ImGdg9NZsmPsO5t5JVqkhlBcjyaYXARCUEZT8VfUwOkuMHPcyPeroleJD4t1X7lx
	P250ju0K1UwodRfOSrHbrtgNQ60vOG1gjS6howcZBNQSYVpQvkHF4gY7y59/CDWp
	9jRIE2PTehP1KO6Hi5lHOV98yHyls78HjzG8KNP2r1748MV3ljtXopyokWxBlJUr
	7fjLtzLHRH8+NaV9xvXDzZBcPc9sMCah/Qj4O7ogw5UDAvaJ8Uu2vqjaUsQj5Qfs
	O7SurD2u+paFeLkSQuDvcAAYYjL8IKbDr1liwUp5ATVK8Cy9HvFPD2dJYA/0Qd6g
	dTuu4w==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqnpgt7s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 11:01:03 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55cbd8c22b1so3755361cf.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 03:01:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796900463; x=1797505263; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dovOz9rbqn29xKycUufg5zawpACyqgPOhE9Hg+ZW12M=;
        b=WKgl+GoEiU4nB2BgWh3pDij1P7lYeJZqTlqeitZ2tr85yAK0CyuU3ovjQqFtaRK9Hx
         SfrgAiIosT0mN08Myajqlj1S+aPPuPW2E10xmIhBAa7MvaZhsSXknxVyh5CMZ8v0C35L
         KQavHetoEYvkL69QINtZniv6IH2ENx74tqujQso1W8nuLaiPaBY8SJwDbY5OrbceUmKB
         BrL78wd9DESuZQnocg3F6pcob7Dqp/lzZuISbRcFQ9cDDpWemuMgWmLraFQ5sXVVYmrL
         rY1mR7c6A8uBFqXnQu0Qwt6uCjujV+UC1Mh+uFCD/R8sZoa4rFUat3GZki7tjpbcaoXX
         EZMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900463; x=1797505263;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dovOz9rbqn29xKycUufg5zawpACyqgPOhE9Hg+ZW12M=;
        b=LStjPu9eqF+6BZdyAQqEdmsPTwhw0qTaA4D7KZ7R5TmJy9RMsUTRXcFzhMWpHW74rh
         2kv2ZkJ5YHSat8/14aQUXAmPfW+LAEDZCHSWW3lLXOabXpGzDpvjpX7WZUF4f6GdmZpt
         41k+ufpq3RG8h4fHo0/a3wS+3ix8z/Ck3tzIDukOEHOqL5yqaS0+5LrqI8neyyl2PL0T
         j2JSyQZaEHXueEeHXgpNzOJmtmg0BSGKU2QOuilte+cOxta+MdFZzLSGH5SnVmvjn/1v
         Zt6/1zNmYccFF4aq8gxYjVurJC8w71D5N3Q/1PLlLit9wnicZqNaJQb8z0zJvnhEGGii
         6HxA==
X-Gm-Message-State: AB4q+uGF8zhYxRzuY1YZaZ9OYeCpafcCgOcPUSStI+jDyO05dqByTo/V
	nbLRhFmnfx6W2/nn9ZHLXpeTp+Qj3icYuPaT8Np7hmxPtdv7plmmDDBxWvySx+uOiTg40RewdWT
	i/s3dRIjRnokg9VdNvVFunJtYFYZrcpNc6jFIby/qS7UPAUW3IYMD1x6082s=
X-Gm-Gg: AZFdTZeMqBjI7q/TfwRTW4dUeW9ayN2Y6s1CXf5ngUWK3POcFKTslaTEM0FUzr1DTPD
	CJT1NAPj+c4cMq5SZxTkDAntzGrZXaXImYc+OYaOS3QRb91NDd+dYc+ooYUzAnCajKdeKWBzgc5
	NlLBYn+ZODTduetGvKLHS2KWMANC8PpIXbFqU553M6faNZ2KPWk5wMP2n+qt8AdxuFxjbtE+yYX
	2DChk2o0c0vs7bEi9fOMDk+OahE54/r72cVsdBJ5XTJk6wjwXxDmw6Ov1crex+5q3dR/BHPf2n2
	7GluRWgaVuGy8tl+XI89iU5NEsTe2HhXaT0/FuZzuRUny8/FYeL0lZAzfLs0MkeFH7S37caN/+5
	AkH+HQdCDAKE3Hx+SlMiXQhye53u0oW3vaewgIFScrovxZVpxd/fXkvKn4a/3hp3TSyECfZk=
X-Received: by 2002:a05:620a:a409:20b0:949:6fa5:1edf with SMTP id af79cd13be357-94ac93181cdmr655379985a.1.1796900463254;
        Thu, 10 Dec 2026 03:01:03 -0800 (PST)
X-Received: by 2002:a05:620a:a409:20b0:949:6fa5:1edf with SMTP id af79cd13be357-94ac93181cdmr655365785a.1.1796900462379;
        Thu, 10 Dec 2026 03:01:02 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be65e25416sm1642612a12.1.2026.12.10.03.00.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 03:01:00 -0800 (PST)
Message-ID: <c1a62cfc-4770-47a1-86e6-565699180645@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 12:00:56 +0100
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
Subject: Re: [PATCH 04/16] dmaengine: qcom: bam_dma: add the IPA BAM
 configuration
To: Nickolay Goppen <setotau@mainlining.org>, Alex Elder <elder@kernel.org>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller"
 <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Vinod Koul <vkoul@kernel.org>,
        Frank Li <Frank.Li@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andy Gross <agross@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org,
        devicetree@vger.kernel.org, Sireesh Kodali <sireeshkodali1@gmail.com>
References: <20261207-qcom-ipa2-support-v1-0-b8c03d7f69d2@mainlining.org>
 <20261207-qcom-ipa2-support-v1-4-b8c03d7f69d2@mainlining.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-qcom-ipa2-support-v1-4-b8c03d7f69d2@mainlining.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfX48jTnCABlee0
 PEN/1NP4rWjjYcgKy6yTuAf12EZKUP/uoOR/SQ0GnwggjlYdaBiimIfdjVaTpUVUBaVnDOoSfsB
 781lSsu4+jJEfZoSEiSpa0JClneJQIXOnPgSK+JjImp0qXfgu2NoUw8cZJI6NhXiv8jkCWz9bid
 +DfJP5G3sDeR8F8Tf8iQFLGeVIWgevFWikpW1fbRrJbuOuJBGQswUTFAApSb0fC0yM0EmDusKw4
 zdw/OvoJTWU6QlV4PnqOvOiAn4NvUBL67Sz2Mx6L0AyZ41ilF64Tt2mnJ7QDHA2+97fndF4hZ05
 tOeSxTIQxuKLA5P7XJ8KjfT424HRLDbgjigCiwsDqqHJ/dTi+exqeTqPE7I+zbdzFilmK/B4bXV
 4e+7ZY2y/eXodrPEXLoYNb+539p34SxhPMcI47Jyc3aZ01MsKMxKn7hIuIIT4bSnXW/jojy4HsD
 nmPfSh/QW0qfAk4jdcg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfX/LfaxEIgp2fr
 2264gC16nrw/7QgCAUaU8dT0OxkMAYTH9ite9Wk3VOqp9yfvS8ScTlpNWjXKF+swiW6xOpOuN1E
 rsYwpABmY55mkLj2vhWPSFhrccVaCkk=
X-Proofpoint-ORIG-GUID: qmB3FyEgx4LOd27xCj-pfawQq8uUnliC
X-Authority-Analysis: v=2.4 cv=QtbLTlyd c=1 sm=1 tr=0 ts=6b1a8670 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=U0ELG4yGjlUdYSH6GLEA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: qmB3FyEgx4LOd27xCj-pfawQq8uUnliC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 spamscore=0 phishscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100043

On 12/7/26 1:46 PM, Nickolay Goppen wrote:
> IPA v2.x uses BAM as its DMA transport, with the IPA BAM instance
> configured the way the downstream SPS driver configures it: all
> workarounds except BAM_FULL_PIPE, no local clock gating, and no
> cache-miss error responses or cancelled-writeback messages.
> 
> Add a "qcom,ipa-bam" device tree property selecting that configuration,
> plus "qcom,event-threshold" and "qcom,desc-threshold" properties for

I've only skimmed through this briefly, but that sounds like something
that the DMA client should configure through some runtime API

Konrad
