Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797629412;
	b=z/mYjVtGAJ/hNPcZh4osJj8uviyiyOeXeGOj7r+uOmZNvEHeB9KWb+4HpeoHgFxOwBG9
	 CqdwXtUiNyvuDwwB8yRLCmxggaR/Ds+MFGcT9HF7w9YWho2Megu9tQd2F7iqrOoYHNvCP
	 XVv6e9S6Vx9EUglM4aypk+lCKvIo2KxvNF2o1J/H9wjnpxyhyXDlPNP49CTcCU5yLu8Qf
	 y/EjbdEmYEeRufpsm34A1cWHrT5p+VqckLccQ2H1+Qj1N+B7sRY+7Ac0OXjT1Qf+UIgUZ
	 C5Tn9e4zqrBglorvXOEjYXj7pO/08OYH445iZvAIbeZn9ReMCAjDjjmzBx3uDSfC9Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797629412;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=OqEujiHEr6UOn2wd36Wpd69WK/KmWwqvQvoF556umco=;
	b=jlLrwN/wdiMDuNZimkgTa6b64/qVejAbnudVSGqu3MeoAkscf/1wn4ie0ilnggWTu12x
	 EJfr9gHUfEhyTScFfpCzaZVyvPdQKWY0nfiC3cuOp1TBohMAWf2ApjcEUKepIjH+NCkWZ
	 LjncxpE9/hmOkF3FfmTd+KL80hTDaQQIffyEF6qefs1iWiN7M7QQfoctjR0aU5ukcNtyG
	 pSFAt/L5NfEpk3tCTHbbgOJhzWKVnEHKbPS7Zj3vmCSbiJJPv5K0agEJN+Clo5Sc6x1DB
	 xd2FAuZhXTjj1mKzKgcxazB106GGdLonlH9Ea1ZP7TU0uuj3eoR+oLFEM52lxb2V+nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZoZldpZk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0960606A32F
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 21:30:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZoZldpZk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02B821F000D9;
	Fri, 18 Dec 2026 21:30:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797629412;
	bh=OqEujiHEr6UOn2wd36Wpd69WK/KmWwqvQvoF556umco=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=ZoZldpZkkNHw9JCfpnyA8lnx6FJdXqjloPvWlc2ZCARMTKN/3vQm1tdPuwYhDe/v3
	 urVdIPyQIKhyDRCQ9dMK0a/f4BX1uagDg8EkECqwDDWwNXBbHMg1MaGSG+0Z6tfadh
	 kLnO1JcEY1jOtokV9U1hOWkiOSmqFAbGPGU6mMtJtvYkh1EAO0BRSBkGIOOSTltHNo
	 nNVbRZb1xKVjS0i0QSuAhrrJ/rVxHRhXMAnqHhgD9T/tA9owLFjYfj6sCbxaxFd6qw
	 CYw+14mxCUHvp+AdW1DrxNgXDx5yX6O4VnBtioaCfGUUJFkrvi5/zWXb/kOrBmMXgv
	 Hoeqvb1YWYbZw==
Date: Fri, 18 Dec 2026 13:30:11 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Andrew Lunn <andrew@lunn.ch>
Cc: Andy Moreton <andy.moreton@amd.com>, Simon Horman <horms@kernel.org>,
 Alex Austin <alex.austin@amd.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 netdev@vger.kernel.org, linux-net-drivers@amd.com
Subject: Re: [PATCH net-next 0/2] sfc: drop siena support and remove falcon
 driver
Message-ID: <20261218133011.6ffc963e@kernel.org>
In-Reply-To: <f1845bc9-3a0a-49cf-a3ed-601e4bbd2a28@lunn.ch>
References: <20261209-drop-falcon-siena-v1-0-a3b0aeaa04e0@amd.com>
	<20261216142404.GF192805@horms.kernel.org>
	<7fbfe01c-d534-4b95-bd3e-f02b072a6213@lunn.ch>
	<065594ac-8c0d-4c6b-8922-fe1bd7b694a5@amd.com>
	<f1845bc9-3a0a-49cf-a3ed-601e4bbd2a28@lunn.ch>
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

On Wed, 16 Dec 2026 17:16:16 +0100 Andrew Lunn wrote:
> > > These devices do seem to be available on ebay. It is a cheap way to
> > > add a 10G port to a computer, cheaper than a new card. So i would not
> > > be too surprised if they are still used in the secondary market.  
> > 
> > 5000 series (sfc/siena) boards, yes, but have you found 4000 series
> > (sfc/falcon) cards anywhere ? We only have them as museum pieces.  
> 
> I don't know these cards. Is this one:
> 
> https://www.ebay.com/itm/153031137550
> 
> SFN4112F SinglePort 10GB PCIe Server Adapter SF329-4000-R02
> 
> US $29.99 is not bad for a 10G port.

Interesting. There are Netronome cards on eBay which I think
nobody every deployed. Probably from some warehouse sale.
I'd like to apply this series and test the eBay data point.
Drivers are easy to revert back in.
