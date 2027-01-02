Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798872786;
	b=bhUaTRhZmp9Um4jPbmSJbKlq9Vk1cp81qCeMeNhdhuH1oUzwq9kW11chPRYvfh97DDBq
	 htxwbY3R7CE9TEvdU3UsIkjKJPNDsH0gWhVsq4MenMEwMFK8KJ2ra78Fk2H6f7P+gfiQN
	 Kjys0NSQ2iq8177RVuaI7IfYtBQSr5aCOA5Eg8osrpt/8/NXpVFslST/kqn3t+ojntSRt
	 5/PjqiNoX7t5tJJEWNE7ntuLL+jZFYLp3qYE40PfoHogQJWi9XRsRoTk1l5ymk+Zu8iny
	 PLTS8Yj6MOlupy6S55p/175S17HMNMq6QM/VkNUGj8RcHlAuAfgu304RE9WLUE5F94w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798872786;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kRTA9/0f7PXsXvnAPgMStHgNXfpysMS2w6pOi2LI8+4=;
	b=LoN0KKt9MzsewGH3clTPg+aB6Nx04yWkoqnQk5qPlJBjuoCSBp41d05Daa9jEpw36ufB
	 q5CVsezRCY1G3wX8e63TiYWvWBMpL/gAlefAs+vT9rzK/dCXK5S5+lqrf972hfiRBEcu/
	 JYFnZV4T+A+i3O7lgocwWWAkGcKC/XQU5eVDE0oRL2+wUzbY2NqgjI51JRYX7MZejW7Wy
	 g3gPY0w8rXJXGdB+Zojw1Vldpv6M8ykRjSh+2USeg1edI/chrFuBFjQy5mHRJos+GHMrp
	 LKcxyTTH3wOHhMHXp+lc79jiIR9/Phy2sH6J0uQ6rc7+iOJdP1i1JYvOty3XehHs7gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jCQMqvRX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ajGHUB9Z;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEA3E606A685
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 06:53:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEA3E606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jCQMqvRX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ajGHUB9Z
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 7026kr7X580126
	for <netdev@vger.kernel.org>; Sat, 2 Jan 2027 06:53:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kRTA9/0f7PXsXvnAPgMStHgNXfpysMS2w6pOi2LI8+4=; b=jCQMqvRXMcEG201Y
	z9sGHElUyjj7xHwImgA3//O7/dMZTYZDFBHkI5TojC9bpObfgXYVG9zsZzQ8HAAf
	x8U+GhZsKvex1fauJnlqimg3sUlT4+1qkY9SYyRt7av93RN/7mG1vahTzw0PdVww
	6j8FsuLkF9FKOWEHmy4Wy/cEup9N87jUGPTrKBLXiOVS9oeRau4sIH8FOAjuUV5Q
	GFX4NzIpgPOjhR+5EL3fM6wAsvtd6DPMnNUrrLSMry0jzLe9fvAOvrqfA9P8FOIb
	rQy7tW11FmJ4rpYU258pb6PtmUpqsGQqGNGGH5ldCxonlSvLpqASZfdekickHrnt
	uEouzA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jxsm8g85c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Sat, 02 Jan 2027 06:53:04 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38aa8523538so10349469eec.1
        for <netdev@vger.kernel.org>; Fri, 01 Jan 2027 22:53:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798872784; x=1799477584; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kRTA9/0f7PXsXvnAPgMStHgNXfpysMS2w6pOi2LI8+4=;
        b=ajGHUB9ZJsqij/gevZhnTEbA+uBTpoTA4hmgVKjTuhMft1SSWq2Gf0ihFcGR8zwOlC
         AAAuae6CpT8O2cDbdJ8kIkhDGA+J7drExsytQW9yDTGfFJOgGtm1kMIzgqKkWDioz6FK
         jw6Y40H0Sadc//BGLHvSdWhM6odblhEmHAek/1gKoYPM4m+WVeppYTw+gHYZk8Nqk5t5
         UcTy/qp1LQz+tPxf59YAPX4lSct98DHxQMikrPNtc+abuOwqwdRfeiUuIOEaNPeigx51
         xNKUC2XP6xFo0PtOxi3kHj44CUrZCMywmOW0Z67kmcjc+JMaq51wF1oQsKjK8y9lSoIb
         tUYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798872784; x=1799477584;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kRTA9/0f7PXsXvnAPgMStHgNXfpysMS2w6pOi2LI8+4=;
        b=Wv+xBMtTlLDqjo0eAbTwGJe0zqSVw7B3Ne7/tIwv3GMzFGoqoirMbvtkwSvU9sbjqX
         w9n4io1KbjrIDOsFDBDV94PMd9mjw/SLwe3rcELaAhE9qn9Tez8vwGGgg6NWS9wXN6hz
         XzR9ty1N1H7ReVaoyB14J7q0YaqlAZJ8I2YBdr6K/y/U0kLSNBxJbtv/1VFPSERB8Ucx
         HfldOl72tNXYsa6L2alj93S2TUMZwkJUdZ4l3W8PYgCynRGn7iBx1yQn03Z7yuWIC4qJ
         dGhVPyfm/kRgVX0JfAM4XZFK24Pi3Nl8NgiUO2p9Hcz/Ujs3qnPUIzDcfHlE3zGSpYJF
         +JpA==
X-Forwarded-Encrypted: i=1; AL+hErFURJKSLu8ff9Er/c6nWnxPvRwkqOMn9+f7WkJ9MU9qJVO8w6mq0e9nKXUZ+uGk3UZZ60YeCoY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHL3TpCOrYeKsCpvOzoxPA6k6wsYydAW1QmGyRge7F4YQSJkz9Z
	4hMT2IdAMFenvRX7ZcB8xKn70oPR4zp8HVPx4ruDARA3OIMnXypTebC7K8RTzVDk1xusMhFvwVb
	Na87hk4bVhvPq0WXXPkls6CS9zgRnzjy8AbxPQegLfxvOxTF/ZFBXo1ojyw==
X-Gm-Gg: AZFdTZe+84qCVsGC7mdGctSKLgjq3dCYZhX65NMt562Ytjg6fw7mAtwDH8QBe3lUoXK
	N2T8oRjTR2MJKQyiaUqA0KW5z++K77xaekDh3LMtZkFX0RVUlKLgoxk/sc6VcIZbLpSjKyIM2zr
	Rrx+1r6pw/fxRfpKDgIbaz/ABlx3eRDr92t+tVfpdMnijNPPobicJ/gXLCyHL6dxryGCps08sqF
	HJ0dzmSBGyTi2BcYrlUJJyIfpzGPcU6zZxFLM0+f/UGuVaO90ps8FNNWidp+jI/X3BzDJHB0Kgl
	WRT9KAtZSAFXRbMRjDctG6+Vma+q3fdpr83SLH9oPn22e0DA1PW7cLH4GBYb0Duql4Y0BarYS97
	pLXtD1PguJLbw8fTiephNr4RoiXV9nerWUou0VCI4TO65ftEszDyIWLa0ILcvKzJInY9qru2Dz1
	FkilpHU4B3oJ4DunC2
X-Received: by 2002:a05:7300:7312:b0:38a:bdf8:e70b with SMTP id 5a478bee46e88-38b278c53e8mr45403137eec.24.1798872783549;
        Fri, 01 Jan 2027 22:53:03 -0800 (PST)
X-Received: by 2002:a05:7300:7312:b0:38a:bdf8:e70b with SMTP id 5a478bee46e88-38b278c53e8mr45403114eec.24.1798872783006;
        Fri, 01 Jan 2027 22:53:03 -0800 (PST)
Received: from [10.43.110.76] ([152.56.8.218])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38da5a22b2csm14497235eec.24.2027.01.01.22.52.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 01 Jan 2027 22:53:02 -0800 (PST)
Message-ID: <ca1b0b9c-39b1-471a-ac73-8d83ca281dc3@oss.qualcomm.com>
Date: Sat, 2 Jan 2027 12:23:09 +0530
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
Subject: Re: [PATCH v3 3/3] arm64: dts: qcom: add Monaco Draco EVK board
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Vishnu Saini <vishnu.saini@oss.qualcomm.com>,
        Khalid Faisal Ansari <khalid.ansari@oss.qualcomm.com>,
        Dipa Mantre <dipa.mantre@oss.qualcomm.com>,
        Sravani Tella <tella@hu-tella-hyd.qualcomm.com>,
        Monish Chunara <monish.chunara@oss.qualcomm.com>,
        Ajinkya Inchure <ainchure@qti.qualcomm.com>,
        Karthik S <karthik.s@oss.qualcomm.com>
References: <20261126-monaco-draco-v3-0-0b603afa1328@oss.qualcomm.com>
 <20261126-monaco-draco-v3-3-0b603afa1328@oss.qualcomm.com>
 <5826e50d-d1ce-486f-a3ea-9310ea660b4e@oss.qualcomm.com>
Content-Language: en-US
From: Faruque Ansari <faruque.ansari@oss.qualcomm.com>
In-Reply-To: <5826e50d-d1ce-486f-a3ea-9310ea660b4e@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAyMDAyNyBTYWx0ZWRfX1XFDh9XR9FZ9
 237e53fjY3aM2Bih1TNX2bSCWnHieP2J0wo020TCR7biCmBX548KM6D7Bw81GCK/4V8yvktXvSk
 60LFqyUG4hS0IO2rq0IXMpSNY+rvBXQe+LXnAgPf6XP3RVPhdQDVr46Z+AnkbfAiXCXEps0HPpY
 IWZBx2erx861gS4xQP4wQ7wkIUWk2Lwu+KTQPADVz5r79YZcRV/+QdH5tK85TRHnae5ZsPFkvU3
 E7MaBHu+PKf+Gg04brYSFJ4PaDjceguRBX8Mj46jl+PAI/Y5k9ZkTuERro4ydy0m0eefnhSsOsm
 y3uhlOellbBbdwHOtX0egmz70cG7jPt6epOW+yHH3IDF6wS3RodQ5+RGhlvUeQpil+TQSWRlUtn
 eAUsHHWpWM4gWIyRzauRYtIRlfGRn+hob9wKOFLz5eZpyZhmgR+WIAzyECdMfmNy/2yjNumVlWc
 wc3A4Yci65iZDPzFNkQ==
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAyMDAyNyBTYWx0ZWRfX5HsjARL4ofQJ
 hgYdLE9/z9T2SO1TKle8zpSUpl26vyzrRwGUbx/Nh1ZvFjPLJF+oB4y5FzQOgvA6jIZxZdoiau/
 hjIIvXz861pNK5hFUjcgbSaMiZoLOiM=
X-Proofpoint-GUID: VQFtp1f_iAkghsQiZNXwGZmRSJoZ9Igt
X-Authority-Analysis: v=2.4 cv=M//YuCws c=1 sm=1 tr=0 ts=6b389ed0 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=psM2usBM91ZymK12HFX84g==:17
 a=IkcTkHD0fZMA:10 a=YY_-XKmoFe4A:10 a=s4-Qcg_JpJYA:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=jYvjVvsVEHYKiAl2ZLMA:9 a=QEXdDO2ut3YA:10 a=6Ab_bkdmUrQuMsNx7PHu:22
 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-ORIG-GUID: VQFtp1f_iAkghsQiZNXwGZmRSJoZ9Igt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-02_01,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 bulkscore=0 phishscore=0 suspectscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 adultscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2701020027


Hi Konrad,
On 03-12-2026 05:57 pm, Konrad Dybcio wrote:
> On 11/26/26 11:34 AM, Faruque Ansari wrote:
>> The Monaco Draco EVK pairs the Monaco Draco AC SoM with the Draco
>> carrier board. Add its device tree, describing the board-specific
>> peripherals layered on top of the SoM:
> 
> [...]
> 
>> +	sound {
>> +		compatible = "qcom,qcs8300-draco-sndcard";
>> +		model = "MONACO_DRACO_EVK";
>> +		pinctrl-names = "default";
>> +		pinctrl-0 = <&mi2s_mclk_a>, <&mi2s2_data0>, <&mi2s2_data1>,
>> +			    <&mi2s2_sck>, <&mi2s2_ws>;
> 
> property-n
> property-names
> 
> in this order, file-wide, please
> 
> [...]
> 
>> +	expander3: gpio@23 {
>> +		compatible = "kinetic,kts1622", "ti,tcal6416";
>> +		reg = <0x23>;
>> +		#gpio-cells = <2>;
>> +		gpio-controller;
>> +
>> +		keye-pwr-en1-hog {
>> +			gpio-hog;
>> +			gpios = <9 GPIO_ACTIVE_HIGH>;
>> +			output-high;
>> +			line-name = "keye_pwr_en1";
>> +		};
> 
> What is happening here?? Why do we need the hogs?

Thanks for pointing this out.
I'll drop it in the next revision.

Thanks,
Faruque Ansari

> 
> [...]
> 
>> +&soc {
>> +	lpass_va_macro: codec@33F0000 {
>> +		compatible = "qcom,sc7280-lpass-va-macro";
>> +		reg = <0 0x33F0000 0 0x1000>;
> 
> I am not reviewing this further.
> 
> Konrad

