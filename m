Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798384453;
	b=fyH4d1/Ku36riyYOlSF6jlpL53jCIsqWjUgGXAUvueWge59A6yq862uLE9l64HW9JGaR
	 Us5C5ByoUR5wv1Z1RUwJmNymskKnkstUmpnkSap3H2f/9l3kqRsWjMQp2cEbncJ/AfMCZ
	 UiQdybTGQiAsRHBqZYHd7NjMh296qNUer+fhoj1se2nEtjsEmH/f6wCANFL7ZLu8nMVMH
	 Jvwzc3p0aiaCdHiInBRn+c2jEPNgKTy1AgiAk1fP89lzVvni71VGfnSIecZqgTsgDOsKv
	 GvMmrUEiJUjWeHrxvrsYej9kgyb/f46Hi27zpNBB9Yr7fSbUxtzFUlfzqN3GaH4/Wuw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798384453;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9GYGXnWwVhI6VO0b8WSQSBT1fwgJ7F3m9KiD/apfA2Q=;
	b=Z9rjRv/yg8yyswUUbm3NEhjJDQUK675v5nSpm5vS+FbTDmYdKvftC7A1WLhfB1xHg0Su
	 J5S6ajC0n3w6ZA2SaFO/LmgZTTarVN4Ez+TkEGMv5OXpubzuR4Vdtgn5mVXpnh/lkQ/wr
	 wIsvmL36DxTCZXKWHMOV1I+wWnkEdala/WNCTOiXH5sDrf/yz6TEKok8bC43W8jllYmqS
	 gQOyG499/fxYMLUZk57UHmywZqpnPwep3GW4GKjFOiNP7hIvtzkcONWTJYW/hwT37081+
	 zcqfE5vG3ij/Obs9Aa+pfiHX/RHyv6CKZ51CcSYXC8/IzQ7lcyFA+j/5uRhTMvdX3eg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gZxcZAUz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FFA3606A31A
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 15:14:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gZxcZAUz
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798384452;
	b=XFUT+gx/IGJRrJA5oAEYUpDKegucVS4Q0Sn+uTQcbtYqBGOw/dTq5y41AKM5gih8+Sz/
	 tR37gClcqpHXdYxAgBZI0Ey6JvYypFMgnXpN9zg8tef5GlGM8Xh3vmVSAhZVVVTvkxIJN
	 fzTaSXdVUiDbr6ji8TjZH6w5KT3Yvq1AFauI5msI3XKaZU98jfi4/rkvQ6ElyJe9FwdeA
	 Svptj+hrSS5pPVlsqOUasEUqmX21faxdXAAlnSuRiP7OmWA4UwXyHogLbUELzwK+gg6YI
	 Pzf0iksvAEoG42i89UptOsRSdjEkADVVSgKVV2xux6TnhfUTp3rX7cCw72hKp1Cdd+A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798384452;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9GYGXnWwVhI6VO0b8WSQSBT1fwgJ7F3m9KiD/apfA2Q=;
	b=nJBIP6/LtuM9wiY6KY1HmtVDwqo4Aix+TRgw+HaoiOYeLgCU4IPnFQh4Rc0sggf4vSjR
	 8xUt2Yo1Ae8LZkohmYw6YcPI1ZxZOggJsPwtFEuZVyLLQs373D6JNrTDKhnExrvxwv7+6
	 HPqxY9knxUsu6LaVqRmJCCcUDjJJohi3ROFYSngAm/15Ah3Bbo8VMUt+WchzLS8Zpiayz
	 adBluMTcupH2q6FrfMJ30YlN/GltBde6MI4cJ3eO1br5znXTkFIG+fLQeN5DLG9nxXAU9
	 7DtGSipGu+5v+6c6XvppZieW3+fVHr1wGfr22DNDKB14roRepae7OMVgGzY+0bxBnww==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 493771F000D9;
	Sun, 27 Dec 2026 15:14:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798384452;
	bh=9GYGXnWwVhI6VO0b8WSQSBT1fwgJ7F3m9KiD/apfA2Q=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=gZxcZAUzWpHEYfhhR4Fd3b7JQy6nmieDuO9TOwJW5B337OQGqlfuAIE/CY6wtpTo2
	 xxmevXipFRyZC/EmLRNwb5mioYnBAZdonBgWbfNiCvUzaGNOYyLgb2brAdCvPK9XGQ
	 uPDFaF2qs7cyMIU+Z5atKnghOirpe3PurX44gjYOAP5EG6Mz+szOwttcLRgiBdH3B/
	 0R2RcQh2zF6hfOGbu2rCj1SfSOQXORmJ/d2kvOn3T1nOvkSVrg8YNJSMgRHCd4vdMq
	 Kra6XF2jc3fBmroV2oKai3BL84DG4RJqiJCO8XGISPLizBU/YbycWHBrlIR+ooDveI
	 CHvHBzhQsRO7g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CCD6F580F8;
	Sun, 27 Dec 2026 15:14:11 +0000 (UTC)
From: Egor Demkin via B4 Relay <devnull+proshkapro25.gmail.com@kernel.org>
Date: Sun, 27 Dec 2026 18:14:10 +0300
Subject: [PATCH net-next] bnxt_en: Hoist synchronize_net() out of Tx ring
 loops in bnxt_tx_queue_stop/start()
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
Message-Id: <20261227-perf-bnxt-hoist-synchronize-net-v1-1-e432500e5f73@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWNSw7CMAwFr1J5jaXUhfK5SsWiDS4xC6eKAypUv
 TspLEfvaWYB4yRscKkWSPwSk6gF6l0FPvR6Z5RbYSBHbU10xInTiIPOGUMUy2hv9SFFlQ+jcsb
 mRIc9uf7cNg6KZUo8yvwrdLAdlOcM1/9iz+HBPm8BWNcv8hccFY0AAAA=
X-Change-ID: 20261227-perf-bnxt-hoist-synchronize-net-3825420a9630
To: Michael Chan <michael.chan@broadcom.com>, 
 Pavan Chebbi <pavan.chebbi@broadcom.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, Egor Demkin <proshkapro25@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798384451; l=4076;
 i=proshkapro25@gmail.com; s=default; h=from:subject:message-id;
 bh=rwt9xrTYO8RYoZtVzDaTXxqcNgAprLLv/BPNldQKiZo=;
 b=878Qh5hNmuExXMRka2G2uXGytHxfkZeK81W+Cz5QXOuE4wv4NWqdVvkz5jy7wLOUXrulUBMMd
 7gbOWSVLaNsBzZSIppy87e4Dz5EUHCRd27s1ZaVMx54wpBF4L9coIkG
X-Developer-Key: i=proshkapro25@gmail.com; a=ed25519;
 pk=lPvmeHvlHeXJlyelj/bUyf9EGXhEGGv1OIf1eEnVyME=
X-Endpoint-Received: by B4 Relay for proshkapro25@gmail.com/default with
 auth_id=2012
X-Original-From: Egor Demkin <proshkapro25@gmail.com>
Reply-To: proshkapro25@gmail.com
Content-Transfer-Encoding: 7bit

From: Egor Demkin <proshkapro25@gmail.com>

Both bnxt_tx_queue_stop() and bnxt_tx_queue_start() iterate over all Tx
rings associated with a NAPI via `bnxt_for_each_napi_tx()` and call
synchronize_net() on every iteration after updating `txr->dev_state`.

When multiple Tx rings share a NAPI (e.g. multiple traffic classes /
CoS queues), this triggers up to BNXT_MAX_TXR_PER_NAPI sequential RCU
grace periods per stop and per start instead of one.

Follow the same pattern already used in bnxt_tx_disable() and
bnxt_tx_enable(): update `txr->dev_state` for all Tx rings on the NAPI
first, wait for a single synchronize_net() grace period when at least
one Tx ring is present, and then stop/free or start the queues.

Fixes: fe96d717d38e ("bnxt_en: Extend queue stop/start for TX rings")
Signed-off-by: Egor Demkin <proshkapro25@gmail.com>
---
Testing & Tooling Disclosure (Documentation/process/generated-content.rst):
- Detected via a Python static scan for synchronize_net() calls inside
  loops, followed by AI-assisted code review and patch drafting
  (Gemini), against commit a79543c10b20.
- Compile-tested on x86_64 with `make W=1 drivers/net/ethernet/broadcom/bnxt/bnxt.o`
  (0 new warnings) and checked with `scripts/checkpatch.pl --strict` (0 issues).
- Not runtime-tested on bnxt hardware.
---
 drivers/net/ethernet/broadcom/bnxt/bnxt.c | 53 ++++++++++++++++++-------------
 1 file changed, 31 insertions(+), 22 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
index eea7a0f89..26f589b10 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
@@ -11986,10 +11986,14 @@ static void bnxt_tx_queue_stop(struct bnxt *bp, int idx)
 	int i;
 
 	bnapi = bp->bnapi[idx];
-	bnxt_for_each_napi_tx(i, bnapi, txr) {
+	bnxt_for_each_napi_tx(i, bnapi, txr)
 		WRITE_ONCE(txr->dev_state, BNXT_DEV_STATE_CLOSING);
+
+	/* Make sure napi polls see @dev_state change */
+	if (bnapi->tx_ring[0])
 		synchronize_net();
 
+	bnxt_for_each_napi_tx(i, bnapi, txr) {
 		if (!(bnapi->flags & BNXT_NAPI_FLAG_XDP)) {
 			txq = netdev_get_tx_queue(bp->dev, txr->txq_index);
 			if (txq) {
@@ -12017,35 +12021,40 @@ static int bnxt_tx_queue_start(struct bnxt *bp, int idx)
 	/* All rings have been reserved and previously allocated.
 	 * Reallocating with the same parameters should never fail.
 	 */
-	bnxt_for_each_napi_tx(i, bnapi, txr) {
-		if (!bp->tph_mode)
-			goto start_tx;
+	if (bp->tph_mode) {
+		bnxt_for_each_napi_tx(i, bnapi, txr) {
+			rc = bnxt_hwrm_cp_ring_alloc_p5(bp, txr->tx_cpr);
+			if (rc)
+				return rc;
 
-		rc = bnxt_hwrm_cp_ring_alloc_p5(bp, txr->tx_cpr);
-		if (rc)
-			return rc;
+			rc = bnxt_hwrm_set_tx_ring_coal(bp, txr);
+			if (rc)
+				netdev_warn(bp->dev, "HWRM set coalescing failure rc: %d\n",
+					    rc);
 
-		rc = bnxt_hwrm_set_tx_ring_coal(bp, txr);
-		if (rc)
-			netdev_warn(bp->dev, "HWRM set coalescing failure rc: %d\n",
-				    rc);
+			rc = bnxt_hwrm_tx_ring_alloc(bp, txr, false);
+			if (rc)
+				return rc;
 
-		rc = bnxt_hwrm_tx_ring_alloc(bp, txr, false);
-		if (rc)
-			return rc;
+			txr->tx_prod = 0;
+			txr->tx_cons = 0;
+			txr->tx_hw_cons = 0;
+			txr->kick_pending = 0;
+			txr->kick_txbd0 = NULL;
+		}
+	}
 
-		txr->tx_prod = 0;
-		txr->tx_cons = 0;
-		txr->tx_hw_cons = 0;
-		txr->kick_pending = 0;
-		txr->kick_txbd0 = NULL;
-start_tx:
+	bnxt_for_each_napi_tx(i, bnapi, txr)
 		WRITE_ONCE(txr->dev_state, 0);
+
+	/* Make sure napi polls see @dev_state change */
+	if (bnapi->tx_ring[0])
 		synchronize_net();
 
-		if (bnapi->flags & BNXT_NAPI_FLAG_XDP)
-			continue;
+	if (bnapi->flags & BNXT_NAPI_FLAG_XDP)
+		return 0;
 
+	bnxt_for_each_napi_tx(i, bnapi, txr) {
 		txq = netdev_get_tx_queue(bp->dev, txr->txq_index);
 		if (txq)
 			netif_tx_start_queue(txq);

---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261227-perf-bnxt-hoist-synchronize-net-3825420a9630

Best regards,
--  
Egor Demkin <proshkapro25@gmail.com>


