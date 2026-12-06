Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796586420;
	b=Jq4kHkNcprRIkFEjjfp/DI2KiP0Mm016hql6cBAqwJfZoAWkkrr2G17U5+iH7n7O3oU5
	 4hUbKcvPcrMubgfy6bndwsKsP5iyjmmsBAVzOHeKGePBrfK3uGiswchB9DJhBhCI4qQwL
	 4YlTAcf1wD9ubs9X8mZSqIJcLqN4FHQVIkAmYjGCODMJ9FRqknfJ71KpO3mZCCLvcmv9L
	 hsaT4Bs9uv9DLUtHxM8RQXJDeECQJN1sfF4MgdsaMUqY+3wsK9TJYduG2/DPgWPZy5l6F
	 QJVdk6o0iyivCmofPjLnAoJ6M0DR4+1sV7aOd7181lO/T8IUufYUdYUGKh81RlvpClg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796586420;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=tHrNCauqzLLftKHoNpmuBJXOGjvasDdTHOXs05y5fwY=;
	b=BJ4E7A41oV6M6AaLwnjXoMS1E8uFJxXruG6kvnf0MH0wlksJsR91+z2sVRs3PZ9Ms5ZM
	 YjtK42oT2uQcuusa139y39nuyVVmR5ppQ5mKvancy3thJc103hEy60y+sW0jvxpGaSO20
	 JrfWoBuV8PtQQQ7QY9KmvVsNuZ52elysevl7/u0rpSlpJDbE8imi1Asbt/uHLa6QYBLrf
	 v1AFcdkJacM5VetIl9DDL8YfHcKAF5no0ZoX1Yaj8vTl5RQRIYdMYcTpFK4O6bjNE89ji
	 Y9xC58e2vGgacWVDLixuphZobBmmoaySsQlctqAVEE1ClBhxdlZLd8xjKDdXXrjRhiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Zy5MZgiu;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96DED606A31F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 19:46:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96DED606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Zy5MZgiu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796586419;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=tHrNCauqzLLftKHoNpmuBJXOGjvasDdTHOXs05y5fwY=;
	b=Zy5MZgius8A/DGtUqrTHsYKS/SCocte9LSjHzdE1MI6ZJP0OKkd1hRNPXVGSQgNNHFnK4v
	iE65gD6gXtPsUbIUSq2T1kh/7ZC3WTB0/w5oeWJVkh8OZHbd+0EwBqJeabWxpk1erAtStC
	6BAO09VmIVRweKFnYeO8QphdYOH7grQ=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-470-dwjCat5hN_aoISatpRGJKg-1; Sun,
 6 Dec 2026 19:46:53 +0000
X-MC-Unique: dwjCat5hN_aoISatpRGJKg-1
X-Mimecast-MFC-AGG-ID: dwjCat5hN_aoISatpRGJKg_1796586411
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 8E58D180059B;
	Sun,  6 Dec 2026 19:46:50 +0000 (UTC)
Received: from ivecera-thinkpadp16vgen1.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 675D81955F05;
	Sun,  6 Dec 2026 19:46:46 +0000 (UTC)
From: Ivan Vecera <ivecera@redhat.com>
To: netdev@vger.kernel.org
Cc: Sashiko <sashiko-bot@kernel.org>,
	Vadim Fedorenko <vadim.fedorenko@linux.dev>,
	Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
	Milena Olech <milena.olech@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>
Subject: [PATCH net v2] dpll: do not overwrite extack messages set by drivers
Date: Sun,  6 Dec 2026 20:46:39 +0100
Message-ID: <20261206194639.911237-1-ivecera@redhat.com>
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
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17

When a pin callback fails in the frequency, embedded sync, reference
sync or phase adjust set path, the DPLL core sets its own generic
message: "unable to get ..." after the get callback and e.g.
"frequency set failed for dpll_id:N" after the set callback. Both
NL_SET_ERR_MSG() and NL_SET_ERR_MSG_FMT() replace any message set by
the driver, so userspace never sees why the driver rejected the
request, e.g. the zl3073x reasons for an invalid output frequency or
reference sync pair, the ice admin queue status or "PF reset in
progress" from the ice get callbacks.

Add NL_SET_ERR_MSG_FMT_WEAK(), a formatted variant of
NL_SET_ERR_MSG_WEAK() that sets the message only if none is set yet,
and use the weak variants for these generic messages. The other set
callbacks already return the driver error without a message of their
own, and no driver sets a message in the get callbacks of the device
set paths.

Discovered by an AI code review agent (Sashiko) and confirmed by code
inspection. Tested on a GNR-D system with a ZL80132B DPLL by setting
the P-pin of an N-div output to 1 Hz, which leaves no valid frequency
for its N-pin: the reply carried "frequency set failed for dpll_id:12"
before the fix and "OUT8N freq must be at most half of OUT8P freq"
with it. The get paths were not triggered on hardware, ice sets its
message there only during a PF reset. The new macro was also checked
in a userspace test built from the netlink.h macros: a message set
before is kept, otherwise the generic one is set.

Fixes: d7fbc0b7e846 ("dpll: netlink/core: add support for pin-dpll signal phase offset/adjust")
Fixes: 20f6677234d8 ("dpll: netlink/core: change pin frequency set behavior")
Fixes: cda1fba15cb2 ("dpll: add Embedded SYNC feature for a pin")
Fixes: 58256a26bfb3 ("dpll: add reference sync get/set")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-06bba4c1-85c2-43b9-9d63-a2d615540f64
Reviewed-by: Vadim Fedorenko <vadim.fedorenko@linux.dev>
Signed-off-by: Ivan Vecera <ivecera@redhat.com>
---
Changes in v2:
- keep the driver message also when the get callback fails in the
  four pin set paths, ice sets one during a PF reset (Sashiko)
v1: https://lore.kernel.org/r/20261204155246.425636-1-ivecera@redhat.com
---
 drivers/dpll/dpll_netlink.c | 36 ++++++++++++++++++++----------------
 include/linux/netlink.h     |  7 +++++++
 2 files changed, 27 insertions(+), 16 deletions(-)

diff --git a/drivers/dpll/dpll_netlink.c b/drivers/dpll/dpll_netlink.c
index e5380d95f238b3..ae8d6b2262e9fb 100644
--- a/drivers/dpll/dpll_netlink.c
+++ b/drivers/dpll/dpll_netlink.c
@@ -1123,7 +1123,8 @@ dpll_pin_freq_set(struct dpll_pin *pin, struct nlattr *a,
 	ret = ops->frequency_get(pin, dpll_pin_on_dpll_priv(dpll, pin), dpll,
 				 dpll_priv(dpll), &old_freq, extack);
 	if (ret) {
-		NL_SET_ERR_MSG(extack, "unable to get old frequency value");
+		NL_SET_ERR_MSG_WEAK(extack,
+				    "unable to get old frequency value");
 		return ret;
 	}
 	if (freq == old_freq)
@@ -1132,9 +1133,9 @@ dpll_pin_freq_set(struct dpll_pin *pin, struct nlattr *a,
 	ret = ops->frequency_set(pin, dpll_pin_on_dpll_priv(dpll, pin),
 				 dpll, dpll_priv(dpll), freq, extack);
 	if (ret) {
-		NL_SET_ERR_MSG_FMT(extack,
-				   "frequency set failed for dpll_id:%u",
-				   dpll->id);
+		NL_SET_ERR_MSG_FMT_WEAK(extack,
+					"frequency set failed for dpll_id:%u",
+					dpll->id);
 		return ret;
 	}
 	__dpll_pin_change_ntf(pin);
@@ -1169,7 +1170,8 @@ dpll_pin_esync_set(struct dpll_pin *pin, struct nlattr *a,
 	ret = ops->esync_get(pin, dpll_pin_on_dpll_priv(dpll, pin), dpll,
 			     dpll_priv(dpll), &esync, extack);
 	if (ret) {
-		NL_SET_ERR_MSG(extack, "unable to get current embedded sync frequency value");
+		NL_SET_ERR_MSG_WEAK(extack,
+				    "unable to get current embedded sync frequency value");
 		return ret;
 	}
 	if (freq == esync.freq)
@@ -1186,9 +1188,9 @@ dpll_pin_esync_set(struct dpll_pin *pin, struct nlattr *a,
 	ret = ops->esync_set(pin, dpll_pin_on_dpll_priv(dpll, pin), dpll,
 			     dpll_priv(dpll), freq, extack);
 	if (ret) {
-		NL_SET_ERR_MSG_FMT(extack,
-				   "embedded sync frequency set failed for dpll_id: %u",
-				   dpll->id);
+		NL_SET_ERR_MSG_FMT_WEAK(extack,
+					"embedded sync frequency set failed for dpll_id: %u",
+					dpll->id);
 		return ret;
 	}
 	__dpll_pin_change_ntf(pin);
@@ -1241,7 +1243,8 @@ dpll_pin_ref_sync_state_set(struct dpll_pin *pin,
 	ret = ops->ref_sync_get(pin, pin_priv, ref_sync_pin, ref_sync_pin_priv,
 				&old_state, extack);
 	if (ret) {
-		NL_SET_ERR_MSG(extack, "unable to get old reference sync state");
+		NL_SET_ERR_MSG_WEAK(extack,
+				    "unable to get old reference sync state");
 		return ret;
 	}
 	if (state == old_state)
@@ -1250,9 +1253,9 @@ dpll_pin_ref_sync_state_set(struct dpll_pin *pin,
 	ret = ops->ref_sync_set(pin, pin_priv, ref_sync_pin, ref_sync_pin_priv,
 				state, extack);
 	if (ret) {
-		NL_SET_ERR_MSG_FMT(extack,
-				   "reference sync set failed for dpll_id:%u",
-				   dpll->id);
+		NL_SET_ERR_MSG_FMT_WEAK(extack,
+					"reference sync set failed for dpll_id:%u",
+					dpll->id);
 		return ret;
 	}
 	__dpll_pin_change_ntf(pin);
@@ -1453,7 +1456,8 @@ dpll_pin_phase_adj_set(struct dpll_pin *pin, struct nlattr *phase_adj_attr,
 				    dpll, dpll_priv(dpll), &old_phase_adj,
 				    extack);
 	if (ret) {
-		NL_SET_ERR_MSG(extack, "unable to get old phase adjust value");
+		NL_SET_ERR_MSG_WEAK(extack,
+				    "unable to get old phase adjust value");
 		return ret;
 	}
 	if (phase_adj == old_phase_adj)
@@ -1462,9 +1466,9 @@ dpll_pin_phase_adj_set(struct dpll_pin *pin, struct nlattr *phase_adj_attr,
 	ret = ops->phase_adjust_set(pin, dpll_pin_on_dpll_priv(dpll, pin),
 				    dpll, dpll_priv(dpll), phase_adj, extack);
 	if (ret) {
-		NL_SET_ERR_MSG_FMT(extack,
-				   "phase adjust set failed for dpll_id:%u",
-				   dpll->id);
+		NL_SET_ERR_MSG_FMT_WEAK(extack,
+					"phase adjust set failed for dpll_id:%u",
+					dpll->id);
 		return ret;
 	}
 	__dpll_pin_change_ntf(pin);
diff --git a/include/linux/netlink.h b/include/linux/netlink.h
index b4eb873850e752..18e05f81e33e0b 100644
--- a/include/linux/netlink.h
+++ b/include/linux/netlink.h
@@ -143,6 +143,13 @@ struct netlink_ext_ack {
 		NL_SET_ERR_MSG_MOD((extack), msg);	\
 } while (0)
 
+#define NL_SET_ERR_MSG_FMT_WEAK(extack, fmt, args...) do {	\
+	struct netlink_ext_ack *__extack_weak = (extack);	\
+								\
+	if (__extack_weak && !__extack_weak->_msg)		\
+		NL_SET_ERR_MSG_FMT(__extack_weak, fmt, ##args);	\
+} while (0)
+
 #define NL_SET_BAD_ATTR_POLICY(extack, attr, pol) do {	\
 	if ((extack)) {					\
 		(extack)->bad_attr = (attr);		\

base-commit: 6902a2bb708c4075d3de6ec18ab6a5864c4c1aa2
-- 
2.56.1

