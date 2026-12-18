Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.239.133.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797610404;
	b=4G6sXgWFpHasD3Jt4wN5kt7k3wAcOIpYPJRDTjwq3ju0iHxufnNYd0zBDeajQeZ6vlmq
	 XUQBkUNtq0mWiCTu1KbZQAxFnpAMoYHnyqZaM2MlTh5pJhxvClnxlsaVIiCWsCxKgz+zF
	 qDjS0UCPDnoMbd/VaAFaFmgO+A5A4rsG16VTzWrhV80CUmjVKBo63sJEG1jK7lG1hzg1S
	 HyNSyA5CFpAxTa2LULcOe5NDrHiMa7bF3LeeSJrdHJuYng8rcudlz2Q2A/8I/jlnkznxJ
	 V96Pnel0P4x1NoAxETMLtHD7Oy7fDxrbVCR3r93IOXUfXDpqjwMfGYHoOzhvz0hpXXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610404;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-Authenticated-Id;
	bh=k/+6SUAIs8sayk7hESm6xeoBAyCn3NooV9Bfeim7UV8=;
	b=M2cLjU+OU3ZsY3VRIsGyN4av0JjcGkb9fQTeNwOfQFHRnzJD6uaJu8hxxlJRFwBRvB+1
	 kPvcRcTnBmnyA7rkxdh0rPfXipsL1OooytGJYqhemSUmSOnbvppBoEGJctiZJ6vC9Xn5Q
	 45vhH7OJGw57wFmpobSfkGA25QXH2Wyu7IPie86YaouebJPxGVtVnZ3pDUu9ITPO+NWed
	 u0NFgENJ9YoCk8h2SpnHFZ1Lh/o5qgG5EZlVuWh+BvGjpkDF8hdal4A7rqixuZ7+d75s9
	 vnKQlgbTFU+5jjHsUP2Va3pcXJcigsE9t2Jrs7Ra81dzn+/iutBsVQgPtxOMgKYwCSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kubik.pl;
	spf=pass smtp.mailfrom=kubik.pl;
	arc=none smtp.remote-ip=213.239.133.39
Received: from mail-e618.seohost-mail.eu (mail-e618.seohost-mail.eu [213.239.133.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D1C9606A684
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 16:13:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D1C9606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=kubik.pl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kubik.pl
Received: from static-46-238-236-132.awacom.net ([46.238.236.132] helo=localhost)
	by h84.seohost.pl with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.99.5)
	(envelope-from <piotr@kubik.pl>)
	id 1xeaa0-0000000DGDC-0gPK;
	Fri, 18 Dec 2026 17:13:12 +0100
From: Piotr Kubik <piotr@kubik.pl>
To: netdev@vger.kernel.org
Cc: o.rempel@pengutronix.de,
	kory.maincent@bootlin.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	daniel@makrotopia.org,
	piotr@kubik.pl
Subject: [PATCH net-next] net: pse-pd: report searching for a PI that waits for a PD
Date: Fri, 18 Dec 2026 17:12:29 +0100
Message-ID: <20261218161229.3766387-1-piotr@kubik.pl>
X-Mailer: git-send-email 2.55.0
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
X-Authenticated-Id: piotr@kubik.pl

Under software power control, the PSE core powers an admin enabled PI
only once its PD is classified. Until then the PI has no power, and the
driver reports it as disabled, the same as a PI that is admin disabled.
IEEE 802.3-2022 30.9.1.1.5 reports "disabled" only for a PI that is
administratively disabled; an enabled PI that waits for a PD is
"searching".

The core keeps the admin state of such a PI, so the driver cannot tell
the two cases apart. Report searching in the core when the PI is admin
enabled and the driver reports disabled.

Signed-off-by: Piotr Kubik <piotr@kubik.pl>
---
Tested on an SDG-9000 board (MediaTek MT7988A, two Si3474 with the
interrupt support posted for net-next) with Linux 6.18: an enabled PI
without a PD reports "searching", "disabled" after an admin disable and
"searching" again after an admin enable;
a PI with a PD reports "disabled" after an admin disable and
"delivering power" after an admin enable.
Not tested on other than si3474 drivers.

 drivers/net/pse-pd/pse_core.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/net/pse-pd/pse_core.c b/drivers/net/pse-pd/pse_core.c
index ae31175921a0..d7cf4de5df8b 100644
--- a/drivers/net/pse-pd/pse_core.c
+++ b/drivers/net/pse-pd/pse_core.c
@@ -1745,6 +1745,15 @@ int pse_ethtool_get_status(struct pse_control *psec,
 	status->podl_pw_status = pw_status.podl_pw_status;
 	status->c33_pw_status = pw_status.c33_pw_status;
 
+	/* Under software power control, an admin enabled PI keeps its power
+	 * off until a PD is classified, so the driver cannot tell it from a
+	 * PI that is admin disabled.
+	 */
+	if (pi->pw_d && pse_pw_d_is_sw_pw_control(pcdev, pi->pw_d) &&
+	    pi->admin_state_enabled &&
+	    status->c33_pw_status == ETHTOOL_C33_PSE_PW_D_STATUS_DISABLED)
+		status->c33_pw_status = ETHTOOL_C33_PSE_PW_D_STATUS_SEARCHING;
+
 	if (ops->pi_get_ext_state) {
 		struct pse_ext_state_info ext_state_info = {0};
 
-- 
2.55.0

