Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798018576;
	b=aH8ZlGDSPMiGcg4VjFUcIhBbvqCq7+tnEP2iEp9W9X/+Olqztt+sr3EnvJ1ZWz2JTImW
	 opUl9vlanN3aAmVHz9ownJz57zcVp4W4MpSQ9GbBz0vLoSNarftvft5DHj1t9wfIIMGdl
	 uej03r+TUklcO9b/ncw+zohlbTdwdE5HsZybHZh3onojKHgGnmmjd3teIvv0pKYZtCFjT
	 yau3nN8Ju/zf/JlL2uyOKc9WwaskIkpmNYfhzFUkduumrNZrEz0TrGpbTeJoFDEB4UWpD
	 tl6Ns+MpE/GAPGXbqJQHOPxdDbocVG3n/mC0AiomGXqb7OSrRejtK/dRnp8POl6p/yA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798018576;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:In-Reply-To:References:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=70R5j2VNBSxDOpr8uexIzrirSlISwB7LUaWdXrsOILo=;
	b=qyQUZQYHAh+okTfzgxWIJP9lxliWg9r3aTRPnOOO6NKykLxQGzuqCbPcmX+LiP1RJrCV
	 sKUjGX1I7Q/+COs1hLsllA8Js/6ueijNvUr8XW69uASpvzRe4asMl0pBhPIxlypcz+HnQ
	 yj6FWrjlIjcHwRtJMtZfgYYesLffT1elF+t+aP8R1Q7nZWf/L/JQIUvasZiEL3kBrSCqb
	 nWpXn6NThwv83vWWhk8L27JmkohhrA/LrfoFaUTqFAbufw4J+Jbt24XAHtOs+cUFTKLZa
	 l0L/BorKaAj4eyUC4i29QA4SxakeTmxhA/7iYNbVu1qeZzZJa576EA6MUmbB7rXemag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jkHcIPqo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C13A7606A33B
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 09:36:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C13A7606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jkHcIPqo
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-681efff3512so1456952d50.1
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 01:36:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798018575; cv=none;
        d=google.com; s=arc-20260327;
        b=HUV6aqKqpJH7vfXPI31/PnLQ7v5Cyi6MiS97MYDpBsOD7UzeY8GAoZ7Ln4f21/QAjk
         nISX76ke8BsLqC61nVStul5jJ7VfXOIt5VFW3mJdK4Fv4x0CJ5qi5CiPT63qwDvYTdZA
         n45aYr6LwD+CgS7nllo06eaj2TTj89CJDb3wmqJZRO1IaTLO939JXDr3vXOb/M4h623z
         5RMRCjiPzb8p7i/54MtGtr4yCc7a7lDVfpL+eEDJhKz3uAs6j30EwqIPVI0yspX9aFh7
         ytXivoZwRGcc4zkDCGc9gnP7HsSiULHruK4UK8QNuHCzdUKhFsTt89aEgn7OkHRzZAwc
         I+8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=70R5j2VNBSxDOpr8uexIzrirSlISwB7LUaWdXrsOILo=;
        fh=4HUiEqvuL5oA93Rhtm3dpg09tiLKwlEUrRyIuEmC6gs=;
        b=jlYI5K7BQcUEgYbx72YBq5/Y4/czTgs+MXogXzdvZQGnaQwKWWEPnR4wFCtaNemyWN
         ELqy1hou4wKJM/w83UI7e+CMp/U9MeANOGji1o97twD+fyUpxgOCPhkfhHXMWDon0FXx
         O0ASspeEaQFBtDUeQBfOv8rPKVffzJ8HLfk8RZprm9dBTZwmGdsSgaH8drNn/VTSpRBa
         WZlfB+F7VRxCwJgMQgs6igGU5VdEQuJWEbeQCVEJpmEb9uyeOT310h4GdLyb+mrtJb9L
         p3BnMDhy5yZU6GQaK9BSa9meSLZr+a+IGQ9ZOoVtwev1FlOqpS4q/94ky4n54VokXNLj
         LXIg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798018575; x=1798623375; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=70R5j2VNBSxDOpr8uexIzrirSlISwB7LUaWdXrsOILo=;
        b=jkHcIPqoBu4b9uDZdp54x40SkM1EUiUZwYKwFY6OaOJAqqb2fwC+knEasJTeHRrk7B
         Y/vgxvNDaRCVAs1tAHqceSfMvZ2J6smDKeD+n0qPRaXbF2vNapLiwpUDO+kUXj6NTEb3
         cqhETLWr0bF5Hd6DXd3B9pd+NOuUitJb/gcdyYL98f95D3aD04bbucPoXzL3OlT8tis0
         RMZ1ZqKgFOiFG8VYratrdPmd+IzsH7vDFuW2/fNEuM0sUU2Bso3ad8mG4UALRBPWOYah
         0r3aIo8v9EwghPH2DbHSrizXm6b7crQLIEmUdDqN2BN/rd88ClrnPm/54LYtFttOdSm7
         zX0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798018575; x=1798623375;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=70R5j2VNBSxDOpr8uexIzrirSlISwB7LUaWdXrsOILo=;
        b=1DlTVM2fNyVGsb46IO3zD1Mo5B++HBtDvUNFzRstZ9BGf7rfQuSATCqzWYLzizXlU7
         /UKGazpWDwX4kZ+6IKsa2VZ6TTXoVcjq3A8gTfDx+6j5S6vLzlY9lvFU7aQMhOPxNFsd
         ts4fmZNyXzb9LA3D9xngJtpzhmJU5pBgSllRgBdbSqW/uK+T75hPYZbgaajAnr+1AGth
         D3BzsaUP97pn682X1DZUelQBlNZKp0pR23K9UWkB3eQKwY68bJuYciCg1DHpdw+NRRPd
         lOVW4a9/RmqFZuJa1g/WQR7j82CZURm+N3QaalWANIFpQSICejukVjtcWM0xQG/t+Kbr
         b2+g==
X-Forwarded-Encrypted: i=1; AL+hErHk71xspuxd2Yjo0REgG9nEEDhza3jtUuZYUFCaPrP1QF0OseJaE54R3m019qUzLTtodq5CIKk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHlHNVzKolBW/fMWYuInBr17w+NiHsphxmlePMsRr7varNbiqGu
	5Lc5LwxpRTcf5zv0cjZSbIvJsU/i8I/RgYXuAlK2WDPxdIcXQEdmEBPXiNcjdhFau5K2UqpivXi
	11PpVoyXFpz5kFvJ1GXPpqgkVrN0P6Z4=
X-Gm-Gg: AZFdTZer1xaWiqV6P/hc2pzbw2xGQnBGkX/6SQIAyctgaUqIOnjc+WNdP23d8vkcbpP
	NnUW070MzC7F6TyvmnkyxZno3RuNk7JinoQ+Ci1+7Qi1PJNXGh9b25GwbYBd80pF7JB5EgDFTLU
	RsVTJt+kyzvKRhQUw84VGYxWAftJnYR2O9XRPL2qCadkyNn38qqXNRxaQ78/jH4oDGhiHYZM3nk
	6HWRETMcgz7UH7IiypkQZwnofHG+TJrMfC/E9LjyzO0QtOw8rz4a7xNf7/zwbEujX3XwnOyGM/a
	FpDW0MR9sY8ZR4MsNiXndTqZQ99ZGMspCq+x/rcl658f/JthvYtoHpktE2gR/K6khm+iR90dn1U
	l7z5HN5GgYm3+6se6V7WrApGwTXvO60/OVqoJ1wh887IAYJ3HHdIpb3WSpVjl9z6esnnKBpeT2t
	6R8ejWVCvxVCLIm6M5BhEutid4oCpomuiwggCr8ToPojXMf+qCwAe9KBSe2poJL5FoP5+0lh44P
	XUV/kQ9TYwdiNRFRXAmcP4N5nz9cUKzXdUyM3r1JA==
X-Received: by 2002:a05:690e:1408:b0:681:ef45:b312 with SMTP id
 956f58d0204a3-6820eb5ee8emr1589971d50.38.1798018574594; Wed, 23 Dec 2026
 01:36:14 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 23 Dec 2026 04:36:14 -0500
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <179801612757.3287.5526043399293969789@kernel.org>
References: <20261223-mtk-ppe-fixes-v1-0-a77496249fd8@gmail.com> <179801612757.3287.5526043399293969789@kernel.org>
From: Gleb Pesin <dormancygrace@gmail.com>
Date: Wed, 23 Dec 2026 04:36:14 -0500
X-Gm-Features: Aa3M54pIDPJP4o0qTNH2vaWbX0o7qSp9z7a61t3CdYqXg6h3wsB40frI50RwKN4
Message-ID: <CAKb52USZtcRc-BPcrcpgWA2FFJCMGnjmv56fcq_QLu8dQt0AMg@mail.gmail.com>
Subject: Re: [PATCH net 0/3] net: ethernet: mtk_eth_soc: balance PPE resource lifetimes
To: netdev-bot+sinfo@kernel.org
Cc: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Pablo Neira Ayuso <pablo@netfilter.org>, Elad Yifee <eladwf@gmail.com>, netdev@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

Hi,

These findings came from LLM-assisted source-code review while preparing
the MT7620 PPE work. I have now compared two WE826-T2 RAM kernels with
the same test-only trace points for hash bucket allocation and release,
first with the three resource fixes reverted, then with them restored.

Without the fixes, both driver removal/rebind cycles left ppe0 in
debugfs and logged a duplicate directory on rebind. In each cycle
neither the old L2 bucket nor the cookie bucket was freed. With the
fixes, each was freed once during removal, ppe0 disappeared, and both
rebinds succeeded without the debugfs error. Network traffic resumed
in both kernels. This tests single-PPE cleanup, not multiple PPEs or
the total amount of leaked memory.

I also found that the allocation-failure rationale for patch 1/3 is
incorrect on the current kernel. Since 2d22ecf6db1c
("lib/rhashtable: guarantee initial hashtable allocation"),
rhashtable_init() retries initial allocation with __GFP_NOFAIL.
Its parameter checks cannot fail for mtk_flow_l2_ht_params as defined.
I will drop patch 1 from the next revision.

I will include the discovery method and the test scope in that revision.

Best regards,
Gleb


On Wed, 23 Dec 2026 08:55:27 +0000, netdev-bot+sinfo@kernel.org wrote:
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
>
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.
