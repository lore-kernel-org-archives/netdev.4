Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798814615;
	b=BPc8ukL1jZrCeVZ6fhy0wCY4s0H6N0hKgzkgfZ8oo/HyWcHRSuel0EMtzFXtsh3JI0pa
	 Uta+r6rEW2eKeUIjvVrpe4c7qBhAUhbLHV0uHVAZkoc3KRq+8h9NTDQARohl4Goo648AB
	 bp3m3peF5wFyUigRqI1OLboZ4/ey17OSdO25LT2nOYc6QMtvwtxTRSdSPihO4TxYam3+w
	 8auTlh/YDqvwsM+4NDS5G+/wQSIerAYrcAKMFAWly4fhHR0S/TQj7WGlPFsKj/JMfs7hK
	 zbgXFIaZy8nS/IxZ852YlVAK8xCGKSIjM1zjVSVlzoqhPUo/fDZ7Slr+n3w2mgktKLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798814615;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ruSzcn37PepjnYLiJ3RfjKXya0g9bH+kOhCbfxdwaTU=;
	b=jwcftR8auIqYM9DEOZa6mVuvFTb7zbyaV1Ta03kxwBr9GcFxD2y1BSSWt6a/eInmQfg1
	 h6hBqt7Scs/yiPzzdMmswazyRO3VRnmUWloU1PuZsnsWpsc1vIwnBXa8VJYLiSrfd3B3x
	 E9Jgg/bEgXamOqU0ZBOprmrtpqIij9ujq6S/As5mp9AqmikTdWvQHSZjTvaxHTV5+/hFG
	 AyTcLhPLLWYukxVHpZLFX+Cq8ZxqARJgKNoEa5GSz90nQbS77hHHWJytPjkDmS1jhGSdd
	 YnIeyBwAMUg7kFrAy5NbRH/TUVNb8x1XJf/H2IONKN4ayfGbbBDTHBLUEwQh2hz1jRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zomp.com;
	spf=pass smtp.mailfrom=zomp.com;
	dkim=pass header.d=zomp.com header.i=@zomp.com header.a=rsa-sha256 header.s=google header.b=iUxAljBO;
	arc=none smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11523606A31F
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 14:43:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11523606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zomp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zomp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zomp.com header.i=@zomp.com header.a=rsa-sha256 header.s=google header.b=iUxAljBO
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-926505c05cbso73191616d6.3
        for <netdev@vger.kernel.org>; Fri, 01 Jan 2027 06:43:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=zomp.com; s=google; t=1798814614; x=1799419414; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ruSzcn37PepjnYLiJ3RfjKXya0g9bH+kOhCbfxdwaTU=;
        b=iUxAljBOO/JZlQhMtWpF2u3K+IV5UHN4q4zc17TqI0N4s3aXTkv/UHQCjiYwacszO/
         aF/3Fnx3Cfnd2jW4CRfQjyqQGtqHuAwbAqXUmtCFkLw6lvjdfaXEnLWTtBkoSIHJXsqp
         2ZEE8HXAcnqskKIM0K+6DfeoTC5Fmoccexv5/C1F1GgQilxHEd+WFOyEsIdQg+8XT+ip
         WSHMU3+qm1FbG6BZZvU2fKTFbwrOtouonp8OywPB+OFd5jTPyy6lp1TdeCpoz/DfOMF9
         Y1GeXebs8VLSQtu7LqUm6nxNrMdEALqUaAoh6i0RCDR2KHlkrvcchYHMi2oFHJp3Pl4b
         ak9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798814614; x=1799419414;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ruSzcn37PepjnYLiJ3RfjKXya0g9bH+kOhCbfxdwaTU=;
        b=GgB5X2ab3lHaHRYC8+WyG+ufSmxsPZH2nFkWkvuZOfIpz8wtLDOGUqyBT1Pyl1SxqS
         rXyurwUrGgL61NgN/JKHdxuzu2CjdRYT58c0IX21pUcD/7WGI4cSnwFxM0X0iVSQXdtf
         wSYmNiwfq39nHoelrLeFNKazDvMNVU+l7hf/FxI00Hop8HjmlDLuWnEbkBGzeVORYh7v
         wwiBbkz69lwEn5+sE1Vl5xKpTM/4fJk9eX9oU1APhWvCLOL8FT1fVwjF8Zoqk5pDDM+c
         Bc2yzZhQx9pyCf/1d5sW/OwZmkDrAIHXAX2zCU8mbDImxA986FuJdb70o538BkI+a48A
         0SIg==
X-Gm-Message-State: AB4q+uH9nP6qhL0oNhfqfMBKiwzxVAAwvJAosxVEa0jqID+indB0I7BE
	L8qGJMEcjoQ01vMgy2wWotIZodUU2fMFA+peXc1fMzgp9fdgx6rq7oLcIS/mYxVNXkB7AUFg9vA
	jsDFBqsc=
X-Gm-Gg: AZFdTZf3DRg8gOyhsuDtkuQ1iifG9BP3gKWKkXO7KVNzgsUY8oeuFKcZR5X034e0TtB
	uNAJFHceKiiN8mxsF/egQfQxrM+vu5M3NvVnezgy1Q0vcIzx33Y4ei3ual84bceGhNQBRTxejrc
	zgd6wcNhMWw5V5GQQ3xJVLWuUTS1BzuqQRAGsGdkHRukFu0V8OECYAQL7QjJq2cvVtF9CnALJHF
	GV5wEqRpa88Haa+AIl5FNpQwQVaGJhW3w7km8Yzkb8rFAJoukPOUAlAzdn4apPWvh6b22BBzda4
	HEjui8k9uNQIRENKBtSNSRezdKm7gl3pG1gZhrLmA3kgxnlNls8+e0cr/XwNR+cKF047LVAQOwd
	7ymMB7r9gG9STYfaIBHZfkSHTaWP0Zj7/a0Ol7C6mao39udzhMNRCO18yRlru4B2dP3vPky+TRS
	f6gZmLm4cSaD+zj/oI7CNWfPoVjM6yxWVhgSje/iP/iM01OZdznwuOh9QkkrbU1tJpHgTerW1F1
	SZYpwwRB3mGOI7uS7KLklyQYdr71PK8HXzutrMi6izhZcqt1Rq+LjkjyNww+SS/lUP/lZtD3oVw
	bQO8h4cqiQRat4TMltlK9R9JK30qPZ/0VUVdSf2bLqVEpTF3qjcQT03nididvXsW0SbJlG7pO+s
	cRJsQu8Y1ctzgO3kPRGC/22LdUw==
X-Received: by 2002:a05:6214:8789:10b0:926:909f:ccf8 with SMTP id 6a1803df08f44-926909fd394mr150062736d6.44.1798814614080;
        Fri, 01 Jan 2027 06:43:34 -0800 (PST)
Received: from zompbox.tail109f3e.ts.net ([70.49.188.60])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef2f49fsm333690546d6.25.2027.01.01.06.43.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 06:43:33 -0800 (PST)
From: Victor Irzak <victor.irzak@zomp.com>
To: netdev@vger.kernel.org
Cc: linux@armlinux.org.uk,
	andrew@lunn.ch,
	hkallweit1@gmail.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	Victor Irzak <victor.irzak@zomp.com>
Subject: [RFC PATCH net-next 0/2] net: phylink: 1000base-X fallback for SFP modules
Date: Fri,  1 Jan 2027 09:42:57 -0500
Message-ID: <20270101144259.2064618-1-victor.irzak@zomp.com>
X-Mailer: git-send-email 2.53.0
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

An FS GPON-ONU-34-20BI GPON stick (Lantiq FALC ON) at 2500base-X stops
linking after the host is warm rebooted while the stick stays powered.
A single 1000base-X link with in-band negotiation gets it linking at
2500base-X again. The host vendor firmware (TP-Link Archer GE800,
IPQ9574) does not show the problem, probably because it cycles the
serdes through its interface modes while the link is down.

Patch 1 factors out the interface change from ksettings_set, patch 2
uses it to pass such modules through 1000base-X when 2500base-X has no
link.

RFC because net-next is closed, and to ask whether this belongs in
phylink for any optical module that supports both interfaces, as here,
or only for modules marked by an SFP quirk.

Tested on the GE800 with the OpenWrt 6.18 kernel (warm reboots, an
ethtool switch from 1000base-X back to 2500base-X, and ifdown/ifup
during the 1000base-X step). That kernel has out-of-tree 2500base-X PCS
support, which needed its own fix to return from 1000base-X:
https://github.com/openwrt/openwrt/pull/28216
On net-next the series is only build tested.

An AI coding assistant (Claude, Anthropic) helped find the cause on the
router, write the code and run the tests; I reviewed all of it.

Victor Irzak (2):
  net: phylink: factor out the interface change from ksettings_set
  net: phylink: fall back to 1000base-X for SFP modules

 drivers/net/phy/phylink.c | 221 ++++++++++++++++++++++++++++++++++++--
 1 file changed, 211 insertions(+), 10 deletions(-)


base-commit: 5bfc6aa65567b002c9671c48d4bf13b9e6497291
-- 
2.53.0

