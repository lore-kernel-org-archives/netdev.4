Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.64
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797263876;
	b=St7/g1mYKXUUWc+qeMZNgCzgJ+YC6FyxL/1S51qzZsXHQehPgjQXtZbhe/3dadLcfR5m
	 hna39/VJXVZ0WNIZ3iPT2b+nVe1Y4OOFoEI8hbjTVvZjN3RaXshm0anx1B6X/812TX0NC
	 ozR4s4yYFEyw+J4DTs/GLb0mmnfAt1faBWkjuWfqi9iOo+etLTkjENqvQ6zMmQVlgCjTW
	 AiD3OFeURz8CLtJ9KwQ1okUBwcoYJXYe1JvcyxUIKdwJQ4wcJypCqXMP6pIMX5zikxlkg
	 xSSev8slwoFB/vDDjljM8T0KXpxqKieVddoInAYhRvfFpM/67Wb2NdgVE4FWyA3sMIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263876;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=t79hgRA7ssKIdmAYD/oooPlXcLOKIKpXi4zW+TXFJB0=;
	b=mWqHUpFHHZnUOs5qvR5gAXK0wO1BxWZe71hiL+RImxGEjg+7oMOXeHdLxH9xT1ZrEVGi
	 geHo4k5AevM4OjXl8OeTkGmWXbcW/djdhpZ7/R94q6GxzKSnumI9mVsff4M06/I3UPSiL
	 cMg0tW/EnV/nnGCZX1gFLYYGmEn7ZywgHk+Bt4rqlNxFr52Hps5sp5FAxsj76rSS5a++8
	 FN4v/vJu+TegaYhxLEkD8gj0qbcHA4ULsHssHY3lvC8QLzfx+DcW7aMCr5XTr/dcoj97g
	 Eyc1JsLoF8phG6JRKrjHwYda2jc7plTezvnoe/P3FPXRmLJY+Uuc4A7c/mTnt5uvi/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=YyILkLG7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.64
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010064.outbound.protection.outlook.com [52.101.46.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 493C3606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 15:57:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 493C3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=YyILkLG7
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rNjavDKWSzYXepfqTCmxIVyEv+IWLhA17VBL9Z2SLzN+LXJhyw1vFiLtPW53z4WtAmzpqOx2oAeGbANDwSjKbiryL3J1Yy89eIRJJTSbOL7ppfMEgrZM5pdXxPNe8lCy18v4+GNWryMdJiy08zXw8hYJfaNDBnKUv+49uqsnBRyZFUQGeP+j4L3FJqX890UcQucM/EnueFk7GrNxD7mYNJfpZT30GaWzU+2LBtdQWOfGBnSR8euvpm5Iccb2Q4/yBGYGyAXGgdKHVMEqbySbwdmwYrPf/e25aTbCPZf81aANHrAFcnRoJhwooyxH2XAtudRhVp1QgPmIpUJjlcOhHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=t79hgRA7ssKIdmAYD/oooPlXcLOKIKpXi4zW+TXFJB0=;
 b=v7z/ONuH8YNPUDcQaugLeh+moXKzqlMb9VA6bpMkjIitRJq1IZk6zM4kgIUpQIUnIJ8iJCfIVngKiyotdxUoXGPvMu7jyHEVqTHb8FB07QoNUU23GzgvzF+CrsTS2mP6ULOySHR4MfuY6ysNlRen1Lye3yDVy7oNRrQtChapfgvuHMVQk17cNcNIX9/BKNCTPZjTQNx7c1kG45tf5M2G8t8gaA9QTkrN6/XSxKVyeBnZ6ZDpUxzFCjJOU3Q+VQkpomJINjGYjaeyXOmjcpfYd2/OtjN36vOvW5MC51lwWDHyaMadd7JDK+4auQOpHZaOGVrW3NXY/qUSxY3vZFpmDA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=resnulli.us smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=t79hgRA7ssKIdmAYD/oooPlXcLOKIKpXi4zW+TXFJB0=;
 b=YyILkLG7dCJTgLj3ulZsJy9Sp9jKZ09+USNgXXGxJcUZQl7WXbl32QrA4nynQZgWXT5bVdYMmGojd59ZyD63ZnxN9L9ylUvTpZREBO/eODQBMTFQJB8Ll8fDx0uETBp0M0gNsvafWwmihTrD/eTnhBp9+T5ThAHeDGDF7VjEURyxTP/dGgWUYp8VRbvvGSJzqCapFJMymnU1WFYSdTD+oGx/fjqF0xJr38YqrHHKDqSq9yI3pdmdirGQ8sFV/2SuA/pMswMxyrMT1evJglO+nC58PiuJdd/1Zd5jYjYkXXGJ1oU9MI3k06cyOIrxJWd28/dApI7hZAEtextwhOhd8A==
Received: from PH7P220CA0079.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:32c::27)
 by SA1PR12MB8119.namprd12.prod.outlook.com (2603:10b6:806:337::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 15:57:43 +0000
Received: from PH1PEPF00062F24.namprd02.prod.outlook.com
 (2603:10b6:510:32c:cafe::44) by PH7P220CA0079.outlook.office365.com
 (2603:10b6:510:32c::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Mon,
 14 Dec 2026 15:57:42 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 PH1PEPF00062F24.mail.protection.outlook.com (10.167.243.53) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 15:57:42 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 14 Dec
 2026 07:57:17 -0800
Received: from fedora.mtl.labs.mlnx (10.126.230.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 14 Dec
 2026 07:57:14 -0800
From: Carolina Jubran <cjubran@nvidia.com>
To: <jiri@resnulli.us>, <netdev@vger.kernel.org>
CC: <davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
	<pabeni@redhat.com>, <willemb@google.com>, <horms@kernel.org>,
	<dlinkin@nvidia.com>, <vladbu@nvidia.com>, <cratiu@nvidia.com>
Subject: [PATCH net] devlink: rate: Destroy nodes children first in devl_rate_nodes_destroy()
Date: Mon, 14 Dec 2026 17:55:59 +0200
Message-ID: <20261214155559.2704596-1-cjubran@nvidia.com>
X-Mailer: git-send-email 2.38.1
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
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail202.nvidia.com (10.129.68.7) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH1PEPF00062F24:EE_|SA1PR12MB8119:EE_
X-MS-Office365-Filtering-Correlation-Id: e35404a3-58f8-4ded-4d5e-08df59fafc7f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|36860700016|23010399003|82310400026|18002099003|261102130727099003|10067099003|56012099006|261028144727099003|261102123227099003|261009223027099003|261021121427099003|261021123027099003|261022105027099003|261026121527099003|261026140227099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	7hCVUdJr10z9Y9TDl3Is6c8JDg/qebkUgiu+ELrs3KmBbHLHs+gr0cv4sPMflU85hj/WtjrFG5KNClrJSfPayvVJ/j2u+/4bV3KSAu7jJPTsAZWGZq/hAzfH0r8LL57OCyertdPzhf4yslAdRe2idpC3sCXswYLqHpHZlygzf9MiHGT7/JXFI27keuChjSTtYi1pgByb0MF172GGrVhpQ7vLxxye8hBCQ25r+eEv4xNmFEjvtomNBTQU/FEO9vqTCo4hsBNAxr+EAUlzSqj/JH222pKZld2TYtXMXawOsWXpnYcecvlxp0S6jh4o9mfD5akNqhqunSwWdOdH8g/LRfEDFK8to41SPrA3MkHMEs6Zd6k6wh8obzccT3FZbdagbYhZSymbxu4BSxRFTVn9Nz/xigc21g5lBYuY/QRbZrv8VPD6CxFIOH7pH2mc/q9xTayENh2UuaC889YfHfoDGOaVfz41aaLRqLi5Rljya3wtC8l6VSVh1PklmZq1T9Ztho1Hg8NKD35rynBMEf2OGATjmn5quk0/XT2FqCFnvt3ndM6kPlduus2Y1E5Myuz8eIi54+EsfJGC4TtprZxWdzraGtLKKQLpi0b0d6JmUZEVi8D1y76Kdc2Js34t8Lv+nM6Ennchv/Cc3Omn9BvSg6PPVfi3s+9wxgfAWIQfsx7wJZorNzH1C87OYH6S/6HWIlM2Oe3ulRUgBJvlWOnbcA==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(1800799024)(376014)(36860700016)(23010399003)(82310400026)(18002099003)(261102130727099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261009223027099003)(261021121427099003)(261021123027099003)(261022105027099003)(261026121527099003)(261026140227099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	BHN2wdouvcO4ZMSD24f7rAM6JMmbc/UO/gbSFUyRG1Gsj8U87qtMk5mybZR59TDmysjU3kdMY3ZMN+Os0bDfNmQMhZcW08/hi49qU3Frkt5KR3A6gvBvSGYbeMUg991rDeeXT/LfKYHDJhRRCn3YiOlvUUVs1K1PIAuOfyEGgJep2E+56KArAigAY8C6/YCVgkW158VOC+c/dWNK/r4diKfdCPze0ax0wskmpAzvBfRjuM1IgGFzfMCRb44BBleJYIfUNbzJlNxUD51cSc7uCMZjC04csn8jo0jKQjvCb+oktP1Dclupxe0bEAtREgwhJTfOmH5fy2IDmxgBTa3MhU6HWYAsGX+wF+BtehYEAnx5EJ8kNiombb8HJekI6Z2dPcHonrfqHveOaAxKPjKPe4b/+gqwMRzqYSyVRlJjvNdY0Oyy80g8Vs/TMr3niUXQ
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 15:57:42.1768
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e35404a3-58f8-4ded-4d5e-08df59fafc7f
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH1PEPF00062F24.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB8119

Drivers call devl_rate_nodes_destroy() on teardown. It first unsets the
parent of all rate objects associated with the devlink instance being
removed, then deletes all rate nodes.

Unsetting the parent of a node with children fails, leaving rate nodes
behind.

Fix this by:

- Unsetting the parent only of rate objects that are not being removed.

- Removing nodes in reverse topological order by iteratively deleting
  empty nodes before their parents.

- Warning if any nodes remain after the removal process.

Fixes: d75559845078 ("devlink: Allow setting parent node of rate objects")
Signed-off-by: Carolina Jubran <cjubran@nvidia.com>
Reviewed-by: Cosmin Ratiu <cratiu@nvidia.com>
Reviewed-by: Jiri Pirko <jiri@nvidia.com>
---
 net/devlink/rate.c | 37 +++++++++++++++++++++++++++++++------
 1 file changed, 31 insertions(+), 6 deletions(-)

diff --git a/net/devlink/rate.c b/net/devlink/rate.c
index e727c8b8b33e..66c2a47605a7 100644
--- a/net/devlink/rate.c
+++ b/net/devlink/rate.c
@@ -989,6 +989,7 @@ void devl_rate_nodes_destroy(struct devlink *devlink)
 	struct devlink_rate *devlink_rate, *tmp;
 	const struct devlink_ops *ops;
 	struct devlink *rate_devlink;
+	bool nonempty, changed;
 
 	devl_assert_locked(devlink);
 	rate_devlink = devl_rate_lock(devlink);
@@ -999,6 +1000,13 @@ void devl_rate_nodes_destroy(struct devlink *devlink)
 		     devlink_rate->parent->devlink != devlink))
 			continue;
 
+		/* Nodes of this devlink are deleted below, so only leaves
+		 * and nodes of other devlinks, need their parent unset.
+		 */
+		if (devlink_rate->devlink == devlink &&
+		    devlink_rate_is_node(devlink_rate))
+			continue;
+
 		/* This could destroy rate objects on other devlinks in the
 		 * same hierarchy under 'rate_devlink'. This is safe because
 		 * the shared common ancestor is locked so there can be no
@@ -1016,16 +1024,33 @@ void devl_rate_nodes_destroy(struct devlink *devlink)
 		devlink_rate->parent = NULL;
 	}
 	ops = devlink->ops;
-	list_for_each_entry_safe(devlink_rate, tmp, &rate_devlink->rate_list,
-				 list) {
-		if (devlink_rate->devlink == devlink &&
-		    devlink_rate_is_node(devlink_rate)) {
-			ops->rate_node_del(devlink_rate, devlink_rate->priv, NULL);
+	do {
+		nonempty = false;
+		changed = false;
+		list_for_each_entry_safe(devlink_rate, tmp,
+					 &rate_devlink->rate_list, list) {
+			if (devlink_rate->devlink != devlink ||
+			    !devlink_rate_is_node(devlink_rate))
+				continue;
+
+			nonempty = true;
+
+			/* Still has children, delete it in a later pass. */
+			if (refcount_read(&devlink_rate->refcnt) > 1)
+				continue;
+
+			changed = true;
+
+			ops->rate_node_del(devlink_rate, devlink_rate->priv,
+					   NULL);
+			if (devlink_rate->parent)
+				refcount_dec(&devlink_rate->parent->refcnt);
 			list_del(&devlink_rate->list);
 			kfree(devlink_rate->name);
 			kfree(devlink_rate);
 		}
-	}
+	} while (changed);
+	WARN_ON(nonempty);
 	devl_rate_unlock(devlink, rate_devlink);
 }
 EXPORT_SYMBOL_GPL(devl_rate_nodes_destroy);
-- 
2.38.1

