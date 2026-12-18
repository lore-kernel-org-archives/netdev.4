Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607602;
	b=TRNP6uEMAnj5JTvAxHuy2p/LOYg3y2Q1I+u0mLeaEtWnkbl1h67wXm5NFudaP61OIiwC
	 TX4AT7mMHZJMKOtPlKExsyMTI9txvovBq1VV8W8Y1XeHgCK8yamwjwf/OQzsw7gnnCGzD
	 c6+BJWQv3cQitxoVsEEfqrCuzDF+HwraiaJouRWEfOs2NT6HrUCHKCYjYZaphJ4GoqupG
	 GHprzxYW3ffV8OED3oqJSgko3iQA0P/OTFTAT0mwFZ7M858QpaKW2feSEb9ish7C8yoP8
	 B/Vd0ToS3Q0lOBKmMWt2B4ShAl1z90zI9ZMIh8EmFwCUwl8GugORf5RK3eHVjWE91xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607602;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 To:Cc:Subject:From:X-Mailer:References:In-Reply-To;
	bh=0xuW1fZzmhf1fj/VTO+3kpkkQSPJ0+EgcKAm4fFQyFM=;
	b=FeW8km3QaFmvWGtjLWX8D1A4AyjgeDR8Gybcn9Mfl2yOaBe/tTYdyi3La9TfRjwzVXwD
	 N1OUuH7VapXAeiXQQxmojIRExL/3Qltl/pxorDpAHiaNtn+4R0DgAntkyXxFV3xI6QyMX
	 js1oqC1ExUggcfRzLhlHYtcUUczvcPTlzb0HMUvLZnS6tLmOM18UIMh/6XOiF4vSJbxBu
	 heZXta4u3SU3XW4uxQQUM7mETRIx8kl+oCsu6n+NqmesHuvpsjAA+d0I4u+bM/oe513Gd
	 ofkykRIdRDfhO9iThXiIzPOcYvGepZk89J3ZyE6R2Ykm1BSQyQJyDn8QLbmykj9S/Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=AwhxnQup;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 982E1606A698
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 15:26:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 982E1606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=AwhxnQup
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1f1so2243204a12.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 07:26:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797607600; x=1798212400; darn=vger.kernel.org;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0xuW1fZzmhf1fj/VTO+3kpkkQSPJ0+EgcKAm4fFQyFM=;
        b=AwhxnQupcC5nigCUtuvI2/c/Q8Ae+g8UHJrhS4Ak1QVu3cbpWpdUmATRYJ2Z8JWl1m
         TGUMGiPPYWYAlVhSsWboL7JbRxv5Ocn7VfK7SJZIs5Xfy0m/JzLOZQvYqE8sAoNBRq/i
         IWte8zglRRSGkWof0RIa590tYsdGc9LwQgcObCPw8YuW/hzI3N7Qg+drSJr3dfBffzYD
         fblPQwnYVRH2i6tC/CaRBPVk14vua7MOpHSQgFLsFWffZTj/FfSp95aUilXPEoMQlUjF
         DhIrSJPL51LMpNnvy3AXSXVRHArmyKZBqesdGlfbdyfC8rtKhVVFDeA2+dpEEi35ytBy
         UCog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607600; x=1798212400;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0xuW1fZzmhf1fj/VTO+3kpkkQSPJ0+EgcKAm4fFQyFM=;
        b=0VF217HYLOz2AWieGxnHKaIR8qMhRxAyf/SIGu6fPySr9wfJVfEWx8nwdKx3mKBeTO
         TKk92xn4nbKUmYpnjV3n0zNsYHOx7q8NSGXzMoRBBQ08YOpU9iR8ds1GSiUu4msnnbnk
         wF/E0R9XbidCiB2yfXzcIkt4940jlCp/U43CBD15tIqbcA2BmmmmT4l6A+DtZ+Bk3uYy
         RCXjxUDYpr7iH4wqm19ESud280Fm5lk+EEbRK6j3VwqWCt3A0EsHFLy2+zpzyElssUrK
         0jz+d1oiOdPlFl8+GpwktvKoybJGZ4NQzTGRKjzssO+P3DsoUVnlWlDLwNamu6uAkp2L
         w4oA==
X-Forwarded-Encrypted: i=1; AL+hErFTTbwEKjJq+Nx/pqkBeXGHaxHM1wsaNA2J/SULWbbAbz7ypWWgR+aprOaQifm2XT1A9RIwrPU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGV4mCu1kOenlfgPAEU4GWuHpxVTxCauNEwgQyo1agCrutB4YOn
	QmKx7r4vErdkxINrQkIgo292cEy0ltm6xPprLqJvzisJQL9btPb0x1d/JCe5Ilo3iA==
X-Gm-Gg: AZFdTZdXTB9xAVxHQoS6TKeewKNnrpfhkoAvcp8FdXZnv1tr8Jf5a111JGR0/5YtYsC
	XYAQ9W8pz6QFlKnCBRYHkXNdzXrvOJTN5SSTFJN1c3vpLO5urzfhEZQTZZjKBeTHqRhrIWKEx5p
	WW/qQNHc2DmS9gJIhSOZKydeWlw4UBEP7kcL+IqHUXf/Np0j9HsplXXfRN7801tnYQGnnI/THj2
	I7mAmpXRU1ddwadSEWK5T9ZvBCLoCG+7gaWPIB/FSfDgXtbF/9Wb7MJni3gYSUPaBKsXHPhlxvO
	czOCNJWLPOEvRoYQLa77rD1vnHQA/kpigkgmNHVf+HeVl0O8WkVu+DQe/CmxFDdpas/VTAkYjnr
	kaeqYBTSNAwnk3BDbGiYegHOSodD50LB2Jrot+FXiiVQ3BtBZgQC+9gc20SIUkGGS5bEI3R/UeY
	4Lco4Rh0E3x20ErOC1eccszNnucYn8MQ8OqK6uAjTHByqr5CmLyckBvyZ64yErz8bPc4Gfzb3rN
	IwWlxsDfdINd0bAFYA53ysSYo7/klplFMzAmOKPk2RsoApv8tJfHaMsRHAfPObo2cUR8dTpBss3
	rkwjHqWgVAOUa2Hpe30LimX6/A5pDbb4KNSDcEXV5QgJgyjxjmVXMy8x/H5XyZvXKGolhJaQkPF
	h3IaOBQ==
X-Received: by 2002:a05:6402:3553:b0:6ba:583e:8ca6 with SMTP id 4fb4d7f45d1cf-6cb3557c5b0mr3485070a12.30.1797607599893;
        Fri, 18 Dec 2026 07:26:39 -0800 (PST)
Received: from localhost ([2001:1b81:8ef:a200:250f:209f:fdf4:5c77])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805650e7asm3959797a12.7.2026.12.18.07.26.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 07:26:39 -0800 (PST)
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
Date: Fri, 18 Dec 2026 16:26:37 +0100
Message-Id: <DNNYPM2C13TX.3E0XCQFPD1H5A@9elements.com>
To: "Andrew Lunn" <andrew@lunn.ch>
Cc: "Jean-Marie Verdun" <verdun@hpe.com>, "Nick Hawkins"
 <nick.hawkins@hpe.com>, "Philipp Zabel" <p.zabel@pengutronix.de>, "Rob
 Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>, "Andrew Lunn"
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, "Paolo
 Abeni" <pabeni@redhat.com>, "Heiner Kallweit" <hkallweit1@gmail.com>,
 "Po-Yu Chuang" <ratbert@faraday-tech.com>, "Marcello Sylvester Bauer"
 <marcello.bauer@9elements.com>, "Russell King" <linux@armlinux.org.uk>,
 "Tan Siewert" <tan.siewert@9elements.com>, <devicetree@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <netdev@vger.kernel.org>
Subject: Re: [PATCH net-next v4 4/6] dt-bindings: net: add HPE GXP UMAC
 Ethernet controller
From: "Michal Gorlas" <michal.gorlas@9elements.com>
X-Mailer: aerc 0.22.0
References: <20261217-umac-v4-0-5b09ed224277@9elements.com>
 <20261217-umac-v4-4-5b09ed224277@9elements.com>
 <81851d45-b24d-4931-9d3f-b8a64665235b@lunn.ch>
In-Reply-To: <81851d45-b24d-4931-9d3f-b8a64665235b@lunn.ch>

On Fri Dec 18, 2026 at 11:01 AM CET, Andrew Lunn wrote:
>> +    ethernet@c0005000 {
>> +        compatible =3D "hpe,gxp-umac";
>> +        reg =3D <0xc0005000 0x100>;
>> +        interrupts =3D <11>;
>> +        resets =3D <&gxp_rst 7>;
>> +        nvmem-cells =3D <&mac1>;
>> +        nvmem-cell-names =3D "mac-address";
>> +        use-ncsi;
>
> Shouldn't there be a fixed-link node here?

Yep, will add it.

>
> 	Andrew=09

