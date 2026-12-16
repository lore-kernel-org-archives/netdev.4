Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797418015;
	b=tqGTnL+XF/97MGyCH8x/9NbCNfkvYDmXnXHYngyP62Z9+3pi0vipryx7poHfKPbvu1bc
	 tuKrGy92ZbFQX5qtmi47nZpTlubckBMGQi0pkvveNREO7Pybyz+88KskjA5nPy8N8csJX
	 4yUDsfTENz9L8a7OkRmnbMfODD8ZVN2ZpLCfZeLJmuVsd2nqyyBg+4kTmk9CKfytPALk5
	 lLpL0XLdMygE7eM57xLDX/TzXIMJVr6Vxvx5OWe2Gxw4vZl8UOevkEC1/9qQ+12czOHD6
	 D8iIqD7K9eKNfNNkv9/akhTVR2nqHu+iQi00Q3buwlSuuiU3piRCYSPHHNne6B+vMww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418015;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8bIb7joqCdIq8Xab1fnMFKfJ5yMs4yvhwcsf6zbY3rg=;
	b=hyoj9m7XsT+qCr6lupssR+Q33+PX3UmHQR9+0I+ElUFware9P5YrhzyhvKV6HQXZDpnu
	 1xPs6l68VO0wVSALTSYUgbMvw1XHeaUya2MMHcGsuBy9WI6rAXpPhw+rSRoH+9SGrRnmt
	 y3H0qMtRyiyh/sq9VYd5uxb6yKj67wTei3n+JjWH8lKeQ+ls7BKUMSig868QGT1X5SsyL
	 +CM4TqbGyNwDcMHIiTerd28RYWl6G8wkTTpE2G5CfvRlGAl+hcwBdKa47ojQFckhv47lD
	 SXTPz09llOuDM+Aurlv/x9rk2qW6c4NJDa8OM9tntetw/rlLltSGIYA7bg0PIa7Dq9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JBzz3pee;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QweIddWY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64922606A31F
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 10:46:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64922606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JBzz3pee;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QweIddWY
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BwaF939789
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 10:46:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8bIb7joqCdIq8Xab1fnMFKfJ5yMs4yvhwcsf6zbY3rg=; b=JBzz3peeVxBSmT63
	YxaHDqCatCHEPJCM2aOiJ2y7UacZh01OuGkUej27DAajLSuCTwKXYzbIhrMYOWJe
	YgqhQbiL1/0nZAsEgQj4+92bYS4eIjwxiM3QCl/gK3LQAd/q09b6Dn3PPL4bEPAi
	HPU+2Lu4CVdBRCRAW3PaXdlw5pjfhEjWLoHmVb6i3IjT/cAJ8cVOrgmX4O5CCdYW
	QtWXRsTeEEOSAZ+MfPbBy8kL7Qn+TYCqq+a6oAQ6T3uTsgawCaHZR0whOZI12gxp
	OgMLzqAFnUOKVlJxPT9nGJ9rNQva0ZWLE1rxkeSt/zDqOqV8ZmbPq7rn+x5YZ07d
	wCzItw==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbp5b932-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 10:46:54 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b7560321e0so20524157b3.2
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 02:46:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797418013; cv=none;
        d=google.com; s=arc-20260327;
        b=sNhePOcKj9OSCR2eDNVT4uauO8UzT4gdjFWtFTbOJpWnZr6njBjfgwIStbRMFSJ+Lr
         9MMuwbPZgt259C7fct1pWMYMpmccnVLat26NVEv6icizdbs+s74RchPB9DgMBQ/qnRuc
         aZUCNawYqcHpjoM2dyaGZ3KUtVo19VgaOfqbSd1X0mJqrmy1u+7agRN45m3zvj7op/Wz
         e+QJFk+k411TmfdYap7aZdKA9+mtCPtwfWOWWqUt8xYW8IMxmvj9oBswkNQnmhP8qO7Y
         iw1E0luS3hIy6KgP/CwUD64rAmXAGfAfd/+MJ2Rr3C8gVVC2fyhvEZhU1YLAnlFMAtQz
         576g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8bIb7joqCdIq8Xab1fnMFKfJ5yMs4yvhwcsf6zbY3rg=;
        fh=chYPpQHZCU2MlLSY38yv/RQnrVqiyU4yVzelrH7IiVw=;
        b=Sey06dyQpOx8j8kFI0WGPh2fQRZzsEKF8LvH07UNP3cd/N2/idAOVJuj697w6SKQhV
         faV+xged8Tl8Fa34ly35JcZWTQLUKjALqb99/JEh+C+ZvT6FMKw1vGAI0rEtNjEAYihU
         XYB70rKDVsHM7cyrExKmzMAmegO/J9opDlkhyw6wWBvsnPL3CvW4trIR+5mVHWSbIaww
         iG5b/nQDdfc4V3Sq4mHdUjXi4QqXpxhSH0hUynmF49FaFaPl7gPwfrReTulB5s/0igjP
         3ZFiQUHmfDtWeitejouyRfs7/YOCyTrrq0BI4S44a6M5re5Wqk9YW559PPENjtK3+cig
         2dEg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797418013; x=1798022813; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8bIb7joqCdIq8Xab1fnMFKfJ5yMs4yvhwcsf6zbY3rg=;
        b=QweIddWYFr706zVggo/1/DSRv/hIOKHUxqZMrA1s6hTXgm/ew3VWLocCgn+tY2Z2yt
         aVwQm+KQif6unH9ikCIuFHbg6KE6AQ7NZuh6yQY2iT/H3YVv0xgwxqt/+OxmfwVBbqpl
         8nNbIUqwiFwRAQr/BN3zUmhNT7bPtQDGvOuAyPQBV9W7ATvjwn63FOZMedZeZv8w7OuQ
         eF2vqcdWIiuDSAn9rOn34yWJTDKy7Dmd8jJ750vpP0LpAdSBRw6jrkRsNbA2zSY31pw6
         unz7tzdezMOZa+Sbg0ALW85c5rD7XWg335xoPO5B4tGCbe0cumPMTcKKUndDHRAM6AM2
         5bfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418013; x=1798022813;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8bIb7joqCdIq8Xab1fnMFKfJ5yMs4yvhwcsf6zbY3rg=;
        b=SStxmE3PsNwosa6Go0cii4eFYdtiCXnbLKXNH2MCWxJsclNE2eJ3feVJtxE8leXGQa
         i33uLSzx3SwpdTDY+VQTASlQ1XR/GAgtdfvmVv1MIWxi00cTCzDM2Z8imFh6Nkszy7t5
         wr1YkOS03MNrvP8zmfj2rUiLQwTfu1LtWYOGtK4LeYznMLhQErVvr8vImgAO1FWMVsuq
         odLAaV6WHAbgc7eMkYAMJC36bOFBWvTRtJaXBIHHWe+BIQ9Ra8I2Ffn9ILq1OeuVecT+
         QOkp3vdFA+KjjwmvoGiYj0QAlyFaWmDMAgD5Dp43AoTWPPCdlE0YAin3uPxM6nGPFZHl
         jacg==
X-Forwarded-Encrypted: i=1; AL+hErG9ejfrJqDb12ZnlNstdf95kHfvP4ASsZnOaWN/2Gf8To1ZUkdSh1KCYlRPkaPXEwDP8rvSY30=@vger.kernel.org
X-Gm-Message-State: AB4q+uFy63hzBBbxeT43CpAn0ieLC5Q8UF9HNkBXRHtngV/1PBW6K+9g
	mpmb0SEqRUvQXio0LNixtHzjGQ+Vb44vxifZhP06MCs6dQR4si6ue0vSB5/XrDRi1XlHVHRMm/v
	ImybxlBATxpFz2vmCz+Ce21J7suxBQ8Acx5+9yyeiWqQk8Wmd6A6JbD96cZ+ijjXF7M51zy5Eyr
	bEXmFVf7cUJ7wPtpw3nOuH49GM5z1bjRubTA==
X-Gm-Gg: AZFdTZdmDVGkpvrEi1ChvPttPWyc5BQqG8Mwn2zFIjGI1/fv0QzTO5F59reCh5ikL+1
	Nhd1NrKkojtHTbHKQD6+PChVYuhVTWCfLIaRde5g+1IV4Mi/SOiGoTgiKSZFw94XLY/++v08/Lk
	gHoqUYsYuwDj2KZvNEzgmWdoT2gWkkkAzcQjc90DAVbWShdZW4HD+/otr90koUXvzET+mQ
X-Received: by 2002:a05:690c:1c:b0:8b7:c136:fac2 with SMTP id 00721157ae682-8b7c137081amr5361927b3.58.1797418013226;
        Wed, 16 Dec 2026 02:46:53 -0800 (PST)
X-Received: by 2002:a05:690c:1c:b0:8b7:c136:fac2 with SMTP id
 00721157ae682-8b7c137081amr5361667b3.58.1797418012759; Wed, 16 Dec 2026
 02:46:52 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216-safety_fix-v5-0-29d639b506a1@oss.qualcomm.com>
 <20261216-safety_fix-v5-1-29d639b506a1@oss.qualcomm.com> <ohyalu6463onih6gdhfx66ubeofmntrkk6mffh7dzy2tgslkk4@e7h4eybtohbg>
In-Reply-To: <ohyalu6463onih6gdhfx66ubeofmntrkk6mffh7dzy2tgslkk4@e7h4eybtohbg>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 18:46:40 +0800
X-Gm-Features: Aa3M54rcp8RYeFU01JZAhR15i8PLiKoBO3WbGDl9g3KB6l6gvfH04D_zSzUpsvw
Message-ID: <CAPTcHHS8=+qfho+B++x8Y-kh=bPeT9c_4Yta_Lp=vVjhssYjeg@mail.gmail.com>
Subject: Re: [PATCH net v5 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
 timeout after safety error
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        lorenzo.bianconi@oss.qualcomm.com,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Serge Semin <fancer.lancer@gmail.com>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>,
        Russell King <linux@armlinux.org.uk>,
        Suraj Jaiswal <quic_jsuraj@quicinc.com>, netdev@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        Andrew Lunn <andrew@lunn.ch>,
        Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0MiBTYWx0ZWRfXyRQ4jPlEQWJN
 J5aVg5Hxp668WSNHggynjJGcbV5Mb5tR9Sws5kNTm8z7XMmcyZIUbjgfarr/E/t/hq3HYfvAzm2
 iw7rpYFXgCGegBGCY2s+vHtrAIMdEm8=
X-Proofpoint-GUID: YSwGV29gteqlXpYp5KL3xICg7xGt1wB0
X-Proofpoint-ORIG-GUID: YSwGV29gteqlXpYp5KL3xICg7xGt1wB0
X-Authority-Analysis: v=2.4 cv=PddqFShd c=1 sm=1 tr=0 ts=6b226c1e cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=SXL7rjNRmSH-GGjPDFMA:9 a=QEXdDO2ut3YA:10 a=MFSWADHSvvjO3QEy5MdX:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0MiBTYWx0ZWRfX7AqkvKVInOsK
 2+5y9fs7sJCB2r3nWzXto1cFmJkg8FwPYE+/dXDWZx/x/nD0KFhbBZ5O1y/hC5wBE1bjjPxw13f
 cqYVY1lib/37Ft+6j57yJyF41Kwugc2ATk1yiQXnaadExIfjWbGmcXGolbF77/vRJr3gy7ZPupQ
 UO4uY5TboGFZ53CsYMHrcOTcfyGGkJOfjIL/Q+lqj4zk90bRHdZw0OTQNa/3pP/SSwunMSZhB3K
 n/+CUkfUcWNfaNh1XKw+iiLaQ4LsvBM217eFHHeVevxd5+gvzh0JOEjd9JAFSDqUTswApr7M64l
 ByOtCg4/NzNS3KkHoVsPSUXffuWNNjcnJKoqCUMPaI2/T0g/Q3di8aggrD7UuMOFCnJkcF9FrJz
 skwoWuqKWUjLtz7mdRCb5zkuTJ5U519ey/8gzwtMQ5dOFm0NHvV4fjIun9lVBJrkpEbtlMmTS70
 BdiEniDyZKp/rapQ77Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0 suspectscore=0
 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160042

On Wed, Dec 16, 2026 at 4:24=E2=80=AFPM Bartosz Golaszewski <brgl@kernel.or=
g> wrote:
>
> On Wed, Dec 16, 2026 at 02:38:12PM +0800, Hongmei Xu wrote:
> > After a functional safety error (TXUES), stmmac_reset_subtask() perform=
s
> > dev_close()/dev_open(). During dev_close(), serdes_powerdown() shuts do=
wn
> > the SerDes. When dev_open() calls stmmac_reset() shortly after
> > serdes_powerup(), the external PHY has not yet recovered its CDR lock,
> > so the GMAC4 RX clock domain has no clock and the DMA soft reset hangs.
> >
> > Add a new pre_reset hook to plat_stmmacenet_data, and assign callback
> > in Qualcomm ETHQOS glue driver implementing pre-reset setup (SGMII loop=
back
> > and function clock enable), and performing the pre-reset check in
> > stmmac_reset() before the actual DMA reset in stmmac core.
> >
> > Fixes: 3c466d6537b9 ("net: stmmac: qcom-ethqos: enable SGMII loopback d=
uring DMA reset on sa8775p-ride-r3")
> > Co-developed-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
> > Signed-off-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
> > Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
> > ---
>
> I've given my R-b under v4[1]. Please carry over the tags even when
> using b4.
>
> Bart

Thanks Bartoz, I saw it, I was thinking the b4 would cover the tag
automatially when I sent new version, but it didn't.
I will add the tag in v6.

Best Regards,
Hongmei Xu
>
> [1] https://lore.kernel.org/all/cd5w2hj662q4u57dvnsih7zgjv4vsbvny76urui5f=
p7rgyldyn@wss2madr4xrd/
