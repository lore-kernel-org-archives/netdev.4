Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796839428;
	b=LswIebA9MiuMgrkT+ff1tCheRl9dMymwJyFWVbHlj2rikxGgpkC8jK7gdO9DgO1E0h02
	 XAy7xVUQNyaCpb770u3VdGZnvFJUAu0/RCy997FI5oT7Q6MTKEm0fkSv+c1bhpyMH975A
	 NVAlSiy5SM67Ncm3+zLhhk56NI3oLXYwWeMwN4dZnRmfffeokzf3N4pa8RiVwOtaeKDi4
	 fI9AoAldkuYKjWSixi/1JL1slVe7HAx4CtzD/M9zuanFIyBZg/95sTd5ykVKDX9FjO7DE
	 FSOZ0Q74jALfxiqK9Fa3VVdDMhyT+Mr4V3Yigd8hEOJjDJTXBEA4y5NJl4XHIXMyRnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796839428;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Zv6AcVut4yZHCYnYgVVTFHtOjz57SRyfjAM8+0Ifnoc=;
	b=3K+5AH9CF/H4MnaoY53Nrea1TVurjeJeJUENe/CU9cLoQIe1LtRzWxKj4jPzbAsyf87k
	 yTu+U74wmD9lVFu5NoTfje6dxXrfZDdWYTmJlxABdEKUTkBfD3kKBDSmC3JRELLfvCxp4
	 8mluN4N0wi2urFm6CCzbWUWDjggddfZQiqUIuDCtK4CmErszXBiZTHVez/d1Vpi9faU/q
	 KZUrRoHVbgbv5JWP8sjjMvRgl81WJvinZyWW8KlmWkolAkZazBlQuS8pd5/nC+37nf5mV
	 GWMiLZwk0VTOCUj219cpWZZK0Swe5KQ6BOjBYCURrMmcgc2fhX1xITR8+pat8Phsd5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=fBGUGI55;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6126F606A31D;
	Wed,  9 Dec 2026 18:03:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6126F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=fBGUGI55
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796839426;
	bh=32YifE5hbmR2bfPc/qwWOuHoM6hiqCbzr7fkFYWyqhE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=fBGUGI55LSV9IaH/NXrIY8RTZK+Hs9AQlWSNZPs/28nwBE2+aSJ8oH7lG9oso3nr+
	 jhye/GQ3b+6nwpDlw4zUtfjNMXV3LwsJM5nSUm1BbM+J7bNEKgvApnEAzc4oP7RG7+
	 c7pvyFad8gtDmVXYBHMVwtNR/9HLFf4fay8kZU7RwkBsE+fJ/DkKAAcky/0KJdeDD0
	 4Qdb27ZeR9KTr13nyXt6YROOFaQzdtEt2J/m9S7+Rem91a579ltxx9Corgpabv58Sr
	 Eg/OTqjFCMrACFK7FsYQt476cxRn6UslsXRI435zn5BOsWt3AHkSJ/y7g1ugpcdmxz
	 QqEo3HZqhXCXQ==
Received: from [100.64.0.241] (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 0ADD917E0183;
	Wed, 09 Dec 2026 19:03:46 +0100 (CET)
Message-ID: <8cf38aca-e781-4207-9af1-b13b82b758e6@collabora.com>
Date: Wed, 9 Dec 2026 20:03:45 +0200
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
 <cf741509-a741-4edb-b630-4c8f6d1cf3db@lunn.ch>
Content-Language: en-US
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
In-Reply-To: <cf741509-a741-4edb-b630-4c8f6d1cf3db@lunn.ch>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/9/26 5:50 PM, Andrew Lunn wrote:
> On Wed, Dec 09, 2026 at 06:09:02AM +0200, Cristian Ciocaltea wrote:
>> Some PHYs cannot advertise an arbitrary combination of their supported
>> link modes.  For example, the firmware of the Aeonsemi AS21xxx PHYs can
>> only be told the highest speed to advertise, while every slower speed
>> the PHY supports is implicitly advertised along with it.
> 
> https://www.kernel.org/doc/html/latest/process/maintainer-netdev.html
> 
> No more than 15 patches in a series.
> 
> We also tend to interpret that as also no more than 15 patches in
> total active at once. So you probably should wait for the net series
> to be merged before posting this series again.

Ack, will wait for those to get applied, then split this up.

Thanks,
Cristian
