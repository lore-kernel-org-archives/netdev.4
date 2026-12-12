Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797102784;
	b=Zi9ox/UxLfgNlemTkb++DC+6hWvOjnZCCyPNT4PbZ26dSdcuIywBFL25yARBFd9VPLyQ
	 jKyW11NZb6OnUQ+oa5l/HX/vPRPUtefOHuc+zp3FcKPgQ0XiBFPH7QMaJyHzdowmRIq+r
	 tsMSDDcAukfKGoUPzWG6/pcqrYGKtf06SR37YRy/00YnsudLU4UHv8gP3ByTE7prhLiil
	 FYPwp1G7Dcu8eSJw6CwWCVwSF3kPKJf7zKMFZs8YJtvey+zP9KCZuGv3BeLpAtkdSUvsA
	 AN7ogVrfI+5ImAiaiSHnyOO1qbR3zynoQ1yLHzANSIIqxIQdop4t9BWPPF6dqc2zX4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797102784;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=W3KnutItdcIuC/gcOQsqyzCPj9+git0bvrFdkMijYmo=;
	b=gx0t1/S/qmJmIebHVdoZjwVDjzUEFBxpJhiJ+1A4b8X0sJdg7+VZoRCc+B/edVIPKAum
	 O8O7reYmtieHP9qhRPD4env2qJfjZh/OQizO9oZqF/y9zUctquMfNCgss9KXW1As1MV5j
	 nuLhITacKes8MQyXKyFQaA3JkFDKrxFSJsih88XzdX51puz56cqO6yE1FYnMyGvg7xgan
	 hR8k13I58pPVl4GRog6WWK5/Idteaqgkto40CVR4hyoTEfTG4TkX4kk5aYLVUO/4SwSfa
	 mAyWjYxe/jDV4GE9NbomxNf305P8ORM7CyaLCwJF/m9Vlgm/OMW0AuoAlkT2I8wxMVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=upUhXZyL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1408C606A31A
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 19:13:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1408C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=upUhXZyL
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-67be1e468a8so1268798d50.0
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 11:13:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797102783; cv=none;
        d=google.com; s=arc-20260327;
        b=aKkDdbcDX5IUfzdLWUGQDGO6j3+0XcUetYvlhhlzQDjSf9wuFzxfRKdxPBBYMnZTmT
         wRziASFUCwrlTxEdOAZG+QHeKaK1+Y+XzBSGnh3h6caKaDxM2ThY8l5QRmJVDjz4+Doj
         TWLgiYm6XoCl8C6nd882qzvPUR87bjXqMaL8v7a9RMnwK1l9bLJjcf5/cNldzlcGJ35u
         XPrU2d2SoVt+txUAljIIQjyG9uByPA7rYSRITIG5auwhNJ+S62CsK1sDSv9vc8V/nHjz
         qoSlHcN1FtZWp6APPbo38gNH8XGXpDhe9IEYZMyp6PMkXrgRk7DlYt/rACMX7dXuVg6b
         6hPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=W3KnutItdcIuC/gcOQsqyzCPj9+git0bvrFdkMijYmo=;
        fh=NbvRnmh5hYr94wuiTcMuDKJCV7osTBovd+J2TE2Wn6U=;
        b=XUnmyLqMu1h1z00toul+iR18V51dLaze0i7ZtC7IXZnlGC8qE8gT9J8Soh0K+2DjuX
         eZEFXi6Ha82UmNoK9GpxHgbzVqvmOP1b9yz28Yi6ZhQUrK8AiL3jyL1q4fGyI7xQ8Lh2
         MCVm/e6dS0JO6x0tfuWIRYLi1sYxL6bPdVk+Sx4jYyzy6MXNwoMCMD7v06Uh88dce1mr
         KrypUuA7BIxyh7BgQTXQh6VzCgWlmv6MCbIoV6ycZJaV/8W/bDRl+cY2HUNxnEFCeRvo
         jd49iK2VGP98TPsUKvZ33g/H/bjVVLV0szL9lmlWER9PRxCCp2pMEAKGBtUNPlHNTbm+
         TcGQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797102783; x=1797707583; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W3KnutItdcIuC/gcOQsqyzCPj9+git0bvrFdkMijYmo=;
        b=upUhXZyLzGIiK12jQ9UVkaT9XJ+bNOlhOnJynjMG3CT3ZR5tSZxa60NphrP/f4bMhx
         M4g0eC8eHa7HUP55W/Rn3aitFO8D5/aJ7sfstFsqGvKSISxgjpMEzeyGJWyyj27nsA+0
         7xyqIaMz5jQ1gXgX/3Q8GB3G0OWEve733s3qd6s1fvuM5EbMbD/83Y1zH5wSJDenA7sE
         GvkTfSCZOtbkzo4pFLJ2WKSO2nDx8Z62P7RMUQiTDjr7iTb/e3TJrsIhC6mzXSvKHpI+
         OzM+dQpuJj/0htOQRjV490/JQx9UkeesA4dev2oAfYrPJKufQJMXhQxMnWwjGcyd56aK
         y4XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797102783; x=1797707583;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=W3KnutItdcIuC/gcOQsqyzCPj9+git0bvrFdkMijYmo=;
        b=DtBcP7oj496R8+MpzvsoA9dDFHxlhqVMkTrK9UsOijfDivQOZIUVkfzISudfzKCzEI
         DaJEPNFZ6qFXf6s8sqTLvmKRLKVXORXU9yyJpSd6fDV2jNOz80cjphidnwlmaWo5zm0U
         uj4fayAxePcBek9ObWfShqa5kSMUKOQhqxoqztmV/DR1/9g/c+hXChsyP5cwL9iWQgCn
         dVraP9PxmWYaIhoUz3Zp3GDjkXC4jlbxTyvPdES4eIt9MU/a/bNZskccNVimr6TXd65g
         27pr4YAPSvPZ1IZjuoWB3H6epOc0qCZowff4K1z5Zvu1baSw5UwiV7O+zRSqRu35bZQG
         ryvQ==
X-Forwarded-Encrypted: i=1; AL+hErFor1CDPDMmsm+NSP2Dc4UN8sfX/jy64bSlJP0P8jegIE0YGO8bTXjFQdbBdZzm/8k5sGNrL5U=@vger.kernel.org
X-Gm-Message-State: AB4q+uHk7DnXyvyt3SdgvbM+bjRqFnuYnP9j91xa0JpdGbQzPjtT8EXs
	SRA88+MzI9HfR7KKSH9oxLVQE1Tr6H+mm9To5fgPt+iuRhAsJZiiJv36UFSVvOvGwISRXYno7oD
	DpIVjWKwlWj5OGes5hojxXp4c8T5OxUM=
X-Gm-Gg: AZFdTZfCeJnk3rpsRiTx/U4JKrP7dd/gUifwLJGE01Ewksp4nhMx3WmSj2F3ciA5OY9
	KW/Bqo5tReo4e9sb0GblJ3ojo72dZFmyCvU35ycVnb5PX00M9l7kQ9iQ3eyQbNkJEAnc9tjqluN
	KknNHXPqHMgseTXc8xIG/hBFWBwK0+G1wuDo/F32YDXYhkcVN52JUf8SFyqfJfrqgbepjWQEx5C
	LBXnfs/bMzjT67YdJjocfYn/hEuTb9RZR+Mg1OCmayeBLazZsrfhHCCAlqUxNsFsGapZ5ldUQDQ
	PfsNiXUAfmJGSkD0PNYRJz9BB5ktjavP9LuOXdFr9x0raz6YFk1y8QSjqN7gxhl3OV7Hcl+Sr+d
	jNYLqTLFqrvg9hfFbFSKuD4KF8nsjl+WPT98RKEX1AyjUXy23AlyH5pAQJ0Cc/r5rbTmZWvD/ag
	==
X-Received: by 2002:a05:690e:16a1:b0:67d:bdcc:423a with SMTP id
 956f58d0204a3-680644e0a8bmr729300d50.58.1797102782999; Sat, 12 Dec 2026
 11:13:02 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <c445d2af-893b-4249-ae28-765837afb33f@yahoo.com> <8137f0a8-1a36-4d20-b5aa-64c9d8551150@yahoo.com>
In-Reply-To: <8137f0a8-1a36-4d20-b5aa-64c9d8551150@yahoo.com>
From: Gustavo Foletto Mora <gusfmora@gmail.com>
Date: Sat, 12 Dec 2026 16:12:50 -0300
X-Gm-Features: Aa3M54qX6uqzDmhrOCcUVcoA0bP9NXebu5zHA8i0YHfQdX18gql9SNqs0OB6mtc
Message-ID: <CAK+kzgxFwuweUiKEj1MrZcwO1ZK8B6kh6eU+KtEoVmyA0m=Zog@mail.gmail.com>
Subject: Re: [PATCH net-next v23 09/15] net: dsa: realtek: rtl8365mb: use raw
 VID for PVID on family D
To: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Cc: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org, 
	davem@davemloft.net, edumazet@google.com, pabeni@redhat.com, 
	linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	alvin.sipraga@analog.com, kuncy7@gmail.com, fabianotassotti@gmail.com, 
	gabonpivovich@gmail.com, contact@c127.dev, o.rempel@pengutronix.de
Content-Type: text/plain; charset="UTF-8"

On Sat, 12 Dec 2026 at 12:32, Mieczyslaw Nalewaj <namiltd@yahoo.com> wrote:
> Family D has no working VLAN member config (MC) table. Its PVID is a raw
> 12-bit VID in a per-port register at 0x0700 + port, [...]

Tested on a TP-Link EX511 v2 (RTL8367S-VB, CPU port 6 over SGMII at 1G
to an IPQ5018), with v23 applied to OpenWrt's 6.18.44, loopback cables
between user ports and hosts in network namespaces on the board. All 68
tests passed.

The PVID registers read back the raw VID (0x0064 for VID 100; 0x0064 and
0x0002 with two PVIDs in one bridge). Deleting a VLAN that is not the
PVID kept the PVID. On a member port without a PVID, untagged and
priority-tagged frames were dropped, and they passed again once the PVID
was back; priority-tagged frames took the PVID. The error paths were not
exercised.

Full results:
https://github.com/gusfm/ex511-hwtest/blob/177154d89735290a69ec615484020fe3bb603f98/results/v23/results.md

Tested-by: Gustavo Foletto Mora <gusfmora@gmail.com>
