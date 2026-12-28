Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798487577;
	b=el4MCD/Ji7GOl2drc5lQsJ/qd5A8B9VwEbOHcnxFZPseJ/0CKCFEYhyRPzh1rIDJ8kp3
	 XU9AW4vjHUYAFJc9STCfHDyWtYgsfI55NmKWuyw45NTnOWg1rPIzBt10jG5U5m9LyTztZ
	 3yRo27Ln8PUFr3e5/3/yhuABE8CnuBwqbP7Nga8SHHJ63WeAy9eihebEPfuF9iQSkgq/V
	 IPftPc9TNMaj18gKr+udAy+/ahP7GH9tVW+9Ej8EAJAwgJNkes7ywJLrZ1WSA3ZCmfyrj
	 yN0CuHJhwvp7nQAuLHMuwxqiQH6KBzvCOuQuoEnSgEidRGx46IWzGNO+UfTa8BETRtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798487577;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=pA430sSBhUgeOQvb9r31+oqttUsuPP4B6n58GyvTwIA=;
	b=1DWX+wXaZWW9tQ94wW7wl94QEOXlIglQbf5urQ4xuEMZncF1c3LPNgyFeR4Tc55gJuzj
	 K22f3mpo7zShUA9ctzEuvU+1TvxJcjC1LkbHvGjYiNV9Nc+Mt5MWXMI3f2q1CyC3nmWUo
	 MwOIlLY6Wryzq7EviN5cJ0bqTwcbz/lcbSAO9oj+6/H5eEbVcY+ya4IPx2swCVjOuSH22
	 g7UCLfbfSNF1+q9txeDBxoRJrtpmgwhP6IwAgE5CqqEpnkbnqoy+hGz1yB5kFJWk02fnz
	 AN/QvVOXJYdxbP8dKSwbS8ewOXHE6zVeRMQILt4SmJtciV6NF3wnyRR5zTxz8/OfvfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=my1Y93+F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FA46606A335
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 19:52:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=my1Y93+F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 875551F000DB;
	Mon, 28 Dec 2026 19:52:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798487577;
	bh=pA430sSBhUgeOQvb9r31+oqttUsuPP4B6n58GyvTwIA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=my1Y93+FG8HrAMnv5UqhxGpjlH2YpQxeVVpp34FrJ7dUKp+obEb8B3rc3yLdNQo+1
	 CNGRft6cjn5KEnf0YxTWA6XpjXc1JQQVMU0ycOXmF6VrgF05TxjFoKJcOjgmVD8WS7
	 JL8drFP5jnTp5j4+OKKj5uNRZ8ttYeq3CAcwQ1MuQEoXEEnYnyElWVdpuIQJMkyqBb
	 YKdb6ONkani2E0Rqt0H5wPyg2wO4V+wNiyrt2In7DRnyv9bmrC28bP0462PculKdL0
	 EiS2jnEvMnhrqNnfr4HpirIrjztZlB4BxwYvUDCczklO7UMEj2pW79xeKjhO0+lno7
	 jppHAp0HUK78g==
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 28 Dec 2026 20:52:46 +0100
Subject: [PATCH net v2 1/2] net: dsa: restore DSCP mappings from the
 remaining APP entries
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
Message-Id: <20261228-dcb-app-mask-v2-1-77f6b3258096@kernel.org>
References: <20261228-dcb-app-mask-v2-0-77f6b3258096@kernel.org>
In-Reply-To: <20261228-dcb-app-mask-v2-0-77f6b3258096@kernel.org>
To: Oleksij Rempel <o.rempel@pengutronix.de>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Thomas Graf <tgraf@suug.ch>
Cc: Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>, 
 netdev@vger.kernel.org, Linus Walleij <linusw@kernel.org>
X-Mailer: b4 0.16.0

Deleting a DSCP APP entry passes its priority directly to the driver's
port_del_dscp_prio callback, even when other priorities remain for the
same DSCP. If the deleted priority matches the hardware mapping, drivers
such as ocelot, ksz and yt921x clear it instead of selecting a remaining
priority.

This also breaks a downward "dcb app replace" once dcb_ieee_getapp_mask()
returns all matching priorities: adding DSCP 5 priority 2 alongside
priority 7 keeps hardware at 7, then deleting priority 7 clears the
mapping despite the remaining priority 2 entry.

Add a helper that programs the highest priority in the current APP mask,
or deletes the old mapping when the mask is empty. Use it after deleting
an APP entry and when rolling back failed additions or deletions. Restore
the local APP table before restoring hardware, including failures while
replicating a global DSCP mapping to other ports. Preserve the original
error and report failures of the restoration attempt.

This prepares DSA for the complete APP bitmap returned by the following
DCB fix. The existing single-match lookup still limits priority selection
until that fix is applied.

Fixes: 47d75f782206 ("net: dsa: report and change port dscp priority using dcbnl")
Signed-off-by: Linus Walleij <linusw@kernel.org>
---
 net/dsa/user.c | 82 +++++++++++++++++++++++++++++++++++++++-------------------
 1 file changed, 55 insertions(+), 27 deletions(-)

diff --git a/net/dsa/user.c b/net/dsa/user.c
index 041f9060c8ef..21d533c73bb3 100644
--- a/net/dsa/user.c
+++ b/net/dsa/user.c
@@ -2290,13 +2290,36 @@ static int dsa_user_dcbnl_ieee_global_dscp_setdel(struct net_device *dev,
 	return err;
 }
 
+/* Program the highest remaining APP priority, or remove the old mapping. */
+static int dsa_user_dcbnl_update_dscp_prio(struct net_device *dev,
+					   struct dcb_app *app, u8 old_prio)
+{
+	struct dsa_port *dp = dsa_user_to_port(dev);
+	struct dsa_switch *ds = dp->ds;
+	unsigned long mask = dcb_ieee_getapp_mask(dev, app);
+
+	if (mask) {
+		if (!ds->ops->port_add_dscp_prio)
+			return -EOPNOTSUPP;
+
+		return ds->ops->port_add_dscp_prio(ds, dp->index, app->protocol,
+						 __fls(mask));
+	}
+
+	if (!ds->ops->port_del_dscp_prio)
+		return -EOPNOTSUPP;
+
+	return ds->ops->port_del_dscp_prio(ds, dp->index, app->protocol,
+					 old_prio);
+}
+
 static int __maybe_unused
 dsa_user_dcbnl_add_dscp_prio(struct net_device *dev, struct dcb_app *app)
 {
 	struct dsa_port *dp = dsa_user_to_port(dev);
 	struct dsa_switch *ds = dp->ds;
 	unsigned long mask, new_prio;
-	int err, port = dp->index;
+	int err, restore_err, port = dp->index;
 	u8 dscp = app->protocol;
 
 	if (!ds->ops->port_add_dscp_prio)
@@ -2316,23 +2339,26 @@ dsa_user_dcbnl_add_dscp_prio(struct net_device *dev, struct dcb_app *app)
 	new_prio = __fls(mask);
 
 	err = ds->ops->port_add_dscp_prio(ds, port, dscp, new_prio);
-	if (err) {
-		dcb_ieee_delapp(dev, app);
-		return err;
-	}
+	if (err)
+		goto restore_app;
 
 	if (!ds->dscp_prio_mapping_is_global)
 		return 0;
 
 	err = dsa_user_dcbnl_ieee_global_dscp_setdel(dev, app, false);
-	if (err) {
-		if (ds->ops->port_del_dscp_prio)
-			ds->ops->port_del_dscp_prio(ds, port, dscp, new_prio);
-		dcb_ieee_delapp(dev, app);
-		return err;
-	}
+	if (!err)
+		return 0;
 
-	return 0;
+restore_app:
+	/* Restore the APP table before choosing the hardware priority. */
+	restore_err = dcb_ieee_delapp(dev, app);
+	if (!restore_err)
+		restore_err = dsa_user_dcbnl_update_dscp_prio(dev, app, new_prio);
+	if (restore_err)
+		netdev_err(dev, "Failed to restore DSCP priority mapping: %d\n",
+			   restore_err);
+
+	return err;
 }
 
 static int __maybe_unused dsa_user_dcbnl_ieee_setapp(struct net_device *dev,
@@ -2386,8 +2412,7 @@ dsa_user_dcbnl_del_dscp_prio(struct net_device *dev, struct dcb_app *app)
 {
 	struct dsa_port *dp = dsa_user_to_port(dev);
 	struct dsa_switch *ds = dp->ds;
-	int err, port = dp->index;
-	u8 dscp = app->protocol;
+	int err, restore_err;
 
 	if (!ds->ops->port_del_dscp_prio)
 		return -EOPNOTSUPP;
@@ -2396,25 +2421,28 @@ dsa_user_dcbnl_del_dscp_prio(struct net_device *dev, struct dcb_app *app)
 	if (err)
 		return err;
 
-	err = ds->ops->port_del_dscp_prio(ds, port, dscp, app->priority);
-	if (err) {
-		dcb_ieee_setapp(dev, app);
-		return err;
-	}
+	err = dsa_user_dcbnl_update_dscp_prio(dev, app, app->priority);
+	if (err)
+		goto restore_app;
 
 	if (!ds->dscp_prio_mapping_is_global)
 		return 0;
 
 	err = dsa_user_dcbnl_ieee_global_dscp_setdel(dev, app, true);
-	if (err) {
-		if (ds->ops->port_add_dscp_prio)
-			ds->ops->port_add_dscp_prio(ds, port, dscp,
-						    app->priority);
-		dcb_ieee_setapp(dev, app);
-		return err;
-	}
+	if (!err)
+		return 0;
 
-	return 0;
+restore_app:
+	/* The deleted entry need not have been the highest priority. */
+	restore_err = dcb_ieee_setapp(dev, app);
+	if (!restore_err)
+		restore_err = dsa_user_dcbnl_update_dscp_prio(dev, app,
+							      app->priority);
+	if (restore_err)
+		netdev_err(dev, "Failed to restore DSCP priority mapping: %d\n",
+			   restore_err);
+
+	return err;
 }
 
 static int __maybe_unused dsa_user_dcbnl_ieee_delapp(struct net_device *dev,

-- 
2.98.0

