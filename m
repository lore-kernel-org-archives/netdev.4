Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795884728;
	b=X6IEnNNJDFm4KyRNSHUOP33ODGbsVZ/JAoLNFPDSYxTCreiN1FPleWKqmaCDq0bVu0eY
	 bvrymG/yOI5Y44qF9OlVQJI+mun8s/tgHpVfDKC1Wd3dJJeXmcTfdpzZLNIH1vswFu0YA
	 AzYBeWJ5bNlT+3XcIeydhDjyntHswz91KCuI/SK495AeexmebFX7eyHYOYlxkjdTUHHQg
	 W6Z8IC0hMG7p1MNyqAr8AfuroAzffInXysZcfd6XkXn2a1w+SBZs6Jf3ylEvgmGr9SnC3
	 meZnJw/A5Vby5wi/hvB/sYZBxwOZo/QasS+yZPeqaHnW2rIXMqBu647lkC5PPw4Upww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795884728;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Gk+KCbSzY7Tu12vBD7YEX1shB/Xyg5UW8CQ+18wvmIo=;
	b=0dUQjslMdgQdqLKnlI45OhCQ+BV2IvfzdBKKvSPjlH7L5O3j5qs27/8jn/U+Io0L+8kC
	 H32fyBEDbatWGL4OQHmpWE9fYn/urQ4JXE/X7sCyYQ0CUKZ+UOXfyHyk0WUKBUqbWlhbr
	 3crv6iHoFP8+7DTreT/7Ngmld3nBIRRhs+3CZtWlH4dqd1QBTm8bvE9hjHDedzY2HKDYw
	 G5mdIpjKS4H33s2DCrdqS0Fcg8p370DOsHmxOt2BnyFl9m0g2OomfRzKeNH+ByY6SVXp/
	 1VSIJOrd6PBdomN8fLwO4EMDcZGZU+tj5Z4q2CqQoqKRpg3EVRWC6+QquGLBCgZekUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Dk0iWUOc;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A35D606A68C
	for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 16:52:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A35D606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Dk0iWUOc
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5188e17487so524400566b.2
        for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 08:52:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795884725; x=1796489525; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gk+KCbSzY7Tu12vBD7YEX1shB/Xyg5UW8CQ+18wvmIo=;
        b=Dk0iWUOcc2EV+9jQLMfGnc76JxAiMUEpdOT7ZXGsHSX67bv2dAQ8TwVDXViqBQj/2Y
         +dRuV7vVeZ/QT1JNTQUPq0fkeZykgsLnRXKlOY46HpnCSh705CVgeMOs8rejWxCdrl8T
         mJ0tZe55T5cV6cPMlv4d/LJ0/drsPppuog3vym0FDu2xRY5uDLfTqcp+mqM3KfjyZyzZ
         Xb6n1dcQzztzJNUTNiQpPvwMoBvQSwG8AM1VRXa5QXEY+lePznAAZDDTqjo9Fl8DNsew
         TzQLnxHVqMCCgDyjnUJRA+oZt4wPMKYtx27YbY2W129J3TVKccsMVu5VAQNYOrvRcRan
         /rPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795884725; x=1796489525;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gk+KCbSzY7Tu12vBD7YEX1shB/Xyg5UW8CQ+18wvmIo=;
        b=QRL/sTnwgj0W9onTFjv3MTIw96YugeWw3QcDnBFMmoArSn4QEWWHfv+3CVGH0IGnAG
         wAE2Fb3il9lbIqxkookZ9P3KNM3f2ZepJ+WD1vOIipeP+HsRX3zd5QZ2SS7IUfLbdvxk
         ZRWcjki6ZDwrmtpVKl0SbmtrJSXTwB9vxoExH7K+9nwh2bvkFZ+R87dl8e8Y2Bzt20lP
         tuy011kMccU74utDhyNHyYQLw5SHrwSlXc1pUpUTw37TZrMpD+RqdxPcth1yJ+lMwYPC
         XJjF56WvzCXgGDW3OQ/tHYgFpkbJraHH4IoQe+Wb0ex7ledb+YzX8cYa5FYXDNZaHex+
         Eiog==
X-Forwarded-Encrypted: i=1; AL+hErGApfji/BSCEcq8EuJdfKLBjyHBAqENfRc06zJEM0L03nPkx7AvCJsfvnNS9eInYu2uBnf7HtQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9PiyRb1lDxzY4IVeJdR4+W0DuRZp09U44jG4riBVIiN+y64plo
	OeG7T1jFLeaZ+6HwG6QUU4oRN8AX0u5nBpEfIl1fddba2KFOBshdAvJ4Ps7fRCXZQQ==
X-Gm-Gg: AZFdTZeh9ocZUrvc12cI/wmjuDx2z2BZ4nfKcFq1IzaRxUWfRjfYQx9n2YBKjYY3/zs
	PR/sAbJK+3rZ3F+h8k3TtKzLUCWrp68A3lRoKiME0OgrQaOYEZlRL+tLzTEMqZv4L0nzC9ySmsl
	iSwGPtiLMjB6GuuBvDNZSEulNt3X2s4M8vfCO6OV1G6UHUq8X2koTnGTJh3ZqTogdT8X1Lxkkkr
	kP+qSSyc9akV+jqOyotd8gns/yIXlYZfNvAkjevpgAqn5XS0EA2FZMb6H9ZOctRVVCbXgW0FbPg
	+tTmmwXHLykDfqLdzCkGhgJxkLLvxDAq+LoJWsmp8FwOhHprLlx/pzWB4CRiA7fSFUDqm4LUTQO
	tfbTQ3U49OWD2vTWnSBy6ESfctL5l+URCGGbd2UIRWpGhD4eCPJhii5E+llAssBWK+01qusg+jj
	P0qWFs/42Z/6INr+CLYYb4yKds58Lmu9fStqIEfhmJ15yIChwDcYOVzSlVjoDJ9Tg0nl2OY6DEU
	cHTq8Uez+ACes2jXgLSrK+ktcUAZ931RiKGjsuc4aga/ptPpIshEItM6OS+DcPUqGja5Kls/wv/
	w0m7vOPn+2YdpzoZZIbIYntc6DhyFFXbo9S3xIB/k7gRtvc1Nsf+RiFf31biiHxpHrfObLBNAzU
	au3A2qzbwjJyxerbAZC3wNh37J9A+zKdaGaQHfMWnlq8qQh2R4TeBG86QA1HKwiWT98vICacXwQ
	dNq5ZK4IGbQsak0/EIQSZkmhQr2mjY/fnT0GaRc4/wMCIw2EidmyMYPNw8GBtk1tF1DNj6QT85l
	neMp2wtbki3mgRVqOEuBSg5qxFlP25gshBSzDs3FCsTZnwjCLoe6tksv9uWqfpooPWhAz8NJwfb
	qG6xX27nPc9VUQ==
X-Received: by 2002:a17:907:608a:b0:c24:6985:d7a1 with SMTP id a640c23a62f3a-c513a47e161mr2219866966b.7.1795884725602;
        Sat, 28 Nov 2026 08:52:05 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.145.248])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aea3537sm954627766b.36.2026.11.28.08.52.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 08:52:05 -0800 (PST)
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
	Linus Walleij <linusw@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Pawel Dembicki <paweldembicki@gmail.com>,
	Tobias Waldekranz <tobias@waldekranz.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Russell King <linux@armlinux.org.uk>,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 3/6] net: dsa: tag_dsa: send a marked frame of an unbridged port from the CPU
Date: Sat, 28 Nov 2026 17:52:02 +0100
Message-ID: <20261128165206.3248835-4-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261128165206.3248835-1-julius@bairaktaris.de>
References: <20261128165206.3248835-1-julius@bairaktaris.de>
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

dsa_xmit_ll() sends a frame with offload_fwd_mark as a FORWARD frame on
behalf of the port's bridge, with the bridge number taken from
dsa_port_bridge_num_get(). The port need not be in a bridge: a frame
received on a bridged port keeps the mark through a tc mirred redirect
or an nft netdev fwd to a standalone port of the same switch, and a
frame that the bridge marked can still be queued for a port that has
left the bridge. The bridge number is 0 then, and the frame goes out as
FORWARD from device dst->last_switch, port 0, instead of FROM_CPU to the
port. The function also reads dp->bridge twice, once for the number and
once for the device.

Read dp->bridge once, and send FORWARD only while the port is in a
bridge; otherwise the frame goes FROM_CPU to the port, as a frame
without the mark does.

Found by an LLM review (Claude), and reproduced in QEMU with dsa_loop.

Fixes: d82f8ab0d874 ("net: dsa: tag_dsa: offload the bridge forwarding process")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 net/dsa/tag_dsa.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/net/dsa/tag_dsa.c b/net/dsa/tag_dsa.c
index d5ffee35fbb..9a89508e451 100644
--- a/net/dsa/tag_dsa.c
+++ b/net/dsa/tag_dsa.c
@@ -130,13 +130,17 @@ static struct sk_buff *dsa_xmit_ll(struct sk_buff *skb, struct net_device *dev,
 				   u8 extra)
 {
 	struct dsa_port *dp = dsa_user_to_port(dev);
-	struct net_device *br_dev;
+	const struct dsa_bridge *bridge = READ_ONCE(dp->bridge);
+	struct net_device *br_dev = bridge ? bridge->dev : NULL;
 	u8 tag_dev, tag_port;
 	enum dsa_cmd cmd;
 	u8 *dsa_header;
 
-	if (skb->offload_fwd_mark) {
-		unsigned int bridge_num = dsa_port_bridge_num_get(dp);
+	/* A frame keeps offload_fwd_mark through a redirect to a standalone
+	 * port, and the port may have left its bridge since the bridge marked
+	 * the frame: only a bridged port forwards for its bridge.
+	 */
+	if (skb->offload_fwd_mark && bridge) {
 		struct dsa_switch_tree *dst = dp->ds->dst;
 
 		cmd = DSA_CMD_FORWARD;
@@ -145,7 +149,7 @@ static struct sk_buff *dsa_xmit_ll(struct sk_buff *skb, struct net_device *dev,
 		 * packets on behalf of a virtual switch device with an index
 		 * past the physical switches.
 		 */
-		tag_dev = dst->last_switch + bridge_num;
+		tag_dev = dst->last_switch + bridge->num;
 		tag_port = 0;
 	} else {
 		cmd = DSA_CMD_FROM_CPU;
@@ -153,8 +157,6 @@ static struct sk_buff *dsa_xmit_ll(struct sk_buff *skb, struct net_device *dev,
 		tag_port = dp->index;
 	}
 
-	br_dev = dsa_port_bridge_dev_get(dp);
-
 	/* If frame is already 802.1Q tagged, we can convert it to a DSA
 	 * tag (avoiding a memmove), but only if the port is standalone
 	 * (in which case we always send FROM_CPU) or if the port's
-- 
2.53.0

