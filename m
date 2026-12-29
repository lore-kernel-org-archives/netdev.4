Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798574775;
	b=ZkJr+kRsmTZ5e8CeI2hDhbwGlTQsPDcyFB1KB9PnvlGez9PCs7vmUETX42MHh+0b7SsQ
	 eYPwplY7k0kjS7qrOdQIs4wdykii0RtctnVeR+tp/dNheXSEJGDYGFZC1KUmynWxKhfzv
	 8JNaChTH/TkXbc1GdyN/OeB2NEtB7xDM6Hs6lZxxo8h0JeBEwm2zHBccMHcASyNWqQioO
	 IxZIUs2836FG++avXzINth4L2RMxEQGNm+pbFSkrbv6GnQpPxnwHIe8F2OsDGCi7hXMsw
	 PCBYSfMIdVdeqnXRim+POKrzRJo0uB0s4o1JFwBw6UduQbuBFJFYmj0fiefwQ1GUN5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798574775;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=PZQtA2I0GVtpK0gjxKA0/ZYNhUcOQ1C/SgNQUIuMVQQ=;
	b=OJ0V5cOT8/oxZWFP80ewldSM2JBGwxvIUOL+z7YflEtcosxz9r9U4glMyuxV6lnFo045
	 MxruW7CvqQ0zwf+3BQI4WoMG2C/V0oKRvnwUVaEX6snzgnYpHEO1uWU9TIc8+VnOsvpRJ
	 FamQyy9bs5sp3Y8D1oOnFZZYxdYuzpSEaEMcyu1Km9Fk/fhDjtVgNrMJHj7ErTTzjyzI0
	 tJYPba8WKL9cs1Ptu9CStmgPIApI5Igdewm4myIRw4aoqxV2M7AKgSYGd6UtOeoy9my7+
	 mXnK4YjJUeDh9dQrWS1s4QFadhU7jSgHvrsIfO05fMMt+BpseAPZJWFf9pzMTGeazzg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JG3tS4Zf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CFE3606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 20:06:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CFE3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JG3tS4Zf
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c4d28f75d62so854269666b.0
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 12:06:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798574773; cv=none;
        d=google.com; s=arc-20260327;
        b=pNtehZtRyjIqRvzXjizy1PTIWZzLKMjqDU7R9vNOAjWUhBv7RfMR3kIt/hlKynZ2Fh
         n6bL4nlHULrT+caKemT2kbt2pIcApdNHuUdovb76SfNhjvmgTh+1pv/GRqHGeZxC3TG+
         yVWjaVHMCLz6/ijnUWZmelajQUxLmB+dzfegiODsfNtIi5nRTkpfGRq6UNegQh0RAmzP
         LxTmOi2UATnXOvpyB++h8MBxklHFv3FWSlRlfRBplfp6cKkxudQBw2svknerYm2Frqga
         3FhGIm1xj0bK6V5SmtzwH3qZYG+bsj5WrGck+Eh2zOUIsZvMk708QDEtsXInz8CBXjiQ
         BG7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=PZQtA2I0GVtpK0gjxKA0/ZYNhUcOQ1C/SgNQUIuMVQQ=;
        fh=5qEoq7mOFeHf0DjZS68uYFeqnicOyfyID9aDyeZ4+mY=;
        b=cmu1v7MYaus1XxgeY7OC5VoZEhlL8aj0Efu+sUdQq8+FhhMYBCIhKb4a1h31RXIiXl
         nXm/7X8FJuXk/t9YuFySIRyy91nsX9NzsAjVAB6Ue6Y5miVQWibKKvdxAhOzhjsRO8QF
         nWQy8X9FuJHd/2eIpRI1PeBR4wHMX+aPKfmdUdr0bEko941kMNFCFfs08BRv6O80TvOV
         y1CXSgL8310Al0fyTwdfr24fY3dxPLBjiih//i4DGDSJY6HQ+fhq1U91UHqLhGY4m3CS
         8Bo7L/ux5bRuqkUoAOQGdP4SyTIqATaKisRLA1iQlBwV2n7uiPRDUnQKuP5jD8291rfQ
         y4bw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798574773; x=1799179573; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PZQtA2I0GVtpK0gjxKA0/ZYNhUcOQ1C/SgNQUIuMVQQ=;
        b=JG3tS4ZfrIzjlEv2eGyiZwLdTxZfssW4oWYaOgCEdh+3m3880Qg9Iw6OmvgaCV9znL
         rB3tMltgaB8Xkf14OOg3dG7ZGpLRn0nsi6g/XyvfLDj8vHwOqjAPJc7WtkoFl8HcPbn7
         xRX1QECJub63hNOmk2vvyKTTqg65hd3qzLgQhlca3kcVV8nK1DAwRaI1dnk7mS47cA6f
         ehYFpkFb8P6S9YqzEP6G+wr+ujP+TbLC5e/3aDjYa/ItC8ZqZ37uXI3e7+wFgb5IwQzC
         CaZMA4VuyEGQ35EZN6eQwFFQIgLspCdv3JliNZtOe8dUbc7iD78dryZSwgXYCC/a+n3m
         c5+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798574773; x=1799179573;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PZQtA2I0GVtpK0gjxKA0/ZYNhUcOQ1C/SgNQUIuMVQQ=;
        b=E2OqEc3TbYt9cafIoYfc3eblss/GBZhBAfBmNCXyvr8dzsTtXwyiul8RVMHUqYgsbz
         QgcMKtfSbKFbZIL81ApHOqUDvX/UTl2tNN6C9ZE8drLS/ZAYtyqO9GDg4aom0QDftUWU
         Re0SlFyxUgNFGRFHCUgyEJ58ZhR78EJiHE/+TqWdLq9NM+36ROyHGRpz9U2pcNQe4WQK
         /cDPgjSZo0s+qju/pTkgup41PpcLA3NpRzXJDmGvcKjLv31s4O7Qu7wEFWHbnQ7X3flT
         IQDQbrQ/OP+5DVZhWGNSQ3bUOiQ5J0MHoHdqrQqnzcbCUhybzR5r4yNbG+iVtUP6pKuX
         ksSA==
X-Forwarded-Encrypted: i=1; AL+hErHgq8LRbu1LGLia+PTNLJZWZHeWzahb/O1TzNy+d4vdRb2Yi7RTsyCoxyWT/jbk2JmjTss1yQM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHe7eb6gSXOtSIFOCQfBFZfcgfPxrxgVL0LJyArresKs+eui+VP
	xIcDSSG2RDDDIPOph9bYzPPG17gKqwEUnPkBinoJtDiOMhkLynLkr4XDIeBcpB3YasmpISADQai
	444foIJUThctiw6gtaaFatYh/CSqfMtk=
X-Gm-Gg: AZFdTZf6MXw2MCRi1KxvMxraacKwgYoxlPDWY/9A+Y9cuXOsGmd2DGmZP1dxZOwYSGI
	9atUwgoSy2j9kxy5PRuzH7Gs6EQueN77TqZgIN3hr+tttLWccNNP9H+dsLya4aHvTC5I+qXeyvc
	1xjBgT58xyC/+5owjtgG3qAFSBBeTxKqQg9BUxFmpTvfIKV138wKft7GVyf3jaQfTuG6Dm+sd5b
	2MLAFccropSLrpLxFgYsl+zNkw5eOa6Xrw02lVJByyNIJeo9fPzBp5vE4cHPKsEZyk+a4J7Tnxw
	GltW1MPRi9S5mNSjk5a3fW1EVVXNbn10+tohZYrkiakl90Ue5mJ2Xgiv3GIiZQ5OHjBDaiDxpp8
	eEqB+BWaPGfXDERLH6wiu4hAOWqTbSEa4hA/vESyyrP4Cz5KkgTjiRms9xczlXNVnb6kyKM5t+8
	q/tQKfupLVVCaO8GY=
X-Received: by 2002:a17:906:c10d:b0:c50:475d:980e with SMTP id
 a640c23a62f3a-c59ea82e680mr1369311066b.38.1798574773185; Tue, 29 Dec 2026
 12:06:13 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <9d1c4cee-d768-44a5-8a5e-bdd666391f53@yahoo.com> <e84831c7-96a4-4410-956b-27012342bd7f@yahoo.com>
In-Reply-To: <e84831c7-96a4-4410-956b-27012342bd7f@yahoo.com>
From: Luiz Angelo Daros de Luca <luizluca@gmail.com>
Date: Tue, 29 Dec 2026 17:06:01 -0300
X-Gm-Features: Aa3M54pGnck1A8KE9RTvApKPCcd1NzGJwrLJjgWQAxb7dezoSMOa18Jw6kPu4yw
Message-ID: <CAJq09z6Bw23C7TckoUTo6LJ8BYzEu6Rr9YHMLnL=HPHY+MSr3Q@mail.gmail.com>
Subject: Re: [PATCH net-next v25 02/15] net: dsa: realtek: rtl8365mb: add chip
 family infrastructure
To: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Cc: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org, 
	davem@davemloft.net, edumazet@google.com, pabeni@redhat.com, 
	linux@armlinux.org.uk, maxime.chevallier@bootlin.com, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, alvin.sipraga@analog.com, gusfmora@gmail.com, 
	kuncy7@gmail.com, fabianotassotti@gmail.com, gabonpivovich@gmail.com, 
	contact@c127.dev, o.rempel@pengutronix.de
Content-Type: text/plain; charset="UTF-8"

> Add enum rtl8365mb_family and struct rtl8365mb_family_info, which holds
> the data shared by all chips of one family: the family id and the init
> jam table. Fold rtl8365mb_init_jam_common into the family C init jam
> table (renamed to rtl8365mb_c_init_jam) and drop the separate common
> jam loop from rtl8365mb_switch_init(), as family D does not use these
> writes. struct rtl8365mb_chip_info now points to the family info through
> a family_info member, and all existing chips use the RTL8365MB_FAMILY_C
> instance. rtl8365mb_get_family_info() and rtl8365mb_is_d() are declared
> in a new rtl8365mb.h so that the VLAN code can use them too.

Merging both jam tables makes sense, as we've never had chips in the same
family needing different device jam tables (and I also never understood why
the device-specific table came before the common one). Please just keep a
comment at the boundary indicating where the old device-specific values
start.

I still don't think rtl8365mb_is_d() is the right abstraction.
rtl8365mb_get_family_info() and rtl8365mb_get_family() are fine,
whereas every rtl8365mb_is_d() call risks becoming churn/deprecation bait
as soon as a family E device shows up.

I'd also double-check every family conditional to make sure we aren't
forcing a shared helper where a per-family function (or op) would be
cleaner. Some of the places mentioned in the commit message changelog
already point
in that direction.

Where a small per-family difference is needed, I prefer switch over
boolean helpers so grouping families stays obvious:

switch (rtl8365mb_get_family(priv)) {
case RTL8365MB_FAMILY_A:
case RTL8365MB_FAMILY_B:
  /* A/B handling */
  break;
case RTL8365MB_FAMILY_C:
  /* C handling */
  break;
case RTL8365MB_FAMILY_D:
case RTL8365MB_FAMILY_E:
  /* D/E/F handling */
  break;
}

In practice, once a quirk is introduced for family D, family E often
either shares it or needs its own variant. Even though we only have two
families in play right now, this driver is a good fit for RTL8367R and
RTL8367B-family parts as well.

Also, I've lost count of how many times I started reviewing this series and
had to stop because a new version arrived. Large, fast-moving revisions
make it hard to keep track of open feedback and force restarting from
scratch. Splitting this into smaller series (or standalone patches where
possible) would go a long way toward landing things with less churn.

Best regards,

Luiz
