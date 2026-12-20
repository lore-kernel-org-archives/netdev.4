Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797744967;
	b=ODIxNk/jBAulAIahBSwXt30trEWitHBA8DFc72rbhSzvG85dTJua7kDhBIDAo9tJi1W/
	 N8xKs57EIEjluwR1BIsoMhJ/nLzzuCBZ8mtKjKL/CA0qPFxa1Os0wIDcebT2uo5Xn/cVe
	 HJFowrMPuifiZ7MMa+sdT3dVKN7CjSxTJ3ZBgfLcXnvVmx9rMDbHMKGJfGmKGvNN42qah
	 K/ksgSDX17xTesao+FkR5oad/EZInY6d7OF/z61H/pBRuC3g6IbR7fJ9I6ua9QlG2k617
	 IkwqmslSEji2rFPQVQ1wjV8j1yACovNUeCEp4tGZo2jLR7X8PolyKOhd3LE3vQJQtEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797744967;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=nGq5wCO1iAFZdQer48khkdJ3Kgdw/+dtT9ZZm5U0xVI=;
	b=TM0I+GVdU9v+BMWhIhdy05bLStVFo51nqONbexxgX0TRq1jRIwxVAlygxaagPH6D9zuQ
	 OoDjJqEIsq5PUB27F+dZFnyDdii38k26hoQ+q+YI51pVWhZB0OywO2HeoVETuy5NRsWUQ
	 3UDi6AEmnJMCKA+34ja2aRriUl28ldurREKTn2EZQ07eIV8/1eZio6B/EP9X97lOG0mKg
	 qa5yn0T93G7y31Y2HNyd7Mq9ToOLpzDV2+FhHZdut2x87YX0OnNcRtO0GUX3V3BBWs9I/
	 Q7WXBL5e5GV7mwXg6Oe/mm1+pnmLo+lA4sniKjGcJNvG/S5aXZKLGtm6kAWYLZ7e/PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nerdworks.de;
	spf=pass smtp.mailfrom=nerdworks.de;
	dkim=pass header.d=nerdworks.de header.i=@nerdworks.de header.a=rsa-sha256 header.s=MBO0001 header.b="Ry+VO/s7";
	arc=none smtp.remote-ip=80.241.56.172
Received: from mout-p-202.mailbox.org (mout-p-202.mailbox.org [80.241.56.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB3ED606A332
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 05:36:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB3ED606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nerdworks.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nerdworks.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nerdworks.de header.i=@nerdworks.de header.a=rsa-sha256 header.s=MBO0001 header.b=Ry+VO/s7
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4jsVVP5FhpzMlDr;
	Sun, 20 Dec 2026 06:35:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nerdworks.de;
	s=MBO0001; t=1797744957;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=nGq5wCO1iAFZdQer48khkdJ3Kgdw/+dtT9ZZm5U0xVI=;
	b=Ry+VO/s70e0WjU+LRllTGN96TYL+NjssPH2Q0nDJ07iM6BM3j1sq/EQeCntOgOWfQBmEMP
	IpXKclNafKSSos0SA3aW353zsFZgLNd8vIVKD84ODCfu3i7wfXVU/cj9BR7FakHMSSOaJv
	TUbaovh8vQPn88MZTioR5l9MTXjsdVfzv/dlsvN1zO58bilokCI9UnUvDSa894LP2Tc8Xp
	KO0OR5d4uAsqYNojYg6Dkz9LzzG6jtvzwzowNxdDsw6xa0f64a1QvLkOUU0730faEsv9rW
	MuUfpB0Rm8UanJTLIolFLXGgowwiZJ47EUhjQXoD1yXtvMFpewjeWcTrL4flLQ==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of enno@nerdworks.de designates 2001:67c:2050:b231:465::1 as permitted sender) smtp.mailfrom=enno@nerdworks.de
From: Enno Richter <enno@nerdworks.de>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	Paolo Abeni <pabeni@redhat.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Eric Dumazet <edumazet@kernel.org>,
	"David S . Miller" <davem@davemloft.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Simon Horman <horms@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Enno Richter <enno@nerdworks.de>
Subject: Re: [PATCH net 1/2] udp_tunnel: do not cache sport-dependent xfrm dst in dst_cache
Date: Sun, 20 Dec 2026 06:35:54 +0100
Message-ID: <20261220053554.15939-1-enno@nerdworks.de>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179743653205.3136.4025826860560223407@kernel.org>
References: <20261215154733.45018-1-enno@nerdworks.de> <20261215154733.45018-2-enno@nerdworks.de> <179743653205.3136.4025826860560223407@kernel.org>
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
X-Rspamd-Queue-Id: 4jsVVP5FhpzMlDr

On Wed, Dec 16, 2026 at 03:55:32PM +0000, netdev-bot+sashiko@kernel.org wrote:
> > Fixes: 72fc68c6356b ("ipv4: add new arguments to udp_tunnel_dst_lookup()")
> > Fixes: 946fcfdbc5b9 ("ipv6: add new arguments to udp_tunnel6_dst_lookup()")
>
> [Severity: Medium]
> Are these the right commits for the Fixes: tags?
...
> Would Fixes: 34beb2159451 be more accurate here?

Agreed, 34beb2159451 ("geneve: add transport ports in route lookup for
geneve") introduced passing per-flow sport into a cached route lookup.
I will update the Fixes: tag accordingly in v2.

> [Severity: High]
> Can sport-dependent lookup results still end up in the port-agnostic
> dst_cache?
...
> These configurations still seem reachable:
>
> A) The SPD only has "udp sport P -> ESP". The first packet on a CPU has
> sport != P, so udp_tunnel_dst_lookup() caches the plain route. Later
> packets with sport == P hit the cache and go out in cleartext.
>
> B) A higher-priority "sport P allow" policy sits above "dport 6081 ESP".
> One packet with sport P caches the bypass route. Until the entry is
> invalidated, every later packet on that CPU skips ESP, whatever its
> sport.
>
> C) A dport-only bundle (sport_mask == 0) is cached. Later packets whose
> sport should select a higher-priority sport-specific block policy, or a
> policy with a different SA, reuse that bundle instead.

Both confirmed and reproduced in QEMU for IPv4 and IPv6 on v1.

For v2, I will track active outbound XFRM policies with a non-zero
selector sport_mask per netns (net->xfrm.policy_out_sport_count) and
bypass dst_cache lookup and population in udp_tunnel_dst_lookup() and
udp_tunnel6_dst_lookup() whenever any such policy is installed (while
still checking xfrm_dst_has_sport_selector() on set for SA-level
sel.sport_mask).

Thanks for the review!

pw-bot: cr
