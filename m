Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796321217;
	b=5gDr3TUrazy7wS9z8/JgWCRLgG0YoucSGZoE4NpBl/qtJq/lzCOTbqVOif0J9KdoU9vD
	 pOxI0qdV3wbIkyhygIBsVPiMPcnq5EpDUSFwNodc1QapQHXTLdMpBl02WzllDaO/2qrSd
	 oAfBRGoXOruD4v8uO0/joUnY07Hqrc5Y+sjxqA/Dov4mObAoYQelJZEgVRDZTERJ2Aa0D
	 yucXWul8YHjqMGcb99IMkVsU85w7PwuQ0MmJtoYJqArfB2kW60Df5jRa+4yxTMJiyJfv6
	 eDhlHh9rTky/HwaNAl23VKkgmGXftjd/UzDmy3v0klqaybaiAolxg2fkz370tFO4wSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796321217;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=zyJ1dyc/AJgcUBVutrd7zYBDgd+ySKMI3L92PT7exSw=;
	b=L+j2lRVVu21nFRQ92Tea8lkQtv+25xaNRoMQAsCrc3JzyjSTk0YIlKgawwE1/SH0+IQx
	 5hVBsQdFGnvBietp/mrN79NFhoQ2+4i7chWcRzkyV7iwgz5cdEs2EvPmxDSFrejkxG/Z3
	 lsGsFYDstWBwYQTKJVTmOMH9XThR0LE82Z/pU+7sRTuN6VUxfx8bT2MQ8+PgEyGGpLHv6
	 ZlYMl2mu2XEngRkkuwm4Nfv1mg99G4AH46x0XYnqa5QwJGcTlUTLPYondDI2VZll06t6w
	 IwmVufnIRdH6WRHv5cJugvaghBnSmLVixBlD25M8mM4CRHsD4sN0aWbJGWkRxumqN7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WV4AKRrs;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94E39606A322
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 18:06:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94E39606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WV4AKRrs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796321216;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=zyJ1dyc/AJgcUBVutrd7zYBDgd+ySKMI3L92PT7exSw=;
	b=WV4AKRrsey0z6HZ0kF2RM8V2Eu+Pqoumnx0UswYC9UedA9SL8oNP8KJX7xOtn3g3FNyi1Y
	hLOvQa01P+Nqjnsmw/CZ++XlY9wW8JBluPNCNOvYWxXlVlGROwC7kI8xo9bwJwpv9CPTdZ
	w6U/7SM8RE2ZuYHCZVTz1F0x9eWM6PA=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-86-SNrVDbz8P5q6e-H8EYa5Vw-1; Thu,
 3 Dec 2026 18:06:49 +0000
X-MC-Unique: SNrVDbz8P5q6e-H8EYa5Vw-1
X-Mimecast-MFC-AGG-ID: SNrVDbz8P5q6e-H8EYa5Vw_1796321207
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id D4761188EED9;
	Thu,  3 Dec 2026 18:06:46 +0000 (UTC)
Received: from ivecera-thinkpadp16vgen1.tpbc.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 324753002D13;
	Thu,  3 Dec 2026 18:06:42 +0000 (UTC)
From: Ivan Vecera <ivecera@redhat.com>
To: netdev@vger.kernel.org
Cc: Jiri Pirko <jiri@resnulli.us>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Min Li <min.li@microchip.com>,
	Vadim Fedorenko <vadim.fedorenko@linux.dev>,
	Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>,
	linux-doc@vger.kernel.org
Subject: [PATCH net-next 3/3] dpll: zl3073x: add device reset via devlink reload
Date: Thu,  3 Dec 2026 19:06:27 +0100
Message-ID: <20261203180627.215256-4-ivecera@redhat.com>
In-Reply-To: <20261203180627.215256-1-ivecera@redhat.com>
References: <20261203180627.215256-1-ivecera@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4

The ZL3073x chips can perform a full device reset that reboots the
firmware and reloads the whole configuration from flash. Expose it
through the devlink 'fw_activate' reload action using the previously
added zl3073x_dev_hw_reset() helper.

reload_down() stops normal operation for both DRIVER_REINIT and
FW_ACTIVATE. reload_up() additionally resets the device for
FW_ACTIVATE before restarting normal operation. Normal operation is
always restarted on a best-effort basis even if the reset fails, so
the dpll device is not left unregistered, but the reset failure is
still propagated as the overall reload_up() error so devlink reports
a failed reload and does not claim FW_ACTIVATE was performed in
actions_performed.

The 'clock_id' devlink param update is only meaningful for
DRIVER_REINIT, since the devlink core only loads a new driverinit
param value ahead of that action; factor it into a helper and call it
only from that case.

reload_up() now also propagates the error from the restart step
instead of always returning success, so devlink correctly reports a
failed reload. A missing or corrupted configuration in flash is not
treated as a failure. As during probe, only the devlink interface is
kept so that a correct configuration can be flashed.

Document the supported reload actions in the driver's devlink
documentation. Also state there, as recommended by Microchip, that the
output clocks may glitch during a flash update or a device reset.

Reviewed-by: Min Li <min.li@microchip.com>
Tested-by: Min Li <min.li@microchip.com>
Signed-off-by: Ivan Vecera <ivecera@redhat.com>
---
 Documentation/networking/devlink/zl3073x.rst | 25 +++++++
 drivers/dpll/zl3073x/devlink.c               | 77 ++++++++++++++------
 2 files changed, 81 insertions(+), 21 deletions(-)

diff --git a/Documentation/networking/devlink/zl3073x.rst b/Documentation/networking/devlink/zl3073x.rst
index fc5a8dc272a774..a653b9e1fa9d61 100644
--- a/Documentation/networking/devlink/zl3073x.rst
+++ b/Documentation/networking/devlink/zl3073x.rst
@@ -62,4 +62,29 @@ During the flash procedure, the standard firmware interface is not available,
 so the driver unregisters all DPLLs and associated pins, and re-registers them
 once the flash procedure is complete.
 
+The output clocks may glitch during the flash procedure unless they are stopped
+and disabled before the flash utility is loaded and the power-up configuration
+stored in flash has them disabled. The driver does not stop or disable the
+output clocks itself.
+
 The driver does not support any overwrite mask flags.
+
+Reload
+======
+
+The ``zl3073x`` driver supports the following ``devlink-reload`` actions:
+
+``driver_reinit``
+  Unregisters all DPLLs and associated pins and registers them again. A new
+  value of the ``clock_id`` parameter is applied by this action.
+
+``fw_activate``
+  Resets the device, which reboots the firmware and reloads the whole
+  configuration from flash, and registers all DPLLs and associated pins again.
+  A new value of the ``clock_id`` parameter is not applied by this action.
+  The output clocks may glitch during the reset unless they are stopped and
+  disabled before the reset and the power-up configuration stored in flash has
+  them disabled.
+
+If the configuration stored in flash is wrong or missing, the DPLLs stay
+unregistered and only the devlink interface remains available.
diff --git a/drivers/dpll/zl3073x/devlink.c b/drivers/dpll/zl3073x/devlink.c
index 10143ec81a1167..0ff93889acd503 100644
--- a/drivers/dpll/zl3073x/devlink.c
+++ b/drivers/dpll/zl3073x/devlink.c
@@ -89,29 +89,26 @@ zl3073x_devlink_reload_down(struct devlink *devlink, bool netns_change,
 {
 	struct zl3073x_dev *zldev = devlink_priv(devlink);
 
-	if (action != DEVLINK_RELOAD_ACTION_DRIVER_REINIT)
-		return -EOPNOTSUPP;
+	switch (action) {
+	case DEVLINK_RELOAD_ACTION_DRIVER_REINIT:
+	case DEVLINK_RELOAD_ACTION_FW_ACTIVATE:
+		/* Stop normal operation */
+		zl3073x_dev_stop(zldev);
 
-	/* Stop normal operation */
-	zl3073x_dev_stop(zldev);
+		return 0;
 
-	return 0;
+	default:
+		return -EOPNOTSUPP;
+	}
 }
 
 static int
-zl3073x_devlink_reload_up(struct devlink *devlink,
-			  enum devlink_reload_action action,
-			  enum devlink_reload_limit limit,
-			  u32 *actions_performed,
-			  struct netlink_ext_ack *extack)
+zl3073x_devlink_clock_id_update(struct zl3073x_dev *zldev)
 {
-	struct zl3073x_dev *zldev = devlink_priv(devlink);
+	struct devlink *devlink = priv_to_devlink(zldev);
 	union devlink_param_value val;
 	int rc;
 
-	if (action != DEVLINK_RELOAD_ACTION_DRIVER_REINIT)
-		return -EOPNOTSUPP;
-
 	rc = devl_param_driverinit_value_get(devlink,
 					     DEVLINK_PARAM_GENERIC_ID_CLOCK_ID,
 					     &val);
@@ -124,14 +121,51 @@ zl3073x_devlink_reload_up(struct devlink *devlink,
 		zldev->clock_id = val.vu64;
 	}
 
-	/* Restart normal operation */
-	rc = zl3073x_dev_start(zldev);
-	if (rc)
-		dev_warn(zldev->dev, "Failed to re-start normal operation\n");
+	return rc;
+}
 
-	*actions_performed = BIT(DEVLINK_RELOAD_ACTION_DRIVER_REINIT);
+static int
+zl3073x_devlink_reload_up(struct devlink *devlink,
+			  enum devlink_reload_action action,
+			  enum devlink_reload_limit limit,
+			  u32 *actions_performed,
+			  struct netlink_ext_ack *extack)
+{
+	struct zl3073x_dev *zldev = devlink_priv(devlink);
+	int rc, restart_rc;
+
+	*actions_performed = 0;
+	switch (action) {
+	case DEVLINK_RELOAD_ACTION_DRIVER_REINIT:
+		rc = zl3073x_devlink_clock_id_update(zldev);
+		if (rc)
+			NL_SET_ERR_MSG_MOD(extack, "Failed to update clock_id");
+		break;
+	case DEVLINK_RELOAD_ACTION_FW_ACTIVATE:
+		/* Reset the device CPU to reboot the firmware and reload the
+		 * configuration from flash. On failure, normal operation is
+		 * still restarted below on a best-effort basis.
+		 */
+		rc = zl3073x_dev_hw_reset(zldev);
+		if (rc) {
+			NL_SET_ERR_MSG_MOD(extack, "Hardware reset failed");
+			break;
+		}
+		*actions_performed |= BIT(DEVLINK_RELOAD_ACTION_FW_ACTIVATE);
+		break;
+	default:
+		return -EOPNOTSUPP;
+	}
 
-	return 0;
+	/* Restart normal operation */
+	restart_rc = zl3073x_dev_start(zldev);
+	if (restart_rc)
+		NL_SET_ERR_MSG_WEAK_MOD(extack,
+					"Failed to re-start normal operation");
+	else
+		*actions_performed |= BIT(DEVLINK_RELOAD_ACTION_DRIVER_REINIT);
+
+	return rc ? : restart_rc;
 }
 
 void zl3073x_devlink_flash_notify(struct zl3073x_dev *zldev, const char *msg,
@@ -270,7 +304,8 @@ zl3073x_devlink_flash_update(struct devlink *devlink,
 
 static const struct devlink_ops zl3073x_devlink_ops = {
 	.info_get = zl3073x_devlink_info_get,
-	.reload_actions = BIT(DEVLINK_RELOAD_ACTION_DRIVER_REINIT),
+	.reload_actions = BIT(DEVLINK_RELOAD_ACTION_DRIVER_REINIT) |
+			  BIT(DEVLINK_RELOAD_ACTION_FW_ACTIVATE),
 	.reload_down = zl3073x_devlink_reload_down,
 	.reload_up = zl3073x_devlink_reload_up,
 	.flash_update = zl3073x_devlink_flash_update,
-- 
2.56.1

