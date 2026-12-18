Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612508;
	b=s5vunQ+jOF/L3UEXpYcQcb7X1SC+eK3hDtS772ZMfQfTaVftwJjSlzPz1TgTWd9h9PaT
	 /cwY/VHA1NaVtRpWsEDXso1q96TErUtGTkDVfPBMylXn64bq0cyazHhs/bGyg3RlpOrK7
	 1fuUM3dk9lCB4QOqf1sQSlQgI5WDvO/n7T1FpdeTf2/p6gxuKHhb+5ELJKqXDTlhytDVr
	 FnXyOmtE5IgGRpESb5IzpAjKOA6A2dVhALMVbFz4ks83YD0YoCM4EKHDB+U06msxnEphz
	 krGPvbcBz7d/K6LLS4f3wVu3xqfW3sVRImTVE96yGmmITRX/4BC8pQoyg4ydGDsr/CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612508;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GB6ewKzWRm93kXmzoM3DxA7jZsvfCpgfc38B3T+AYbU=;
	b=Vay27n+5t1uD84LfBzhX4wc4v1Fezs26fou5R/7ypMVnTVOYP4fThhL3Ty42FgJ2daaE
	 MhWgcMXsAK27jj4ooYhjExs7G/mIUtgCPTxDjt//FOPqxyUMUxkH+P7L8iKsU+cjFy3Kf
	 D4h3rr1BHGPAQm5Dns2THfgA0rRSCawld/hvrBCARSmF+WMyc4zSaBWQHzBeE71GthN8w
	 oz+hdH1N0Lsa5O0GvrOOfm7cdu4t+WLWlXnsN2Eaa0g6Lsim1cv1DIDTUqHO3N5wI5U1h
	 zWr6+xhlvS5itQDJEfH5vS6dKh5+QU4cYHNmUy+nr7krl3c8MYb2UJHa+qPxaJVtjug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kTNtSrLD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48EF6606A680
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 16:48:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kTNtSrLD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB9871F000DB;
	Fri, 18 Dec 2026 16:48:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797612507;
	bh=GB6ewKzWRm93kXmzoM3DxA7jZsvfCpgfc38B3T+AYbU=;
	h=From:To:Cc:Subject:Date;
	b=kTNtSrLDGORPam9IE2CLGMKvrwO0H6tqpd3tOU38U6fK03LPv18JhcrtO13G7FH0f
	 ANABWlnMWcMflyDbBY/KrnDhz+raSoOvRyTXAd9g40pDdJ4MKsypQ5mimhWRdnn8mU
	 9nxUaa7udPMZsfGxPzgua53rzPdkLjgsd+e9HHuB30QwcTfyvDtGCP+RTmoW22Ft/s
	 49iMLbmrJpTFm6ZsC7cf7KIjeNQK9Rocs1sh92qQOnhtADfpjalhcZCJqZ2Nodfu5X
	 Re0pgWiku2Nk9rxA9Z+cXpuoEZlkWhmEtyOzpxfCseR5ttEb2tNWD6yhmW/NoDGqZ/
	 84D1ksDwjl6Ug==
From: Sasha Levin <sashal@kernel.org>
To: Ido Schimmel <idosch@nvidia.com>,
	Petr Machata <petrm@nvidia.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Vadim Pasternak <vadimp@nvidia.com>,
	netdev@vger.kernel.org
Subject: [PATCH net] mlxsw: core_env: Fix recursive locking when a line card becomes active
Date: Fri, 18 Dec 2026 11:48:25 -0500
Message-ID: <20261218164825.3544605-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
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

mlxsw_env_got_active() holds line_cards_lock while it calls
mlxsw_env_module_event_enable(). If the MTMP register reports a nonzero
module temperature but a zero max_operational_temperature, the MCIA
fallback in mlxsw_env_module_temp_thresholds_get() calls
mlxsw_env_validate_cable_ident(), which takes line_cards_lock again in
mlxsw_env_validate_module_type(). The line card activation then
deadlocks on its own mutex.

Pass down that the lock is held, so this path calls
__mlxsw_env_validate_module_type(). Other callers still take the lock.

Found with slockdep, a static lock-order checker. The deadlock was
reproduced in an x86_64 VM on an unmodified kernel, using a loadable
test module that stands in for the mlxsw bus and returns those MTMP
values. It has not been seen on hardware. The fix was tested only with
that module, not on Spectrum hardware or with selftests.

Fixes: 06a0fc43bb10 ("mlxsw: core_env: Add interfaces for line card initialization and de-initialization")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
I do not know whether firmware with line card support ever reports a
zero max_operational_temperature with a nonzero module temperature.
befc2048088a ("mlxsw: core_env: Read module temperature thresholds
using MTMP register") treats zero as no MTMP threshold support.

 .../net/ethernet/mellanox/mlxsw/core_env.c    | 57 ++++++++++++-------
 1 file changed, 36 insertions(+), 21 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlxsw/core_env.c b/drivers/net/ethernet/mellanox/mlxsw/core_env.c
index ffef5310f8b05..c27b22de05b69 100644
--- a/drivers/net/ethernet/mellanox/mlxsw/core_env.c
+++ b/drivers/net/ethernet/mellanox/mlxsw/core_env.c
@@ -101,14 +101,17 @@ static int mlxsw_env_validate_module_type(struct mlxsw_core *core,
 
 static int
 mlxsw_env_validate_cable_ident(struct mlxsw_core *core, u8 slot_index, int id,
-			       bool *qsfp, bool *cmis)
+			       bool *qsfp, bool *cmis, bool locked)
 {
 	char mcia_pl[MLXSW_REG_MCIA_LEN];
 	char *eeprom_tmp;
 	u8 ident;
 	int err;
 
-	err = mlxsw_env_validate_module_type(core, slot_index, id);
+	if (locked)
+		err = __mlxsw_env_validate_module_type(core, slot_index, id);
+	else
+		err = mlxsw_env_validate_module_type(core, slot_index, id);
 	if (err)
 		return err;
 
@@ -204,9 +207,10 @@ mlxsw_env_query_module_eeprom(struct mlxsw_core *mlxsw_core, u8 slot_index,
 	return 0;
 }
 
-int
-mlxsw_env_module_temp_thresholds_get(struct mlxsw_core *core, u8 slot_index,
-				     int module, int off, int *temp)
+static int
+__mlxsw_env_module_temp_thresholds_get(struct mlxsw_core *core, u8 slot_index,
+				       int module, int off, int *temp,
+				       bool locked)
 {
 	unsigned int module_temp, module_crit, module_emerg;
 	union {
@@ -252,7 +256,7 @@ mlxsw_env_module_temp_thresholds_get(struct mlxsw_core *core, u8 slot_index,
 
 	/* Validate module identifier value. */
 	err = mlxsw_env_validate_cable_ident(core, slot_index, module, &qsfp,
-					     &cmis);
+					     &cmis, locked);
 	if (err)
 		return err;
 
@@ -286,6 +290,14 @@ mlxsw_env_module_temp_thresholds_get(struct mlxsw_core *core, u8 slot_index,
 	return 0;
 }
 
+int
+mlxsw_env_module_temp_thresholds_get(struct mlxsw_core *core, u8 slot_index,
+				     int module, int off, int *temp)
+{
+	return __mlxsw_env_module_temp_thresholds_get(core, slot_index, module,
+						      off, temp, false);
+}
+
 int mlxsw_env_get_module_info(struct net_device *netdev,
 			      struct mlxsw_core *mlxsw_core, u8 slot_index,
 			      int module, struct ethtool_modinfo *modinfo)
@@ -404,7 +416,7 @@ int mlxsw_env_get_module_eeprom(struct net_device *netdev,
 	memset(data, 0, ee->len);
 	/* Validate module identifier value. */
 	err = mlxsw_env_validate_cable_ident(mlxsw_core, slot_index, module,
-					     &qsfp, &cmis);
+					     &qsfp, &cmis, false);
 	if (err)
 		return err;
 
@@ -854,7 +866,7 @@ static int mlxsw_env_module_has_temp_sensor(struct mlxsw_core *mlxsw_core,
 
 static int
 mlxsw_env_temp_event_set(struct mlxsw_core *mlxsw_core, u8 slot_index,
-			 u16 sensor_index, bool enable)
+			 u16 sensor_index, bool enable, bool locked)
 {
 	char mtmp_pl[MLXSW_REG_MTMP_LEN] = {0};
 	enum mlxsw_reg_mtmp_tee tee;
@@ -867,12 +879,13 @@ mlxsw_env_temp_event_set(struct mlxsw_core *mlxsw_core, u8 slot_index,
 		return err;
 
 	if (enable) {
-		err = mlxsw_env_module_temp_thresholds_get(mlxsw_core,
-							   slot_index,
-							   sensor_index -
-							   MLXSW_REG_MTMP_MODULE_INDEX_MIN,
-							   SFP_TEMP_HIGH_WARN,
-							   &threshold_hi);
+		err = __mlxsw_env_module_temp_thresholds_get(mlxsw_core,
+							     slot_index,
+							     sensor_index -
+							     MLXSW_REG_MTMP_MODULE_INDEX_MIN,
+							     SFP_TEMP_HIGH_WARN,
+							     &threshold_hi,
+							     locked);
 		/* In case it is not possible to query the module's threshold,
 		 * use the default value.
 		 */
@@ -896,7 +909,7 @@ mlxsw_env_temp_event_set(struct mlxsw_core *mlxsw_core, u8 slot_index,
 }
 
 static int mlxsw_env_module_temp_event_enable(struct mlxsw_core *mlxsw_core,
-					      u8 slot_index)
+					      u8 slot_index, bool locked)
 {
 	struct mlxsw_env *mlxsw_env = mlxsw_core_env(mlxsw_core);
 	int i, err, sensor_index;
@@ -913,7 +926,7 @@ static int mlxsw_env_module_temp_event_enable(struct mlxsw_core *mlxsw_core,
 
 		sensor_index = i + MLXSW_REG_MTMP_MODULE_INDEX_MIN;
 		err = mlxsw_env_temp_event_set(mlxsw_core, slot_index,
-					       sensor_index, true);
+					       sensor_index, true, locked);
 		if (err)
 			return err;
 	}
@@ -1056,7 +1069,7 @@ static void mlxsw_env_pmpe_event_work(struct work_struct *work)
 
 	sensor_index = event->module + MLXSW_REG_MTMP_MODULE_INDEX_MIN;
 	mlxsw_env_temp_event_set(mlxsw_env->core, event->slot_index,
-				 sensor_index, true);
+				 sensor_index, true, false);
 
 out:
 	kfree(event);
@@ -1276,7 +1289,8 @@ static void mlxsw_env_line_cards_free(struct mlxsw_env *env)
 }
 
 static int
-mlxsw_env_module_event_enable(struct mlxsw_env *mlxsw_env, u8 slot_index)
+mlxsw_env_module_event_enable(struct mlxsw_env *mlxsw_env, u8 slot_index,
+			      bool locked)
 {
 	int err;
 
@@ -1285,7 +1299,8 @@ mlxsw_env_module_event_enable(struct mlxsw_env *mlxsw_env, u8 slot_index)
 	if (err)
 		return err;
 
-	err = mlxsw_env_module_temp_event_enable(mlxsw_env->core, slot_index);
+	err = mlxsw_env_module_temp_event_enable(mlxsw_env->core, slot_index,
+						 locked);
 	if (err)
 		return err;
 
@@ -1364,7 +1379,7 @@ mlxsw_env_got_active(struct mlxsw_core *mlxsw_core, u8 slot_index, void *priv)
 			       &mlxsw_env->line_cards[slot_index]->module_count,
 			       NULL);
 
-	err = mlxsw_env_module_event_enable(mlxsw_env, slot_index);
+	err = mlxsw_env_module_event_enable(mlxsw_env, slot_index, true);
 	if (err) {
 		dev_err(mlxsw_env->bus_info->dev, "Failed to enable port module events for line card in slot %d\n",
 			slot_index);
@@ -1488,7 +1503,7 @@ int mlxsw_env_init(struct mlxsw_core *mlxsw_core,
 	 * configured only after line card is activated. Before that, access to
 	 * modules on line cards is not allowed.
 	 */
-	err = mlxsw_env_module_event_enable(env, 0);
+	err = mlxsw_env_module_event_enable(env, 0, false);
 	if (err)
 		goto err_mlxsw_env_module_event_enable;
 
-- 
2.53.0

