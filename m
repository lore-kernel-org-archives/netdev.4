Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796551509;
	b=j/2FcmXKFxPEtn/DVkbbTdS/XtSgNGeftmdYpqLCzR1V3J+bs8zFN9OXHowYHGLlzcug
	 JUTrQ93GJUWJ6nmHSNfWLGGa8Xm++830wKnZ1oaKDTsYZLeVzLF0BbXDFMAzyWfcpHOuf
	 oBIUYFoW/NZdE4AauP99UXNGonlHzlhDJoPyEwQLVEZ70UA4jmdDJiuNMBsQDnpzvUg8l
	 RmkOhs9jjXBkT6NkDLvo5wboo2fPXJR9ZNxdwqqqKALdyz8lz9GDujXWpaFa8smSlyeCz
	 2gIw7XR4WG8SO6cRLxLFVH7Z4zHIK3/lXsTHje3HMhhvjt4VWB/ksR666gjfvq7dBSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551509;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yT30josklelVv6ddA83AvRGrRpit1hF4OD+9FWImAeU=;
	b=SQBcmFWQygW+rVoWTm2HCbG38wHxvH4FBCTqnV5/aCzSmobCGiQSzoqz/pPRhQ7igZEX
	 G87lLHQqi9HbAX61m43JnzErYmHA503xBXPkSTIl+ZMEmxQeHRUrklmchd1ngyqazjPiH
	 CSKfGWgMRFEPq+F7vWV1cMQ6gL3Irea0D45D3EStM8sEsr6/yKujfqlPDerCUS4JsdltI
	 WF3JhOSjIyKf4iH0xdm+BO6EZoJ/7+JlTRQN8goz0T2sNDb5lw1C9MQu4BgulpQTX+GHS
	 +caALkCNQxmwJxvFBia9hnLnRRSp08tizaBfqeS2ktSjooQuKQVL88WkHiX8pemhhmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=acsr9Qrf;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD94F606A330
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 10:05:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD94F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=acsr9Qrf
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c5258ab8cf2so162208566b.1
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 02:05:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796551507; x=1797156307; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yT30josklelVv6ddA83AvRGrRpit1hF4OD+9FWImAeU=;
        b=acsr9Qrf/hWa/ErdqW9xXLdkkXI2ct0vyr72GZmgVRi1NKBpm0HVG955wFsIpXLOIh
         iYG74596uqzUen3EGKJzujjdS2wrEDXmqdJxfGqYWXsdoH/lpIuYd20dTI2JX+p6IikW
         aFLYHygarNZUdvv92QZL/lqoeKLGGxH7HGSPALo/YCnTpIZnLgH6whwmslm6hGtSb1yw
         pKCkqMyHtyKzVv4aJV0RtZLXMQ405TI1VzMuYDVL8nh2jyHe5RzvYMZ5LVCZfvAUd9Rj
         +pwmYm4EfG82Xt4JWAKiRSbOrpj+QgOID77W5eDKHZLxkPyryWA8khEhEq3B1Zv7qVhH
         +NBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551507; x=1797156307;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yT30josklelVv6ddA83AvRGrRpit1hF4OD+9FWImAeU=;
        b=Iiywhs12lVHqQH3dJwYxx7nv4B75AM6otQMKPmNAwtMnfuYhMiKNqXLsSh7vT5XVft
         TR25LeN8XNNhI/IRsNWbPBMD20XR+4VgwdAE10Bk1Ni+DtdRzohigLmZKkEtXpQvdc9Z
         U6AnLJpw8444q1RAU5m969uvD45pyd2SZ6n7PQNPoSZr0/RGcV/I20RM0/juDCj+2tiQ
         0QIg44jlifj63Y52/dxQZ6Px0Nq8dJ2IcFi5gTxsLcEoCekuy8LbCQMtr2otLtYnRK8h
         WSfDuCltrYqe4UzG9jphubP2TDsvfIM4aJL6/zwtA9IFlWFQRn0q0pDrxNyHpHgb4g6m
         sXPg==
X-Forwarded-Encrypted: i=1; AL+hErGXOIQitSpLeuN7vLlEL+A1ZejdFbGk1T8Zl3Veo/+GA2NpBe/GvhRBpWGahnvfh/QM2M/w4kA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+hzh4pkLkN/m5L9Cx0jD7GFJ0FQdGA2mlc6lfwyu357crWJ6cB
	9Ucm+pUotub8vUEOkD1Dp0vtMk8P1LdGcjcD1V8mLRVf2g4aL3JjA/kqFUrm5wj/Lg==
X-Gm-Gg: AZFdTZfqI6ZiFgc0FTHRLoL6X9VjzYsY2cybDqzqlQjWKoxH+Ev6u9Kq6HKY/3Sp9BT
	3RaPn9DBe6yhLPDWELt6F4rbFfT7UXALw2Pyd+9xBjcaWrxF/Ip+Mw5TBPsGHlJs6eXdVPcVhFO
	rLA73z7cjPXd6CmI9SDwlx7oahBTUETnOrGChIIR4m8zSCXYI9+XW3Jdtlb5rkyyRQkyNm5Kykd
	EPo3sj7gGn6Ub1og1moFySdZ0FAJIeL+TzVmYDxZ8vLQ8ehv594UX7Mv32SUQL9nUiqH5+BNu6Z
	C39D1twQcoZ/1+K7m2zkdPWFkfBc9CqhnQ+HvA3JWRfQ+QRz+VlLEpyihM7xPk904zZ1xiPGDJk
	0l9RVonbnjd+vXhNeOQ2bqvoIUJvXzqAbcvdmB+JL51ub6QLxEzlwhfYVUqNpPKMrnMe7Nxvku4
	168nMm18Qcn/s0lu/ANaLKLgPlIMoTFgoIUd/ZBy1+bjQPwOPGel1YIvOWRM3n/iaYUTXHrd07U
	XDx7WJriI8Qxd+udgzHMfSoJmfTaAbSh9Avs7be0dDQcxCoj8+G43po7EQc0Dwz4Lhvlt6VL6Rh
	Mw3rs0GodHolzyY5V+1s4joDC0SfQR2Vm9h63YyudOXTabP82Dh6E6Ry0XBhPVgQ96A9mk1SF5S
	D1G/XDnuvbYZNe4jw1JRGqcGTAqLP6JRdemxj51uUFh9NdCjFtLQQTTrg7rAredapGS5IPNJyEk
	ODqDILgUbaCaG4eqevmb/8AZFFtpFMUELZBuZ34a825PK02pcfXaD2P6dbim1z5hxHv5Ry5ake1
	WDGGXrZEAZ5OTdlsrh1tyOSvs/ezbAjrcbY2BCyvMj1AOSg8YKT0Rif7/aOP5JsUSUk6By65J00
	QxFUr38iNsdR3EaGc9hCy7gO4VVmrSqsHv2VpGfAQRk=
X-Received: by 2002:a17:907:a88e:b0:c46:b9b0:8e8f with SMTP id a640c23a62f3a-c526250fe53mr433349866b.41.1796551507068;
        Sun, 06 Dec 2026 02:05:07 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54affa7c.dip0.t-ipconnect.de. [84.175.250.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2baac1sm329371166b.1.2026.12.06.02.05.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:05:06 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	=?UTF-8?q?Alvin=20=C5=A0ipraga?= <alvin.sipraga@analog.com>,
	Stanislav Fomichev <sdf.kernel@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Florian Fainelli <f.fainelli@gmail.com>,
	Pawel Dembicki <paweldembicki@gmail.com>,
	Tobias Waldekranz <tobias@waldekranz.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Russell King <linux@armlinux.org.uk>,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 1/7] net: dsa: look up a bridge number only in trees that numbered it
Date: Sun,  6 Dec 2026 11:04:58 +0100
Message-ID: <20261206100504.1409651-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206100504.1409651-1-julius@bairaktaris.de>
References: <20261206100504.1409651-1-julius@bairaktaris.de>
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

Bridge numbers are unique across all DSA trees, and a bridge with
ports in several trees is meant to have one number, which the trees
share: a tag_8021q switch derives the VLAN of a VLAN-unaware bridge
from it. dsa_bridge_num_find() returns the number of the first tree
that has a port in the bridge, and that can be 0: a tree whose switch
does not number bridges (max_num_bridges 0, as an mv88e6xxx without a
PVT) keeps the bridge at number 0. When such a tree comes first,
dsa_bridge_num_get() for a switch of a later tree finds 0 and takes a
new number for a bridge that another tree already offloads under a
different one, and the two trees forward the bridge in different
VLANs.

The lookup skipped ports without a bridge number before
d3eed0e57d5d; skip trees that offload the bridge without one again.

Fixes: d3eed0e57d5d ("net: dsa: keep the bridge_dev and bridge_num as part of the same structure")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: new. Sashiko and Willem de Bruijn found on v1 4/6 and 6/6 that the
lookup can return 0 from a tree that offloads the bridge without a
number; 4/7 relies on this patch.
 net/dsa/dsa.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/dsa/dsa.c b/net/dsa/dsa.c
index 2771c34e8400..3c11d22ca776 100644
--- a/net/dsa/dsa.c
+++ b/net/dsa/dsa.c
@@ -135,7 +135,7 @@ static int dsa_bridge_num_find(const struct net_device *bridge_dev)
 		struct dsa_bridge *bridge;
 
 		bridge = dsa_tree_bridge_find(dst, bridge_dev);
-		if (bridge)
+		if (bridge && bridge->num)
 			return bridge->num;
 	}
 
-- 
2.53.0

