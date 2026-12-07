Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649765;
	b=i+30gCm8OFv3qWIA2dnuR+fjmteK8fkBvs3gjA5oW4tgvpfz7GMgmvkSqLpGDDPuaoPA
	 8ViXkX5etJEgm0iSxCTbgkA6dQyGYataVmKnndnSttvI0jGq/l9PO/V8W5j14Ho9TCCLE
	 koZeJewHtixRUfuHt5ddG0aLCIs4/EnyvgCkMTyQaj5R5EBs36VI+BPX44DBfT8uFRkB6
	 Jd9Gz/jaTZU+XVvAc7wtq3JCx2JicylZSwDtpZ3iAvQeFVY+afKfBmA6S10TTNgIm4zOI
	 lcp7KR2NKgPD1LKwWcyAwFQn/fdhNDZ84YF3mXT7RSdBsiG6hLIH9FeFrcqE3lv/1Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649765;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=k8aXSQm2x/Ckg54ZEGjalaIN7QM/4tX8lpbq9nBQgl8=;
	b=4b7MnVg4+k6tYFyHZYM5dWbHSK5exQ6iNbMUWlOSF3yEdCHOYBZ2fJPXYvqzEuQWwMf4
	 v5eumyDfJvo+ETmYV5j8CByxqCASuPThR1c97UwTmX305QKS+dDYBCl9mbFxhzL/qM2Ji
	 0pmOXYWgwgDkbBeUKUgkkUSh7kA5EhX2/CXKsTAKZ/FnyJyxMud5xeZGd7I39Z9qwtFtK
	 xAn86S+vjmn0dxJmuhYrh5G9y7XVOa01JVsjBlrcyjp5YBZbaVyJkSddAdw3DiQVI03Fp
	 aJ19HuJbvCQhqKvUFMfIskLINiz+6yRCagd/2nUnB+3uloW0VwN40r/Jg2FXDaga/jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jaeyeong.cc;
	spf=pass smtp.mailfrom=jaeyeong.cc;
	dkim=pass header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=dINLi96F;
	arc=none smtp.remote-ip=109.224.244.118
Received: from mail-244118.protonmail.ch (mail-244118.protonmail.ch [109.224.244.118])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BDFE606A334
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 13:22:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BDFE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=dINLi96F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaeyeong.cc;
	s=protonmail2; t=1796649762; x=1796908962;
	bh=k8aXSQm2x/Ckg54ZEGjalaIN7QM/4tX8lpbq9nBQgl8=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=dINLi96FzcWFQukFQgUmhFCRCHmFlewrdZWSUeZExO2FwZ06Lwxm33TC6kMa7jIk6
	 M8y42uXe57N4FztGwDJ5uknkIbUb+T4qbpTnsOl5TD8UH/C1ythtkhT+XaBOZeoy2b
	 dAZaBHy2GWiKxUy9OapVIIgodScaki/09a6xghrqqdTc1+ef6H2gfE/IUMqh5WRsHS
	 YesV8eR8Abjxvq+KXRgBaPzIDN8FFc7q18CTWDaeSSEGiI2HA17URhBVSTu/ECuJM2
	 gxQ83h6rMdmmQBk29VUnPZJaesysQXnXb25rdLv339o/9zGxmjEt+Y0SuhgXUY+8TZ
	 p5Iv07vDR5sBA==
Date: Mon, 07 Dec 2026 13:22:34 +0000
To: Samuel Mendoza-Jonas <sam@mendozajonas.com>
From: Jaeyeong Lee <lee@jaeyeong.cc>
Cc: Paul Fertser <fercerpav@gmail.com>, "David S.Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, netdev@vger.kernel.org
Subject: [PATCH net] net/ncsi: lock the channel queue while selecting a TX channel
Message-ID: <179664975203.59020.15320931917946647738@jaeyeong.cc>
Feedback-ID: 177356447:user:proton
X-Pm-Message-ID: 0b49df3582d27df0a6e65a19a41d382e0c2ee28b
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

ncsi_channel_is_tx() walks channel_queue without ndp->lock or an RCU
read-side critical section.  Writers remove entries with list_del_init()
under ndp->lock.  If a writer removes the entry currently being visited,
its next pointer becomes self-referential and the configuration worker
can loop forever, stopping NC-SI configuration.

Protect both channel_queue walks with ndp->lock and use the regular list
iteration helpers while the lock is held.

Fixes: 8d951a75d022 ("net/ncsi: Configure multi-package, multi-channel mode=
s with failover")
Signed-off-by: Jaeyeong Lee <lee@jaeyeong.cc>
---
 net/ncsi/ncsi-manage.c | 34 ++++++++++++++++++++++++----------
 1 file changed, 24 insertions(+), 10 deletions(-)

diff --git a/net/ncsi/ncsi-manage.c b/net/ncsi/ncsi-manage.c
index c5cf2ca0385c1..dc4d660951087 100644
--- a/net/ncsi/ncsi-manage.c
+++ b/net/ncsi/ncsi-manage.c
@@ -859,6 +859,8 @@ static bool ncsi_channel_is_tx(struct ncsi_dev_priv *nd=
p,
 =09struct ncsi_channel_mode *ncm;
 =09struct ncsi_channel *channel;
 =09struct ncsi_package *np;
+=09unsigned long flags;
+=09bool is_tx =3D true;
=20
 =09/* Check if any other channel has Tx enabled; a channel may have alread=
y
 =09 * been configured and removed from the channel queue.
@@ -868,30 +870,42 @@ static bool ncsi_channel_is_tx(struct ncsi_dev_priv *=
ndp,
 =09=09=09continue;
 =09=09NCSI_FOR_EACH_CHANNEL(np, channel) {
 =09=09=09ncm =3D &channel->modes[NCSI_MODE_TX_ENABLE];
-=09=09=09if (ncm->enable)
-=09=09=09=09return false;
+=09=09=09if (ncm->enable) {
+=09=09=09=09is_tx =3D false;
+=09=09=09=09goto out;
+=09=09=09}
 =09=09}
 =09}
=20
+=09spin_lock_irqsave(&ndp->lock, flags);
+
 =09/* This channel is the preferred channel and has link */
-=09list_for_each_entry_rcu(channel, &ndp->channel_queue, link) {
+=09list_for_each_entry(channel, &ndp->channel_queue, link) {
 =09=09np =3D channel->package;
 =09=09if (np->preferred_channel &&
 =09=09    ncsi_channel_has_link(np->preferred_channel)) {
-=09=09=09return np->preferred_channel =3D=3D nc;
+=09=09=09is_tx =3D np->preferred_channel =3D=3D nc;
+=09=09=09goto unlock;
 =09=09}
 =09}
=20
 =09/* This channel has link */
 =09if (ncsi_channel_has_link(nc))
-=09=09return true;
+=09=09goto unlock;
=20
-=09list_for_each_entry_rcu(channel, &ndp->channel_queue, link)
-=09=09if (ncsi_channel_has_link(channel))
-=09=09=09return false;
+=09/* Default to this channel if no queued channel has link. */
+=09list_for_each_entry(channel, &ndp->channel_queue, link) {
+=09=09if (ncsi_channel_has_link(channel)) {
+=09=09=09is_tx =3D false;
+=09=09=09break;
+=09=09}
+=09}
=20
-=09/* No other channel has link; default to this one */
-=09return true;
+unlock:
+=09spin_unlock_irqrestore(&ndp->lock, flags);
+
+out:
+=09return is_tx;
 }
=20
 /* Change the active Tx channel in a multi-channel setup */
--=20
2.43.0


