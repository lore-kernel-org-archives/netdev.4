Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798693623;
	b=4QgwUqtzP/49DdxiXYbfqfWud9v0ZPtg6ehJV7Ze3rRoqE4t4bhL4obFn60+VDYpxZAc
	 ZEIcVa9gW8xs5nkVSOK2RhcCpwSuE7eiVBj42wr4/Xneesc0dlzmnCOHILZV+ZgPrg/9n
	 2eZ3SCpvlpOb0cPBRXqRdVP6iBPkDlmveXdqD5OEvUPMUQqvTaA6kz8BJHWSvsTBttHdD
	 PSryW0CvvU2933rbYKnpt+htYQvZkTkg44mNLGDGXuL7Q1YxRoqVMOkhPd25b3/oD95KJ
	 bd9nfP/iEzKnrjAwHFJ8ti2gDixWYaLbfdZDxUvnzzIQyX6aS6jgwNsAYp+QlR1WStw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798693623;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=5mJPeEAZUO9IsuNWjEQd/2flkQ7Xy6HbJxsVxt5zzFQ=;
	b=vIaA+7VqtYiff+nLU4g160kAuLUxgwvkSig3Orpy43AOIltH4MUW2z/NErKfCNJkfzm1
	 sT7MR8lu0T+uOZHAbLnbyedgvMDU/xFktobY2I9tZJOJzjtPu3TSkC/H93ETOaQoyRlrf
	 BhpnDCdEdf7En27W0vCClDVgWlFDI/ZVQDhX7peETDhsbSJQKJ60sJjhQHxY1vNPzQYUV
	 60twf8lwFWyi/lgwNoB7KC3ULzm8L6OLvvk8SdMC8FYdgPe3LVq8bpLfNH46nvwmudpcy
	 Qle3I1K7elKheoTq3OfWJ5FOnRtqa89MmIxLOksUpWmgE4f14RIWzHreadakXoT/Ybw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jaeyeong.cc;
	spf=pass smtp.mailfrom=jaeyeong.cc;
	dkim=pass header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=I5gtdgfn;
	arc=none smtp.remote-ip=79.135.106.24
Received: from mail-10624.protonmail.ch (mail-10624.protonmail.ch [79.135.106.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44A94606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 05:07:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44A94606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=I5gtdgfn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaeyeong.cc;
	s=protonmail2; t=1798693621; x=1798952821;
	bh=5mJPeEAZUO9IsuNWjEQd/2flkQ7Xy6HbJxsVxt5zzFQ=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=I5gtdgfnQ2P04uB+c60SdzuEHasvLB5qU6IquXemrIYN69xz0F6Z6UZ3U3GlwLs+Y
	 7ZVPVUqA5xZ0LzXMl1EluHcrdsKk5RZlHWziixH4vKENWvjdU5iSvfISpWVUxeqtaT
	 6Cso9LtqEvoiHscszqkQrJSU3qLoy9YAdgtqXM4g2FUsRMVuzwURvpJ7I622XaqQC3
	 nh7LwdVFFELxGBKEaBauEyKIhrjdwan0LIkqKBEsxmqu7f+tIesKQ5e7fRKmYncoEP
	 pPBsxYtwCfVGiXi0pjDD7T14467quU6pT2ANuPCRsT1EoJ3nw6asb0O5xnR0TU43ly
	 qO4Orhw6YW/tg==
Date: Thu, 31 Dec 2026 05:06:55 +0000
To: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org
From: Jaeyeong Lee <lee@jaeyeong.cc>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>, Przemek Kitszel <przemyslaw.kitszel@intel.com>, Jacob Keller <jacob.e.keller@intel.com>, Alexander Lobakin <aleksander.lobakin@intel.com>, Maciej Fijalkowski <maciej.fijalkowski@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net v2] ice: identify the eswitch bridge by its net_device
Message-ID: <20261231.bug111.v2.signoff.c9cfbdb65dc6e0df@jaeyeong.cc>
In-Reply-To: <20261227.bug111.29bea53652b66aca@jaeyeong.cc>
References: <20261227.bug111.29bea53652b66aca@jaeyeong.cc>
Feedback-ID: 177356447:user:proton
X-Pm-Message-ID: 63451510408364c38c227fdf47d0637c4afb2882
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
Signed-off-by: Jaeyeong Lee <lee@jaeyeong.cc>
---
Changes in v2:
- Add the missing Signed-off-by trailer.
- No code changes; this resend only corrects the missing sign-off.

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

