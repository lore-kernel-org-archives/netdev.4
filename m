Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796551513;
	b=TkDH8+XpeY+L6FKigNMndtUNRJ3R+v6agE1SSGUgSva/CiQK4ap4P1lSlPRmIVnAIyz2
	 gBviDgNDzVpd+VoluPs6hrI/rlsI4e5XHl7a76El6Indf/3z1f7UXoTMuN4rAPQyRP7qG
	 9vLQvZ5jfRmFjZZzttD3DvqNw+diY7a7ocEIerGBjbUysdNDo8HnJDmKUe0ZZqyOcqQoZ
	 q6KzzvObXNOtau9/rBAkmqmgs34HfHMXS6oxxoKxgLDJffCOSVYYLgIwTWGZsSDJe8jLG
	 UzP/Lq2LvIYQvwVOsGqEBWBvzQ8F2H7y23OCFTUA81P53Yvn/ZDI/BneXnyVkXQsJvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nWIK+8k3dS3kk9qkSS0sYUa6JmiQeHhORYuTfxFdt94=;
	b=iRon+dUuvh9jaCcSl21kiprYV8LwI9cCsD1za2D+PmnWSdkttStB2QA6xKCc13aL2ok4
	 ydQJnCTAp4YVkij/bALckabejANII6CHOzq5OEbTk9ziY3TCSKuu1WH0iIHx0oE7yRT71
	 Zk8iunnPBmD6evixbDUcpLeKyZFJqtQ0coT41JifWBq/ZW5qaUqkvJwteACDoNXg/OX74
	 vtswl+tX3qprSOqO/UhiaqW49dLHgu0GCxAu7U61RIypkHQ/f4NyERY5lhVHJuZZ0moV1
	 d74RZvV/tUTNaZB5FEmJaphHvEg6MaNQ9omDasAnO/Uatxzkx3vZ8/BhtJWdbiJrJpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=nn2uqFtY;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD90D606A33E
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 10:05:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD90D606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=nn2uqFtY
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c54840de9ddso143739466b.1
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 02:05:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796551511; x=1797156311; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nWIK+8k3dS3kk9qkSS0sYUa6JmiQeHhORYuTfxFdt94=;
        b=nn2uqFtYfPzG7R85GZP81OnT6OWey1z/Q+1yIAcGVzjWTZ9m6SiK7eNXiZDHIw32DD
         SVPGm+Voa59W5q4wGvzPwb/W08ZVgdGIrX6YRyYlpROY5SO30kXrrQZrXKNKJsjlVZ5z
         cWfJj3n25Pc+I1DGHlkX0AhHqHbPjUAOIhMNZMdNhijlXKF4GyU12yIZ6zVrhEUyB0ki
         GGF7W3go6viOxM2YsdwxJv1aQMTJ7TcV8cDaZRSlbc5iEUSSZgCNAGq7Las6RqpHGi/m
         jO+9TYjTSxeGN8779ploXpbggiMox4pUwHGKK3gU4v4w9ri8cEiOP1rjEIAr85CmPVim
         qDAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551511; x=1797156311;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nWIK+8k3dS3kk9qkSS0sYUa6JmiQeHhORYuTfxFdt94=;
        b=HdYdgeY54LT4+bALcn1xZklfYAfGoqBDUGVCKRYMuUBBKEi+tfQHeSxMeWZ3ebv5VO
         mrUKEcsWbh9pk35CymeslOYRflhWakNtPuJezO01W8KHaLHY2Dgb380XYkiGSK/QJ7UH
         b0dmpJEtgbYQU4o2+KQ8Q+w5lhz9kiW2mInnhkW1HP2Q35IeJUydMg74qhLDkYHUmqW/
         x9ntddI/owOziZI1LCwGB0xMVVydSwXsguVNCeaOpqmI7coEE/QR29mbYK+B2ca2VY6D
         UAmQRQPStYJwrsycu2cbDQmYLs6dhQmQQ5weA69XICJ0yFJllKpA1zml7EWFotdKnQ+v
         dWWw==
X-Forwarded-Encrypted: i=1; AL+hErEi8sxKfqUzSuijcIcKCue0NT34FnGhfhmKTD0lAS4wz7vsaoOFM0dkHW90ZtjZPzTw0i41TFI=@vger.kernel.org
X-Gm-Message-State: APuU4Z94MCiaZQC1ekx3I1a7KiQXZ00X0r+YJkaMRshydtBCshoIMUae
	eUqQVWeUG3of7R233thrJ87CEKITq56TNgtLlPeaoupxIxuOs3GKqqPg/50U2NnAXw==
X-Gm-Gg: AZFdTZehhVARYNDaDXck0cbHSS4EoaBG4LaISRneB3Kxhfyja3t/FDTtuJ3tL3j1FOz
	uGtcDtm2V45fqBinqnDgXs1AeDjq119Ue/BZ0T4vzbI/I6jCufs1pW0zu+JRlS0nTRvGXtccFc6
	Ulmc56dQd3EaeOK1fCmVvYglD+5wn8A1b5ysomZwEhG5XAgn3IbDD4XihZzAtaJwnA3g11RSY0M
	Nl8iqUifBCQ8otigigx5ICYJZzD8lwukMpPDLo+mhoVIzpldiv9rgXzsMN16aMjDgnxiwDgw5We
	e4gBO/1vK+sbyAtW37Bb+sWXslkw4VbWGN7QCIKYdJAbboM5QtaQgFvdUV8q6d6TRWyXcGkfPd9
	DmKazcZihbScbwqAMZU+CT6nEskea54rbSG5re97W2cy3aXfOUgFrSi8G0rKdKKkxn6fvJGUpR2
	uJqu+LvOMgC1O9Zzm7/3ke7yiGbWDexodWUunKRtMG5ZzTt0eAA96yexXTxwkM4Q1TPCQ1daBxA
	M/aQv8GELdoh6cunbIIHIwZ7mKmTqo/iFbE7JxEPJzME0ubR1LFAyEHCV3YHxCfEX1OXeUp1oHm
	XvAiQwjY1J8JmeLu+TjH4c6vNpKzCcNhMthacw90CjMb3+dSzN4pG2rXc0vwjHdga16kc9b5vaJ
	inI4fEnp7bUPtjnLx7ybb9iLux2hCT3MlzIrvjvZZ2BH8CMkDiksXTNdaGr/IrgJg3bQn4KgDUU
	HKwzy3wSjxEgXe2f6TSznXHO/pKHqKSIlbqKjKQcqhHNzhavNST3SZAU9QkfHIq1PwawXbVdp3E
	zxDnmpFmod9LcUbYBv0aeL4Qtwdsrv/pKnhYGx/QMoBr1mLwrFEdL7Iy3wil0lbPh8PoxAMv7Ok
	/IvfkDBq9ZQckz8/R8X7F1UVgsJRIo4/Mh2lRPhciAQZLs3upiI6JLasR4uJi40N
X-Received: by 2002:a17:906:1991:b0:c55:5c5d:f9c8 with SMTP id a640c23a62f3a-c555c5e2256mr15143066b.0.1796551511023;
        Sun, 06 Dec 2026 02:05:11 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54affa7c.dip0.t-ipconnect.de. [84.175.250.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2baac1sm329371166b.1.2026.12.06.02.05.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:05:10 -0800 (PST)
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
Subject: [PATCH net v2 4/7] net: dsa: keep a bridge number while another tree uses it
Date: Sun,  6 Dec 2026 11:05:01 +0100
Message-ID: <20261206100504.1409651-5-julius@bairaktaris.de>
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

Bridge numbers are unique across all DSA trees, and a bridge spanning
ports of two trees gets one number, which both trees use.
dsa_port_bridge_destroy() puts the number when the last port of its
own tree leaves the bridge, and dsa_bridge_num_put() clears the bit
unconditionally, so the number is free while the other tree still
offloads the bridge under it. The next bridge that gets a number then
gets the same one: on a tag_8021q switch both bridges share a VLAN, on
mv88e6xxx a cross-chip PVT row, and frames of one reach the ports of
the other.

Clear the bit only when no tree offloads the bridge under that number
any more, as the put did before d3eed0e57d5d.

Fixes: d3eed0e57d5d ("net: dsa: keep the bridge_dev and bridge_num as part of the same structure")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2 (v1 6/6): Fixes d3eed0e57d5d instead of f5e165e72b29 (Sashiko,
Willem de Bruijn); correct with 1/7, which keeps the lookup from
returning 0 from an unnumbered tree.
 net/dsa/dsa.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/net/dsa/dsa.c b/net/dsa/dsa.c
index 4e697b8926a7..c11d983d9721 100644
--- a/net/dsa/dsa.c
+++ b/net/dsa/dsa.c
@@ -177,10 +177,13 @@ unsigned int dsa_bridge_num_get(const struct net_device *bridge_dev, int max)
 void dsa_bridge_num_put(const struct net_device *bridge_dev,
 			unsigned int bridge_num)
 {
-	/* Since we refcount bridges, we know that when we call this function
-	 * it is no longer in use, so we can just go ahead and remove it from
-	 * the bit mask.
+	/* The bridge is no longer offloaded by the tree that calls this, but
+	 * the number is global: another tree may still offload the bridge
+	 * under it.
 	 */
+	if (dsa_bridge_num_find(bridge_dev) == bridge_num)
+		return;
+
 	clear_bit(bridge_num, &dsa_fwd_offloading_bridges);
 }
 
-- 
2.53.0

