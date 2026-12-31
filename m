Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798693340;
	b=kWzE9xY5BA1nMgRb+VAdB/+12NsbPdqerGGsG1gASmzW/1XBe9ckXPGHjJt6flr/698i
	 ybZP22TW1YDXfOU4jOPeIoSdh01I0NnxIWtXcfM79TDxzuXajMj3U9X39fBzW1IiopNGR
	 5FI4lE8WZovzOqCWY52F7x1cTPBGEjBHJWoQ4395ROqL+9fbwvaP+BZ34rXjNF7vj/DlE
	 LeOBy67vpbOwXMAc8NcC3qKsIG7vHO89o/NjjW2QHGrRNziY2sZoVscl7x/kl6k57vRCQ
	 HnRdZ//KRHGJ7hg/+j6+phvy4zhHNSJN6wej4SDGd+ovyFsNcekJXtPTOeyTUXXSkUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798693340;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=L+o0Y5TP33lv0xdS8oy97Gbng4SBTst1Qpzj19Bghaw=;
	b=fyvGteF4eenp8kiEvvS1U7wIsOIDJXu3itZJDNk054TwwAfjTmr6pzQzTmj9Myu13/6V
	 WpvLb5e9vjDischN13tnRBzWjyxy4O4U6ocgcuQOw474Z4LYNZAP6Oq8KdVLxKJscVCUp
	 sT9g/cF/lFYHNJdhnwoE77qBDWMetFMGLNja4lcqId1xxansq8OZ4OCYoN7iTCXUISfFU
	 q2ViQKxhh2XqGsvQIzx9GnqDyf2cYgMv52krMhSIpuWFI26L6aHl6qbZmsxF+/fWu+osq
	 h0MEjeA03sQ+HAfsZBBCv+BUn9Dr8CgaDxMJuAY7jz2dXt41kZGeIcUzMtptEPXvIxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jaeyeong.cc;
	spf=pass smtp.mailfrom=jaeyeong.cc;
	dkim=pass header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=h+4ya8eZ;
	arc=none smtp.remote-ip=109.224.244.21
Received: from mail-24421.protonmail.ch (mail-24421.protonmail.ch [109.224.244.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C859C606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 05:02:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C859C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=h+4ya8eZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaeyeong.cc;
	s=protonmail2; t=1798693336; x=1798952536;
	bh=L+o0Y5TP33lv0xdS8oy97Gbng4SBTst1Qpzj19Bghaw=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=h+4ya8eZx+sR01+subdJYvGNpWhoeVagff8tYHFGbz99vAnQMyfhH4rJejAg2duFh
	 1hoKyPRJXeoiWBVGVdmWDQJI1bFSRl6QdqpC7WVHF3KButZa/Q5nTDThTYxq1aH4Bu
	 T+u3KNPcO2q9+6PUBi1jadzBD5yVL6hVUaVyVA507jZ7ji8GJc1AKoCwct4mMPBVRZ
	 N9i/ib1lSFcBmhS/97KRln8QNb2Wuu139wKkJE+ApqBOC5WyfT3TCQvMbGWZWPRhJ1
	 V0K7Uwye9b9E82gOYwfSbucUcSgWvQm3vPVJwq2CYvxjaHpsGlV6ktXYj8GC1N4CI5
	 SWYx7BilmeRCQ==
Date: Thu, 31 Dec 2026 05:02:11 +0000
To: netdev@vger.kernel.org
From: Jaeyeong Lee <lee@jaeyeong.cc>
Cc: "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Subject: [PATCH net v2] net: linkwatch: look up the lower device in its own netns
Message-ID: <20261231.bug105.v2.signoff.47cd1d40b1f85317@jaeyeong.cc>
In-Reply-To: <20261227.bug105.2ce961a6b6ae77d4@jaeyeong.cc>
References: <20261227.bug105.2ce961a6b6ae77d4@jaeyeong.cc>
Feedback-ID: 177356447:user:proton
X-Pm-Message-ID: 54d5cdc42c763a065ac525788c9e10b8a5fd8a62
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

default_operstate() follows dev_get_iflink() to find out whether the
lower device is the reason why an upper device has no carrier. The
returned ifindex belongs to the netns the lower device lives in, but it
is looked up in the netns of the upper device.

When the two devices are in different namespaces, the lookup finds
either nothing or an unrelated device that happens to have the same
ifindex, and the carrier of that unrelated device decides whether
"down" or "lowerlayerdown" is reported.

The check for iflink =3D=3D dev->ifindex has the same problem. It is meant
to catch devices without a lower device, but ifindexes are only unique
within a netns, so it also matches a lower device in another netns that
has the same number.

With a veth pair whose peer was moved to another netns and then brought
down, /sys/class/net/<dev>/operstate shows:

  peer location, state of the unrelated device     before  after
  same netns                                       LLD     LLD
  other netns, no device with the peer's ifindex   down    LLD
  other netns, unrelated device has no carrier     LLD     LLD
  other netns, unrelated device has carrier        down    LLD
  other netns, peer has the same ifindex as dev    down    LLD

  (LLD =3D lowerlayerdown; unrelated device =3D local device that has the
   same ifindex as the peer)

Use the link netns provided by rtnl_link_ops->get_link_net() for the
lookup, and treat an equal ifindex as "no lower device" only if both
namespaces are the same.

This issue was found with static analysis.

Fixes: 8c55facecd7a ("net: linkwatch: only report IF_OPER_LOWERLAYERDOWN if=
 iflink is actually down")
Link: https://lore.kernel.org/netdev/879af1e3232451feee4a306c1e757bef188b0e=
e4.1600770261.git.sd@queasysnail.net/
Signed-off-by: Jaeyeong Lee <lee@jaeyeong.cc>
---
Changes in v2:
- Add the missing Signed-off-by trailer.
- No code changes; this resend only corrects the missing sign-off.

LLM assistance was used for the patch and commit message.

 net/core/link_watch.c | 24 ++++++++++++++++++++++--
 1 file changed, 22 insertions(+), 2 deletions(-)

diff --git a/net/core/link_watch.c b/net/core/link_watch.c
index 9c35aac..689f619 100644
--- a/net/core/link_watch.c
+++ b/net/core/link_watch.c
@@ -33,6 +33,19 @@ static DECLARE_DELAYED_WORK(linkwatch_work, linkwatch_ev=
ent);
 static LIST_HEAD(lweventlist);
 static DEFINE_SPINLOCK(lweventlist_lock);
=20
+/*
+ * The ifindex returned by dev_get_iflink() belongs to the netns the lower
+ * device lives in, which is not necessarily the netns of @dev.
+ */
+static struct net *linkwatch_iflink_net(const struct net_device *dev)
+{
+=09if (dev->netdev_ops->ndo_get_iflink && dev->rtnl_link_ops &&
+=09    dev->rtnl_link_ops->get_link_net)
+=09=09return dev->rtnl_link_ops->get_link_net(dev);
+
+=09return dev_net(dev);
+}
+
 static unsigned int default_operstate(const struct net_device *dev)
 {
 =09if (netif_testing(dev))
@@ -43,6 +56,7 @@ static unsigned int default_operstate(const struct net_de=
vice *dev)
 =09 */
 =09if (!netif_carrier_ok(dev)) {
 =09=09struct net_device *peer;
+=09=09struct net *link_net;
 =09=09int iflink;
=20
 =09=09/* If called from netdev_run_todo()/linkwatch_sync_dev(),
@@ -53,11 +67,17 @@ static unsigned int default_operstate(const struct net_=
device *dev)
 =09=09else
 =09=09=09iflink =3D dev->ifindex;
=20
-=09=09if (iflink =3D=3D dev->ifindex)
+=09=09if (iflink =3D=3D dev->ifindex &&
+=09=09    (dev->reg_state > NETREG_REGISTERED ||
+=09=09     !dev->netdev_ops->ndo_get_iflink))
 =09=09=09return IF_OPER_DOWN;
=20
 =09=09ASSERT_RTNL();
-=09=09peer =3D __dev_get_by_index(dev_net(dev), iflink);
+=09=09link_net =3D linkwatch_iflink_net(dev);
+=09=09if (iflink =3D=3D dev->ifindex && net_eq(link_net, dev_net(dev)))
+=09=09=09return IF_OPER_DOWN;
+
+=09=09peer =3D __dev_get_by_index(link_net, iflink);
 =09=09if (!peer)
 =09=09=09return IF_OPER_DOWN;
=20

