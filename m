Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.251.229.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648777;
	b=DiO0aCcH00ZV2v5xkEi50DkQyV9c+lWB0FP3qjLlBfCXR90QEvICRGJGqHY9Lxj1Vvh/
	 igT3BykNboLlC6eo7EVckP/YQ7iAI8NOAJG22n+lELO77cDkv24J5d3bu6fRJ6KQ54NaL
	 y6osGfmvQ70Y/NFir0TED4iZAXBxA5W5lK8DJOwZzxbWPT0fd5Ce0/0nd2EeS2iciZcU9
	 htVbm0csnmlI9AUH2uhkVRB9t7ybS7m5FcZcu/RhKWlLqvrItEy20I3+Ti42UWDdfj64Q
	 QhryTxqlJdLerro0aZePGHrDK6l2avTu0KxTnNMPXn4YNmZPjplw8FSs1P7XEcXO1+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648777;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=A5UNmocZfKP/fcT4sqXTX42qkzu9iqwMzpeQ3WWk71E=;
	b=QQvawrJPltlBrU7JUmqWG1dJbq3VEgqg94ln8u0pjOrggYmUcacqcAjV4vnxX3NIOi9D
	 JcfeogRQyhtQ2hB7DlJVg7X9BqKj54lo3AjuUHPwE2/W1b65rbtE9WMHDrPE16YpYEmho
	 ofEy58BBw21lYdRojppGIu5XoMyKMc9MUVDGG6iLv1swWDLcRlog3t6DwBVsAHw6Xm5/J
	 gusFOnSW6t7k3BPONu16wjkCEJlkOH/CbIdoUNEYuE/bXGV129eTCkU3IUAzl0Y6aCIDV
	 CYIGMXRPOdgP7FR2CgEyHISbMIBWRd0vpAUUfTDee/d7AzhpgR3TrTJhpY9H0wAS5kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nabladev.com;
	spf=pass smtp.mailfrom=nabladev.com;
	dkim=pass header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=c0r3201t;
	arc=none smtp.remote-ip=178.251.229.89
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44D84606A31F;
	Wed, 30 Dec 2026 16:39:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44D84606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nabladev.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nabladev.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=c0r3201t
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6021010C6BA;
	Wed, 30 Dec 2026 17:39:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1798648771;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=A5UNmocZfKP/fcT4sqXTX42qkzu9iqwMzpeQ3WWk71E=;
	b=c0r3201t1OPdWPC+peTu1YjTvhkgzIlSiJZCL6anJTl8ZKENDF3CePufmPx8jv7IcQaYhD
	hMgofI9qXqYqrANx2PlrZ7z0WEcz8PlfA2khWTNZ5cAjNDbl1otGrWT4P3SaAKzNp1AzBS
	Nj3LTqAgmH+BofSkZEJ5IMT4vmaXFq/iheeAFVOLd/ewouYrZ/5tYVEDPCLV/qu+EpDt2D
	tMHbNi+m1J9VWgWQBKPolj8zSWwbCfX3+68JbBZqBqsLCY5VfyWCURxXk2YYJqB/fdnBDP
	zS0wkIcpWf0/mO293Shun0onHx5R+ejrQdGp7pNs33zdk5rlH2QemWNCOvwN7A==
Message-ID: <c146c8d1-12d0-43f6-a903-5c1e573898f8@nabladev.com>
Date: Wed, 30 Dec 2026 17:39:26 +0100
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
Subject: Re: [net-next,PATCH v2 1/3] dt-bindings: net: dsa: Document optional
 MDIO clock
To: Andrew Lunn <andrew@lunn.ch>
Cc: netdev@vger.kernel.org, "Christophe Leroy (CS GROUP)"
 <chleroy@kernel.org>, "David S. Miller" <davem@davemloft.net>,
 Clark Wang <xiaoning.wang@nxp.com>, Claudiu Manoil <claudiu.manoil@nxp.com>,
 Conor Dooley <conor+dt@kernel.org>, Eric Dumazet <edumazet@kernel.org>,
 Frank Li <Frank.Li@nxp.com>, Jakub Kicinski <kuba@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Rob Herring <robh@kernel.org>, UNGLinuxDriver@microchip.com,
 Vladimir Oltean <olteanv@gmail.com>, Wei Fang <wei.fang@nxp.com>,
 devicetree@vger.kernel.org, imx@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org
References: <20261230145707.213850-1-marex@nabladev.com>
 <113e9340-f8ca-44fd-b437-87e74b9380d5@lunn.ch>
Content-Language: en-US
From: Marek Vasut <marex@nabladev.com>
In-Reply-To: <113e9340-f8ca-44fd-b437-87e74b9380d5@lunn.ch>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

On 12/30/26 5:05 PM, Andrew Lunn wrote:
>> +  clocks:
>> +    items:
>> +      - description: MDIO reference clock.
>> +
>> +  clock-names:
>> +    items:
>> +      - const: ref
>> +
>> +  clock-frequency:
>> +    description: MDIO MDC output frequency.
>> +
> 
> mdio.yaml has:
> 
>    clock-frequency:
>      description:
>        Desired MDIO bus clock frequency in Hz. Values greater than IEEE 802.3
>        defined 2.5MHz should only be used when all devices on the bus support
>        the given clock speed.
> 
> Why is that not sufficient?

It is, I missed that.

> Maybe add clocks and clock-names to mdio.yaml? They are generic
> properties which other MDIO bus drivers might need in the future.
I will do so in V3.

Thank you !
