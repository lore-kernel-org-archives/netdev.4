Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797744968;
	b=0Jj5yuJdLRQfNzhLFgukaEJSbBi3EKwiMXGVjSFizOdHJq7kyHTuEtR+HIizsAMBG2Ro
	 Q9F29qw7GzyQhvgdM5bxNpRr/OXjB/rEdCDlICgDAPIroPc2XEg0sImSbq8RUvj0U61pW
	 sHbuDhg/nBuTGQgxnuOMWTiSMzkPZ3L5WUphc7CNVeLV4X7jDinA9AmkJwPMT7cQlWfrM
	 PwdDFtvd4TyIFFqOlPlvXhiKz8r0n1NroAlznLxB0SsLwPOaNvr0uct6biN5flxUC9jgw
	 7Ae3p0Wwf97ozJpLyfcmCpbrP1cQ5n9zeGeeI6pNOdSH/6PhWB8xlPGwPx+/cXApekA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797744968;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id;
	bh=UD3J8ojMEGJlVNzHNhi/I0cdDjIdggz+H7skZMjStzk=;
	b=sShhWTcV3ak8eSi6+jrnPc7VzHa0k72GM4I/PMJZ6vGNeDabJn49WUpJQcpYAeT4tOsx
	 JDXZEnjmp8DGKdvvoxUzGqvDJ+gQP4/n7xuIUdFhwXT61hpnYRRDjgPmhKTlwzy+XAdWL
	 sPxezqgoG41etUkoScsMdOtN6+8jz/ZzV8LsYjy7J3u+I2bQ46KNChh1b+1Y23WK3tzwy
	 fo8JPefoZE2AfNCYZsmxi+fh5gMxWdFOMCbTuqN2bN+hJCKMmkgDww9pKIG/ITx00d3Ii
	 PDwElJuJ6XDNyYZfTNeEUY11sRrasI51jqzyUhv40LAOwcK0WYeMZJ/4ecJNtiCOy6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nerdworks.de;
	spf=pass smtp.mailfrom=nerdworks.de;
	dkim=pass header.d=nerdworks.de header.i=@nerdworks.de header.a=rsa-sha256 header.s=MBO0001 header.b=JPU+pNxg;
	arc=none smtp.remote-ip=80.241.56.171
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org [80.241.56.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 815DB606A31A
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 05:36:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 815DB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nerdworks.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nerdworks.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nerdworks.de header.i=@nerdworks.de header.a=rsa-sha256 header.s=MBO0001 header.b=JPU+pNxg
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jsVVV2PHzzMltN;
	Sun, 20 Dec 2026 06:36:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nerdworks.de;
	s=MBO0001; t=1797744962;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=UD3J8ojMEGJlVNzHNhi/I0cdDjIdggz+H7skZMjStzk=;
	b=JPU+pNxgVTsieRMMb8sZM0JRaF1Z/WlTso9xC+JEyXkE0pRC/y0eEXBziXAGe2q3icu1FH
	Aj7J5x4ZHyt+7RF74e0z10+ZQfb4HoEbBktZYZbSlp5pex4hPnfTmMS2l3HUUpuvbuLyzP
	f5HBkUtGs9rKvj0CBKvnFkW51nyfC0hXvgBh0yoPIRlVp9QRx/wlN4Eq0dMT5Inr7WS8Ll
	jYivY5EBaIr46urvCPZVcMjpdgf/ncCQvZkXeIwD2oHbgQK6uhYEYZiiQSiYzAXKfkrlx4
	aozLiAiAtHVInnlavaDasJYs45nNYcrFI/lRhiBlhwaZsgreJokniYQy2Gki6w==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of enno@nerdworks.de designates 2001:67c:2050:b231:465::2 as permitted sender) smtp.mailfrom=enno@nerdworks.de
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
	Kuniyuki Iwashima <kuniyu@google.com>,
	Antony Antony <antony.antony@secunet.com>,
	Mark Gray <mark.d.gray@redhat.com>,
	Qiuyu Xiao <qiuyu.xiao.qyx@gmail.com>,
	Beniamino Galvani <b.galvani@gmail.com>,
	"John W . Linville" <linville@tuxdriver.com>,
	Enno Richter <enno@nerdworks.de>
Subject: [PATCH net v2 0/2] udp_tunnel/geneve: prevent IPsec sport/dport collision and dst_cache poisoning
Date: Sun, 20 Dec 2026 06:35:57 +0100
Message-ID: <20261220053559.16002-1-enno@nerdworks.de>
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
X-Rspamd-Queue-Id: 4jsVVV2PHzzMltN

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

Patch 1 tracks active outbound XFRM policies with a non-zero selector
sport_mask in net->xfrm.policy_out_sport_count and bypasses dst_cache
lookup and population in udp_tunnel_dst_lookup() and
udp_tunnel6_dst_lookup() whenever any such policy is installed (and also
skips caching if an xfrm_state in the returned bundle constrains
sel.sport_mask). Patch 2 prevents Geneve from emitting outer sport ==
tp_dst when more than one source port is available in the configured
range.

Changes in v2:
- Patch 1: Track outbound sport-selective XFRM policies per netns
  (net->xfrm.policy_out_sport_count) and bypass dst_cache completely
  while any exist, closing the plain-route, bypass-policy, and
  higher-priority sport-policy cache gaps reported by Sashiko AI review
  (Scenarios A, B, and C).
- Patch 1: Update Fixes: tag to 34beb2159451 ("geneve: add transport
  ports in route lookup for geneve") so older stable trees are properly
  marked affected.
- Patch 2: Unchanged.
- Add Cc: for Kuniyuki Iwashima, Mark Gray, Qiuyu Xiao, and John W.
  Linville.

Both patches pass scripts/checkpatch.pl --strict (0 errors/warnings),
compile cleanly with both CONFIG_XFRM=y and CONFIG_XFRM=n, and were
verified RED -> GREEN for IPv4 and IPv6 in QEMU (arm64) across all
scenarios (OVS equal-priority sport/dport collision, sport-only ESP
policy, higher-priority sport allow/bypass policy, higher-priority sport
block policy, higher-priority sport alternate-SA policy, and post-flush
dport-only recovery).

v1: https://lore.kernel.org/netdev/20261215154733.45018-1-enno@nerdworks.de/

Enno Richter (2):
  udp_tunnel: bypass dst_cache when outbound XFRM policies match sport
  geneve: avoid emitting outer source port equal to destination port

 drivers/net/geneve.c       | 36 ++++++++++++++++++++++++------------
 include/net/netns/xfrm.h   |  1 +
 include/net/xfrm.h         | 22 ++++++++++++++++++++++
 net/ipv4/udp_tunnel_core.c |  6 +++++-
 net/ipv6/ip6_udp_tunnel.c  |  6 +++++-
 net/xfrm/xfrm_policy.c     | 11 +++++++++++
 6 files changed, 68 insertions(+), 14 deletions(-)

-- 
2.56.1

