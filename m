Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832595;
	b=aSeznj2Zg8DigH09bspxAGuNECrY0uIJPfKlWUhOj0ZEJJW9VH/nxHc4dQObqx9gmxTC
	 EbxUMPg2eRD4F/iRHH3aXvjGFrQ6dbrxclna2VbWspz8BsHOzPMKK+vxZiii0qMi9kac2
	 jBVZaVj4ymtOC7NH+ufKyufTFWJk6Fv6Tu2L6ZCz5Tr80kvadxJzEDcbKK1eZHarmS8to
	 Xe/WkWM1CIrxMIC5Fi0qup6gsvb9vd6qAMI6eUZRRxjFzVinsL9tJIeqUmQ6kcHhtzFc3
	 CjecK8fmWjzVPX/6AHbSRWTZPSMTlrEPOOyUGhZ6S9xn4BfJ8KWV46ZA+Ppb9+zIVdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832595;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=BJBvcACbW3LB8CMAE4f2j8PHZefd2ncd2L7UgCLz0ls=;
	b=YsCVmPUhppA4xcu90irmhTte6JUoOUQpZYy5QelTouPgWB/V/vNsloUbtmJFw8QiP3/7
	 rT6IgcJvfrgWib8bDLhv6QA0mZnIJsQZnym069hQDx0RuZ0uwgChYHv5KTiQQVe+0vA/p
	 EEdzlbMF6uIUVtxhMB2TQyezWs06UAjMINB+plJWYIHd2tijniJvzBdUfpoSW1bFsweTw
	 4yPK9dulSbBad+O49BaGtyc9iEfXd8y8fE9SPbqEVzci+wQ9JA2itXEt0tuj/DIyUzbO9
	 sH/oJMsTVzVLhjiBVZQ1UNf5z75rnsYhcd3tvKBNVN2IpD+gnAzsMi3UArFDYkft6Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=hoDqyg5v;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B70B7606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 16:09:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B70B7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=hoDqyg5v
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1796832593; bh=b1kWHlC4ErYAIUglhiA7B2QKMu1GH0SnHsbEzjk/6LQ=;
	h=From:To:Cc:Subject:Date:From;
	b=hoDqyg5vOHDY2k63TJdLreQfoo0zwwOlFhTvfDyIVr53zBZHNCasVnqTW5KZgpzUP
	 rjEeCXDeUv86uP9flG3H87NaqubEj2MxIoou2NU9WgnFWd7uDS1dFZZjlmWtoIVHrO
	 Td/2bcAKvOjtj/w6RcJ5z3NRIHzLrOauCCD/vDAQhVSw8Z/rtuPThCeFWhhrM9OJ5+
	 z3xwIHG3Yt1tByHdmzkcwlj8EdIjLj/oPVNNPcC+mAjeFktJZ7wo2Q8P/25xz+A4lb
	 yyBaYb1TwaeqmKttSIBR2TAnjFoPDtAprJpvRbaoGfSTSBMxFyzTPcPnDkGil4lEjR
	 XIYRh4EOudq3A==
Received: from lnxos-dev.home (82-66-150-212.subs.proxad.net [82.66.150.212])
	by rcs.proxad.net (Postfix) with ESMTPSA id 2201344C0073;
	Wed,  9 Dec 2026 17:09:53 +0100 (CET)
From: Alexandre Cassen <acassen@corp.free.fr>
To: David Ahern <dsahern@kernel.org>
Cc: Stephen Hemminger <stephen@networkplumber.org>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	netdev@vger.kernel.org
Subject: [PATCH iproute2-next v2 0/2] flower: GTP-U TEID key
Date: Wed,  9 Dec 2026 17:09:44 +0100
Message-ID: <20261209160948.275391-1-acassen@corp.free.fr>
X-Mailer: git-send-email 2.43.0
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

tc support for v4 of the kernel series "tc flower: tunnel key
partitioning for RX queue steering". The new gtpu_teid key matches the
TEID of a GTP-U header with an optional mask. One rule handles a block of
TEIDs:

  tc filter add dev eth0 ingress protocol ip flower skip_sw \
      ip_proto udp dst_port 2152 gtpu_teid 0x40000000/0xc0000000 \
      action skbedit queue_mapping 1 skip_sw

Patch 1 follows the kernel header and can be dropped once the headers are
synced. Patch 2 adds the gtpu_teid key.

An older kernel ignores the attributes. A gtpu_teid rule matches there
without its key.

Tested under QEMU against the kernel series and a kernel without it, and
on ConnectX-7 against the kernel series.

v2:
- Drop the enc_key_id mask. v4 of the kernel series no longer adds it.
- Add the gtpu_teid key for v4 of the kernel series.

v1: https://lore.kernel.org/netdev/20261109131151.960789-1-acassen@corp.free.fr/

Alexandre Cassen (2):
  uapi: pkt_cls: add the flower GTP-U TEID key
  flower: support the GTP-U TEID key

 include/uapi/linux/pkt_cls.h |  3 +++
 man/man8/tc-flower.8         | 11 +++++++++++
 tc/f_flower.c                | 26 ++++++++++++++++++++++++--
 tc/tc_util.c                 | 12 ++++++++++++
 tc/tc_util.h                 |  2 ++
 5 files changed, 52 insertions(+), 2 deletions(-)

-- 
2.43.0

