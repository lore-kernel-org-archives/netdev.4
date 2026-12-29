Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798517145;
	b=07QdTkTUr9RdG1ViAetLQDCONCD7qigmLQ/bo9Jqj2HJeKmZygWl9ut5FB7niiU/ko8l
	 EuP9CMfgo/zJgJzAZAjs0g2r7ItaJEu2BQhwZ18DBnTipl8VFWHYMlGILTTs2rCEt4LAc
	 DTzIxBLZ/kry8BoH937iMXQby91o1EqYK1htQefgJEj3hOwh0g1v1QDoH8fPOVprTIuRt
	 4ygP2mjIeHO40sdj7PdwYsXB2qgxWjfKnJRi7pyXeyNYNdvSW9hfneO8vfUX5lhomiFIT
	 JInc0cYjqHzmxWfer7GnEnt9YUAecYD3TimwcQs81sXzMP+uDduTaRO8sv4D15SGyiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798517145;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=v+rxQILdNygKBNxchfH1yyes4ycanGpZiStJOZ4Jx6w=;
	b=faE4WlVDPcGmuoB2QXnp+R3Y9haQDv1+VSf6q4HiHyrqT8tR5vQzCWc21EIyId+x/OsV
	 Fv9GQ09CQhO+8cCZ2W1uU7PiKIFMLP5XpwpbDftJTg1Q1QiYaIDBwPWJK9Cl6gWIxVtbr
	 ovwnqK706P84cZ3qLQ0wiZupovvDXCgIjuC0NTDICdr3UT0RegjHMveCzFGh8cyKm7VHL
	 1W7ZuwTCy6zgHKtFQTAfeSjk9g6N7vlRxfkumpheLyn78YpfWITihw3XVj72SlOC1idm+
	 HNK7x9G+iBO3UpLuMhysWl0/eiRtH14TzTkjtuMEf8mG+m3EkMYiy394ImUdPo5p8xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G0oQ3QjL;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AA37606A335
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 04:05:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AA37606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G0oQ3QjL
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f74b3a1c2bso40496735ad.1
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 20:05:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798517144; x=1799121944; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=v+rxQILdNygKBNxchfH1yyes4ycanGpZiStJOZ4Jx6w=;
        b=G0oQ3QjL65/1BYTaJ/fNkKwZwnVsqLWjpTwZxMKYkwjRf9u6k8K+DWME+CJmd6QO15
         kweeETSaUgj8k6IG+hrps+yvtqtdPKH4Usx9eSugvpJvq5Db1b0Qoef+Okswxn45eWNs
         wc8kUKXw4my8Ykwc/NOdebBx5A/54uPstZuy0Kjt9CvOrzjz7i4kvXnw0e/dfC7LqDKh
         B94YiikB/R513DSHDiuOP15X0k2srr0KmWempds+u2SOaUyOdDOEU9L1YKYu92O/+g6X
         jNJCqgU2dtmrS58phT6+b3n1gIDu+6sW0fZLqs+1ZGzahBECp8I/ty7wnqOVr87HsYQ0
         jR4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798517144; x=1799121944;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v+rxQILdNygKBNxchfH1yyes4ycanGpZiStJOZ4Jx6w=;
        b=KmkdAdY6MNKnPuPCcHMLmML6BYOwGPLp7WBHUyfGC80yYd4nFRiWRwjebB8XJmI3U6
         gm10YfWPFiV8bexUAuGE89Ojh+xHsPQozZRDEC3utn1cUfy+XtF1SNz+6azA7D58bf2D
         S0+qTfX0mhtyUzh8/fir2ceP4UyXMoxt3adRQk2rjUFiO4JoXuNH/hlUfT+Sr5HB4TXo
         jgl8hCjKq6f8Fb+LiC34gToRTkIbhvcYO/+wf9l/45atxKZxAfZNc4kw4gEvccq4BJlT
         fZPVPOglJfgv62pLIGSxSs/lJ+JUKbgzUQ8j9mxPu/Dx2VCkon7OXML2VMIN3WxjMWNQ
         eDJQ==
X-Forwarded-Encrypted: i=1; AL+hErHab2RnxvNbI/h7hTOFkfxtFs335njvtj9un3UQtOVcwp2BGDyNLHnCVVRVAc/JxUijZ60duvc=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2jv1fwOhxtcQ3htwsu+tQt/XPRFrkbuVLIU/3zIDEoqAMKATA
	pO/6E/qqIKUALvxSXIBs2leMjF4KbruaK6x9R+z75OQrgqJSyWCrgi6J
X-Gm-Gg: AZFdTZdU47QJAkz3zrUf/d8kCzlbPW5/6C8yqePTj68HfHmPgtd6rZ4eFvHIJKfUKCY
	e+00lQJVrbcrbmqpHD2S6QE9O2mkVQH4mgzb0UgJpmpqKx4Xtt0PRwz5IScM8iTMQtRsCpKM35B
	xyRsmOnZ7eo11LRZm8PA4GbCl0zizxpKnROxwQH8PlzjKKRKXQtWPl+Ny4vFOYgN44Cj/oNP9Dv
	m6A/szczmNzGqE5MlTpAsEtWUoWAaOkWftA1PEd6P0Mm47MAMVTqNt6fvjz8GtF7eO/kWK86xJp
	gacxajn7kCTAKndM9g+j5i5qCs/IEj+PewbCjh5i3s9j4njOvorIxTjH7L5GJfFkawB61Jf3NWa
	2d0OEk6YYgp0QtSC/5MYtAsrddFyxLBX9CAELDkxfOKQFkVeBAtaGdM0URhNwo4gL/BQbxPqtnM
	GV0PQT+aby9AnO1JxIkhQoMyzmYsZIg54nYjl2IPWDHmvk9bPeG449kp2DSv1aXuCrtZSzzhjEf
	tqfHS2TLXFruAhcKPZBh5pYJfGe8F5cgGUx6yumq/5+3J98kZPs5Snn5pMpgfj3+c5bAjn9P3m7
	V+RRW5quH2poCLN/OTbd5opxr4r2QbB1gV4guEoHWGGHKO/YXQUr/HK0Jb6c4hU4LaEqUIbOIXI
	cRuzN
X-Received: by 2002:a17:902:e5c7:b0:2ef:e864:e0fd with SMTP id d9443c01a7336-2f7720fd023mr186864045ad.5.1798517144083;
        Mon, 28 Dec 2026 20:05:44 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f840ff1855sm12807465ad.51.2026.12.28.20.05.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:05:43 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: Jakub Kicinski <kuba@kernel.org>,
	Simon Horman <horms@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Baowen Zheng <baowen.zheng@corigine.com>,
	Louis Peens <louis.peens@corigine.com>,
	oss-drivers@corigine.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>
Subject: [PATCH net v2] nfp: flower: fix qos_stats_work deadlock
Date: Tue, 29 Dec 2026 12:05:38 +0800
Message-Id: <20261229040538.185120-1-xyangxi5@gmail.com>
X-Mailer: git-send-email 2.34.1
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

nfp_flower_setup_meter_entry() holds meter_stats_lock while
nfp_flower_del_meter_entry() calls cancel_delayed_work_sync() on
qos_stats_work when qos_rate_limiters drops to zero. If
update_stats_cache() is running and waiting for meter_stats_lock,
deletion deadlocks waiting for the worker.

Synchronous cancellation is not needed on deletion (meter table walks
and removals use meter_stats_lock, VF representors use RCU, and removals
while other limiters remain already race with stats requests), while
nfp_flower_qos_cleanup() still drains the work on teardown. Since VF and
meter paths update qos_rate_limiters under different locks, switch both
to cancel_delayed_work() and protect qos_rate_limiters and the workqueue
start/stop/rearm under qos_stats_lock so an in-flight worker cannot
rearm while the count is zero.

Found by static analysis and verified with lockdep in QEMU using a
synthetic driver harness, which reproduced the deadlock before the fix.
Not tested on physical NFP hardware.

Fixes: 776178a5cc67 ("nfp: add process to get action stats from hardware")
Cc: stable@vger.kernel.org
Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
---
Changes in v2:
- Switch deletion to cancel_delayed_work() instead of dropping
  meter_stats_lock (Jakub Kicinski), and protect qos_rate_limiters and
  workqueue start/stop/rearm under qos_stats_lock.
- Fix Fixes: tag to 776178a5cc67, add testing details, and Cc blamed
  commit authors.

v1: https://lore.kernel.org/netdev/20261218060909.55086-1-xyangxi5@gmail.com/

 .../ethernet/netronome/nfp/flower/qos_conf.c  | 43 ++++++++++++-------
 1 file changed, 28 insertions(+), 15 deletions(-)

diff --git a/drivers/net/ethernet/netronome/nfp/flower/qos_conf.c b/drivers/net/ethernet/netronome/nfp/flower/qos_conf.c
index 8c7d838..ccaf3a3 100644
--- a/drivers/net/ethernet/netronome/nfp/flower/qos_conf.c
+++ b/drivers/net/ethernet/netronome/nfp/flower/qos_conf.c
@@ -161,6 +161,25 @@ static int nfp_policer_validate(const struct flow_action *action,
 	return 0;
 }
 
+static void nfp_flower_qos_stats_get(struct nfp_flower_priv *fl_priv)
+{
+	spin_lock_bh(&fl_priv->qos_stats_lock);
+	fl_priv->qos_rate_limiters++;
+	if (fl_priv->qos_rate_limiters == 1)
+		schedule_delayed_work(&fl_priv->qos_stats_work,
+				      NFP_FL_QOS_UPDATE);
+	spin_unlock_bh(&fl_priv->qos_stats_lock);
+}
+
+static void nfp_flower_qos_stats_put(struct nfp_flower_priv *fl_priv)
+{
+	spin_lock_bh(&fl_priv->qos_stats_lock);
+	fl_priv->qos_rate_limiters--;
+	if (!fl_priv->qos_rate_limiters)
+		cancel_delayed_work(&fl_priv->qos_stats_work);
+	spin_unlock_bh(&fl_priv->qos_stats_lock);
+}
+
 static int
 nfp_flower_install_rate_limiter(struct nfp_app *app, struct net_device *netdev,
 				struct tc_cls_matchall_offload *flow,
@@ -277,10 +296,7 @@ nfp_flower_install_rate_limiter(struct nfp_app *app, struct net_device *netdev,
 		}
 	}
 	repr_priv->qos_table.netdev_port_id = netdev_port_id;
-	fl_priv->qos_rate_limiters++;
-	if (fl_priv->qos_rate_limiters == 1)
-		schedule_delayed_work(&fl_priv->qos_stats_work,
-				      NFP_FL_QOS_UPDATE);
+	nfp_flower_qos_stats_get(fl_priv);
 
 	return 0;
 }
@@ -314,9 +330,7 @@ nfp_flower_remove_rate_limiter(struct nfp_app *app, struct net_device *netdev,
 	}
 
 	memset(&repr_priv->qos_table, 0, sizeof(struct nfp_fl_qos));
-	fl_priv->qos_rate_limiters--;
-	if (!fl_priv->qos_rate_limiters)
-		cancel_delayed_work_sync(&fl_priv->qos_stats_work);
+	nfp_flower_qos_stats_put(fl_priv);
 	for (i = 0 ; i < NFP_FL_QOS_TYPE_MAX; i++) {
 		if (i == NFP_FL_QOS_TYPE_PPS && !pps_support)
 			break;
@@ -458,7 +472,11 @@ static void update_stats_cache(struct work_struct *work)
 	nfp_flower_stats_rlim_request_all(fl_priv);
 	nfp_flower_stats_meter_request_all(fl_priv);
 
-	schedule_delayed_work(&fl_priv->qos_stats_work, NFP_FL_QOS_UPDATE);
+	spin_lock_bh(&fl_priv->qos_stats_lock);
+	if (fl_priv->qos_rate_limiters)
+		schedule_delayed_work(&fl_priv->qos_stats_work,
+				      NFP_FL_QOS_UPDATE);
+	spin_unlock_bh(&fl_priv->qos_stats_lock);
 }
 
 static int
@@ -591,10 +609,7 @@ nfp_flower_add_meter_entry(struct nfp_app *app, u32 meter_id)
 		return NULL;
 	}
 
-	priv->qos_rate_limiters++;
-	if (priv->qos_rate_limiters == 1)
-		schedule_delayed_work(&priv->qos_stats_work,
-				      NFP_FL_QOS_UPDATE);
+	nfp_flower_qos_stats_get(priv);
 
 	return meter_entry;
 }
@@ -613,9 +628,7 @@ static void nfp_flower_del_meter_entry(struct nfp_app *app, u32 meter_id)
 			       &meter_entry->ht_node,
 			       stats_meter_table_params);
 	kfree(meter_entry);
-	priv->qos_rate_limiters--;
-	if (!priv->qos_rate_limiters)
-		cancel_delayed_work_sync(&priv->qos_stats_work);
+	nfp_flower_qos_stats_put(priv);
 }
 
 int nfp_flower_setup_meter_entry(struct nfp_app *app,
-- 
2.34.1


