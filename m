Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796961626;
	b=QlHF6iuRRLp9J1CfbUeErNwwBNk0bjK+3hAuD8KFWwOsu7WaQWsiKein9paLwREpOt9K
	 kNtaTP9b3yS9TJc6nE7itA7J3dKSWlSjvUdhsioA5XGhjVbTtcVkNPnefz09ICYmgAics
	 VTL3TpaFFEhhGvMndER9sZ0Lk6344TLsmmRksCruXy7GCQbALKHaRQarVIgR8cwl/bI2f
	 4xiGJxs/fJKsM7Rjc1/lMQkVtOVlgC7eB5yFeGoCqUIv/BSRSu8sz/UNDsJ3K9tw8YzYH
	 Cgv2o/dKti19ZLhfP3oZ6OKDcQxJmxJRHQdAizz2md3srRxIJwQkGsWFSG3JGP17Ixg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961626;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=8sjnb34UBO5gW4Hs290sP7D1fMCfbMCc9KJ1zZ6HNOo=;
	b=VJa4JJPURFt28ZxsW5gQo61xpbVI9DtDod+Pjb7+svbxtOl5DQS9ai+zhEj9xIimwMUx
	 Vgyeav+QX7ZdAyb1gvcUnrpyviFtWk7i3wyiTJjhuORlv6sBQSGEW8GvEuhXm9J+ha7Jl
	 lHT3fYTO2846uEIF9D3EGxOiuKv3CsgH/GBoAnIkWA7lCz3ojHRUpjbffR7Vtyd0ef2gd
	 O+Ev4ZJWvIe7ZijQxQcdBO3mOsb6Ty5DthKY/7b743et0T6zgGRRQA9IIKWxJmzE2daNT
	 9Lq04AldHBbK2pezH/Memf79dmPDh4vLKXo/rOq020ckUGAPZ0ANeBwYmKhflN6k84A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QcJLaFWp;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2750D606A327
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 04:00:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2750D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QcJLaFWp
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc29f6040eso1341685e9.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 20:00:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796961624; x=1797566424; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8sjnb34UBO5gW4Hs290sP7D1fMCfbMCc9KJ1zZ6HNOo=;
        b=QcJLaFWpKk7aMnIUHj2bJm7DLU5Ra4kA80t73G3oCUnukneDkFZ/nLhnsIpaAs8U35
         r8x8aUY6guxgrJsJ5H9YYCxRSVWQUxEgq8pJ7jgQoK/k08FI30NDRbu6nuOE57zSQzAu
         JeuUT4tQGpzDm3uislO4KDWU266BX/I1A+J+7OR7+NLllXtAAHMYFpYnRiHDui/2LwBk
         AISaM1y+2sfolzT+pC5nQxfbMkUZu9mwnvOQjD0DfFhuRLgRjApZ3fDfzdkqoKCpbRlE
         IOgXwsYFIwtYtQ+vQOp83/IuiMgod10mm3op+sLipPF+LAOVXo+2ZuuxmWhAwCAbuuxH
         p7/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796961624; x=1797566424;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8sjnb34UBO5gW4Hs290sP7D1fMCfbMCc9KJ1zZ6HNOo=;
        b=jMMwN4ayK61OU3OjrAP9XYOjF4tQ7DSLbEDWasN1jk+Z/ZJoqES1SJG93EtHfFXX8c
         JqOqH7WlGfpnq6Qz9DXwAJy7dfANaxeXjg8OLMbOxtNprohBCzpEzemd1ELeEX9m7UMf
         bchD5ngYhOQIQCGBq31GsKJoEnTBw8/sr3keOlM+njs1OsVbIKi70L3REezO5bTrzXIj
         pfwHciQmtiBwks85OCGY2h02HwSodMcGsTiO2YbxVlkDCAUqLGrXgtpYbD/hfu2E7BLV
         jO/b5ETFyTigugGxlaa2HAwBDjOxtqCCMAKY9Yk7kPLDsgt8epIC2HSL5DIhbH1NMa4A
         eGPg==
X-Gm-Message-State: APuU4Z9S9JoBXv2ROKEl4KOGpjgJ00GgconKoxEb71T4hI7Cfnn9h6w2
	Xuenpn/USlflT/lIYUXWNjJC3cGaRUuEwBuHLGlXz7kdN1htNtJhDiSt
X-Gm-Gg: AZFdTZcCZqtvrKtjDZy24kBB1GjE40WnCNvqS/Hs5Bqy+IBi5Z9PBkcm62j4I91tb6I
	qqNpAjqrQc3jollghZS5Wb9VnfSU5fOLlnvI1wH/bXZoZrgXqDsQswi3OL11eWKfn/E1VDXKMV3
	UnSgP5Meapbj6w/ydA52qBkMK7+brfdMfg6+qh9bqWh0wgjDJOeAjIAUgi7vEUGxoJ8T5MxhMo6
	ZLewiZZSd6x5CcYP3x3umoj4TH7DOK4UczNS8xvimrDfFuQ9lCTrIOul/08eLUVO95cHtGyuh8h
	Jl17eyNwkdZRt0ytfxHRBMC3DVoqQtvOhilJjZiYKnAyR0A9iOYGye+R4FmYhFCs9iDa/Em6fZo
	ZQO3Kolfmrt4FAbZuowNBdzUzrWps4eu/BtkFjNtJSQBHc8764q72lny1r9+Wb17acqXJ+b0zpT
	HbHiDWz3U3ulnXhfUhbVRr3tuUsHd5zcSkctXI8dSfuUGOzqyvs/fNAWuJoSj6vKe5UVIr8M+fW
	LLRQt6pr8oSUw63i7yQiUvkuCVY7um7KUAM1Jrrqhwo9of6DwNYzHZNoQsxqgoatZWvL97W0t6G
	HzBfDTem2vZ4IJzTlS+W7xgiuPbr7QBZwLg=
X-Received: by 2002:a05:600d:15:b0:4a1:d459:db4b with SMTP id 5b1f17b1804b1-4bc27a2d84cmr20784825e9.24.1796961624126;
        Thu, 10 Dec 2026 20:00:24 -0800 (PST)
Received: from smtpclient.apple ([45.128.223.51])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7824d4sm14958235e9.7.2026.12.10.20.00.19
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 10 Dec 2026 20:00:23 -0800 (PST)
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.600.51.1.1\))
Subject: Re: [PATCH net v6 2/2] net/sched: cbs: use atomic64_t for idleslope
 and sendslope
From: Jack Wang <163wangjack@gmail.com>
In-Reply-To: <axlx_D-Hr_k-mtzW@ashevche-desk.local>
Date: Fri, 11 Dec 2026 11:58:21 +0800
Cc: netdev@vger.kernel.org,
 "David S. Miller" <davem@davemloft.net>,
 David Laight <david.laight.linux@gmail.com>,
 Eric Dumazet <edumazet@google.com>,
 Elena Salomatkina <esalomatkina@ispras.ru>,
 Simon Horman <horms@kernel.org>,
 Jesus Sanchez-Palencia <jesus.sanchez-palencia@intel.com>,
 Jamal Hadi Salim <jhs@mojatatu.com>,
 Jiri Pirko <jiri@resnulli.us>,
 Jakub Kicinski <kuba@kernel.org>,
 linux-kernel@vger.kernel.org,
 Paolo Abeni <pabeni@redhat.com>,
 Victor Nogueira <victor@mojatatu.com>,
 Vinicius Costa Gomes <vinicius.gomes@intel.com>
Content-Transfer-Encoding: quoted-printable
Message-Id: <5414C419-E4AA-4623-8F84-86E26EF7B005@gmail.com>
References: <20261209121301.66308-1-163wangjack@gmail.com>
 <20261209121301.66308-3-163wangjack@gmail.com>
 <axlx_D-Hr_k-mtzW@ashevche-desk.local>
To: andriy.shevchenko@linux.intel.com
X-Mailer: Apple Mail (2.3864.600.51.1.1)

On Wed, 9 Dec 2026 17:21:32 +0200, Andy Shevchenko wrote:
> Not sure we need this detail in the commit message, the lore archive
> will keep it anyway even if it's in the comment block of the patch
> email.
Got it, next time I'll keep it in the cover letter.

> Is it very strict requirement to do this kind of indentation?
> One line reads better
>=20
> 		credits =3D q->credits + timediff_to_credits(now - =
q->last, idleslope);
>=20
> (yes, I know that it's slightly longer than 80).
Yep, one line reads better. I just wrapped it to stay within the =
80-column limit.

Thanks,
JW
