Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797121035;
	b=SB3gujQqTihdJlLdZj1AAXurPZiA5L4STLchvE485+XAhVz5kLFxv+zmNRlAEn3uAkxg
	 4QGFRBDoDKg0DTFjzub56wsmR0lWt0I5P+cb1SgU56mfuCYkvz3hBKTHUcGAFsmk6F08B
	 W+8D5qtYA14/v4VrAtXE2NYrFbxgXxiGMqZzJSE0YyWN7KbzpNUXd/uQEnTpmV7eVq0GA
	 C2w5MY0e8gZ0kInjcuySUKckgFZoSF++8vYSjD/+pfb/JegsNOd/tz4gPorJfupB3WZdW
	 xgeGfTJ4hS1LeWVQUonQp4goNFkTEhM5dLsORwcg1pMlbtbpMxkkDwY1TkxClonMaag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797121035;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 Received:From:In-Reply-To:References:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=1kp/zyBBwMwxKoUboxwFFVC4RHgPriD+sgJLsaZF6nM=;
	b=C59AQgqETWsn6puCeOr1ndRYvp2D+J0Q6ygaN6VdHTKAPOQk2bBPBMNmt65k/26v2Hil
	 9/at5scTgUd28mkcTPO3e7qCRsUnkM0E0dHTh0GjrVwbulCLn469ZgO1DmpaYRb4Lktxc
	 KLC1a2Pt3WzIOPfNv++PwIXaf/larDylbfjugu5BRaMUrkX14vWHtd0CqhoqPYn0kknEi
	 bF9/rQ+4ujGh2vg5yBHSwa9wBE0ZXMjZBLOYr5fGsx7zYosym222Y5MUjD2QQGd2uZ5KF
	 /3I7S0HsvmLqPnqDKCHkzCAiGUA5X8ol69YvGTyE/IPsiLYdKdOov/0b9M7bBfjq86A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fZRJpH80;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17E95606A31A
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 00:17:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17E95606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fZRJpH80
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b5f67966adso18581377b3.3
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 16:17:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797121034; cv=none;
        d=google.com; s=arc-20260327;
        b=YgX71uxvwkyadasJrfAGXhOv8Vw6JR2Fn5Ns7tSWOYQiISZtYr68W0MuY/bypI2H9c
         om9jAP8vLHA/mTcrNiA1khMSHIthClvMwg4Uef47IXqMu9f9IeD57Oto3jgo+eN6X78m
         0KJ3ip/N+ck09KTh00DCVh+nJBlxRHDUY80bAX753RcEL0EETwsqmjXFkedZ2XoiQZ9k
         nn5WiJ/s9Pn3Kfa/TuFsfBTmQgimYitcORemZSK1lYBuLo+TMDnI2xkV2VH75XkW8JI5
         m6XfXcZ7zC9lMcB8TQyd5crxZThhcZO1sV1tAYIx49pwrxncijF/RrcDZVWo7UEZpez0
         qbNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=1kp/zyBBwMwxKoUboxwFFVC4RHgPriD+sgJLsaZF6nM=;
        fh=MdFYD5YuG1iaRgxvL37aWntcQDxBJ7QWngs0hTTG3uc=;
        b=XSuL3Gf7pICWB7y7T3asjZZLPg5rkHKoOJOFy+bD/5ZxHtPEenTEzHMFl54HiLLYXA
         gC0BOqCFRUxVs0ez+boNYZ45kPhZApwLtOhw80UAN1o8wizNk5lHzkkd/dEOn1pT7uNc
         nx5z/ddcN0A1A3r62Ot0U81rNxpSoNssTBWLMExjlYcIvafI6KOYfs6LO8VBcYwNDbQz
         ib/KhAVIu2FV8FgqqRUkKCs24b6z86uA+S7H+P1F2lf4SxYE40y9TCzsPXqyc7BE3LhC
         98gnO4vWemv/Q2Zen5a4HwpYEhsYHysh/aLUeinLW7mhxEuBWR2u/vUmB9UE3euXGl2T
         glBg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797121034; x=1797725834; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1kp/zyBBwMwxKoUboxwFFVC4RHgPriD+sgJLsaZF6nM=;
        b=fZRJpH80TZMMQ/V7iFIlLpzIQpbL71if2M+dRDG+FgiQR6kukwu0NP2mGBL7V3fbRx
         ZDAQNdRW+9gAmsYDTu95IiJujlFYlhpbnrDxe4zCKcqPSHGfT3OIBaEqPvmsGu5QO9Pv
         T+Xf5dvB58Ghy97JFmSNZfe9XaOCSyafowhs7Bf69Edtb9Y0ofH7jAWJyXsvZNMeu5mf
         IRpLkN5Aq3aqLpp09/GLjgr1LCRo/FmjrkFrxfdHDFiOSqQSOIvmaKScZUbXOGy9l94T
         fgzDtnUcXbYoWqbNYS/H1w+yinNohlUYDZqhG0dduDutzS6MwK7SCPLkG6scnWaKKk9I
         +9xQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797121034; x=1797725834;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1kp/zyBBwMwxKoUboxwFFVC4RHgPriD+sgJLsaZF6nM=;
        b=QA7XJTAXjxckXEGRNNhGp6O1K9YJBilNcFH2v9AvDf9nowlDf+koERxAqKXcAlHk3e
         8Y5d2X5kNzK98XqNMXaGKYAhUm8qjEKfxiqguwsP1ChmSfxR/mrPTeD5YH8gS4hR1Pjt
         Pt29zGUZRgQciVE4v6orR/d0qaCshMLZsAbRqlbL/lVtu04sXJPPR/NWBnEHy4+35P1l
         7rIJOXtSw/5jLaSwdsqTncg8y3hn4P7KA5crKYr1JBEw+y/m2KaGU3fly0O/l4d5q/bH
         jcpT19haW2SodkJ6tpplUjLH/9EBmIrw15Zh636Jt/mE5dtAenruVRPnJrO0rpyNFyAA
         RzcQ==
X-Gm-Message-State: AB4q+uGOjDvqUS/0v1ZVr4c/PtF9gHquTm0ByIdRxyt3dXlBqzC+9Hau
	UmlhoVP/E5gclGzsqEVXuTenidJMuFZ2b2wpEodO0jL9+O/VSfTEjhAgNcNN5I3bbaFLruVIuGP
	3RQkR5Q4Zh/gSa2SnQnyDinGtwQyS2MY=
X-Gm-Gg: AZFdTZcmjNVc7u98Y100SX5aiEUDAJ2dYAJ0kBzo0eA/wzuzxcetlfir6BXCtsD3NLD
	o2M2b8QMot9lJ8XahdfPRQvQgAkrv3OPH9CI5nc66ZaeYdWCEvoTH1p6leT1NUiSaiErKKE2JWn
	kd2g2TRSe/AUJzB499k4NmDJnSxvPFswB6j15f9GoceSUBVceqlVkRk1N9L5qKkUroVb/5Xl2Pj
	tz/VODFevx1Sa4IB+8cil/WwShTMvyFK5qgkQtzPcyE+TJc3LvBWU74oNgq9AOrj81Z9Ahoclva
	8rpMa3dBQFlqWb9B2nmZE39AiXWaiTEcAAROtZfNFNMFIDwob4PDEG9/v3EXouMRLvVrjxIM7Xv
	MYpiSXaJws2EtwgkRdOy9Y1NOun+xOtYBDPhVSOntCUew9L17wcnA8v7nwoftlIEfU6UTp8XWVy
	1lNkLqAaEKmxLEXEbn3LpHYzCfzim9x62FKFgbhIam5YpSdawtwLEUDZLiY9i1+VP75V1E13PYK
	eMyPzMoUPaR2//QtZltrArG/Bw7k0rXpNVC0eGRWg==
X-Received: by 2002:a05:690c:660a:b0:8b5:6873:52c2 with SMTP id
 00721157ae682-8b77719b607mr8074557b3.0.1797121034176; Sat, 12 Dec 2026
 16:17:14 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sat, 12 Dec 2026 16:17:12 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sat, 12 Dec 2026 19:16:27 -0500
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Sat, 12 Dec 2026 19:16:09 -0500
From: dormancygrace@gmail.com
In-Reply-To: <sashiko-outbox-266085@kernel.org>
References: <20261211-mt7620-ethernet-rfc-20261208-v4-0-9c7c415f278f@gmail.com>
 <20261211-mt7620-ethernet-rfc-20261208-v4-1-9c7c415f278f@gmail.com> <sashiko-outbox-266085@kernel.org>
Date: Sat, 12 Dec 2026 16:17:12 -0800
X-Gm-Features: Aa3M54o6kNcL8xNUdq3jqwNe70V2-HyXZY4LYgPrMZWSmfrW0t74jd5Ng8n_K6I
Message-ID: <CAKb52USXPWMAUmuCUtX9d9vF-42JHQeEB5mn=z_vNMb=t8eH+A@mail.gmail.com>
Subject: Re: [PATCH RFC net-next v4 1/5] net: ethernet: mtk_eth_soc: honour
 the RX checksum feature flag
To: sashiko-reviews@lists.linux.dev
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

> Can disabling NETIF_F_RXCSUM now cause HW-LRO-coalesced TCP frames to be
> dropped when HW LRO flows are active?

I could confirm the feature mismatch in v4. The driver can keep LRO
enabled while clearing RXCSUM. The core dependency for GRO_HW does
not cover LRO.

In v5 I keep both features enabled while a rule is programmed. Without
rules, disabling RX checksumming also disables LRO. Insertion checks
the active LRO bit, and deletion still checks the capability.

I exercised the feature and rule callbacks in isolation. On MT7620A
the UDP socket received all valid test packets and none with a bad
checksum in either mode. In a separate diagnostic build, I sampled
eight descriptors with the L4-valid bit set per mode before GRO.
All eight frames had CHECKSUM_UNNECESSARY with RX checksumming on,
and none had it with RX checksumming off. This SoC has no HW LRO,
so I cannot confirm the TCP loss scenario on hardware.

Thanks,
Gleb
