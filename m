Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797037312;
	b=X+5tbg8AJUK+su+2ngsE1YsPFdK5aOdyi/asM7hFJNtBl9MPbSDUfcGLtkqxFYLVodCu
	 hvN47GsRCewTkg1iuXClBVT6blM6kcvgcNoBNgTdZHNVOQ+mlit0KXUSInc3plFfKfx+z
	 CdVbJdyNLJuKJqeppThgOVq6terUZp+VHSqG6WZgWs9HSXoFsK1aBBGMgTkCUgWweSgYl
	 2IpW4wdN3Rf0o25ajhfTJHVZbO5gPqSJC7zhN21apdoNEgmxVInMKW5EvF0aOpdKW2EY6
	 q/Ohto29WPeUaS/LYO9chOn52MiCIx9cDJkCAS2PthwLkFsbPtuljdSJmQ3b3UC1Zyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037312;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lOa8mEHVn1DhQK42hq1y58dgWMuLCiLt6Dxf1k1vl6A=;
	b=UDl+a62MEIHoS+wgFMhELbDu83Y93KZtZsTpCJfEs6Qe7WHFZLh9YRPZzHaS1QIKMNWn
	 79a0Nlzfo44y4lF1YCPZSOT+ERRe0Zf1BtMF3Ub6Kx6kGs/BM+XPJ6ZiK0PnEQELO1veX
	 Tumz0gwcwsvOcgpTLvaX5COhhqjfjP/1EBDflHq6pZdV9HBSvhj6lij4eCpEBmJqWXQkx
	 dcp4xvyQqVlYteLCCHthx3mgrRNXKqcsjZWzYX2YdS1btgpH9BAG3T2V6xIsXEFxWOoSk
	 llXJTk55Ze68cm42V/RJuHg9wUlICcyPlQeJu8T5fICgVLx8+icK+RuKozdbEsDtxEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=maEwv518;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FFED606A31A
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 01:01:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FFED606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=maEwv518
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3874cf36e63so2225141eec.0
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 17:01:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797037311; x=1797642111; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lOa8mEHVn1DhQK42hq1y58dgWMuLCiLt6Dxf1k1vl6A=;
        b=maEwv518EDf+ZaJOX0dnI1moAcpX5an4GPn4hOvGMzIPDRgxh5Ixo+h4XYdrX63oWc
         wSOxaSTWrj2MT/5dMfH2AIRbm/GFfVVvz9fDV9/UUbEEHyjBxMWjGGH+MlqIPrAEEhps
         cz0MsgROGWvBwnmVsLtZ6n/b1AFR8xfN+o4YY8p1UKYr+et9y53ZGfxF0kKzbYKfhwpO
         eoaoAIlZ/ePk05c28GxArgBC29zF+g+I0R8QN7n+CEm1xTc0v4W0FmobLdMc5WdJdRaU
         eCUCB3I/yT7FUk+JvyPDQG8zcIlajUASX7jEeKa0he82hJ5DSCA1ireGgfM+/6UwXgrC
         MQJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797037311; x=1797642111;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lOa8mEHVn1DhQK42hq1y58dgWMuLCiLt6Dxf1k1vl6A=;
        b=JL/JkVqG9i+53l504DeY6VU3RyVBR4KqzyU8+T831Yg2SfB0fzXCB6r3UMxjADO5QC
         fwwlxEzdW5YXEEh0ijWcX+Vf3YdKgFzcStmnU9auMaGYF23GPmVs8J8F1CWULzNjwHAw
         ptIOMAm/UcwD020Lvk3ZC+2M+UGNTx0J8x2LGKdEmla0t/o0tSxr73bJtdpQ139n4pm5
         k5DjtLAR1U0ogyBDiIXyqfPa0hhvnK6HWDQo0L6qlNloAt7fh9dywV9tCMjNRPOSeXyr
         zORXLnTtJACbuZf14qhJPrpOrG8xy66xlYgKonQ4VSt+Px+uWrKgw1xzNDvYGRbvASxT
         xy/g==
X-Forwarded-Encrypted: i=1; AL+hErHSA2jQMc8HghSE/FU2u5X15lnVj46NOWeHMMEBAUBRqKG/2T2X178WhrnD9g2WcB+QXDEDXjQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHIOJV+J1H+F5RaqZRZUsJXYCrsminzZDsVH17vYiKMOzsikVON
	oSIGsVqq3RJZ1JJkCjewWc4r5lMrB/h9fdxT3nQwGTmzHFTN/Bqfwtp7
X-Gm-Gg: AZFdTZfoofQvfImQBnY+kvLJ8cFfGsIJQgwvUf2MoRznPiY3hR0LQtnR66cHb+Z6qU/
	V/OoknVicjjB6NaTEzStys3HimyA8oRrgEnV0PPyyVW6bmvAszWUVt8lsY6oDpwKIkIJDIKAjne
	JKiexH4umxpKcgzQCGC6CktD5V6S3tDubAXWk7rMBzOa9fUe2wqKLMnqfNrjyxJb7cywtjTOUVH
	8EnnW99gY9TbwkdYm9VGe3OhHu18TiqGQ+y+2n0epK2L7HLVwmKPS+u62ehRUH4LkEbcCqKaUpA
	JvfN24KZxZXX1E93SuXj/slrQgctxharEOM5n8/plLt/R7JOwb2RBPK4Pj3ROjl6bP4BgLnOiSh
	DjLgDKZqqyzmg8vlhQa1jPmomdu9tHZCQYiCtEfjP9mJy3NuHB5vyFn6xmEGrnMyVAUL1zdZsJl
	75Elc0D+nugknrh0RfXtOeszrzOuBTAbn9AeFle8GGo+kH6gD3S5SdD+pd2WsVBq5qi1Or2dO05
	fcFhzOp2plSuIUsMXXEENg56YMaECiZ5c5EScR2b0MAzRaSzLLXCZFdO2CrTaFkU+zcF1P3LvyF
	/zNGTVDyXL5NZaB4y5QrqlVNmbdb5ZB13s4MGkVrNqiug0/knzFxPVIHjsvapJfmhh++gazxLdU
	uxwZWGf5jS00XMAlDsCxpEI8=
X-Received: by 2002:a05:7301:3c0b:b0:386:bc40:1508 with SMTP id 5a478bee46e88-389e36212a7mr3934340eec.14.1797037310945;
        Fri, 11 Dec 2026 17:01:50 -0800 (PST)
Received: from samniyama.tailbcd61.ts.net ([76.20.4.3])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758ec66sm940398eec.8.2026.12.11.17.01.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 17:01:50 -0800 (PST)
From: Koral Ilgun <koralilgun@gmail.com>
To: Jiri Pirko <jiri@resnulli.us>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Ioana Ciornei <ioana.ciornei@nxp.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Daniel Machon <daniel.machon@microchip.com>,
	UNGLinuxDriver@microchip.com,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	bridge@lists.linux.dev,
	netdev@vger.kernel.org,
	Koral Ilgun <koral.ilgun@adtran.com>
Subject: [PATCH net v5 1/4] rocker: fail the bridge join when the offload fails
Date: Fri, 11 Dec 2026 17:01:39 -0800
Message-ID: <20261212010142.3570196-2-koralilgun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212010142.3570196-1-koralilgun@gmail.com>
References: <20261212010142.3570196-1-koralilgun@gmail.com>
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

ofdpa_port_bridge_join() sets bridge_dev, moves the port to the internal
VLAN of the bridge, adds the untagged VLAN again and then calls
switchdev_bridge_port_offload(). When ofdpa_port_vlan_add() or the
offload fails, it returns the error and undoes nothing.
rocker_netdevice_event() only logs the error and returns NOTIFY_DONE,
so br_add_if() keeps the port in the bridge.

At the leave, ofdpa_port_bridge_leave() calls
switchdev_bridge_port_unoffload() for an offload that did not happen.
When ofdpa_port_vlan_add() failed, the bridge never counted an offload
of the port, and nbp_switchdev_del() hits WARN_ON(!p->offload_count).
When the offload failed with -EBUSY because all hwdoms are busy,
nbp_switchdev_add() keeps offload_count 1 today, so the leave is
balanced. A later patch of this series, which counts an offload only
after its hwdom is set, fixes that count, and the leave then hits the
same WARN_ON().

Undo the join in ofdpa_port_bridge_join() when the VLAN add or the
offload fails: give the port an internal VLAN of its own and the
untagged VLAN again, and clear bridge_dev. Return the error of a bridge
join from rocker_netdevice_event() with notifier_from_errno(), so that
__netdev_upper_dev_link() rolls back the link and br_add_if() fails.
That rollback sends no event for the unlink, so rocker must undo its own
state before it returns the error. A failure of the first
ofdpa_port_vlan_del() in ofdpa_port_bridge_join() now also fails the
join; that path has no undo, as before. The undo does not check the
errors of its own calls, because it already returns the error of the
join. The undo gets the internal VLAN ID of the port in the same way as
ofdpa_port_bridge_leave(). So, as after each leave, the port can get
another ID than before the join, and it gets ID 0 when the allocation of
the table entry fails.

The undo alone does not leave a working port. br_add_if() calls
new_nbp() before it links the port, and new_nbp() sets the port state to
BLOCKING and then DISABLED with SWITCHDEV_F_DEFER. del_nbp() runs
switchdev_deferred_process() before the unlink, but the error path of
br_add_if() does not, so both states reach rocker after the undo.
ofdpa_port_attr_stp_state_set() applies them to the port that is no
longer bridged, and the standalone port loses the ACL flows that pass
ARP and link-local frames to the CPU. The deferred ageing time from
br_init_port() reaches rocker too.
ofdpa_port_attr_bridge_ageing_time_set() sets the ageing time of the
port, lowers the ageing time of the switch to that value when it is
smaller, and runs the FDB cleanup at once. A join and a leave that
succeed leave the same values, because the leave restores neither ageing
time, so this patch does not change that handler. Make
ofdpa_port_attr_stp_state_set() ignore an STP state for a port that is
not bridged. DSA has the same check: dsa_user_port_attr_set() returns
-EOPNOTSUPP when dsa_port_offloads_bridge_port() is false. rocker
returns 0, and in both cases the change is skipped without a message.

Keep the OVS case as it is. ofdpa_port_ovs_changed() sets bridge_dev
before the calls that can fail and does not undo it, so a returned
error would leave bridge_dev at a master that the port did not join.

rocker logged and dropped a join error already before the commit in
the Fixes tag. That commit put in the offload and unoffload calls, and
with them the WARN_ON() at the leave.

Tested in QEMU (TCG) with a rocker device of one port, sw1p1, cabled
through a QEMU hub to a virtio NIC in another network namespace. A
local knob made nbp_switchdev_hwdom_set() return -EBUSY as if all
hwdoms were busy:

  ip link add br1 type bridge
  ip link set sw1p1 master br1    # knob on
  ip link set sw1p1 nomaster

With the count patch but without this one, the join succeeds, rocker
logs "failed to reflect master linked (err -16)", and the leave hits the
WARN_ON() in nbp_switchdev_del(). With this patch, the join fails with
EBUSY, sw1p1 is not a port of br1, and the leave gives no WARN. Then a
ping from sw1p1 as a standalone port to the virtio NIC passes 5 of 5,
and sw1p1 joins br1 with the knob off, passes a ping through br1 and
leaves without a WARN. Each kernel ran the test in three boots. Without
the change to ofdpa_port_attr_stp_state_set(), the standalone ping lost
5 of 5 in each boot, and a dump of the QEMU rocker tables showed that
the ARP and link-local ACL flows were gone.

The failures of the first ofdpa_port_vlan_del() and of
ofdpa_port_vlan_add(), and the OVS case, come from a read of the
source. No kernel selftest ran.

The Sashiko AI review of v2 of this series pointed out that the count
patch makes the WARN_ON() reachable on rocker and that no patch of the
series fixed it. Claude Code found the WARN_ON() after a failed
ofdpa_port_vlan_add() in a read of the source.

This patch was prepared with Claude Code (Anthropic). It wrote the
code change, this changelog and the reproducer, and ran the tests in
the VM, under my direction; a separate model instance reviewed the
patch. I reviewed the result and checked the test output.

Fixes: 2f5dc00f7a3e ("net: bridge: switchdev: let drivers inform which bridge ports are offloaded")
Signed-off-by: Koral Ilgun <koral.ilgun@adtran.com>
---
 drivers/net/ethernet/rocker/rocker_main.c  |  8 +++++++-
 drivers/net/ethernet/rocker/rocker_ofdpa.c | 24 +++++++++++++++++++---
 2 files changed, 28 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/rocker/rocker_main.c b/drivers/net/ethernet/rocker/rocker_main.c
index 0fcd65fc0af7..e721b68625c6 100644
--- a/drivers/net/ethernet/rocker/rocker_main.c
+++ b/drivers/net/ethernet/rocker/rocker_main.c
@@ -3101,9 +3101,15 @@ static int rocker_netdevice_event(struct notifier_block *unused,
 			err = rocker_world_port_master_linked(rocker_port,
 							      info->upper_dev,
 							      extack);
-			if (err)
+			if (err) {
 				netdev_warn(dev, "failed to reflect master linked (err %d)\n",
 					    err);
+				/* Only the bridge join undoes its own state
+				 * on an error.
+				 */
+				if (netif_is_bridge_master(info->upper_dev))
+					return notifier_from_errno(err);
+			}
 		} else {
 			err = rocker_world_port_master_unlinked(rocker_port,
 								info->upper_dev);
diff --git a/drivers/net/ethernet/rocker/rocker_ofdpa.c b/drivers/net/ethernet/rocker/rocker_ofdpa.c
index 1e0558bd78c3..4d59ad76dd17 100644
--- a/drivers/net/ethernet/rocker/rocker_ofdpa.c
+++ b/drivers/net/ethernet/rocker/rocker_ofdpa.c
@@ -2471,6 +2471,9 @@ static int ofdpa_port_attr_stp_state_set(struct rocker_port *rocker_port,
 {
 	struct ofdpa_port *ofdpa_port = rocker_port->wpriv;
 
+	if (!ofdpa_port_is_bridged(ofdpa_port))
+		return 0;
+
 	return ofdpa_port_stp_update(ofdpa_port, 0, state);
 }
 
@@ -2583,10 +2586,25 @@ static int ofdpa_port_bridge_join(struct ofdpa_port *ofdpa_port,
 
 	err = ofdpa_port_vlan_add(ofdpa_port, OFDPA_UNTAGGED_VID, 0);
 	if (err)
-		return err;
+		goto err_vlan_add;
+
+	err = switchdev_bridge_port_offload(dev, dev, NULL, NULL, NULL,
+					    false, extack);
+	if (err)
+		goto err_bridge_port_offload;
+
+	return 0;
 
-	return switchdev_bridge_port_offload(dev, dev, NULL, NULL, NULL,
-					     false, extack);
+err_bridge_port_offload:
+	ofdpa_port_vlan_del(ofdpa_port, OFDPA_UNTAGGED_VID, 0);
+err_vlan_add:
+	ofdpa_port_internal_vlan_id_put(ofdpa_port, bridge->ifindex);
+	ofdpa_port->internal_vlan_id =
+		ofdpa_port_internal_vlan_id_get(ofdpa_port,
+						ofdpa_port->dev->ifindex);
+	ofdpa_port->bridge_dev = NULL;
+	ofdpa_port_vlan_add(ofdpa_port, OFDPA_UNTAGGED_VID, 0);
+	return err;
 }
 
 static int ofdpa_port_bridge_leave(struct ofdpa_port *ofdpa_port)
-- 
2.43.0

