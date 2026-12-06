Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796539327;
	b=JdxDhAUsShiN0VLA9AUee7uq59U1VuhspXEOVgHer8YoExoZkWFu+ofAbwAby/nblz5/
	 QxhAEXBfisX2W37YQsVyGvT82h9DTm6NEh4Wlp2/3VuLghiucmoAH20JyVFDtzdCNdAcB
	 JCc/WciUIAmOy2Deoidm/KRMoEiZT3fgPM62OJel/acfa0rpQkAA5T25cAi+cqqWpR2Ya
	 bEHDkI4dH+tgjnyl0fc5uyuK0FYKMtZ5nWR6g2RZ/xlHoKrsNPVuAY51sj/pghjV+2Y6a
	 2D7LSS5OK2bD3mQjZWwE5Nv25Wvxs8KcYV1Y0epry5rzRD3hX52d9NRKQhlIaTnV3Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796539327;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=i1/fTnBX7C8lZ6Vfjw9UwBq/LdiHyqlxXKMVCjAvNxk=;
	b=XwSmttWz53Wpxb8m8GCKaQabe89pfM8/zJDHwET74dYSgvSfPI/WpIbKQNMTHhGwmTGC
	 ZbhcaU5NHiB3xxj9o4T4k4BvsyameZp1yg9q4+J52f+N09TX8NG0WVT/VQ/ukiKInV9n0
	 xGuyZY369MRPHoA5C26zkrhJdSDTKZIM9ZlIgkRTvz1tnb2HEZ7MdS2NuM7bpZo0iaCzK
	 Bwt+H9Orv8oNfFAzmVWCIpc4ACtCJXQEUvs5D5ge/5FFBvhPx1pRAVNV7gZQrAQJ/TBs2
	 8hUtNPGfMpYPiJ6mi3EYBinqwXqOA+5fznB82RlRy+H12IQ9c93zKfaaMRtwfrUr4uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=1YYN0CN4;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFFAE606A31F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 06:42:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFFAE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=1YYN0CN4
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 8A4ED1A199C;
	Sun,  6 Dec 2026 06:42:04 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 3E9E8604C0;
	Sun,  6 Dec 2026 06:42:04 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 54F1311EA179C;
	Sun, 06 Dec 2026 07:41:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796539322; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=i1/fTnBX7C8lZ6Vfjw9UwBq/LdiHyqlxXKMVCjAvNxk=;
	b=1YYN0CN4iZ+vrZXfvBQR5CwZRi5CBVPALZUZF50TObCKPkYDrWN2+2TEcsMPXbJndquno1
	xObyBdnE4OEFAnhZ0/Swhfm6FusZ1lrZT4A/ME6yaBW8sKZig7s5nY/dhkdteJn4zFmKC3
	Q2Ky6VY9DRr75jnJ9WRc5UOXYKaOhAyX8wd40+/698R8bfaMWqqIJG4Ul3ZWtjJnz23o6G
	XvHC6RoCN5gHm/64OeAAhKbQudLzB/Whnr5Wl4YGgq0to7vTt6fEkc5Xpy+hsLe75pVNQ5
	xvnexgn9YKX/jIxgG9Z8fASnwjuYXHXJb6s+1uk4n9C31n9icis2txRuaIhfxA==
Message-ID: <5262a37b-57b2-47b7-9ef5-83227b84a17f@bootlin.com>
Date: Sun, 6 Dec 2026 07:41:48 +0100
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
Subject: Re: [PATCH net v10 0/5] net: phy: postpone PHY interrupts during
 sleep with MAC-managed PM
To: iav@iav.lv, Andrew Lunn <andrew@lunn.ch>,
 Heiner Kallweit <hkallweit1@gmail.com>, Russell King
 <linux@armlinux.org.uk>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: Thomas Gleixner <tglx@kernel.org>, linux-pm@vger.kernel.org,
 Lukas Wunner <lukas@wunner.de>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, Wei Fang
 <wei.fang@nxp.com>, =?UTF-8?Q?Niklas_S=C3=B6derlund?=
 <niklas.soderlund@ragnatech.se>, Paul Barker <paul@pbarker.dev>,
 Florian Fainelli <florian.fainelli@broadcom.com>,
 Doug Berger <opendmb@gmail.com>,
 Thangaraj Samynathan <Thangaraj.S@microchip.com>,
 Shenwei Wang <shenwei.wang@nxp.com>,
 Haoning Cheng <Haoning.CHENG@cn.bosch.com>,
 Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <20261202-b4-phylib-mac-pm-irq-v3-v10-0-2f938d473f17@iav.lv>
Content-Language: en-US
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
In-Reply-To: <20261202-b4-phylib-mac-pm-irq-v3-v10-0-2f938d473f17@iav.lv>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi Igor,

On 12/2/26 21:16, Igor Velkov via B4 Relay wrote:
> When the MAC driver manages PHY PM, phylib never sets irq_suspended, and
> a PHY interrupt during the sleep transition runs the PHY driver's
> handler while the MDIO bus may be powered down. On Helios64 (dwmac-rk)
> this hangs the board on suspend as well as on resume.

Few notes on the series in general. Being a 5-patch series with quite a lot
of cleanup coming from sashiko, this is net-next material now, especially
this late in the cycle.

Also, can you work a bit on the commit logs ? They are quite verbose,
not easy to review :(

Thanks,

Maxime

