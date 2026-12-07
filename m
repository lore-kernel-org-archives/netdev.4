Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796620160;
	b=14nFqNKF+U8RhEpTxq/MAzsHHj20W1Oa4yVVJLPif+VZbkd84sxUTNDUVJn5fDy7fmgw
	 ZiCxQcwDB/VxkBxYsWz2ovzjnk1b8urUy6hfJMIFtF+1ymRlz3JgEp1oKHJvbgvkLZSIk
	 Wp/fLBzK6PwmB4GbSCw8qfSlWiG5xQzIja2U/a4tyRDNLsEk94HN9GmpGU38f/bUgyGS+
	 Es4k6HP6SK5P7Vl96L5oPoOb2mxFP/LGx3F4wlx4xUzO4wfcfdH8QQ0FWcatmJQ28zHtl
	 PgQmpxyUSVKfq4kuSqsEMMsxr1iwi2AzTSilKIP1GobpwvvlmbJZe9X/YZiExD8t2cQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796620160;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=y+JYsty2Kc1HSjlAoIzjfxQzQEC/f5gdAvU1nPK/qNk=;
	b=p43UzPPgRAdx2zb8kLI98J0BXjOZvhepgEcU6y+QEBC2cI+FINvJaQQccLtzVtWE2lv4
	 OIurbpnfb/ipjP+QBaWY76nCz99dOpxSUHoNox9D2ac9z/9MXyVlz/V56yuBZxC9tb8nu
	 8/YF6+qYrtUFYYBn/jW9h5pyr5k/BiXatStnPJ8Gx831nFvsYSuELlMOSDK/H9rWaA4Xr
	 JnP4b26aPhosWMTHyaOuoFNhQlRL4KV9DZKNJ+Qw4BJw9NYy3vbonW30kXhCnIJITOB0G
	 xc5Vt0EmM5Kb/+QvrBGuLPI3eutB6pDITZDiNmgqMyPjKceXgrD/8vG0VsLOSDnqLbA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rMJdOaSF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FFF7606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 05:09:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FFF7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rMJdOaSF
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b4cd576f2aso20865947b3.0
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 21:09:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796620160; cv=none;
        d=google.com; s=arc-20260327;
        b=QlGuDkW35Fxr6v/Twn8U/RTigvQu3mNeAaUpD6pGjucVGG1ACIOZC2VTQClHRy0Pqm
         KnEchhnheOTkuhp3f/NvDzmo4+5X0N9QujpLjorlQ9jXxQ29AQlHZSB6YEtgJtKWGT1Y
         ZxwC44qWMgjUQD4PhiFjmwb6X1eMjmYQcQCuweNEWItj7pQv2CJuNvHT23bJ1LEc7K+o
         megAY+aGVVnXEvTOPTrCFpxAufsPdYcJP0F4Wy1JIwkdrfLqOYU3XKe/abHkoXjPbLeD
         0OQfh1CQAdpUAasizT3wEC6ks1nnDsBBftZgDL4WcLjwelN4OVHlMS6pg/pMpUVnvPZL
         3g1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=y+JYsty2Kc1HSjlAoIzjfxQzQEC/f5gdAvU1nPK/qNk=;
        fh=Z9hrjT1YNMB59bEHwkh0klu+f4uXS/BglLsThgvtiHY=;
        b=dVVaWoHATTSRvUtT3Z5AgYA3HVsVbdhwRVnBZYp2PuZESPqweYjzTOtHaV1C+HTgwP
         DquCGlydtDGsu++MuuFGaxFTVJ02lQ2zcsRu7bbzcJpuly56szpKpFW5A2UaxhuzDLYh
         3I6BEp4rA8F4evrZgBF6A81+twYR6+rw1p5CwaQROmrnlkms+OC2Jmg+Sv4kOyxBBwWn
         G2Y3I/GoUX/eLUlTLkdKt3MYPTEBaBxFK0mPBGU94qdWVmSVO278QK5zTznDN7LvVCZj
         eqSxTIkINEhD+L5Brm9wdT7hIh4++7mQL+5BzLftVbkF54OhSTg7RtBKQR6Z426F9+CI
         wEFg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796620160; x=1797224960; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=y+JYsty2Kc1HSjlAoIzjfxQzQEC/f5gdAvU1nPK/qNk=;
        b=rMJdOaSFpfzoM9MIqWcPx3uYJXco6McZr5jm066dXTwfZBASNodTkQrb1Pk52FLnSY
         oNh/CPEFQdE6xyZGolnUT2fOWqRaepAsYVcFlCak+C9nanCdg+oQOj2zip7I1Iq5OZYH
         lpBBTdyKutkjfP6093mEQ3rPv4ARvic1rngTlAgz2QtPlTFDvSOUz9fPwgAkuFSln5Xt
         t6AjswBSda9J4YUyOzKHMenaERpdhbBryvQ7sg8Yv0bkchnw+TNkl5Vv1g3uoWxYyAxq
         eOUHhf96xRA0+BaPVsEwUNktg0wah+wc6lV0++9YCFmh6c7fy71gOrKNmvNTgWXcWuE+
         20PA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796620160; x=1797224960;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y+JYsty2Kc1HSjlAoIzjfxQzQEC/f5gdAvU1nPK/qNk=;
        b=1djS5WJHxnU0hNLkwoti037xzZtZFawQPMe7MB9Nx6J99b4xCvDDKhnDbt/dEAxu6b
         q8zGMqBlKkEShE7rxNCgZ2u0VVcDtkKQtYdsHfbIsIZpKr0CRZLO3RGLNtjxN2QQMmnJ
         fdH+sA1EhB0tTAeUDnzJgVY5orVSAY5H68nFkA13lxDlG95Od3zmpEhZR9303C0ls7hy
         uh3nbLTRlwqNJq48VBjz7I5V3Q9mUVocrTS9Na+QiqzcxruocYsM3ImFJY22MhPzltVu
         /nKiZPpB4/HPpZk2JC7rGlOjbUkDFSvTkqcbPiH6VTJdKmYiluZfT4hFK7t95VTeQhhI
         gnWQ==
X-Gm-Message-State: AB4q+uE3Ak9KYuhUXNh5vZs2qPmabG3t7oVxzhdpo4wTqufinqhfttnK
	6ZYU3I9k1bEVAuVuz9J0764JUaMn0jV4YDG9d28E/OqDbjO+Rn8flbOBfOhxCqEc3Xb5IIXGHSQ
	W9kIrXE9ql+gi8MwcIJ2HVrJUNUxmGdU=
X-Gm-Gg: AZFdTZceTok3DMZ4FVXRIdmKTc9slrgRIBGhQhDNakGBwfJv6xvxgGGojt39k1+ERx2
	9EDwyJjq22dLG5dGDy9O17aOHzk9OVqxQr6emkULHvL531RPx/cIiLnWo3DYCuN133Ryk+2njpV
	JlJ0eu4cJHq+yH27J0HeyL1tpsU4CjcKfjLo69YWJyuDRXt4/+CI210deNRG1qXaDiZLDeApyct
	kt7di8iKvCTuvWGWXmQgdM/3+C4IZQCFd6j8Z8n1p2p2LG226Zuliq3ypybeD3jBLZoUqTwRCIn
	TqTyIeTzs0dXGwdFX/N/7Q8jlRo3FGU004UFbUrqoTtwtgraHKOFYVI5edRHMjUzbqyeJj5A7JL
	35Jx/7PXAERB8GV5fDNTSisXsu2TCEiomp1fEs3ZRfuzQj8AVeMEgSCbMx/BfucCOEdHw/L8=
X-Received: by 2002:a05:690c:744a:b0:8b4:f46c:cca3 with SMTP id
 00721157ae682-8b660638315mr41185997b3.15.1796620159644; Sun, 06 Dec 2026
 21:09:19 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206140301.13740-1-asiyee994@gmail.com> <3afe1ef5-e271-454d-8fbe-274b283218e4@lunn.ch>
 <CAK77STCY6j=CqapwjY-jbfiVs1nuJu0N_x9r34tO+2xZy07T8w@mail.gmail.com>
In-Reply-To: <CAK77STCY6j=CqapwjY-jbfiVs1nuJu0N_x9r34tO+2xZy07T8w@mail.gmail.com>
From: =?UTF-8?B?TXVoYW1tZWQgU2FyxLF5xLFsZMSxeg==?= <asiyee994@gmail.com>
Date: Mon, 7 Dec 2026 08:09:07 +0300
X-Gm-Features: Aa3M54p8uFFoaDma9K3katgPtXZLLguvIbTJfkZYATVzyAyPxLgOyDzSv4rOsRs
Message-ID: <CAK77STDKy09LATNqw4h7x3xRZ2BNmRVoeC_pP0LGD5JpMj3hFg@mail.gmail.com>
Subject: Re: [PATCH net-next v2] r8169: handle PHY read errors in
 RTL8168H/RTL8117 setup
To: Andrew Lunn <andrew@lunn.ch>
Cc: netdev@vger.kernel.org, hkallweit1@gmail.com, nic_swsd@realtek.com, 
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

Sorry, my previous reply was accidentally sent only to you and not
to the list. Re-sending with the list on Cc.

I'm withdrawing this
patch.

Thanks for the review.

Muhammed

Muhammed Sar=C4=B1y=C4=B1ld=C4=B1z <asiyee994@gmail.com>, 7 Ara 2026 Pzt, 0=
8:05
tarihinde =C5=9Funu yazd=C4=B1:
>
> Hm.  Substituting a made-up value just hides the failure
> and the TX LPF change has the same problem.
> Doing it properly would mean converting the hw_start and phy_config
> callbacks and their callers to return errors, which is a large change
> for a failure that has never been observed. I'm withdrawing this
> patch.
>
> Thanks for the review.
>
> 7 Ara 2026 Pzt 01:56 tarihinde Andrew Lunn <andrew@lunn.ch> =C5=9Funu yaz=
d=C4=B1:
>>
>> > @@ -3905,11 +3905,14 @@ static void rtl_hw_start_8168h_1(struct rtl816=
9_private *tp)
>> >
>> >       rtl_pcie_state_l2l3_disable(tp);
>> >
>> > -     rg_saw_cnt =3D phy_read_paged(tp->phydev, 0x0c42, 0x13) & 0x3fff=
;
>> > +     rg_saw_cnt =3D phy_read_paged(tp->phydev, 0x0c42, 0x13);
>>
>> So you have decided an error here is actually important.
>>
>> > +     if (rg_saw_cnt < 0)
>> > +             rg_saw_cnt =3D 0;
>>
>> But you think the best thing to do is silently continue, using a made
>> up value? Do you think this is actually going to work?
>>
>> > @@ -815,13 +816,15 @@ static void rtl8168h_2_hw_phy_config(struct rtl8=
169_private *tp,
>> >               phy_write_paged(phydev, 0x0bcf, 0x16, ioffset);
>> >
>> >       /* Modify rlen (TX LPF corner frequency) level */
>> > -     data =3D phy_read_paged(phydev, 0x0bcd, 0x16);
>> > -     data &=3D 0x000f;
>> > -     rlen =3D 0;
>> > -     if (data > 3)
>> > -             rlen =3D data - 3;
>> > -     data =3D rlen | (rlen << 4) | (rlen << 8) | (rlen << 12);
>> > -     phy_write_paged(phydev, 0x0bcd, 0x17, data);
>> > +     ret =3D phy_read_paged(phydev, 0x0bcd, 0x16);
>> > +     if (ret >=3D 0) {
>> > +             data =3D ret & 0x000f;
>> > +             rlen =3D 0;
>> > +             if (data > 3)
>> > +                     rlen =3D data - 3;
>> > +             data =3D rlen | (rlen << 4) | (rlen << 8) | (rlen << 12)=
;
>> > +             phy_write_paged(phydev, 0x0bcd, 0x17, data);
>> > +     }
>>
>> This change is also dubious. If accessing the hardware has resulted in
>> an error, you generally assume the hardware is dead, and return the
>> error up the call stack. Why did you decide to keep going there?
>>
>>         Andrew
