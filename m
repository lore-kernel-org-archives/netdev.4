Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797102854;
	b=pBzcwnmBmQ8oqsdeDh3k34IncDDpO7IAar4FHDiYW2Bd0Q18rjzEzyRHVKZ9Gptlzxe0
	 nTv2vSR4KZXrv5KrkumAmOskKCYhV72JrBQyrf5DALDHk88M7o01Yx5f8vp8hy9832yM7
	 pqX+KTV6gR7pGpYMIcN6yZ45tlkPzeDupTyeE2MXyO1yXwAdwN+QEDxwZdou9TLizRsKf
	 xxWqzYaTwDDU+nUAORsZmu/2qnnl7h0rn6IUwO1uXuzKljPBhjJyjxh9xCo87HYvhw7dc
	 EILftsip+Udvo9BPYfHahmpKhuQJ5zRXVntvM94Uc/J4LEm63FzOatEQ1u7YKG94fsQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797102854;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Dq1srT/ER+oSsY2oNEEwtBu9InLbnUTB2xsxurzJPMU=;
	b=os6wOjMoBnGvj6eCi1Xfy1pLIXhde84JBGlhWZbg+MSlZ2U8C2VcjoUYwyP4VENiCosr
	 bh9C1Jt8fsFSsrbzcNl0tLMOAGueAehpcipJQmDRAZ7WUq4xocXpSYss5t6L5nnJxzy0D
	 EK2ct/bFgEGE69ZfRY6iquDnyTtGsRiRmmnexk4PJhssYek9Fi8cPvzTEwNLy7dMgSPeh
	 uOC2EK6GgXbolPcCqdi7W1dmPyUrO8qZ78ORNyvsr66iG67FLwS8Gtils42+cWAE3r35N
	 rcF78J6uCdqyDQpd2wYXCX31P2Jj/RjFj5XHMhuUo86DESwpUUx+jUXhxCM7g3Xs+Mw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="NXT/ktFr";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 623F1606A325
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 19:14:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 623F1606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NXT/ktFr
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-675617e81f9so1728415d50.3
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 11:14:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797102853; cv=none;
        d=google.com; s=arc-20260327;
        b=FIqE3gqo/xB4uUX+QQcYYabY01h4pFfhBHmLF6yf7HahhbokUNf3/t0j1m5ROc6mfT
         vvZ6EmQ2Tmq6hyG6hffbKUWE+LOwYFGziUzLXaMaCsaKZVD8lIr0sPmOrLnT1+DoGiIg
         bgngVERh8HLVtP9QRUYfN/DzvnxKGXft79C0te3PsCsIaAZN8h9l7ZiFnQrljFOrLbdP
         pqCOyewoICcviG84ewkNkvV4T0NWW8rAnKzkPInSoaO1GVyAyH5uSd6xiZlIRP2uYlUu
         V3e0Jn6aqAWAuQFtVjEvVk7WE9mrJwjm3VmFQ2FvYZ5X+oJ1wMYKDIbBHPufF7EMvCcD
         cFfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Dq1srT/ER+oSsY2oNEEwtBu9InLbnUTB2xsxurzJPMU=;
        fh=Nm/ACvblqKE5+qN/mjfEBuiiKKaGqyC06v7TjTMz7Rw=;
        b=A5RBZaLkcuJxSYLcx8xAGARf3NCpp4rL57EY9Z7PReJW9yG1ZgDR8wDZo4P1G99VaP
         mZwZPZAlIXPLPA6IUicivMMLx1GBropoqJ7bLAAkmYKYXzr94HMWbNTSKRIhDQnTYOh7
         0l/CRSWNzr6xu0bihHV6kQuPrRjpnf5YMFD2C8c26PXd2V4eOnCWOaAXrodGnSjO5YlW
         qldGOC9CoqHRFwLcg29Fxbdtbj9mk7V1nAMbadqBTNdYCddzRU334LLXUUuyBS2jYHop
         Y4EnQbwo4GrjAEzbpNuxul76pD4bvOGzj1IUzlW7AWVCj5Oioo0zo69WtVwZnYqlSIc0
         V69w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797102853; x=1797707653; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dq1srT/ER+oSsY2oNEEwtBu9InLbnUTB2xsxurzJPMU=;
        b=NXT/ktFrkqLJZZA0YmLNOG787APNnreS0uHssBJKcAsDo73OoHR0tnovDjj3BD09vZ
         wDY1V5urZr9yC38bbmg5DjtdgowHXHCVKV3GDORI1X/+YiEtXR9HdCSxLZMinsahD2gI
         1Lv6aKoZH5J1rrjP9poWr+iEdS7P3KSjljnstIwfof0awzac+bdOApAh1Y9rZs5uC/Lo
         x9UlCN2uHJccMZ9sVH8wakOQnJWmB91Np+I6X/oEmmOXRWC+6f7H6xKau3Wiq8eN6xYy
         RrdnSShAV6FuA6pltyHRszMj1DSd3zJHj4OqgUJcduLxO2eomI9wpb8maFxBKfEELyKE
         BNkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797102853; x=1797707653;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Dq1srT/ER+oSsY2oNEEwtBu9InLbnUTB2xsxurzJPMU=;
        b=h1sUIcd2R1K4orhDMdLdQBs8u8xomxfnHpZMu598thtRVZtiUyfH935H0BxfFBgkDe
         erRBU1Nid117xnYGF1Id4lEH6jdocUNjRTs0LtCBSdp4HR//313PKwkLpKzMYJR0Ugub
         0haT61bod2CmHL0zzKjHgMu8NrqHzkyTrrqFwaKjs/+/grxxnkRe1IDbRtrNhYB9D0p9
         0yWybjncg7KJ3CRykzRalJFNtlcQlTfmDL7MMZoK+PGySPsJ5lHdDFKF5bt9alRFVNh5
         RVQ7pQ2Nlo2/p45Bqv9e0/VO90AYAt+c7vS+gatKX+/Awsn3aok46bxliM12+kdVsfd4
         HZMg==
X-Forwarded-Encrypted: i=1; AL+hErHwgKeCcwhLUOCox/lU06aVLY42ORPvJhNLqnhCtD7ZT9lyVCX86pBbHB7M5A3Y+6IEyAmqzvM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFW0hAXRVr2f8jTHnoKTkFcyVQZCcnXl9C01pHEdlZ9ZxGKFHHU
	UOogfHzgmUmoO6ZGDOIU9uSBhG+/UE/NIrwr5i/lqB7+Wij/QH5Mwbtn7cKuinseT3Vtfq+YkDK
	f/+swQwVscHRAne2g807NC0RRZMxJPCG9wFpgAxg=
X-Gm-Gg: AZFdTZdyBs96oGRR10M52gQUvsJEj5WfhiN1ggXe8ZI3q/Ew/jqVMtOppnu3M6zEXmP
	7uBcsWHtmF/O4n1fALMJsVoOuBUxLXexN8xzdQ6M92L7HiWq73DybKYeKOyUnvLZ0S98sSQquts
	EWTl9PmeuR00l0y9ZR14a2GHy+o7DNL5USGNTdNmmwTxuLBJhJYn0CrVHhYQ0Cza8dBMLH7D+me
	eG6VlYRk/cRM/ovws/gqiGx1Ks7sdjjX0O5AkPwzVicsc6kWq59mTK3vQLrfEXNZ52M2ItxKVuF
	wydgBoPr4jkNvcigD9j0v2xc8ScP0XKMdb7ukwQKCoF5aQya0Z+bWes6ToDL1MmEbc2J7LwqO8u
	Qb/0FtTsPwck4JgSSRkGxfX7cMDT4Ld3lCmC0H1lhde9FYh0TDmT7t68Iy2RogUBrBV1g9vH9Bg
	==
X-Received: by 2002:a05:690e:484e:b0:67d:e6f2:bcec with SMTP id
 956f58d0204a3-6806456b2fcmr370853d50.103.1797102853198; Sat, 12 Dec 2026
 11:14:13 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <c445d2af-893b-4249-ae28-765837afb33f@yahoo.com> <8f8eefc0-c6af-4c16-bea9-76b761933f2e@yahoo.com>
In-Reply-To: <8f8eefc0-c6af-4c16-bea9-76b761933f2e@yahoo.com>
From: Gustavo Foletto Mora <gusfmora@gmail.com>
Date: Sat, 12 Dec 2026 16:14:02 -0300
X-Gm-Features: Aa3M54qW6MTEIYyqjr31TCVkYW_NUpWnRsQzZxho9QvyWMd8hrL8NONShVzN5m0
Message-ID: <CAK+kzgy3=O=rMMTp2KC2FBOrg80kKreACQgCLCU8k-CLsvFDdQ@mail.gmail.com>
Subject: Re: [PATCH net-next v23 10/15] net: dsa: realtek: rtl8365mb: add
 family D SDS13 PCS support
To: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Cc: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org, 
	davem@davemloft.net, edumazet@google.com, pabeni@redhat.com, 
	linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	alvin.sipraga@analog.com, kuncy7@gmail.com, fabianotassotti@gmail.com, 
	gabonpivovich@gmail.com, contact@c127.dev, o.rempel@pengutronix.de
Content-Type: text/plain; charset="UTF-8"

On Sat, 12 Dec 2026 at 12:32, Mieczyslaw Nalewaj <namiltd@yahoo.com> wrote:
> Extend the existing RTL8367S SGMII/HSGMII PCS implementation in this
> driver for family D switches, [...]

Tested on a TP-Link EX511 v2 (RTL8367S-VB, CPU port 6 over SGMII at 1G
to an IPQ5018), with v23 applied to OpenWrt's 6.18.44, loopback cables
between user ports and hosts in network namespaces on the board. All 68
tests passed.

The SerDes CPU port came up at 1G (MAC6 force 0x12C6 = 0x0016) with no
driver warnings, through the SDS indirect access now serialized under
map_lock. 20000 full-size pings between two hosts on the board, through
the CPU port and two loopback cables, saw no errors on any port.

Full results:
https://github.com/gusfm/ex511-hwtest/blob/177154d89735290a69ec615484020fe3bb603f98/results/v23/results.md

Tested-by: Gustavo Foletto Mora <gusfmora@gmail.com>
