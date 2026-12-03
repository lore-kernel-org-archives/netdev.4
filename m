Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.13.80.246
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796332826;
	b=aU0Hf9y4OjHoRtexGlVVWiBd58E1j3eP68+VKOuObTubrKIy8x4l97tqXVgeEi9YP7tE
	 5reqH+T12bjvjCyjuGiBxEANaieg7iFkMa35DQ438hms31Wrcg3xbEAM3Zj1sIMGN/Dna
	 l8PolsyzQAIITqikdG+Ynkgr91jF3hkbWV1alkqSUgCdTf4xx7z67o9sXGcgCJqwIrjEN
	 /CQTYu4P8CvHXrPkhyZhcBUNOUmqNOBkhYy9IQIG8voQW0DjFiFaGTG74aVjR8NJEkB0A
	 Y7CnPa6+/t85oALtF1duR+Qtl8SQAn8Qt1QmQ5wLld8ZKEpKSj2K3PMZFlwp7Ii1xLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796332826;
	h=DMARC-Filter:Received:DKIM-Signature:MIME-Version:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:X-Sender:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=OdxW5JKd1qZ1EadqVDGh+PW+XV2EA5NsBWiQPOl3WHE=;
	b=H8rdk38pJapBzq69rzIyGQBOTYbkRwJC9lAoRQ9bihLPv1BU7DP8mrmCsXdlNaDL9bpn
	 n5hOtgdUjml6iuYKzMii0eK57+UglVjPvVklm2Ha7K906nd36aVJYvQZZXMVx1Ij4UPs2
	 B6CfAFlkN59o4E8on29H+jRViFwf8pQvUNq1NxKDH9Cr1Wxza52FqQcwwx94knntoPOoN
	 Q/OiBFkFOMRqXQvpDY6v0/6a5/EmaewWKb3u7Uy9fkzm4k1lD0lczBGE0wnfQMLtuvPD/
	 QPyMHfjhAHnRIIIu7mna+QWJgyOTTonTbKux6FELcgYH1Xsos5dC0NhnTkf/srCEhGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tipi-net.de;
	spf=pass smtp.mailfrom=tipi-net.de;
	dkim=pass header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=UFjBEMBw;
	arc=none smtp.remote-ip=194.13.80.246
Received: from mail.tipi-net.de (mail.tipi-net.de [194.13.80.246])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EA46606A322
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 21:20:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EA46606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=UFjBEMBw
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 77627A0E37;
	Thu, 03 Dec 2026 22:20:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tipi-net.de; s=dkim;
	t=1796332822; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=OdxW5JKd1qZ1EadqVDGh+PW+XV2EA5NsBWiQPOl3WHE=;
	b=UFjBEMBwwzhw/LuweQWzsf2EtlPlZrh7Ur61dhuf1T3QFa2l+bruaGitYa9pZZkQ3uu7Ue
	/gLb62jnTJ6eSU3lv50mEOFSHL1fBRC2TmXAk72HpGvDjzd5SO+o9p+KIQimihj2IWszcD
	e6zaO/49ZqC164gkKu6LbvSgB9lER5ORwyGxR/fHfwlfp6XDFeC9us8tbFYdtFIMor3PqW
	hs2oGu2m60j9CqNB93fRc8QN+ctnq2/uaZyn/Y4H/LnFo3hlPk1GtugGLtPfyo0dYKE7m/
	3ka7hf6MsHUOenCnh9r+YJilSI9tz3sy+z/fzA+SoR+4u88raFO/VppEquk8mg==
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 03 Dec 2026 22:20:20 +0100
From: Nicolai Buchwitz <nb@tipi-net.de>
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: netdev@vger.kernel.org, Florian Fainelli <f.fainelli@gmail.com>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, Andrew Lunn <andrew@lunn.ch>,
 Heiner Kallweit <hkallweit1@gmail.com>, Russell King
 <linux@armlinux.org.uk>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>
Subject: Re: [PATCH net-next 0/3] net: phy: Cable tests for BCM54210E
In-Reply-To: <20261203004802.85707-1-florian.fainelli@broadcom.com>
References: <20261203004802.85707-1-florian.fainelli@broadcom.com>
Message-ID: <b629d4657f572303a96b660135cc76c7@tipi-net.de>
X-Sender: nb@tipi-net.de
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

On 3.12.2026 01:47, Florian Fainelli wrote:
> From: Florian Fainelli <f.fainelli@gmail.com>
> 
> This patch series adds support for Cable tests and wires it up to the
> BCM54210E PHY entry which is used on the Raspberry Pi 4 Model B and CM4
> boards.
> 
> Nicolas helped me with cleaning up the code and as a second person
> testing on his own systems.
> 
> Florian Fainelli (2):
>   net: phy: broadcom: Implement cable test initialization
>   net: phy: broadcom: Wire-up cable tests for BCM54210E
> 
> Nicolai Buchwitz (1):
>   net: phy: broadcom: Time out a stuck cable test
> 
>  drivers/net/phy/bcm-phy-lib.c | 198 +++++++++++++++++++++++++++++-----
>  drivers/net/phy/broadcom.c    |  67 +++++++++++-
>  include/linux/brcmphy.h       |   1 +
>  3 files changed, 238 insertions(+), 28 deletions(-)

For the series:

Tested-by: Nicolai Buchwitz <nb@tipi-net.de> # Raspberry Pi CM4 + CM5 
(BCM54210PE)
