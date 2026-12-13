Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797190991;
	b=YqWN91LRwU37feTL2Qq0/gBy/vWqwsg692Dl5xC27Fhvl/3hU0QUyX6UH8TepYJGSF1U
	 rehUf5D73ZBsh0qlFetwlzn9nPabMi6t/f4zuoIxtkh2zob4v/4+24xNmsOUWg1LUu4db
	 tPzQpj/wteBup9q43k1t85+nYzL7HG35/q66tV2Zs/QI7/HworU4xi07Hb/1f1Oc7kulg
	 1WKENyyNKXh3d+iLt9Gw69tAs95ihBgPQVB9enTfpESLWbF/2QRGk2vIDJTUElIkkCwEB
	 reLQ80NCkCVbQ6rKd5BA6GaznOvRq9WRYGe00gJfWziWd7N/XnSGhtVNUgWrDalsbAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797190991;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LbYvE2gFOKkXtNRYK2qBLNULex0b5xumeLB+K2X0/J0=;
	b=V0L4iPUX/DQOfBvEFJaCD9HigPGvTc/8ivpFbqnCTW1GG/ktgYxR8uFpVNBtcJVThNr3
	 uAlXMluHSAExLAbCDsJnohEjS9cDqt4Ve949/mGWFixQvdO/ZcrOxdgR7NUM514+vyIzG
	 WQi4OcTZILUeyNGPcspOHU1eV74iL+TrKtO4FpKWIkfWVr8ug2evXL8PR6+sXl5/AThKZ
	 vMBViuNW4M2jxQGWbY5vAahp72FF/nSjR+46eLXaGeyV0dtt9aDuglk2iX/gSB3HS+Oyq
	 z77yIZ13WDHL/lRe2JqV3LymjXi2N4Amgy7LJQRqf1tyaxJL6jd/yahigQAhsyiHDgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W3SOqNIK;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BBC1606A32F
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 19:43:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BBC1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W3SOqNIK
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38699cf08dfso3924273eec.1
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 11:43:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797190990; x=1797795790; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LbYvE2gFOKkXtNRYK2qBLNULex0b5xumeLB+K2X0/J0=;
        b=W3SOqNIK2AqzGtOy3JDPav5MxrUx1ivJCo++75B/9YvGWd6i1r/bRGeodx5lz4NwcY
         AIz+E7harx992iRhDUvKzOHJ1yIaATj8E4ufRwtcsLYZt7yPsrIsybch7xzBsbpT1es5
         yj/2dXp1C+Mf7MGSllBVJNftth2ppDkjLr4R6BjMjArnUHgj6m2DHMEdccQrvsLkFqO4
         +E9cxjXN0ZxBy6Zm5divzjELasC7HRF0xGP80UtbmfcVBgJ5qHTNREZcYScbDXltwdq7
         IaQQlS7y64dBHMkb7wbDpxbth4V+OcZt+9W71My5IW3ZGxXkaqIhk+4jSX8zgmTToup1
         lOpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797190990; x=1797795790;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LbYvE2gFOKkXtNRYK2qBLNULex0b5xumeLB+K2X0/J0=;
        b=KewjmcAyXkoRgTjFMSEVegPfz8HUjzzgFCqyd5Gd3B8WK5VXWZ1L2uttRPs20qV1Ri
         LpRPsm3K4OPr55uMPuSYe7lQV5SWGC4u/BJX2Jc00fFVYbeyLm+b3WeQVBE7bDsX0is0
         o7YZVI/FG46STjAERt1RkVcEUklh464F6PPt/Nj0PiDi6xEf4vdyQvovG00OqcKE5Gxe
         yOhc6LZw++TFjf1NTK81kUOlvuXLJhd7L/ef5ypsOaWShLKdVCxx4JHfx6EfgOMobdz6
         nZvE6Ty8gBIyYP1COCWwotfcV9ax5UnzGqmhFbpstcvfgd160ZaHYpBdDRmaMwPCmWh4
         2YCw==
X-Forwarded-Encrypted: i=1; AL+hErHG/EN+bGTGGsZSfBscDk/G2eZVtuKlAFJXv3sfbcb2eahTy2WjnIF0SNSr6D0peE6NZDLAY8g=@vger.kernel.org
X-Gm-Message-State: AB4q+uEo/DfhD8EX2QlWLihMK1EC52zarrrDm4a92dp5eOgWwgDda55U
	n6SnzgyNOPVl7YdJ/gAsLPmK1WRtREYW4mn1avfAlwDq4SduOe3hxGgo
X-Gm-Gg: AZFdTZcXgG9a9C1OLbJqe0ep98Ct3ZtgnQ1EDK5+GNMWi1CBBFHnIujVc8FsVP7wIA6
	mDWCc6HkzPqRu0b0S2WWQguQuiEo+PeXoxnjVH1V8QZjzzemfK/1VCqPKKNo3xccljtc14uxFyf
	gSlZomL5boeDocW1ww7rs6miibrFNmF4zFmdcb4sOW0mgUroD0PG3v+yvWSrIZfQtGS+MJ3+d/9
	PVNhEmPI+oNzdHJakoB5D5DrjwbTB2mNAECR3QrFh1TPGT74maeHVxJeCbIzMPncds0pgH1gz3D
	laBLfxxFXqqZuMr2g0qjjoVk95nqhO8Gu4BUIoVd3BxWFUqfm7BscjP0+wX7hoRHo9BSVAASVPq
	g3sTvGDphImB2swkC1VTD6uHy/AIoF/NLZnRCJ8uUWYYH9RxUuMInpeIIUyUggqBFDAHfHYMqP1
	I3GmrbcB2fbqli7j6AQut9zqm3/3s3drdlQjR3h9IXttjvkYdhGElmU/lA3nsN6zTy0iJipI7S5
	nb9wpB1nC+yCm1qVvpWf7wUUSmGc6OAynmZsoGbNSHixR6DAv/VWf+n09c1GoHCguJKSYu1kEHJ
	tOo7Kx/sCxgB9kUa8EjZI8xXjyIn1lKIxDzBpjizKcUk9vY+6fevW4rfPFDv3KpTrnl3+Hn0NOG
	xgJF+c1/9ilB4NNx9nzwEDw==
X-Received: by 2002:a05:7300:6417:b0:386:3e56:d039 with SMTP id 5a478bee46e88-389fc90cbecmr5117138eec.9.1797190990143;
        Sun, 13 Dec 2026 11:43:10 -0800 (PST)
Received: from samniyama.tailbcd61.ts.net ([76.20.4.3])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76aad68sm19839283eec.12.2026.12.13.11.43.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:43:09 -0800 (PST)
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
	netdev@vger.kernel.org,
	Koral Ilgun <koral.ilgun@adtran.com>
Subject: [PATCH net 6/6] net: mscc: ocelot: clear the bridge of a port whose bridge join fails
Date: Sun, 13 Dec 2026 11:43:01 -0800
Message-ID: <20261213194301.3216915-7-koralilgun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213194301.3216915-1-koralilgun@gmail.com>
References: <20261213194301.3216915-1-koralilgun@gmail.com>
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

ocelot_port_bridge_join() sets the bridge and the bridge number of the
port and applies the forwarding masks before it calls
ocelot_add_vlan_unaware_pvid() for a VLAN-unaware bridge. That call can
fail with -ENOMEM when no other port is a member of the VID of the
bridge yet, or with -ETIMEDOUT when an access to the VLAN table does not
complete. The error then returns, but the port keeps the bridge and the
bridge number.

For an ocelot port, the error path of ocelot_netdevice_bridge_join()
only puts the bridge number. felix calls ocelot_port_bridge_join() from
felix_bridge_join(), and on the error dsa_port_bridge_join() rolls back
with dsa_port_bridge_destroy() only. It sends no
DSA_NOTIFIER_BRIDGE_LEAVE, so felix_bridge_leave() does not run. So
both keep the state, with these effects:

- ocelot_apply_bridge_fwd_mask() keeps the port in the forwarding
  domain of the bridge while its STP state is forwarding, so the switch
  forwards frames between that port and the ports of the bridge,
  although the port is not in the bridge. A felix port is in the
  forwarding state while it is up, from dsa_port_enable_rt(), and
  dsa_user_port_attr_set() ignores the STP states of a bridge port that
  DSA does not offload. An ocelot port is in the forwarding state after
  an earlier bridge leave, from ocelot_switchdev_unsync(). When the
  ocelot port or its LAG joins the bridge, the deferred STP states that
  new_nbp() queued for the new bridge port later take the port out of
  the domain. When the port joins a LAG that is already a bridge port,
  no such state follows.
- ocelot holds no reference on the bridge. After the bridge is deleted,
  ocelot_single_vlan_aware_bridge() reads freed memory in
  br_vlan_enabled() at the next bridge join or VLAN filtering change of
  an ocelot or felix port.
- For an ocelot port, ocelot_bridge_num_put() still finds the port in
  the bridge, so the bridge number stays in use.

On the error, clear the bridge and the bridge number of the port under
fwd_domain_lock, as ocelot_port_bridge_leave() does, and apply the
forwarding masks again. Before the failed call,
ocelot_port_bridge_join() changes no other state of the port. For felix,
a failed DSA bridge join then leaves the port standalone in ocelot, as
it is in DSA. For an ocelot port, ocelot_bridge_num_put() in the error
path of ocelot_netdevice_bridge_join() no longer finds the port, so it
frees the number when no other ocelot port uses the bridge.

Both statements above about the bridge number hold with "net: mscc:
ocelot: free the number of a bridge that no port uses". Without that
patch, ocelot_bridge_num_put() frees a number only when
ocelot_bridge_num_find() returns 0. The number of a failed join can then
stay in use, as the number of any bridge does when its last ocelot port
leaves. So this patch alone makes no case worse than before.

The Fixes tag names the commit that added the call of
ocelot_add_vlan_unaware_pvid() after the bridge is set. Before that
commit, ocelot_port_bridge_join() could not fail.

Found by an AI review of the source (a Claude review, and the Sashiko
review of v5 2/4 of the bridge series). Not triggered and not
reproduced. Compiled only (x86_64, W=1, sparse); no ocelot or felix
hardware. Claude Code wrote the change and this changelog under my
direction; I reviewed both.

Fixes: 54c319846086 ("net: mscc: ocelot: enforce FDB isolation when VLAN-unaware")
Signed-off-by: Koral Ilgun <koral.ilgun@adtran.com>
---
 drivers/net/ethernet/mscc/ocelot.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mscc/ocelot.c b/drivers/net/ethernet/mscc/ocelot.c
index 9dfddad1aaea..9be2441f6f4b 100644
--- a/drivers/net/ethernet/mscc/ocelot.c
+++ b/drivers/net/ethernet/mscc/ocelot.c
@@ -2250,7 +2250,19 @@ int ocelot_port_bridge_join(struct ocelot *ocelot, int port,
 	if (br_vlan_enabled(bridge))
 		return 0;
 
-	return ocelot_add_vlan_unaware_pvid(ocelot, port, bridge);
+	err = ocelot_add_vlan_unaware_pvid(ocelot, port, bridge);
+	if (err) {
+		mutex_lock(&ocelot->fwd_domain_lock);
+
+		ocelot_port->bridge = NULL;
+		ocelot_port->bridge_num = -1;
+
+		ocelot_apply_bridge_fwd_mask(ocelot, false);
+
+		mutex_unlock(&ocelot->fwd_domain_lock);
+	}
+
+	return err;
 }
 EXPORT_SYMBOL(ocelot_port_bridge_join);
 
-- 
2.43.0

