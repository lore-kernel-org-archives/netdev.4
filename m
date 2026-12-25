Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798221422;
	b=LPGKWbU7nclurshlAuATQtcfDusVZa0xTCwb0LpAoCPgxFgxoayTylbTpvhmpJ05TLnT
	 QoS8MRO6fIvhYVLqUJ8Jlu5fNGepPHF+hPBYkjQaAZDxP+WWe+5X0OCiq4gbud7hnIecW
	 YktnntVGllbcIalq6JMPPukcmCxgqdetJqeIrMxNZhGFd4bXAmij+ctpMnlXKi2rZ+k9V
	 BtsXgYq+553rQiepxjlbk+laZDpPf7Qu8ZR/NieJriw3XN2wYuFjI+cBQyUM1ATNji04D
	 9vvvATgsZ8ciGrGL+yJvWVFr8WbGYnIwUQ/fdYHJt3dPHKcGQdFW8GrwG5kBIV3ZwrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798221422;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=3goUStjf3llf2IPQ27WWBlo1ZRPbUF299AVlmDYY4fg=;
	b=F3F7uwYe/zLvg3eJDrQQdud+pCgFHcJUmCkTt22h9HS4c9Vh4HUXBJWd2xxyOiFjmHy9
	 Tn68nC0D3NvfD9cq1SLSUpKtWe5gCsEO35WtgCYZGozoseb5LFEDL8OIEz3wscwvA6D+y
	 KvE+1RRCPdene1zKFazVf0BhFrxnyJdDRlUcG2hUjBcdwxY6T/J4eRxcGMfXE0fey3jX2
	 krusfzrOrSaQd06YQOjqDcWo/aUVoEncB/CEf4RhuifARkOF89hNljeGgzE8e2hGOeJHC
	 T8iU8brrpe2ZlhtyoOlR/rkz9sItSy10tIiLNSS54zzGm+YNMpULThmkJFjV6qaKWNg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QQpfnJ8j;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C462E606A31F
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 17:57:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C462E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QQpfnJ8j
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b8f73b7093so33954557b3.1
        for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 09:57:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798221421; cv=none;
        d=google.com; s=arc-20260327;
        b=Wykma57mZRQT+46p5spyciLSNlR2LsfmDAhy6ynOu7wAnVdC2x8yzdE4WhRRiNRP50
         vf3ZX4Z/KcWYnDTl0j8pdVUSLVPWVFloduTC9I7KLjM7Ed/vwHw3QiC5pEtYZqki/Hnx
         ZOtUuPvk1c6aj8tG7M7MzZUE82zxkwQS7sNqbsQitCAPQOXbEbUlw9sMpffupFcuyHzO
         G7zQrsLBPifyhVHlNN4jTel+tCpQx7msCTammb8p0DjiuBtl9PWG/ukhk7v9lmCadSOX
         BD5+CALdQJCzg8ukO8BzAApE/ZBw32K/ZZbVQRJmogg+ZmCM5P/pJ6pUknTG6ZhlktL1
         n+lQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=3goUStjf3llf2IPQ27WWBlo1ZRPbUF299AVlmDYY4fg=;
        fh=p42XBfn60vm/nvEEJDMJ9PyHyGLlg+P9mKEiAovZBKY=;
        b=rzKi6osMQgmwPoXFq8Cw9RAcyUMDFIf0LUObLmtC0TpiTOXMqdxzdqK/2taen25Z0L
         LebdlwVv6qkIlfpYbC7wrzcnebxQ9tFUBnwmYKZSrZr3LbruMoGyHTMoHbiOVZNtXCsu
         bDOAxXu0MROc28FdV+KVzK+4KTUDX6DJdMKNj8XYentt/4iWCmeTrzIPZ1AsKmBXEFAk
         4wIykASN9rI5QyMunj4a9Lk0+RpXCMBDFpFctSX+N0xRZ172Yzuz8dvAda2WPAjPjW5Q
         Fz3vN2Ao1gotMjCSVM4+WKEO/vUHzSFq2wi+ByodqYHDSKhWPTZyLp6pKtP38hUNfeZI
         ZxFQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798221421; x=1798826221; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3goUStjf3llf2IPQ27WWBlo1ZRPbUF299AVlmDYY4fg=;
        b=QQpfnJ8jhIMNRWOjd/+Dp5pwX41lLvbQ3drEIADC/VmROmhVb3kJO5SIzjPUdaFwR1
         szkCIWgH99seAUp112Xoq6UFRJNKjJA8wSEp9rrc3nDq8JbaiOG5FQRhnwqy3gtJnWNF
         gbcvnuKvORneEVisMaWk09qnV2GCHnMvC8gaavw+KiYzewkNDndkiEI+d1VTdPshDFG9
         o9oTK9g1a/W2JWVU8WSmhba4/7mxouFQGaSRUl9xeFae63XwOhLErxuYGQaYOowBeW97
         N0e3IHoyQ0ZFJS0b/U/Eh+NiDYpWqyFGtSwBXSjpgBCDT6H2wpZcmOxAWNSy5cUTvB0u
         u56A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798221421; x=1798826221;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3goUStjf3llf2IPQ27WWBlo1ZRPbUF299AVlmDYY4fg=;
        b=Ep+g/17wv6kMXPnP0VP/mzH3Y3/IntHiYKh0OIx6LR7g2FtHrG+tk/sJnwRF3ORAJG
         1+wqWjD4kNAOWdfejRTR9OXqWpcDvZzLGNoOArRum/2MeB2boUL9YL15XsdmVNQfWCW6
         ZUzn29Y0Xu55RJAJVVmVsC6jzbo5VhF8gGKq0OGDSgMq4u3r3Qz4l7DTbYg73cVKPs8X
         xbPmVJuAreThhejBvLUrqN1Ea2/u50KSXYqc4bhYQnDtFZ3uCn6QYGZn6CQVXrrrFckT
         KpkT92QeII9zfqp99noR9B8MnLljV+Yr9JfjJpDUjYWjsvR/hN97he78TH0v++Y3E4QY
         C8Vg==
X-Forwarded-Encrypted: i=1; AL+hErGhxdJ+FR9xY4xvF7zMbzRPDhzx4LGziUvn4bpvw/9RXILLWhMnn9DNSjHnsZld/AEI4a43IMA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHfhAacaZo8aOoro4iZw0oJPsE8UnBx/dWlta1nPeaxxPVd3yS
	TcRRR7hMtZrN96tlpkI4/FxDt/GcOqSC13Scbfx/05eHtL9GBT1QOoXcN7N1W3lw2EO0Qc/6cCy
	4nIfQCGTTkSavG9k/OqiYa8e2iked5D0=
X-Gm-Gg: AZFdTZfhAwtfcEYDYXs0KPeFI7S3wRfdobdij0m2s7AjOAwMwAQUYlhg0OkVYu5QGlE
	XX2zZ3XRGZjRVaNGJzTNeUssPKYoo3eRYH41HnPTr1eWfDxO8QTkwWDuoSqt8SBQSJXztQbp+UW
	yOTHU1MLmqK7hHvX8OLGFBYNwKZcFbKs2p6WbXATe/u+xiPUwGLc5ptRjT1g4vtpIe4yKKZmFDZ
	V4ipeiFX6EJoYbkSiBaSbmuS9czJ6I7nwcrGSANbRXXuv0uLDM8o8fPNJA8ontm7CO3Org6vzfa
	mCHpWtvJP8KL7XMtTLVtzKGOMXqlNUQpmztvLkZ0M+P64sscxaOMmsur2dFiPB0FB3jWrXyWQJe
	vb/QWmH5v2FZRYx+FNMIOp8SmIySuMm/pN+K04PxH2wCxaQXm9SXNYs2TVXkhmENVMXY/R6iiuj
	mdZZLuUXZutOgiu/nuEtQf1qZkz4ImDwsDRdmXID58Fok9zjvUMb/n6GkC8FX79TbZ9SoCsmHZr
	yWf7IIVAIyPKnoFEyf0sBb1TisE6nbsuP1oq2my3xU=
X-Received: by 2002:a05:690c:dd6:b0:8b9:3e5a:3e58 with SMTP id
 00721157ae682-8b93e5a499dmr14496827b3.103.1798221420722; Fri, 25 Dec 2026
 09:57:00 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-mt7620-fe-phy-v7-1-0321d629b44c@gmail.com> <179772795961.3147.2503981041254255886@kernel.org>
In-Reply-To: <179772795961.3147.2503981041254255886@kernel.org>
From: Gleb Pesin <dormancygrace@gmail.com>
Date: Fri, 25 Dec 2026 19:56:47 +0200
X-Gm-Features: Aa3M54pI2ykTlifXjcPL94_4aH4J7Rdf1D7Hkc4CZvpDyre_d_CrR5FGwjYeTWA
Message-ID: <CAKb52UTfU=m9-eYnV3dxg0v=g-SoFeFp1XSJc7H-v+oV++KR8Q@mail.gmail.com>
Subject: Re: [PATCH net-next v7] net: phy: mediatek: support the MT7620
 embedded PHYs
To: netdev-bot+sashiko@kernel.org
Cc: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	joey@tinyisr.com, nbd@nbd.name, daniel@makrotopia.org, naseefkm@gmail.com
Content-Type: text/plain; charset="UTF-8"

[Resending as plain text, the first copy was sent as HTML by mistake.]

> What happens if the MDIO provider sets GPC1.PHY_BASE to a non-zero value
> from 1 to 4?

Shared tuning would go to the wrong address and the per-port values would
be off, as described. But no provider does that. The only one is the
MT7620 switch driver from the DSA RFC [1]. Its mt7620_setup() clears
GPC1.PHY_BASE (register 0x7014, bits 20:16) and resets the PHYs before
the MDIO bus is registered, so any value left by the bootloader is gone
before the PHYs are probed. It also has no support for external PHYs, so
nothing needs the internal ones to move.

This was tested on a WE826-T2 (MT7620A) with my current switch driver
draft. With the switch driver unbound, PHY_BASE was set to 8 and the PHYs
were reset. They then answered at addresses 8 to 12. After binding the
driver again PHY_BASE was 0 and they were back at 0 to 4. WAN and LAN1
then passed 20 of 20 pings each.

> Could the base come from the hardware or the provider instead of being
> hard-coded?

It could, but the base is in a switch register, not a PHY register as in
lan8814. The PHY driver would have to reach into its MDIO provider for a
case that has no user. I'd rather keep it simple and add this together
with a provider that needs a non-zero base.

I'll keep the code as is and state the requirement in the v8 changelog.

> This isn't a bug, but should this paragraph go below the --- line?

Yes, I'll drop it from the changelog in v8.

[1] Message-ID:
<20261213-mt7620-dsa-rfc-draft-20261208-v5-8-04f79bebed10@gmail.com>

Claude (Opus 5.6) ran the board test and helped write this reply.

Thanks,
Gleb
