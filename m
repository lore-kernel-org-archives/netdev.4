Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.154.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911287;
	b=lnigyK0I/vLfA8Gya0+LMcyAvHfT+TjY3zE2SI3HVMcjgbraQF1P/QZT7Xb+FKRicHRT
	 hvrwxv1w8ieC6c17EHxr9vVH0xbj1U7xAXwEIa8jHVDH0grcn4F9RNj5mmG3x18vX0sP4
	 8v52PFt363iAtAEinVujvwKGxD5nWBNO3LVpl+WHopElWdfYfsTcCYCep+Qr/bREO3AhE
	 PTYUQcU21dK1jFZwLA+lPQjywZsO5pdrU9/kZRAILLatbeLEAXa5VL+cz/UP1ftHMZrTe
	 Kp/ErEhOLCbRCtQU9PkJropePlDgYYmvjMvpo3o2pfYmPIgpViAb3Cq2xnmXh/ZSt9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911287;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:To:CC:X-Mailer;
	bh=z/jlQ/FgR4BpyatENAamCqFiL6+yeV/FUMcedkkBCLg=;
	b=x9NzbzqfYqv2BOrd+SQwQO/m0Jsc7X4R+s+CsJTm6g+bnf1B8Wl5i6E63n5AOV8G2q1j
	 maXlVW6zce7pKGVZOKNQ92718u4SdF0c12uJYJmHZQX5Thr9Pp4ul+Lbmvz2PtaINlAhb
	 KZlBNUM1HYUDiLn0YO/F1+jOrXIyCdqMLCpt6jA28/7lgGkugjiKzpuhQfU16VEIsDp93
	 +MCH9Xv43/mNNgqbl169slYR1jWAsZHH4/7wTUBw1bS32Gc9ojy0BSgj3AY6oNGzRKdy5
	 HeAfJ9yhb2k7URcJcJmlXZqHmTX6aY2lKnDh2KEIBO2sgBDi/uomEGtwKnb/VFqPTJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b="qU/xkG5O";
	arc=none smtp.remote-ip=68.232.154.123
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.154.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A81E3606A31D
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 14:01:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A81E3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=qU/xkG5O
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796911295; x=1828447295;
  h=from:subject:date:message-id:mime-version:
   content-transfer-encoding:to:cc;
  bh=vbRtyf9MCk5HibL6ibXVm2X7iOUEqd1motjMX7ASyZg=;
  b=qU/xkG5OYF8I/sle+hiI/bb0OkC+GiYeKbYQGPltTauu1d/tv7ca8T0o
   S11VNtAOJCKXVdLhVtoRDoqDqqycUUTjfjdFJ2FIOqfnLUm3yjoU/o/EU
   2xsCDwVPETRiKT2pKb8lS48ixDM7bK5I7ya1QdTG2+X+t+iE4SPlcL7X4
   eHyuXhaS9VRqDAkM7FmEloV/SNNHbUAjjzyCXXft63plw3n1QwnL0tWk5
   TjXkUBMDtfoNBTncbD/37gCnOf2IeVdXKySz7e9HZ//MxvJL4W2MWr0HI
   1MYAlx4syhBhTo1AqcXo0JTm1pPsKFklRv07XvDF+jzc8Wq+cL9f1jFjd
   g==;
X-CSE-ConnectionGUID: /8pd7fojR2GGGCUIX/9GhQ==
X-CSE-MsgGUID: jv/lt+CfQiaJA2H9sXrakA==
X-IronPort-AV: E=Sophos;i="6.29,89,1794898800"; 
   d="scan'208";a="67931325"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa2.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 10 Dec 2026 07:01:34 -0700
Received: from chn-vm-ex02.mchp-main.com (10.10.85.144) by
 chn-vm-ex03.mchp-main.com (10.10.85.151) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Thu, 10 Dec 2026 07:01:25 -0700
Received: from [127.0.0.1] (10.10.85.11) by chn-vm-ex02.mchp-main.com
 (10.10.85.144) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.58 via Frontend
 Transport; Thu, 10 Dec 2026 07:01:22 -0700
From: =?utf-8?q?Jens_Emil_Schulz_=C3=98stergaard?=
	<jensemil.schulzostergaard@microchip.com>
Subject: [PATCH net-next v2 00/10] net: sparx5: track FIB entries and trap
 them to the CPU
Date: Thu, 10 Dec 2026 15:00:54 +0100
Message-ID: <20261210-sparx5-l3-fib-tracking-v2-0-a267d9b3606a@microchip.com>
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
X-B4-Tracking: v=1; b=H4sIAJawGmsC/3WNQQ6CMBBFr0Jm7RgoiMWV9zAs2jKFidqStiEYw
 t1tiFuXLy///Q0iBaYIt2KDQAtH9i6DOBVgJuVGQh4ygyhFW4mywTirsF7wVaNljSko82Q3oiX
 dSjF0qpEW8ngOZHk9wg9wlNDRmqDPZuKYfPgcj0t1+F/8+i++VFii1rIetLa2q+T9zSZ4M/F8N
 v4N/b7vX9sR5UnKAAAA
To: Steen Hegelund <Steen.Hegelund@microchip.com>, Daniel Machon
	<daniel.machon@microchip.com>, <UNGLinuxDriver@microchip.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Horatiu Vultur
	<horatiu.vultur@microchip.com>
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

Patch 3 keeps the VCAP rule ids in an xarray. The LPM rules are
allocated from a workqueue without RTNL, where two allocations could get
the same id, and the old id scan made filling the LPM VCAP take minutes.

Patches 4-6 prepare the shared VCAP API. They add the LPM keysets and
actionsets to the autogenerated model, make actionset decoding aware of
type_id, which tells apart the two LPM actionsets of equal length, and
add vcap_val_add_rule() with LPM debugfs output.

Patch 7 adds the LPM VCAP implementation for sparx5 and lan969x.

Patch 8 registers the FIB notifier and tracks IPv4 and IPv6 FIB entries.

Patch 9 programs a trapping LPM rule for every tracked entry, and an
IPv6 link-local trap.

Patch 10 reports the trap and offload_failed flags of the routes.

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
Changes in v2:
- New patch 3, "net: microchip: vcap: index rule ids with an xarray".
  It reserves the rule id at allocation, so LPM rules allocated without
  RTNL can no longer get the id of a TC rule, and it replaces the id
  scan that made filling the LPM VCAP take minutes.
- Patch 1: describe the -ENOSPC of the append and the move path, moves
  to higher addresses and the placement of a front insert in the commit
  message.
- Patch 8: list the IPv6 exclusions in the header comment, and fix the
  APPEND comment.
- Patch 9: say IPv6 in the comment of the link-local trap.
- Link to v1: https://lore.kernel.org/r/20261207-sparx5-l3-fib-tracking-v1-0-bb83dbbff918@microchip.com

---
Jens Emil Schulz Østergaard (10):
      net: microchip: vcap: fix rule move for rules of coprime size
      net: microchip: vcap: rate limit the messages of a full VCAP
      net: microchip: vcap: index rule ids with an xarray
      net: microchip: vcap: add lpm vcap to autogen vcap api
      net: microchip: vcap: make vcap actionset decoding type_id aware
      net: microchip: vcap: add vcap_val_add_rule() and LPM debugfs output
      net: sparx5: vcap: add lpm vcap implementation
      net: sparx5: track IPv4 and IPv6 FIB entries
      net: sparx5: trap tracked FIB entries to the CPU
      net: sparx5: report the offload state of trapped routes

 .../ethernet/microchip/lan966x/lan966x_vcap_impl.c |    2 +
 .../microchip/sparx5/lan969x/lan969x_vcap_ag_api.c |  367 ++++++-
 .../microchip/sparx5/lan969x/lan969x_vcap_impl.c   |   12 +
 .../net/ethernet/microchip/sparx5/sparx5_main.h    |   10 +
 .../net/ethernet/microchip/sparx5/sparx5_router.c  | 1098 +++++++++++++++++++-
 .../ethernet/microchip/sparx5/sparx5_tc_flower.c   |    7 +-
 .../ethernet/microchip/sparx5/sparx5_tc_matchall.c |   18 +
 .../ethernet/microchip/sparx5/sparx5_vcap_ag_api.c |  367 ++++++-
 .../ethernet/microchip/sparx5/sparx5_vcap_impl.c   |   55 +-
 .../ethernet/microchip/sparx5/sparx5_vcap_impl.h   |    5 +
 drivers/net/ethernet/microchip/vcap/vcap_ag_api.h  |   88 +-
 drivers/net/ethernet/microchip/vcap/vcap_api.c     |  320 +++---
 drivers/net/ethernet/microchip/vcap/vcap_api.h     |    6 +-
 .../net/ethernet/microchip/vcap/vcap_api_client.h  |    2 +
 .../net/ethernet/microchip/vcap/vcap_api_debugfs.c |   11 +-
 .../microchip/vcap/vcap_api_debugfs_kunit.c        |    1 +
 .../net/ethernet/microchip/vcap/vcap_api_kunit.c   |  141 ++-
 17 files changed, 2352 insertions(+), 158 deletions(-)
---
base-commit: 9bdf19a2c2479b79c9d11a5390d793f57287cd12
change-id: 20261204-sparx5-l3-fib-tracking-feb682d9a48f

Best regards,
-- 
Jens Emil Schulz Østergaard <jensemil.schulzostergaard@microchip.com>

