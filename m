Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427347;
	b=UQLdv53yogbnTQ/QXCYlGtkv+cmU8OyJ4g0aw9jyxz/l5pz3idQQ4ly0lUVm0gIE8JBY
	 4hx2DR4gy4pJtuD1kZnzzC5/9lvL8AlmKJg9RP8ULWfK7d4GAEPculDVKyHb5V/I54HT3
	 sAWlgRhYZDT7HHAEKVoNSPjGACX7KaxXWanFN+2TLmG2E13JtCNFI4c0vBM3ZxncX3b+z
	 ypv6/mk5w2lzoxRSONOxtS1lL2y1nxpLf4wS39l5zEMMRpj0obMfLQwCR9unBmAXKrG1m
	 fmNaO0AnZYBbLIY6dR83TaVo9ZARx9TVdfFtxpoChWquVuBIQk3M48pVWYZF2etiBWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427347;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 To:Cc:Subject:From:X-Mailer:References:In-Reply-To;
	bh=NevzDyBRPn8pQSLtGE9Zegskh+j6HrFXuJRJev1DOt4=;
	b=zBOS8SbevWP8Mf0fqA+G85dyR8fqA2GQ6pPU+L7USXM2waJlvOcsoEFi1/IlImalwA7U
	 3tRguekHLIFbY0/FcNPZcwqscg1LpF+nBYRbCInfthX5RKHV1YCHazF+WWHfnN+AdvDm3
	 /bBFsdbM5WYHdhOjSeRdcKxdn7rkslI7mbUp3trjjoc8wR8QsyctXE1zpNBXS5d0jShS4
	 MKp89iKCqPCNWO7nWVOAIvmt8emhx3gEjMjYQE4IW0a9R//XnAivp44hwlFSyXItVP61z
	 cj0fpmyxpb3vgi7k3+gzIjwaFh16HvLkAdvhyykM1Y+/XrqpDlzJgcW0+VryDr+xyRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b="Ant/SXEM";
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2827606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 13:22:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2827606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=Ant/SXEM
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso1218204f8f.2
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 05:22:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797427345; x=1798032145; darn=vger.kernel.org;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NevzDyBRPn8pQSLtGE9Zegskh+j6HrFXuJRJev1DOt4=;
        b=Ant/SXEMAqO/O82pEF07Eqhw6O7megXFpdJe3s0KWKlPGjKXD+nWEn8FZj825+t3ua
         +TnjOu4h5Ig98NmC8VzVOvCpdFmY0M07w+pHMDMAK73adN6O60tmCOgH9vh26PFfnnzL
         xxCJMqmh3RE/6jEFQA+2TkCZJfIozxhjtYMopnU6Au22+oHXtmlwaioK1QDyR7D52qJc
         QETgPz7j0I3hEz4wMIpZp2pNQAG2j4GyDbpZqZ+5kugBEskwPQ60qgN6GO2JM3lhHqIv
         Y2P1xhEpnlBVSrTYps2NJMJ9qcS+HVzqe0Pw+TrZ3aPONjTQZcZFNxSci9Qn5PS9vJtr
         dHnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797427345; x=1798032145;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NevzDyBRPn8pQSLtGE9Zegskh+j6HrFXuJRJev1DOt4=;
        b=OoVqe1LBvV8rifT6lSyJrkjS3jjLmWpeN9PUb2wTI9hkqUkObWCT4W6a30NSmnPvBR
         v7VI6cHc7gzpuyhVM3CI9IEiae3sLjnkyEjJJ6nQVDKxc7f2yFxxgi2YrSR/zIa9K+fz
         YWFE19qGywBZbwxUUS56jTftKYtjt5s/AMNAe8lmmSMxz83V47Ebmu9PafMoiVlH1KsI
         bTZuzBtogtJn8P5YNMQ9hFn9pdLCWI/WurmCyxmn5skY2QcdZwza9DR8FXEHyTgDYa73
         TyWdfmtY/wOSJx/GMXQueiiAyMNuTJBly7o1GR0uEU60dMY3hpQaeDkWnkTRMQ5sNI6B
         GeVQ==
X-Forwarded-Encrypted: i=1; AL+hErGwXKtAPohmrKJErkGPqeIpifnmy89tIn9OSKBTSTu8hIaEwEAfKg/BcHeNv1r8ulXc/J4gu+g=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3j5Sxv0TCyHkEgptVi9Ab+EVN7apMLGvZg42B1MYjrbgV53N+
	qKUirm1ZMX8Dj0jn9Ek1cmVPNxbQ0//WGbxd91rja15F7lywrQ+pH2+537l0UxA1xg==
X-Gm-Gg: AZFdTZc3mu293lO+jmXiLUs/RQUMpibVko+O0mFh3GRp4oz+K7MQzRjhbHs2OtjYOkj
	Oe7cmCx8VW4FZ37PtucDJORkYiAtKFe6HTAyGMQTYYptB/3NNKpT89utx01eHvUCw0YVdr5HUqJ
	7wAwLH/tlPZwyj/9DdY85qEqwHk/ML3pMRTrEMQllDdkguIMniRCgH5qVGtoeZcBndhxxWpxrxi
	6qq3vSQ2RK97zPBGlb605hICEVshI2MlUDLKRx/jP6Gc+GXWdYL9R7+ZXvnBT1JVTK7qRDqak0U
	0hJ70RWR1V4F8Z/f5HkEWI/coA7GHGTW3nzU2sZRxLfBFWoIWWxTnBtOqdeF40VyBfZ/jSeIr6n
	JRyYj/36njSImIX+NLiKI7PILg1HFJm5sBYoDGInB+mEFhVfspSeDIf9zJDF+R1BLNJcvUT+5jC
	iP0g9b3VJodkl0Yuxs7R2rqHswH3Rt1f9KH+WfwGymA+pUxog6C9wkKt4aseJnvhFun/m64QIxn
	l4CWI8INze6ziAMnEYFbWiwE0Qh8AoD+FNyyQC0E5LqgE9iGo0gXPXb06p/aTAkF7xTcFVOVyVK
	EDL+Q/hKUR/+Pirz7zBByD7GIUs+eMLavuzFDqim9DqHBarFR8RhGiwgkPMp7zO1VV3i8U88j8c
	i
X-Received: by 2002:a05:6000:2012:b0:4cf:4a06:5d26 with SMTP id ffacd0b85a97d-4ea5cbc9d14mr4535939f8f.51.1797427343149;
        Wed, 16 Dec 2026 05:22:23 -0800 (PST)
Received: from localhost ([188.111.3.154])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e60bsm5590360f8f.11.2026.12.16.05.22.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 05:22:22 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 14:22:20 +0100
Message-Id: <DNM6TD3O8Z9N.MAY03BYWQNPX@9elements.com>
To: "Maxime Chevallier" <maxime.chevallier@bootlin.com>, "Andrew Lunn"
 <andrew@lunn.ch>
Cc: "Jean-Marie Verdun" <verdun@hpe.com>, "Nick Hawkins"
 <nick.hawkins@hpe.com>, "Philipp Zabel" <p.zabel@pengutronix.de>, "Rob
 Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>, "Andrew Lunn"
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, "Paolo
 Abeni" <pabeni@redhat.com>, "Heiner Kallweit" <hkallweit1@gmail.com>,
 "Marcello Sylvester Bauer" <marcello.bauer@9elements.com>, "Russell King"
 <linux@armlinux.org.uk>, "Tan Siewert" <tan.siewert@9elements.com>,
 <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <netdev@vger.kernel.org>, "Georg Hackel" <georg.hackel@9elements.com>
Subject: Re: [PATCH net-next v3 4/5] net: ethernet: add HPE GXP UMAC driver
From: "Michal Gorlas" <michal.gorlas@9elements.com>
X-Mailer: aerc 0.22.0
References: <20261215-umac-v3-0-8197af91cffb@9elements.com>
 <20261215-umac-v3-4-8197af91cffb@9elements.com>
 <69183c0a-f326-4f94-ac74-5a91af0f4985@bootlin.com>
 <e8f0db77-a7ea-4282-8b98-4b8864be90ce@lunn.ch>
 <f5d14265-6f39-4fee-b2dc-29af6575fa70@bootlin.com>
In-Reply-To: <f5d14265-6f39-4fee-b2dc-29af6575fa70@bootlin.com>

On Wed Dec 16, 2026 at 9:13 AM CET, Maxime Chevallier wrote:
>
>
> On 12/15/26 20:23, Andrew Lunn wrote:
>>>> +	if (!umac->use_ncsi) {
>>>> +		err =3D phylink_of_phy_connect(umac->phylink,
>>>> +					     umac->pdev->dev.of_node, 0);
>>>> +		if (err)
>>>> +			goto cleanup;
>>>> +		phylink_start(umac->phylink);
>>>> +		return 0;
>>>> +	}
>>>> +
>>>> +	netif_carrier_on(ndev);
>>>
>>> If you use phylink, let phylink handle the carrier state, you
>>> should only call that in the non-phylink state.
>>=20
>> I fell over this as well. But take a second look:
>>=20
>> !umac->use_ncsi
>>=20
>> If we are not using NCSI, we are using phylink. And that block ends
>> with a return.
>
> Ah I missed the return statement indeed :(
>
>>=20
>> So if you hit the netif_carrier_on(), it is NCSI, not phylink.
>>=20
>> Thinking about this again, it might be simpler if the NCSI case used a
>> fixed-link. You then would not need to special case it, phylink can
>> handle both and carrier management.
>
> That would simplify the code quite indeed

Alright, will make it fixed-link.

>
> Maxime
>
>>        Andrew

Best,
Michal
