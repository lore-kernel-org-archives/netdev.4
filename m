Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796558327;
	b=CpNvE0+U3HVERrsKzFmLKDlRGKdPcEwIKUGSHNW4BVA7w5Q5TKbnMPlYM2yBzeStowWg
	 j8DOGwMHyD9jYF/vSu1nTtXDd0eLu3Uc0gmenPmKTPXgvFSS21D29zmMZgqEd3KZIeENz
	 qIDq1O4iTavj1GuEhaVFi8lYcUCnfpUgE47itB+CWf9FA6k1yL21BMU8kzLrSDTGFiFJV
	 l+IB3iZ28/7YvivkF3aSo0TBse7w42pJWU5C23UzPvvAQAITV4g7t/U0tAVmHgovtcTTu
	 fEbSQzmA2/UgVKqOgF3/R3zGthIHXwQ8Gywh/dqvJWwelP8YyNefjtjrp+BnnWzlkYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796558327;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=z6hE1S/4f3UtkOPUir0hzJq7Usf+Z2vt3yhf7+uCZAc=;
	b=cQIKDtliYzZUJgM46+VUc5lITPdNDKGC/JzgLjPKrFpiqFNltYj+L2OiM0AKKYTlSM2a
	 TBWg5rbD7rJVC5+jgOWrbJgGzN0pc8dfgoLzvMeKh16dAVl8Gjsz4By8SWK1gntIEj9q3
	 n+nZzsDvYCexFuBPRdVUElpFHe+iBseeM7//HEejxF0llh8Wa1QKHBO03A0jI14e/bOUo
	 uRcJ59TUwti++XebManCDhqByNYUvaksjEmzN7Iy/mFR9hLFWEKKnySvSQb5S2uMZK5Q4
	 HW7y6a2o5v5wx5asgoperlJZurdC8CVH5t95jENTRrdcjiGcjUDqcSr4L3NS3R41f4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=yujoW6Gv;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1618606A31F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 11:58:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1618606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=yujoW6Gv
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id B50781A19A5;
	Sun,  6 Dec 2026 11:58:43 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 88595604C0;
	Sun,  6 Dec 2026 11:58:43 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 1652211EA086E;
	Sun, 06 Dec 2026 12:58:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796558322; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=z6hE1S/4f3UtkOPUir0hzJq7Usf+Z2vt3yhf7+uCZAc=;
	b=yujoW6Gv3zmymwPp54jnJ1hhVDiEhUguD97sHBVFfY1yt8bdh5Yyfge1gtNceqZPrJej5D
	IRcXX69ee6B4OXhH6wUWgS37wJ3QC+3H78IrbY2lr9Bgo8SxWwFaS+VMTJDJIgcWricCMw
	KIJrhgpwFlCzHpHRE+Qvab94wN0mwdbd5SgVDkRcaHOd8pQgBWnHLmnGzeyMZEh+cKLXxa
	44SXL+YzKtO1krgBx+oh0PdoriWBjRZGLpUsSI6dLeXY7VJr6Ek/c6XoZ2iwt9t/pQ6774
	uCRUC8wCJaYmrv18FHFBVWsPvRFb20ye66ymI/nNta+PQmW0+COiUywKYmJ7vw==
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org,
	thomas.petazzoni@bootlin.com
Subject: [PATCH iwl-next] igb: report the EEE LPI counters in the ethtool statistics
Date: Sun,  6 Dec 2026 12:58:32 +0100
Message-ID: <20261206115832.85773-1-maxime.chevallier@bootlin.com>
X-Mailer: git-send-email 2.56.1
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
X-Last-TLS-Session-Version: TLSv1.3

i350 and later seem to be able to report LPI counters, as clear-on-read
value. Let's report these through ethtool, as "tx_lpi_count" and
"rx_lpi_count".

This was only tested on i350-T4, these values were found in the out of
tree driver and tested with multiple stmmac-based devices to validate
the counter report consistent values.

Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
---
 drivers/net/ethernet/intel/igb/e1000_hw.h    | 2 ++
 drivers/net/ethernet/intel/igb/e1000_regs.h  | 2 ++
 drivers/net/ethernet/intel/igb/igb_ethtool.c | 2 ++
 drivers/net/ethernet/intel/igb/igb_main.c    | 5 +++++
 4 files changed, 11 insertions(+)

diff --git a/drivers/net/ethernet/intel/igb/e1000_hw.h b/drivers/net/ethernet/intel/igb/e1000_hw.h
index 44111f65afc7..f38e8e130517 100644
--- a/drivers/net/ethernet/intel/igb/e1000_hw.h
+++ b/drivers/net/ethernet/intel/igb/e1000_hw.h
@@ -245,6 +245,8 @@ struct e1000_hw_stats {
 	u64 o2bspc;
 	u64 b2ospc;
 	u64 b2ogprc;
+	u64 tlpic;
+	u64 rlpic;
 };
 
 struct e1000_host_mng_dhcp_cookie {
diff --git a/drivers/net/ethernet/intel/igb/e1000_regs.h b/drivers/net/ethernet/intel/igb/e1000_regs.h
index eb9f6da9208a..288e4d835246 100644
--- a/drivers/net/ethernet/intel/igb/e1000_regs.h
+++ b/drivers/net/ethernet/intel/igb/e1000_regs.h
@@ -272,6 +272,8 @@
 #define E1000_HGOTCL      0x04130  /* Host Good Octets Transmit Count Low */
 #define E1000_HGOTCH      0x04134  /* Host Good Octets Transmit Count High */
 #define E1000_LENERRS     0x04138  /* Length Errors Count */
+#define E1000_TLPIC       0x04148  /* EEE Tx LPI Count */
+#define E1000_RLPIC       0x0414C  /* EEE Rx LPI Count */
 #define E1000_SCVPC       0x04228  /* SerDes/SGMII Code Violation Pkt Count */
 #define E1000_PCS_ANADV   0x04218  /* AN advertisement - RW */
 #define E1000_PCS_LPAB    0x0421C  /* Link Partner Ability - RW */
diff --git a/drivers/net/ethernet/intel/igb/igb_ethtool.c b/drivers/net/ethernet/intel/igb/igb_ethtool.c
index e663123451da..61919292ac11 100644
--- a/drivers/net/ethernet/intel/igb/igb_ethtool.c
+++ b/drivers/net/ethernet/intel/igb/igb_ethtool.c
@@ -69,6 +69,8 @@ static const struct igb_stats igb_gstrings_stats[] = {
 	IGB_STAT("os2bmc_tx_by_bmc", stats.b2ospc),
 	IGB_STAT("os2bmc_tx_by_host", stats.o2bspc),
 	IGB_STAT("os2bmc_rx_by_host", stats.b2ogprc),
+	IGB_STAT("tx_lpi_count", stats.tlpic),
+	IGB_STAT("rx_lpi_count", stats.rlpic),
 	IGB_STAT("tx_hwtstamp_timeouts", tx_hwtstamp_timeouts),
 	IGB_STAT("tx_hwtstamp_skipped", tx_hwtstamp_skipped),
 	IGB_STAT("rx_hwtstamp_cleared", rx_hwtstamp_cleared),
diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
index c75d78badf71..985d23050ae9 100644
--- a/drivers/net/ethernet/intel/igb/igb_main.c
+++ b/drivers/net/ethernet/intel/igb/igb_main.c
@@ -6936,6 +6936,11 @@ void igb_update_stats(struct igb_adapter *adapter)
 		adapter->stats.b2ospc += rd32(E1000_B2OSPC);
 		adapter->stats.b2ogprc += rd32(E1000_B2OGPRC);
 	}
+
+	if (hw->mac.type >= e1000_i350) {
+		adapter->stats.tlpic += rd32(E1000_TLPIC);
+		adapter->stats.rlpic += rd32(E1000_RLPIC);
+	}
 }
 
 static void igb_perout(struct igb_adapter *adapter, int tsintr_tt)
-- 
2.56.1

