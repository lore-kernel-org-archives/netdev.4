Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798343171;
	b=bzCZ3HuyIRSvk44wocQ4MAeadDY5SFu0kV7V9k6mpcJUnj9K9wJzMu7P8PNDk53piuXt
	 o6baJJ3B77zmAt9O9ireLGKMB0FIlaGemyGc+cw+6SnhcjILYDWBwo2RMi+mff9PH2qNu
	 WU7krItfXSWNSVhA9w+22yW8m6iXcjaQE5fPHgDgBKVtBOxeqs4IkkC1z/lfJyrD+qMe3
	 MKZDdQrRns6PuajyehthN/nlTiaB7YT277TzvjksMJAsH3bcpAJKlKEf9DzFU+fByt9i5
	 QFruHAlkvONkSbyFiEL5AIWMKeNng2uAtyLQ6Vm5NfMlkhbfRmti8NAUuksgPVSKRPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798343171;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TW/wcCeNMI4oM0/VORS3yYwoqYxlel2a+rFTj7c2ANM=;
	b=dKmub+cptmkwXLZk5LSo5sn7JCvoFuj8pdLgsZDQzjCKQjbtRrjapmH4Q1e0EHgVDooU
	 DmnTKEN6gBW7/KXLpD+YaRyBf9B583hA/JGdkFvnr28dPagCzuY8jeOGZ1Q5aQFErmvBe
	 O16D2S+j9o/2w2vveBx9BX2sg8uz4oQmvTz/efjoBjOtv35njry8zUVqYR/2kLa/JBZjl
	 a6bfTzGXp5Gfl4v6qOz+7wzN9TXQCzrt/xKs6SxYe857T2lTs2Mf+Y9jQYkXlO3x/P2io
	 ptdMe6FRlJmgalK61XoCuGd8bS5iHgL0lyFGdpFXeF1TibAOK2sND40V8sQWblXSDpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=julfqV7G;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D1D9606A333
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 03:46:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D1D9606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=julfqV7G
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38acbc73b74so4346652eec.0
        for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 19:46:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798343171; x=1798947971; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TW/wcCeNMI4oM0/VORS3yYwoqYxlel2a+rFTj7c2ANM=;
        b=julfqV7GTHOVbnNpjXMVsLESkQ8UQJwFBDgpwcDBPsWqRm/vQPJtXoFX5cRBeYubXP
         xnvn6X5gA0+13MvFjKJD2lfWuk+UHyRvM27dYvm8BySlSxwgaUFFwFNtZT1G9DUfT+wR
         rQMKXioCCCHHff0ibPXXzCHyqcmHvKkkYLtI9GofEQxIYMdHziuTxjqHVTV/5d7GQyBI
         bRVi4aODlu1oygwgp8KYRmRsA2pI5QrmQdLYmuM67cMtg7Zr+tTbJUa9LTC3sZXO+aCc
         rTxKQjlhV/nChM1v5LKNHDht/e3HJVQSDFK5PiKaJ00ZYqBYOrUhW1GKYLzEQ3N/+JK/
         2bUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798343171; x=1798947971;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TW/wcCeNMI4oM0/VORS3yYwoqYxlel2a+rFTj7c2ANM=;
        b=2iAM2EegpuAaVMxZX5gbh8ZrF4dJPuz4WpfdwBgD3oAp7WInb4xm0lL0VCFWaSmQyg
         asMw9pM/ssY/35xkvE812gr4oCV4TlVO7BX3zvPT+DhcImWuuq04mIfVV1rDEJrKuHn+
         mAlAkTE8l92eOwz/uuVvWzn3LDiwxSdhh/j19jxohn+iannub3MV7RSwAfrOYIlJpYxA
         la+QGwSHZotMeo3VZGe1f6VO8d5bqj9N/J8QDCRjD6urhuBMp9sqKG5FBBjKxR8YeX8u
         ylzQOZmMaw3h8dBEM120cRLYkSgigLaLcnplX7bMMm5+fnzkSWoYiuXAoFIQziXh3dkc
         aG1w==
X-Forwarded-Encrypted: i=1; AL+hErFF+ghnblU6Li8kqmT0Ki4J4M3doFpio6AKmC92N4u2itCK0QnC1a+COZ3HOqGQ4MsftY4Hqqo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQ/HVxWa0S8HoPdX6tjwURZ7uPvSTJ8R36/66DZHQxpnFyvwX2
	ONY8B/KqXWp2+haItialqsbtNAnrfEzUnDleU90kaC9hGtE50iry/0tO
X-Gm-Gg: AZFdTZc9M5EOhe/L2/8ekaFs06USMJklIytqnSTH5msymGYvi9sK8nOhlyHHwBWnfP4
	j11v0szHC63cu5WTgXzvAaY1+XmM68UNDX8UENyhQW2CUp48ABxZOUMu/0bGHDScFcaO4j/Sstz
	HB3/bzS20eHAy7ePaJdGX/P+tmF7g+uJZYQ+/F4i5uX8stO2su+kIPniIOW56sW5Vum0x45TA4i
	Urs0YOiH+dVkhIZXNhEvnjdCMTrJui0BN86hgQF5Wy+7reBgif+fImntCzYKC7t1vnLzkF84WmT
	Bdr9tG8ZkiEGuouu1oWC3tv6WlneBO4Vllg63KqsIegNqMYtV3ip0mM6vOYq9WM0P3rwpBZXuuW
	ySpOho+bZB61ovyldr3v4VxSTqaSAyma5C15crX2bibLAMZCLp1uwuwwqoPsKlEwV3QqP/5Og8z
	TOdOFgBGSGxhEL4vPrysuc2xXEI1uopNmjrhqist8a5TP2no5u/LdGImTiGQfELT1BkkOlqA7Zd
	0bmFiL4/Oh75cCSI9e+GR45M/MzIrCC0z/atbOTAus+lJPP+qxYR223U3GMbQB8fWcK6Nwx7/Qk
	z4TjEeJFLhcBVOceSt+QDh1Gl2exr6VAh1zSC/OCXOWVhSvzlp5G58QXdNm/aN4BR9IsnNMsEZI
	3KuV9VNefxeXXF/j6nprAdQ==
X-Received: by 2002:a05:7300:7b8a:b0:386:9e9c:867 with SMTP id 5a478bee46e88-38b2795e64dmr27517228eec.10.1798343170562;
        Sat, 26 Dec 2026 19:46:10 -0800 (PST)
Received: from samniyama.tailbcd61.ts.net ([76.20.4.3])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3ca39f9asm11720626eec.19.2026.12.26.19.46.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 19:46:10 -0800 (PST)
From: Koral Ilgun <koralilgun@gmail.com>
To: Vladimir Oltean <vladimir.oltean@nxp.com>,
	UNGLinuxDriver@microchip.com,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Ioana Ciornei <ioana.ciornei@nxp.com>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	netdev@vger.kernel.org,
	Koral Ilgun <koral.ilgun@adtran.com>
Subject: [PATCH net v2 6/8] net: mscc: ocelot: leave the bridge if VLAN filtering stays on
Date: Sat, 26 Dec 2026 19:45:51 -0800
Message-ID: <20261227034553.633508-7-koralilgun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261227034553.633508-1-koralilgun@gmail.com>
References: <20261227034553.633508-1-koralilgun@gmail.com>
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

From: Koral Ilgun <koral.ilgun@adtran.com>

ocelot_switchdev_unsync() returns before it clears the bridge port flags
and sets the STP state when ocelot_port_vlan_filtering() fails, and
ocelot_netdevice_bridge_leave() then returns before
ocelot_port_bridge_leave() and ocelot_bridge_num_put(). No caller can
act on the error: __netdev_upper_dev_unlink() ignores the result of the
notifiers, and the unlink of a LAG and ocelot_netdevice_lag_join_undo()
ignore the result of the leave. So the port keeps its bridge pointer,
its bridge number and its place in the forwarding domain of the bridge.
After the bridge is deleted, ocelot_xmit_get_vlan_info() on TX and
ocelot_single_vlan_aware_bridge() read freed memory.

A user can make ocelot_port_vlan_filtering() fail: it returns -EBUSY
while a "tc ... action vlan modify" rule exists on the port, so the
leave fails for a port of a VLAN-aware bridge with such a rule, alone or
in a LAG. It can also fail with -ENOMEM or -ETIMEDOUT when it updates
the VLAN table.

Log the error and finish the leave: clear the bridge port flags, set the
STP state to forwarding, and run ocelot_port_bridge_leave() and
ocelot_bridge_num_put(). These steps do not need the VLAN filtering
change, and ocelot_port_bridge_leave() clears the bridge pointer and the
bridge number of the port. felix, the DSA driver that uses the same
switch library, already does so: dsa_port_bridge_leave() lets the port
leave the bridge, and dsa_port_reset_vlan_filtering() only logs its
error.

A user sees that the port leaves the bridge, and the kernel logs "Failed
to disable VLAN filtering" with the error. The port stays VLAN-aware.
While the rule exists, no bridge join of the port works, because
ocelot_port_vlan_filtering() returns -EBUSY for any requested state.
After the rule is deleted, a join to a bridge without a default PVID
ends the state. A join to a bridge with a default PVID fails as well,
because the VLAN replay of the join makes ocelot_port_set_pvid() add the
VLAN reclassify filter of the driver, which ocelot_port_vlan_filtering()
counts as a vlan modify rule; the separate patch "net: mscc: ocelot:
allow a VLAN filtering change on a port with a PVID" fixes that. This
follows from the source and was not checked on hardware.

With no PVID, ocelot_port_set_pvid() sets the drop bits of a VLAN-aware
port, so the port drops priority-tagged and 802.1ad-tagged frames. It
classifies an 802.1Q-tagged frame to its VID, and the VLAN ingress
filter drops the frame unless the port is a member of that VLAN, for
example through a VLAN upper. Untagged frames still reach the CPU in
VID 0, of which every port is a member.

On egress, ocelot_port_manage_port_tag() selects OCELOT_PORT_TAG_TRUNK,
"all VLANs are egress-tagged", and ocelot_xmit_get_vlan_info() gives
VID 0 for a port without a bridge, so frames that the host sends on the
port probably leave with a VID 0 tag. This was not checked on hardware.

Discovered by an AI code review agent: the Sashiko review of v1 of this
series. Not triggered and not reproduced. Compiled only (x86_64, W=1,
sparse); no ocelot hardware. Claude Code wrote the change and this
changelog under my direction; I reviewed both.

Fixes: e4bd44e89dcf ("net: ocelot: replay switchdev events when joining bridge")
Signed-off-by: Koral Ilgun <koral.ilgun@adtran.com>
---
 drivers/net/ethernet/mscc/ocelot_net.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/mscc/ocelot_net.c b/drivers/net/ethernet/mscc/ocelot_net.c
index ff839a93b722..10f6956ee6f2 100644
--- a/drivers/net/ethernet/mscc/ocelot_net.c
+++ b/drivers/net/ethernet/mscc/ocelot_net.c
@@ -1339,14 +1339,12 @@ static int ocelot_switchdev_unsync(struct ocelot *ocelot, int port)
 	int err;
 
 	err = ocelot_port_vlan_filtering(ocelot, port, false, NULL);
-	if (err)
-		return err;
 
 	ocelot_clear_brport_flags(ocelot, port);
 
 	ocelot_bridge_stp_state_set(ocelot, port, BR_STATE_FORWARDING);
 
-	return 0;
+	return err;
 }
 
 static int ocelot_bridge_num_get(struct ocelot *ocelot,
@@ -1441,7 +1439,8 @@ static int ocelot_netdevice_bridge_leave(struct net_device *dev,
 
 	err = ocelot_switchdev_unsync(ocelot, port);
 	if (err)
-		return err;
+		netdev_err(dev, "Failed to disable VLAN filtering: %pe\n",
+			   ERR_PTR(err));
 
 	ocelot_port_bridge_leave(ocelot, port, bridge);
 	ocelot_bridge_num_put(ocelot, bridge, bridge_num);
-- 
2.43.0

