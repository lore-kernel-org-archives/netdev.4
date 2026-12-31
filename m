Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798726405;
	b=eiOTIMJIIb2L0GkisTJneWDxeu8Yx5rlU2ZZlN0AkzpQAoT+hg214rBf+IfBE/PAzen2
	 1lRg89X9+5cUPczUPKY2qMRM7HBZ6p51NUOTpK25dJvRdAmJKmK97CmZpHiKRGS+EQH5D
	 RKO0+w6nx5uOC4siwcXKbkzXLlc82zJ0q85X9huiDcCGal9R9/uPX3Y9RBvZZejWKlMwk
	 hXMm+3zY7CXnQxdpbEUdrTMh38myyJUdSyuX9YWQj4m8UCiUWCYgqeSlq5hGMjQjQMVTw
	 +aaTazhDyalSvuxmOIXIMpemPN9wVYkqbzLpm9HKJDWNyjZCO/VT9NytwSKRLfezw3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798726405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=R2K05qhOPmCxuSgt1iNT+aY7INk78F40yPCXZw0KO10=;
	b=YdrbQSTqUk9bP4xmFWLimPqY3ng2xUX1K5MqKZdYiA+KG4uBNAw0c31l9bRCFasCgOG7
	 NPtAvTr6Nq2nrz/qE4ahJaKDXHFyVcDfnDIv9djZMvQAqz/LNxz5Cyw8MvLlHjo5049rM
	 nF/HfbVJGeWjp6pA43fasdGrreBj8HteB6mg/dL7ZizuwzXcA90rVO/qxxu8IfyBV8Wy9
	 Kx1JoujiXUnfg/kCzte+deIqPM50F5Ejt+NZDezC5Baj5goG06C7vjnqflhy9toae8CKJ
	 ctfk5o4s4FdSZoGN6/FK9ClIsfhs5Cbzx33uumoK3JlqmUHUXAwfsGxDJf++iJHqXYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L6mkUphm;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14151606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 14:13:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14151606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L6mkUphm
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4f1416dd8a2so3766421f8f.3
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 06:13:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798726403; x=1799331203; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=R2K05qhOPmCxuSgt1iNT+aY7INk78F40yPCXZw0KO10=;
        b=L6mkUphmZOnTGulTNX7jAgmILZDzTSjEVX6xPUn1zrozraYTrgQHbvFv3ySyGcilRM
         znWYaZkkFB1lmiX4JdSelE9mbY9lWEYE7J6eUDLZy2KV0ZFdGXPBjy0paRqVNFQMu2Nj
         yYPts0ZeUvt9GSKz08RYwJjoBPpahT7CHYAzPRSeA+IGzbRfStCzb6WNdvbY2EJuco62
         QTqXYveeLenUcSkZSs00cqXIIKQWpIdv8N75g9U1OMyHilLKhjYAkW2O7XXLP0JaJ7+h
         PvvDmmGx821wFd2ys7bLzWy/8ePFToLDLBveyHx8+Kcf36k64Eu2MARhs0gLKCgI5iAG
         2TxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798726403; x=1799331203;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R2K05qhOPmCxuSgt1iNT+aY7INk78F40yPCXZw0KO10=;
        b=Ta6X8FmgdkNAl4+W2oW3bN/4Qy2Tl+jpSFAdoSWvbNbmHerkPGcn0cUY8UueHFXHdK
         fDOgImnKxHwSTEe39/2wc4vlnNLc5UH7FPBw73Hk9rAZRaRereDrsWNUC54sCGujxsbS
         eKsHdDrKQZX+00dFcVOcQomeCKuR2NbjfO+bGZQPzxKFmB+su/aaPR+G7+4shu3YZ+a4
         WBidcJChLRnMIda6UaTb/MfW2bY1vg01mGXptLauW3yOimvmRNdlzxjYkHsPG52d21iI
         lWaST+iWBqhEbtnUAnphHbKK66RiNX02jwqAKZ9qJHWtnFdA764wXqW2vSesLlmpTksG
         OQuw==
X-Forwarded-Encrypted: i=1; AL+hErHRbEK4vHveBvylq8WQziB5dLL4Twtc6KK4NZ1e9dPWRF4rdoCo5ImOKIlVP/T246aVTf9FF0E=@vger.kernel.org
X-Gm-Message-State: AB4q+uFhLZiqVAr0d43EmVhrmZnuOlqGYL/sJU3GhEVUSEvcE5XxgazG
	dbHgVh2Q5M9IYp4BFME8HzyB2oB2Y32m9XGCFXl1Ral7F35rIw2uz7B6
X-Gm-Gg: AZFdTZfGGugxUrmKV3w1ybHqatywGgHwlTYkeiZ7FSup0E8lx0jjRuK5oyriW4B37oL
	+w80/NBuA6ubjzHsUtuh87kxsTuryD0wO6gTEBv+Sgicd54Fkdp0l+hFcwGfMyO8DLEQokd0/3B
	KqesTV5IxHSD8IiT6ywWKHC+HPWb7CxfXws8vJHGFFvnMusNrialD5H9OizZ/eVqNmLWoayN0Xz
	stwY47Tj1eLtR8T9RtL4Ad6KK3/upx4ElJsEUFtEu9mUCX1ZM5ol/p89H+p4vS3FOtD+fZ7DuAe
	Vqsphkm9mfalwLX+hYhxvinkammsOwzIBL9XsEH7k48Inn3U/0JRT/EOJ9/xR1i+3502YxMjs7S
	rAANoGAv+uYsBF1Wj6iHtu/HpMd1Hg+ePf5AQDf5Vl+26Fki1pvGjejInfjDKsSbSjv7VZMf8Wc
	sofpKjsE94gTmy2KK6CEoUf6yXnu5zMJHjehMJe2svu5xq3BJiSqXgvA41mIh+Jspxp9g+guvJl
	ejVCTF44iK+tMj/Ai7Yzc7yExdaDwMI5Znl84BIMcIVr0vsoP8ZXMwIpnagsvzZ3/G0S//0fnbM
	l1ZySwc8RyOEXb4yIODlY1p7laYJFXY=
X-Received: by 2002:a5d:5d82:0:b0:4ef:9595:62bb with SMTP id ffacd0b85a97d-4f00def14f7mr49575746f8f.32.1798726403271;
        Thu, 31 Dec 2026 06:13:23 -0800 (PST)
Received: from metepc ([2a02:6ea0:da08:3030::14])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe6eb15bbsm70405369f8f.42.2026.12.31.06.13.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 06:13:22 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Jacob Keller <jacob.e.keller@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Alexander Lobakin <aleksander.lobakin@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Avinash Dayanand <avinash.dayanand@intel.com>,
	intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org,
	Ashish Shah <ashish.n.shah@intel.com>
Subject: [PATCH iwl-net v2 2/3] i40e: only enable and disable queues owned by the VF
Date: Thu, 31 Dec 2026 17:10:07 +0300
Message-ID: <20261231141228.366722-4-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231141228.366722-2-omermetekaya0@gmail.com>
References: <20261231141228.366722-2-omermetekaya0@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The queue bitmaps in VIRTCHNL_OP_ENABLE_QUEUES and
VIRTCHNL_OP_DISABLE_QUEUES may have any of the first I40E_MAX_VF_QUEUES
(16) bits set, but a VF gets 4 queues by default. The queue number is
added to vsi->base_queue without a limit, so a VF can start or stop
queues that belong to other VSIs, for example to its neighbour VFs.

Reject bitmaps with queues that the VF does not own.

With ADq enabled the queues of the VF are spread over several VSIs. Split
the bitmaps by traffic class, like i40e_get_real_pf_qid() does, instead of
applying them to the first VSI only. When stopping, go on after an error
and report it, because the VF frees its rings after the reply.

Found by Sashiko. Compile tested only.

Fixes: d0fda04d7e31 ("i40e/i40evf: take into account queue map from vf when handling queues")
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
Changes in v2:
- Return an error for queues out of range instead of ignoring them
- Split the bitmaps by traffic class for ADq instead of stopping all
  channel VSIs with i40e_vsi_stop_rings(), which ignored the bitmaps,
  could hit the main VSI of the PF, slept 50 ms per VSI and hid errors
v1: https://lore.kernel.org/netdev/20261229180318.585680-2-omermetekaya0@gmail.com/

 .../ethernet/intel/i40e/i40e_virtchnl_pf.c    | 108 ++++++++++++------
 1 file changed, 72 insertions(+), 36 deletions(-)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c b/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c
index f0c896df31..2c17b29997 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c
@@ -2585,17 +2585,81 @@ static int i40e_ctrl_vf_rx_rings(struct i40e_vsi *vsi, unsigned long q_map,
 	return ret;
 }
 
+/**
+ * i40e_ctrl_vf_rings
+ * @vf: pointer to the VF info
+ * @vqs: virtchnl_queue_select structure with validated bitmaps
+ * @enable: start or stop the queues
+ *
+ * With ADq enabled the queues of a VF are spread over several VSIs, in the
+ * order of the traffic classes.
+ *
+ * Returns 0 if all selected queues changed state, negative on failure.
+ **/
+static int i40e_ctrl_vf_rings(struct i40e_vf *vf,
+			      struct virtchnl_queue_select *vqs, bool enable)
+{
+	unsigned long rx_map = vqs->rx_queues, tx_map = vqs->tx_queues;
+	int num_vsi = vf->adq_enabled ? vf->num_tc : 1;
+	struct i40e_pf *pf = vf->pf;
+	int i, ret = 0;
+
+	for (i = 0; i < num_vsi; i++) {
+		u16 idx = i ? vf->ch[i].vsi_idx : vf->lan_vsi_idx;
+		struct i40e_vsi *vsi = pf->vsi[idx];
+		unsigned long mask;
+		u16 num_q;
+
+		/* index zero is the main VSI of the PF */
+		if (!idx || !vsi)
+			return -ENODEV;
+
+		num_q = vf->adq_enabled ? vf->ch[i].num_qps :
+					  vsi->alloc_queue_pairs;
+		mask = BIT(num_q) - 1;
+
+		if (enable) {
+			if (i40e_ctrl_vf_rx_rings(vsi, rx_map & mask, true) ||
+			    i40e_ctrl_vf_tx_rings(vsi, tx_map & mask, true))
+				return -EIO;
+		} else {
+			/* the VF frees its rings, so try to stop them all */
+			if (i40e_ctrl_vf_tx_rings(vsi, tx_map & mask, false))
+				ret = -EIO;
+			if (i40e_ctrl_vf_rx_rings(vsi, rx_map & mask, false))
+				ret = -EIO;
+		}
+
+		rx_map >>= num_q;
+		tx_map >>= num_q;
+	}
+
+	return ret;
+}
+
 /**
  * i40e_vc_validate_vqs_bitmaps - validate Rx/Tx queue bitmaps from VIRTHCHNL
+ * @vf: pointer to the VF info
  * @vqs: virtchnl_queue_select structure containing bitmaps to validate
  *
  * Returns true if validation was successful, else false.
  */
-static bool i40e_vc_validate_vqs_bitmaps(struct virtchnl_queue_select *vqs)
+static bool i40e_vc_validate_vqs_bitmaps(struct i40e_vf *vf,
+					 struct virtchnl_queue_select *vqs)
 {
+	u16 num_q = 0;
+	int i;
+
+	if (vf->adq_enabled) {
+		for (i = 0; i < vf->num_tc; i++)
+			num_q += vf->ch[i].num_qps;
+	} else {
+		num_q = vf->pf->vsi[vf->lan_vsi_idx]->alloc_queue_pairs;
+	}
+
 	if ((!vqs->rx_queues && !vqs->tx_queues) ||
-	    vqs->rx_queues >= BIT(I40E_MAX_VF_QUEUES) ||
-	    vqs->tx_queues >= BIT(I40E_MAX_VF_QUEUES))
+	    vqs->rx_queues >= BIT(num_q) ||
+	    vqs->tx_queues >= BIT(num_q))
 		return false;
 
 	return true;
@@ -2614,7 +2678,6 @@ static int i40e_vc_enable_queues_msg(struct i40e_vf *vf, u8 *msg)
 	    (struct virtchnl_queue_select *)msg;
 	struct i40e_pf *pf = vf->pf;
 	int aq_ret = 0;
-	int i;
 
 	if (vf->is_disabled_from_host) {
 		aq_ret = -EPERM;
@@ -2634,31 +2697,13 @@ static int i40e_vc_enable_queues_msg(struct i40e_vf *vf, u8 *msg)
 		goto error_param;
 	}
 
-	if (!i40e_vc_validate_vqs_bitmaps(vqs)) {
+	if (!i40e_vc_validate_vqs_bitmaps(vf, vqs)) {
 		aq_ret = -EINVAL;
 		goto error_param;
 	}
 
-	/* Use the queue bit map sent by the VF */
-	if (i40e_ctrl_vf_rx_rings(pf->vsi[vf->lan_vsi_idx], vqs->rx_queues,
-				  true)) {
+	if (i40e_ctrl_vf_rings(vf, vqs, true))
 		aq_ret = -EIO;
-		goto error_param;
-	}
-	if (i40e_ctrl_vf_tx_rings(pf->vsi[vf->lan_vsi_idx], vqs->tx_queues,
-				  true)) {
-		aq_ret = -EIO;
-		goto error_param;
-	}
-
-	/* need to start the rings for additional ADq VSI's as well */
-	if (vf->adq_enabled) {
-		/* zero belongs to LAN VSI */
-		for (i = 1; i < vf->num_tc; i++) {
-			if (i40e_vsi_start_rings(pf->vsi[vf->ch[i].vsi_idx]))
-				aq_ret = -EIO;
-		}
-	}
 
 error_param:
 	/* send the response to the VF */
@@ -2678,7 +2723,6 @@ static int i40e_vc_disable_queues_msg(struct i40e_vf *vf, u8 *msg)
 {
 	struct virtchnl_queue_select *vqs =
 	    (struct virtchnl_queue_select *)msg;
-	struct i40e_pf *pf = vf->pf;
 	int aq_ret = 0;
 
 	if (!i40e_sync_vf_state(vf, I40E_VF_STATE_ACTIVE)) {
@@ -2691,22 +2735,14 @@ static int i40e_vc_disable_queues_msg(struct i40e_vf *vf, u8 *msg)
 		goto error_param;
 	}
 
-	if (!i40e_vc_validate_vqs_bitmaps(vqs)) {
+	if (!i40e_vc_validate_vqs_bitmaps(vf, vqs)) {
 		aq_ret = -EINVAL;
 		goto error_param;
 	}
 
-	/* Use the queue bit map sent by the VF */
-	if (i40e_ctrl_vf_tx_rings(pf->vsi[vf->lan_vsi_idx], vqs->tx_queues,
-				  false)) {
+	if (i40e_ctrl_vf_rings(vf, vqs, false))
 		aq_ret = -EIO;
-		goto error_param;
-	}
-	if (i40e_ctrl_vf_rx_rings(pf->vsi[vf->lan_vsi_idx], vqs->rx_queues,
-				  false)) {
-		aq_ret = -EIO;
-		goto error_param;
-	}
+
 error_param:
 	/* send the response to the VF */
 	return i40e_vc_send_resp_to_vf(vf, VIRTCHNL_OP_DISABLE_QUEUES,
-- 
2.43.0

