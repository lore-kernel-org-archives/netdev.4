Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521359;
	b=Z3UVD+J6HogyqmYQM26NmUeKCCrrbpNue4fFPLNfKiDnnxlW2oZnBDMPD9vnP+V3z4DP
	 yr57sUymp70PDYQyQakPIKQ2EbMOglMWdUpoALUHTFmYpt7pHaL9tkzGkDT4DXBhNc++w
	 6CACgWd0nsvkkVzpdr/wQRCfQO2yxOuQxnh+wCtDaLH/fzOVxnDQOxp6dTVc2nSQBkGmf
	 W0Rr5aoPK8y8OSfw8frOJSA7XFE2i8IvIriN1GK/LiHXvpK2pAYKMnz1wH2Bete8EdrBj
	 nrsUJzD2I5SsrY3ZJzA75tZCcyUzKnY0hq6EZ2exfavn4gdIbgYNvJFuk7XYEoWOu3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Date:Message-ID:In-Reply-To:References:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=iC+8LzPMZavj1+KzyQSN1uHtVFd+PIIpaH/UesagexQ=;
	b=qagsjX3mWlfPfCH1/ErLj2n/UUAGf3znXehUymi9jI1Aw2ZVLjnONhtOgFz6SG/sbt3H
	 qOQqlO0P9a5K5QAx5rLaXLBTCdexGCT2fTVv/pUqCFyF6zvjZ9A9p+TCwlPWNM91xWsSF
	 DukWUt0i3V3zQsqA3P3lX571BwlnAAtOqdsGaE63GZ2UocgQt6Jpe8LsqtN9xPcDjf+Ef
	 Jwe50R6/kZFvyRumajF9rSt8Jo/R961gzBmtjIbVXVcvqYj9pq9fNLMVBU2h0B6uExoTK
	 fqLoH359ZaM4vJ68S6hv/No0evtdgBlCj8FtX6pRxy88DaMSwEJsJx7zfAij8pzYLUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OTgt8veZ;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72339606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 15:29:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72339606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OTgt8veZ
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f1a4443407so4715715ad.3
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 07:29:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797521359; x=1798126159; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:subject
         :references:in-reply-to:message-id:date:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iC+8LzPMZavj1+KzyQSN1uHtVFd+PIIpaH/UesagexQ=;
        b=OTgt8veZGKLk3Thw3yEEkqs7e5G5m1iTrOSkJuy+nULejbfOVcwqNHIIS6YoE71o0c
         5eGw4lg5rnd6gfTHf5cg1rUlhAch2dVH3p0cOAyOSZCJ88Q/lXN3JM6tVqAHLxf2MRUs
         MxogNYfO4i9ThFe83BYFkUJUmDvbVlLHlPZNhvwRwvhgdOPFNCQ1O6MTE76tW1a24jNn
         3TuNvASsqhr/Y/lZQkDTyBWAXuxYszjjzVM4N/lEeI3XMZQ4ATsq2V+IdqR7G68i+5QL
         o9WMVQZ6g6VrjzvFiblgSPVlpi3OB9NgcupR/TbrZTw248VIpklWlQKAG0EvZDgIOwSJ
         ++Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797521359; x=1798126159;
        h=content-transfer-encoding:content-type:mime-version:subject
         :references:in-reply-to:message-id:date:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iC+8LzPMZavj1+KzyQSN1uHtVFd+PIIpaH/UesagexQ=;
        b=z8P2zxt95riMq6ucrvX7Z7hv54TG82GJacI64LiiAPHzRlRG+TesyTuJS5oYMSNfkm
         CwJ9PxWDmJl5oBF+3AYauczDkmUXhEGZ6wcvhH2ZZG4A2FrNc4+EWNPROcEqJ1KWpG9l
         7V2yXTayiPi9DIlhugLYOlhKHGvXknQNjrTYN7JYUABMea1AyKvXHETEHQ0WU4DHyzSu
         /KBLv47634f2t0bYoOWJuWLy6X84SzxSTvRIbPc2cX7ilyMMljkYdCUKeKbnV0Z0O4LS
         4F9S72r2ahD3FNalGBsUuXBSWbJe3GHphy/5BBZoV1ZtgkcCynh6Z7oRli56fdghtjId
         OfDA==
X-Forwarded-Encrypted: i=1; AL+hErEcV4mULbxfVbJXMMoKyVOfktTtu5ynCpHi5dBCmiJURsP63xI1ey3/myaU0Sf0RKOJOanYpug=@vger.kernel.org
X-Gm-Message-State: AB4q+uEiOqcrPOoL+ieD8+XjxSS5ppSddslHEKzv4z/6tB1sc6nK1w1H
	hsb+v/5MuZD5ldHlWY3+jsk0BWUBzhHC8T38n5mBmOseTPUhNcA9EX2U
X-Gm-Gg: AZFdTZfU3wFS7e5gCZt2FbnX6TZPgSVhHbOHBBy3iioipcKlL0WF7PvWJIUbkSasbI2
	zoxVJNxAG3RbpHp49iWausTdGdKAc8h4paqCiYdLaHgL76kQYvq7+/TlNGLC8IzZL3xv1wVTf2Z
	8NB4SWEhcmrKcOVl4z8yE9/5DamqzZ+VjT+h0tMY7EDOf5Kiaik+kGWTciHVdJdaU4Xpl5DxMxp
	lSLG9pU2hwA18lvTwIBTCbVM/nCP3gL2ZlMxYK51klQyhYRKQkabUMMLleYT1iZD+lDDY1u0BfC
	hF4+UP0zVDNJLcv21+OEu/fdFr7VCYndJWxSOZdxLOkoIAJ0y0JwTA0Lpk8y3vT/LFtIr/ZWlfh
	rZ0IplyULD9RcFrpzW8lhPc2BHAYu2fYZH17w4+lWu5xeXT/R8hJYTV0RvYRBbC/1Wc+efjTNTS
	nj3Qz6jxbCCKTmc1ywwXPC5UJ5BWAMiMn2l8uE4z79k+kOh/EgLSNysikXOwD9QPYeUZbSSyqZm
	aqBxltq+JnpkVPGiFjYuQf693+FT1zF1Do4HWOVcK2MFanODyRqp5BoeLxf7iKHXf4T3dgdo2g1
	Vt/0ypTh1T/g4UlRGPoxFrHdi2/wo1RAAsDh1GDyqHXY5/N8Ki5UwfXG0Gg/IPbT/9od1rPGSOk
	awtBkOXq1UxqY1B2HjWEEQ8Lw0WvPKYM=
X-Received: by 2002:a17:903:1b30:b0:2f5:1af0:36f5 with SMTP id d9443c01a7336-2f548b6c364mr22726315ad.15.1797521358785;
        Thu, 17 Dec 2026 07:29:18 -0800 (PST)
Received: from reply.eml (n058152022226.netvigator.com. [58.152.22.226])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a6e197sm76126875ad.37.2026.12.17.07.29.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:29:18 -0800 (PST)
From: Yuqi Xu <xuyuqiabc@gmail.com>
To: netdev-bot+sinfo@kernel.org,
    netdev@vger.kernel.org
Cc: linux-bluetooth@vger.kernel.org,
    linux-wpan@vger.kernel.org,
    Alexander Aring <alex.aring@gmail.com>,
    "David S. Miller" <davem@davemloft.net>,
    Eric Dumazet <edumazet@kernel.org>,
    Jakub Kicinski <kuba@kernel.org>,
    Paolo Abeni <pabeni@redhat.com>,
    Willem de Bruijn <willemb@google.com>,
    Simon Horman <horms@kernel.org>,
    Marcel Holtmann <marcel@holtmann.org>,
    Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
    Miquel Raynal <miquel.raynal@bootlin.com>,
    stable@vger.kernel.org,
    Vega <vega@nebusec.ai>,
    Ren Wei <weir@nebusec.ai>,
    xuyq21@lenovo.com
Date: Thu, 17 Dec 2026 23:29:08 +0800
Message-ID: <20261217232908.90905-rreply-sinfo-xuyuqiabc@gmail.com>
In-Reply-To: <179752080260.3303.17436201498636568042@kernel.org>
References: <cover.1797519720.git.xuyuqiabc@gmail.com> <179752080260.3303.17436201498636568042@kernel.org>
Subject: Re: [PATCH net 0/1] 6lowpan: validate the headers used by IPHC
 compression
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

The issue was found during LLM-assisted static analysis of the 6LoWPAN
IPHC/NHC compression paths (no production crash or syzbot report).  It
was then checked with manual code inspection and confirmed with the
40-byte IPv6/UDP and 80-byte SOCK_RAW frames in the x86 QEMU
mac802154_hwsim setup described in the cover letter.  A Sashiko review
of a related 6lowpan patch also flagged the same unchecked header paths
as a pre-existing issue.

No repost is needed.

Thanks,
Yuqi Xu
