Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795924033;
	b=41sEROdaSHySKEsTMfsG8duxvkrHdCGUVn8HBoriFLjmie1bJn54GA2oBe4rtRUZfa8F
	 /s2vOGetEXfMpyXLeLM6y0SUOwcVKdHfCzt10LSp6EOsLS6kuU3MvDuY81toChR0JR8Dr
	 hw41y3oRv6CvpX6N5fIa+zbm5pZDfMNWUV/tZdcaCRt5vaAQHO0vHYrshPvg9VMN9lpu0
	 LHOngt3YSB7UJyhX4PDEI5PwA2/aS6eL090pnX0R0J6LqiI7VG6Wy6gunwU79+x2G4rGj
	 1EWcD/iaLz/BvohqKV7Siv+SVEZUs3txMB0BJkHOlamqiIpDeydrH5BCG+G3keMRWPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795924033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XFFohzMJhqNYhaiOqAvHi+nHcxA5zUB6iP9YCFg8aRY=;
	b=PJgqx6std3I9e/iDVAgIFGTWRu1q/PFeHglWQoLYblJsMUYqah79OZaTsxxAhmV4yU8f
	 CYRV8A4QCDN3SroMZyzozhkWE8s8+hp/sGrCBLt4qn+BppQq7agIfH54xoHEsTaUrJhc6
	 xQ/+w8AJ977gQNx8+jkrXdBQU63tYUA3ymRIHaRRJRC5UqccslHABrJI2/syUkZObGSpv
	 S44mJXpuXc/UEVGhLtmN+pCd/bjPrcu/9Qt4M3OazxhEUB2/h+fufBYUHrdZFVFfs7XEC
	 v0wIdzey05Tdbe+ejvZiOexAgq2+9hrI7weJwO63HzCU2HRadLzIQkbGoq3YL2shQkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=eQehnOGk;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAE19606A6BD
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 03:47:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAE19606A6BD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=eQehnOGk
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1ae58d17cd9so10696431c88.1
        for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 19:47:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1795924032; x=1796528832; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XFFohzMJhqNYhaiOqAvHi+nHcxA5zUB6iP9YCFg8aRY=;
        b=eQehnOGkzF5slz0CNlJA3yQ+oq/1QHVsrdomrAFmTE9eL2Z+oRgtFpZ56jp0MAzSYA
         CZHt8lwmQuqT6PbUqam0xlTNyDtu3YMdSbpP08E9Fj9Ty9fIT9QtIQFKH4Nw8F6AXy89
         wcnLWEGfsZ+RUveaqaevRjncWrZzkx7hXtdAF4qrCOzUZCk0Ys7yp0tqWcMVOUlbphM9
         iAtW8WRdAkI+PQkNedOSX8QpTIAvkpTxR5JtwNspDUYZJ5mcoS97OTqbAQRkZ/+sXm4G
         L9FweQyGG3MHy4Wjn4ntSXYITgozaF0DcsIYtO5scU3EYBwpMfv1XHBcbetPf0eUoJTB
         Csgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795924032; x=1796528832;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XFFohzMJhqNYhaiOqAvHi+nHcxA5zUB6iP9YCFg8aRY=;
        b=h3YBmF8jc51RJbXeBM76hKGl8hLOK6rpo/g+wDqcuwKGa+V6madMjFYcBclpCOJMsd
         u++GUVQTVk+N5ijWKDsj4U9ruhhiQUh2xSxDjPTmRkUgdl8ueMtDn3Tjm9UEXtIXnkpo
         9vrf+lvYe4ppG89zheqVEyy0vHFzTZm1M96WN4tY8rCpEvH6GsXtPXzs2pFUZngXz33+
         aSg1bVhe87jhaffYdDC2Y/LnyisDm787gUVKgtZpgAiI1oc7UCoQ6cw1MlrEp4pqFpOy
         5jM0d3XdcCBQ1GLUo7AmjhFEiMYDcSez4kNQ+ePdfIvtRQNDGq+r+okNa4ce0/0ToiAy
         TMyg==
X-Forwarded-Encrypted: i=1; AL+hErGKjN6YG2GhU5GqNqj+PV9D52t59/mTBruWHi231UsJ358o0t5njyZ+ne133vGpsZ6AXESEmhg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/odFBCMUH7I86z670vOwxwVGLh370CEg6GM94d7px13QgQBpaJ
	N+QSrR05yWuZvR+bBd55NCpstwalE6KOPAW9P8lW0CepexTGeDeNeLCQzqndjH7y5kA2glKrX3r
	W6H9Lu5M=
X-Gm-Gg: AZFdTZdAMl/i9PoqpIm1u1lvwT2pvLKObci5igwnNDt6UdkxPOLLGKwEDDuPILn341M
	XmGw9pTCAAT/qerBDv8FgEsUVNwCYzeDHTPqLRtAkyBMb4IXmV875i7VkroWyLB851e2ToT8/1w
	rjR1PIAXAA5BodUATjXIQO743yB+RXB1fFxaEe23fipSdMPL1nB+xqk/VJbTJo/C+nOnNGW0ERD
	XC4nBs5o0nKIKu49xNfeZ2grIK++JhQbCMTEa2dJtoQmFnFIKloRIZc7ojGQ3ySt/gG8Q54v+kr
	DUYC6GZzlKT7wjiSWn7LFkzuFCtZbRt+G2QBoOIUrP0ViweQKK+/1TlOl25B2CZm8c9Bx0Vl0qC
	Us5My4pteXv7/Z/WiAqzobRZgK3F/OodNqqLbdS5r84mAYq9cn1lNZBNW5kV83dniivuKf1utQB
	xnr2hAJVQDueFl6P24QYvahePGDsVLFb0bhu99xbxqwrTawnyrXt2fjc/3sxZXbdTEN1fIxj384
	6UNeUQj6skYSWzGNPcpzfNiLwNHPNMjMhjN9KxWNX+LfrP86SNY/LBdP0Z8iKMh2IQrQZEW2Y0Q
	CZqQHxdfQQdGrJ7g0cI1kW0ZjplyFx0u401uttA1aUiGTWytdh6E2c1opOXbTbUYyZVKWPktFPz
	6FxISXUVDlk1vS8K6MLjMEgMkl7A=
X-Received: by 2002:a05:7023:a8b:b0:144:e535:3ef6 with SMTP id a92af1059eb24-1b5568ef837mr29970293c88.41.1795924031945;
        Sat, 28 Nov 2026 19:47:11 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b56ef9fd16sm61119077c88.4.2026.11.28.19.47.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 19:47:10 -0800 (PST)
From: Omar Ramadan <omar@blockcast.net>
To: Taehee Yoo <ap420073@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Shuah Khan <shuah@kernel.org>
Cc: Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH net-next v4 10/12] MAINTAINERS: amt: cover the amt headers and selftests
Date: Sun, 29 Nov 2026 03:46:50 +0000
Message-ID: <20261129034652.1853485-11-omar@blockcast.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129034652.1853485-1-omar@blockcast.net>
References: <20261129034652.1853485-1-omar@blockcast.net>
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

The AMT entry lists only drivers/net/amt.c, so get_maintainer.pl does
not find the AMT maintainer for changes to include/net/amt.h,
include/uapi/linux/amt.h or tools/testing/selftests/net/amt.sh, and this
series touches the first two and adds selftests next to the third. Add
the two headers, and a glob that covers amt.sh and the new amt_*.sh
scripts.

Assisted-by: LLM
Signed-off-by: Omar Ramadan <omar@blockcast.net>
---
 MAINTAINERS | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 05b2d9e36..067271943 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1506,6 +1506,9 @@ S:	Maintained
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net.git
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net-next.git
 F:	drivers/net/amt.c
+F:	include/net/amt.h
+F:	include/uapi/linux/amt.h
+F:	tools/testing/selftests/net/amt*.sh
 
 ANALOG DEVICES INC AD3530R DRIVER
 M:	Kim Seer Paller <kimseer.paller@analog.com>
