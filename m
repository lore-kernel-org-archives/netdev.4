Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798567561;
	b=stRQKN1WpYJ4q1sXuMf7om6Kh8ownq9bAwyh15oT+7hYPWkZxAbh0pVI7uPJUjZWqDcU
	 5wYtaVZN+gERiwzvgTnQnAj6SLhWk4uGc8BrZ8JGCjV8VN6lSIchVWHBKacIqFJSwGICi
	 swo6Yj0NjjSFdcEpkq71MMQY/+Zh9ajV42ew3bBhRJTI4IveRAt7KP/NjAvzXGvkb+ZxA
	 aIjgFl1QlXXWyboY3aEKuRQCou8S2V6JDOmUCx4izWx8vfXz0+0njZr/alu9Bc2FTONXt
	 eilScN+B8n6Hi84SWye2EeVCGBZu7TK1MWvfhzFACaDkJjL0orOidBu33+wLzu3YKQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798567561;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=0dC7cqNq/HceO2UQH1oIb3+D+pg+3su7Lyclkgk00Vc=;
	b=XeEBKygaQBYVYPqBORCQdih30R3VT6Hp5Xd3MNYirUtS1Ts+uuqO4PnBmAjdoEnKpTAm
	 Oglei68KFuV1eYx2CRtF+k3pQe57kxQNl7eh6R4WaVzh+T5Cj5Y03qTfmDBCHKylAFazv
	 jn8Xti3mTibZm/2fPggeDyot5squkf+lhqu8RxDUWfXf7RuGy0D7JBD59RAJwmp3F16tu
	 0DMjYCJrez+ZuUzwRG2v3Nim25UlC5fPmwzl6dOzWZ07Fr82gJ4B6R0tfN8BZzI/sp9/K
	 UbuitKJzixcvw2y9ZF1/49xhTOVac4SRwH0rMxRIiVfjw4ESOZ7PknPsMVR9c7HjMOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="MLcpOj/q";
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1FA6606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 18:06:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1FA6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MLcpOj/q
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so60154525e9.1
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 10:06:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798567559; x=1799172359; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0dC7cqNq/HceO2UQH1oIb3+D+pg+3su7Lyclkgk00Vc=;
        b=MLcpOj/q0KEelRqltXqxQ+xZa9EpLOzvZXK85jrmQo2LYpS70ICf5Rsj518Wj3+e3v
         cHfbN989xsJckz6L7LWs+NKE6hS9B8mjkI7jt/6bWbxHae1eBJp5RFvnVgnp2WFZBVhu
         EmF87z6KHjAYuqptrKdHvgqgHW5EoW9dMdW+gNIfcnDVpIEuqaTh8mIfhpCN+Hkn4gG7
         ypXlaWKx/3VR623nkm3+gv0rWCqIT3K3fW3n8wFl6JrTWpft23bqe6e0WXYWGuvnifBu
         6wJAW9WZkYudClKsCPiCayqkv7MNLgr+50LCiIghbMJuf1RrEh/zvVLdrAAxkT07ZuAW
         hrjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798567559; x=1799172359;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0dC7cqNq/HceO2UQH1oIb3+D+pg+3su7Lyclkgk00Vc=;
        b=g4sfkuenTeiaFhi5m94VYN4/GnFCaImrUaiP6Ka5zdPSRqKoSaq1wx1/vtMAEIBY6m
         CM2r9c5PXdaHFPnh/oeGojqpOId/2sStabFsCol+JEc+SjU9c84er4kiGAZhGc0cLN9I
         Sr9JDuoM7DRYfoAkHTkb0CaTODULxK1Rwl8MRAmwOiPjAHlM8p9xRfZ3amxulhqnd3Ff
         jr5aIsk/1k6JkkyCoVjm1sBMJ5WC9BUQ122WRbZJnNMwmEJXX7gLgCTHcBH9fApgPs5r
         UebDI6oEGfqy9w5xgo8leO1LjGcGuKbM0TLV4TDd3fQYbC63Q1yf2G62QqZEe9qpcQfF
         cQKg==
X-Forwarded-Encrypted: i=1; AL+hErHYC6bGhxHtCLKv7kiHrIrP6ETSecWBtA94F4r6b3IhVSet93USr8vw7Oyi1t0yztudBjeAqBw=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0OjXH5RMzpLfIk09DSYTzqU16qv+bU0zH3C6VZgD3A4QUHqIx
	RycrfjGH47BEjj0C2YRsVGpZvXkIPiRlGyZpDPKooQaijZ+/pHRqIgPn
X-Gm-Gg: AZFdTZcIzXkCepHXQHz6DORRlSeq3L61im1p0ykiQ8E7Jc6NPTVMfjWaf2Lc0pVO+Lb
	10C5kEBUMB33XQz9X3qnCBepaJK78cUMgHQwq8VhUeHOJbvKTDU5Pve7W8QQpe01sevPGSxz9eB
	+ZNMpBPsz/ZqI6iWd0FpM99sVAaxPHTzW0WxONry1OxkZF3OcbC7Q/87/32tXHRtO7L2LlNrgCi
	X158icuZLqYZYg0aX8yA0McHDiPlMvl5szqhdmmZjHF3/yfxRWdqxs9vX/+jprV/DdCGv2iS4Wq
	wakOLD1onuWULxfkXJh0ZPdpHUVhjivqxvjDCLX739Tu8MagfqWQqg07Z68gD89gQ/n9ZxfEJpN
	D1kWjQWRAJQo9A9gmm3gCt92/x5oxjjFAQan14ulYgPnonUfr8GE/wRDIbQVFemYcbvCc/AINC1
	FWDgybJhediuSh7sWe/X1hnw4k9uBu1zxOu7QhH2WFYDwwrRvlEuDHyXbEo2t5+mIg1u3VmQJl0
	fpGMAPK3CPPSE9H8TqXWewu1+7NtJQaUk8TDivb2HbFyEYeESauIqFxj5mL7k8o7lUVoRUQoyqA
	DG622bzjfcLkxnwQX1qyvoDmv8cXbCJXwcPTyiCLx9aEGWz+
X-Received: by 2002:a05:600c:34d6:b0:4bd:cc46:866b with SMTP id 5b1f17b1804b1-4bdcf896c32mr376079745e9.12.1798567558874;
        Tue, 29 Dec 2026 10:05:58 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb4d445bdsm815619485e9.4.2026.12.29.10.05.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:05:58 -0800 (PST)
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
	Harshitha Ramamurthy <harshitha.ramamurthy@intel.com>,
	intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org,
	Ashish Shah <ashish.n.shah@intel.com>
Subject: [PATCH iwl-net 1/2] i40e: only enable and disable queues owned by the VF
Date: Tue, 29 Dec 2026 20:58:25 +0300
Message-ID: <20261229180318.585680-4-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229180318.585680-2-omermetekaya0@gmail.com>
References: <20261229180318.585680-2-omermetekaya0@gmail.com>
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

Limit the walk to the queues allocated to the VSI. With ADq enabled the
other channel VSIs were only covered because of this overrun, so stop
their rings explicitly, like i40e_vc_enable_queues_msg() starts them.

Found by Sashiko during a source review. Compile tested only.

Fixes: d0fda04d7e31 ("i40e/i40evf: take into account queue map from vf when handling queues")
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
How to test: two VFs, send DISABLE_QUEUES with bitmap 0xffff from one, traffic of the other must not stop.

 drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c b/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c
index f0c896df3152..dc71f11f795a 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c
@@ -2549,11 +2549,12 @@ static int i40e_vc_config_irq_map_msg(struct i40e_vf *vf, u8 *msg)
 static int i40e_ctrl_vf_tx_rings(struct i40e_vsi *vsi, unsigned long q_map,
 				 bool enable)
 {
+	u16 num_q = min(vsi->alloc_queue_pairs, I40E_MAX_VF_QUEUES);
 	struct i40e_pf *pf = vsi->back;
 	int ret = 0;
 	u16 q_id;
 
-	for_each_set_bit(q_id, &q_map, I40E_MAX_VF_QUEUES) {
+	for_each_set_bit(q_id, &q_map, num_q) {
 		ret = i40e_control_wait_tx_q(vsi->seid, pf,
 					     vsi->base_queue + q_id,
 					     false /*is xdp*/, enable);
@@ -2572,11 +2573,12 @@ static int i40e_ctrl_vf_tx_rings(struct i40e_vsi *vsi, unsigned long q_map,
 static int i40e_ctrl_vf_rx_rings(struct i40e_vsi *vsi, unsigned long q_map,
 				 bool enable)
 {
+	u16 num_q = min(vsi->alloc_queue_pairs, I40E_MAX_VF_QUEUES);
 	struct i40e_pf *pf = vsi->back;
 	int ret = 0;
 	u16 q_id;
 
-	for_each_set_bit(q_id, &q_map, I40E_MAX_VF_QUEUES) {
+	for_each_set_bit(q_id, &q_map, num_q) {
 		ret = i40e_control_wait_rx_q(pf, vsi->base_queue + q_id,
 					     enable);
 		if (ret)
@@ -2680,6 +2682,7 @@ static int i40e_vc_disable_queues_msg(struct i40e_vf *vf, u8 *msg)
 	    (struct virtchnl_queue_select *)msg;
 	struct i40e_pf *pf = vf->pf;
 	int aq_ret = 0;
+	int i;
 
 	if (!i40e_sync_vf_state(vf, I40E_VF_STATE_ACTIVE)) {
 		aq_ret = -EINVAL;
@@ -2707,6 +2710,13 @@ static int i40e_vc_disable_queues_msg(struct i40e_vf *vf, u8 *msg)
 		aq_ret = -EIO;
 		goto error_param;
 	}
+
+	if (vf->adq_enabled) {
+		/* zero belongs to LAN VSI */
+		for (i = 1; i < vf->num_tc; i++)
+			i40e_vsi_stop_rings(pf->vsi[vf->ch[i].vsi_idx]);
+	}
+
 error_param:
 	/* send the response to the VF */
 	return i40e_vc_send_resp_to_vf(vf, VIRTCHNL_OP_DISABLE_QUEUES,
-- 
2.43.0

