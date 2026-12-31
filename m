Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798751851;
	b=E95yciYIkzT2ELKXEQZpKRvNUrmeVJy5sf3P4Odm2brIdOEPOungaa0xvo8HTXa8nLe1
	 r07sLatw/4nuoNV3rALIQP0/G7XK7Ap+wfgDtAfxcrRula40l+T0yJl50lmwhFugj9oha
	 3e0M11OIsSElCxfqj22p6P294G9ZnhDjY/pjs1xMoa2mnF8+QAqyJullO13raR1AQi5i9
	 JHDoGt/LRWxVEAh7F6mYv8mI7jVsrcBtVB1vc7d4DyNlNAX95oPwcmZqhQU7q3CMTe326
	 iPQKGdwxytxUBmSfZAYRnZJ0VO/nufgxnDDd8v7c/h//eQftyR+ryywxrvThwMaP6gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798751851;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=8UVqske3j07SVojEMVy8VeIGznGZKQJLbXi66XDRFHQ=;
	b=thktRiSRRu4sepK36jM0VM0EWrFstiEUFdlgTknjz72BGqoZy0wnqRHRxJAdxbhi2Bvr
	 01V2SlgEIhb5L44sOgiiTHmYckmLFpC+wrsPjCgROimJRaOcTIK4LFDWCH2uSmY1cfFbF
	 p3kknX30oKIwPRR4XY8cUQuwk1azumQkqcpK1aOU/zCm0KyZjDykBPfonSco0NOtxOj/q
	 huPEv5QZ2l/tpPmFXuXu88hY7FOVMu1hx5MV4lb6aq8vJmysyp5Lotsuv5QdZsp/E25K5
	 T4cri4kvjDW/GQQr4y3yUlaJ1M9MDMxNxtig2+1W1Z5YU5opcG5RhppvJhy4WQmHjwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mo7LBQ6V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDEBB606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 21:17:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mo7LBQ6V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC1431F000C4;
	Thu, 31 Dec 2026 21:17:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798751851;
	bh=8UVqske3j07SVojEMVy8VeIGznGZKQJLbXi66XDRFHQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=mo7LBQ6V69x+6A9snYX49eQr8s1csfMy06O2e6XDKvplzzbhJu9jaz8VofQGLfKcr
	 IizRRQ3SE6DrXhOkCxvHfQrgowHkA2Djtzrlw2AB2AcJ4hSTHzt+JJ6AuwFnS9cYI5
	 qSFrhgoixpRTxE/84jHzwDg9otyQmHo9LFqk7E+AGCV5qYembhbut3jXw2VzG2/Ezn
	 yBTjL0RoAAYy1yMszzQngZpz6q0cYiEjnQLfV4e+AmFE8H74U6pfg2MTqngaSsIDxt
	 kdsQ03YykgyaGrc4hCYYZ04z2bC1oyfiZAlXmN/W72YG3XYYC9V+9KRzdZAJDXcQk3
	 7CaCy3rvKYMqw==
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 31 Dec 2026 22:17:21 +0100
Subject: [PATCH net v3 2/2] net: dsa: keep global DSCP mappings in sync
 with APP priorities
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-dcb-app-mask-v3-2-463ac8fb02d4@kernel.org>
References: <20261231-dcb-app-mask-v3-0-463ac8fb02d4@kernel.org>
In-Reply-To: <20261231-dcb-app-mask-v3-0-463ac8fb02d4@kernel.org>
To: Oleksij Rempel <o.rempel@pengutronix.de>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Thomas Graf <tgraf@suug.ch>
Cc: Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>, 
 netdev@vger.kernel.org, Linus Walleij <linusw@kernel.org>
X-Mailer: b4 0.16.0

When a switch sets dscp_prio_mapping_is_global, DSA replicates DSCP
APP entries to all user ports. The add path selects the highest bit
returned by dcb_ieee_getapp_mask(), but that helper only sees the
newest match. The delete path removes the mapping without checking
what remains.

For example, on a KSZ9893 with an empty APP table, add DSCP 5 at
priority 7, add it at priority 2, then delete priority 2. The APP
table still lists priority 7 but the switch has reverted to best
effort.

Use dcb_ieee_getapp_dscp_prio_mask_map() to select the highest priority
for a global mapping. Update hardware only when that priority changes,
but replicate every APP change. This also handles a downward replace,
where the lower priority is added before the higher one is removed.

If replication fails, restore the old mapping only if the driver
successfully changed it. Undo the local APP change on either failure
and preserve the original error. Check the full protocol and priority
before using them as a map index and bit number.

Only reselect the priority when DSA replicates APP entries across
ports. Otherwise a single port's APP table may omit mappings set
through other ports.

Fixes: 5f5109af4753 ("net: dsa: add support switches global DSCP priority mapping")
Signed-off-by: Linus Walleij <linusw@kernel.org>
---
 net/dsa/user.c | 127 +++++++++++++++++++++++++++++----------------------------
 1 file changed, 65 insertions(+), 62 deletions(-)

diff --git a/net/dsa/user.c b/net/dsa/user.c
index e0e583289640..b4204f96b5f0 100644
--- a/net/dsa/user.c
+++ b/net/dsa/user.c
@@ -21,6 +21,7 @@
 #include <linux/if_bridge.h>
 #include <linux/if_hsr.h>
 #include <net/dcbnl.h>
+#include <net/dscp.h>
 #include <linux/netpoll.h>
 #include <linux/string.h>
 
@@ -2293,49 +2294,87 @@ static int dsa_user_dcbnl_ieee_global_dscp_setdel(struct net_device *dev,
 	return err;
 }
 
-static int __maybe_unused
-dsa_user_dcbnl_add_dscp_prio(struct net_device *dev, struct dcb_app *app)
+static int dsa_user_dcbnl_program_dscp_prio(struct dsa_port *dp,
+					    struct dcb_app *app, u8 mask)
+{
+	struct dsa_switch *ds = dp->ds;
+
+	if (mask) {
+		if (!ds->ops->port_add_dscp_prio)
+			return -EOPNOTSUPP;
+
+		return ds->ops->port_add_dscp_prio(ds, dp->index, app->protocol,
+						  __fls(mask));
+	}
+
+	if (!ds->ops->port_del_dscp_prio)
+		return -EOPNOTSUPP;
+
+	return ds->ops->port_del_dscp_prio(ds, dp->index, app->protocol,
+					  app->priority);
+}
+
+static int dsa_user_dcbnl_change_dscp_prio(struct net_device *dev,
+					   struct dcb_app *app, bool del)
 {
 	struct dsa_port *dp = dsa_user_to_port(dev);
 	struct dsa_switch *ds = dp->ds;
-	unsigned long mask, new_prio;
-	int err, port = dp->index;
-	u8 dscp = app->protocol;
+	bool hw_changed = false;
+	u8 old_mask, new_mask;
+	int err, restore_err;
 
-	if (!ds->ops->port_add_dscp_prio)
+	if ((del && !ds->ops->port_del_dscp_prio) ||
+	    (!del && !ds->ops->port_add_dscp_prio))
 		return -EOPNOTSUPP;
 
-	if (dscp >= 64) {
-		netdev_err(dev, "DSCP APP entry with protocol value %u is invalid\n",
-			   dscp);
+	if (app->protocol >= DSCP_MAX || app->priority >= IEEE_8021QAZ_MAX_TCS)
 		return -EINVAL;
-	}
 
-	err = dcb_ieee_setapp(dev, app);
+	err = del ? dcb_ieee_delapp(dev, app) : dcb_ieee_setapp(dev, app);
 	if (err)
 		return err;
 
-	mask = dcb_ieee_getapp_mask(dev, app);
-	new_prio = __fls(mask);
+	/* Only replicated APP tables describe the entire shared mapping.
+	 * Otherwise pass the individual change to the driver as before.
+	 */
+	if (ds->dscp_prio_mapping_is_global) {
+		struct dcb_ieee_app_dscp_map map;
 
-	err = ds->ops->port_add_dscp_prio(ds, port, dscp, new_prio);
-	if (err) {
-		dcb_ieee_delapp(dev, app);
-		return err;
+		dcb_ieee_getapp_dscp_prio_mask_map(dev, &map);
+		new_mask = map.map[app->protocol];
+	} else {
+		new_mask = del ? 0 : BIT(app->priority);
+	}
+
+	/* A successful APP insertion or deletion toggled exactly one bit. */
+	old_mask = new_mask ^ BIT(app->priority);
+	if (fls(old_mask) != fls(new_mask)) {
+		err = dsa_user_dcbnl_program_dscp_prio(dp, app, new_mask);
+		if (err)
+			goto restore;
+
+		hw_changed = true;
 	}
 
 	if (!ds->dscp_prio_mapping_is_global)
 		return 0;
 
-	err = dsa_user_dcbnl_ieee_global_dscp_setdel(dev, app, false);
-	if (err) {
-		if (ds->ops->port_del_dscp_prio)
-			ds->ops->port_del_dscp_prio(ds, port, dscp, new_prio);
-		dcb_ieee_delapp(dev, app);
-		return err;
+	err = dsa_user_dcbnl_ieee_global_dscp_setdel(dev, app, del);
+	if (!err)
+		return 0;
+
+restore:
+	restore_err = del ? dcb_ieee_setapp(dev, app) : dcb_ieee_delapp(dev, app);
+	if (restore_err)
+		netdev_err(dev, "Failed to restore DSCP APP entry\n");
+
+	if (hw_changed) {
+		restore_err = dsa_user_dcbnl_program_dscp_prio(dp, app, old_mask);
+		if (restore_err)
+			netdev_err(dev, "Failed to restore DSCP priority mapping\n");
 	}
 
-	return 0;
+	return err;
 }
 
 static int __maybe_unused dsa_user_dcbnl_ieee_setapp(struct net_device *dev,
@@ -2351,7 +2390,7 @@ static int __maybe_unused dsa_user_dcbnl_ieee_setapp(struct net_device *dev,
 		}
 		break;
 	case IEEE_8021QAZ_APP_SEL_DSCP:
-		return dsa_user_dcbnl_add_dscp_prio(dev, app);
+		return dsa_user_dcbnl_change_dscp_prio(dev, app, false);
 	default:
 		return -EOPNOTSUPP;
 	}
@@ -2384,42 +2423,6 @@ dsa_user_dcbnl_del_default_prio(struct net_device *dev, struct dcb_app *app)
 	return 0;
 }
 
-static int __maybe_unused
-dsa_user_dcbnl_del_dscp_prio(struct net_device *dev, struct dcb_app *app)
-{
-	struct dsa_port *dp = dsa_user_to_port(dev);
-	struct dsa_switch *ds = dp->ds;
-	int err, port = dp->index;
-	u8 dscp = app->protocol;
-
-	if (!ds->ops->port_del_dscp_prio)
-		return -EOPNOTSUPP;
-
-	err = dcb_ieee_delapp(dev, app);
-	if (err)
-		return err;
-
-	err = ds->ops->port_del_dscp_prio(ds, port, dscp, app->priority);
-	if (err) {
-		dcb_ieee_setapp(dev, app);
-		return err;
-	}
-
-	if (!ds->dscp_prio_mapping_is_global)
-		return 0;
-
-	err = dsa_user_dcbnl_ieee_global_dscp_setdel(dev, app, true);
-	if (err) {
-		if (ds->ops->port_add_dscp_prio)
-			ds->ops->port_add_dscp_prio(ds, port, dscp,
-						    app->priority);
-		dcb_ieee_setapp(dev, app);
-		return err;
-	}
-
-	return 0;
-}
-
 static int __maybe_unused dsa_user_dcbnl_ieee_delapp(struct net_device *dev,
 						     struct dcb_app *app)
 {
@@ -2433,7 +2436,7 @@ static int __maybe_unused dsa_user_dcbnl_ieee_delapp(struct net_device *dev,
 		}
 		break;
 	case IEEE_8021QAZ_APP_SEL_DSCP:
-		return dsa_user_dcbnl_del_dscp_prio(dev, app);
+		return dsa_user_dcbnl_change_dscp_prio(dev, app, true);
 	default:
 		return -EOPNOTSUPP;
 	}

-- 
2.98.0

