Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744434;
	b=FtlxY5FRZM7XmecJWP4FE3HwnNzmqIAPtSmMpGCeIkL5BFdwAG82RdtC1vajfW7RQ5aK
	 OVGe4oFqCEJlzq3FiDpCd+Tzg4UYrgUhu0ifw8vF+fgkJRorncMc/PMIrLhVdutxDBott
	 cqhrp0fbdMXmcs8+i1xwR55tjSC/lNGrJ8BjrHckscI8h76NvQIJ9+WUXNxgdgqVEqEL6
	 2lgbYa+Y98+f328/c/2L63Eke2ruD0CBaGx6l3MGMUPWWtU/g4Ult3ZZ0vR6Wh7SXwGT7
	 P/ILkK69rzd6g8dCcRBlvgZYQJj6Lj93F2m9l+EuG7Tf5P938d1Tcgjf6z1c1WWEp1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744434;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=9vcsfISzRGOYK7WdViEG5uTnd0z0Uqmzdg0cM7v9QrY=;
	b=w85ApuTF3ZoVB2810QHKzxIYNCiLf8Hcmq3z3ZU0qZ4t8TlMWFfMQnqw2aPPkb1QGj9g
	 zijbH1ihTO8Und7hOfYoZuYLYAu+9zROJlkJ36RIRoMp2PxAO5G41j2cztPj0MvMXe3hZ
	 UyIevvdz0rmFYgp1x5REJEJcC3kIMJxGJtmh+xvNv/EqMiH2dgO0jmHRnwa5I9v5bOSTl
	 p7Mz48O8C39dBdL5dWyLADmtoqyOsoB5vPdSwoZknxUXK1UiDcOSE6j1bKV5XeekYvIu4
	 XRDPhl4zvqzB2MwXFMzwed+8ZdtKjgAnXOw7cTDPdKi14PN5WLvy2lDYCi6vnNGas6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=JiK5Dlge;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 080DB606A33A
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 15:40:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 080DB606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=JiK5Dlge
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id A577E4E4189F;
	Tue,  8 Dec 2026 15:40:32 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7B66B60259;
	Tue,  8 Dec 2026 15:40:32 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 5761711EA1633;
	Tue, 08 Dec 2026 16:40:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796744431; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=9vcsfISzRGOYK7WdViEG5uTnd0z0Uqmzdg0cM7v9QrY=;
	b=JiK5Dlge88Qykl7VnxKdea7KBRkY2EtyzeFBkLFPiM/SVHTJZvvd4h0aOK0thYpFSv3YUM
	Ip18/YEbwd+2WtKXEffLKHvD4V6La+T951kjXNDmWdutUmeDX5dI5UcJ8Kw1o6mQPdyx3z
	B/TC/2dT8kBG/asqRCgnRIV5YaYihPl4rMVvj0ssPPpKtJ/RdjC/fGB31KdFgtBd4PkqLc
	C7YU9/wnhr+tUsQrIugz0+slC3Emf35w83k5cfALhM3uSL5/YOZAk6qlhyl0AJ9opnKf3a
	D8s49yd2Mdc33PlrowsPU/gV2jqnPQ4EpiHa+irsAm93wuL/q64xoiTVAI45iA==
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
	matttbe@kernel.org,
	intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org,
	thomas.petazzoni@bootlin.com
Subject: [PATCH iwl-next 2/4] ixgbe: advertise symmetric pause only for full flow control
Date: Tue,  8 Dec 2026 16:40:15 +0100
Message-ID: <20261208154019.39592-3-maxime.chevallier@bootlin.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208154019.39592-1-maxime.chevallier@bootlin.com>
References: <20261208154019.39592-1-maxime.chevallier@bootlin.com>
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

When doing full flow control (i.e. rx + tx), we must advertise Pause and
not Pause + Asym. This allows differentiating rx only (Pause + Asym)
from rx+tx (Pause).

This follows the resolution done in linkmode_set_pause().

Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
---
 drivers/net/ethernet/intel/ixgbe/ixgbe_common.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_common.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_common.c
index 3ea6765f9c5d..001578327f9d 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_common.c
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_common.c
@@ -207,8 +207,6 @@ int ixgbe_setup_fc_generic(struct ixgbe_hw *hw)
 		 * through to the fc_full statement.  Later, we will
 		 * disable the adapter's ability to send PAUSE frames.
 		 */
-	case ixgbe_fc_full:
-		/* Flow control (both Rx and Tx) is enabled by SW override. */
 		reg |= IXGBE_PCS1GANA_SYM_PAUSE | IXGBE_PCS1GANA_ASM_PAUSE;
 		if (hw->phy.media_type == ixgbe_media_type_backplane)
 			reg_bp |= IXGBE_AUTOC_SYM_PAUSE |
@@ -216,6 +214,18 @@ int ixgbe_setup_fc_generic(struct ixgbe_hw *hw)
 		else if (hw->phy.media_type == ixgbe_media_type_copper)
 			reg_cu |= IXGBE_TAF_SYM_PAUSE | IXGBE_TAF_ASM_PAUSE;
 		break;
+	case ixgbe_fc_full:
+		/* Flow control (both Rx and Tx) is enabled by SW override. */
+		reg |= IXGBE_PCS1GANA_SYM_PAUSE;
+		reg &= ~IXGBE_PCS1GANA_ASM_PAUSE;
+		if (hw->phy.media_type == ixgbe_media_type_backplane) {
+			reg_bp |= IXGBE_AUTOC_SYM_PAUSE;
+			reg_bp &= ~IXGBE_AUTOC_ASM_PAUSE;
+		} else if (hw->phy.media_type == ixgbe_media_type_copper) {
+			reg_cu |= IXGBE_TAF_SYM_PAUSE;
+			reg_cu &= ~IXGBE_TAF_ASM_PAUSE;
+		}
+		break;
 	default:
 		hw_dbg(hw, "Flow control param set incorrectly\n");
 		return -EIO;
-- 
2.56.1

