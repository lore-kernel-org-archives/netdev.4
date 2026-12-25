Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798173446;
	b=BeSEUaQjwtHdre68exhXxJurGS0Vnf8+0nI0hRpZivKzGpBoZQItQ/QNO7sLYNFHTA5h
	 sjKApD32HBZgSz8YTxM3dpfJnkZXVRt7jp+DBwWCjKlyt/rNolIPB174WCtiaKCpY1Be8
	 /fCK6R7QU7q4VFFJbjrPiAuuAPP4bRf7x/ualqMqURs+OEFwzVOVGHjQeGNKbiwHI9UMf
	 C9d5oEwHtotRnrokV8DyG0r6zaWQdkV3qisKN/r4PMIKIRf/qdrHxRAhIKfshJUHwGJji
	 IcMcdfCfCvhZlqeTboJD248yHPlHz4sSRCtJN1X1r7T3qEjFxU/tPIm1FuBK5+mhYEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798173446;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ko47XU9o6cTJ9SrddcVCysKJk45692biR6eYA/k7le8=;
	b=pEaMHstII6onQhTRZP/a9h7610kbNQhDd6m77dP+YN49c6CjLowLwwLGYVmobMQU7GCS
	 YA4ev6hOVRDBbeH09I3aDwvxtXnO9LtjcgTVOkkJ/lzYuIOWLvBHgc2vZeRYfMYfL70iC
	 Rh2ywef8j67gvlz1dV2krtjvHUaGThad2bUkNUnvtNeD4+UuLQcUmkFIlvvZlpAFCER8z
	 pzyada6UEuayKFEPM1NGgl1QWRv08HzLxzk2eIyoYtbgwsYu7zup2UPN7MNTGeqMMFqNX
	 Z5GTbbjC7V+ji7hwzvV+ZV2jJdqnTV0gmImNFN5843Uq7MeAXgnm9S5YVWUxB77gDMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hYsKRyAF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="BUq5Ui3/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DF52606A680
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 04:37:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DF52606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hYsKRyAF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BUq5Ui3/
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP40qvu1496579
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 04:37:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ko47XU9o6cTJ9SrddcVCysKJk45692biR6eYA/k7le8=; b=hYsKRyAFhiA2pDNl
	+CA/nL4Qb61P8j4YntlpQMYbBrRVitwnVV2GD+tHo14Dhbp5jn7huO0uC4gtfPe4
	oOXtFnB1VBf555zk3RUkNiH416YXifkIbevxZpNlCs7pCowZULup+PxlK83Nig4p
	fA4WdqbMvdbnwz5Okiie4ZloxiAKmhomdgGF99qBVShgOGYrFgWZLvrdOg0BGtc3
	RtG8kMBuFb43hQxoj9q8Gy2eW6L3KXvFHIejTcyz/PE6AfIbyoo6I+YRtW/dwcZD
	Ytv6goQdMUIVUh4qpx2tgNAHb+9MUlYEE0HZSdbEx7hGGf115cWHlYZD/7Opu+69
	OSoG7g==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js992rywb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 04:37:25 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b93f13d8ebso8302467b3.2
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 20:37:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798173445; cv=none;
        d=google.com; s=arc-20260327;
        b=Ls6a6bo04pjR8ABBWLHHEhRvl1ENwy1isQExHQwR5esXWhGMQjfFhBtK8wpBFmWy07
         mQKAn+wFdX7BdBYR0ImiFbYxCmzY4BWpU22XiWp2cqHv/sk12W1O/19rJ2oc8VpLb4jW
         dDLeHU8FCekgdeADP8qACzs4ZYMFhzUMjO84lKnbNGKssOVEAP+xxyfY7I4L85fl1xEv
         wFBzE4LllRRG2q61BvyFiGXB4OSdoGQDfqx3CGD9KnHQ+UN3fdTjHTcOgJYoROTMlu8f
         gYxL3AcEPS2gDyc3NjjeA8YEyGjgnF2ni3CpqhcKUoTndE5oqu+f8Hv7hauLullMMBR4
         R5lg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ko47XU9o6cTJ9SrddcVCysKJk45692biR6eYA/k7le8=;
        fh=Tt2eHbiN/2BGLRzeKKsGDvmno/WAE8zB7EhlYXsY3Wc=;
        b=A4aQnI0PfwT1AXLqBkRQ9193rKjM8gdVUEEtqGJ/MEiB9QnUy7OTtZ/ugN61dKH125
         zKsbai0gWCYT/WWEXzFGhRrNlHCpmvvDCAP1Uvu0+bA1ppfvjVlq2tLD0Twi/Bzp4vKN
         TmMPR48eMPKsSkiHA37TvOqJQyCnvS5UxYHMlN909smxRCq7dg+sVRzPfYXK3YKMpbRR
         2aUdu0MQuIrBUtl8AgU8wJpmRZERZlX0ywFcUAhP0nW0usaB23TEjzPfnenEZuaUbPbZ
         kjNdhA0eAnG3+SS9eCd0J26+lUV2UW9tj7GL9UqamjYT97nzUr4cZD9BfLIuaLNKRLh6
         iwZg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798173445; x=1798778245; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ko47XU9o6cTJ9SrddcVCysKJk45692biR6eYA/k7le8=;
        b=BUq5Ui3/o4ldazPc53m1qtu7bykHnjIHYSJBZKKDSTDWum6rEqkrfK4Q+UH3FPVohl
         UcvyNAjiMc9Aj9SA7yjdL2kh2+26FS0LHUArzGKCqxzVN9XNKJgLW05+Sp1QJiIfukOy
         iN/AasKAXSTTuaRhEMq6+yInGJmu50NTiP0Aar/G3zr8JBeq7E37RBxC3eQ1RnYMErRh
         34HrYYvvyQYjYOQ4zaiAWwSzhpcDNNBlkCqWaD8PA7al+aJkMCbYqGsx8iBVI73fVxKh
         Q8Pt+BxAhsqJp5+7FT2a8Gith8lkKLyxrsosvsvoItV/DZXCsN92hEGHJyUZo31zklPA
         mHng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798173445; x=1798778245;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ko47XU9o6cTJ9SrddcVCysKJk45692biR6eYA/k7le8=;
        b=c8o5+yB+9JwXlwACxmASvpxq+V5DE5Lme0Ka5xD9z4GtK8aoP7qSPTRRHuM3IZtsYO
         kpj2nXUVAncOsKK/whW16YoyHEqtYwU8WBXkWD68uW5PWbdfIJJ5Y0o28uU8kTmGe7Aw
         F0SS8UNOlegutz0wxEL6kQvWkQ+3558pVJzG/yL+kNz7PxcwJQZj6kI38rD/jnNR4nIh
         JwLY+FSn5mYrlpKQEI+I9ctEW4jxnc24CMOQTICSfgooAlhku+o/FX6Adg9cAqhGFzWg
         dK8k34LYPaQmS7sAZSjz3UiOOY9SrZRYmmvrDuEqx7mmsfl2N8ATGcGaEQxiUzhDv2b3
         XGvQ==
X-Forwarded-Encrypted: i=1; AL+hErFzjMv3GVuyC+V+RO8YHs3zuVMfEx54GMwThGMRQk7wEa6NPj4HdtKgjBMu7eWVN3E46YD2pn8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGovdogPOBuMk2tObkHkvI5qljkU/l0A8fgOjKoFAwSwgDHGtid
	5fTEPsFy4I8PZcsal5VIyfaMNoQLmVyTJM1Z3MPMZpeeYM5jAkKSFunRTZ2yKmuOn5sRQMjyFqF
	qUJrfZ/bKlK5yoIEuYxbZuohOIsRCbSZimFiPNpjBFrrzYsIbxt9fdU1XEyST/3yzXaW3gYhnoG
	HsUPd9V736hL+e0xoTSHN8SV4yPCS6UYsuaQ==
X-Gm-Gg: AZFdTZdEsdLyHyIWFpSBaQS1nly2MUTY8C5qpSAs7EZV5eh65KRcgYau0ZDfAtEYIKO
	99XM37sXsaF+JaB+mbNPgmTPx5kutRnTLc+q6Mh8Ea0stZiFYiLCC27bS+BUCX7sFKDr/BSx04m
	/t9Sw4p366UEZdwQPh6f5VT7RWf+9tKei6TPneFwj/C05HgLYFRdmk1aMjmYsy5vJhtnha
X-Received: by 2002:a05:690c:d91:b0:8b9:45d8:e09a with SMTP id 00721157ae682-8b945d8ec61mr5656007b3.7.1798173444554;
        Thu, 24 Dec 2026 20:37:24 -0800 (PST)
X-Received: by 2002:a05:690c:d91:b0:8b9:45d8:e09a with SMTP id
 00721157ae682-8b945d8ec61mr5655917b3.7.1798173444128; Thu, 24 Dec 2026
 20:37:24 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224051715.1129100-1-shengchao.guo@oss.qualcomm.com>
 <CAPTcHHR0ui0sPZ36uiuCZSi4kGDPsP2tjM1kAqwMByMGLXO3hg@mail.gmail.com> <ce631568-7a0b-4a40-a847-2b679b498495@lunn.ch>
In-Reply-To: <ce631568-7a0b-4a40-a847-2b679b498495@lunn.ch>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 12:37:12 +0800
X-Gm-Features: Aa3M54rt7qG41LBl20WI8LNnfQ62Em3Id8rcFtnUHewOF8r_sszO_JXWCgKbjMY
Message-ID: <CAPTcHHTj9TJ8XTLai1iNi5RH4VwzTn4mQgBsfSwnY3veMYDbBg@mail.gmail.com>
Subject: Re: [PATCH net] net: phy: aquantia: read AQR113C abilities from the PMA
To: Andrew Lunn <andrew@lunn.ch>
Cc: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Jakub Kicinski <kuba@kernel.org>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        "David S . Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: kky7I3jun_pZLUfUIn1BH2k1y7mNXs5k
X-Authority-Analysis: v=2.4 cv=cdtHPXDM c=1 sm=1 tr=0 ts=6b2df305 cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=Y9o8NqZQWh3uEnKIINkA:9 a=QEXdDO2ut3YA:10
 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAxOCBTYWx0ZWRfXxuLGZ4BMggVi
 CLHKNbtWsHPF7dKVFlBTZhAMHHsE5yQY/lesBpW6oNjby0gtK2F3xJ62RcPYtjqGMkfBsoqXnlg
 3kSsHTY/Z8mVG3nHvfo+zAaXNRTMxY0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAxOCBTYWx0ZWRfX3w01J6jKnwRd
 u8aIeAvGo827L5FG4gqi5PKI/si4QOeMWT2uPUxlIozjD5WbPSuZNxV0tM8lwsIWB0g3ArZy5pq
 YMPXofBKcuxrjZ6GRLmyU1CgPkF9Cv0tJRIrlye0uh/PmtLwxKd43CsDA6rYk4bJ7j1QIHz+gZr
 un5114tGWG6TTPoKdnfeu1us79oOiL6Jjvf3GRTq0NCI6ACS8qK/PXSPAEU6edtj0P9Wq0rIqWu
 fbbOZ9a6xXJ9OHAtq3NL6jYHVS8xjcxvROKShMEc7fPtiGdhDrWdarTngqqFbaNLROnT1NolqCP
 WXOhpv42897kByUeMw3Bclb6ibSFldU+iwA41THuGeVNInuaKfob8/+1pxEw4RkcP1Tu2JvKc6z
 ERXfE/jENaWPCf3m1Bc3tezTT9SS46E1GIW0/76dLc5R0jf2pxe/Tv68UhcmoQNKAUJ2xGV34FP
 4Cap9pV9kvrCMKBZB4w==
X-Proofpoint-GUID: kky7I3jun_pZLUfUIn1BH2k1y7mNXs5k
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250018

On Thu, Dec 24, 2026 at 6:37=E2=80=AFPM Andrew Lunn <andrew@lunn.ch> wrote:
>
> > >  static int aqr113c_get_features(struct phy_device *phydev)
> > >  {
> > > -       /* AQR113C does not correctly report 10G in PMA extended abil=
ities.
> > > -        * Build on aqr111_get_features() for 5G/2.5G and add 10G exp=
licitly.
> > > +       /* The PHY can be found via Clause 22, in which case MDIO_DEV=
S1/2
> > > +        * haven't been read. Set the MMDs needed to read the abiliti=
es.
> > >          */
> > > -       int ret;
> > > +       phydev->c45_ids.mmds_present |=3D MDIO_DEVS_PMAPMD | MDIO_DEV=
S_AN;
> > >
> > > -       ret =3D aqr111_get_features(phydev);
> > > -       if (ret)
> > > -               return ret;
> > > +       linkmode_set_bit(ETHTOOL_LINK_MODE_TP_BIT, phydev->supported)=
;
> > >
> > > -       linkmode_set_bit(ETHTOOL_LINK_MODE_10000baseT_Full_BIT,
> > > -                        phydev->supported);
> > > -
> > > -       genphy_c45_read_eee_abilities(phydev);
> > > -       return 0;
> > > +       return genphy_c45_pma_read_abilities(phydev);
> > >  }
> >
> > Original patch manually set the 2.5G/5G/10G abilites for CL22 mode,
> > now it totally relies on the PMA registers reporting 2.5G/5G/10G
> > correctly in case of C22 access for a C45 PHY.
>
> Looking at the driver, the aquantia devices do often seem to get this
> wrong. I suspect this might be down to provisioning in the firmware
> blob, and provisioning tends to be per board. So there is some risk
> here. I really wish this provisioning would go away, so we have
> consistent brokenness, but Marvell says it is necessary.
>
> > It does not bring any benefit instead it raises risk if PMA registers
> > can't report correctly in some corner cases possibly.
>
> What happens on the platforms you have? Is your provisioning broken in
> different ways?
>
"PMA registers can't report correctly in some corner cases possibly" -
This is the risk that I can think of towards this patch, but I don't
have a different board with AQR113C phy (only rrd board is tested till
now) to validate diferent platforms in different scnarios.
But as Shawn mentioned "If an AQR113C that misreports turns up, it can
be handled the same way (e.g. by adding the missing modes after the
PMA read as for the AQR105)", then it's fine to switch to this way.

Regards,
Hongmei Xu
