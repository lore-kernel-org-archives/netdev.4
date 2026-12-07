Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657643;
	b=N5cClEWgtPN1KSpKNMwvyyn0i//cm6e9IkPHKFD3nsHc1dY72xVCS2TcAyDH5KmX1Dcy
	 A92ncF0RrjImMakfzRGgFgn2FwxPFRE7OHHQwKvT9JRt4bKgzbkKa26Bb7s7vyZJTxiEF
	 Yaele61tjMIr7wpCLVjYDkdgQTZyZkA9S7m7eXM6elm18Ns8VNaLbqIIC0/NA50MC0XVf
	 TT3M9nwxm+Cq+TqGo29xml1DUxncr3oApHU23rmeroJYxfmwZC0e+jWxpbKbYbIdwPWQd
	 B09seXIdAhgnMCACgl8FE1Z5ALCldzUAILKzV9WmLGe1XU0vXTUUgXQbR8KTM613Iwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657643;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Subject:From:To:Cc:
	 Date:Message-ID;
	bh=DSyeJTdaVBM/Up0plg8IXvIkv1Qyf51EP+4fH1tzf5I=;
	b=qJJxXl/DsFk7sgYpxmYLzdXMQscOxJ80qM/paTU/TOlP06AVL/Te+CxYuK6as56ZqIVe
	 whchG469U0g/q1P/+G99BX9EK1ccbx5jCQWoJbfkCzThF7Lj0NFE0B73RIUSRxnNy8sd9
	 GFTP8X5em8LI/y8PC53owUc5UmCaKkEk2rjtD26MYhTElu+UWeaRVwsigsTIs6I3XPnhl
	 NWga4AMCn7UJUNz/jJK4gJXciOPlXbE0Z9iYKCnKZxnBIFnIyxD91SyGrE/ochIGOA6do
	 HmYsIJ/aGpqfCPA8qvTOE97pks0KFDOES8mRAKzdMJhdy8T9xilkc8M1ojnpONWJKtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gSsv060Z;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B28A606A33D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 15:34:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B28A606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gSsv060Z
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8dfd7870927so1129317b3a.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 07:34:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796657642; x=1797262442; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DSyeJTdaVBM/Up0plg8IXvIkv1Qyf51EP+4fH1tzf5I=;
        b=gSsv060ZNXTnBS/4lQc9+3/9+pu0OXEGqsdTVHMlAG3gi0/SGrGqcow5VtdhpF+cW9
         B1sFuk/JOdv94kttUTwcMq9RdMCAwDe6GbcYpiLrn1eZbscouv8lHenInL1Trwe5H/ZO
         krJqsRIBzB3HAp6Zka8xJvoUe93GCOzQhUs9w3zIaI5AqJWgFeLgOpAYFs1fQBhc+UTW
         13R6JP8kqo+Cim8qCbeOLZLH5fwYfunj7ueoOS7EYzYVN0aUyE0oa/CqTjjk+D+E227E
         SP0RBUl8WhcnNs36l3/TKRhfEasmkizHFNWIiWAzEFXpf5K+ui7oz3NFs9jJlDRm2a8e
         G8qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657642; x=1797262442;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DSyeJTdaVBM/Up0plg8IXvIkv1Qyf51EP+4fH1tzf5I=;
        b=1KJiGuYcao5BorltjSMNR5KL6TN+NeoAbJbQ/NTO1+eUYX/v218qigx0wju5tt5HDY
         xjZzfy63x0HgL4DNfWRKX+je9ujYX0wyCFdcTKWWNkaxiFKixTpYsGy5r5cSUG0poyRP
         rKlzmAlc+srKJx07EkQeDBzeP3kexQFWc2rmyQCasYBjVSL1hVncY6nVWiPcv+0Wg51l
         jlYgygDL9eYv4BDcxXv7C4duYjXrrodH23AaR9xK8WsrSqLLy90QZ7czbcR3MU4mA/Ng
         2yQ8x+Km4Tgr6i4Mt+SGzi3BCXa/Zc6jeSZi2ioCWZLdFID2cOO1lyKpbogIOxCxIS+t
         /Xlg==
X-Gm-Message-State: APuU4Z/PhRidrlsuyFFFnd5HZkodMVj8+gtXxDzBYadbPgeQXd4hfePb
	jkihhoBOAdPEw7gRUIu2E6JyIb4bp0i/k9mivwltTxNzukVGW2XYNFp1
X-Gm-Gg: AZFdTZfUIV/k8ltt9aaJlUOjrwErery8Dpp0b4hTnG2waw3qFB/u3jJrgCUGl+4joWG
	Ne9nn1jWq7HJbRtwOe28hhtGUS+3CDO/89knJ56gMikHHTiQalwgMeAg0ted2Lpz43RjSQvAJI9
	x+OiGWoDrg656htC9a912MfONMryuy0HWYUq05KqH40/szcpbPG4Dzr0MgoKg0x45XEc8mnNM6L
	nzqPubQIEHJJGmVuxis/G4HMQB+H83pGP0YPgBHUYcnA2e9SkiSfwzzsPIk4qHzP/IwekMtZ6n1
	Kswx8Dmb5EB72jqcJ/V3qfJByghVTwLAYEffqWo24ywnfDxxc1vm2oA4Cm3A0WPHnYyR1V+ss1y
	4zVeif+6g9IVwAv2DH9pzwfeE/jVKWAaJH3+Gui26FaXeYqI+FKlHwmVmIlkSKanI0km/rszKlj
	hg6z6noTEwwU4vcN+anEcnmG8a2G0iQ5HrBKk5U+rjJo+zyayArDxUwDb8QkAEjruEDBj1ZOWDk
	wLf8uvMk65q+CUVnoz5j4o/+FjQnPYf6Ky0PqHmW8tnaI1iwsMHcsZKz/gmTr9p18STHvMit0SC
	ZLF7SCvzV8cf4BCidBOegke5ssUnK2LwapG/Z6wb
X-Received: by 2002:a05:6a00:4fd4:b0:8e2:1e8e:26de with SMTP id d2e1a72fcca58-8e21e8e273dmr2723722b3a.6.1796657641710;
        Mon, 07 Dec 2026 07:34:01 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de128bf1f0sm6209542b3a.22.2026.12.07.07.33.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:34:01 -0800 (PST)
Subject: [PATCH net] net: dsa: mt7530: skip multicast entries in
 mt7530_port_fdb_dump()
From: Alex Guo <alexguo1023@gmail.com>
To: "Chester A. Unal" <chester.a.unal@arinc9.com>,
 Daniel Golle <daniel@makrotopia.org>, Andrew Lunn <andrew@lunn.ch>,
 Vladimir Oltean <olteanv@gmail.com>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Date: Mon, 07 Dec 2026 15:33:55 +0000
Message-ID: <179665763555.1182088.8020433850367911296@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list

mt7530_port_fdb_dump() walks the whole ARL table and reports every
entry whose port map contains the port. Since MDB support was added,
mt7530_port_mdb_add() installs multicast groups as static entries in
the same ARL table, so these groups are also reported through the
unicast FDB dump.

This happens whenever a multicast group is offloaded to a port, e.g.
with "bridge mdb add dev br0 port swp0 grp 239.1.1.1" or by IGMP/MLD
snooping: the group address then shows up in "bridge fdb show" as a
static FDB entry of that port.

Skip multicast addresses in the dump, as done for b53 in commit
d42bce414d1c ("net: dsa: b53: skip multicast entries for fdb_dump()").

Fixes: 5a30833b9a16 ("net: dsa: mt7530: support MDB and bridge flag operations")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

Similar fixes:
- d42bce414d1c ("net: dsa: b53: skip multicast entries for fdb_dump()"): same
  subsystem, ARL table shared by FDB and MDB, fixed with
  is_multicast_ether_addr() in the dump.
- 02c652f54650 ("net: dsa: sja1105: hide all multicast addresses from
  "bridge fdb show""): same bug and same fix shape (the seed of this report).

Other DSA drivers have the same pattern (qca8k, ocelot/felix, netc, dpaa2
switch are separate reports); this patch only touches mt7530.

 drivers/net/dsa/mt7530.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/net/dsa/mt7530.c b/drivers/net/dsa/mt7530.c
index d5a199293f78..c89c8e7334ba 100644
--- a/drivers/net/dsa/mt7530.c
+++ b/drivers/net/dsa/mt7530.c
@@ -1776,7 +1776,11 @@ mt7530_port_fdb_dump(struct dsa_switch *ds, int port,
 	do {
 		if (rsp & ATC_SRCH_HIT) {
 			mt7530_fdb_read(priv, &_fdb);
-			if (_fdb.port_mask & BIT(port)) {
+			/* The ARL table is shared by fdb and mdb entries,
+			 * only report unicast addresses here.
+			 */
+			if (_fdb.port_mask & BIT(port) &&
+			    !is_multicast_ether_addr(_fdb.mac)) {
 				ret = cb(_fdb.mac, _fdb.vid, _fdb.noarp,
 					 data);
 				if (ret < 0)
-- 
2.43.0

