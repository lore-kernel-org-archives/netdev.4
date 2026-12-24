Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798112191;
	b=V7wKEajtEwsQFFQbDyiVy4lykqr0K9H4NPCb9qcQj3TXzmQuV2/LDXAs8M++ENVX9ii9
	 gv6dyw+PJu1FHWs2bqc5Z2aW+r9XZnzdtG2L7PMFD2PoQPiAw+8vKFa/aeRcZj7WAMd06
	 0agcid6DaeGRDxGAdenTPOb71v0cYwpmVTe+y/UVeknr/qkVWd7mRPUQUO5NR6EtS1lCV
	 TFIVR4CIQcPUOmQ5PKfqG8xhKtKpCbEBejNoD2AlRg79XCRrjz7xgjH+CDiV9tqgQpqy9
	 MYdrAdvH9ELpUOEQ6PGSOGkp9IhHvuFuKBaTTaQwECpL3QfO+9Tqud35SAEQiT4l3lQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798112191;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=J//3ws1z9IAfWaEH1DSkTWqD5SeYQIQvCAOZsdxGcEA=;
	b=DV7qDVYXDdxXA7LHjve2fskF3tfqrmyD8HDZFMjer1O8oeBvMiSG3lSIua2ga7iwLJxT
	 SR3UW+HCwWTxo+WElr/WzeKAhicF4y7bVL0a5q+bPWrModj2QBNVJgz4+x0i3VtxC8ewM
	 mNQ/gDfTnJwbKjHX9159jSkrTq0cGZLXunNnz1Psv8r9xwUFs+0WhIkxT63OBxxjSVVzW
	 EkeEgUYDHvgp6u3BGpHh3TsagfxR/oH3RSx46S4cAFW9CAU1XndA91lHJvxdtlRpgv+jY
	 AHWZObQZuPl3WkPMCNLnfc2Jq9HHRViZVxN628pldF19OdIejpQJjFAwarzsQozUUNg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=lFqJ8N8b;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 902DB606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 11:36:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 902DB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=lFqJ8N8b
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1cd844d8719so557993c88.1
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 03:36:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798112189; cv=none;
        d=google.com; s=arc-20260327;
        b=W4fo/eVRqW8udayWA71xHHGR7tFyzUtzUgtk1EsghsgN9zksldhGGsxb8O1ZF2BAdw
         jY/UIuY20acMF+pEW18BIfP/K+951pgZrOnm7Q5gVBHNOAOLDVioCESZdGWI/6+EwK6K
         x9c+XkEsEN49ZCwbxQ6aCyVafEokCf4tGoeL6KoZPon4VbOLjvLhFMa87KiYMEd5fr3W
         2Lr1L8RZPLH8uqDqkegBI2Yini8CC8aNK5he0qTqhRkPJK2LKkNSDo7xezNa6QbseYP+
         MwdBy2ytSqiWlvEneU/J31EBhneptm7DD8H/8BmDoDwV8UaFiIcl7zFgkXYQ3kxBPw9h
         2Dfw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=J//3ws1z9IAfWaEH1DSkTWqD5SeYQIQvCAOZsdxGcEA=;
        fh=kjb2CMERhgbDe/3s3IV0OnjGCx18ljQ+K93tDFZiSP8=;
        b=izmOkEflkCSRkuP0c+yV17QCq1Gb3YQawltvuWipjBpcZC1DGvgmf/rv68FndfPkaz
         3wp/vN9LK47NRYg4vhDgD0mn8PjUVR918Jxa4G/ehYH4ST3j2CLSayPJxLbQyHgo+t9E
         Wjphgtb6NlRZMmc7rCur7IyiXztjlY5ek5drmJuGSXF/Sl8XsHLBpmchSb8ciOgaorC5
         BiAUDx6KiXA1lhT8ZigN00xULmmfPkmOwyhOrqhJ08StHFHammheR/0DzxhpdU75BT8o
         V/21+vQdLX0vqL/x9OTa0/p1JliAyoVHGZ53TzoHP0asdAfZDBNCiu2awpIyYU0fBr2r
         T3ZA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1798112189; x=1798716989; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J//3ws1z9IAfWaEH1DSkTWqD5SeYQIQvCAOZsdxGcEA=;
        b=lFqJ8N8bTmJDijaE2JrqMcSM2RcWwnYa8h7HifOKMW5aKCGn/AsCmn2/usUpNJUXiy
         dI2tYJKS8MbKywniOpdIkxf3tCiaa9sw8rJkTBA254M+oXjrYhWG9DBpAogA98nkYnQ2
         yh/7Mty4cyG0QJutcNojhV97feKrsRDFBFLPQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798112189; x=1798716989;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=J//3ws1z9IAfWaEH1DSkTWqD5SeYQIQvCAOZsdxGcEA=;
        b=B25tx6kld0Q6MaprXx/iX4e501ZyMG181On/yIwhmerpVrVRjOlnDhM8hoHbSVAnu2
         seHcRUPq9AabepIYlJZy21rS8lDzwsQP3ACMxMRXlAWltrdHqwoxEFaXGX08G+DcVQJ/
         HIIhsQz12A251468RZuumiLfOfXk/iZi1RLZHliCKJFjptRCiaiTxPJMIS/vyhkjtaHY
         tcwDiYkCufmABVjyMZIw/IW+VpAP1HmyiURCnRuWRfPAZn2BMgvpkwd0hOOqBsWjMD11
         fCyELapJsJ3GoAl9lLyOnutV7IRbAkXfiO4z6hofAeIJGh414RVziJiVRHvJqemUMGuJ
         7drA==
X-Gm-Message-State: AB4q+uEdQX/A1lOKBbgIH1lHX+/KTLkdRd1/n3YPJLUy2Gq36c3GCOAL
	PI5bobZ/7bc0cDKSidsTUdicW4IYfCJ5fZ8GNBAM/7lDZEo68B13NxQeYqQsx1E9P2YyxXrxQid
	gVBU0QPh1f11jrb4hL4qbo65vO9M4U1Vp25dyOqVIyg==
X-Gm-Gg: AZFdTZcBOQZXhTUEn9CP2E1uB3MHPOZIXSISFqv6IePcp0UvbFp81hckwmaDUjrrV80
	jJjEnRS3KXYq8NGOEgoPl2VFkiDkbkItpUcssanpQGRyTghuPWRs56oyXzaKmtBQlGJ+qJMxZ0J
	DOJHyupULcW0iDC0JPy7s/WLIktgBrR28ASroSk+NwH36r3esoWQYXEvv46EeWrMTD1LhBcyBX/
	QAOdntQHOOz1j1lEbLQXDT9Iukr4i+q9FGMHaDaADIZkc6H0RvLdmKmDcMh7FFlbs4BrG71qTtY
	AT8GxvWadrMadHQZZMlCHawoXncjXQ/BLeQvvd/O/he9JzGyC1U6rljNUSgbkvAEWla/G9IEpdA
	gxuVfcdlcULPXQYh+T3GotpPRgVLgs4RITrytrc8lxiGS2nxDJ7c5Br9rfHXAPSNGUxhgU/0ckT
	OXaQvAHQPtEEc8X8RkwQ==
X-Received: by 2002:a05:7023:c9e2:20b0:1b2:46ca:242e with SMTP id
 a92af1059eb24-1c9b6883f1amr7822850c88.14.1798112189476; Thu, 24 Dec 2026
 03:36:29 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221153550.50992-1-olivier.2.smet@gmail.com>
 <CAFr9PXkOpYNFOk9r88QNK4ZQcdTReBqgTDcFKy_erEmX5O1J=g@mail.gmail.com> <CADCc0NSo+tYiQ3mm_Ba1_uTsq9YWdPeDLDgrZ++=r1y8FyitqA@mail.gmail.com>
In-Reply-To: <CADCc0NSo+tYiQ3mm_Ba1_uTsq9YWdPeDLDgrZ++=r1y8FyitqA@mail.gmail.com>
From: Daniel Palmer <daniel@0x0f.com>
Date: Thu, 24 Dec 2026 20:36:16 +0900
X-Gm-Features: Aa3M54piqVfVtMxJ7crIM0WY8IhzIT2SEuVnEu1WYwBgYaME_z5eVbE6S5oChSo
Message-ID: <CAFr9PX=vaXEUiLZrHBxgr5AE2ZT_w7SKFLwJG3+LW41W0pkc4Q@mail.gmail.com>
Subject: Re: [PATCH net] net: 7990: do not wake the TX queue while the ring is full
To: Olivier De Smet <olivier.2.smet@gmail.com>
Cc: netdev@vger.kernel.org, linux-m68k@lists.linux-m68k.org, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Content-Type: text/plain; charset="UTF-8"

Hi Olivier,

On Tue, 22 Dec 2026 at 17:11, Olivier De Smet <olivier.2.smet@gmail.com> wrote:
> Great, thanks a lot for testing on real hardware. Could you reply to
> the patch with your Tested-by, so the netdev maintainers see it?

Sashiko has some feedback. I think that should be checked, fixed up
and then I'll test the v2 version and give a tested-by.
Your patch seems to work but this driver has a few existing each and
poking one bit of it might cause unexpected issues in some other bit
of it.

> > Doing that it found a second race and spat out a patch to fix it:
> [...]
>
> The analysis looks right to me: an interrupt between setting OWN and
> incrementing tx_new makes lance_tx() walk an empty ring and clear
> TINT, and with only two TX descriptors that frame's slot stays busy
> until the next TX interrupt. Taking devlock before the hand-off closes
> it, and dev_consume_skb_any() is fine with interrupts off.
>
> Will you send it as a separate patch? I will run it in the emulator
> on top of mine (same load, high CPU speed) and reply with a Tested-by.

If you send a v2 maybe you can just roll it into there. Alternatively,
since I was worried about the existing issues in the driver I had
fable review the driver and it seems to have a few more patches.
So, maybe I could send your patch, the patch for the second race and
the new ones as a series to fix all of the existing issues in one go?

Cheers,

Daniel
