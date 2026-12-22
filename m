Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797957485;
	b=K8/Nc69YGY3AEwT6VLGpSRGYxYCAeqZFNxpi1vyFQdJxDIfZGyBb5/Ol2zeMxqyfvIQI
	 xR60caSdvjRFON6wsNWjviKIJrWFuw4p0hoX5T9T6W86+2MTk28G+dyb7DYicu+gqYnhO
	 OwYYBsFrq2TQVGPbJ70SanlNaAYpZmKG/Kr7iU4l3MiDgdVYPAYFQPjlKEV/yIPkoODVA
	 KganGsfIdt8v6lWvCfF8McJUzSY8NtwBNlpqTzK/2NJbL1VBUnfhfOB0pV25l443Dw99L
	 i29SbT5BhxMMAJMhR23F+tMbMYpmM+Ny0u1tAWzsmYtc4Y3faPAwtWUpwLqRUzvGGVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957485;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=DhFutOvG3k2z8rtxF9aqOi8mLVCGZ2dE1a97M4lwC4w=;
	b=bVdg99b6aZK+B1dbNx/YBkrHs2nYzj93QdxVrz4J1tuDqdlPlfAOPDt9Mj8av/+B1uPb
	 xTHdkC5DIvDvUXcUPWaGGiAo01H8reSOzDslpMd/z0ZI8TjzCoQqb/D16gFvA6DnYg1JX
	 oZRtxcqCYs8EMjwbtkfT5h5MtAQgMOVlBElPL5weaMwoMa2Ylz0ZEY/5FaSj8feKLVaPq
	 H79nrVQ9o1NN+OuJVjQ6gYoIxTfuDWNcTVagB9IEGy2zddpldPCRZTxYlJ0ZfGeZ+Cs/w
	 Gp+wXkTzaXHjf5bUnHfTe7GdH8U8lgSTn0OcwsptTXjaDaB/Ah4Rl8JGUym+N4GoTHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="kA5St/Bv";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CF5D606A681
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 16:38:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kA5St/Bv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C1491F000DC;
	Tue, 22 Dec 2026 16:38:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797957484;
	bh=DhFutOvG3k2z8rtxF9aqOi8mLVCGZ2dE1a97M4lwC4w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kA5St/BvYH7m3Iop+iH2mBfEG26vyDjipvAJQL/q3pgskCnFec9iTCllk+Wrb9ams
	 exHykONAIYgZU+7LaHe9SXNnEVa3ru+LXpZ21yLV+nuHXyqZi/J7pi88EFTvmVM1nd
	 NnaGqj12frUP+K7Rb0y1xpciA66eg8rOJBDWyFyiuFT3wCsSEe+pystR9H0mWEFcez
	 Vu1ONvblctwEeH0CN14GZc/UpD61RorVX0n8UngEtCP85v9M8S9scGC6fPmW+2qxas
	 maN+hQCxgy6vpf4e+5DsVRy99Z0fGQwjE7P1grY7+lgMaL1AqKD9stvUbZwfeoWI5W
	 gyg3jSOvXo6yA==
From: Jakub Kicinski <kuba@kernel.org>
To: davem@davemloft.net
Cc: netdev@vger.kernel.org,
	edumazet@google.com,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	horms@kernel.org,
	Jakub Kicinski <kuba@kernel.org>,
	willemb@google.com,
	kuniyu@google.com,
	ajit.khaparde@emulex.com
Subject: [PATCH net 4/4] rtnetlink: check netif_device_present() for bridge SELF ops
Date: Tue, 22 Dec 2026 08:37:53 -0800
Message-ID: <20261222163753.84577-5-kuba@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222163753.84577-1-kuba@kernel.org>
References: <20261222163753.84577-1-kuba@kernel.org>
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

Switching the mlx5 eswitch mode re-inits the registered uplink netdev.
The netdev is detached while the driver frees and re-allocates its
private state, but rtnl is not held the entire time, so bridge requests
can call into the half-initialized device.

mlx5e_bridge_getlink() and mlx5e_bridge_setlink() dereference
priv->mdev, which is NULL for part of the profile change. be2net's
bridge ops can race with the MCC queue being freed after the device
is detached for error recovery.

Skip detached devices in the dump and return -ENODEV from setlink
and dellink.

Discovered by searching for instances of missing netif_device_present()
checks, not able to trigger without kernel modifications.
Window where priv->mdev is NULL is very short.
Tested on CX7 HW: bridge link show run during eswitch mode changes
now skips the device instead of calling into the driver.

Fixes: a77dcb8c8ff0 ("be2net: set and query VEB/VEPA mode of the PF interface")
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
---
CC: willemb@google.com
CC: kuniyu@google.com
CC: ajit.khaparde@emulex.com
---
 net/core/rtnetlink.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/net/core/rtnetlink.c b/net/core/rtnetlink.c
index 9ce85498763f..f80345216719 100644
--- a/net/core/rtnetlink.c
+++ b/net/core/rtnetlink.c
@@ -5657,7 +5657,7 @@ static int rtnl_bridge_getlink(struct sk_buff *skb, struct netlink_callback *cb)
 		}
 
 		if (ops->ndo_bridge_getlink) {
-			if (idx >= cb->args[0]) {
+			if (idx >= cb->args[0] && netif_device_present(dev)) {
 				err = ops->ndo_bridge_getlink(skb, portid,
 							      seq, dev,
 							      filter_mask,
@@ -5791,6 +5791,8 @@ static int rtnl_bridge_setlink(struct sk_buff *skb, struct nlmsghdr *nlh,
 	if ((flags & BRIDGE_FLAGS_SELF)) {
 		if (!dev->netdev_ops->ndo_bridge_setlink)
 			err = -EOPNOTSUPP;
+		else if (!netif_device_present(dev))
+			err = -ENODEV;
 		else
 			err = dev->netdev_ops->ndo_bridge_setlink(dev, nlh,
 								  flags,
@@ -5866,6 +5868,8 @@ static int rtnl_bridge_dellink(struct sk_buff *skb, struct nlmsghdr *nlh,
 	if ((flags & BRIDGE_FLAGS_SELF)) {
 		if (!dev->netdev_ops->ndo_bridge_dellink)
 			err = -EOPNOTSUPP;
+		else if (!netif_device_present(dev))
+			err = -ENODEV;
 		else
 			err = dev->netdev_ops->ndo_bridge_dellink(dev, nlh,
 								  flags);
-- 
2.56.1

