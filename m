Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737796;
	b=X5nSDPkz1B5UpmL25n69WMy4yZuykAGzcGb3fCgGgwrgnjJbBYc65CRizXWqnQ9zh9Zv
	 7uXasv1z5mD05UEzdUVa5uea1UcNuKGx/WcVaslnOUy+LTDTlZFSDLhYM4QQtU7oggBkZ
	 UetdedtsWF3XIb34Khf+oWtKgM80r2dmCZfqkNa4n+XDMi669j7f/E+qMWdEi8sjC4qmT
	 6MXqxMJb13gTRr2lBZ2715NjcWwLJeG9GhB/acPgg/NpQ4CVOtvRGT/b262jtCFtrRhUK
	 bEY1WhuBNTBY+IXW/hszmDL0ooHGudW1vgQjJY4kYVFjAJ6BcxG3jPgkgbiQHIK8AyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737796;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Vta4r85+J1pa20RCwZc/GQvuoyca/903272l2BcRjfY=;
	b=f8zkZ8LHZN2yguU10jLRHYmWN80PozXd5g1Df9qwWrl2vt+E1+rAVRd/IQXrq287isDr
	 IiAb5QztaVLgu/A5SMWSZBspw34ETJx8WW11GzZOYFuYalj66PLbtUqDE1MSMbs67EQCe
	 SDYgt0ivFat2ci0Paxvdbx+lSQAiFc++7ch0BRpunWI7RIzkwkxGFQzXFf0fkDfP5N1va
	 EIc6PF/VkfOnoa6MV95LvHtVdu4X4hUHj8MsB5aehuc+0vsRv8luZsaCUeA1aGS6bndYl
	 42U8WHuRgAAVjNGUrRWN/4HdNVVm5LgrDH+9ugIRXOpozuzF28q4+Hbp1B6MvqjmOkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=suxqIcqe;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E72B460A5BC3
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 13:49:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E72B460A5BC3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=suxqIcqe
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-49d05d51553so31511845e9.2
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 05:49:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796737794; x=1797342594; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Vta4r85+J1pa20RCwZc/GQvuoyca/903272l2BcRjfY=;
        b=suxqIcqeUNg33QDmfa/S6k9t3IS7h5Na5A7ZtdF892E+/pdSntDkb+05GVZwwoT71q
         FDpaGumlPoFaDkUvhlPM+4hUAPKfE73oJurLq2p6jHfPeRMtWZGZ+wIrTnnBUAQOsxIR
         kiIgRB35tK6URWRso0j9ZN6KZ5HB+5GwcBAKM9mOD8PkpsHyUlhs2+MozMPodrxKaCIz
         3BMwl8qXcc2HPCnuT+iVNHTqaFKaPFj1ikmguhilLPansDq3u5+k79opPw/PDCIuct6S
         Ac/Tj2BLqM8VPzHtP9FKe9T6fd3RsY7eQ9udKyBo+kPZO0/jSUlOgnOvmnFOYa/X5eDy
         KmJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737794; x=1797342594;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Vta4r85+J1pa20RCwZc/GQvuoyca/903272l2BcRjfY=;
        b=dj0n5zQiwjhKV851c3l7LHQ6s6Of7CFh7LSELUjcMs9G9Dtjk3CDE/D0uCip6QsFyG
         GbZTE0pgaVpZA0ZHEW0VD02qGMD8CjpAF3Yo4racgY9URRyp+rCH3mpZ+ndyVkBo/N5m
         z1JIbUheJLrbn+UvCehCkW9r5a6Z32sByzsaSU+2WplazIdGJXVy0phFGSibmM9l+Z53
         gwuR4yIK/7o8rW1OI5x4RrXF85IAJVNsITEtZhg1h0d8JFaClY+8mbxNYo5tNGwDbTaY
         EgZi1dEn0qGDfn464szrt1J5vJj0gYZQyJMorZTh5htPmw6eegjzQSyasLlwokuGLr8F
         Mdew==
X-Forwarded-Encrypted: i=1; AL+hErHwjY6djQD6LMO5m85JsEAo9LHSAgkvRiQHD7VjQQLB4+4guBlPwDVSL5B4dG0fvv4fa/UR0Qs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+iWLctDRL1EjZrLbGUyXiX4gj52+4PUT6AM3Hph/UCtdl2mYMt
	srLV+JwR7fBtZ6a3g9nhjckNF+bGsyeLadBXBc40mXZBEfmqp1Gsj/rD
X-Gm-Gg: AZFdTZcLCNcaeWqKgHVveoOiW7u0TzgCvSvrUPpTl3AGdHx6DnxtlWD9Bo/GrmZreXE
	q+AqxXTnScBjp5yDCjmPRV1eyox+m+Tf/p23qc38Y5o5V/N983OLJA+4ym3IBNvHOSnoBTtoDEN
	+JbRVMdybPj7+6Ps+5ghDC9m6+fEP0+bqHP1cR4Y4aTR7M5db4ZXLlFWsw+QcES1LJL+2uJb0vq
	5iE3mA/uV64aS3ODVYftdOIKfcA6mX6xUomU/mfT7eX5CvC/lxIi5WE4I2DSBhTOGdr0GQSBJOf
	Gb7RBdJvBMcD3ioMmMmMY7s9npU35j7dQgDkKO46vKdPyEVknUe0o3pIqQ06xTV3cE8XrnfGuIo
	tppuEkPTsLekrizSZMjpeU0q8of1384CMXqHnU7UNla3S5c5wXFxznrz8k87dOXiVg9ToKekAP7
	S/4Jn8/SsUKUtd86OxEWPbLSBAvo2IaUCtaFgac2spgBPlYxTRmYxtpJl1D1BJ8YXQpMDLJHnvM
	HtDUfvtegj6x5/pP2ZV5ljhnDKzGMq7I/qEq2VQu8qKRBf0qD2mNYf7C1XslTMG7WLqgun64gJj
	Z1/IDCgYim6htzfnoF0X53LW+l1NxmLtHZ9Eqs66S4Co4c70pOP2n5Zi4eiKH5y2E68K6a2Kajk
	lq/OkQnGKOZiq251cqb4=
X-Received: by 2002:a05:600c:848d:b0:4bb:7007:4a5a with SMTP id 5b1f17b1804b1-4bbeb8d50f9mr278124595e9.23.1796737794315;
        Tue, 08 Dec 2026 05:49:54 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc078c209asm65540335e9.1.2026.12.08.05.49.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:49:53 -0800 (PST)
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
Subject: [PATCH net-next v24 12/15] net: phylink: add .pcs_link_down PCS OP
Date: Tue,  8 Dec 2026 14:49:06 +0100
Message-ID: <20261208134922.236684-13-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261208134922.236684-1-ansuelsmth@gmail.com>
References: <20261208134922.236684-1-ansuelsmth@gmail.com>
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
index 1a0fa33c4368..a1bca2b1d087 100644
--- a/drivers/net/phy/phylink.c
+++ b/drivers/net/phy/phylink.c
@@ -1382,6 +1382,12 @@ static void phylink_pcs_link_up(struct phylink_pcs *pcs, unsigned int neg_mode,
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
@@ -2025,6 +2031,9 @@ static void phylink_link_down(struct phylink *pl)
 
 	pl->mac_ops->mac_link_down(pl->config, pl->act_link_an_mode,
 				   pl->cur_interface);
+
+	phylink_pcs_link_down(pl->pcs);
+
 	phylink_info(pl, "Link is Down\n");
 }
 
diff --git a/include/linux/phylink.h b/include/linux/phylink.h
index 9ce66b034437..d53319e67f77 100644
--- a/include/linux/phylink.h
+++ b/include/linux/phylink.h
@@ -531,6 +531,7 @@ struct phylink_pcs {
  * @pcs_an_restart: restart 802.3z BaseX autonegotiation.
  * @pcs_link_up: program the PCS for the resolved link configuration
  *               (where necessary).
+ * @pcs_link_down: tear down link between MAC and PCS.
  * @pcs_disable_eee: optional notification to PCS that EEE has been disabled
  *		     at the MAC.
  * @pcs_enable_eee: optional notification to PCS that EEE will be enabled at
@@ -558,6 +559,7 @@ struct phylink_pcs_ops {
 	void (*pcs_an_restart)(struct phylink_pcs *pcs);
 	void (*pcs_link_up)(struct phylink_pcs *pcs, unsigned int neg_mode,
 			    phy_interface_t interface, int speed, int duplex);
+	void (*pcs_link_down)(struct phylink_pcs *pcs);
 	void (*pcs_disable_eee)(struct phylink_pcs *pcs);
 	void (*pcs_enable_eee)(struct phylink_pcs *pcs);
 	int (*pcs_pre_init)(struct phylink_pcs *pcs);
@@ -693,6 +695,16 @@ void pcs_an_restart(struct phylink_pcs *pcs);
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

