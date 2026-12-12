Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797110613;
	b=raUXrmFHIyZ3QGYINhSLR8SpwxVQ7/95cuLZy9V3pTptuGP/+1aahbzEZFi2kK3I3Nuj
	 jzPMdnnuaCZtTkTVWvpFMBZkrQjkAQjJmpSWJh2SBxLTfioZjY6ALlIyf9hNYvW6ivTOT
	 HyIiT5P6MVE4GsWIrY/lHWQCJMlhNjBNEK5obd0UMpvSsQOEA0InAEPdgrPPf7RWPvcdq
	 0RdfU8f3AOV4FT491RsXVHkTaGC/jiGHaliP1mwWMnfdkbG6yrUD5ccVJrOAERrCWUVzh
	 I3pSi64WASrcu/a1MDBlGVoC6NujS/5KtAye/eltbrFcbFfa269ts+2ep3JFzhvpiMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797110613;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=ciVoyslhY+iQD8yvhT7kwENTOyZMbxfmddKrvIVS47k=;
	b=hPLek8uf3uALNBhn5TKr6SZoGKnpBEXN90sUYFuerkYoTGixQkjNu/U+lSt42uPnRhrG
	 IQ0vroQkrEfxzSNibo/1i3ZDs9kQK9cgy6MGABkfrXetFfiVmwGgCnA+EYn7AqOcg9CxQ
	 ab36DeQ6pFVMmttJrTZ9/zw2Wf4s7v3z/s5d8dIbp/XLlbBz9uW0UiF6flAmrIBsR0hjf
	 bp/Op9sChe3gEJCF7kemB0ywe7d5oIzdYFnnhSrKzkLZhdaiZpWjMjepeVPODg7g3oA30
	 AFe0Ct/zpK/4vc6EKhx+w+LXCFqL7LwIR1LyG904h9MQKMY2R34Cgm/6vWSXmH/rlMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rCiqNyXe;
	arc=none smtp.remote-ip=209.85.221.175
Received: from mail-vk1-f175.google.com (mail-vk1-f175.google.com [209.85.221.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2E9B606A31A
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 21:23:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2E9B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rCiqNyXe
Received: by mail-vk1-f175.google.com with SMTP id 71dfb90a1353d-5ea969fafeeso620853e0c.0
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 13:23:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797110612; x=1797715412; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ciVoyslhY+iQD8yvhT7kwENTOyZMbxfmddKrvIVS47k=;
        b=rCiqNyXeMP7O1Wl8czVVIoKvTFQWAgMTCYnuEJqWpoOpRMlaXC6+PsPVuMxYq05jF0
         BByp7BLTUg0OqcLFL0FmR1ttOd5TPF1B3y1/2jnROAtSqz+eq8dBDPjMu5g0P8v5n239
         7l2tBSyE1SFiXbkGv7BcqAK68HFfUspZwAsSm16/7bvCMXed0yoUnUETSShNVA3di6kk
         olA6HvLOzXw9Pd676Kz1mtIwvVpWCbsi2jhnlvBNWJgfKg4Xr/MD73rDMZqEro2LmvSc
         Ml+hH2u1alACChB7q5D9CvM9q9UDg+VOJbAoj4JezRe+lgC7cX8e/M360ORrhH8LZJhx
         0+kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797110612; x=1797715412;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ciVoyslhY+iQD8yvhT7kwENTOyZMbxfmddKrvIVS47k=;
        b=IRMVORLqHa/dFTiepKTWl4VD5VbsbltYxYXZRfp9miQNuqDeuGxL8Tc2MRGaIjBR4e
         cxN1cu7sRzs6+j4Ftp9dar3Cx0DYuNW0ssh3pXBxePgEO9PuOtNoqEOKba11ohcgoIpY
         X8R7giJEY4sBHtAewyKQ8M4oZ5dT+LpF2LiN46hPO+droQ9wcYRFCNjzYbkaaJYFBxpq
         4TALroj2OQVhZm/PVPB/5QVXZMC//eaqCEuhiXK5C2Am1esPaViK4ZqqG+F33/zLS5/B
         9FC8a8NmyRdmAJpmav78wo1xCkQ8piIcEc65Nrj4VVCmVYBXE+aLDJ6/P11ZkmGzWsxp
         qVyg==
X-Forwarded-Encrypted: i=1; AL+hErHeLSxSPtfMhWbElddW5ixaujlq/AiNxsU/xqWqgDEmaO+Z48sJNP0Ov50Eax8gTYCSBBZSnZg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHm4JeXAzdZu7AMrbarQKQmcM7SLgqoGFnlpR4T3y+Dwj5Q67qE
	1ZYVclBNdEJomKVgK0sN3XoV4ZQfSI2SNPhncSIQxBrwB8gXMvTy5rfo
X-Gm-Gg: AZFdTZfDb0Z17rNQlr+/21TlN8sYuv17AntZReLgGOkbhKDCLf96FNk06ID8G/H/NL6
	gOu6eX6e1prxoKNPZ0ThEM+IA8S4GciKlX9ggsYXHGJiAexZ4vT3BCcHfUKfh80C9l3qJm9d810
	qFH0EDxB9z8HbbMXSDmrjrN2AlT9QrMv2aBG5BKtGFYCkW/S+AQfYNRGvjcAv3/oJ8+roA8sCvp
	RiXEkaiCXKTkKDWYeNAMrwcwrH5ebs5AtyZ2ugz49pI8r8CNurXHM2pfDWXs5movpEFeKfGJWb8
	EnzoReloag3QRQYmVgzB4HtHxQhmWWNhuH0WhbiBJ5Cgy0Nu3+1kNXvfPhGQ4VlBhuVfKIrZ7/T
	IT+YcS+R8FssHGmowiZC6/sfh9N8u472UeYX/CD9iVR2oVJHXKgvbKpZFhBLzbGmgyTvd0gHbZD
	+nrwUCSKiz8zDyWgS5J7upi5IhnDBtGYjpC3m1XSf21rfwIpEddEvNl7puuLOS//vJHXf+S0V4S
	OZ7LyOHEZZbE6wkThVpLorrA9PI2DCkWUlwRU6+csrG3T4VnQJSiXQRT99O2xVS3h8ybboTcLPx
	6QAwkAz1Fwyl3TVuIoUNueQnS2r5mLZIztyKs1IoZIyoBp1ivCOkPOMe+0gS2BWqPde1wYrlTZj
	/37lTZeCHw0lqq6WjudDzF4wDKzhAovO4zQ==
X-Received: by 2002:a05:6122:3d13:b0:5ea:db3c:4a3f with SMTP id 71dfb90a1353d-5f17ea2cbe5mr2050931e0c.2.1797110610735;
        Sat, 12 Dec 2026 13:23:30 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f17df326eesm841556e0c.4.2026.12.12.13.23.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 13:23:29 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sat, 12 Dec 2026 13:23:25 -0800
Message-Id: <DNJ2JIZMMP5E.1HS37R8WKPWRD@gmail.com>
Cc: "Daniel Borkmann" <daniel@iogearbox.net>, "Jakub Kicinski"
 <kuba@kernel.org>, "Jesper Dangaard Brouer" <hawk@kernel.org>, "Stanislav
 Fomichev" <sdf@fomichev.me>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>,
 "Mykola Lysenko" <mykolal@meta.com>, "Willem de Bruijn"
 <willemb@google.com>, "Paolo Abeni" <pabeni@redhat.com>,
 <netdev@vger.kernel.org>
Subject: Re: [PATCH bpf-next 02/15] net: track XDP activity through the
 installed program
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Nikolay Aleksandrov" <razor@blackwall.org>, <bpf@vger.kernel.org>
X-Mailer: aerc 0.22.0
References: <20261211123044.4037985-1-razor@blackwall.org>
 <20261211123044.4037985-3-razor@blackwall.org>
 <DNI7Q9JEWZ0N.2N99E4SQKRC0C@gmail.com>
 <d531f323-f2b3-4f7a-8fc8-579b433bb745@blackwall.org>
 <ae4fe65c-5c7f-4165-934a-93243ed16d7b@blackwall.org>
 <DNIXKCSQJXEM.289WHLVGSEZWD@gmail.com>
 <37fb0dbb-a3f3-48d5-94fe-3359ab88acbf@blackwall.org>
In-Reply-To: <37fb0dbb-a3f3-48d5-94fe-3359ab88acbf@blackwall.org>

On Sat Dec 12, 2026 at 12:53 PM PST, Nikolay Aleksandrov wrote:
> On 12/12/2026 19:29, Alexei Starovoitov wrote:
>> On Sat, Dec 12, 2026 at 05:05 AM Nikolay Aleksandrov <razor@blackwall.or=
g> wrote:
>>> The series conflicts textually with Jakub's XDP propagate changes in ne=
t-next
>>> (63e4bfec2cd7, 390095fe5405, f564749b3b26), 1 hunk in net/core/dev.c.
>>> bpf-next will only see those commits after 7.5-rc1. I can rebase after =
rc1, or
>>> the conflict can be resolved at merge time (to resolve: take net-next's=
 side
>>> and replace the static dev_xdp_install signature after dev_xdp_prog_id =
with
>>> the 2 line int dev_xdp_validate signature from this set).
>>=20
>> after rc1 would mean that it will go into another merge window.
>
> Right
>
>> Explain the conflict? If it's minor and we get netdev acks,
>> we can carry it in bpf-next and ask Linus to resolve it during merge
>> window.
>
> IMO it's minor and pretty easy to resolve in net/core/dev.c against
> 63e4bfec2cd7 ("net: move dev_xdp_set_link() and dev_xdp_set_prog() up").
> that commit moves the two helpers from just above dev_xdp_install whose
> signature this set changes (it becomes the non-static dev_xdp_validate),
> so the hunks overlap.

Well, can you just move them to a different spot, so they don't overlap?
