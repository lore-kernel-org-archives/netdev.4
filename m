Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797830138;
	b=R9JXDFwi64DjaFWM7CkT8AEp1TpgrD57DngjXqInIx27CkuxGMDVLKbIGuFgaA1loUqa
	 fpGILueszEWSglgYETRlUM2+eRWlKKk2B5jyXJqzYDBBszXUvOCDC+njDypxJyxLALQKo
	 /tQv33cbiHdSj7/hVjXelQkCxQjxiTUUuXwDxByndj/DZ8RJNAj5dePzULKyGHd/yWjQp
	 1OqzJGZTq5GfZNhVWBD1Qo2+johO00f/kJ8f5+m4+lJFSo+jNj3YApGnlitdCAup7bW61
	 Z1AkfbZClzxbxV63+5tLSqd7MrMIOR/aAfK0mG/KCOqnkmd49WCCCcdd9XcciQ3TAUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797830138;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KT01AQE/dpB7KbiCazZclTltDvAlBfHLdYRtFLhFGy0=;
	b=t7STFl2jVWLK6ke9+3sh+1Ie/OsjPxKwvXQqh7yVf9aX54W68+orkdR7PUHlFf6d+ulY
	 BTkeUVuxMmPay7DiutaXn6etFzJUu0+fLh6xYB2dP6LwptBGl3VkLPyU3Kqa8TamThQQi
	 Gh0n9GMiJTtxx3KtmBmYnqWxAGqdXGs6NjtEYXZnPtrFEggXkiUptrJxjX6dH7tJM8PO5
	 rGxfQ64k6UWu9tW2sqMm5H4sU77wdFQAM1Je/2oZ9Ear+IaIQgsQR/mjrYEXFaN9su4mU
	 Wo7QkPn/QECq3jiI/GvlxSrAjlrZkNxMaTo7d3dDNBwc1lRswanVJKgosCwKNiKCHTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ikUFmVXp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iEpwDETC;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D58AB606A33E
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 05:15:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D58AB606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ikUFmVXp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iEpwDETC
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4bti93354181
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 05:15:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KT01AQE/dpB7KbiCazZclTltDvAlBfHLdYRtFLhFGy0=; b=ikUFmVXpKQND5Qq1
	N5j3E4Z8hp01PUMYvE0DsxSffF1zWBYTcUj5uKsMIDtTd2Ld9xFBE7mrkz7eIRhQ
	yHv6FtMYquVhuYN6MRiqQU+jjzG77IOGZuKWTV4gv4eapCx2xl5Cer2UvoCZwMAT
	RPxnRnwAHWuDMe3i+e2qXM1mfpBkqX9zZRnaEyyNp9ZcRcXKvDGcVBWgSB4V3uBj
	FQis4ZkTFpmj4fpe9S33RxZ80XBMFo8OpjDcXAzE7hcHmu3SILD3nUhtBm4g29Dc
	VaatOvcdZiXWLR5MkinxeaId7tY7KTpv8h7O4TgA4rPkE3PqaZcgsUlaNoGK3aaj
	BVV0Wg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj0umrat-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 05:15:36 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b94b4d05a7so2881027a91.1
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 21:15:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797830136; x=1798434936; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KT01AQE/dpB7KbiCazZclTltDvAlBfHLdYRtFLhFGy0=;
        b=iEpwDETClt9QVSssKyPLSjVkbGClIIPjBMTp4BhqTDoGbCaeHSlHyUHkzzgZel5MV1
         ek7C5YidVU3gGAWIMvB2tAf8w2BWCh2OEVMY/X/2RT3EEnaYqZZQfhIl4O8Q97DhfqTs
         rXu2+VZqWBReNmw9/odlFEpFxSudN8TC2OrfKQLHOgSDnHuNDK3XedJmzoLkN4NFm/eX
         tVDZpydm6OyGGEFZ0LS71NN6InhMtQLopNUiPNMmuRyFVCQXfIDzJJ7jvvDEGT/3Qz66
         CKQYHQHoLHENq+WH6ZBi3CYF6u1wi5X+DSFMDlSxqHPjatSyN9xisRfYNswK+AE0TWdN
         lJVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797830136; x=1798434936;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KT01AQE/dpB7KbiCazZclTltDvAlBfHLdYRtFLhFGy0=;
        b=ljdqrz7l59QtMocsTvjxr3ZXy7KD/tfbsf+yZrXuv8yfx38C/4/6yV48CP5uzsgCPd
         xlOvjSRWM2ei+LI18ucmqjyG2nHvRaLKpYARGAdNvmC9c/uRTwNsQwCVI201bhl3Msy3
         0DnTBSzgQWgf3ISgkCH28A7cchGFkWAQX1qU67mVJhQQtvKgeiGi85otuerhIo1dzPmo
         kfJm/7uetCJQ96wNhxFdezH8LZmui2Z25JTrU4GAkFjh59Cau5PgkEd3ZayNrVaZugnc
         aecx4hD8LXi2dGyTnLKsdjoknEFdooCQDbGTKArCcakU4Gp5a25gHYnm6hLag/0fkzl7
         wE5A==
X-Forwarded-Encrypted: i=1; AL+hErEe9bE3hbyUfNjsa5YLl9UD+LBHjCmpi6xEmuSr/+Q7idrUmYStOlLloBODZOmRFvaWkW8uuvY=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4ubF/FU5+dfFPzHQnAZOvlt4LzMP7sdatgnhGAXum5/L00nMI
	2GvS3BVI2YISnQj+GnSCaeF5Ni0fGumt/ScBz5nYvsH7vNHFy08/hij049dlAQKonrHzZFhbroj
	M1HRO3wOQDX60954bVWAimVH92DZiEBUpbTaZTXy8y/emqbHbln6ViaG5CbE=
X-Gm-Gg: AZFdTZd2ldP1Hhn+JPy5FUSbEkJZ2D+KjSMZJfSgyfnXXgXCgjEN7OfLQxbTrd5SSM2
	WYblxjh4UwRya7RTGfCxogyMefluDHQ+ZrbrhtqWXetC/cTFVFqBlB2KeSQj8U+uoXwn90OLZ51
	73B46xJAHyytzsuc95V+b+m7H2ewRjjZ/IV8ZVQdWZZvZ9q0Rarl+05jtGiBzpp7rCZLslD0fIv
	GdcBOk6whlhIKP/P4CjV09H5px0qbxEt6CJwwpvGi9G4R2DBoiowYu4VNZNKlhDiirNJNN2jzEG
	u8tKKgZct98xFEF9PoWyFTRhDPiXRsd/3CCW3I9jNpILN1OGo0P8As35CP4U527/cOqDabXjjB+
	UArKqXjnvJlb5+xFUctv/4RReLT6LJxa8gNNnWufOIiAXKQLOx9zuEQs4bv+GWaTgLjoTQqDo27
	heL7tKf4JwY7bvGO80gjpWEoO1IGJ/veLBD5S++SsaSPcVVBSo
X-Received: by 2002:a17:90b:5251:b0:3b0:91ce:672e with SMTP id 98e67ed59e1d1-3b9b690046dmr4160541a91.17.1797830135314;
        Sun, 20 Dec 2026 21:15:35 -0800 (PST)
X-Received: by 2002:a17:90b:5251:b0:3b0:91ce:672e with SMTP id 98e67ed59e1d1-3b9b690046dmr4160510a91.17.1797830134768;
        Sun, 20 Dec 2026 21:15:34 -0800 (PST)
Received: from [10.133.33.172] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9afd23eb2sm9210294a91.1.2026.12.20.21.15.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 21:15:34 -0800 (PST)
Message-ID: <443adcfd-28a7-44d7-b7a3-0bc57ec7cf3a@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 13:15:28 +0800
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
Subject: Re: [PATCH v3 4/4] arm64: dts: qcom: ipq5210: Add NSS clock
 controller node
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Georgi Djakov <djakov@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Richard Cochran <richardcochran@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-pm@vger.kernel.org, netdev@vger.kernel.org,
        quic_kkumarcs@quicinc.com, quic_linchen@quicinc.com,
        quic_leiwei@quicinc.com
References: <20261116-qcom_ipq5210_nsscc-v3-0-1eaf92698379@oss.qualcomm.com>
 <20261116-qcom_ipq5210_nsscc-v3-4-1eaf92698379@oss.qualcomm.com>
 <cc9e601e-8574-49b5-bd00-385dc5a77402@oss.qualcomm.com>
Content-Language: en-US
From: Jie Luo <jie.luo@oss.qualcomm.com>
In-Reply-To: <cc9e601e-8574-49b5-bd00-385dc5a77402@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNCBTYWx0ZWRfXwC89S7etOK66
 Yb0iOgWMQSfdU7BaGQEpQLj3f7TP9/w2mzQdGmUImyzoajHU204Il9juFX+3HZ69drUO3Djvbck
 4Htd/4CDjG9ieh2296FNAmSREvtwgd7to4ckTKptiiHG9s0UD4RaJZXgSvEQQOXlvavHQs8qgJC
 iDoE0EXJKgyI+T/PN8ii8w617V42mbZoEbqXYaYzATbZ9nlikjILWXweNIPU8I/Kgdv+xJWy9KJ
 dSMkKGZ7f43iIvsIv/OvJF9pepCOYwIyDX3Rvhr1ncTLgkDEBLoGAGXYLdwa+mI5nyPAd5T9mc+
 uhX4N1ByTaiV1o1iPpBwWL8YECzGh4Z5+kqlH/iRKEA6oRIukz0asmvq4niOpEtW/+4fQumd1HU
 Av4nYzNrA49+CKzXOSfBK0K7v3o8BHaACrwQCU5lFv6XGIfwQPXS6Ex2BVeajE73y0QxyjW/EmY
 sfdxcFUm/YmbJs0BxWw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNCBTYWx0ZWRfX1BF295q71jHL
 RFE6L5gx7c5UZm7ZGIjYl12+ti0wmd99ECNNDIz31dPPW58/sCMA4Ekpl1cDLB1mCSC5cASvAl1
 2e3ByUC6K0aRZQIs3o5qyjBi75gemy8=
X-Proofpoint-ORIG-GUID: TJqAq5TZOmwthOPvWxNtPD3wA8R-5tXo
X-Authority-Analysis: v=2.4 cv=P86vFSAu c=1 sm=1 tr=0 ts=6b28b5f8 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=le7G2npM_9UIWpD_OBcA:9 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: TJqAq5TZOmwthOPvWxNtPD3wA8R-5tXo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 spamscore=0
 malwarescore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210014



On 12/18/2026 9:25 PM, Konrad Dybcio wrote:
> On 11/16/26 11:19 AM, Luo Jie wrote:
>> NSS clock controller provides the clocks and resets to the networking
>> hardware blocks on the IPQ5210, such as PPE (Packet Process Engine) and
>> the integrated EPHY.
>>
>> Note that the CMN PLL output clock names are reversed with respect to the
>> hardware block they actually feed: IPQ5210_PPE_CLK is wired to the NSS
>> hardware block, and IPQ5210_NSS_CLK is wired to the PPE hardware block.
>> Documentation is added in the DTS file to call this out and avoid
>> confusion.
> 
> But is that a SoC-level confusion, i.e. are the internal connections
> mislabeled, or is that just a mistake in the Linux driver?
> 
> Konrad

It is at the SoC level, not a driver mistake. The CMN PLL clock IDs
(IPQ5210_NSS_CLK, IPQ5210_PPE_CLK) follow the names of the CMN PLL's
output divider registers in the hardware documentation. On IPQ5210,
the SoC integration routes these two outputs crossed: the CMN PLL "PPE"
output feeds the NSS clock input of the NSS hardware block, and the
CMN PLL "NSS" output feeds its PPE clock input.

This cross-connection only exists on IPQ5210. It is corrected on later
SoCs such as IPQ9650.
