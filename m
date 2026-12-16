Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797440079;
	b=ttZ0lxS0AHUTjIxqfT4D2kJeE7MminTjJ5IMztW82WIcbSHlk7Y1vgLEf93kvI1crIYH
	 ol9oMaFTMw97WMmDoXFuwOgOElPlLdQ6N5NylxGOvIHeB9YvfqdelGRksQ3Vy0yep7Jae
	 yGyyjmgFDx6JDYTMz/d1isZ61GQv14R+a6r2ZphlLooUfsTUU4slwMDPv9DZhIEXCOHz9
	 05dhu3cv3J0D7irxUtQ0Bdl0PLw5TAYpC5aJuFD8BhTs6y8W82HlbZu/t76U4POIgNpzF
	 X3Ze37a5Cjnvpr27R8yDxsoCw/k1u6H/E8Cc04EOCbOx/5Y5NabjsZcgjbrpLnPdZoA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440079;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version;
	bh=777noIlstyWrLj/+fb/UhjeTs2cTtJLL8LKD+cOVyeY=;
	b=KJk+r5Q92HbiKlWx2XTfUw7Rst85OyxR0yVL79FZVSUKiqDuk5s02WlKqU/d5ZY37i0Y
	 NbvQcddu0MHDBKnMrC7O9WY6P15KZtKlDekhW/KoFb7j4yf6xz2hw97/1AyeHeKuDAKjQ
	 D0ECUXweqosNa178cTjczDGh6eWX/Z/lhrjFK0jEidvSuFbhBVPdq/tt8bDydqD8v4jVj
	 zUg7KxIbOV0Do24rIpAQ1NKztp+Q7A2VSCwjD25NqNUx5Y4tGZVzYRtbddz6JChI+crxz
	 TvAxngi7FOdB8vd1WhT1nipYZIAOvplcBHFNR4fJ3ceRwC3TOAwD93kFCufCMGHiq6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=MhGo+Opx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BD47606A320
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 16:54:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BD47606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=MhGo+Opx
Received: from pps.filterd (m0044010.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFn3l2455168
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 08:54:38 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=777noIlstyW
	rLj/+fb/UhjeTs2cTtJLL8LKD+cOVyeY=; b=MhGo+Opx29sA//UIcrfbNczXOi4
	XGA5ks+i25xd148HJKrBxbyDvHlfn0+boJHpPVZ9aaMV9SEJohqOIayH6o3oCK5H
	6daVHMT8b/RaFLkA+jeQ1RpCebVpsQOOJDhIGFkxn2keydWt8JQuwazbK/Hmhz9c
	ARdMDclBO37jyVC9Rs8ZV9kAKUheaIK42cNVtrxrSvwv4XZO7Z65/tDvExHbTAi6
	MxKLs6+p/X9ErpccvpBmLhYC3debTvFxiMt2p1bNRoffatTDU1tnggmGtxazLfg8
	VKZdZubbJzD7yUehtm0NEc7FT5SWJTuteqmgnZJkh+kFEkF4TgVfVCji/xQ==
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jkh83cf56-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 08:54:38 -0800 (PST)
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-864cf42b571so1648556a34.2
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 08:54:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797440077; cv=none;
        d=google.com; s=arc-20260327;
        b=gZnoX6BI1+JnACB8ZpEJY/aVvc7CY4K9toFAEOI5nh32H6uS8+i+2Yws2DsFjHag40
         XRmSH+iWvbIgbXAUnA8B9aEDdLj8AQ9WOEWexaD6k3POmF0QFk2uVaC9b2gNcywKKxaU
         cECqw6qQOPkgrx2jLFIeokrbuXy88YdXsbYSzbbIQIXV14MMYU1JaiInfLTpUfYbyqZH
         fd0au+fsWS3L4y63afYpJ4DONf8cCoXXaMoDV+ExyNciV7AtYQNH9jyV6eDcXfHwN4hB
         CzACwLMuU/YzCH1hXOz+Vi5s29lV2RJfAkjSvb2ZPh/tjyd8B0/HxeZPg7YL2wB1XmHZ
         2dSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=777noIlstyWrLj/+fb/UhjeTs2cTtJLL8LKD+cOVyeY=;
        fh=7aegUWzLiQ4bi8kzO7Sb15vtUcQjxdN0sZoHN8N5piY=;
        b=Ea24AOhO228UoSYXdCwRonSWZs8uIWMzTqtXGXSSlCX9ACF9MZOlKdYeocH3T4WfjJ
         E0bpENT/XVu93xwSL53xK0ZqYoMCPjnae8Ol6MpQi3VGACIf91TPiRejtfKd4CTYS5O9
         DA5ChWlg67IQaCt8BLhBs33hAtxd+miKV0SE6/mas89xw07uoCHFJSGlrZSb7jLu1bPO
         /pzAhY2XXfjnQBYkDI7dRVkCsRGWiyB91dF8N/YV4PSdY+juHUO0r6zA3Zzd2smGjGCH
         zf3mp851dtcLDwVB78x2fPRsSTyD+KE1urXAuXVntx58qHVGnlPwDYhg/yyYN0VnZZ2D
         pUgA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797440077; x=1798044877;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=777noIlstyWrLj/+fb/UhjeTs2cTtJLL8LKD+cOVyeY=;
        b=cDsANi5hZqVyoPNvMgVdqTLwSThXTCbbmPQYRkT8KdRQ6Ksfd4elr0cpWhQh97Jjs9
         BmM2lFYFkcerehbZ/Iq3xherI2TomlBf8PmCS0hnklCwkTCh+jDLZJLtLhFnjHJx/BbJ
         cv4ZOI0EVP+WIDwl/mf5Ta7FB6KrLa/T8Bq+4FvbGm60/XOjBzmOE7XkxqvWrBkOEu/9
         zm9vEx4EMyFzdAY//Nsb3+bBQwp/lfJp4sG2dyEY3rbAptBsMKBIyYkT4zsn/3l8haoX
         wIxIYJwUcW+VmFSNUnIy3uSe1rVHNOBUJo1ryj70MX/v9fbmpJmxslGEmq2YY1/BmiTr
         D5aw==
X-Forwarded-Encrypted: i=1; AL+hErGeMQVw51JZtRHGMkvLh4kb2M7RQkwzWknv+SjEUoknFGfVRmqJ9U7GGnjHOBHXoPA9ZmoDKa8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGk9ucFqrBPqwMsgivIfYZF6eGgbwHyoTV2ylFKiG+yXMl1OB4O
	vpUDybIRxa1ca+i3Zeutyt+61FjuOootu6b0s6RA8wljE5JT3jEF7aeQL5e5qvnKB1LhB/Hui43
	Ae+5vLq/2PfXxOkG87Uj/5dFIecvsBY6tt3vHLEhmZ8/CA4Xub4BLDz88lrT490hYnRredGkpPi
	sAPWXiFRHE3SBVamwuLxcoLPK7aG5nSv8=
X-Gm-Gg: AZFdTZdtbpTb5l7d5BA+I8V9RFXtNXazgLFhdIFwAfkE5cpsdfaoLWDxjrz/4ZAfcBD
	AE801yuFdylypzcGm/jYsSjSwNX2Ny4FBGEeGXKgbkEUjC49GCFutPLPCdNBB6NqJEEzjPJx4ly
	HQi+4mJSlvYbnlI8QuA0onRWYRFEEdEBqtdAg2R/XwpiOb8zpss/Eftg2821YGm7hJ
X-Received: by 2002:a05:6820:81cb:b0:71e:105:c5d1 with SMTP id 006d021491bc7-71f65c654f3mr2473370eaf.20.1797440077197;
        Wed, 16 Dec 2026 08:54:37 -0800 (PST)
X-Received: by 2002:a05:6820:81cb:b0:71e:105:c5d1 with SMTP id
 006d021491bc7-71f65c654f3mr2473344eaf.20.1797440076613; Wed, 16 Dec 2026
 08:54:36 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216105015.599270-1-maxime.chevallier@bootlin.com> <20261216105015.599270-6-maxime.chevallier@bootlin.com>
In-Reply-To: <20261216105015.599270-6-maxime.chevallier@bootlin.com>
From: Alexander Duyck <alexanderduyck@meta.com>
Date: Wed, 16 Dec 2026 08:54:23 -0800
X-Gm-Features: Aa3M54qUYEtxz1dyzkGlqY1uXX1yZ9lXmuRqFzgtN38F4cSSorwfGVQdV7-979s
Message-ID: <CAOqJK24cptA5B499F1mdR23Fzn=XDoJty0ZKj_Y3+HD0pDF54w@mail.gmail.com>
Subject: Re: [PATCH net-next 5/5] eth: fbnic: Let phylink manage the carrier state
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: theo.lebrun@bootlin.com, Andrew Lunn <andrew+netdev@lunn.ch>,
        Conor Dooley <conor.dooley@microchip.com>, davem@davemloft.net,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Madalin Bucur <madalin.bucur@nxp.com>,
        Marcin Wojtas <marcin.s.wojtas@gmail.com>,
        Alexander Duyck <alexanderduyck@fb.com>,
        Vladimir Oltean <olteanv@gmail.com>,
        Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
        Russell King <linux@armlinux.org.uk>, kernel-team@meta.com,
        Stanislav Fomichev <sdf.kernel@gmail.com>,
        Bobby Eshleman <bobbyeshleman@meta.com>, bjorn@kernel.org,
        Dimitri Daskalakis <dimitri.daskalakis1@gmail.com>,
        Daniel Zahka <daniel.zahka@gmail.com>, thomas.petazzoni@bootlin.com,
        alexis.lothore@bootlin.com, netdev@vger.kernel.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Authority-Analysis: v=2.4 cv=fe04WEQF c=1 sm=1 tr=0 ts=6b22c24e cx=c_pps
 a=7uPEO8VhqeOX8vTJ3z8K6Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=8elwO82fXORLTBIkMd32:22
 a=FOH2dFAWAAAA:8 a=XEPc4lkE2VkMmlgcgYAA:9 a=QEXdDO2ut3YA:10
 a=EXS-LbY8YePsIyqnH6vw:22
X-Proofpoint-ORIG-GUID: X0h56hcffR1qar7mSrYO2z6dQSFWHjaL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2NyBTYWx0ZWRfX5wEdPjervYOV
 SFbZUlZb494uEAIThqV/AWlA0rFKJN96Ag/at9KDnGvgjmosTVqsHTAVEdzbjBHTvAdB8SSv/tJ
 LItCaIGoR/x/v9+VTPijHkltZyUPl2rocg2yF21idP3e2W+2EVG+GOqPu115voa49B6ItcHp1FE
 1LO5fSqpXJYVXGhUxw3gAUdPnQK5lGszEe5Xc3SPugzmmFvKGdEuX2ohuUwd0pOmIMqasuKZwHl
 EFcFxzlL43fTmMBdJ8PZhc0OdUzMCRU7593rrhS2PVPl5cxjur8bDSrhpnNh/e0Muyr11ckPXhC
 S+me9BaV99AD2T8TqRMGdn5djbc+3s8enb0YgHfVJHcwXs4jldA4NNtvWNUpCqQT96D9hPCGXnw
 zNL7YQmxKxd/mmmHNUuo25IZeSrUF71N5ges+21b1by1syMkMRVQL955zcwliEyAVl7LhfWcyTX
 PZq65EDgd5UpMZDslMg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2NyBTYWx0ZWRfX89ZPpy10CAQp
 AY3LFq1Dufd5tSopgwvwiw+yA8iaZieBs07vJfcEcnDawUKEHKVMcYq9oX1E1slrXsmj7LzTB/i
 TW5gC54staytAlrlVOep47SN/45irOk=
X-Proofpoint-GUID: X0h56hcffR1qar7mSrYO2z6dQSFWHjaL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01

On Wed, 16 Dec 2026 11:50:14 +0100, Maxime Chevallier wrote:
> Fbnic sets the carrier off manually right before calling
> phylink_create(), which also does it. Let phylink handle it, this
> shouldn't have a visible effect.

[...]

> - netif_carrier_off(netdev);
> -
>   netif_tx_stop_all_queues(netdev);
>
>   if (fbnic_phylink_create(netdev)) {

LGTM.

Reviewed-by: Alexander Duyck <alexanderduyck@fb.com>
