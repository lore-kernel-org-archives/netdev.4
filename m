Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798356283;
	b=J7nW9y7i1Rhu/mwM/E2QOIpZq5mAZkNC677ScgnAv8Qy6uNMslpalC96AV8PHM2FbNSe
	 BYzUdqGDTeoA8R4iXtfzkPBTN7jnpEe+5iWsTznoIAmrCFWFoz6TSyYWVQtJWVzBX6laz
	 iSgjiaES8HkEu2LvybWxU7Bsyqlqa70lHyDeNC2G3/9fdVLR3sqOXow0ZHTJooLhLPmEp
	 k/T/72X8un30gSV9T1oAwVsNjShlbih5XG8q3lcmH3/ZbHHiQoHIEZRuBCtA+MU9Kr4s/
	 YZaax1X1cU+yEtQOHqDI8dN0Y8p6fofCeecaaAaAdh13Kke+fH4Ebh/auCYiCDVtaNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798356283;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+OQ48OL91yjz5NKYNEPAFvGUi/5EDFpO/x5Wz3QgGM0=;
	b=LGWfxAUdohFMzVyl/142erqAXC258QcM+HqZKWAq7a8eG3DAln3ji6yQEvk6fveY3K/y
	 Cmcpesjf17PFWodDzoU7AbVYNW9ZEqSMCzg7z07RleF8QFhJlvWq0yEn2dRNLfMbiru+C
	 QKdLGJHZjeGThX7oJFNskXISDGKMeBaOPpeyaTl+4wBwacuEYBV9WlNtt/LDjOwU0xNjC
	 SFdGKv8SQjx7PgWbY/L/8gOtvJac3uKwcpw1QqYeNzi4A9+/Rphzvg3zKOgiAVllrH4Fp
	 RxltN71Vd1h+wXRTfegzEj0XlNB2bBvSX2OFvw3EfJQefxpqOqL2u0g7YdAvwSC5sqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jaeyeong.cc;
	spf=pass smtp.mailfrom=jaeyeong.cc;
	dkim=pass header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=klwm3T8P;
	arc=none smtp.remote-ip=185.70.43.18
Received: from mail-4318.protonmail.ch (mail-4318.protonmail.ch [185.70.43.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 012D2606A31A
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 07:24:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 012D2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=klwm3T8P
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaeyeong.cc;
	s=protonmail2; t=1798356280; x=1798615480;
	bh=+OQ48OL91yjz5NKYNEPAFvGUi/5EDFpO/x5Wz3QgGM0=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=klwm3T8PEiu4jBpkavEf9GkIu+s0rNyWWJBnNAmxCmPZYfRkXxMV2zclemn1B2WuG
	 KCKY+QrpG/hdRiPWsdVdraRmaIhbCy2VfL4qilH6xP4wgbOZg9Skm4Q02RViddRLBT
	 1YAgn7bOm7j0WIZpq0itsLzpUg1I0g5j6ww4HbVFfxorooPftg8Uzsfc641a11Eola
	 jWiVwhRr7uMlCynHIlC1OvxVdeAO005tBuZtGHuZ/Hq68bRNT079PII+fCzEJ7BSx6
	 lNC2BLT0UfJLL+qYRiZpvpECTxqePk40CzBJCoLf6U394h87RG+k8DMLA9PWo0d/9L
	 x4wahePSC0S5w==
Date: Sun, 27 Dec 2026 07:24:32 +0000
To: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org
From: Jaeyeong Lee <lee@jaeyeong.cc>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>, Przemek Kitszel <przemyslaw.kitszel@intel.com>, Jacob Keller <jacob.e.keller@intel.com>, Alexander Lobakin <aleksander.lobakin@intel.com>, Maciej Fijalkowski <maciej.fijalkowski@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net] ixgbe: match redirect targets by net_device identity
Message-ID: <20261227.bug110.abb9718387bc16c1@jaeyeong.cc>
Feedback-ID: 177356447:user:proton
X-Pm-Message-ID: a3d491b580cf3c981dea2792d79b30e5c3dca510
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

parse_tc_actions() obtains the redirect target net_device, but passes
only its ifindex to handle_redirect_action(). The latter compares that
number with the driver's VF devices and offloaded macvlan devices.

A VF moved to another network namespace can have the same ifindex as
an unrelated redirect target. The comparison can then select that VF's
hardware queue for traffic intended for the target device.

Pass the target net_device through the lookup and compare device
pointers in both the VF and macvlan paths. This also avoids dereferencing
a NULL driver-data pointer when a VF has no bound driver. The pointer
is used only during the existing action lookup and is not retained.

This issue was found with static analysis.

Fixes: 947f8a455232 ("ixgbe: Add support for redirect action to cls_u32 off=
loads")
---
LLM assistance was used for the patch and commit message.

 drivers/net/ethernet/intel/ixgbe/ixgbe_main.c | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c b/drivers/net/et=
hernet/intel/ixgbe/ixgbe_main.c
index 9ab5336..3143ec7 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c
@@ -10058,8 +10058,8 @@ static int ixgbe_configure_clsu32_del_hnode(struct =
ixgbe_adapter *adapter,
 #ifdef CONFIG_NET_CLS_ACT
 struct upper_walk_data {
 =09struct ixgbe_adapter *adapter;
+=09struct net_device *target;
 =09u64 action;
-=09int ifindex;
 =09u8 queue;
 };
=20
@@ -10070,12 +10070,10 @@ static int get_macvlan_queue(struct net_device *u=
pper,
 =09=09struct ixgbe_fwd_adapter *vadapter =3D macvlan_accel_priv(upper);
 =09=09struct ixgbe_adapter *adapter;
 =09=09struct upper_walk_data *data;
-=09=09int ifindex;
=20
 =09=09data =3D (struct upper_walk_data *)priv->data;
-=09=09ifindex =3D data->ifindex;
 =09=09adapter =3D data->adapter;
-=09=09if (vadapter && upper->ifindex =3D=3D ifindex) {
+=09=09if (vadapter && upper =3D=3D data->target) {
 =09=09=09data->queue =3D adapter->rx_ring[vadapter->rx_base_queue]->reg_id=
x;
 =09=09=09data->action =3D data->queue;
 =09=09=09return 1;
@@ -10085,7 +10083,8 @@ static int get_macvlan_queue(struct net_device *upp=
er,
 =09return 0;
 }
=20
-static int handle_redirect_action(struct ixgbe_adapter *adapter, int ifind=
ex,
+static int handle_redirect_action(struct ixgbe_adapter *adapter,
+=09=09=09=09  struct net_device *target,
 =09=09=09=09  u8 *queue, u64 *action)
 {
 =09struct ixgbe_ring_feature *vmdq =3D &adapter->ring_feature[RING_F_VMDQ]=
;
@@ -10097,7 +10096,7 @@ static int handle_redirect_action(struct ixgbe_adap=
ter *adapter, int ifindex,
 =09/* redirect to a SRIOV VF */
 =09for (vf =3D 0; vf < num_vfs; ++vf) {
 =09=09upper =3D pci_get_drvdata(adapter->vfinfo[vf].vfdev);
-=09=09if (upper->ifindex =3D=3D ifindex) {
+=09=09if (upper =3D=3D target) {
 =09=09=09*queue =3D vf * __ALIGN_MASK(1, ~vmdq->mask);
 =09=09=09*action =3D vf + 1;
 =09=09=09*action <<=3D ETHTOOL_RX_FLOW_SPEC_RING_VF_OFF;
@@ -10107,7 +10106,7 @@ static int handle_redirect_action(struct ixgbe_adap=
ter *adapter, int ifindex,
=20
 =09/* redirect to a offloaded macvlan netdev */
 =09data.adapter =3D adapter;
-=09data.ifindex =3D ifindex;
+=09data.target =3D target;
 =09data.action =3D 0;
 =09data.queue =3D 0;
 =09priv.data =3D (void *)&data;
@@ -10145,7 +10144,7 @@ static int parse_tc_actions(struct ixgbe_adapter *a=
dapter,
=20
 =09=09=09if (!dev)
 =09=09=09=09return -EINVAL;
-=09=09=09return handle_redirect_action(adapter, dev->ifindex,
+=09=09=09return handle_redirect_action(adapter, dev,
 =09=09=09=09=09=09      queue, action);
 =09=09}
=20

