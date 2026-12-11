Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977922;
	b=KFbgwBsWPtQomtePuSNfC+MkT/49MA4Cv4ropNWkPhwVyLIDLKHCi6b0YqrauUjY0dh9
	 wQLqbV2fqMmqjWQg1WK/wukLVKnJLwcmsPXCiZ5oBtSipkXrzIN9yzBVo4lphDfg6KSUL
	 0De/S7PRJ0VgnaTXHi52IuzcbUaWWMlojQo8XDoF0ftVc3/DxUJhjR2xAhoR67S6QKBHq
	 iVW5b5/wOoWQxpMX7xIXpCpdR2UgdZi7PbCexGNgM/94/VNnTmJhkA5QaN59PjpoBJCWI
	 0xv/pol3cB+7d0hVRarV5Z0/+rqeUaqQBb4irOdxtUOdM23I+slq395JvVHvFhreprQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977922;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=n0PZdlkJE7nVwpgNEqhGNCgeO6yt+23VUDcBCVXwk1A=;
	b=MGqy3h69NWASwVEZ4sOrXa7TDVQ/KWLKFEILwEnJoBXP7d4jVeQbnk1HkZ9atooRwHUE
	 tXWXtppOtLgTuHpUrD8RkAQUhFeMLbaD0iTNSeRBmgoSbzFYlS3EyujsFNUPUv/wultGO
	 XHaVB6xmv6uTlcudhcaaVB4WrXv+f44eBv+iGRmcANLjt2gKFL9vDR+WXYFQ1ovdy6aX1
	 Aq0DtS2H4YoWCVqxeyqKCcGGcrlHYGrAp0/hDd1PA8m/a6VOQa7TEUP/p8O/f97z5RWvh
	 O2m67LElS2dS4p2cZhNvK2KZuJauNjWkp0laS6EVClECdBQEtjQpdN8FDBfe1e04NGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=jGvFWMLr;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D1BB606A330
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 08:32:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D1BB606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=jGvFWMLr
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 1130EC01306;
	Fri, 11 Dec 2026 08:32:10 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 350F760223;
	Fri, 11 Dec 2026 08:31:55 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2278B11ED13A8;
	Fri, 11 Dec 2026 09:31:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796977913; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=n0PZdlkJE7nVwpgNEqhGNCgeO6yt+23VUDcBCVXwk1A=;
	b=jGvFWMLrKGJeERMzC8BChyMxgh/H8qRjXjs5IuPrIcjYJBt3wb5B8maFZDe3P3WIjfa9J2
	h8gDx5n/Ce+U19G31aDsf7VOvwBVXOFmb/Xz3DZtaHEdL7vIcTIW0bep7nCnSck4+kCth8
	TYryrz15SiaXcCmhoSkILWvzYcfwPwPTvL7r/FZjk4h66y+1Skucjzc0s5gBtFGXI9rS3O
	FuqJHIE3b96r2gdHWNeLsxLQxNpsrL8papqsTh9ReK7dxlWYZdHfzph4diQ7D38lKcGc+l
	0XZzCrUMkZaNWbB1lbsHVDK8aTnqCCFr7CB5CYD519ioPCKnEzr8NKlyfnEerw==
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
Subject: [PATCH iwl-next v2 3/5] ixgbe: x550em: advertise symmetric pause only for full flow control
Date: Fri, 11 Dec 2026 09:31:39 +0100
Message-ID: <20261211083142.186032-4-maxime.chevallier@bootlin.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211083142.186032-1-maxime.chevallier@bootlin.com>
References: <20261211083142.186032-1-maxime.chevallier@bootlin.com>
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
from rx+tx (Pause), following linkmode_set_pause() as in the more
generic ixgbe path.

This was compile-tested only due to lack of HW, it's not been
encountered in real life, rather reported by LLM review.

Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
---
 drivers/net/ethernet/intel/ixgbe/ixgbe_x550.c | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_x550.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_x550.c
index 4a0ccbf448a2..14996f827448 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_x550.c
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_x550.c
@@ -2886,15 +2886,16 @@ static int ixgbe_setup_fc_x550em(struct ixgbe_hw *hw)
 		 * disabled by software override. Since there really
 		 * isn't a way to advertise that we are capable of RX
 		 * Pause ONLY, we will advertise that we support both
-		 * symmetric and asymmetric Rx PAUSE, as such we fall
-		 * through to the fc_full statement.  Later, we will
+		 * symmetric and asymmetric Rx PAUSE.  Later, we will
 		 * disable the adapter's ability to send PAUSE frames.
 		 */
-		fallthrough;
-	case ixgbe_fc_full:
 		pause = true;
 		asm_dir = true;
 		break;
+	case ixgbe_fc_full:
+		pause = true;
+		asm_dir = false;
+		break;
 	default:
 		hw_err(hw, "Flow control param set incorrectly\n");
 		return -EIO;
@@ -3615,15 +3616,17 @@ static int ixgbe_setup_fc_backplane_x550em_a(struct ixgbe_hw *hw)
 		 * disabled by software override. Since there really
 		 * isn't a way to advertise that we are capable of RX
 		 * Pause ONLY, we will advertise that we support both
-		 * symmetric and asymmetric Rx PAUSE, as such we fall
-		 * through to the fc_full statement.  Later, we will
+		 * symmetric and asymmetric Rx PAUSE.  Later, we will
 		 * disable the adapter's ability to send PAUSE frames.
 		 */
-	case ixgbe_fc_full:
-		/* Flow control (both Rx and Tx) is enabled by SW override. */
 		an_cntl |= IXGBE_KRM_AN_CNTL_1_SYM_PAUSE |
 			   IXGBE_KRM_AN_CNTL_1_ASM_PAUSE;
 		break;
+	case ixgbe_fc_full:
+		/* Flow control (both Rx and Tx) is enabled by SW override. */
+		an_cntl |= IXGBE_KRM_AN_CNTL_1_SYM_PAUSE;
+		an_cntl &= ~IXGBE_KRM_AN_CNTL_1_ASM_PAUSE;
+		break;
 	default:
 		hw_err(hw, "Flow control param set incorrectly\n");
 		return -EIO;
-- 
2.56.1

