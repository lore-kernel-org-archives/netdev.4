Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796874021;
	b=HTusSGrT+8aMrcstZLtJXPgkeH9E8t/zF2yBy4jIgAxSm2dglgKvbhmHOW8FTo2KkGoS
	 Aie5nB+IvnMgV3n/GxztA5H5RNwPvbqS91P6KuGmrBhRVfRQyswPLuoHMvDrrAMT+TfFo
	 HhkwZVEPp/spASVEv+m7ohoaYh8mD6OqFCXvhSCQMpBH904Bhs2IKpljQ4hEsAHKX0FGR
	 qJics4zXX+KzoE3SVlLvm4WPqFBttbI034r8NpbS0XgqSLZmkAT3zcaMBSAcS4WENGhvx
	 xL2yN5BygK4vm4bQOxRGc9KXh5Avymx/N0h10Kga96QUPZcKGO9et0UBhxNeNeIVLhQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796874021;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jYL3iqFQQpzDhjzDoTyj7XIchAVglnVMiURrXVwxv/o=;
	b=chS+L14OUM85pV9fjgdTDnIwc8+Ryx5RWrFQBwfLHsXWdMqoyYjePqtl+rlkoF32Ska3
	 hESQzDuIreBvXm7X+ST9v9v0WsW3E7cl2JBHl+krT43IdH0Evdyv/dDU1rvqqDrn34iAP
	 S++Gspw5H0sat2wU+R2VB2j3+rb6iSe77C8wBTd4ZU+h6W4JsgL2MW66Xe8LP5kcf46uy
	 XKLSf/P++OZuhg75NSusdM+JZAAa9l0dcRMS8Yopsl8FPj6UZ6b/uVterUQKD9ufuCCtd
	 PqTOEcurTxqH2NKWw1Po/BOI01d0T74fs9syiRt6zuV8npPKAJEUKSt+x0PovujUi0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mc6Welzb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wzucg89r;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF178606A323
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 03:40:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF178606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mc6Welzb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wzucg89r
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9KjIAi1098827
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 03:40:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jYL3iqFQQpzDhjzDoTyj7XIchAVglnVMiURrXVwxv/o=; b=mc6Welzba5jnEQwa
	m2SZbnzqHfdjkTM6lXG2jEipw/vs6fUNyEHR3kLncgQ//Mtngz6z39jmRo5rORlQ
	Sns4Kz2Pyfkaf8qTerOjkz6TAcfa2IW8Uh3w93qSZwakH155W9xdew1euf+CYkaG
	TjquxQUu00SH2VO54tQ4s/Yo78VStkVyHykDSI4iEMTX5yltdonXK8dY6i4xKneu
	h1z3EC8FMV4OxrLboUDZ6yTMj+PsFIGICM/Gnov2SYon84upOyjLSNIO2UEe81Fg
	9UiQCLcisZxTx9I5qu1yB2qK4+cArDEh/sQnAORR8TUJgo8U7KPR8sYQ6LS4fDqj
	RYGGRQ==
Received: from mail-yx1-f72.google.com (mail-yx1-f72.google.com [74.125.224.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8mrb0xf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 03:40:20 +0000 (GMT)
Received: by mail-yx1-f72.google.com with SMTP id 956f58d0204a3-6804505ebe2so16810d50.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 19:40:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796874019; cv=none;
        d=google.com; s=arc-20260327;
        b=XDVOIij0Af+C5FGBM8OwxTYifxtJ+saqq8tDz0ULyA7n9wwrjKCIV7dKGpSGl8Z8O0
         fYpTbHhll+uIJNELxUQX/iBjkhA9TwOdGKTD83FzWboo21lbNbhy9tL+4mZmoTfEiXd2
         dwm5jkZrLZqzonqdxn8jCqnNPgnpHlp6t1GKdfVz/tyiowR2BUw2Mj86+XoedkZOnzNp
         1oQpcdrIc4jD/gUsI7Q39ivt42DRatVHfv20HakrQKCn5YMTqM5kVeWMnE7RQXL9S7iU
         PTCy5EDB4bTOJq9ilUltU4SnowMHzo2GwJWD0BNC08ZbVthJ1XMkPLKjdCtp8evqb6Pl
         mIOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jYL3iqFQQpzDhjzDoTyj7XIchAVglnVMiURrXVwxv/o=;
        fh=jg58Rov//zg16E8buECWPQX4/xF2pca1cZJtlUOtN80=;
        b=c44X+MY9y0xC4zBsyQZhn/40wfnyyEKJcv5dFFunWBJThQYpqdGBS+eRuAR52aoMmq
         RF1lKoPpOMOML9YpXH6xvp7Tih9tGf/eLU7nHLVCw6az0acVDss275/ZmaOdngA58Y1I
         GNnSfxJ8QwDXM5ac22K4+MvZxHZvRGvryn5jqg9TMqNlmM3tGnI6p56xR/GYL+2TNnQE
         Lfo6ceETBXM6e7dWRYbyBRVpLAFSriIeXWIIDhKmc8LJa9fETa5refoJ49KmgcltPL9L
         KSKEAqEAyFos6u9Qi0WPOJrDMtH/wdM0ol/EeucS98sh45aOqo7tW3PunC5+pum3x/Ao
         UTdQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796874019; x=1797478819; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jYL3iqFQQpzDhjzDoTyj7XIchAVglnVMiURrXVwxv/o=;
        b=Wzucg89rr1yn1fHmVsnvybRn0D5aUsgfC7KyIzZCP4r70FTOAuh8l8S+Ya5EbJx8Vy
         SBxghNMI1/aykaFbfmwLRd4x1oDP+Dl1EOlrm6o/174Gs3V5uk2/TJ40qcGzQCiCgIN1
         30lcbDc8jvF51cEYFyjLVLEULRslFfkamu6eClJRSdgAO4MzanQY65vATcQyiRIGazSr
         8tpcnOWd5c9lSQROF5HCPTfAfTQOM2edaklzXeGpwJXBOlpp3sO/yLXXSscN0oL6q0SB
         4VMYUodFJso2cH13Dg8PAYUVzFQvNvrVEQ/eddg6XmyDDRSmQV9D9RXfqW7F9V7ZQFVB
         USZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796874019; x=1797478819;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jYL3iqFQQpzDhjzDoTyj7XIchAVglnVMiURrXVwxv/o=;
        b=wy2DE7mdWD4z+nqZkS+CNUYR2IfhFuBsio/VG2J/yoMpQXBP7QDpxoRSMFSmBm0Iin
         fXBzWxeaa+sXvBvKeuwZegzYdeEDu5QxBgZqSVOWqwOPSsQJAjcwb2ZQliZ1YSLWRCNS
         RVvj7cyiplae6Mi1bmK2FjgpN3df2hQoLbAiP5uipjWkoH4KKu+CykGwh43cDzP0Cld7
         wPaMwFJDQG1hZhmy2+rhrTqreZVNbexM6jdtpl6IAM8xZgUB7csOOvB91OkU7B/5Qa+P
         3PWvyE4etMprcGjmyrl4H22OGNNx2ZK1lWtTgXY2a51e82D4qGfRsaSc/UiejR7MVuZ2
         fY/A==
X-Forwarded-Encrypted: i=1; AL+hErGCkty7zeqOh4aIPCgZtBHgqWfWeMDxvy6aawbz19wJXlYD771SNOTwcfjYkcjoshdrMHGRbgI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+8Augkde2+Vd9btT4A8M7c6ttfHJKRDi/j+ffG1b0FB7lVU5yf
	U3o4DJbnHZMsbWE8krCSDpVqVYrNm2/z2srkPX4TsVgKp5YPwQTv2qi6qT9OeApXEsJPC1ITDPP
	Go7rni6qkSmaFRqtV+Zz3g+SoCkQhmlzhlJOyfrTxILV2WwJWn1Y9IaIX8saSh9DOJQJJAt9v8c
	ZYeFRDQwj/mX8dhmIgEm2gZ91xjsB48QkTIw==
X-Gm-Gg: AZFdTZdA+vt7rGrWZpa3zzZrYrGIk+futviJLCo/4Tes+X24zmCCK8PTRUF6zxt3PmG
	gyW76Tcz12D1igV6mm42oXuG7+iJIy/Tp9XV/opkosovRu/mjfDCEtVi+GAPdyWHYgH17vBL9kn
	mek/M5Yf8QInmLT1tXOtkYmSP+BdbMF2Mr7Vt/6CORz+NGFvNDD2CRJBu+mw==
X-Received: by 2002:a05:690e:400e:b0:67d:b155:883d with SMTP id 956f58d0204a3-6803cbcdb8cmr788921d50.16.1796874019128;
        Wed, 09 Dec 2026 19:40:19 -0800 (PST)
X-Received: by 2002:a05:690e:400e:b0:67d:b155:883d with SMTP id
 956f58d0204a3-6803cbcdb8cmr788902d50.16.1796874018728; Wed, 09 Dec 2026
 19:40:18 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-safety_fix-v2-0-4412819ed6ef@oss.qualcomm.com> <179682044002.3307.1803714194895910268@kernel.org>
In-Reply-To: <179682044002.3307.1803714194895910268@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 11:40:07 +0800
X-Gm-Features: Aa3M54po6J1xjKtDHal5a_9xWw27t_vyjjnkYZPtiJrOi-4m3D_hDGY_SQRWX4k
Message-ID: <CAPTcHHR7HD6MtxYezKkM4ck5P=yOiobezYPi-ppxkDODEA74-w@mail.gmail.com>
Subject: Re: [PATCH net v2 0/2] net: stmmac: Fix regressions from dedicated
 safety IRQ support
To: netdev-bot+sinfo@kernel.org
Cc: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Suraj Jaiswal <quic_jsuraj@quicinc.com>,
        Serge Semin <fancer.lancer@gmail.com>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>,
        Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: K2w3sUhQQdCMwb92HoMtVJMn4Y1VDTUy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAxNCBTYWx0ZWRfX7PNcR9lnqkfo
 v8qGk3hENFi7Qv7jc7iQY+zzskEm77UZGQ93H5qjZArqRWNeq5dpfhu+xMfX867nc2vTCgejdx3
 7ZLSN9a5DR4qosZXV7RKsIWhvpniR3o=
X-Authority-Analysis: v=2.4 cv=Z6V5j3RA c=1 sm=1 tr=0 ts=6b1a1f24 cx=c_pps
 a=VEzVgl358Dq0xwHDEbsOzA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8 a=lbjSeJNqdIihyryeQPYA:9
 a=QEXdDO2ut3YA:10 a=uujmmnXaIg8lM0-o0HFK:22
X-Proofpoint-GUID: K2w3sUhQQdCMwb92HoMtVJMn4Y1VDTUy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAxNCBTYWx0ZWRfXy2N7YYKr+erD
 3T7Y87hwgOT7prlLcuh5UBNjYd+du/psdbvOCF79Wzl5hp3kwTxq7QB+cCLhgchK2krDbN9F5qr
 krE5v6AGDllNkq+hrLMn1n20uG10w8u3X1VQxVrR2VkRzOwuQUGK+biwoQLHRLpv86cNGFevrVw
 8lIIRO5/GnyE89rWiva+C2SsbUqd/g7qlCGcwxml/Z+tHAigRiYeMt3mA99aJKqa3BFj+2Ng9rr
 Yztrm/loM09yyGZjSDKy/PTm1KB0Ol8LxRyFmgicOsrRvhLQjvnvX4WdqFdLtkCbVR+T+kF2uuN
 Uw5SkbjgpmfPN+ufEcEXdJ16XF3Tau4aMIlftKaDwhLVr9QOc5iivwXUwlAdOi8K6UQovpfa+OA
 yXI0rpuOw5v84EJ0t/9NE0K2KrN6Lnu0yhUrzAsMehOKC0moMPcfAM4QMss1NPUL/ZVXm5R5xII
 J4IG8vCU39yurJ7VULA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 lowpriorityscore=0 priorityscore=1501
 impostorscore=0 malwarescore=0 phishscore=0 clxscore=1015 bulkscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100014

On Wed, Dec 9, 2026 at 8:47=E2=80=AFPM <netdev-bot+sinfo@kernel.org> wrote:
>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
>
>  - What hardware the change was tested on. For driver fixes please
>    mention the device (and if relevant firmware version) used for
>    testing, or say that the change was not tested on real hardware.
>
The DMA reset issue:
   Hardware: Lemans 8255, Monaco 7255.
   Reproduce step: Mannually trigger fusa error:
     devmem2  0x23040CE4  w  0x1
     devmem2 0x23040CE0 w   0x81
The safety irq storm issue:
   Hardware: Nord 8797
   Reproduce step: Loop reboot device 1000 times, device crash (caused
by safety irq storm) during boot randomly happened.

Best Regards,
Hongmei Xu

> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.
