Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797613358;
	b=gVeYdX1JBDCCsltPW6jk15Dj0I//bn+RVNO55Zd0PRlkI0SMqnHzLM58NUFshe3QT/vM
	 UE8nWBdsNaB1diItHBSycpWJeg36fvj9doL/iQFzyyesZwIVpnvVhupzZJEJ0ns9r/Qhd
	 GsbMeGUkaZ8EkODuQlPOraOvP84C0alMaYzLm7fkDjyp/S1Xhf+qm6kL7jyNFbmfKKMbi
	 J+7a4RO14eJy74hRM4jgtANK/cyHpnkVMScCYjbQcMlcMkRCRZbqCH0Fe3RO8QbO17YrB
	 9EcIFBS7VFnPG/S/ukdDvRBnUNvHMi3az+I8F04y2x44Xrs4Za22iOCL8262rth3Mwg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613358;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mSKAFGIRJYpdxHSWb00GvJixhgvilQ/AdCd3sL0xsLM=;
	b=Zrqf2KOhHrpJEd5sD/78mYHz9e8OENcMaprUmxO4+ghJn5/AugrdVQRJPZNogKlICaks
	 /ctbiYw6h6wTiV50nXi5aL9A0hG5qtoPsCn5/p6PnlXNgROoGCFxkKQlK1156srbrtIM3
	 6+GCxrmzPdWvSVOqw52ZrbYdjWxX7ZxB/YMuN0I4MVX9C8HFJwN9Tv9dJnw345lO9qkLj
	 VhbkbbRZdinw4CuX8WDqef5AYYtqTjsNQ1qKn7SIuTT1RzWxFP7nFuFa+dGxRVg5AoJ4v
	 NB+0gKwIr4lVf5NSHV9aIkwtgtR04xUOqpp9/XRcy4avxzygqCygvtjaQyuo/qkgswA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ufdNEdEM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 606B1606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 17:02:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 606B1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ufdNEdEM
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b439e37813so1263157a91.3
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 09:02:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797613358; cv=none;
        d=google.com; s=arc-20260327;
        b=LQd/INEAX5QuP+WPxi0ihMzsFmBVkbpq/d97zqMXtE4jzhMsn3sW3Eqd9+8j6d5WKF
         H+O7QEvIe+ZIwVPj7Fjid24r6OnFbBomh/5Qhuccj7DN1ju+mkqR0PCwfE++HwR3bkOy
         vD/Ru7N+IwpzBg34jT7UdWfyvSe86ijGwVz0RsDHQaJBymD6mYv21TQjkIVqfIjjbSSt
         LNF5gPV7vibG5ivTqDv2U+vKLPCTwxbpQFg8GSguKacugQIN1991hQFsfv5/lfhvA3x+
         VMZHap2qkpD05oRDMB8XmQYODK/U+pWvIN6BVtUecrR+7fgGWSS0dVaJVLromVX3TwJO
         ahjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mSKAFGIRJYpdxHSWb00GvJixhgvilQ/AdCd3sL0xsLM=;
        fh=9C/kIc8460gEewSPFLaUaI22lGEcswvL6IJ3JTZvE9g=;
        b=L/Iw1bxSD7jdpouK9U2D3aXrFCqK8NAuuNpkNYYIbb+0+klstoyvSw3V3u8R54N1lc
         XKwOtUXVPxFPKDglYudUPM2I9EpEV828kU/uveavzgPE+/bzI9kfOHFI6zA5tjY4YUwZ
         PoRUGJ1ZBMcNPhkUIBvG/YOYYVWSrJu9HXTaylBkoEY7PM/tDsNX79uCz0S2mgP8luLo
         ihyjGNg0XvVwMHrjWEQOIw+KfamGFdYTPPIGevEithBWsjh2wC52bzFb0sbyYNFDHXPW
         c6SwXCDe96GS/rwKIutOz1w3LEdPogy5dEc7Kf0E2mYJa144HW2jJ0+Nv0apcUaKpnhQ
         clfw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797613358; x=1798218158; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mSKAFGIRJYpdxHSWb00GvJixhgvilQ/AdCd3sL0xsLM=;
        b=ufdNEdEMSvWNvQBjNi5MFBLpp3809lvfD7Gk2LsWstD437cAeo9JdIYYr9ZYpL/gee
         wBz82sz0cy4wl2DEQBPtQE6+6eDGNHhKdFkBA+pHYLWOhSwHaPNs7nbHOnBhbxgECQIc
         +agKCRYPgi7LsNzH97hKXWy9boV2NdQ8TkPU0sskRIGDFUbWjPR5Rkb3NFBdRxbnufkv
         RNTfbgT6HQQoxYJcrgAdlsNvWsr4gJ+5VI/dkJDB2UPFj7cbFob/jcM1yg5zbYde4c0S
         UgjA3MnM7Up7h1wIJh+0gDuZ6u6oeMLNnOejUmSyqhmUL7XRWqrYcRCPDqxjbQMdrXIp
         bbdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797613358; x=1798218158;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mSKAFGIRJYpdxHSWb00GvJixhgvilQ/AdCd3sL0xsLM=;
        b=BTeDBGiej3wQ1y5XZmrP8OPzrx+78O4zskAbGTyJtqP+AJH9jcq/IcY66/1ZtxnQQh
         ZExE6nAicD/nkh1K620RD+pOo9/IwRIGbD5gGCyjU9lHrWnPw/1YqkHonlvqYAovsWCY
         ddQn3vhHL/oohKZieFL1uLQkQAiUEGuDz9xuES/eI0cxRbNOUWZgn8CyfMXEO9FI1+yf
         WozpY+I95DL/UMxKG0g7/hDbHcAol9fTdBHOpFPJBPuNm1xc0vuihXe7lrnztdLM2etl
         CJMn7+XX2dey2WJLAx8kl8RPnDyxifw/SlVllKOk+ML3rPvw49o+nuEN4qK6GlPLYqLl
         oFog==
X-Forwarded-Encrypted: i=1; AL+hErEXPuo3nAibWQnP83j5m8LKDMtaxjuJBA68uQ4VJgRbdR4RgxyE040LMSOTPjs7bVAxza/mwco=@vger.kernel.org
X-Gm-Message-State: AB4q+uHwTW97mEKj00QZA5P58Yk9YnDV1Yyn+/B8Y2XhbahvR9ufMmiO
	aRukWhVWxLxHEXNQLufDBXnT4poSpN+odUm9LdHQ8Ny2gomIINVSjKT5s7HBvCDLHZGgwD7VTdj
	kgHiSIYhsiBYuIUzSSGmdf93ameqK/hw=
X-Gm-Gg: AZFdTZdSsAfhbd7QVy0P8uZeAan5BFf8deTVbzEn8pJs6QXzXR39vdtUQQPX6BocS9F
	cqaNirARKXMgeuc872tBjibVFE2x7Diwk1h5b2N66Wlhftv4W+GqfRHuNhJLCZYRTkKapkjEsWg
	qCHvdQqlYEaB2NQdDZrdCXlMWoVJDV34AKuKIO0VH3uFmXBTVxvZN1poGSSRlgFEb7Gfzjc4Dtw
	mgttIxmD1/ug3TdIm2HLGteHwz2wDzkrow2iNjGwL/4mnHZnDRygsXt/C1zSxF4TMhCp53hE14i
	mlWFzQbanNjdFzPk4Np2idmX2L73K9QBUt/0Zx+a3l/jzTMXS2SFwT7yTECCeivH40QoBitByIk
	bUEzOEL5IsXqoJ8sTPPHb3qrwpztxpLgKtN2GXjtDtJbTZiACYe0D7QTwKZ4XHgzLH3L5NdaVPd
	ctjNhJOQPICN8=
X-Received: by 2002:a17:90b:2744:b0:3b4:184c:c216 with SMTP id
 98e67ed59e1d1-3b98f6d45f0mr2555279a91.53.1797613357545; Fri, 18 Dec 2026
 09:02:37 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218164744.59977-1-K.Prabhakarr84@gmail.com> <179761285843.382735.10575495041375842234@kernel.org>
In-Reply-To: <179761285843.382735.10575495041375842234@kernel.org>
From: Prabhakar Reddy <k.prabhakarr84@gmail.com>
Date: Fri, 18 Dec 2026 22:32:25 +0530
X-Gm-Features: Aa3M54qcIBux87ZQqdWW92fMMg7Is2BKgkzauXUUNa3min0QEJRY-MII9z4BjZI
Message-ID: <CAPrLsA6b3f2pcUTC4MwLKfXMvRgvDYSTOVP-YrPokjdUN2UM+Q@mail.gmail.com>
Subject: Re: [PATCH net] net: phy: microchip_rds_ptp: fix skb leak and
 unbalanced skb_push() on RX
To: netdev-bot+sinfo@kernel.org
Cc: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
	Russell King <linux@armlinux.org.uk>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Divya Koppera <divya.koppera@microchip.com>, Richard Cochran <richardcochran@gmail.com>, 
	Vadim Fedorenko <vadim.fedorenko@linux.dev>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

This was spotted during manual code review of Junlin Li's recent
microchip_rds_ptp patch (with LLM assistance while cross-checking the
RX path), not hit in production.

Reachability was verified against skb_defer_rx_timestamp(),
ptp_classify_raw(), and ptp_parse_header(), and the leak and skb->data
shift were reproduced and verified A/B in virtme-ng using a mock
MDIO/PHY test module (not tested on physical Microchip PHY hardware).

Thanks,
Prabhakar

On Fri, Dec 18, 2026 at 10:24=E2=80=AFPM <netdev-bot+sinfo@kernel.org> wrot=
e:
>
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
