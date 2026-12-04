Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387722;
	b=WbZrJRBlDm9NytBTn8XSUpvLfUd12iiuDQDljWnxe7kDLI2Gjb+LM3gzMqJ+bYu29Bod
	 0F5XwyQ0H4OIVxpB86m29y6pRGlgdFUTVy6SqgJ37Pl6iwr7CgprxV9IQDmvMYk8OhSCu
	 mSak4wufIbx0kUOsM+bVejIkN5xHT9Tsg2IZKhQK57Yps9dYg26YN3+QvqWZ+gbFvjPsa
	 OlDQ43iEVKGveBvopnySpZfNFBA2xY/c98fwKfkUa3IFRJtfnxRbzfpV5AMsASVZYmmiT
	 Tc50OE6gVAHDLNHzstTz7PgstY5/yphJEBFAckU2Qkn5PfPOduKsYB5WesxEzAonI0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387722;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:X-B4-Tracking:X-Change-ID:To:CC:X-Mailer;
	bh=2PMEFJAsyHquqVU1UCMzTBhAqBpdAstKfFqGwqJRTug=;
	b=TnJ9rFvMgZAY/n3SzRgKLdYf4uNjDRceNgtX+OA4Nsv/DKvmiAfMSA9ELrMwDb6VlDF5
	 5U2t8SIzWmEqWnAKnKFOfxgv8ChlSq+nkNuDTFr2YZMCFf4NcBcRfPyOJHftI614Cy438
	 6JTthZIrvgUjc2ezGqt2arSycd8DjAcYKyTUqf+Ph55jpJ3T7/kPWna2y36eNrhE9WEOC
	 p7pOsIRaRjK2L1bbntRM12XgXrsY3LUPqNNbxuaMMrjZe3FbFEVDBBE/hQ7BU9NR03hbs
	 dX/FbHBPiCvu/yAIHUDtTAi4ESCDOqaxqxkE+MmKrJ0c/fB9l1JCzjMY0Fs/9InxZYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=Fsul5nyb;
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7947A606A33C
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 12:35:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7947A606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=Fsul5nyb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796387730; x=1827923730;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:to:cc;
  bh=SIjEKPzfT6jpyuRINylRfo9S7NBTqZTSSNE39IUNTms=;
  b=Fsul5nybaJJBrZ6xZr9dSvfksf62WOMAi3OuNFZnYt57yJQf2y3A/BxK
   rWBWJ/vGSdfKBWJw2FSsfRPm5ZlXmcjUkYHQni8BH3DVl8GliFtuJJoPW
   zAs1S76ImGus0ToAEtS8DrPr4qh6O0zTdearBDxUUVb8RQaslHRSyQsRF
   EXdqzVQjNyTgvTEb3OTAv49HIBlihpBps4TGBRBXJjJRqXSta8eVT5GZU
   p0g9GbXDyrKKOF/Bkh+Kw6xLliO/bwArpx4OYi8pIZTOkIhCMW9ID1w24
   ANxNgSnwX8rpD6zN7T/TIhS2ahMCml/jc+6weiYJSyp2jcHV4Bmy/04tb
   Q==;
X-CSE-ConnectionGUID: Gb6yGFYgRy2srXi0/dn2IA==
X-CSE-MsgGUID: J86gtr+vSeWyTF/9zr4bzQ==
X-IronPort-AV: E=Sophos;i="6.29,78,1794898800"; 
   d="scan'208";a="78372893"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa1.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 04 Dec 2026 05:35:30 -0700
Received: from chn-vm-ex01.mchp-main.com (10.10.85.143) by
 chn-vm-ex01.mchp-main.com (10.10.85.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Fri, 4 Dec 2026 05:35:21 -0700
Received: from DEN-DL-M70577.microsemi.net (10.10.85.11) by
 chn-vm-ex01.mchp-main.com (10.10.85.143) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Fri, 4 Dec 2026 05:35:19 -0700
From: Daniel Machon <daniel.machon@microchip.com>
Date: Fri, 4 Dec 2026 13:35:18 +0100
Subject: [PATCH net] net: sparx5/lan969x: don't report host FDB entries to
 the bridge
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
Message-ID: <20261204-sparx5-host-fdb-report-v1-1-6fb6ec0f9b5f@microchip.com>
X-B4-Tracking: v=1; b=H4sIAIWzEmsC/x3MMQqAMAxA0atIZgO1YlGvIg5qo2ZpS1JEEO9uc
 XzD/w8oCZPCWD0gdLFyDAVNXcF2LuEgZF8M1ljXWNOipkXuDs+oGXe/olCKktG0dnB+o94ZByV
 OQjvf/3iCQBnm9/0A5k3rfG0AAAA=
X-Change-ID: 20261203-sparx5-host-fdb-report-03296dce8606
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Steen Hegelund
	<Steen.Hegelund@microchip.com>, <UNGLinuxDriver@microchip.com>, "Casper
 Andersson" <casper.casan@gmail.com>
CC: <netdev@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>, "Kees
 Cook" <kees+treewide@kernel.org>
X-Mailer: b4 0.14.3

Since commit 9f01cfbf2922 ("net: sparx5: Use Switchdev fdb events for
managing fdb entries"), the driver handles the FDB events of every
netdev in the system. The entries of a netdev that is not a sparx5 port
are trapped to the CPU as host entries, and, like port entries,
reported back to the bridge with SWITCHDEV_FDB_ADD_TO_BRIDGE on that
netdev.

For a foreign bridge port, such as a veth or tap in the offloaded
bridge, or a port of an unrelated software bridge, the report makes the
bridge entry extern_learn. On a VLAN-unaware bridge, where the driver
maps VID 0 to VID 1, it adds a second, extern_learn entry in VLAN 1
instead. The bridge does not age extern_learn entries, and the driver
never deletes them, so the learned entries of software bridges
accumulate, and `bridge fdb show` lists them as offloaded, although they
are bridged in software.

Only report the entries of sparx5 ports. Host entries are trapped to
the CPU and forwarded by the software bridge, so they are not
offloaded.

The issue was found by Sashiko while preparing LAG support for sparx5
and lan969x. It was reproduced on a lan9698 EV board with a static entry
on a veth in a software bridge, which `bridge fdb show` then lists as
"vlan 1 extern_learn offload":

  ip link add br1 type bridge
  ip link add veth0 type veth peer name veth1
  ip link set veth0 master br1
  ip link set br1 up
  ip link set veth0 up
  bridge fdb add 00:11:22:33:44:55 dev veth0 master static
  bridge fdb show dev veth0

An entry the bridge learns on the veth is listed the same way.

Fixes: 9f01cfbf2922 ("net: sparx5: Use Switchdev fdb events for managing fdb entries")
Signed-off-by: Daniel Machon <daniel.machon@microchip.com>
---
 drivers/net/ethernet/microchip/sparx5/sparx5_mactable.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/microchip/sparx5/sparx5_mactable.c b/drivers/net/ethernet/microchip/sparx5/sparx5_mactable.c
index 57c58a3544714..391b37fb2c726 100644
--- a/drivers/net/ethernet/microchip/sparx5/sparx5_mactable.c
+++ b/drivers/net/ethernet/microchip/sparx5/sparx5_mactable.c
@@ -327,8 +327,10 @@ int sparx5_add_mact_entry(struct sparx5 *sparx5,
 	/* New entry? */
 	if (mact_entry->flags == 0) {
 		mact_entry->flags |= MAC_ENT_LOCK; /* Don't age this */
-		sparx5_fdb_call_notifiers(SWITCHDEV_FDB_ADD_TO_BRIDGE, addr, vid,
-					  dev, true);
+		/* Host entries are bridged in software, don't report them */
+		if (sparx5_netdevice_check(dev))
+			sparx5_fdb_call_notifiers(SWITCHDEV_FDB_ADD_TO_BRIDGE,
+						  addr, vid, dev, true);
 	}
 
 	return ret;

---
base-commit: 90ae4042bd9f35a9098d14b1a12a43df9b326e2b
change-id: 20261203-sparx5-host-fdb-report-03296dce8606

Best regards,
-- 
Daniel Machon <daniel.machon@microchip.com>

