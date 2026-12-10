Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861513;
	b=iyNWjiGlsV6g+YneLrrUY27dAOHO5Bqco07grMeGLDbz+WbTZD5JFtgMwiYeHVoFVw5q
	 KdzKCNESWNl2abZ4PQW9hNQ74vij1/0n6XqXFz6sMQJwdn/lE3jfFI9prFSathjxZvDQa
	 FhZbJp5dGYLpBDQwj3KhJ8WGwzOZHqBPEZIMNVW38PXUzE6mUeB2n8vEuqpesu1N1d1Ic
	 Qr974ku17WIUcTVYzRttq6ygubGUR8BizYiqUpfmSYLUIDghaSa65CKCjpY+36Jm7KLTi
	 mqS88uRJ8cjUkBVi92N5v3ZmhlTKpd8wb9ZalEx6vHXYxDzwyxkqbxcaXjN/lQN+AUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861513;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=eJNzJTOOVqtwfa7ZmnGoWDzt94+DsQGSc5swzseWksE=;
	b=KO8WOY6bk0XiuqKGYEAAnzVxZFIvCkd7SrxjAG8aPuTq8QZ6kO2xQZwHy3IjzUXWr0DA
	 pzCTDvsB3M2uEtjNOpn80DdNfMOxekmF+XELS2p33+6pLxU8lbM6MjHgRQwhYxRNP7wiv
	 yzVJHnRMAouQ59yRCDQrEdbUvaG9RAm+6NU5F33u2coWOEyf6K64aXrPyqOUzRNOLTmmp
	 PblBGqU1ZqSWk/0c3aPGG4HA/9hi4P/pRoiIKTVsv46dQ5Ti83x8jpEnJUNcMxMKHDZg8
	 wooB7D2OL58HRLHv5ZnPi0GOV0vK+iJ+qxvSI7s0t+oIKZc17f6PSRl5JvbMAIjLTcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=VgF8Foz+;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41DE1606A31A;
	Thu, 10 Dec 2026 00:11:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41DE1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=VgF8Foz+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796861511;
	bh=XssDPOgtozbEh9+GPiOj9dGqxg2c+jGl7FbKoOC9xPM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=VgF8Foz+02aXQ1IQgQqtO8/kNfPH25lRYoQQNpaReYQViWF4EjhczgeKlmXYoY+6x
	 YuzUtbElzYTydfF5PwGJA5Mpd26m+Mld15EQ0+buikWAn5W44NtnDaep2dRk+tbhmP
	 E14ZKh1iwvAuSmXCeEfGZP8RB/MsbLzd/uXsdFFLGpyKDQch8H9igKqcbfeaLoQhMo
	 VwJzhrTjfc5z2Ylkb56JHnjTdet2AX4FMpsDn2yavhwFLZyZ873fAVAODU4W+Qg0wl
	 xuC8J++KU3NxG17nJ/kAZEWZ1i3dHD+vgeeGS2BYZkFvbnemT76UsWas5QCPP5sezu
	 GxMzkiCfRCyIw==
Received: from [100.64.0.241] (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id B86EB17E0048;
	Thu, 10 Dec 2026 01:11:50 +0100 (CET)
Message-ID: <77673913-cf17-484b-ad36-90538e69725b@collabora.com>
Date: Thu, 10 Dec 2026 02:11:50 +0200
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
Subject: Re: [PATCH net-next 01/23] net: phy: Add .validate_aneg driver
 callback
To: Andrew Lunn <andrew@lunn.ch>
Cc: Heiner Kallweit <hkallweit1@gmail.com>,
 Russell King <linux@armlinux.org.uk>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Christian Marangi <ansuelsmth@gmail.com>, Andrew Lunn
 <andrew+netdev@lunn.ch>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, kernel@collabora.com, netdev@vger.kernel.org,
 devicetree@vger.kernel.org
References: <20261209-as21xxx-gen2-v1-0-f38c790f65bb@collabora.com>
 <20261209-as21xxx-gen2-v1-1-f38c790f65bb@collabora.com>
 <31618470-0721-491a-a407-81678f3935f2@lunn.ch>
Content-Language: en-US
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
In-Reply-To: <31618470-0721-491a-a407-81678f3935f2@lunn.ch>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/10/26 12:31 AM, Andrew Lunn wrote:
> On Wed, Dec 09, 2026 at 06:09:02AM +0200, Cristian Ciocaltea wrote:
>> Some PHYs cannot advertise an arbitrary combination of their supported
>> link modes.  For example, the firmware of the Aeonsemi AS21xxx PHYs can
>> only be told the highest speed to advertise, while every slower speed
>> the PHY supports is implicitly advertised along with it.
>>
>> phy_ethtool_ksettings_set() accepts any non-empty subset of the
>> supported link modes, so a driver has no way to report such a limitation
>> to userspace.  .config_aneg() only runs afterwards, and failing there
>> may put the PHY into the PHY_ERROR state.
>>
>> Add a .validate_aneg() callback, which phy_ethtool_ksettings_set() calls
>> when autoneg is enabled
> 
> Does this PHY correctly support all forced link modes? There is only
> one mode active, so a lot less to get wrong, but given how bad this
> firmware is...

Sadly, the forced modes are another unsolved mystery.

I successfully validated 100/1000/2500/5000/10000 with autoneg on.  However,
turning autoneg off seems to bring the link down, and it only occasionally comes
back up, despite the peer having a matching configuration.

> I'm just thinking it might not be so simple to later make this method
> callable in the forced case, if that is ever needed. So we might want
> to think about that now.

Most likely we'll end up with something like PHY_BROKEN_FORCED, but I haven't
included a patch for that yet, as I'd like to investigate further, at least to
rule out any potential flaws in my test setup.

>> +	 * Return: 0 if the advertisement can be honoured, or a negative
>> +	 * errno (e.g. -EINVAL) otherwise.
> 
> -EOPNOTSUPP. User space is passing a perfectly valid request, so
> -EINVAL would be wrong. It is that this PHY cannot support it which is
> the problem.

Thanks for pointing this out.

I actually implemented it as you suggested initially:

    $ ethtool -s eth1 advertise 0x800000000000
    netlink error: link settings update failed
    netlink error: Not supported

Then I wondered whether users might interpret this message as 'advertise' not
being supported at all, so I switched to:

    $ ethtool -s eth1 advertise 0x800000000000
    netlink error: link settings update failed
    netlink error: Invalid argument

which seemed to better indicate that only the argument was being rejected.

Your explanation makes it clear now that -EOPNOTSUPP is the right choice here,
so I'll fix this in the next revision.

Cristian
