Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844438;
	b=WENdZuzCyFIbvicgLqBWmslW32D+mcf+VdZIvey8zE3HD/PZYIFAwk6TemD6uvYniGD5
	 flXaCCRTuz6MjVndaCewDlRppl0e4dmtDFONfwaAycp4CKAr8D/mfKDs2R+CRuxwYLl20
	 e0k6+kyK9e96wo8g8rJBsv92v8bDURj9UZJ43sBJxx5C2qQt8bkAZ6BOSz02SmOf30Zrt
	 JP7EhNvRBzPkpoG7EPTABryROJ51C6K8lLLugf8VeNS1LKaAf2EbR1wfGxS8LIC3Wrs8D
	 MedvSyHsh9tm0I7ARUomzAMxRggEbFSvRTLJk709fXpNdJwQuv0JnWFwGp19JciHhvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844438;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eD9b1WoRqoQ5dd9REAQ74RPjbsc6/0+Jua3USI9il+A=;
	b=YfBf/T6O/OfPdT9OKcvkhbUMismqwReBLSCZ5WxyZ6H3HD1KAO9pfJLWihnX5TLmZyiZ
	 IyqKbf9Ue0rZGRwUfD7Qm0RnDXEdPMHYzFnXU9ebzhJvimRKh33OUEQ3bjURg/868q38J
	 2zi6kKDd619SdGEUDiPy5IeEIB+ZOhpm5fSc9dYFCzS7fWBnrVDDBu4i16lT2QMTQaxaB
	 cs6llTF4Q6vH/74onFJo3rAifuHrHgoDiQN13LsWRXgWKX2960sRs6dP1n073f8/XkmZb
	 JZ2pK2kJSJBAOjvEfDCKkAsmlTtfeM2S8IMoFN6pxtl+qIFUoMC3wjxV02eS/0yYFlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=He7nh3iG;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D9E360A6F5A
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 19:27:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D9E360A6F5A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=He7nh3iG
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso11886545e9.3
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 11:27:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796844437; x=1797449237; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=eD9b1WoRqoQ5dd9REAQ74RPjbsc6/0+Jua3USI9il+A=;
        b=He7nh3iGMO1c7o+htKYOrtTCcUn3jg6nnArp5QY4LNgyx8ZdhPQbuX32kCowIOX6Gt
         DzFFADXM8WGsvTv3hRR3kIm8k1HfsMRElYk0+IYz/lFsZy+7Y1BY5Mz4cwuIcFpACgTG
         0yHdjvqJiiQ5jXJLPFgV0njDfkTOEZJ4sgauUXI72/eQ6zgJaxKUgP7zOUu9H7rQa1HB
         w6Q7aYHdCEFAmookhPHkDnGhARVKiSFxOlhzeO80nr2trsnx7rc0nW/r6gUKCzVXoJwb
         4A/Q979zVve6YPtXhofIgaCxFM9V+8dbH+xXoHeFs8Af2p/bBpeHVJesCERbPOHzcgzT
         kR0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844437; x=1797449237;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=eD9b1WoRqoQ5dd9REAQ74RPjbsc6/0+Jua3USI9il+A=;
        b=f9V1N5W7vbeINdwS/rU3hf411LrXNVPK49mVMvcuAFnH2qbE8RmvWo8aJLH/iQxYot
         Nn/xXg0GwVn1P2OqVhVWB/Cemek9BEZyJ7vagFkSNws0A6TYkl9vemUJiuQOqNo3i+wt
         /jjvNXq4AWni3GU6yujkoM+SqOgBftt0CUEXM+hvlXKElLr2Qyl/Fmt1OCDr6x3R8sIp
         pcYvr7s9bipoV2f6Ax2JWKSecq1qzrlG3UL58IuDphvPr2aHMozEt+t/vcNdNJvgfJDf
         DNsGEKLO/cBHdccMgiwxzuyXu3RiliVSWx9CLKr5nCzNRQpXf+MCS0jzTfUwO4luQZYS
         L8pw==
X-Forwarded-Encrypted: i=1; AL+hErFVwtkALAPNwrM5XzX2l3/r20SRVlhKEv/HgCg4X+YLY+v03n6MbszStH1sb2h/y/PdM2lsLoo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9nFFkKHIKJ54KoGOGa+1OtFC0Q7vPkfB+eiLeCh9vcWHCbBp1A
	pn0jDZSfsAal2NsyWh2WX6j+aam+kG6bEBIeMMyZhjw1xJkd9SCqzVzl
X-Gm-Gg: AZFdTZdDLOS2GHoLcLnt7kBnt7dUYzzjcSPRT+b6gcAyKpDf+yA8X4AEVeqS/yTUGnn
	eVvU+Z6A1Plf7NLZnhAVtjWUUi8/3N+zp9g8S5k5tjBbaFWouQ25K4fuivW5UkjnSIC0K4CYOUc
	OnW+RTmzlqgZuTOaQVoNkKu0axaC1T4qLJ9cVwogFMGUAy5S4BivTs5a4nOe61lFFXSKMVG/8k7
	pMcIKzPurkriLwWl0CEhME6/JoOq3OswqyPclFGP5Y3Eidq6waM2A50MSytvfNu22miGoyQqHxe
	PT9T7+C74BoWRsNdtUd9nawlK70MOefPPWs/hJ00d2MDtRqsIhyC1uff6RUOyli2PV3hP7/aocE
	WYijeqqxNOunKq0iPwfjDd7aqKhlfgMhhkiyEYd+xqZ/9JhSR03uXBka6bu/mSv95tZjLlAGeTX
	KTteMSeY5CZS+4zLfAEO7+RJyW3jAO0C5wiQBZzhrWN09tJe0wKlFdl2aCrU1gUoLyfe1suuKjv
	nITflREYiOvsfAx4gVossR0URcD3VKgsJ+KP4c4YvKApdgw2sF+PW+NPQabG1nM6BDJN8tEeNZN
	RapHOViPfmgIGMZ+QlyUN1+0FEJ8Loc8qG+F7Er73+AWj+omA13w5UwTqVQt6+c8L1dxidAqxkt
	RLE0Pg4G25xf6rhsesEgmI482glQ/RF7XTSaJq7lohML9ah9lqN0C/Ic=
X-Received: by 2002:a05:600c:a46:b0:4bb:e561:dda3 with SMTP id 5b1f17b1804b1-4bc0ed3d1e2mr71380555e9.23.1796844436753;
        Wed, 09 Dec 2026 11:27:16 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e029007665sm8658055f8f.38.2026.12.09.11.27.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:27:16 -0800 (PST)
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
Subject: [PATCH net-next v25 12/15] net: phylink: add .pcs_link_down PCS OP
Date: Wed,  9 Dec 2026 20:26:36 +0100
Message-ID: <20261209192644.816952-13-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261209192644.816952-1-ansuelsmth@gmail.com>
References: <20261209192644.816952-1-ansuelsmth@gmail.com>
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

