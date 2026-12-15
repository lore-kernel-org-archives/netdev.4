Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363888;
	b=nI+52xFt86tPTR7CGgd6M5h9hTz3GCABluVfW00TUBGLfaLs/Fhl5K+d+QJgZKT5vN0G
	 DVwpE7/X5O5YLuKKF2VfksldjgEeyyST61UETZSK5IQ4fwMznv/t83FwjI58UzY9J+0YS
	 oN//C7pPDfM1U4Uxflbft8FjotIkoJQP/Rl5hneGQKZWzqeWdfsQDDttSIw2WPFefqdbs
	 PBCX9Z5CoPaPEwyyMu7mcAF6MVJo5CXL86C8O9IP5owjil2BQ9GFIoIg17bwWhb3vHCKF
	 mqZpBQKkhJsut5WLx3dDeqM+VDoPffXQzrNuKWZvqfvnTESlIdDp9CdLC1xphlsHFug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=r9MU4dqWHosaHO111A3BWN4a1WIm36vUDzw98wLHzA4=;
	b=SClxxSvwIsSa+GQca3K6WB4B6Uk1YnDBBcYyytl9q5PoPcmccSLZCLsYkdlqzF1lZ5hW
	 yb8nYlLO69runtzUBR0m7JP6Q/fbYCymLB1j+bGGBISwSfr9ssmc1DO6JWI5hXhgwBKGA
	 mbYo+yvt/uq7CyYRkv5PEW100hQSEJNcGspnDIo10qoXagDuM62da1+y9ZIizfEaTkOkO
	 FDXU2AsaZqe777YaLhskhM2gwVnbEFDCiyTBl/sl+k1rroEETJDD7l8dn91RDJX3PHt8Z
	 MabdkvtgPkjimoqyuw+nypCymAq0lXYjsh12CgdA9BkS3jSY6qx+k81g3NGdDKMQsQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=T1WkLRDg;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67DE7606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 19:44:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67DE7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=T1WkLRDg
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so718466f8f.1
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 11:44:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797363887; x=1797968687; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=r9MU4dqWHosaHO111A3BWN4a1WIm36vUDzw98wLHzA4=;
        b=T1WkLRDgV7tsj//z6M/qrJlZNBM0+5Y2nwqPK/OiWzPBG/NLOyiyGPuTKJWgRPGj6Y
         Jk9dAXIYzcIKOikMk7HVUS5/jgQrL6BXeX1JznvxkwWN+3wVshDdSvxIJCRRrWWxJ3NC
         deixXNvPvkJrFRo/ZkykM2HwpZ0cmT0lDj0KnxkUZadvjYFsLXrfyM0DrVQs3Z6DJnIr
         4KfXw5Vc/KIxSJXse3SSWiTsuUW77ONhiWW5F0OzyybsYUP8a1Ouif8sg4w8XtGA7zM6
         E4NFKtnQ3SgZuENOZ9oyr9AfNcuTZsqJuDBqW5c7wjMnFx7aNhofGoXwAZaG0cmNrMcK
         Luow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363887; x=1797968687;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r9MU4dqWHosaHO111A3BWN4a1WIm36vUDzw98wLHzA4=;
        b=rIo+Nu8VvxudpoQU2WgtkrE8+e98KlOVyAl/0C6G+Jsc4MOU+G8nwv6NPUMtm/hcDI
         RIcqFqu/j1r7dVsFHvdX416FTO3+Mbn6pqDQL2JI2r8VucMGeNcyiAx+jAZIdJFk7IeL
         omfPZm0+ft152UwAgXVEHZ68e6oYV8rysWC6ib00qsFRsjANVFygi2SuJ8iTe/ir2sP6
         qvV1bt6HsaRiF20UC7KJoi/FztqHMd1qNDeQVjU0TvLlui3mFzESbqEig7szNqZSRHlA
         B4ITenOKubK4k96bzWM6BtaoyRIPGU5ooH7gXWfVZ5SrSYBMQTQ9YZWa2E7uhx2sCYPV
         +Kww==
X-Forwarded-Encrypted: i=1; AL+hErHsFO4Tf0ad10SiHfTgCnc5g9hmunVpPiu+5VLJXrr+ucMmnsfeqF4/qKPkbh3AmkIT5h3vgPI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGL7c6xQ3wuY2XWsAa7yujH16TC4/vhj1ZyplebAjEG3w3tCdmU
	gWdMsYCwD5WkqcfrFYyKJ+jXeqLuBPUA2zilzl4tsAknFVa6Uw9/z+feFKcrWUL92g==
X-Gm-Gg: AZFdTZdGIS9bncLJc7RRnTdE63Nscrq1MF+uKDAVAxVxcwNddp12oqgLQitZQ7ZCOGL
	HBh6Mu/qvx/Syok48vAKwOLayYpk1+LvwMo5vZoylquQb/XFz4xuEmt1wOPNYgooA24DTytID1j
	vNlDOC3qFxj+yUJqMWHD0VzIZpdMe/mw2DzXsKwJOFmxl/uAZQXgzMqQ0y8/V5NDRhGSdPw10Pm
	+CcmcEI5i/kIiuaHXDGQyRjN1sMso2LrfFqkfBv677fkpFXQtFI+htPOQS3qsEK2QTvPabQQy/U
	ixnSxKiDyR8o9Fudzk3MkrMS8dSJKWhKCNcPdC6Ci0BGQyDQdRv1H+46bNmYSw29iih2u32raOn
	wAm8t+3M+7j4O8KB2s4KNNG25CIuUFjLUp1f/IH/pqOEnYOWhYx82uuDIyp/ZTy0UX/jjmYCGr8
	ik6yXs9NDIZBGZ6ZYkJBEUo8KvayE+FlT96bkmrzARin4t6LQun28vR2oui6+WjnExxTvJQ2vxh
	chdx/4087twrvoUzpOChUkcFtxWlHypxiqy5qMSKdrcHeg39dea6TKD4XG4KGDeZ8XzNypI9Dvb
	Xzkic222LpQ5iQq0er6TY4d+4T+tWGUY7E0a
X-Received: by 2002:a05:6000:18a5:b0:4ad:2699:74ec with SMTP id ffacd0b85a97d-4ea5c41e2a1mr558399f8f.39.1797363886605;
        Tue, 15 Dec 2026 11:44:46 -0800 (PST)
Received: from localhost ([2a02:908:1578:7a40:3fc3:ae4:1500:f645])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm510757f8f.58.2026.12.15.11.44.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 11:44:46 -0800 (PST)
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
Date: Tue, 15 Dec 2026 20:44:44 +0100
Message-Id: <DNLKBLU9H3UE.SJRXC37W8KJ6@9elements.com>
Cc: "Conor Dooley" <conor@kernel.org>, "Jean-Marie Verdun" <verdun@hpe.com>,
 "Nick Hawkins" <nick.hawkins@hpe.com>, "Philipp Zabel"
 <p.zabel@pengutronix.de>, "Rob Herring" <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>,
 "Andrew Lunn" <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, "Eric Dumazet" <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, "Paolo Abeni" <pabeni@redhat.com>, "Heiner
 Kallweit" <hkallweit1@gmail.com>, "Marcello Sylvester Bauer"
 <marcello.bauer@9elements.com>, "Russell King" <linux@armlinux.org.uk>,
 "Tan Siewert" <tan.siewert@9elements.com>, <devicetree@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <netdev@vger.kernel.org>
Subject: Re: [PATCH net-next v3 3/5] dt-bindings: net: add HPE GXP UMAC
 Ethernet controller
From: "Michal Gorlas" <michal.gorlas@9elements.com>
To: "Andrew Lunn" <andrew@lunn.ch>
X-Mailer: aerc 0.22.0
References: <20261215-umac-v3-0-8197af91cffb@9elements.com>
 <20261215-umac-v3-3-8197af91cffb@9elements.com>
 <20261215-hardened-wilt-936ef44e4a49@spud>
 <f8685bf0-0e88-443e-968d-7097119e8139@lunn.ch>
 <DNLK8K325Z2Y.2H94BB2EA7IWM@9elements.com>
 <8e0a21fd-bbf5-4c33-8d7c-a8463dbd29e8@lunn.ch>
In-Reply-To: <8e0a21fd-bbf5-4c33-8d7c-a8463dbd29e8@lunn.ch>

On Tue Dec 15, 2026 at 8:42 PM CET, Andrew Lunn wrote:
> On Tue, Dec 15, 2026 at 08:40:45PM +0100, Michal Gorlas wrote:
>> On Tue Dec 15, 2026 at 8:28 PM CET, Andrew Lunn wrote:
>> >> > +  use-ncsi:
>> >>=20
>> >> Missing a vendor prefix.
>> >
>> > The concept is generic. faraday,ftgmac100 also has it, due to aspeed's
>> > BMC chipsets using the faraday MAC.
>> >
>> > It should probably be made generic within the DT bindings, added to
>> > ethernet-controller.yaml.
>>=20
>> About that, should I move it up to the ethernet-controller.yaml as a par=
t
>> of this series? My initial thought after the bot mentioned it was to do
>> that as a separate one (which then also adjust ftgmac100 bindings).
>
> It can be part of this patch series, just make it a patch of its own.
>
Alright, will do.
