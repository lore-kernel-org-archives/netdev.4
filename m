Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798595097;
	b=28pNz1RyOD9obTXCsL8LDgRmLUfDiAnr2RiVpMS+BrEgekYclJSuo32teungpl65LnMd
	 UsHXEqipaRWKKHHmRmSa4oqrjJ3OgjvYMll113yrZXJNuZU8P8CEsJtywmh2eBUmXvPMz
	 ibtFtTGJzU7c7EAryNdrKTVKX1yv2UCtwsLMX+d2UVTyybesGp3/IiaBkwwueItKLJ45d
	 BcJqDN2jEKHJVFGtp9EuFbmlS3hXWT/rxjloan7DtUyQhpOmc8wMT5xEzKKPdal7XO2ie
	 N2gpxYevhhsVWn3ussYJpd76+ltrcm+JGw1AX89g4jne/jy0EIqevMh8DCM4gOZduNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798595097;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Omen3IuczDNVl+dSc5VwSt8hjlZTuhXZ0JlJwXz5zKw=;
	b=f0cWPszXHHKk50LHb/vKzvYXbhiiuL/4vZ/fJNCc7SG3kpH2I9AJOpo9HS5D0CF0K0RN
	 gsAgHzBv8LSGcjOThvVibz2G8Mh2LSzkO4o97HlzVdG8tz+0kTEDxsoTegUKMRiLvd9jm
	 e40CMFSplKGTzwU9yEhb2jOf4pxFyvJsAPfP2rAI0rRearCatRteEG89EPFBEif3aL/Q9
	 UUhXeEyCbgaxVCg+wX5G8yR9GiozgSELmmatUlD9z2IVyU4+yen1nO5q2tqQvsTHviXhh
	 fmQIGm5vcpMPfWGlHl6X4FLhFuQC/lyY+1wi8sFusglZ6zhR6s/+7Oy+2BpKqU/nafg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XyxzYqQQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26DFC606A335
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 01:44:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XyxzYqQQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9997A1F000DA;
	Wed, 30 Dec 2026 01:44:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798595097;
	bh=Omen3IuczDNVl+dSc5VwSt8hjlZTuhXZ0JlJwXz5zKw=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=XyxzYqQQxVval4vwEORFgyIEeqUuVOIdVSapmjjKYL8v0Q6dltSiFDcUmNELadyHL
	 sdWwkcSbxzS808pgpF9HDi/A5SwLiSCcLUvHdij1MBdOwGCD9Mwzcc/bPVCsbEySU+
	 TNmdLjJOwenyvkE4BVST36hQrDV7zJ3DrZcldZ1ct4sQonaaXIVeYO7QYUbGFojYeF
	 RUpHvYRMAm8PM0RSOibQ/eDsWdwDutU9DkbiJ8WmrX6ibmrG51YMX7KFWKSCv21NiV
	 8ItSl8IIxNzWNT/w5nqf7JeGKZaFUFexJZoy9yZK4NOU8hQ/JPtH4Y9JRW7Lnc0p9Z
	 0puUnBCCfHGxg==
Date: Tue, 29 Dec 2026 17:44:56 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Cc: weidongw@illinois.edu, Iyappan Subramanian
 <iyappan@os.amperecomputing.com>, Keyur Chudgar
 <keyur@os.amperecomputing.com>, Quan Nguyen <quan@os.amperecomputing.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Heiner Kallweit <hkallweit1@gmail.com>, Russell King
 <linux@armlinux.org.uk>, netdev@vger.kernel.org, Andrew Lunn
 <andrew@lunn.ch>
Subject: Re: [PATCH net v2 0/3] net: xgene: Fix three MDIO bus and PHY
 registration error paths
Message-ID: <20261229174456.5f89b99a@kernel.org>
In-Reply-To: <20261221-kbug-l2876-v2-0-1f49adf9b0e9@illinois.edu>
References: <20261221-kbug-l2876-v2-0-1f49adf9b0e9@illinois.edu>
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

On Mon, 21 Dec 2026 16:42:36 -0600 Weidong Wang via B4 Relay wrote:
> The probe error path of the X-Gene ethernet driver calls
> xgene_enet_mdio_remove() when the MDIO bus was never set up, with a
> NULL bus pointer (patch 1). xgene_mdiobus_register() leaves the bus
> registered on the two error returns that follow mdiobus_register(),
> while its caller only calls mdiobus_free() (patch 2).
> xgene_enet_phy_register() returns a freed phy_device when
> phy_device_register() fails (patch 3).

No longer applies cleanly, please rebase and repost if still needed.
-- 
pw-bot: cr
