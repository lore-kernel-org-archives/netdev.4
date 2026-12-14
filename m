Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797225673;
	b=l8Thp5MlpqF5AwomnUbtKAwreEelibaV+xz6wAIPipQudkOH5LOnZpekHYqPpQkyvYiu
	 +bTLqtIj1JqH4yDzRI+c+ysuyU6aIF4EVhpCzK5OEc8CTvDvwlbgl+A5sAWX1DdR8kLfr
	 fzUrW61uwArQVU5v6WMbP4v+VGe/1wKDkStNWcON2lf5n7Veh7YLxzvuE2lpDlNRL5JZ3
	 Gecnh5M/oO4R443gWIxqC4Q0QhmpBxcXTbtqxWptF+beGuUClTFhttlNd39a9z8TGrIo9
	 RcswPSjz45YfLxlkIlGWelEz61VrMnb8yMYNXI/lHIkLmm9hCPIioe6WaSKTp1VKhdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797225673;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=pgZA1WBPtb14GOUv8jzYspBifBc1GMqdVeUkSO7v+RI=;
	b=n+7r4TG2C/jXVdKZ7JKG5kThmWdqfYGhzLZjSvUwB3L1BQ8rZmWlAaoFomp4KqZmPsZy
	 sfAbQlgXT2ANZcIUiGuRDqtf7Bz4C/HvPWiUsc6GLn0rNm4uPUeGOVt+uux4y0mHg/Q2p
	 BuG1W+nv8wP5KQqMS4iNxTePnvpHkL06pfdBBOGwHjY33XaE5MYVqV9O/hvZ0D7PP5fcs
	 IEl3Ou8Xf65N6anZnuOftipMiAyHNWlKjsuqQLNt1PsDBlhypKcQBWN1uumc8OWi/47tE
	 zMZlr1ckk6NCDP3eS58SyXHtbvbuSXoOKGMQri7UHY9Y9jTTgb2Uwt42sMiDx6bRRcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codeconstruct.com.au;
	spf=pass smtp.mailfrom=codeconstruct.com.au;
	dkim=pass header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=BwEPWEnG;
	arc=none smtp.remote-ip=203.29.241.158
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 713CF606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 05:21:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 713CF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=BwEPWEnG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1797225670;
	bh=pgZA1WBPtb14GOUv8jzYspBifBc1GMqdVeUkSO7v+RI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=BwEPWEnGiM04BS2KMbrZuMtIPBMSbVZfexJVDr/sN39Udq7jw49q2DN8V72IraORf
	 omAxkoduTLDF8kfGVkDItYjzlZzAVFvxD7VIxoDuf4xkQrlT0+U7zlloIDyLX1MMSL
	 xL6uuI1TFiltAAxKu9aWILH+Tw5fQDXkXjbZAU/cbfGRFssGtbch7bw/Xp3Z2y4yCa
	 Rl4kJ78vxjq4WfjL6Zr3p5+sTsc3tbuREQ8Lt7+zrlUuAGNjbUcMLvOJRRhAa84mF8
	 lhCGeL0L7RgFG7s9PEdBm3nSKG+iD5oJolSOZbctGHmfH2CDn96Nsn3ZAiOWMzinQG
	 ppal9Nspv2+bQ==
Received: from [192.168.72.161] (210-10-213-150.per.static-ipl.aapt.com.au [210.10.213.150])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 6947761A53;
	Mon, 14 Dec 2026 13:21:10 +0800 (AWST)
Message-ID: <7ff50a8f503b24fb7a4b04cc7cc7cd5d52374668.camel@codeconstruct.com.au>
Subject: Re: [PATCH net 1/2] net: mctp: test: take mctp_dev references with
 mctp_dev_hold()
From: Jeremy Kerr <jk@codeconstruct.com.au>
To: felixmarti@microsoft.com, Matt Johnston <matt@codeconstruct.com.au>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	netdev@vger.kernel.org
Date: Mon, 14 Dec 2026 13:21:10 +0800
In-Reply-To: <20261213-net-mctp-test-fixes-v1-1-7e1c1cc87e23@microsoft.com>
References: <20261213-net-mctp-test-fixes-v1-0-7e1c1cc87e23@microsoft.com>
	 <20261213-net-mctp-test-fixes-v1-1-7e1c1cc87e23@microsoft.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Felix,

> From: Felix Marti <felixmarti@microsoft.com>
>=20
> mctp_test_dst_setup() and mctp_test_route_gw_output() take a reference
> on a test device's mctp_dev by calling __mctp_dev_get(). They do this
> without holding rcu_read_lock(), which __mctp_dev_get() requires. With
> CONFIG_PROVE_LOCKING, the first test that uses the helper triggers:
>=20
> =C2=A0 WARNING: suspicious RCU usage
> =C2=A0 net/mctp/device.c:32 suspicious rcu_dereference_check() usage!
> =C2=A0 ...
> =C2=A0=C2=A0 __mctp_dev_get from mctp_test_dst_setup+0x64/0x110
> =C2=A0=C2=A0 mctp_test_dst_setup from mctp_test_fragment+0xb4/0x6a0
>=20
> Both callers reach the same rcu_dereference() in __mctp_dev_get(). Once
> the first caller triggers the warning, that site does not report the
> gateway caller separately.
>=20
> The test fixture already owns a reference to dev->mdev, so no lookup is
> needed. Take the destination's reference directly with
> mctp_dev_hold(); mctp_dst_release() is unchanged.

Looks good, thanks!

Reviewed-by: Jeremy Kerr <jk@codeconstruct.com.au>

However, I would think net-next rather than net for this.

Cheers,


Jeremy
