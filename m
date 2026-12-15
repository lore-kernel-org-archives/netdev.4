Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349661;
	b=DfUHd//fwj1Xzw0/eFzX0dUVHHm5lChBqHOdUuxTLVLcnx5mjf/aukyiGvqxCA1F3XXE
	 vo3vvZfCyW3CudyhuyiPdts0TbezDpclBgdVugzTvRU6Z6t7YYgs+YpfD0mqNirS7MPFl
	 O/ZWKJJPVCy8EToxkU8eWj9hv7kaPaR82jwc9E0D1LMy6Ri4q6ePgaMjjYftBky7gSVYd
	 UM57Kopf7Nou1EnxUBuaAVBY9afi1Lz8LwWsJG9iqG0RTdQVDOduwJAT1rsKEbb0S1btK
	 WcNB607p6mifcCQ58W9PtGnl8a7wfeYbWPS1/rDEOsaylOoofZ0S+ptmEb/hrFx/Xbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349661;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id;
	bh=q+OfLK74pIJJSPaHFVyKLToHt61I2CieKYWYtkv4eSE=;
	b=eYzs26svrxZLo98+pTrkCMTjgYHgoK+78auV/m0WCsZoCxJoq3n1mZHG3Axy+vWkB44y
	 0BlML3R/fwtzfQR4UmnLOoAcHDUQouBSFiRSLJLq/L9Z+lq3VPdwVwautmbTsqVCp5PT3
	 qQPZtK9u6v23oOxpS1WZwump1a1ZnRaZ3PpFKyQaecTNu3yl+p5i1+0xrGuaT0CHs+97t
	 0DiR2KLemdZVdQkGUZmM4DgCL1xo8LPZlzHa8xfwG2N7xhVBoOJpJfphwIscVJqubsfGS
	 mnOFkThplBRzyizvXv6npk7aqiGSrEKQnB9WosfELEWH3q85+hiENaGnwjlqNQydFkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nerdworks.de;
	spf=pass smtp.mailfrom=nerdworks.de;
	dkim=pass header.d=nerdworks.de header.i=@nerdworks.de header.a=rsa-sha256 header.s=MBO0001 header.b=pffDrSiF;
	arc=none smtp.remote-ip=80.241.56.161
Received: from mout-p-103.mailbox.org (mout-p-103.mailbox.org [80.241.56.161])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B154606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 15:47:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B154606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nerdworks.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nerdworks.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nerdworks.de header.i=@nerdworks.de header.a=rsa-sha256 header.s=MBO0001 header.b=pffDrSiF
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jphJT1QQtzKnQj;
	Tue, 15 Dec 2026 16:47:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nerdworks.de;
	s=MBO0001; t=1797349657;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=q+OfLK74pIJJSPaHFVyKLToHt61I2CieKYWYtkv4eSE=;
	b=pffDrSiFcVl1aLk9GoPOd6p5H1T76YMplFmxVlqbh6vC82OnpT4EuYceHBsugay8gzXh92
	SWZar6xHtTEdaGfHvGbsoa8VkQDJbeewVL8tUijhpHATvMdWSmoDClP5fuggZHmiTMIzIC
	Yi/KsnOR90OoumfDTJoaQE+oc1ofaVexrKtB1SOCexdK4IUno6rcGupBWZNfn4Z3IsgW5P
	Wbgb/9labVCxZaybT1sMQwhn8LQEvWEw19BNH8NtRqsMw32MCbq8qyzuDf+msFcM4IdDGb
	eXi9kcV+WtIfJFGc2AhZpR8Ck1FbfcAOttB6q1t+XuYfQQw4k7S27fOXm/jqaA==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of enno@nerdworks.de designates 2001:67c:2050:b231:465::1 as permitted sender) smtp.mailfrom=enno@nerdworks.de
From: Enno Richter <enno@nerdworks.de>
To: netdev@vger.kernel.org
Cc: ipsec@lists.linux.dev,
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
Subject: [PATCH net 0/2] udp_tunnel/geneve: prevent IPsec sport/dport collision and dst_cache poisoning
Date: Tue, 15 Dec 2026 16:47:31 +0100
Message-ID: <20261215154733.45018-1-enno@nerdworks.de>
X-Mailer: git-send-email 2.56.1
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
X-Rspamd-Queue-Id: 4jphJT1QQtzKnQj

In OVN/OVS deployments with transport-mode IPsec enabled for Geneve
(UDP/6081), ovs-monitor-ipsec + Libreswan install two equal-priority
bidirectional connections per peer ('sport 6081' and 'dport 6081') that
overlap on (proto=udp, sport=6081, dport=6081).

Because Geneve defaults to port_min=1, port_max=USHRT_MAX, 1 in 65,534
flows hashes to outer sport == 6081. This causes two distinct packet-drop
modes on the receiving host (both incrementing UDP_MIB_INERRORS with
InCsumErrors == 0):

1. Direct XfrmInTmplMismatch on every packet of the colliding flow.
2. Multi-minute XfrmInStateMismatch blackouts affecting unrelated normal
   flows when a colliding packet hits a cold per-CPU dst_cache and caches
   the sport-matched xfrm_dst in the port-agnostic tunnel dst_cache.

Patch 1 prevents udp_tunnel_dst_lookup() and udp_tunnel6_dst_lookup()
from caching xfrm_dst bundles whose matched policy or transform constrains
sport_mask. Patch 2 prevents Geneve from emitting outer sport == tp_dst
when more than one source port is available in the configured range.

Both patches pass scripts/checkpatch.pl --strict (0 errors/warnings),
compile cleanly with both CONFIG_XFRM=y and CONFIG_XFRM=n, and were
verified RED -> GREEN for IPv4 and IPv6 in QEMU (arm64).

Enno Richter (2):
  udp_tunnel: do not cache sport-dependent xfrm dst in dst_cache
  geneve: avoid emitting outer source port equal to destination port

 drivers/net/geneve.c       | 36 ++++++++++++++++++++++++------------
 include/net/xfrm.h         | 22 ++++++++++++++++++++++
 net/ipv4/udp_tunnel_core.c |  3 ++-
 net/ipv6/ip6_udp_tunnel.c  |  3 ++-
 4 files changed, 50 insertions(+), 14 deletions(-)

-- 
2.56.1

