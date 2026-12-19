Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797638835;
	b=Bw+Xj3h790uE0MQwyudPJ4ni8Hm2eBXY1TYVY1i4ft1vMgUzDFrNL/zZcktvlDmtt6Qa
	 ZBhsEOiigA9vqOnoPeZrSG1/yBhjn4qdfNnZQkC8hwHsmONVfLT2k+drMx+MTrBELcsio
	 6gf2qBs3x9v1lgE8y+OF4Cw3Jqig01AwDuieajPFxDgQAA7QumxIa9AwBjRrSA8pFI4Bz
	 zBGEk80EgolRT9oOQ8yZ3/RuRgHca3sgxoLh3n7ZSdZF73G4oOoJmoa/DJU9+0gcYdO6L
	 4IeJJryR1MgcPxQG63xH+6l3rpYR2HeHoPzSZnochAhSrbHZVRvsGWp1YmPB4UTnG2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797638835;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=DKBPng20XqBJ5lQpj+8THViku4GOildt3KzpPoOM3rY=;
	b=KTWfs/xG0Hodt7Z91LwoXnujCDqzaVz1AFnnH7p91eouIFWXJ2vezBupu7Lazh0bFuq/
	 MYphfXc8OCUEGlH7Te1W+8Ci0lXGQ4qX6m/0MXJFzNlDt8Z9a+b0JMYmfS6QHz0aQr7ZE
	 Ne6SoNDBxLPaGvjWEZYMLMztP0LNCjPH6hLZBSbCDJ1u0hG22BIqUYNPCParInVPlF2Bk
	 zmTohJEBHQuoF2kDs7DEmjgVZ/s8RGZxRfHzKlk6w1ui97A5/NTWkBUTcsgbdcT+L74e0
	 c0QhvLEJQK8kxFj7LlSfDEFAwCiGtrzakG1/ehjr9qlHrQ9rBw251K/4mtITwWIipVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IdTxm2mA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D62FA606A32D
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 00:07:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IdTxm2mA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25EE21F000D9;
	Sat, 19 Dec 2026 00:07:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797638835;
	bh=DKBPng20XqBJ5lQpj+8THViku4GOildt3KzpPoOM3rY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=IdTxm2mAwx4F3/TTw/4d0sUbFhg2Zd7eqkQnZThTry01yPbxsgvKJ6TqpOAWd+Qwe
	 LQ16Y12X5CfW6hiAYKFVLg2cb2SpXdr708Lynf6p7KULjok/GPiSLMwvHLS2jGO2hk
	 /mvSt5Nt8bGH7FUdlB/AL8AayHII2QJkS3n+lqYQPZxVJRHfjOstsM37BOkkPlLgfA
	 xn+OXW2BTz9tV6hKQe/3G4X6sbeAwOSYZWpJHJmSrMa996Y2ARN6N34TwQ+LB2TWlV
	 xDa2WOQyJhnqZ3/ZQwlm4ZFiJiNnchr9BuJZQRVWhANdnJ4qt3jwdHJvHF5aUsndbO
	 9LmP7Q3YOGSBA==
Date: Fri, 18 Dec 2026 16:07:14 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Cc: Andrew Lunn <andrew@lunn.ch>, Christian Marangi <ansuelsmth@gmail.com>,
 Heiner Kallweit <hkallweit1@gmail.com>, Russell King
 <linux@armlinux.org.uk>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 kernel@collabora.com, netdev@vger.kernel.org
Subject: Re: [PATCH net v2 09/11] net: phy: as21xxx: Restore the LED events
 reset by the firmware
Message-ID: <20261218160714.1930de3b@kernel.org>
In-Reply-To: <210f5205-6a68-445c-8ea7-5c70629eefcd@collabora.com>
References: <20261209-as21xxx-fixes-v2-0-a867366a7806@collabora.com>
	<20261209-as21xxx-fixes-v2-9-a867366a7806@collabora.com>
	<ee2c72ab-41ca-4213-a37b-5e3c069c32ac@lunn.ch>
	<210f5205-6a68-445c-8ea7-5c70629eefcd@collabora.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 9 Dec 2026 19:52:39 +0200 Cristian Ciocaltea wrote:
> >> Fixes: 830877d89edc ("net: phy: Add support for Aeonsemi AS21xxx PHYs")
> >> Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>  
> > 
> > We are getting into the territory of net-next. You say this is a
> > prerequisites for doing autoneg over IPC. So this seems like a new
> > feature, not a fix.  
> 
> Doing autoneg over IPC in the following patch was the only approach that was
> effective.  Regardless, we can move this to net-next.

I'm trying to quickly wrap up our v7.5 PR so I'm going to apply first 8
patches now. Not immediately obvious to me whether AI bot replies to
patches 10 and 11 can be ignored and don't have the time to investigate
myself :(
