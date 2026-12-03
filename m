Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.76.5.236
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796285633;
	b=Ldix25+nswoZ2J7uR0E0eymcELSbtLkVaHEs+7XddTZEckRNhtXsYnm4X177zDjh28Lz
	 9GkKdZ5noVgEdDKPsOKayeNpeH9qFZsmZa8qNdfPo17WzexDio4BjXXTA3CAuOp1cMVP7
	 hhWtp+wyyZhCyg9a0OIPTjRnr6OMh8DxbRbXBgRXGno2xpsUtDGGJl8BR4IW98xtolQTT
	 uv7CVpGlcpo5o2NOKZBEJGaLml/edOkEqgHEL+CkSKIEptWCPIjvl/FVsZQ2297/5TxCu
	 owdYyvI6VN1t01F3RsDEH3oKTfSqf1hQEqYRrxtWDeEWOHGT3psgQozZLNJhXSTucVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796285633;
	h=DMARC-Filter:X-MD-Sfrom:X-MD-SrcIP:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:DKIM-Signature;
	bh=UHvep8DA+U/KX76so6Q+hgxyHpf8uuln3BFv9MXZ0Bo=;
	b=t3tIyhsXchOFrgsTcKGyr48g+hxvxdh3U64Mlc0B5t1WEop1eBKMQZR04qdeepZTknHK
	 2wUASnxdbbptjRujYhQI9zFoaP4Uz3Aqkp/d0cRiEa0aVU6ZpZ3gvx5UQpjjCYTowZvp5
	 suMEY6QRlwCkuYFszXYtECE9JSCVphoJhs3p0EtvGEzzV42o2/L8fowRcCqrueTfL8zC8
	 gBeEqGPBt3l3Cvv0ztg8sVzh4CcbbnXjmZkWit5rz7DOW+dX19zNqCF9K8l9Eq1uvy6ka
	 lFE6P/w1fN51HUQGSNa1sdNqpWG8MxGwQoEa69MyOnCluAqdGYh2lA1uwM4dBBg4FnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baidu.com;
	spf=pass smtp.mailfrom=baidu.com;
	dkim=pass header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=T4Z11D4P;
	arc=none smtp.remote-ip=180.76.5.236
Received: from outbound.baidu.com (outbound.baidu.com [180.76.5.236])
	by smtp.subspace.kernel.org (Postfix) with SMTP id B430A606A322
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 08:13:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B430A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=baidu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baidu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=T4Z11D4P
X-MD-Sfrom: lirongqing@baidu.com
X-MD-SrcIP: 172.31.50.47
From: lirongqing <lirongqing@baidu.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>, Przemek Kitszel
	<przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S
 . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub
 Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Dave Ertman
	<david.m.ertman@intel.com>, Daniel Machon <daniel.machon@microchip.com>,
	<intel-wired-lan@lists.osuosl.org>, <netdev@vger.kernel.org>
CC: Li RongQing <lirongqing@baidu.com>
Subject: [PATCH,net,v2] ice: Fix uninitialized ndlist in ice_lag_rebuild()
Date: Thu, 3 Dec 2026 16:13:38 +0800
Message-ID: <20261203081338.2175-1-lirongqing@baidu.com>
X-Mailer: git-send-email 2.17.1
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-ClientProxiedBy: bjkjy-exc4.internal.baidu.com (172.31.50.48) To
 bjkjy-exc3.internal.baidu.com (172.31.50.47)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=baidu.com;
	s=selector1; t=1796285628;
	bh=UHvep8DA+U/KX76so6Q+hgxyHpf8uuln3BFv9MXZ0Bo=;
	h=From:To:CC:Subject:Date:Message-ID:Content-Type;
	b=T4Z11D4PCl10p/cc/K7SISmIdlLCoZURv4ZFufLKowT+pbRiUXxJfL5h/FLDcFRwy
	 R0NchZgB4a8cnIeYUBKG0VNpf4EIHqTxW63QNt8znsGDLFr2mmr0X45allcLdK1u2F
	 H9YbHLbmQDP/PW/VtuGJM/bbMaqZgaB9Ixt9ZtpgHWjwXDTu5AEuBeoCAU5RiY6uTp
	 snSKZbnupxrFWMaUZj+1xzzVd0mifklpdDSln3Fqqu6hzX2/i8doXlXOx7C0/MEVKn
	 DwEXyhIfDpCGQ7J6nurm9clVJ3JDOA4Y9AAuTGn6QszmVU/hLxbt/sitNvSogDlqWe
	 j8HQqwm3RO/Zg==

From: Li RongQing <lirongqing@baidu.com>

ice_lag_rebuild() only populates ndlist on the non-primary path, yet it
unconditionally passes ndlist to ice_lag_destroy_netdev_list() on exit.
When rebuilding on a primary interface, ndlist.node is never initialized
and the cleanup path walks uninitialized stack memory, passing bogus
pointers to kfree().

Keep ndlist local to the block that actually needs it and build, use and
destroy it there. This removes the need to initialize a list head that
the primary path never touches.

Found by code review and compile-tested only

Fixes: 3579aa86fb40 ("ice: update reset path for SRIOV LAG support")
Signed-off-by: Li RongQing <lirongqing@baidu.com>
---
Diff with v1: move ndlist to the needed block

 drivers/net/ethernet/intel/ice/ice_lag.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_lag.c b/drivers/net/ethernet/intel/ice/ice_lag.c
index 08a17de..8f78380 100644
--- a/drivers/net/ethernet/intel/ice/ice_lag.c
+++ b/drivers/net/ethernet/intel/ice/ice_lag.c
@@ -2699,7 +2699,6 @@ void ice_deinit_lag(struct ice_pf *pf)
  */
 void ice_lag_rebuild(struct ice_pf *pf)
 {
-	struct ice_lag_netdev_list ndlist;
 	struct ice_lag *lag, *prim_lag;
 	u8 act_port, loc_port;
 
@@ -2712,8 +2711,11 @@ void ice_lag_rebuild(struct ice_pf *pf)
 	if (lag->primary) {
 		prim_lag = lag;
 	} else {
+		struct ice_lag_netdev_list ndlist;
+
 		ice_lag_build_netdev_list(lag, &ndlist);
 		prim_lag = ice_lag_find_primary(lag);
+		ice_lag_destroy_netdev_list(lag, &ndlist);
 	}
 
 	if (!prim_lag) {
@@ -2746,7 +2748,6 @@ void ice_lag_rebuild(struct ice_pf *pf)
 
 	ice_clear_rdma_cap(pf);
 lag_rebuild_out:
-	ice_lag_destroy_netdev_list(lag, &ndlist);
 	mutex_unlock(&pf->lag_mutex);
 }
 
-- 
2.9.4

