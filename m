Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797706075;
	b=zMw+2bPx6Z5rIym+ARXo26eBrIfvhbGcGNCXxniwgeFc5hdDtAnl6tV9nJkwVaHAs3dF
	 XVNatiNoVsGCKaeHVsEkDC46CM1KFYirnadkcC0KCP7xPgA64IYxAFBaiGpWh4tnUyzbb
	 BIK6bWz3HPAj6uNO/NcIti7Ktfr6fpVh74dvKo2830ThKTN4nJgTZCY6ELoLRJVWLcNRm
	 qMcE4u2vK/4wF3bzeeen3TuFUmbP/ROrBXD6P0/DhRt/BlV7Fa+jPqp8dXwXQkXTwplxi
	 qljJ3eB77sMcIsY2puY9oA/zmzW5ni33qeGjyLd1x1pA3ieDY6BlU3sguv4BmtqJ6ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797706075;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=3rnN/7snu2l83lRf8m94qkSu5tKB3WuL2qta8X3z9gc=;
	b=NF5sglcE6rmWppoJxFxih9fj7LAzxawuArJ3olJgqdlu33akCo6n2DhZGSPCixEX4aPA
	 KWFsH9QN7DODiJpw0srxneNVQvVtqfAC19lepq/M+KkDURv/tzbCQqc+/Kjj4yrvODSsK
	 psxoL3j1UBCC104OzGVfg39Os8RdT0tZNR3pz+VZiFiOXD13FrB6dqNZg5UOy5xLrh646
	 8LNbKifCSiNeaw4H+FqQ/RDjLMQQxthiAI8tofbr5uEO1MQsSc4pf+WqKFMfpXMATYpW8
	 21D/ccauYNZ4upyHg6O7Zn+BV6ohEnLx9mevl7tGEm47Yp3MsIcP0v33UnecmPbqJFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="j/e3WAB8";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A802606A32F
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 18:47:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j/e3WAB8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 905211F000D9;
	Sat, 19 Dec 2026 18:47:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797706074;
	bh=3rnN/7snu2l83lRf8m94qkSu5tKB3WuL2qta8X3z9gc=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=j/e3WAB8RUeQQjaF7Y3DQLw6UD+UAp5pCpTabuFs6yY5zcoXVl62j6XlaikGiP0Lu
	 Sa+A+K6vVBL1KMf+7HmCNfN9TwhNHg75T2XE3X+oBpaLSb8iLuEKzRwJt1tshgwIDI
	 1PorV1J/xnrEUZYtbScTzHFKCxmzx4xmkRviqeBaohfhL8jnIV7xR3/lWCMqoZr8HT
	 3t2Hdmwv8VXtUIXR0jMIQhD+jNHbHLX7c6QjIP/yjbxgAOLHI9BVRu4k+BI2nzDtGt
	 VEO26Tk0sONrEQpg+LOTPKMXBOllxjuj3AQCogEMPVOBG/s/KIrVBkzLLAVFH3l/hR
	 8HGQp3xYe+BeQ==
Date: Sat, 19 Dec 2026 10:47:54 -0800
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
Message-ID: <20261219104754.319ff9f4@kernel.org>
In-Reply-To: <823f9a0e-dd54-405f-9f62-26b9c7180593@gmail.com>
References: <20261216125615.11734-1-zajec5@gmail.com>
	<823f9a0e-dd54-405f-9f62-26b9c7180593@gmail.com>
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

On Thu, 17 Dec 2026 09:25:56 +0100 Rafa=C5=82 Mi=C5=82ecki wrote:
> W dniu 16.12.2026 o=C2=A013:56, Rafa=C5=82 Mi=C5=82ecki pisze:
> > Port 8 allows using all switch features as in opposite to port 5 (& 7).
> >=20
> > This change may affect devices with multiple Ethernet interfaces &
> > multiple CPU ports enabled (like some Northstars). In general, network
> > setup refers to non-CPU switch ports (e.g. "wan", "lan1", "lan2").
> > Setup may need adjusting if it refers CPU-connected Ethernet interface
> > directly (e.g. switching from eth1 to eth0 may be needed). =20
>=20
> According to patchwork check [1] my PATCH fails to apply:
> Conflicts with pending/net patches (net-next-2026-12-16--15-00): error: p=
atch failed: drivers/net/dsa/b53/b53_common.c:2903 error: drivers/net/dsa/b=
53/b53_common.c: patch does not apply
>=20
> I cloned the latest net-next.git [2] (got da33363d4e38) and tried
> applying my PATCH =E2=80=93 it worked cleanly. Am I missing something?

patchwork was broken and serving errors instead of patches from its API
