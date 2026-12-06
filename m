Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796600357;
	b=0DDsRsobShyR9UCTn8EQD1/9+6FtMyhogPCqZZmqRQ8/HJdUPbpiBRaMXFJsn34lHX59
	 LLIREspP6mRg2WC62ctIyruZMJ1iJcMwPQ9xnKT8LbESeCMIUJN6UNFsov+lfNn3FH4KS
	 aaBmQ8yFSYa1BglR1y5Atn3fi+stm2nnB5ur3AWCLrBwcxdjSXSwg8xY5RYIYeCjbLNS1
	 QBLO1Q/whWC+EFjpuQoiBaDCm8F0VeY+y1mcst+wUfb/YRtS12NJm9FvyasCWcMSWV60d
	 1x8/k5N5LUQptQki/PULTjboL6mmDhzSwnPDl7asNyWYYks2qafLfKKuz77/cpcsjig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796600357;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 Content-Transfer-Encoding:MIME-Version:Content-Type;
	bh=cZCLqSxJpY8kmdaMxBFjskJFAWrX1fY4k++nYRcRAxQ=;
	b=2Nh5L1NlWsCDnY/+kWDBPdAPfW9Rj2NlwNXNAaUGlik3WfqAAr0F8WqKYX4WphfNUAID
	 C1ynDQmaTIC6hwS7/xGsVMjTZmZ3RgzkscWtr4pQJnWqM5tSu5riBQV2FogYFL9S2r3HY
	 uGh3kRva/ri0vFfNnAX9OV4TNFvk0+7e2HhHq8xC+k0VotRQepY4RYklcn2kAhhgxSrKz
	 z05n5WDyF6iSeuXVLsJmGXibl71fI8uTRVznelfGq0aonFZeoOXAbCLdwZvQjOvlzVHwU
	 R9cbOWODKAo7L1Tyf/k7mz91r82G4zhJigampTQgJhSWbk4tImptFKyZM4vxaT7j7Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GKbsngpO;
	arc=none smtp.remote-ip=209.85.208.177
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com [209.85.208.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82270606A322
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 23:39:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82270606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GKbsngpO
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3b00573377eso15687011fa.1
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 15:39:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796600356; x=1797205156; darn=vger.kernel.org;
        h=content-type:mime-version:content-transfer-encoding:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cZCLqSxJpY8kmdaMxBFjskJFAWrX1fY4k++nYRcRAxQ=;
        b=GKbsngpO0Po9Q0d8Dz+BhbXoTrBdk4K4xhWwbnYvZaRbgwzE1T8hsKcVIljOZE6qxQ
         MBd69RxUOmyQLXL+H0dqOJ0F7ls62Rv3gC09N+/C5cWu6qXcxO9xY3oVXYmPqIxzJ85y
         6WPRr8Xdusl9hBKDSKi3CVcM72mU1R6A7G35RPK2z/V5oqjh1m8PjZrpbZCxLVDo+g39
         rXcgjzQ4oKsFpH0zDtP4qDPEqL2W1vqDh26RDIXwuuJCCJFYCwnmO0qDmqcYbJyBeJgN
         33MRUzW8hz0CO0KALnOujWaZfeX2G9rH0/rGYxua2tPTht5HyyfUqlkqAzt8B3hewhO0
         Bgkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796600356; x=1797205156;
        h=content-type:mime-version:content-transfer-encoding:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cZCLqSxJpY8kmdaMxBFjskJFAWrX1fY4k++nYRcRAxQ=;
        b=MugWYEBdzneIMyk4KXd8kChKSG4X8gE+mFk4Ja/ekP3b6e0qKFYiaI+FNrfW/bUW05
         n55SdkN0rC+wi7XSYxSe4TazHbiNd+ZIYYNVAsMMVSCiIHbSBS0aefX5cuPtY/jKrd+g
         2QR0gV0+XqGkJL3CNIj95p/gSXXjopDyhSfKLQKBD3bBIG6QRR7iinifs8XAVGSekdSL
         c4WwZhdCx/Dw0Nc5PlKvsZOOpGNdcPxPWBP3NRCssMTtGJTRQX4ohaeiDMPnLqdBvPC+
         5JR4ohlg3BsCOK6OTODUdogEXcIiPVRx8p0KJPw9wf8ddXQjdJqeBYgWLxiyP08B7WuW
         eYBQ==
X-Forwarded-Encrypted: i=1; AL+hErEWJ0skr22lH6zkBetORM+KRELtWzBEdlun/fF96fovkjoy+QiZLsvJfWqYi5/cgIynj/zJPBI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHq+wmkc/jroLIjrnU4XlPBpKVZ9DTUfk+/c06/l9+RR3PcCDgD
	7SHbdA5gvp3MyaakGdyu+Pn4xMoAfxUSnOIPN2vHMYeXzM3nBzg7rE5e
X-Gm-Gg: AZFdTZdG9iD6p2TkWDguKht5zg0V4F1xK9S46JBCx/9nL6MOn0HfeZl7sRW3H9TyxWN
	gfRTY4XV3GkHM/jkOjCg+/kzP0NG4yt6G9ZnR9pD0A9tgQJwE/eln5fcCihuJ16RV6aLRKUJZUl
	YDhwNxurfiKLOCE6f3F+2MO2MrvYmhcJaq/MKriaB82W0P443kPUm9wvPuTTOX1tOP90OuQT3rr
	kuFpWhTgvOoKPuKiE4MTswsrCO9XkHMUBs+yw5YKzmyyjOSkGJ/Fx07k6c6MWj5AKQTR7GEcDaI
	s1e2mX+NZHFbLJEXeytL7/G4muvr3EWHpKs6KEPwr1EUPIpmgSCILVt8uGTmMH1nOXfxcfy4hcm
	oA3UFyb0JzrTOClxziiCDGAxGCfeqDjobMyZydKdook+sDwmwxC8Joe6HiuS6CK/6npupRJq7ZL
	FpnMHC5+VoLi6vjaPZRi+Ph3cVQB4F2+X1DoeWeOG3W0P4Q3lEphTLj3YB5Y2+S2dj5mZqOxIqX
	OKrj68XrTE490JiwrxsFReNGb/NbeunfeoU7D3pQ6C8qDN6Xy5vo5SjSaTRizj/gllTTGbH861Y
	nfAolijdVHOltNbeGTEjkW1vzwIUIA4QLfeRkRHbEuQ7y00gVqyOGl8=
X-Received: by 2002:ac2:5695:0:b0:5c1:5be1:2ecf with SMTP id 2adb3069b0e04-5c3861b8115mr2093895e87.51.1796600355467;
        Sun, 06 Dec 2026 15:39:15 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c39f024dc2sm298237e87.51.2026.12.06.15.39.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:39:15 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>,
 Andrew Lunn <andrew+netdev@lunn.ch>, Willem de Bruijn <willemb@google.com>,
 netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>
Subject:
 Re: [PATCH net-next v6 2/3] net: mdio: Add Cortina CS7542 bus controller
In-Reply-To: <2049d255-3438-4862-90ba-af4fb93b50df@lunn.ch>
References: <20261205-b4-cs7542-mdio-v6-0-228e312ff14b@gmail.com>
 <20261205-b4-cs7542-mdio-v6-2-228e312ff14b@gmail.com>
 <2049d255-3438-4862-90ba-af4fb93b50df@lunn.ch>
Date: Mon, 07 Dec 2026 02:39:00 +0300
Message-ID: <179660034021.5.4772645226449275795@gmail.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"; format="fixed"

Thanks, Andrew. I have removed the Reported-by and Link trailers
from the new driver and binding in the v7 draft.

Fil

