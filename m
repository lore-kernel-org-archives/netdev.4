Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796160797;
	b=MfbfuckQWn3E13xA5ZEoQimzrnEIfAsswhYvxBhp36wDE1QSNlACKED3BJlDtvngw7Sl
	 fbcN3RQSLUUKhdAccjOV00yA7lzKq29QqBdojiz1aBVeqECG3v1Eh7XVh45pCC8RPP/Bd
	 LV5mkUS0KyuukqmWQmF28v/WQ/aQOmhAR7osklhCWKU8UAT025X/SauGWAOaalPiYA7uU
	 vwPXFTOM9TkWRLDNT9vTdT74aEVuCP5TiTfEWPc06Odf4NKT2XuH2dq91zxKgE160HOAS
	 1s3ZTSbR6qpcLa988GzNmzMKXsHBvqJdotOTuyZeJSYATpxssY4dDuJLsOUzN7SLvyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796160797;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=AzCiq1f6VKseie1B1LSGhDeGyx3VMBRjVzC3fUHGyes=;
	b=eZ0ObJD5Ow0x//bn/QMqSepLppbemSAmPuTKQSmffV5ldAgXFqBitrDBIDvexsXeoCSv
	 N63dqEXKNRVGOLLfPgQytNww6f340p/0gKQQmp+NmCKOIr1bzAviYJqpzuTfTz4j0aTgA
	 mhjwK74TtJcLiWyyIdKxmUHXCsQHK00qQKfv8G4ZBpFgS1Mm2rF/7d32G8SSCVbbx4hL4
	 NTrMB9h2ezOMnsbPhdZ43rBshoO/rGfMXekErSGxXorkeIIUClOJUY5iRI+qDIKYtQvZw
	 aIOpEbd/OT9WoHERXz2cjCkKBJ2B50Evpa9Px2jeeT+XBAru1199bKQIiPp0w8Od3yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75D4A606A31A
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 21:33:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75D4A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b532f8a51eso2260474a91.1
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 13:33:17 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796160797; x=1796765597;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AzCiq1f6VKseie1B1LSGhDeGyx3VMBRjVzC3fUHGyes=;
        b=ewbn9LHaAlc8qkLBFctbGGGjCbyf/km3SYfKgcwjl0VjuHvw9warw10KNIKWAygUuM
         8qGmQTzGWg8FERiIMITdjgwCrA7y6c9ubIICYE1BVxncj5dGKiGR7Wkl4ZLxMkOQQcvv
         YZi/b/crabx/u3BFoKLqYAznb5eRd9m4yqMP0zDWlF68d8n7ayUD9+EbTu8D/lDTWEWP
         OVZIdh7J3RpqSwYXVoNhjB+2n5g4tMRyWKYEl5kY51iQrUQDtQLoNVAF+Y3+1+KlcEFw
         c7MgP9nJEUKIy2VN51GcIsaPxuSKl9+TEmdOGrS1wx0AjTQNAHjTNgsIoXg192dbT56W
         jOTA==
X-Forwarded-Encrypted: i=1; AL+hErEspzEiEn1WyD/6JTGLpio2pCuJbWu8nzrMVcYvCgqaFB8/XTaEYV0n9avkc3CNREcIpjywvx4=@vger.kernel.org
X-Gm-Message-State: APuU4Z98EMBQJUBOfs+JRto9Dm156boXno855asWFUFu1Ujy/XzHL8jd
	+H+mExIjEE2xQWZFO+VpXaFefTj0WGhjaXqxtaIaYabh2pmQg6H9b3bN/Wx2DmGm
X-Gm-Gg: AZFdTZcqbzHdIVl6ssZRlzyhFRlMtHaom2dgd7UcTer6wdcAKy7jyeT7xD4KjTsNHPM
	bSPtd1XDL9IbxQH/zDsoxq4OY5RzKX5OtSxJoSr96X3SiomfUNBsmintUZsmvefX8fkYMPDvZTi
	bNfpLRMWUypzssW3ZdY4cuet6IbucK8EZHOZir2V7RMfgKPR8MAw0Yk+pzUti9VbXHXDWsH8sbQ
	Bku+C7z8tKlnB3NTJnzlozVD5/kw8rdIg49a4Alqq2jxs0XVLX2NR4fdzJrbiCRLrshZXo5VDxg
	O13zDGpUBbEm9c9+WX7U3upB8xy0Ad1glB2Q2W2QYnHZTMFtaAdlqCY9O3JP+pwUz3ch1Gqb0O9
	5jSrxkNWrInEGyDAAlro8omrACTDHyzSZ9NlaLv72pEFr8YNmtwKg6umThVMXglvN+TuIKYT5Hu
	Do0moyYS4aKplF1lLXNwWUGF6LwlQw3+v2sPhQeu38PSEpoqYmrRKlDO3waEDVYEs4x8IXXUOvV
	aBkUKXiir7PNPTGjy7484Dc3asq520f7R27AxWPhT9fRy7YGYiBYk214WhvhQVLFEuYdKNxMBZX
	1h4d4YsDVarK3ZBC9Rj155UyN1dv6BQIiOLHceJD0A+jhw3n2bgRaCLgG2es4k6ry1rDT17ms5t
	u55zqv1iyUyJFJ0GDqdf64ILV3Yk/Pao8uqx3KvIiV9U=
X-Received: by 2002:a17:90a:d2cf:b0:3b0:92b2:2e74 with SMTP id 98e67ed59e1d1-3b41c994355mr34113048a91.62.1796160796600;
        Tue, 01 Dec 2026 13:33:16 -0800 (PST)
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com. [74.125.82.174])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40578d771sm60648318a91.1.2026.12.01.13.33.16
        for <netdev@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 13:33:16 -0800 (PST)
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso7314263eec.0
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 13:33:16 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF97AwFu0yZ22D3yhnBL3zWXO1l2+Suy3QaNSMQ181RJpMHf3u7UnQ0yK+F4HEvxTz+kN+KTUg=@vger.kernel.org
X-Received: by 2002:a05:7300:cf1e:b0:36c:b138:651e with SMTP id
 5a478bee46e88-3857093fd1cmr43336169eec.22.1796160462278; Tue, 01 Dec 2026
 13:27:42 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-e1000-phylink-v1-0-21e6f1c816a0@telaak.dev>
 <20261201-e1000-phylink-v1-1-21e6f1c816a0@telaak.dev> <50513673-92e6-409e-84db-7f3b5c45db83@lunn.ch>
In-Reply-To: <50513673-92e6-409e-84db-7f3b5c45db83@lunn.ch>
From: Joseph Telaak <joseph@telaak.dev>
Date: Tue, 1 Dec 2026 16:27:31 -0500
X-Gmail-Original-Message-ID: <CAPY4CJ76jnD_xGUTMUUkH=dOaOetmO6BAoqUX_scpmT2FcuZmQ@mail.gmail.com>
X-Gm-Features: Aa3M54o-V1twhjycVptAzq2C781yK3WOouS5tkLW4cfM9KtC2lZ-5fFnkS7Gwak
Message-ID: <CAPY4CJ76jnD_xGUTMUUkH=dOaOetmO6BAoqUX_scpmT2FcuZmQ@mail.gmail.com>
Subject: Re: [PATCH iwl-next 1/4] dt-bindings: net: add the Intel CE4100 GbE
To: Andrew Lunn <andrew@lunn.ch>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>, 
	Przemek Kitszel <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Russell King <linux@armlinux.org.uk>, intel-wired-lan@lists.osuosl.org, 
	netdev@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Andrew,

> This works well for MAC/PHY pairs, but not when it is MAC/MAC. I
> assume you have the switch inserting the delays? That is O.K, but
> having a comment explaining that stops DT developers trying to sneak
> passed a phy-mode = 'rgmii' for a MAC/PHY pair because there is an in
> tree DT blob doing that.

Yes, the switch port inserts them on that board, and the MAC adds none.
I will add a comment to the example in v2.

Thanks,
Joseph
