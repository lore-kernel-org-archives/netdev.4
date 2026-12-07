Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646405;
	b=rWUvOhlN7/fPLf0/egXD/HFgTxYEGnnouAONueZ+UqB/jYuv6gqbtgDM7Xp4VxR0rHgd
	 ydezJfNZNE8HSpw3Et0lNUi6l4r6OuaSYCDpe0zD0G6uFj2qF+Tz7FFwMcX6r+jUkTtYL
	 YO3CJttjwNeehfHQlSb0Cd5DVytnPo2hrQTS4nDUpWjEFSgJB88E3dKjGwQ45FAMgwSnB
	 w3iemwqMv1opgvWZNhI0UlIv/bDoPHx1TaFw0E1vl/KtmwIfx7Ble9XfY9Kx8XU8V/vHG
	 JQNer5W87cFU8ExepDiS3BIa3T33zlsIwqBwHKnJ167VgLiU6xH21f8yCxHofB0tqVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646405;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:To:CC:X-Mailer;
	bh=5y5UZdrcf0v2mJutjkRPD7CAd1RTPS3nNZUQ+t9UAGU=;
	b=uXzrBhadonDTOIVTxhIGGVwaRHt/lPC34GIp6YNsOtzPLWHiaBgwLR8CvZ0HE8aS9FdW
	 6PwHJ6MDMLgYd4B9nJBshKIfC+gcdU64VugqsoX8I3vJVzTWq81ctlC+dhXPY4lavIB6f
	 UJ/bEB8o8VlxE/N6iejihHr4UIEvNdSRxM6ghf4oUkoy47TXEk/MVyNfOsXZG3JlBbWd/
	 xHlj/lge8B07fiCgZOLKl4DtI56EjG7ewA5QdQdSV0lVrNxlkRt5czmhso8QHFRTKzEU5
	 jT4+fUNM1S9U6SZ044AxnUXTN5B/EtqgBQH4vtS1xE/WIFo5tkkXyFpsg2QCjZ5oY5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=Tqd2uPdH;
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B2B9606A321
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 12:26:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B2B9606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=Tqd2uPdH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796646414; x=1828182414;
  h=from:subject:date:message-id:mime-version:
   content-transfer-encoding:to:cc;
  bh=PmyooJwgZZbjvEEX9bcLBlQf3Oy73w3k6zp+d5vc8IY=;
  b=Tqd2uPdHML9Km5QM5Ij/BUWK437RnXxGhS3wXhv2ABp7vEs+58I0jZ0m
   SO2R0Gl5M8eQYgplOmJgmjpC1yIs7TFq89aXn8ruQjPhjdmbAYADOLYjp
   1ackr9Iq+Tdv+9yM7cmI/gZ4q00YK5a7QZJA+Q8ZDNtGkKBqIZRplbXXt
   rDT3IBFa3py570wW+DlMeX569TyGDAQwZ3HG5fEIUEMBFvzo1RkHPm5IC
   OKgu9T37NgKpt3JXi5rsCy2/6r5iW25n8FLa73gbsILf93Vz5UWFJclN5
   w/Y9X68k+0ZFfTzqN7Tr8q8CQzAPdYJro9n+1ww8/hPcQEVQV4mtYs5WO
   w==;
X-CSE-ConnectionGUID: b6xQc+51SoqvwguFo84fgg==
X-CSE-MsgGUID: MB+DP+qqTmmh0mE4kwz89w==
X-IronPort-AV: E=Sophos;i="6.29,83,1794898800"; 
   d="scan'208";a="67557609"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa3.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 05:26:53 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.87.151) by
 chn-vm-ex2.mchp-main.com (10.10.87.31) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 7 Dec 2026 05:26:43 -0700
Received: from [127.0.0.1] (10.10.85.11) by chn-vm-ex04.mchp-main.com
 (10.10.85.152) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.58 via Frontend
 Transport; Mon, 7 Dec 2026 05:26:41 -0700
From: =?utf-8?q?Jens_Emil_Schulz_=C3=98stergaard?=
	<jensemil.schulzostergaard@microchip.com>
Subject: [PATCH net-next 0/9] net: sparx5: track FIB entries and trap them
 to the CPU
Date: Mon, 7 Dec 2026 13:26:15 +0100
Message-ID: <20261207-sparx5-l3-fib-tracking-v1-0-bb83dbbff918@microchip.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAOelFmsC/x3MTQqEMAxA4atI1ga0/uB4FZlF1VSDQ5S0DIXi3
 S0uv8V7CTwpk4exSKD0Z8+nZNRlActuZSPkNRtMZfraVC36y2rs8Neg4xmD2uVg2dDR3A9m/dh
 2cJDjS8lxfMcTCAUUigG+9/0AZpfrP3IAAAA=
To: Steen Hegelund <Steen.Hegelund@microchip.com>, Daniel Machon
	<daniel.machon@microchip.com>, <UNGLinuxDriver@microchip.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>
CC: <linux-arm-kernel@lists.infradead.org>, <netdev@vger.kernel.org>,
	=?utf-8?q?Jens_Emil_Schulz_=C3=98stergaard?=
	<jensemil.schulzostergaard@microchip.com>
X-Mailer: b4 0.15-dev

This is the second series adding L3 unicast routing offload for IPv4 and
IPv6 to Sparx5 and LAN969x. This series adds the LPM VCAP, tracks every
route of the main and local tables, and gives each one an LPM rule that
traps to the CPU. The kernel still routes every frame, but the hardware
now holds a rule for every prefix it has room for, which the later
series turn into forwarding rules.

Every route gets a rule of its own because the LPM VCAP is one flat
table: a prefix without a rule is decided by whichever shorter rule
covers it. Once rules forward, a route the hardware cannot forward must
still trap rather than fall to a covering forwarding route. The one
exception is a route whose rule cannot be installed, for example when
the LPM VCAP is full. It is reported offload_failed and its traffic
falls to the covering rule, as with mlxsw.

Patch 1 fixes a latent bug in the VCAP rule move algorithm. LPM is the
first VCAP with rules of coprime size, and inserting or deleting such
rules desyncs the hardware and software addresses.

Patch 2 rate limits the error messages of a full VCAP, which with LPM
any route add can hit.

Patches 3-5 prepare the shared VCAP API. They add the LPM keysets and
actionsets to the autogenerated model, make actionset decoding aware of
type_id, which tells apart the two LPM actionsets of equal length, and
add vcap_val_add_rule() with LPM debugfs output.

Patch 6 adds the LPM VCAP implementation for sparx5 and lan969x.

Patch 7 registers the FIB notifier and tracks IPv4 and IPv6 FIB entries.

Patch 8 programs a trapping LPM rule for every tracked entry, and an
IPv6 link-local trap.

Patch 9 reports the trap and offload_failed flags of the routes.

The plan for series adding l3 routing offload:

  1: the routing registers and router legs, in net-next [1]
  2: track FIB entries and trap them to the CPU, with the LPM VCAP
     (this series)
  3: main and local table arbitration, FIB rule refusal and neighbour
     host routes
  4: forwarding through a single nexthop, ECMP and blackhole routes
  5: routes through nexthop objects

[1] https://lore.kernel.org/r/20261125-sparx5_l3_routing-v4-0-86a9bac28fcf@microchip.com

Signed-off-by: Jens Emil Schulz Østergaard <jensemil.schulzostergaard@microchip.com>
---
Jens Emil Schulz Østergaard (9):
      net: microchip: vcap: fix rule move for rules of coprime size
      net: microchip: vcap: rate limit the messages of a full VCAP
      net: microchip: vcap: add lpm vcap to autogen vcap api
      net: microchip: vcap: make vcap actionset decoding type_id aware
      net: microchip: vcap: add vcap_val_add_rule() and LPM debugfs output
      net: sparx5: vcap: add lpm vcap implementation
      net: sparx5: track IPv4 and IPv6 FIB entries
      net: sparx5: trap tracked FIB entries to the CPU
      net: sparx5: report the offload state of trapped routes

 .../microchip/sparx5/lan969x/lan969x_vcap_ag_api.c |  373 ++++++-
 .../microchip/sparx5/lan969x/lan969x_vcap_impl.c   |   12 +
 .../net/ethernet/microchip/sparx5/sparx5_main.h    |   10 +
 .../net/ethernet/microchip/sparx5/sparx5_router.c  | 1097 +++++++++++++++++++-
 .../ethernet/microchip/sparx5/sparx5_tc_flower.c   |    7 +-
 .../ethernet/microchip/sparx5/sparx5_tc_matchall.c |   18 +
 .../ethernet/microchip/sparx5/sparx5_vcap_ag_api.c |  373 ++++++-
 .../ethernet/microchip/sparx5/sparx5_vcap_ag_api.h |    6 +-
 .../ethernet/microchip/sparx5/sparx5_vcap_impl.c   |   53 +-
 .../ethernet/microchip/sparx5/sparx5_vcap_impl.h   |    5 +
 drivers/net/ethernet/microchip/vcap/vcap_ag_api.h  |   94 +-
 drivers/net/ethernet/microchip/vcap/vcap_api.c     |  211 ++--
 drivers/net/ethernet/microchip/vcap/vcap_api.h     |    4 +-
 .../net/ethernet/microchip/vcap/vcap_api_client.h  |    2 +
 .../net/ethernet/microchip/vcap/vcap_api_debugfs.c |   11 +-
 .../net/ethernet/microchip/vcap/vcap_api_kunit.c   |   81 +-
 16 files changed, 2227 insertions(+), 130 deletions(-)
---
base-commit: a16891a6c2f7d76bc491eacfe35e9e6408d7e4b5
change-id: 20261204-sparx5-l3-fib-tracking-feb682d9a48f

Best regards,
-- 
Jens Emil Schulz Østergaard <jensemil.schulzostergaard@microchip.com>

