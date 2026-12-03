Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.13.80.246
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302784;
	b=eyD/w0VBWYmSAKHGBP8RlrQX9c8l79l4wB2FvaJqLUzyHK3cS5/IcrmHs9kqYZo5BZwC
	 Skp+0w6z0e2mURkqIHzkgI28CjA5J9dz37C8ffcVfalchAGdRaBkyh7IfwklMStyknVTG
	 ocEM51KleJeetP3rRvpU6gxiMTTK4tiYYCLLhBjCjKAcazhlOgL/NjyZp7+VrMdP1xPof
	 K9kENcd6Jioyo8JmMQa3+jBiANQgR+zr0lpKSUL5DPOI55/b9YbgJyjyFDUt9BAMWfGRh
	 5C5Uc8cKGacjQuIbU4AjJWcp7kewStJlzzuku3Tj4E0x9LYKcshaW8rfwNNnzbCUjNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302784;
	h=DMARC-Filter:Received:DKIM-Signature:MIME-Version:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:X-Sender:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=ZletXwoX4ue0pUfnej2YlVVKHQ7uiCUELU1hIbR3u94=;
	b=lAtVGyI4TdAT1GYNRcgfDZkCLXemePKLmL+jlGApQDsB18r+c0z1r8x1mQPM4XySHhPi
	 OkqTKdZUn29YjYqj98U68aT+p2PVf/tcYz4lYafpurdP+qCScaVPDjRkYTBzDgauGua35
	 QbnBUG+LPH/Z85WG0lAQGIV+1UBSDGWCxx41RIO6CUr4MMk436E082c+qacRTOQhM8pxZ
	 p/TfnT1LpOPddyAIdsxvpjRSa8J9RDmIjDtA9E/Fg6v7F0OMp1SgTM8Mia6CkVJMjfs/Z
	 CRm4OyGa8KK9qFuWoBzUrBrtU/W4BkSbHn8DUfgDPr93/veLsL8fNAFSaiHvgZP2DyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tipi-net.de;
	spf=pass smtp.mailfrom=tipi-net.de;
	dkim=pass header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=jPatTGr7;
	arc=none smtp.remote-ip=194.13.80.246
Received: from mail.tipi-net.de (mail.tipi-net.de [194.13.80.246])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83BB7606A330
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 12:59:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83BB7606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=jPatTGr7
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 57639A159E;
	Thu, 03 Dec 2026 13:59:32 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tipi-net.de; s=dkim;
	t=1796302774; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=ZletXwoX4ue0pUfnej2YlVVKHQ7uiCUELU1hIbR3u94=;
	b=jPatTGr7Z38+XLv6+1csSkCtGyaF+Anszz3Nhqo2lIsbwGhKtDocLzjTCjKcRqKYn7iuiK
	b4/Wgk/F578G+/TJhWK0TIufn2LCXq8Qh9cylqymNo3xWQX1KKMoeRCF8qOJd/gAXIcZ2y
	9sVcHyhqOGdgtmw+s1YZ5QvBobAJDcw1WiQ99C+xchc7W0YZn8BW3FOMl2hlWAGf1BZZIj
	tbJyGgENANhNVOEHar+I/liJjsJ+gsRsdPFnyFQ359mf89SFhnEnhgl/UvaTN8p9P2clQP
	MUrzVp/d5AKvs1dMYOIaHUNleplxscn2QGyjDk9umB/+EL7drYjD769kQMgGxg==
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 03 Dec 2026 13:59:32 +0100
From: Nicolai Buchwitz <nb@tipi-net.de>
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: netdev@vger.kernel.org, Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, Andrew Lunn <andrew@lunn.ch>,
 Heiner Kallweit <hkallweit1@gmail.com>, Russell King
 <linux@armlinux.org.uk>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>
Subject: Re: [PATCH net-next 2/3] net: phy: broadcom: Wire-up cable tests for
 BCM54210E
In-Reply-To: <20261203004802.85707-3-florian.fainelli@broadcom.com>
References: <20261203004802.85707-1-florian.fainelli@broadcom.com>
 <20261203004802.85707-3-florian.fainelli@broadcom.com>
Message-ID: <bab0f9b2608cb45df424dd9340408115@tipi-net.de>
X-Sender: nb@tipi-net.de
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

On 3.12.2026 01:48, Florian Fainelli wrote:
> Wire up the cable diagnostics now that we have implemented the cable
> test feature, this was verified with a Raspberry Pi 4B using a 
> BCM54210E
> PHY:
> 
> Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>

> [...]

Reviewed-by: Nicolai Buchwitz <nb@tipi-net.de>

Thanks,
Nicolai
