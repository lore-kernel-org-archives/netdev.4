Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796839242;
	b=tTFg6rtDtrCLvBofmkISmjXyOPQ3kICbaKuHmlGF4nIiiL4YrPDRAmRNaQX3KF/aKSyO
	 Zu9oESIp50OdYxGIkm7s6xi9u5qyNV/1WKlsMmjET64Y2A3Cp9xsBM2ZhGIzBAknF5KM/
	 98hVcD1kHVerYYcy0dHw+8XclIarNWlbuQaxhLrNCuQN2cVuCY0I3gjpsT4tjxlmtMxsK
	 NkBN0/vXI6P5zDpuBn5kim3B/nqnH63eykZE1INBwVwTMkTunPslxZs2a6k0FNozOaNGD
	 6BcPqet4axFh1kFPnwSHuMm1zsZkg87y3QbUdzbyZS8j5cQZGQz/2+BvikdURgwB/pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796839242;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=YnGYYkvQwO3mwk9DdPf4nLOrTh2quoQ5sWnoiwb+6xA=;
	b=N4yvSlCN0UJO+2FLRYiUoSbm0TE/b5APuM6CE+uguN4NHd5/qZMj+TIAOWXpeFKgWQtH
	 olItVIJvDRl0b9Nqh8IZte90Y/GViyJRrboXDJYScYfxr7TYdUGJchKUq1EJMPUsSJayU
	 fyNZwHoj4GaXmpa0eKiEsLHI9rYUkDHQAJxeQG3QngNk+2tIIpAyDlGG7qmAXWz8uoVLO
	 8VN7CoChXpw07IsM/6kwq6XBidbQmjHrD+6MjWzVQ1g/x7lJ+sMfV9V6safk47TOYZXFe
	 6spkpFiLVTYd3k5E4Z9RU+/GioVS2YWIGqdW3Pyt74y9nM9BlN25VULbNBDjMDfT1lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=dhMHcY1U;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41240606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 18:00:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41240606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=dhMHcY1U
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796839240;
	bh=fBkBdm/vf6Q0FPyPGx34+Za712pHrjrOVp1Q9D03bE0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=dhMHcY1UDf6hKCMCndrq53xUW2O+2MMD4C18nuuXrSolyRXgrstx4ddy2Gclq2Ro0
	 BAWaoT7AU9PKz1RxnWn+I0fpYIwwoxFO3owQDyEYwuFppqtB1RY/IQxq+1UxvIxaGs
	 A/lM5I3O9W3Ymb9pTmfEn9Nr5bYOq+GvnYLra1GohlRsikKCelkvTBQHRn8EKEj2r4
	 0D4Y/OsYnmtcH8BGUX4FBAnPJh3eESF1maY2UsHbitO9A3oUh9KL0sQtBCYH+1yHV6
	 Bbq2lRJcvhjJhn8asT92Toydt2AQrM/pA3TQnQd7GxUn1Xtj/p7cA9p9EgupUE2sV1
	 ohOGHKanYn8MA==
Received: from [100.64.0.241] (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id DB0AF17E021E;
	Wed, 09 Dec 2026 19:00:39 +0100 (CET)
Message-ID: <0b799df8-9253-4f6b-a109-ec92a20e2515@collabora.com>
Date: Wed, 9 Dec 2026 20:00:39 +0200
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v2 10/11] net: phy: as21xxx: Configure autoneg
 advertisement via IPC
To: Andrew Lunn <andrew@lunn.ch>
Cc: Christian Marangi <ansuelsmth@gmail.com>,
 Heiner Kallweit <hkallweit1@gmail.com>, Russell King
 <linux@armlinux.org.uk>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, kernel@collabora.com, netdev@vger.kernel.org
References: <20261209-as21xxx-fixes-v2-0-a867366a7806@collabora.com>
 <20261209-as21xxx-fixes-v2-10-a867366a7806@collabora.com>
 <b94c8379-9b98-42b4-be69-17a127892d0d@lunn.ch>
Content-Language: en-US
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
In-Reply-To: <b94c8379-9b98-42b4-be69-17a127892d0d@lunn.ch>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/9/26 6:09 PM, Andrew Lunn wrote:
> On Wed, Dec 09, 2026 at 05:22:56AM +0200, Cristian Ciocaltea wrote:
>> The PHY does not properly support the Clause 45 auto-negotiation
>> registers, hence restricting the advertisement from userspace does not
>> have the expected outcome on the wire.  For example, setting it to
>> 2500baseT/Full will confuse the peer, as 5000baseT/Full still shows up
>> in the link partner advertised link modes.  Even worse, setting it to
>> 100baseT/Full + 1000baseT/Full will end up with a broken link, because
>> the peer would only see the unrelated 2500baseT/Full + 5000baseT/Full
>> modes.
>>
>> Implement the .config_aneg() callback, passing the highest advertised
>> speed to the firmware.  The related IPC command only takes a top speed,
>> and every slower speed the PHY supports is advertised along with it.
>> Advertisements that cannot be described this way, i.e. lacking some of
>> the slower speeds, are extended to all speeds up to the highest
>> advertised one.
>>
>> Fixes: 830877d89edc ("net: phy: Add support for Aeonsemi AS21xxx PHYs")
>> Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
> 
> I would say this is net-next material. The PHY never worked correctly,
> so this is not a regression. I see this as just ongoing development to
> make the PHY less broken. 

Ack, as discussed earlier.  I assume the last patch also falls into the very
same category..

I'll send a new revision dropping the last three patches from the series, unless
the others can be picked up directly.

Thanks,
Cristian
