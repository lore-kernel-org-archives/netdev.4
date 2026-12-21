Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.239.133.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874187;
	b=iZb4IMJV10cnBLgzDiumIS9DGrT25Km8IqPKb4RS8FSTaqxTLZ5fQsEh+MXZRLy/cpHC
	 4dXFy5kPjtdumAJW+eRFMBiA3giX+LhlWumPOvCN+LalisrgfvCowHh0CxcFNx+rAqZOO
	 yIpa8HCj2UUY59ytyy5Vx1zoN8Z+TvC2BudYqKpD0zhuBX2wPNaHT218rVxwOwEZpq4eD
	 UPasPf7+4Yvjmbqy10Znh0i+eT5Dj7tHgmta5Efpks5rFg7/RH2oE+MIpizg+rmLa273r
	 1O6u/wyVFHc44zB5ACghV4Y63O9+5rk1ZRIFWvXdPXDL2MPvgZ8t2orwJV/f2dBgr4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874187;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:From:
	 Subject:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authenticated-Id;
	bh=fLxxx9O4Gly1I6fGYo/OjR8v02zScNvIqiRJJjdLRhM=;
	b=OhZQ9HXV5ubrsftkwod3ha1CbzqwZGtsVfalVl1zQZ23vNiWW/69VaoMflOt0QMUYSDV
	 n9VCc1jdnjO+ULojwSGBgjPujjGluk0j3pnDsVKNitc1Pc9pPZRqjckrVwveOeGxPU4tr
	 D6lxoKO79Srp0VYDReD/6RD41Ebgyvc9T71uccIzKK90+QwMk+FSCdKpRKneRtyfq/rwN
	 1/UV0zJjz7Y+k6Mu/yvlxdCqhCY8EnqNgUxfHEjA66/BgtuWy5n4aSxToavYiQDXVN34O
	 oA6uMwTvG1OqtOzK/tkxvJRuBhbEgnBknRJ5QFuuabfrjPy/sB0/zsNWntIZmvTLw+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kubik.pl;
	spf=pass smtp.mailfrom=kubik.pl;
	arc=none smtp.remote-ip=213.239.133.36
Received: from mail-e681.seohost-mail.eu (mail-e681.seohost-mail.eu [213.239.133.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BF426095114;
	Mon, 21 Dec 2026 17:29:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BF426095114
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=kubik.pl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kubik.pl
Received: from static-46-238-236-132.awacom.net ([46.238.236.132] helo=[192.168.8.166])
	by h84.seohost.pl with esmtpa (Exim 4.99.5)
	(envelope-from <piotr@kubik.pl>)
	id 1xfhCi-0000000Fgyu-0jDU;
	Mon, 21 Dec 2026 18:29:44 +0100
Message-ID: <b3da7a1c-7fac-466f-920c-a2a91b35403a@kubik.pl>
Date: Mon, 21 Dec 2026 18:29:19 +0100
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
From: Piotr Kubik <piotr@kubik.pl>
Subject: Re: [PATCH net-next 4/4] net: pse-pd: si3474: support reset-gpios
To: netdev-bot+sashiko@kernel.org, daniel@makrotopia.org
Cc: o.rempel@pengutronix.de, kory.maincent@bootlin.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, netdev@vger.kernel.org, devicetree@vger.kernel.org,
 chad.monroe@adtran.com, john@phrozen.org
References: <b7998df56d2ba305b2614406230ed5e6f51d2575.1797515533.git.daniel@makrotopia.org>
 <179772749852.3147.9868687486972913779@kernel.org>
Content-Language: en-US
In-Reply-To: <179772749852.3147.9868687486972913779@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authenticated-Id: piotr@kubik.pl

> The datasheet's "once" may mean these registers must not be rewritten on
> a running chip. If so, could the driver detect the power-up state
> directly, for example by reading back PORT_REMAP or POWER_ALLOCATION,
> instead of relying on whether it toggled a GPIO?

Daniel, I ran into the same question on SDG-9000 boards. Adding
reset-gpios is not an option there: the reset at each probe cuts PD
power on every reboot, and the PDs must keep it.

Here is what I measured with i2cset (on firmware 0x17). 
On one board a resistor from the AUTO pin to GND starts the chip 
in autonomous mode with a fixed POWER_ALLOCATION;
the other board has no such resistor, so the chip waits for the host
(hosted I2C operation):

- PORT_REMAP and the PORTnm_2P4P_MODE bits take only the first write
  after power-up, and the AUTO pin resistor counts as that write. Later
  writes are ignored without an error until a hard reset. The class bits
  of POWER_ALLOCATION accept every write.
- Without the AUTO pin resistor, POWER_ALLOCATION reads 0x88 after
  power-up, and detection starts as soon as PORT_REMAP is written.
- Writing the same PORT_REMAP and POWER_ALLOCATION values again on a
  quad that powers two PDs did not interrupt them.

So "once" seems to describe the lock, and rewriting the same values is
safe. The driver can then call si3474_ports_init() at every probe: write
the 2P4P bits of the channel pairs that the DT uses and keep the class
bits, then the identity PORT_REMAP, skip a quad without PIs, read both
registers back, and fail the probe when they differ, because then the
AUTO pin or an earlier write has locked another layout. That needs no
GPIO and no guess about the power-up state.

I tested that on top of your series, on a board without reset-gpios
(a cold power-on and warm reboots, with the PDs keeping power through
each warm reboot), and on the board with the AUTO pin resistor, where
the probe keeps the values that the resistor set.
Would you like to fold it into your v2? I can send you the diff, 
or post it on top of your series once it is merged.
