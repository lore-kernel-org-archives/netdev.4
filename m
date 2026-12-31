Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798693588;
	b=l/+LkwCwp4qUYPLMZHpw+SLJTwj6GrbAEGqVZa3lil6Tfpk0mhUXR+0oah5XHI/gM8c4
	 xuhG/KgfZtjYVUtruvc9zVMGmN+mkW0OYb2wXeYVTJCX1BF3rDTiHwJZeMjtOVQZsjyHF
	 xPdXfxEIhA15TVX4MmRAi7Bf+PF16DxWcwCxGEN56ZBRZn3zU0VDQ6pIIcSwpt9e984Bd
	 M5gmpfrd5V49cmdlvRzLO2m1iCsChIXMQjI42GCjNv3qloz8ihvIIkeCR2GyNOFcOdMZG
	 kO1tsHuDqucJeLXf6d25yF7mMQR3PoyFA2ipn9dLM4Kesvb0s95Xcm/dv4FNZb8ExWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798693588;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=KpKdOhIH3MuuH6hFnlw82MW2FkEe84ko9/6BAo966wQ=;
	b=BKarit8u+0ZvyNmbK8kms5Akl4t6tl0cJHC8BOZBksvGHLUsoG3arSqEXw0KpZqbNvCd
	 80u6C5DYy1JT9ASBHU3JunvpA3+6eISypUKmk0hFMbPPTLvop374WbITsY5oD4JZWpOoe
	 PMbzdMJ+ZaiMKvXeb+2Kx+35wS9xdmxvnLxMi5fqVY+iObxEOoQ9/YXmy9pdD6VKRfaJK
	 HVDXqpBZI8mZoHkYQ4ye8w2scPfFG8njsS9rhpq1hOa2P8XcEAWHRvIm4CDtTVqSs2T/q
	 43q4Wa89IWpA4Ig092oUV3RtuIfFWE0ITpVVukJzADSQcqHmcERnvdwkyYo3LFNjYrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jaeyeong.cc;
	spf=pass smtp.mailfrom=jaeyeong.cc;
	dkim=pass header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=i6eQpj7q;
	arc=none smtp.remote-ip=79.135.106.24
Received: from mail-10624.protonmail.ch (mail-10624.protonmail.ch [79.135.106.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 389C1606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 05:06:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 389C1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=i6eQpj7q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaeyeong.cc;
	s=protonmail2; t=1798693585; x=1798952785;
	bh=KpKdOhIH3MuuH6hFnlw82MW2FkEe84ko9/6BAo966wQ=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=i6eQpj7q7Weh2Eo5WPARXw+0SmEO3uYpVC1v6D52TJt0kjCbl8/c2tgLDIw3tYDfl
	 mF+q5jgMGNdW+RM9nyV5s268fGCsMve5AOr+EHrUR0zVwTHDqtngoHyxXN9+8KlXfW
	 MM1NHN+94X0RC4EjKr1menU0SvAtzhMfFzLL1/YO0Din7AfJC7e1NNHnyfstNo6HVH
	 QlkiguwmqmPnotDTVXWfY4L7LcQanSekVgaS9LOQZZXpNAq5t+tyOnMAowxpjClKwH
	 q0xOj3fh9r6LWvb6YwE2LgJFPGuQtU4MN6MXzNE4d5O/p1r8R55zyL+PiQwTadx3ag
	 nrGzUPCqqH/+Q==
Date: Thu, 31 Dec 2026 05:06:20 +0000
To: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org
From: Jaeyeong Lee <lee@jaeyeong.cc>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>, Przemek Kitszel <przemyslaw.kitszel@intel.com>, Jacob Keller <jacob.e.keller@intel.com>, Alexander Lobakin <aleksander.lobakin@intel.com>, Maciej Fijalkowski <maciej.fijalkowski@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net v2] ixgbe: match redirect targets by net_device identity
Message-ID: <20261231.bug110.v2.signoff.5944b21b86de798d@jaeyeong.cc>
In-Reply-To: <20261227.bug110.abb9718387bc16c1@jaeyeong.cc>
References: <20261227.bug110.abb9718387bc16c1@jaeyeong.cc>
Feedback-ID: 177356447:user:proton
X-Pm-Message-ID: fcaa736fc299b3fb4cfaa3607ca266ed7ae6e6e9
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
Signed-off-by: Jaeyeong Lee <lee@jaeyeong.cc>
---
Changes in v2:
- Add the missing Signed-off-by trailer.
- No code changes; this resend only corrects the missing sign-off.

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

