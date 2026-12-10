Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796936671;
	b=IYZizfbGVA8tREfB8pvCX8NFsT2DqXGyvNcWJHeItWX6Z1OAMiuHEENLx843KOWbkQlc
	 1ZV6Cl8ima4kDlsLfvEUC9gtcLYQZB10IC6x5Qa965t1izAK5msxvg6zLykOTl1lrkbEe
	 lJoyJjvCx+8k2m4/jNV+ZNoY06Q6DEVrxK91Ic7l8gbmUabvnd/9fYDvje9eESgUJPLlA
	 Rw33Bj7FLw2zqCcA3Y0O3SHoFblAm9a4cpSNZ4acLG0U0qk/ZcAZIlVwVborGT54n0AVP
	 ZHvYhNBxPRuXRmYCjjOY8GluR/1wTr6RKg51N5g1jVjXvNIG3td/5EkEs/BFUBqTKxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796936671;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=p6rvZHtLQLfNyhriPBmD17NYiziqUe79xX57WmLmFNI=;
	b=L2kMT0aE2xg1qtEv/6/Js2h8LF4Mv3DqXrbLhAE4qP4CAXJqitKcUeYzKpfl0Dc9l7A5
	 5SLJW6LOZzfQk+mapzmLmkimcS1y7CVPeVcTMdrHO10MHuqLQ+dgHPK1kKI4ew6UgLmFS
	 TterCmC1O+b6p6ysctxs/P75zMHd6FCvACQ4FrklLMvNAV62TjReo/JOH2jqJpZJDUhmX
	 zB5DS+UqXbuhcc5gToj4gniU6m0GcImuxN27DcA1suMZ1XRQWIHYk01iOH+7byhqIZ/F7
	 iGUY2ZQukj0Sq08c3eoAEDM7iUd4TP1YGj/SBlfI+ZIgUdUKEeeecGuXvpPukJMYk4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HHZgUo70;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54468606A686
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 21:04:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54468606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HHZgUo70
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f0414c1062so774725ad.2
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 13:04:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796936671; x=1797541471; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=p6rvZHtLQLfNyhriPBmD17NYiziqUe79xX57WmLmFNI=;
        b=HHZgUo70yKIznAdf3qA6tI6+YH4lyDx7Rmv7vB6iXIuAGp7xX41w4fhGs6a4G3mR8g
         byA0HFhXn1Al5Ybfj+TOoSMWPLtTDjS+FmDRNOBvsh+WtejhXSgl0o715Aubnhzfrytl
         Q4Ka2ySTqN3dTGo0ovp+fPzJfO/n8JWIYdY95esTWMD1trrgr/ILQJ68Gx3y5lBoTU8Q
         JiYFS/s8zEdsScqYkFiop4u8A3UigzKsBEjRqCAHPS7+6H0zGrYRMedu3xNQ03E8yCBD
         ah3bCRc5vYNUSsO0drqksvzYklrX4IJtcNrbDr5Gu85k8/w7BEOeNAQKJ/1Sw2+AwNq5
         Phrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796936671; x=1797541471;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p6rvZHtLQLfNyhriPBmD17NYiziqUe79xX57WmLmFNI=;
        b=yajDL8qLZr5hGbMdeXXNdjUd5DPmOkuxVF0cQx3GqqmYZ5+rEd8Brz314bfxZT+7cs
         mk6Z4clCK0FePVsh3mvvakKDUWGssiJXMehhiSzO+vGXZjTST+TMQmmEKXHcCeFmwmF/
         QS4kV8JKHT2wTNIGqOjNxEKd6NuMYwnXAJ1DTCsSKgnSXU3EsuFNwP74UPTySDs3J60w
         znnYdot35ler63wAEPzqtHSLbA2cCoJGWcVqe6bNy6d56uePktG+grwJaWBtCdjahrgd
         RoZjoeSxCZMfMRu1l6FNSCEJA4OdSBe16z21nCXb9KRoRA0LCfN6K1j91ngSAjhyVVwE
         oxmg==
X-Forwarded-Encrypted: i=1; AL+hErENdZFWH23NCwPLOFQa9xOZ8w5uFLa5iE0CSaqffzniK9ZPzlstopGXOX2du1e6RjKCrib0+9I=@vger.kernel.org
X-Gm-Message-State: AB4q+uGf4sNelTZiS15lbZzFu3hpTYSOqgdvR0zXoeR4rf+ND49Dgb22
	ObgMPJuYmKRQuJ7WTUcMvuRtvYthFTGCO3XukQpWH9ZeG6NxbWe3xP3o
X-Gm-Gg: AZFdTZerfj6WssXuzzNqhdTWKb0Uquocd4YTO1Ua5Ckyxp+sBfbuTOqGVeKKkGGMgQh
	f9voCXKp0IizZUt0RKoXQRXGtGNanRTeyvXinNifbNJkwy2+y6wdE7dhBSEPyy4ethzOkTWeZbF
	1/cXBJh5TMstMPBFoHdfyskAvUomFZRVT1Zq+Cvv/Gwua8VmVfcaP3BIb2eXAdrweJS4cxeNy0b
	sDa2nvUWuNTT12xrHOR2wt4hv0yxi9hIMuf0LVBa47YD8vFADoBIY4CPv3d5DBicoGX8hgE4OPZ
	BAQrNXn/5glIisjs8Z2V6pL8L5L3cKPxwfypTfHgG9eGnx/OE61C95QioMp4rNnLYo7/oU1CM7o
	30WwAlThPgcfk8eftVTiXquEf0ZhS/DxQoHD7Zsfcr8BK9+A5esTOualFt7tDMlq9sTnp6uKX++
	VJ+vXIwEO+RyE56ma1ai/QTMpQOEeiVbfWjZrElZLae/gQl8czLPGzKm6kaQzwQnHzyomxD1ZBC
	1hPJD9Oiab1EaGBpzQu7iDkS4kmcHtO0NqfeyEWyZdlyHQ4+N220G+ygmlJqRPvOWaavGuxne+v
	sWEHG8jJy30nsUK3ekFYdmF8GybNcSr+Zw==
X-Received: by 2002:a17:90b:3944:b0:3b4:393:452a with SMTP id 98e67ed59e1d1-3b8ba7f3345mr201851a91.23.1796936670628;
        Thu, 10 Dec 2026 13:04:30 -0800 (PST)
Received: from localhost ([2a03:2880:7ff:5::])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e8087bad14sm53226b3a.48.2026.12.10.13.04.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:04:30 -0800 (PST)
From: Dimitri Daskalakis <dimitri.daskalakis1@gmail.com>
To: "David S. Miller" <davem@davemloft.net>
Cc: Saeed Mahameed <saeedm@nvidia.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Mark Bloch <mbloch@nvidia.com>,
	Leon Romanovsky <leon@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Cosmin Ratiu <cratiu@nvidia.com>,
	Carolina Jubran <cjubran@nvidia.com>,
	Dragos Tatulea <dtatulea@nvidia.com>,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	Dimitri Daskalakis <dimitri.daskalakis1@gmail.com>
Subject: [PATCH net] net/mlx5e: Hold netdev instance lock for XDP features on profile change
Date: Thu, 10 Dec 2026 13:04:29 -0800
Message-ID: <20261210210429.3191091-1-dimitri.daskalakis1@gmail.com>
X-Mailer: git-send-email 2.52.1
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

From: Dimitri Daskalakis <daskald@meta.com>

Switching the eswitch between legacy and switchdev re-inits the
registered uplink netdev, and mlx5e_nic_init() and
mlx5e_build_rep_params() update its XDP features holding only RTNL.
xdp_set_features_flag_locked() requires the instance lock, so lockdep
warns whenever the features change across the switch.

Take the instance lock inside RTNL, as mlx5e_attach_netdev() does right
after profile init.

This was verified on a host with a ConnectX-7 and lockdep enabled.
With an XDP program attached, legacy -> switchdev -> legacy:
  before: WARNING: ./include/net/netdev_lock.h:17 at xdp_set_features_flag_locked+0x65/0x70
  after:  no warnings

Fixes: 8f7b00307bf1 ("net/mlx5e: Convert mlx5 netdevs to instance locking")
Signed-off-by: Dimitri Daskalakis <daskald@meta.com>
---
 drivers/net/ethernet/mellanox/mlx5/core/en_main.c | 13 +++++++++----
 drivers/net/ethernet/mellanox/mlx5/core/en_rep.c  | 13 +++++++++----
 2 files changed, 18 insertions(+), 8 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
index 227695dfa51d..30f1eaba06a1 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
@@ -6047,7 +6047,7 @@ void mlx5e_destroy_q_counters(struct mlx5e_priv *priv)
 static int mlx5e_nic_init(struct mlx5_core_dev *mdev,
 			  struct net_device *netdev)
 {
-	const bool take_rtnl = netdev->reg_state == NETREG_REGISTERED;
+	const bool need_lock = netdev->reg_state == NETREG_REGISTERED;
 	struct mlx5e_priv *priv = netdev_priv(netdev);
 	struct mlx5e_flow_steering *fs;
 	int err;
@@ -6080,16 +6080,21 @@ static int mlx5e_nic_init(struct mlx5_core_dev *mdev,
 	mlx5e_health_create_reporters(priv);
 
 	/* If netdev is already registered (e.g. move from uplink to nic profile),
-	 * RTNL lock must be held before triggering netdev notifiers.
+	 * RTNL and the netdev instance lock must be held before triggering
+	 * netdev notifiers.
 	 */
-	if (take_rtnl)
+	if (need_lock) {
 		rtnl_lock();
+		netdev_lock(netdev);
+	}
 
 	/* update XDP supported features */
 	mlx5e_set_xdp_feature(priv);
 
-	if (take_rtnl)
+	if (need_lock) {
+		netdev_unlock(netdev);
 		rtnl_unlock();
+	}
 
 	return 0;
 }
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_rep.c b/drivers/net/ethernet/mellanox/mlx5/core/en_rep.c
index ca5da48626f6..a7c5678fd70d 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_rep.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_rep.c
@@ -847,7 +847,7 @@ static int mlx5e_rep_max_nch_limit(struct mlx5_core_dev *mdev)
 
 static void mlx5e_build_rep_params(struct net_device *netdev)
 {
-	const bool take_rtnl = netdev->reg_state == NETREG_REGISTERED;
+	const bool need_lock = netdev->reg_state == NETREG_REGISTERED;
 	struct mlx5e_priv *priv = netdev_priv(netdev);
 	struct mlx5e_rep_priv *rpriv = priv->ppriv;
 	struct mlx5_eswitch_rep *rep = rpriv->rep;
@@ -872,14 +872,19 @@ static void mlx5e_build_rep_params(struct net_device *netdev)
 		params->log_rq_mtu_frames = MLX5E_REP_PARAMS_DEF_LOG_RQ_SIZE;
 
 	/* If netdev is already registered (e.g. move from nic profile to uplink,
-	 * RTNL lock must be held before triggering netdev notifiers.
+	 * RTNL and the netdev instance lock must be held before triggering
+	 * netdev notifiers.
 	 */
-	if (take_rtnl)
+	if (need_lock) {
 		rtnl_lock();
+		netdev_lock(netdev);
+	}
 	/* update XDP supported features */
 	mlx5e_set_xdp_feature(priv);
-	if (take_rtnl)
+	if (need_lock) {
+		netdev_unlock(netdev);
 		rtnl_unlock();
+	}
 
 	/* CQ moderation params */
 	params->rx_dim_enabled = MLX5_CAP_GEN(mdev, cq_moderation);
-- 
2.52.1

