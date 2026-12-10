Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862214;
	b=GeHbmPB/FCSKPTtVURbuhVRAaDQsGnzmRr+RsFaJ3dCkDJoYwdvFfeyCU36sYa+PgNsi
	 GDfl6DzlaFcz/D/szaoa/GZfI+1smqULOEGw+8Rdc/7EIg/buZSAk+xlH/snp/B+Wo8d6
	 KxoQa+V7dgPg4eN7w8L0y0KmA8TDIBklYJmg6UdD+Zrles1AiB4z5phSJkR3gmmpAlJsx
	 lj7uC+zKyuYn1CtGns4N3um72F1bYTY1SqYhC0XiCClCWVz9kdoDi2Xe4K/jXBfkEIMTA
	 2GP+eb/9PG+jYvr6Av1K7rA5y9wzCO1ah1ByFF7NYlfU+0LXsHAfot6bXt16AkS4JWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862214;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=+e8aJYTHW0fpuSZagsOF+H8G5CI6A3n4+iH3h6bF2iQ=;
	b=zC+9Dn4srDpDW/W4AmruMj8F0dxDZ5XKamW/Ar1HkKow7QM7xntZOKG3fz30vSt9N0ke
	 uucIW8qlKoZEK8EAra7RAOFujz6xsHbisSmsIu0rFnxHr5yrTMS5J6sDWim7kf6pCtDdv
	 0+lh5s/SQCARKVA5Q26KM0b3PLBNUkG6H+N9/QkcapySwaYgF1QO8b7ATRE5ha5lM0y4q
	 dtfnAZfkxl/dBahxjScsX0CP0/rTPHXnDc2o1lE5qrlpdAY/InFYpxomvId135HGFf9Ns
	 er4Rdhj0EIVeV0fFltpoFdY9Qok21uHUFoVkmugGbT3tMuH2cJJzEbGCYfcxodedBKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=ZJ+Qj1zP;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 582BD606A31A;
	Thu, 10 Dec 2026 00:23:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 582BD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=ZJ+Qj1zP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796862211;
	bh=nj7MPFbtiDSSVjciH67o3Kt7IhEf2bkNHGpbDk6n1fE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=ZJ+Qj1zP38w8GpHaNRPala+iAjBMAloxbpVZlc99VBD3ptULoehG7q0hQV/rns0Uh
	 2JfJ9p2S7zMvipbvNRoY7kJtJIlMle1+DDxjpReO0vDhumFxvZJH4BHGoaTf4qV+GU
	 kU/Ho4EVLET6eHC+/xlzf7HPGQnvg8io505qEFuYU6GaZUcDclaMhzaUqaY6qIT1Bw
	 KwA2qkwqZvaarMayPxPwugrV3No31EdViM98h/WB1RU3MR4uFggZX+MJYv0xikBOw6
	 P+xqgeV+X7RRONAT1ZrhnKxSwMx7Xm2lf8xfeAXl905Wjd6rLmN3PIjE6C4GT5rLzx
	 pF1QoqNyDmcRg==
Received: from [100.64.0.241] (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 0BADB17E05BD;
	Thu, 10 Dec 2026 01:23:31 +0100 (CET)
Message-ID: <889182e4-5bc7-469a-be9c-6c31a0f74022@collabora.com>
Date: Thu, 10 Dec 2026 02:23:30 +0200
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
Subject: Re: [PATCH net-next 02/23] net: phy: as21xxx: Reject unsupported
 autoneg advertisements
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
 <20261209-as21xxx-gen2-v1-2-f38c790f65bb@collabora.com>
 <f7c7ac82-a27e-458b-983f-b0357dd5532e@lunn.ch>
Content-Language: en-US
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
In-Reply-To: <f7c7ac82-a27e-458b-983f-b0357dd5532e@lunn.ch>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/10/26 12:38 AM, Andrew Lunn wrote:
>> +	/* Slower speeds dropped from phydev->supported by the host, e.g. by
>> +	 * phylink due to interface limitations, are still advertised on the
>> +	 * wire, which cannot be prevented here.
>> +	 */
>> +	linkmode_and(required, required, phydev->supported);
> 
> Let me check i understand. If the MAC can do 100Mbs and 1G, but not
> 10Mbps, it does not matter, the PHY is going to advertise 10M, and
> potentially the link is going to negotiate 10Mbps.

That would be the expected behavior, yes.

> Maybe we want read_status() to look for this FUBAR state and actually
> report the link is down? That is probably better than reporting it up,
> but no traffic flowing.

Indeed, will do.

Thanks,
Cristian
