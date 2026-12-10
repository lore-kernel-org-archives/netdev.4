Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796864905;
	b=S7z01ZGuLr27pnSV7DXnSyJFr2p5d4ZUC4fZAjSbtY0W6BInzw7CvTwTlDIhwLs9aDFj
	 +JbUCvPVY9Wj7DJaEJs77xhFhLC00GROshz+oormOTY/9KvcFR9hFf+uPbQMWS4S0xu1C
	 g5r2Cbv28zv8rTA1w4fPJ7kELgHzCG3Sy9JADlusejk/Y+7kBGUPhlRUoQlgQoV/ZeKvG
	 HHbMMfA1I4MoxsD5JhUCgeVAJLIec0r9p6+RPk//TR+nsC8vJxCU/mszVSlLmJh9BaA/W
	 bz7Q6CmX0OunICQ3AHwv5iPSw9V3InJWvPAhlltKJjw1jBoX+IMgoin2whsKI+GaxFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796864905;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ugtTLmCalwHHBTBBeoK1eXL1q1HddA9cQrZElNamdvM=;
	b=HqTO6LOeMC3prhihZai+t5uBpvM0o4DO0y95EYza95UM9nOP0Jvijbo01Q+Wu04alkG3
	 Vx8m8wNtGsFN9mdETEaUxp52l4hZiPquqHqKS0PF2JY64Z4r6sZR3GrSC2QqE5Uva02nI
	 5zCdSb7/E5ojxiSUqYSWspatNfAWGwCxygwDlGuBPM6jycDDS0KvPo2+WVvDX0fQiKpRz
	 Df0bGdjqkt+VGePSUrGT4/ganZcHmrLixNa2bNDt9I8iSz8XqB5Ss4ysrge2nilorYjPw
	 XSdIIHcc1YEFDYlMwmoDoeNik8PJpiqJnb2uxNgPY3QVqWxmFBYqSUt4NHesdt2wYNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i02OE09k;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25507606A323
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 01:08:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25507606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i02OE09k
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-3869f03af6aso517236eec.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 17:08:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796864904; x=1797469704; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ugtTLmCalwHHBTBBeoK1eXL1q1HddA9cQrZElNamdvM=;
        b=i02OE09kwUio0xrYw1EbFgBi3RIJGs0Ytubei9qKQmN+sSt7I/EJLvSK2/LI7h40AY
         tCDCQzqEJ4MV7DFStYxeg9Ao2YIeIRYJndP54KoZhC8XVc/BvPeQa7+nieLn1LuscWcm
         tETaqg1zH5POrqtSUiAFj0MyX09nEZT96Ga90kDxUJbRxYZ/3H6lk9meKM2v6TlQUlca
         0HfDzgR6vp5JdE46WHIeunAE5viohwJw8xZ/quLSOall8sqItARgOyDITpB5qRkNz5z8
         ldSFk1D7J7QNVDamCxoRc8be5cSllaZ0dt4hemteZefy4UQNuSeIpIO7gHTTW9xf4A5m
         CWfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796864904; x=1797469704;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ugtTLmCalwHHBTBBeoK1eXL1q1HddA9cQrZElNamdvM=;
        b=D7VMDUgu/zJ6NpAD4J3ybpeVVFNEKydA+mPhNrS16EzVpSVpm61OOzo4L0HNlIx9aM
         VdK6yFK0GeuxDQrKW25TQdww/qm+D9IXG0OI9i3a/qRy1gJc/9SRul0LCoLCd9TCiAuz
         A8o+6hS9Z4PRImX2ZKeO7v42qmIFtrjubkVhlVRizs38aqeslquRGSe+A8x/bI1JXeuO
         OSrO/e6LonZvpcZTLn0PmrQxsabtGbTZScY9qV+6jHXkUM7u408CsvXUAnWpNi3+doqV
         lAAII4BiFNhLZwR5RbMm6hHS//lIoPlfLhTqxiD2yas01wRuvv2U/cJa8P4UV/ut+9Hf
         Pang==
X-Forwarded-Encrypted: i=1; AL+hErF0OccZ9a26j/cZKgXnQPaymuYMht1UJhLIA+8Itu62kG7KE4jhjiJwCPr6mt0qX9LBJSsZp3I=@vger.kernel.org
X-Gm-Message-State: AB4q+uF54DG9qL6WMFFbjlVmqgry8GI+q0OlP6NGH0QtIOUyCOg+wbCz
	6WEsGpg+Rew/mDJYDkngjTGDepGbcMPyPGxsw13WYoZYoz71Pi0BZfWz
X-Gm-Gg: AZFdTZfQwct37zmDfeBGQm5B4aGLnT+muWyPAt8mlDaLqnVw7xWO6Q5F2xWSMPtDfKx
	x9sAaVVdaCNx/salRS2MUIucbfBpG0yhZEx5JB6VmXPMVJMBAdZjrc5ieXJ5grhN+s9lDJSo7oL
	gab9kQzeqbgJkGYXD7WMnpYV6qkrzAtEcOVfKkdGidBM6gi0CwvPDNbX4WWH49r3vJ0enkd7MC0
	HtJrepMAmsobVSs613G444KAEvvsF0kvwFvIVCMLi+Dg6qMeC37Q0qFjoeQtLKdvwzvToL1Q27a
	CD12LLMS8pmuzziW380XsKvDY9x2l9Z59JouD0WqefMuUHr0gDLmGiPipGKCvhugDfDYqkXgMTq
	NqHFJnLDP/ls0sArxM8A+KZ50npdGCS3LfpRo91Sfn/FcGM927YTOjivBLwTfkAY9yOZIEsMTdD
	2F5Ga9HAYZZISCgEeDr3zYthpqhRzTtvSbUOu9uuNTWnju2HuUxlyDfC5DcHK320vVEI3C7q8oO
	qcMjRBU/m33qHIxv4jwlKuJ3y5b6CcOqIzQV4oMyAFO2CxUtkFaaqi11SUVM5sThnY/7oQSciXK
	RCatihYcEoQhWE2O4WpFNB4PEDQDLESx+ijdvqsx6dwG21+HCjY5wpZfufeA1/0clI+HkhY2m5t
	XAy7GlkJGBIYOupWWJeGR9/E=
X-Received: by 2002:a05:7301:3d0d:b0:383:9f52:e54d with SMTP id 5a478bee46e88-389ccaf5fd7mr1679182eec.8.1796864903912;
        Wed, 09 Dec 2026 17:08:23 -0800 (PST)
Received: from samniyama.tailbcd61.ts.net ([76.20.4.3])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef23c2fsm13693822eec.7.2026.12.09.17.08.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 17:08:23 -0800 (PST)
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
Subject: [PATCH net v4 1/4] rocker: fail the bridge join when the offload fails
Date: Wed,  9 Dec 2026 17:08:12 -0800
Message-ID: <20261210010815.1596371-2-koralilgun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210010815.1596371-1-koralilgun@gmail.com>
References: <20261210010815.1596371-1-koralilgun@gmail.com>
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
offload fails: give the port its own internal VLAN and untagged VLAN
again, and clear bridge_dev. Return the error of a bridge join from
rocker_netdevice_event() with notifier_from_errno(), so that
__netdev_upper_dev_link() rolls back the link and br_add_if() fails.
That rollback sends no event for the unlink, so rocker must undo its own
state before it returns the error. A failure of the first
ofdpa_port_vlan_del() in ofdpa_port_bridge_join() now also fails the
join; that path has no undo, as before. The undo does not check the
errors of its own calls, because it already returns the error of the
join.

The undo alone does not leave a working port. br_add_if() calls
new_nbp() before it links the port, and new_nbp() sets the port state to
BLOCKING and then DISABLED with SWITCHDEV_F_DEFER. del_nbp() runs
switchdev_deferred_process() before the unlink, but the error path of
br_add_if() does not, so both states reach rocker after the undo.
ofdpa_port_attr_stp_state_set() applies them to the port that is no
longer bridged, and the standalone port loses the ACL flows that pass
ARP and link-local frames to the CPU. The deferred ageing time from
br_init_port() reaches rocker too, and it sets the ageing time of the
port, as each join does. Make ofdpa_port_attr_stp_state_set() ignore an
STP state for a port that is not bridged. DSA has the same check:
dsa_user_port_attr_set() returns -EOPNOTSUPP when
dsa_port_offloads_bridge_port() is false. rocker returns 0, and in both
cases the change is skipped without a message.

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

