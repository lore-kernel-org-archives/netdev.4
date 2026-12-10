Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906119;
	b=vbX6If0SRCnkvs//xOFJKDrdj8sHvGB1T5m/3UnI3NVSaC/CScxFr1jsP2QxjB83rjM8
	 mlCrkvChHw7iadChZNPORqiVL9wIS60g4VXWWE27wV+jMFcIhQUTeYUaMCsHbkfow8WJy
	 c39Q6A9lKANP4HgTKkSFnlAzoTULoMjfnyAzN3cj8qRny1c3gn5Q6j+An0gPMFXfV2U2j
	 Ir8XuZnwlgNxaB8+TLjmQs6JuxATlwzlNKWopU1UduA2WuqtqvN4iqI26/1ti3DWgB+3k
	 NiSPqqqvd58mVh3XFaIfGHRc5QWZa4O5khKZ0AsB99HUIl0Q+DoFGWBVHjCEBUW+o6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eD9b1WoRqoQ5dd9REAQ74RPjbsc6/0+Jua3USI9il+A=;
	b=LKpmBJTIzr4NADKGRVUVbEAoIyf2pQcCMbU/ndfFQws19lzRQGMvjtPhoweIbD3tNjP2
	 B4aNMNcXHPHoiBuuaWU5Fgv/C4uY/7TEfncW598ZFaN+hn/E8chMb6lMN5yMg9Z1EZBGY
	 c3LXeWixhqMk7vXsFh+hjChM8Ps8mix4KHntHp3UtV9NYFloJ5J7DACn2f+ek9YQDFRt3
	 RdchEZwNchC517au9FPM5r5ArPNr49C5QA4IGE5LurE64T3AhcOg+8RSH8vR4C/ZGoajC
	 ICw8PfN7PpHQYdgs2SHclvjqSn9rnzM4TdiUSyDTYhIoX3JKWy8G4zfooObc9hhd8Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mprLPGNz;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A48B760A263D
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 12:35:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A48B760A263D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mprLPGNz
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc1bb3e785so3458275e9.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 04:35:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796906117; x=1797510917; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=eD9b1WoRqoQ5dd9REAQ74RPjbsc6/0+Jua3USI9il+A=;
        b=mprLPGNz9wo5ZV21x9VFUUPdCrIA99VFmtUc5b4xqFUKlSfRmNAQhGmJGeHosa5LdE
         887jluXnEw5JHy6fouP/7pB35v9UPHxMc50tQv+ENYd1kyMui8HYPbkZ6MyUh4rI1gPT
         F0BQc0Z7tkIqfblGnTcfzbwt6RWSS0wzghM4cfCb76L6EXQStzyjTa8ugJP8BdllRIp6
         TyBD7Kv2aIytEEIjoNQtrnMwqbkK8YbodDgbTgrDJOYoVA1Crn3b9q10wlTcUNUmIB3f
         DImn1l7J5pSZH4bx4oRd6Uo6/WDJr7RoVVncBtqa9pwUlRjer3E7H9zUAGhawPFMXKJh
         Q5nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906117; x=1797510917;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=eD9b1WoRqoQ5dd9REAQ74RPjbsc6/0+Jua3USI9il+A=;
        b=PqikEKatvzhhotsB4uub2TjE1z3Qj/3uoW4BVSFOcMj0E+NSH0zm33lboUI66sv91q
         mo7IPkh68QLeMv94cWj0cuC/1i69HGVT0Cw3bNiWmCqVxUhos4t2YJBnN74m468nhRhl
         l6bQrf11YDTiZi9qJMOjjxK9VK71J0jrvJDuIX6FRMwwzsDZyOmS/1DcwFFE+kI+yi/i
         n1qUB2BnoG4TJPnj0plM1czZMcTTW1I08P8mPugoduX5czvV71fP5+3fp9MHSIU3JHdU
         m9yEYNcCoJAFyZby4bz9gv5fl+WYdjmdcufV9ij8vNY2EwK0s7J1BJuW6WvZyXGeivNs
         lhXA==
X-Forwarded-Encrypted: i=1; AL+hErHyQDi6o5yrfyaSkRyYH9T4Va2WnPAYC2bNSR5p/4JCYsVhH4ky/ZLGCAFU9rpVFAPoJ+NYo8g=@vger.kernel.org
X-Gm-Message-State: APuU4Z+KNYj2vRY7JXd3YqrC0z7SlL2I3WqouKrUwQfvAtnahkLnb1VW
	2qvbus7M50tqAXa95tEFQKduqaUefqiCQ9bD4bQyXYJL/FCThU10gRmb
X-Gm-Gg: AZFdTZf8+AIEPgb58vEbKjGmavofl9Hb8Z6EzdX6DIAM2G76x2FfJMzdoCSttMpuPqK
	f2muWqAQ0DER9CLyCRCdHqzU0HBtdARdvxLv1DoeNpaxUHbJ2B4U8c9rK60TnaGci7emyBzBb4y
	HVob+ZYav/k30XBfXeYg93cx1p81S34D24t5ZkxKdVmsCXi4SoJxPum9dPecW5mh9f+xxI+2llQ
	fwMj+Pu+vdCaW+2tn/Ak87Dm3MRfe/pjpLTski7wG7MLQ0g9zcxt0gl/Y3uqcQOpJjbHnSrwyrN
	dhca2C/jWLEoA4qqya+C5NOhFvRsCsUbU90SHsqQ6Y+z8p1XkQ6eQiSXjwjBzuGe30aY/VZP0N4
	BlZVcG0gFEubVCCh4IQrfu7/Eds59R1Ioui5ajbVue8R2TqF6LOP1eKpcCBMsynbi2S6UBnbZLE
	GX8+kYlO2iuXWVJRDV050Ag2K7uOPMN+Hcoez080y+bJ0t6z4He6mCMsPiHZ1zCjyhmCB0uWbG5
	UZlLuNvcEc14EpajiDXdTPlRpcU7ytijwD6rWsoKJ3hTBOAFO6Pp3zinr/BKZTwhA9IzHRG5kCL
	82XmaRKS1RQDNrlmw3r+sZCXEZqzddVFjCRHTsc5OdS4hrNaF+P1FQhMm767znx/mCy8hN8J9iu
	s4YkuT7V9NfWAWsor5hQlBfEzh/U+IOV45A==
X-Received: by 2002:a05:600c:4eca:b0:4ba:761:c0c5 with SMTP id 5b1f17b1804b1-4bc0ed409d2mr103785085e9.5.1796906116974;
        Thu, 10 Dec 2026 04:35:16 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e1b6e4e628sm5042867f8f.24.2026.12.10.04.35.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:35:16 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	"Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	llvm@lists.linux.dev
Subject: [PATCH RESEND net-next v25 12/15] net: phylink: add .pcs_link_down PCS OP
Date: Thu, 10 Dec 2026 13:34:39 +0100
Message-ID: <20261210123444.1105789-13-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261210123444.1105789-1-ansuelsmth@gmail.com>
References: <20261210123444.1105789-1-ansuelsmth@gmail.com>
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

Permit for PCS driver to define specific operation to tear down the link
between the MAC and the PCS.

This might be needed for some PCS that reset counter or require special
reset to correctly work if the link needs to be restored later.

On phylink_link_down() call, the additional phylink_pcs_link_down() will
be called after .mac_link_down to tear down the link.

PCS driver will need to define .pcs_link_down to make use of this.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
---
 drivers/net/phy/phylink.c |  9 +++++++++
 include/linux/phylink.h   | 12 ++++++++++++
 2 files changed, 21 insertions(+)

diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
index e5483d3d72b2..031a63e9054d 100644
--- a/drivers/net/phy/phylink.c
+++ b/drivers/net/phy/phylink.c
@@ -1396,6 +1396,12 @@ static void phylink_pcs_link_up(struct phylink_pcs *pcs, unsigned int neg_mode,
 		pcs->ops->pcs_link_up(pcs, neg_mode, interface, speed, duplex);
 }
 
+static void phylink_pcs_link_down(struct phylink_pcs *pcs)
+{
+	if (pcs && pcs->ops->pcs_link_down)
+		pcs->ops->pcs_link_down(pcs);
+}
+
 static void phylink_pcs_disable_eee(struct phylink_pcs *pcs)
 {
 	if (pcs && pcs->ops->pcs_disable_eee)
@@ -2052,6 +2058,9 @@ static void phylink_link_down(struct phylink *pl)
 
 	pl->mac_ops->mac_link_down(pl->config, pl->act_link_an_mode,
 				   pl->cur_interface);
+
+	phylink_pcs_link_down(pl->pcs);
+
 	phylink_info(pl, "Link is Down\n");
 }
 
diff --git a/include/linux/phylink.h b/include/linux/phylink.h
index adc2ad06f6a6..f765e56b6ee7 100644
--- a/include/linux/phylink.h
+++ b/include/linux/phylink.h
@@ -535,6 +535,7 @@ struct phylink_pcs {
  * @pcs_an_restart: restart 802.3z BaseX autonegotiation.
  * @pcs_link_up: program the PCS for the resolved link configuration
  *               (where necessary).
+ * @pcs_link_down: tear down link between MAC and PCS.
  * @pcs_disable_eee: optional notification to PCS that EEE has been disabled
  *		     at the MAC.
  * @pcs_enable_eee: optional notification to PCS that EEE will be enabled at
@@ -562,6 +563,7 @@ struct phylink_pcs_ops {
 	void (*pcs_an_restart)(struct phylink_pcs *pcs);
 	void (*pcs_link_up)(struct phylink_pcs *pcs, unsigned int neg_mode,
 			    phy_interface_t interface, int speed, int duplex);
+	void (*pcs_link_down)(struct phylink_pcs *pcs);
 	void (*pcs_disable_eee)(struct phylink_pcs *pcs);
 	void (*pcs_enable_eee)(struct phylink_pcs *pcs);
 	int (*pcs_pre_init)(struct phylink_pcs *pcs);
@@ -697,6 +699,16 @@ void pcs_an_restart(struct phylink_pcs *pcs);
 void pcs_link_up(struct phylink_pcs *pcs, unsigned int neg_mode,
 		 phy_interface_t interface, int speed, int duplex);
 
+/**
+ * pcs_link_down() - tear down link between MAC and PCS
+ * @pcs: a pointer to a &struct phylink_pcs.
+ *
+ * This call will be made just after mac_link_down() to inform the PCS the
+ * link has gone down. PCS should be configured to stop processing packets
+ * for transmission and reception.
+ */
+void pcs_link_down(struct phylink_pcs *pcs);
+
 /**
  * pcs_disable_eee() - Disable EEE at the PCS
  * @pcs: a pointer to a &struct phylink_pcs
-- 
2.55.0

