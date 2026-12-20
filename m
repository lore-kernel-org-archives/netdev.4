Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797755648;
	b=GBn5e9survbKggXRSSrSAIWBMbnpqjxkdtBn7edaC8Gzl96z5cNLJsmIfkpz7oRHCFm7
	 N61hCH0VIsNzxeW9Wbza+6m4A/G4Q0d//NlszULjF5BuDSf/StG2iwnULAIa5nxoGN5vQ
	 iVfubnRuaChJ9DmCFqFPjLP1zWvQkfZbL/Ectt8pOgTl7sUIUHdvBU9hK9fHDYB0Sg+77
	 4ui3Lvo5oqVHo7aZBXmas2u8nT/t0y2En7mg9lRm0HrbMYcFph81dsV169QE3jSsckgT2
	 E4R2QhIE8LU10os2RtP6okGAAK1Bs/OxpkZYdmn0VpuajxF6vtbmIOXkuD08yN/z6yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797755648;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UoO14sel3ONy3poMnc0tVaL4dKQSL38wScSJ4wl/45Y=;
	b=bzNDlZpjgjIAlyN0oDfpqLxvksHZe7AOKxj1a+zgBlkuzwFZw+z6j9xktgAyXyc7GzVl
	 SWmq7jlyx0/eBiqtp6uqRcdn1JY3ukj2oQCMb2sTaGrr368VrVzJkT8eU0BJou3lzlUOb
	 DqzNqy340jfE8i+F71ejrWhNtffdw/AyB1OecNlQLnX1sY6x5bijgVJvhWNpKuVh62Pku
	 JorxXrd+i8s8E53LSwLomtCbL027I6UwC1M8OkCJOQbKBpQXhGmea5fxGGAXbhJxJ6TNp
	 LAlAhK223eJSbPcU4xdpBCYU3LfuDTKTx+l97yzEqnlxQM5WGLlql/HYUyVheLQWpzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=l+WRozra;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C43AB606A325
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 08:34:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C43AB606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=l+WRozra
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8f242854902so899800b3a.1
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 00:34:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797755647; x=1798360447; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UoO14sel3ONy3poMnc0tVaL4dKQSL38wScSJ4wl/45Y=;
        b=l+WRozraY1bGByuFeCBFkCLCC9/x5fqH5QghRHd40NZLEGGHcoiw5Uilft2rkYj59m
         nTkH5fBJkHnPujCopjKBSo5VM7rAld4KrpcsvZVmmHNdCJ4UGKnB/1T+m+hrMXuriPCR
         65x2tbsyAjMZGkUinqia/UJi8E2zVVGStSWPXOxAIh1q1+I8PL0QTk8o1rXg6fKlM93S
         nlfke7vRtzYZKr/C9I4SkJCB+BoDMoDFHlqYjxfSIBb2dmx6GfO8kwtHahySWMpzPb4U
         DKJxgrU73LzO+62AD0uWmtm4bMDpvpShW77SaZnTVaDoWSjfDYobBRPDbCOFLqkx52XV
         3QSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797755647; x=1798360447;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UoO14sel3ONy3poMnc0tVaL4dKQSL38wScSJ4wl/45Y=;
        b=1XpD/r1zp/jBlon4dVsXPo8ocRXCvIDfLZBe+zMot5zjJ8wPGQRLeEDPOQmDDwIpZs
         HGLeiDHGPsUM4epY2Kq2bhZVZEQNRiAkM48+Dgaq2RvFawxFvk0Z4soEmKU4yB2cIcYG
         SSvWoeixNlNX94CuTOB9uK6IpakGAWgxc3QahyxH5xZw8ADKIp5tk8qzGKxrlIRVxM+n
         6G5AsxWI5sf+tb8lHpc29ps3vzwmXm1Pft4B4xEwFWNC08NCsU7ekUOFpzCbLvTiOnFJ
         NhvN3qAXmxYTxmkG4Jwh4hrlfvjJVIRztQhXeVbNlSikQREEYhoyev/1tmi2pVT6Ey4z
         Tu9g==
X-Forwarded-Encrypted: i=1; AL+hErFeqyWLdiv9f2z5Y+5HmuA2EstrplwDVCNK3AtXWGydJueEcOu53sSltlwXNhut7Xu7+JA3UYQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRwMV4d1hjowBOvl5aXlyMZIdwzkPlfCqrj2LLpT6/sUbauL/z
	2ehX+jSKjPXaDiiY1KsOzDxkl6kEnr4mrd+bQzzFId0DHyJ1YQ7N/qDaijq7RlX+TE4=
X-Gm-Gg: AZFdTZdVwvgJO4WNdq6FE5jd3sA72OMNaDF3qAI+Jt53JU+lseMxCvoh5Qr/lGOmZaa
	b6IzNDIa4KGKLi3vumUtJcfVQr9T95BJMbxakGpv1eQlx8p4w7as3Ob87LyXljXJMEY2d5Pr8FB
	cq53ayQTuBEFfpe8XgmBokQt9/MOlwYL+nkAZPxYGCc2EClcCvc338s8EswUqFv9uw9RKu+KTaS
	loJvVetsGC5DbK4UEp8ok/iu/aPVpsYs5Dtj4iYzLdACVFKLTzOaRZndVuQ+vh9pZUaU/vRWpTm
	MW8MxlYGKA6d/JqmWvAn/38VHkyB6Aq0BRHyww/WY36EUnmbDYwQcO0PxeNIoNTFgXrMEUQVaZC
	q3/30EfNH2steuihDeq716ej2iDtXIk9E8ybd6khgAr385YN7w7X63LYb3XOI9742hu0FSzHKBI
	ox5cshujJPTmzTwx7zy/Ws0UDwV+zLDHazozshtVeOaDvNo7kTRo2anXSNAB7Smjl2jnaX3ZSWO
	vZ+br+QZMR3jwIumGCfHMBHAYArTnuFThtZZ382p0bW516R/cfcobKPWYcYL1982hy4+oATcjcP
	B6IK0GamR6dVK5mM+4Xoam9i06GH+E/4Wl/j3rh+Auskbjr7VqKDXlbdi5kTgR8wNPYql8O2n2t
	uPsD1md7s7s0WVe+b/W2uDyOabMdicHltbAE=
X-Received: by 2002:a05:6a00:4b0f:b0:8e1:5e28:e062 with SMTP id d2e1a72fcca58-8f246de9971mr2819792b3a.56.1797755646978;
        Sun, 20 Dec 2026 00:34:06 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623aa64sm2674379b3a.10.2026.12.20.00.34.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:34:06 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Lunn <andrew@lunn.ch>
Cc: "William A. Kennington III" <william@wkennington.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 11/13] net: ftgmac100: Preserve pause frames on NC-SI fixed PHY
Date: Sun, 20 Dec 2026 08:34:05 +0000
Message-ID: <20261220083405.3011830-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <a4d6cf6c-5aea-46e9-9670-252529b6593e@lunn.ch>
References: <20261218085656.3904602-1-william@wkennington.com> <20261218085656.3904602-12-william@wkennington.com> <8425e305-fbce-405f-98ee-9e3b1d1e3f76@lunn.ch> <20261219070145.2228505-1-william@wkennington.com> <a4d6cf6c-5aea-46e9-9670-252529b6593e@lunn.ch>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sat, Dec 19, 2026 at 12:02:48PM +0100, Andrew Lunn wrote:
> Which i'm not sure is correct. You say in your reply the hardware can
> do asym pause. You might never get it via 'negotiation', but if it can
> be forced, then you should declare the MAC capability via
> phy_support_asym_pause().

Makes sense. I switched patch 9 back to phy_support_asym_pause() for
v3 so it declares the MAC's capability consistently with the other
probe paths, while fixed-link still resolves symmetric pause on
startup.

In the net-next phylink RFC stacked on top, use-ncsi drops the dummy
fixed PHY altogether and handles its 100Mbps/Full RMII link and
ethtool -A pause settings directly in FCR.

Thanks,
William
