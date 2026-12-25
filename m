Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798169193;
	b=Uf4SY5YnPWCrHaVTGGA09Jt7AJPWJBUEauNBkI0UiTpiN6ur81UWfFvtowXZC80s2+5j
	 Pvyu1WDk5CE3SMYY1TNam/kPs8sUCVhWRxImbiHHmqX50LmtoV+RExLRyN7lP4nRe+E5a
	 qM0Pv8cTkjOgOk125cAMfTNV4Y0NTKr3uWTDWF+dPZ9Ikba1hsmHu9/qPd9raZnVuQ/AP
	 KvIgCHt1uveTxHLV2pisgU+fW6l3MYE408EpDaVn0+gf+A/JPPREhPlt2bwRnAfUSiDna
	 5cdIXjPYo1/9AG+rRuJlpXpD4+pWkads5IqBK9AwDaP2DqAHtTUwL9XymPiHM0adx/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798169193;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ObN5yuDZ8IVOehr5qe6r6I+YNKYzY9bHbAXJJ3HjHiU=;
	b=ymrGZEUZ7SSM/es3o1YC1SLmc2XrGCAYhtluhwe1jN8X8SPc3SqWlDh4pYPpnxgcVowW
	 zioPnQmFQCF8YrnsdPWKbJhn/nB3+Fz6Q8RUJFEa/B0nu907BO6jf/WPGuvwnfd42LZ+q
	 syQdHBXt0Jap7UrJC70XvXlAUW/RxpQcIcIYVhU9zUmzFpPkMqazrFbNDAMCziW9bgg2S
	 WZjrUDSz4abFe5lM9krvPrjJOu7PKgbP2kJqPUBeS2pdZGthAiyQkBqskIpa4z1X81z4g
	 hcJqmonTQiqKr+Cjp0cYtZWChLafWxeDVnzPu/YZ1FpgKi1giM4lO3dHGbeA2nVNVzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gjfHDxPn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CE7+gVIQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D852606A31A
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 03:26:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D852606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gjfHDxPn;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CE7+gVIQ
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP0Qpsd1036798
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 03:26:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=ObN5yuDZ8IVOehr5qe6r6I+Y
	NKYzY9bHbAXJJ3HjHiU=; b=gjfHDxPn1B5TRSFYA9CnrX0unUhw8h7A4gqyp3p5
	hGGZVOz0XhXTgBG0Gn0f9t3SZULQa8e2nR6LHvbARNmcOWoiIXi+tn9ePP5mPvix
	4pyHDaeG7/RJpxRTj0eDlViQrOx/vezYSnZVbiYN9mfOOlJ+Euh1hQcrK9tjCHdN
	abMx1XP6jWxBuuZgf5mrToyDLG3Q5WwzK0qda28p9HOrH40uK4J06fSp+48NVZ26
	mMPyFRIV2wwfcrVMOKAA3KLJ264kvlNOqhBOEq1V/4M2X2zitgKXQ7V6ehbiTAfo
	dwC3Q4Cept3dY4NN/1SYeccYUkMzbw8Vga5hIAwhhZgujQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js992rukr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 03:26:32 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38aae88a7b5so10493778eec.1
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 19:26:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798169192; x=1798773992; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ObN5yuDZ8IVOehr5qe6r6I+YNKYzY9bHbAXJJ3HjHiU=;
        b=CE7+gVIQgYCmPMEb0qmB2gNZOV6snIWnU2ZlGkX2QFttiUyxHlp2v8+1cvMyK2G6q8
         jBXESDiNlQEP9NFSxz05sZFjmp1ZbwlFzPrkvORR5WuWmlfcC6jyeR45fRX1HGGcEYpL
         hvJMXn+miQYWi2PtK9h2wdnHJce28eRPjgPVYRENmCR3Eb0eqiBaGEGKOMcg86mEEDsl
         /tW2Yy9Ycgc46KgSNnSOcueCJdbvVEmq4E2he65Hl5iPnVXBSUGtS1qtmyPr7b25eZdo
         KRZrx4pj68L73Zg3G51U+2gaQNAyFmzUiKDFq+0ya01nrMbzDH3BdBG1Fv+aSgI2wQAf
         umuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798169192; x=1798773992;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ObN5yuDZ8IVOehr5qe6r6I+YNKYzY9bHbAXJJ3HjHiU=;
        b=EiiG43KmUy+7FmrFZd8HroWjwImeY0lEX70/WUdmftGyi7MPBGs4O64jbJObEPXFnw
         7exasLAQ3RvvbNyQRN5a9WjeJeI4wFgtMvnhCPlSDz3++OBUROs5u+GJgIpmmo+5MSMk
         3wxsnFkMfYd6yUU1xh1XxT0Wn60w4RHvRF45j6wfkmORuySAuJteuOEYezVGYkbvCSER
         kTKxyumQ03XF4WpNmvlOnxQe/Dm4d0MJVlQ8oi+I6j1Nexop6caWokXNefGMxubXIX2I
         OLGvEaA632iahsF3Wd4rGBHwNpzav1kdx5Tu59swwVkkC5nqsBGDgGbDcNIVcATNyEb+
         dtdQ==
X-Forwarded-Encrypted: i=1; AL+hErGrMprmXNczQtllZfYG+6td4i83d3+xcfoQpJNWrZ6E/NV2Da8Jt6BS1nRN3zCLfTIEIwjR3OI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdUKRAaYDUxXQUtBhk+yjUK9+IIYCM/zcz86mDv/giPTSkHHMI
	pJBzp/5R/z7kIv4cJSRXK3uyh1ahSol7hgu80Cqscq53w8cqx63ueqpV0NXDZVNJFy6GeGn8FKO
	jvVSWZYqque+gU0CoFjwOA5L1FAkd2ctVsRxSFNW2XqBL+oC9w0g+mzeiX14=
X-Gm-Gg: AZFdTZfiDsk5zmIYYdD4822kdfJu1G4EnqX2ZEWHKFX6rMsAtKMeP3CTrOg09AcqdTO
	3I22ChnFFvygUXgHzqFQxtXCvY+LNWOvcrLfWuXVS7R9TeVWARLEq3/2lz19yodFQKHK6Rhc/ok
	kjUrJShZeKUIgU1MzCvjisOZ2gZ+cf82ouFsMhxwQvMEGitCb2X6Nbi+IP8tWHtT5Swaohnd76m
	026uNNbF4vPtLxkXaZwg+3QGYfBH5QmG2e3H0Hf2iP5IIaiaay9e/mG1h1ypBagyc98ztyWtHeP
	IYCDBTi6LmPliUKwQrolpvn24zVF3DVCO7AlhY0oEOOTlq6vPhwymJD5oqvmnzCS4pylz62ZCYi
	7ELMxUq92+HnwIRqcPBabYKup1k+SrkV57MIGSNU0HLZ9M3kv9+f/iIIz1jmJGcJFRb0vZqKer0
	YzQGyes9o2HZ5JZayP5qUeTbSIQg==
X-Received: by 2002:a05:7300:2302:b0:377:678:2309 with SMTP id 5a478bee46e88-38b2790fa5fmr15173835eec.15.1798169191701;
        Thu, 24 Dec 2026 19:26:31 -0800 (PST)
X-Received: by 2002:a05:7300:2302:b0:377:678:2309 with SMTP id 5a478bee46e88-38b2790fa5fmr15173812eec.15.1798169191204;
        Thu, 24 Dec 2026 19:26:31 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm52930304c88.9.2026.12.24.19.26.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 19:26:30 -0800 (PST)
Date: Fri, 25 Dec 2026 11:26:25 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Andrew Lunn <andrew@lunn.ch>
Cc: Hongmei Xu <hongmei.xu@oss.qualcomm.com>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v6] net: phy: aquantia: add get_features() for
 AQR113C
Message-ID: <ay3iYd5qrYZN6iWh@QCOM-aGQu4IUr3Y>
References: <20261104-net-phy-aqr113c-fix-pma-capability-v6-1-d6d4718e45e3@oss.qualcomm.com>
 <ayvNBqAKpXgtSYtk@QCOM-aGQu4IUr3Y>
 <1a074978-c969-4c32-bc1d-f003a60d4cab@lunn.ch>
 <ayxzwjDX3_o5HUJD@QCOM-aGQu4IUr3Y>
 <4738a6ae-22c6-4535-b772-ad2829418726@lunn.ch>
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
In-Reply-To: <4738a6ae-22c6-4535-b772-ad2829418726@lunn.ch>
X-Proofpoint-ORIG-GUID: lv61o8se5iBAwo3pACPBDXtY3Bt8QG8L
X-Authority-Analysis: v=2.4 cv=cdtHPXDM c=1 sm=1 tr=0 ts=6b2de268 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=js-9Txstot-ozs2gNR4A:9 a=CjuIK1q_8ugA:10 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAxMyBTYWx0ZWRfX9WQwx+e6azPy
 gSlPzhACPcXBbt+LHSiJIuGC/u/32lfEs1PhAB25+61bpX+YxyhliUWB80cXjyav5Ef8BaHvREG
 Z2zQ8dS+t3YrIt3K6/PsRfSJbRvc+ag=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAxMyBTYWx0ZWRfXwu1msDtyztlG
 j0FdILJZDkRuy2QmE8fhXkEuTVpvUIVadWDRs5PSisq3L4X5FeFjdcM5ngFJigF0N80zT69GfNk
 fCABpty/ymzwbxUbhEwD3jkdIytk3vVDn0QQkzWmGtBwOk+k5ThR9ECUzny4ccbg+FANmgEyt46
 +TSQMZb3EmBm2RpRp31Wp0xKxm0JsUyfCqY5QHnCBPEgcgj0fqzSnPVsc7t4IGpMaMvnNiF4FnZ
 /eQY85adPEoiiR0jX8UuKZJWi1/E9BkGcOOS2pYRoGHaKN/MiS8Rvf2sfkhljr851EPfnlPXskM
 0qZst3FCRqeO1K7rS/Xl+6/UkBZi9Dn+HyPy9W96n8HX8iCu+uAtHXI10PB5/IRK7qAVtRlNTBl
 R2D3rvoM6sh7CkZO1TENZmrsTiuYBeVnRgYxvwE1QC7tL3bx0W285qhRs21DU1dmWSjf8C11YBH
 NNiq8X061Tk6sSsiw7g==
X-Proofpoint-GUID: lv61o8se5iBAwo3pACPBDXtY3Bt8QG8L
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250013

On Thu, Dec 24, 2026 at 10:01:22AM +0100, Andrew Lunn wrote:
> > Out of curiosity, has a generic fallback in phylib ever been considered,
> > e.g. a driver flag that says "this PHY has C45 MMDs, use the C45 abilities
> > read even if found via C22"? Or is per-driver get_features() the preferred
> > way?
> 
> A C45 PHY which is discovered by C22 is a bit of a hole in the current
> design. The PHY driver can happily use C45 accesses, it knows they
> exist, but the core thinks the device is a C22 device and limits its
> accesses to just C22, except of probing for EEE via C45.
> 
> There is also a mixup between C22/C45/C45overC22 bus transactions, and
> the two different address spaces, C22 registers and C45
> registers. phydev->is_c45 represents both. It really should be at
> least two different flags. The PHY driver can then say it has C45
> registers, allowing the core to then probe them, independent of how it
> accesses them. But the conversion is not simple, and nobody has taken
> it on yet.

Thanks for the input, Andrew! I would give it try by starting from some
RFC patches.

Shawn
