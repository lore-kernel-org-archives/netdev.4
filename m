Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007757;
	b=1VAS35fy3JrAYGUUr0tgJzTyGfpbiT9+nK/yUlHGHXnO1boawqyXW/pnFFHVA8yGhF7t
	 siRACRATyNxCphCzhJ4LumEQ4F4rhkOnMUokBQN8eClnjuSzUkFR1/vwcftTDsbZ7E2xD
	 nzKNHyITvp/EHccHtn98WouTPBRh78xKK4EJPrpHyxfpZE7g3IcD6Ae6sW8UC3d2+/gNd
	 3lK9OC1+34BBXl567K0nShqaQA8kpF4UE0ViQOrYw8SEE4Bgs6w4YQisY23lrHbafBlel
	 0CHT/XMpjSS9mkAhwcMTLqzTAbzIR0utK3zrsUQKgHLXnWFPPOgX4Ne8sR/haMHeZDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007757;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Z1T9rHVfS5D3FC+BJOtynV5uEujPCuJ4oTq6T5KpuEM=;
	b=JWcbdCp93hu5wOJwL4iI0TDQXNp1SCVkSe3io1bG3P40bLiL5zqbn1htCTqnRRqJSn+I
	 pkZoKvjEc1owfVQ0uuhm0fKbuQFQXuyY+w1k+0rotfyFOF4nf0d1elSrrcYvPKql91HLX
	 ofcF/5M9fOfSTykcWKb1FBjY7cO9k2bRwG5TqO+aPyAcEmdEQn9r9JRDo7Pdp+gwp//0S
	 2y57RL30rinStGqVBf+K6K8HBrWCt5sdEqHK1Lpcb7P1EDbVt16UON91xB/85cA0aKKBe
	 QXYLZA2Yol25HH+VdV868z8aDENQ3BK+HlLzAW7aNiYjRbVXaLrVZvntCWJg8h/Q/dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pHoGsRuH;
	arc=none smtp.remote-ip=209.85.161.42
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A6E7606A32D
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 16:49:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A6E7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pHoGsRuH
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-717080a2d50so1483434eaf.0
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 08:49:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797007756; x=1797612556; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z1T9rHVfS5D3FC+BJOtynV5uEujPCuJ4oTq6T5KpuEM=;
        b=pHoGsRuHd+un3cHVTLczmic9IZKqDemLpSHygVYxnrRzW33mJUa9RsIGm7X4DtkgXd
         hYPVPxAAz4Mj6X6OVmWdt01Ryx6ondoNfL2n6p+nywg9jMu5sVH+inlQ7bjklmJ9eg9L
         r1wwR4MtC+yCBY/Ewjr0622yOBDqVN8XrpLlFwVdMekmzlDapsx153FotFA8R7ynnQ6Q
         YuV6PJkgO73kDHXDWsZd9uH4BZpd5ysI+mTryzufTGFyiqakDduHgeh0GSFJCHHUp8YS
         EjnAlu9R2w65lGf0rWByuIG1Ec8Fw729S5mZ5blWWfao8Ojjv3lKDVhIly3KtkBEUaCB
         RlAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007756; x=1797612556;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z1T9rHVfS5D3FC+BJOtynV5uEujPCuJ4oTq6T5KpuEM=;
        b=Zm/PpeMksHTrIO+4BcsnMf3vS+0cnLYv7OpQra6b/nbG6Z7PNPgcUzev0Atv4d5PEL
         aor9Xur5FDdrv2aIoXw77padQ47cCEqwXtDJSnkJp8xFnI1eqLFE45gXKSltCfvaBFbY
         PHxIV/sDQbW49EUvWVqhgi7qGaNjV2BSuSN4v7QXkcXnk72FnFX6OEYJ9T/bICfsC/iA
         voQjDfO7ZPD/N4gq1bqawdAk6xixpt4Q1fbiQnA+wBFzNVgunr5VEQqLZZ4JI2Kvb3kK
         BDgIjsigNJ6Q7kS5ytpQGWW8oIu/PmjE2pXZGHrNgOAkonu5m88Mauy+ngT2dnmPAV0n
         Vcew==
X-Forwarded-Encrypted: i=1; AL+hErGHR+rxvYBOQXsD2CBYMHIpGei8tc2yGnwCnK2y5Tv/WdHIu/jo6My7Z7wsgS9dC60Q20e3+io=@vger.kernel.org
X-Gm-Message-State: APuU4Z9g1N1f4PLBf+9JNqVPcAmUfuzozqn14JvYgVo7MEbrvlr2blj0
	QGjFARp5iWrmi+wbrHQ2hB0RIiEYoT00Zc9C1GN+Wus4jC0QNvGlD7+w
X-Gm-Gg: AZFdTZfxagB7jdj9K2jxRRSIXUaGvko7UlmxuyTuplsNwD8DbU+L3yCcjXeCWIkzuwy
	FR4/FTZ4aQMHfhPGzONATSLCw6Lc81m+S9h5IjdCAovwrYxTcTD8VkGRB1pIiEsIRqW51bGlV3d
	IppkDFluUAuOj4TZ6ArAY5g9ad4kt28mppF0Aql5QJbiuV/rS/okP84Wog4vn2Kux8RGoUWRFpu
	g8IMcwmd2rh0SZ3Zqe1pMoolOZjPp6RkhDVAqqjBsn0ZwKQPUv7H8j0KqYvbjZD1qnOpzBU+jIR
	htG7i1fNh1VyXzLUe/BjE017trO5M85r22GSw9kfAdLZWr7B9ZtoIpGgMtyWxLNM72npH0gXgP8
	1IeRnN0jYjUPo35ogMxT3/1hCy5s/RYfbKItvxeqvOVw7YuhlNLBWB9H0djpqYHWIkh2UDMn8JC
	kVD2NW2b3c8jk8LY7AvqmZ/AsnYG+8X6dxbJLycDenoL/RxCpNPBFRo61v+X5XP56PQUCbB3HcO
	TyEBsT5vDV4+6K/JsZfbvgksaFxehJt2fGk2Hg7DMB2whvp3jeAepdndk1KyaV4tSccdT1OHoDb
	1sognirBWcGxMMhSACAVAlQZhUheltkBpxvZtozn1z3xP6357N9ORhp5h7Wpdi2FUKxRud43TH3
	tyTLA+BZixfuXZImsuOxRtkWB2xg7EtN9H2HgGL8lH3fGWEaekxOPFP3S4V6N0J8jezHcmM7wDu
	oy2Mifnrk32Uqe/emSTrT2IHZylRcIHvmqtRxVGbayqULcSVympBpIlBXCQX8gljLW7Uq0IjjRz
	Zw=
X-Received: by 2002:a05:6820:99a:b0:71b:d6c4:ac9b with SMTP id 006d021491bc7-71c4cf2a9f1mr2478129eaf.40.1797007756256;
        Fri, 11 Dec 2026 08:49:16 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c507906eesm2331352eaf.7.2026.12.11.08.49.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:49:15 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 17:17:55 -0700
Subject: [PATCH net-next v7 1/3] docs: networking: correct the PHY
 statistics group name
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-submit-acx00-phy-stats-v1-v7-1-d32bb6de5669@gmail.com>
References: <20261210-submit-acx00-phy-stats-v1-v7-0-d32bb6de5669@gmail.com>
In-Reply-To: <20261210-submit-acx00-phy-stats-v1-v7-0-d32bb6de5669@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, Willem de Bruijn <willemb@google.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Oleksij Rempel <o.rempel@pengutronix.de>, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

The ETHTOOL_STATS_PHY group is exported as phydev by stats_std_names[],
but the ethtool netlink documentation lists it as phy. Use the exported
name so the documented group matches the statistics string set returned
to userspace.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
Reviewed-by: Andrew Lunn <andrew@lunn.ch>
---
 Documentation/networking/ethtool-netlink.rst | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/networking/ethtool-netlink.rst b/Documentation/networking/ethtool-netlink.rst
index eba226c79ec3..8659761ebc69 100644
--- a/Documentation/networking/ethtool-netlink.rst
+++ b/Documentation/networking/ethtool-netlink.rst
@@ -1665,7 +1665,7 @@ the ``ETHTOOL_A_STATS_GROUPS`` bitset. Currently defined values are:
  ETHTOOL_STATS_ETH_PHY  eth-phy  Basic IEEE 802.3 PHY statistics (30.3.2.1.*)
  ETHTOOL_STATS_ETH_CTRL eth-ctrl Basic IEEE 802.3 MAC Ctrl statistics (30.3.3.*)
  ETHTOOL_STATS_RMON     rmon     RMON (RFC 2819) statistics
- ETHTOOL_STATS_PHY      phy      Additional PHY statistics, not defined by IEEE
+ ETHTOOL_STATS_PHY      phydev   Additional PHY statistics, not defined by IEEE
  ====================== ======== ===============================================
 
 Each group should have a corresponding ``ETHTOOL_A_STATS_GRP`` in the reply.

-- 
2.53.0

