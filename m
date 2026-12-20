Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797729202;
	b=kpjRomPej8oSt6I5ONDd5i+MwyWbjSXKT/4PWOQCGxR/yVPgVGwiaNK16PGUte04gZnm
	 7R29dwnFyLEB3ntql/ptoP41ahg6aD5RsypREkg2x6fp9zmvQEgV6HnPbt3J8cahNN6Qq
	 n0Vsn9coCA6irp8j2jAnhe1ilqAkAT+4vP0GdjNcW0rduY6dAR+5OKr8juRVcXgReFl2X
	 J0yrJBTN7ABQyPN9778hYkML4FnZo0cbyenHbEPyz9oWYdWhFb2D7RvcOGfWK+qYiHFpH
	 WPBDQFamvGlM+Z1xrUnjMW876duHD85r3jQltCX1tnJvKWLtcz/KTfJMQ0INIKhw4YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797729202;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=jg6+BaS2UTvxT4/7Ony13/eTrjPa7VRRJUZug7e5YTQ=;
	b=Bo8v2b9S6TChxToKReFFe5zZaRDluwXiTWteiSpfuKIsa5PO9WsWSbVTID8+7cUeOZwo
	 /fX0C1jTrJ5MvYzmly3dWjooQ28ayX7HpE/8uXfWXFk1MSuVffQ/fL0UvSm91FpzJh9r0
	 tXW2H94Yvtbs0yzO19G+6wHLsXvF5hGNihLgMcRJ4pVKYDA4atA8S4pWvEcTJHfeJTnYK
	 qz8sC2E7FOqb1Yty3fSiw3TCiGeeqPDaYrzXx63A+TjwRWg9k8mDB/C7OJWui2eEfh2up
	 JacOYnfiOIzlk6ui04yqkbHS/yNvDus84CfZLQHsPeolzGQw7Pzk6V18Oc32u3gjnWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nj363bi6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C34C6606A32F
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 01:13:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nj363bi6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18CB31F000D9;
	Sun, 20 Dec 2026 01:13:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797729202;
	bh=jg6+BaS2UTvxT4/7Ony13/eTrjPa7VRRJUZug7e5YTQ=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Nj363bi6GLo8bq8HHVE+5c9vDrBHkYekl+tWMurYUCAW8zfCWlcRawx/gfON/UUMX
	 QXbYtCJyyk0WTiVr9dbZCSLVyXtZevlZQHrZ4vfbQKJ19AXqn2CUiMQTduQSQxDBEP
	 sMbPo3KARp0400gEqYLXdGR5Qo1AgRJHU0i/5H6lO6ru6r7ks897uJyzkp4tttMsie
	 js4J0ZpRi5SeGhsgbM7d1SS3akF7BWbF29p4MjXF1hmhdZbt348/fes0AH24IGIdOO
	 whk0ouItjPT+AilEyMULcbcTl3NNcBDZobXrFLL673OTuiyDdr0M0Y+65VJYfjoIDU
	 GYuB9u0aTx0SA==
Date: Sat, 19 Dec 2026 17:13:21 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <zajec5@gmail.com>
Cc: "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Andrew Lunn
 <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>, Florian Fainelli
 <florian.fainelli@broadcom.com>, Jonas Gorski <jonas.gorski@gmail.com>,
 netdev@vger.kernel.org, Rosen Penev <rosenp@gmail.com>, =?UTF-8?B?UmFm?=
 =?UTF-8?B?YcWCIE1pxYJlY2tp?= <rafal@milecki.pl>
Subject: Re: [PATCH net-next V6] net: dsa: b53: prefer CPU port 8 when
 available
Message-ID: <20261219171321.65cdca7d@kernel.org>
In-Reply-To: <20261216125615.11734-1-zajec5@gmail.com>
References: <20261216125615.11734-1-zajec5@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Wed, 16 Dec 2026 13:56:15 +0100 Rafa=C5=82 Mi=C5=82ecki wrote:
> Port 8 allows using all switch features as in opposite to port 5 (& 7).
>=20
> This change may affect devices with multiple Ethernet interfaces &
> multiple CPU ports enabled (like some Northstars). In general, network
> setup refers to non-CPU switch ports (e.g. "wan", "lan1", "lan2").
> Setup may need adjusting if it refers CPU-connected Ethernet interface
> directly (e.g. switching from eth1 to eth0 may be needed).

Let's revist this after the merge window - unclear to me whether
all the discussions have concluded and there's no ack from Florian.
--=20
pw-bot: defer
