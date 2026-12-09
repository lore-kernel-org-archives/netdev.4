Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803973;
	b=O+63KiuHh/FVHz0FIFBIkHOYD7D4fTB9Rh2NZFs0mkN1laBaHnkXUg8W7SCQFQCrcPZy
	 Ad8DlwcFHU53BqRrUTRhANce2IZPEhc3QAN4QWADYKyAudZ66MEGrZyfgV1q4Nx3XjxqB
	 X/xjDw+EC+kTpK0YOvv9/8mvx41Lu5op2ZG7k+YNaCnG6zoaOD8drAoUBNVt25oZhK6lq
	 UTvUs4p4WbusWfh4TsqqTlUPcyc44fjtajbGkfj6JRubuMpc0/PNGqHRhn+6fbqUy+uDc
	 Ibb67oNCPt82lD0s9xwYTmA6ESjZL4ZLpQ7BAxfphHwTrU7KbvLFd9XQwzLMuxp6pDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803973;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=1uA49jT6H168Q8JNuM0XRdZzBhOKQxF0s/rSqtw6yNU=;
	b=FOYNfxK+hRaPaUzSkXjKoA8yE0DK49NFsib6CFdFBHuSJK5/viJVqFI/NeDcqHsHDZeu
	 Ak1XdHZTSniOA/bzmqjvq3HQSfWPxvssS5ee9UG64gxA4TuOJDwZxIWhabQGDcJAOc1sA
	 d7PJLriK4AOs6JQSX8Y35EiDdwdP+sufx/v1/kH+vAPC6KxdN8Btm44y1sdmbW39IFt9e
	 rbh0Hq3kTfgqKWOGKbQqlxaiEsv3iz7ap7v88TOMAkRQFcCJUfL/kf92/FlAASiCiTBRV
	 RUeqRwa2ppClfT+gnvQdcg707ZCG9wJ1UYF5CyqS7rKGss3FBEh1E8Kf6HTnJr7VPkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=zF45aep9;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 787FA606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 08:12:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 787FA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=zF45aep9
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 32E32C08C9F;
	Wed,  9 Dec 2026 08:12:57 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 0D8D9601DE;
	Wed,  9 Dec 2026 08:12:43 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 15EC811ED05A7;
	Wed, 09 Dec 2026 09:12:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796803962; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=1uA49jT6H168Q8JNuM0XRdZzBhOKQxF0s/rSqtw6yNU=;
	b=zF45aep9yIqbhiePFhYfKEeBcs77FzJREh6ibTLxVhqj2r+kAz+5qefjYc9pCEEE03FpF8
	MF3jiB2fsLBp/4wU0+EUARGiICcJbJCEnN0na7NblfHWaQppLB1Jtf+lPFYgejz8Bt3uLN
	Cy9e3ldOOqRzbZVgMTEGAk3If4CqtkE9c9w/RrpN6PwNWZMmEfVfwGqM6YL07AKJaVLshK
	FvwJe0MUO+Pq5PA9cinQt8iXJfMwr7F5x4g3tb/cn4B78AqJE6PkdwBh6weXN4TrI+SMB4
	K1Qbs+wW8GtnIdqr3tD4ehS72RDgqyzv3VY1+xWBlo5sEmmrLjeI1qKZGM/tDQ==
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
Subject: [PATCH iwl-next v2] igb: report the EEE LPI counters in the ethtool statistics
Date: Wed,  9 Dec 2026 09:12:31 +0100
Message-ID: <20261209081232.54935-1-maxime.chevallier@bootlin.com>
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

i354 doesn't deal with EEE in the MAC, but relies on its PHY for that,
it's not clear wether or not the counters are available on this platform
so we don't read them here.

Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
---
V2: Only read the counters on platforms that seem to implement them.
    Note that sashiko recommended clearing the counters, but the current
    implementation mostly clear base counters, let's leave the LPI out
    of that list.

 drivers/net/ethernet/intel/igb/e1000_hw.h    |  2 ++
 drivers/net/ethernet/intel/igb/e1000_regs.h  |  2 ++
 drivers/net/ethernet/intel/igb/igb_ethtool.c |  2 ++
 drivers/net/ethernet/intel/igb/igb_main.c    | 11 +++++++++++
 4 files changed, 17 insertions(+)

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
index c75d78badf71..c5a3b3f8b2b5 100644
--- a/drivers/net/ethernet/intel/igb/igb_main.c
+++ b/drivers/net/ethernet/intel/igb/igb_main.c
@@ -6936,6 +6936,17 @@ void igb_update_stats(struct igb_adapter *adapter)
 		adapter->stats.b2ospc += rd32(E1000_B2OSPC);
 		adapter->stats.b2ogprc += rd32(E1000_B2OGPRC);
 	}
+
+	switch (hw->mac.type) {
+	case e1000_i350:
+	case e1000_i210:
+	case e1000_i211:
+		adapter->stats.tlpic += rd32(E1000_TLPIC);
+		adapter->stats.rlpic += rd32(E1000_RLPIC);
+		break;
+	default:
+		break;
+	}
 }
 
 static void igb_perout(struct igb_adapter *adapter, int tsintr_tt)
-- 
2.56.1

