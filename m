Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797783793;
	b=PW9WgiMNnM4Hm2YumjvWLmQed10iRKlQ3NKI15dkZXvVteU2EZVcOVxMVX9A19kTTw1k
	 T860qwKdWzZXczFhqblxW10sAjDDsaxvnUDV1BIQyH4yMenODK3EBgHR9uWFxlJOW64QV
	 UioYqJMpyfTY7JYu2ZhlNHl9c5U1hpFBd+CYPK8gnxncF5rF12kH1bxbkDTlDRDMZoCpn
	 TIC/6PbSMTLLAvzzZ0hkVrhAQtLDIZmv7/h10d25ZPgw1ltKa4NDt/C2jp4xY2LaJwFSz
	 rVcl6uoZAxTdeMWQatsNUmj3S+U6H9nuIhHU3rzo2o5Gx7j4ecPw3lJwNfYciugF4SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797783793;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=iaMHmMAOcD0/yq3NPborUeCBiDgZ9QC5ccR+qNGPXCU=;
	b=G+TqWM0Qyox3kvNJ0Z4mDnBHj5eFzHgVZrPVd/ExabutezRZQLS7LU8PCIS52addQQRv
	 1TzkEXHzI6++KI0jcIbq4zr+l1RIBhmk4fjMrqFYw6PuSM3vlbTZp3d9qhzTM+2mreU/X
	 7G3TS/i7d6kkei4IZcBo0pE8pPloY7RJVU7eU6xA3018ehzGh9uiApFMAb+74SfeedCBf
	 6vHnfRUB2DhlzRUggW/eAa6KXR8ht+lZEp2A0arktJk0utBhSV5OsIFpLTXBfTQfcsn8x
	 Ut/CS9AE5Cry6r40S0P1TaEi2gNcZrhrlDVaSuty/IJB4Wkw+K49RgOH/OWg9aAulOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YqmwrLjL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39E9E606A31A
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 16:23:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YqmwrLjL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C1B41F000D9;
	Sun, 20 Dec 2026 16:23:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797783792;
	bh=iaMHmMAOcD0/yq3NPborUeCBiDgZ9QC5ccR+qNGPXCU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=YqmwrLjLP6B0FX1c+TjnUHnzmoBRVYwF8OKYwItcvOcDpnobh3fFy47t8Eia0BGPm
	 /uSeb7OQ5Wa+Y7exkQoEDAuBkzBXHbg7ORgcF1ATnW11TOhHX7gWFh9zWTcx38vxrm
	 u28Z5YnP3lxkPa/0Qquo/P/YlpFawpYEh8qv9B7u8iTDCN7M8ngHS7FzpKOU2f9bGX
	 hMp/dzxm5MH+O/dd+4TayuXqzuqPqDb43p1AanHjLq/GYen0+WWJPjP9q2/PbmxWnm
	 2zxGVVxC97kYX+gjG1rkpDZck8cYgONdDT6dcPQhWKAaRTyeos5HXdTo4kg9VerHnt
	 JVegmWhz2GH2A==
Date: Sun, 20 Dec 2026 08:23:11 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: netdev@vger.kernel.org, Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, Andrew Lunn <andrew@lunn.ch>,
 Heiner Kallweit <hkallweit1@gmail.com>, Russell King
 <linux@armlinux.org.uk>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Richard
 Cochran <richardcochran@gmail.com>, Michael Walle <michael@walle.cc>,
 Jonathan Lemon <jonathan.lemon@gmail.com>
Subject: Re: [PATCH net-next v5 0/7] net: phy: broadcom: Add cable test
 support for BCM54210E
Message-ID: <20261220082311.5c2ca670@kernel.org>
In-Reply-To: <20261217173525.2300801-1-florian.fainelli@broadcom.com>
References: <20261217173525.2300801-1-florian.fainelli@broadcom.com>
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

On Thu, 17 Dec 2026 09:35:18 -0800 Florian Fainelli wrote:
> This series adds cable diagnostics (ethtool --cable-test) support for
> the BCM54210E and BCM54210PE PHYs, reusing the ECD helpers shared with
> the BCM54140. It was verified on a Raspberry Pi 4 Model B (BCM54210E)
> and on Raspberry Pi CM4 and CM5 boards (BCM54210PE).

So many AI reports, some of them look new.. I don't have the confidence
to merge this without you taking another look, so the non-fixes will
have to wait until 7.6, sorry :(
-- 
pw-bot: cr
