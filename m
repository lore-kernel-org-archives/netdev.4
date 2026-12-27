Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798356298;
	b=Op6h7pX4DBJyT00eu4tEOdszvTHdEhaq98cKLtAlZdb8gNy31dmX4HNzDDKGLFPgPEOK
	 /V54nDItFPTfCEUfw2QCuPZ2WTm4NBUrYN/eEg6tLK9vt4LMSLAN0XB8va4HyzvfdxW3c
	 XoPz6Yi0253QM3i4ljqhh8qcPXI/V7BMz2loWyRRCcojpk5xCGJQHKy9dX7CnhZZdFV59
	 IwJ4T22J9uae2TSsTDwpajrLVZ3F4W+bAu6Qwlu1Jmsb6n/kPegcfCgPdA368eSc1l6DG
	 Ag7Nzi3mHTrxnbSyYS8fqM5eS9qHvPEsf/5rP/YKQiLVoaJe8HJuGtUlzhmJnI+N7cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798356298;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=XloQHNdthTVgytDsBNb43MoxizSZwCYRCvAGbybXUlY=;
	b=KFg29w3rqF7sn7IbVVyHudYJDN8/Dh+rdqyKEPnc+WbMD1IUd6U6uKaT0zYi5d12gJnv
	 Hsawpvnyvj06+N9RdQrlTcN112N4pHy9IStNU/wh5tD7houj6xd2dM/pu7xhmSH31FTKM
	 hnTnjyh8O1PPxEINHmQcGb1ld7+u9tQgMl5FsuP7VjgLUe28xo3aWj3HAVVXB4mk34jWA
	 R5QweOFP6RlVuYR3Ya9KBVyrLysWILVtFe+NqXUleFgPF5DgEIlytd0xsPfHqIYLIGZ7G
	 4cIgYR7WVgIwhQC/IqRP4ajjO/zUCAe89iog4t0CSbHpsGAML0rSo1QhAoTEj/DZ3zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jaeyeong.cc;
	spf=pass smtp.mailfrom=jaeyeong.cc;
	dkim=pass header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b="E/mEvV4I";
	arc=none smtp.remote-ip=185.70.43.99
Received: from mail-4399.protonmail.ch (mail-4399.protonmail.ch [185.70.43.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E86A606A31A
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 07:24:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E86A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=E/mEvV4I
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaeyeong.cc;
	s=protonmail2; t=1798356295; x=1798615495;
	bh=XloQHNdthTVgytDsBNb43MoxizSZwCYRCvAGbybXUlY=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=E/mEvV4Io2gvsJ7HthBS6NdO3GEwYQLaaAheVeOCwq4PjZe1MU83XT94y9NDRjtFf
	 DVV207Mz10sqgbZSryPV2DCFUPHfuzaNF6MGYQ0Ol8fkUaED6UqFX7b9aoJt9xLZm3
	 saFwd529/9M2KZudi7iz75EEvmDP2PWPzzAGS4hJu8njoz06H1CbMnVAfQus5RYQtI
	 cCUuw1Jsvh88ZjkwlHrsxW3ANbOPfkaioN247qYS65SaqCsgZYKg4BCjAvZPyhB1Bf
	 qYsr5pkDuJp9z0Nh9qovhrKaxgdTZ6qFI7tscThv49CgRHUtY5wKzNTmnxjpg9H5qj
	 LMOWZGJhSmlwA==
Date: Sun, 27 Dec 2026 07:24:51 +0000
To: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org
From: Jaeyeong Lee <lee@jaeyeong.cc>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>, Przemek Kitszel <przemyslaw.kitszel@intel.com>, Jacob Keller <jacob.e.keller@intel.com>, Alexander Lobakin <aleksander.lobakin@intel.com>, Maciej Fijalkowski <maciej.fijalkowski@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net] ice: identify the eswitch bridge by its net_device
Message-ID: <20261227.bug111.29bea53652b66aca@jaeyeong.cc>
Feedback-ID: 177356447:user:proton
X-Pm-Message-ID: e06d6506b40bd1e238c9ca5ef0d8dad802c55e69
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

The eswitch bridge code stores the bridge ifindex and uses it to enforce
the one-bridge-per-eswitch restriction. Interface indices are local to
a network namespace. Two distinct bridges in different namespaces can
therefore pass this check if their indices match, allowing their ports
to share one driver bridge and its offloaded forwarding state.

Store the bridge net_device and compare it directly when linking or
unlinking ports. Hold a tracked device reference for the lifetime of
the driver bridge and release it during bridge destruction.

Also discard an empty driver bridge when a link request has no eligible
uplink device. That early return otherwise leaves the newly acquired
device reference behind without a port whose removal would release it.

This issue was found with static analysis.

Fixes: f6e8fb55e5af ("ice: Implement basic eswitch bridge setup")
---
LLM assistance was used for the patch and commit message.

 .../net/ethernet/intel/ice/ice_eswitch_br.c   | 32 ++++++++++++-------
 .../net/ethernet/intel/ice/ice_eswitch_br.h   |  4 ++-
 2 files changed, 23 insertions(+), 13 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_eswitch_br.c b/drivers/net/=
ethernet/intel/ice/ice_eswitch_br.c
index 1d8a6b9..6aa635d 100644
--- a/drivers/net/ethernet/intel/ice/ice_eswitch_br.c
+++ b/drivers/net/ethernet/intel/ice/ice_eswitch_br.c
@@ -1004,11 +1004,13 @@ ice_eswitch_br_deinit(struct ice_esw_br_offloads *b=
r_offloads,
 =09rhashtable_destroy(&bridge->fdb_ht);
=20
 =09br_offloads->bridge =3D NULL;
+=09netdev_put(bridge->netdev, &bridge->netdev_tracker);
 =09kfree(bridge);
 }
=20
 static struct ice_esw_br *
-ice_eswitch_br_init(struct ice_esw_br_offloads *br_offloads, int ifindex)
+ice_eswitch_br_init(struct ice_esw_br_offloads *br_offloads,
+=09=09    struct net_device *br_netdev)
 {
 =09struct ice_esw_br *bridge;
 =09int err;
@@ -1025,7 +1027,8 @@ ice_eswitch_br_init(struct ice_esw_br_offloads *br_of=
floads, int ifindex)
=20
 =09INIT_LIST_HEAD(&bridge->fdb_list);
 =09bridge->br_offloads =3D br_offloads;
-=09bridge->ifindex =3D ifindex;
+=09bridge->netdev =3D br_netdev;
+=09netdev_hold(br_netdev, &bridge->netdev_tracker, GFP_KERNEL);
 =09bridge->ageing_time =3D clock_t_to_jiffies(BR_DEFAULT_AGEING_TIME);
 =09xa_init(&bridge->ports);
 =09br_offloads->bridge =3D bridge;
@@ -1034,13 +1037,14 @@ ice_eswitch_br_init(struct ice_esw_br_offloads *br_=
offloads, int ifindex)
 }
=20
 static struct ice_esw_br *
-ice_eswitch_br_get(struct ice_esw_br_offloads *br_offloads, int ifindex,
+ice_eswitch_br_get(struct ice_esw_br_offloads *br_offloads,
+=09=09   struct net_device *br_netdev,
 =09=09   struct netlink_ext_ack *extack)
 {
 =09struct ice_esw_br *bridge =3D br_offloads->bridge;
=20
 =09if (bridge) {
-=09=09if (bridge->ifindex !=3D ifindex) {
+=09=09if (bridge->netdev !=3D br_netdev) {
 =09=09=09NL_SET_ERR_MSG_MOD(extack,
 =09=09=09=09=09   "Only one bridge is supported per eswitch");
 =09=09=09return ERR_PTR(-EOPNOTSUPP);
@@ -1049,7 +1053,7 @@ ice_eswitch_br_get(struct ice_esw_br_offloads *br_off=
loads, int ifindex,
 =09}
=20
 =09/* Create the bridge if it doesn't exist yet */
-=09bridge =3D ice_eswitch_br_init(br_offloads, ifindex);
+=09bridge =3D ice_eswitch_br_init(br_offloads, br_netdev);
 =09if (IS_ERR(bridge))
 =09=09NL_SET_ERR_MSG_MOD(extack, "Failed to init the bridge");
=20
@@ -1069,7 +1073,8 @@ ice_eswitch_br_verify_deinit(struct ice_esw_br_offloa=
ds *br_offloads,
=20
 static int
 ice_eswitch_br_port_unlink(struct ice_esw_br_offloads *br_offloads,
-=09=09=09   struct net_device *dev, int ifindex,
+=09=09=09   struct net_device *dev,
+=09=09=09   struct net_device *br_netdev,
 =09=09=09   struct netlink_ext_ack *extack)
 {
 =09struct ice_esw_br_port *br_port =3D ice_eswitch_br_netdev_to_port(dev);
@@ -1081,7 +1086,7 @@ ice_eswitch_br_port_unlink(struct ice_esw_br_offloads=
 *br_offloads,
 =09=09return -EINVAL;
 =09}
=20
-=09if (br_port->bridge->ifindex !=3D ifindex) {
+=09if (br_port->bridge->netdev !=3D br_netdev) {
 =09=09NL_SET_ERR_MSG_MOD(extack,
 =09=09=09=09   "Port representor is attached to another bridge");
 =09=09return -EINVAL;
@@ -1098,7 +1103,8 @@ ice_eswitch_br_port_unlink(struct ice_esw_br_offloads=
 *br_offloads,
=20
 static int
 ice_eswitch_br_port_link(struct ice_esw_br_offloads *br_offloads,
-=09=09=09 struct net_device *dev, int ifindex,
+=09=09=09 struct net_device *dev,
+=09=09=09 struct net_device *br_netdev,
 =09=09=09 struct netlink_ext_ack *extack)
 {
 =09struct ice_esw_br *bridge;
@@ -1110,7 +1116,7 @@ ice_eswitch_br_port_link(struct ice_esw_br_offloads *=
br_offloads,
 =09=09return -EINVAL;
 =09}
=20
-=09bridge =3D ice_eswitch_br_get(br_offloads, ifindex, extack);
+=09bridge =3D ice_eswitch_br_get(br_offloads, br_netdev, extack);
 =09if (IS_ERR(bridge))
 =09=09return PTR_ERR(bridge);
=20
@@ -1128,8 +1134,10 @@ ice_eswitch_br_port_link(struct ice_esw_br_offloads =
*br_offloads,
 =09=09else
 =09=09=09ice_dev =3D dev;
=20
-=09=09if (!ice_dev)
+=09=09if (!ice_dev) {
+=09=09=09ice_eswitch_br_verify_deinit(br_offloads, bridge);
 =09=09=09return 0;
+=09=09}
=20
 =09=09pf =3D ice_netdev_to_pf(ice_dev);
=20
@@ -1170,10 +1178,10 @@ ice_eswitch_br_port_changeupper(struct notifier_blo=
ck *nb, void *ptr)
=20
 =09if (info->linking)
 =09=09return ice_eswitch_br_port_link(br_offloads, dev,
-=09=09=09=09=09=09upper->ifindex, extack);
+=09=09=09=09=09=09upper, extack);
 =09else
 =09=09return ice_eswitch_br_port_unlink(br_offloads, dev,
-=09=09=09=09=09=09  upper->ifindex, extack);
+=09=09=09=09=09=09  upper, extack);
 }
=20
 static int
diff --git a/drivers/net/ethernet/intel/ice/ice_eswitch_br.h b/drivers/net/=
ethernet/intel/ice/ice_eswitch_br.h
index 66a2c80..d832634 100644
--- a/drivers/net/ethernet/intel/ice/ice_eswitch_br.h
+++ b/drivers/net/ethernet/intel/ice/ice_eswitch_br.h
@@ -4,6 +4,7 @@
 #ifndef _ICE_ESWITCH_BR_H_
 #define _ICE_ESWITCH_BR_H_
=20
+#include <linux/netdevice.h>
 #include <linux/rhashtable.h>
 #include <linux/workqueue.h>
=20
@@ -61,7 +62,8 @@ struct ice_esw_br {
 =09struct rhashtable fdb_ht;
 =09struct list_head fdb_list;
=20
-=09int ifindex;
+=09struct net_device *netdev;
+=09netdevice_tracker netdev_tracker;
 =09u32 flags;
 =09unsigned long ageing_time;
 };

