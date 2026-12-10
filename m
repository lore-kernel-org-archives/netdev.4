Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911482;
	b=Fj9l32acj75KPaJBlhSITpDXHZwRCaKKI9O+5Bfy3VA1MDiTKk/8BUkYRz/nRv8AiP+e
	 pKqI5GX+6gUFAS7mzI7Jr48nz/gPNUClYT/EQOv0HayDpHxtSZnqeExJTMNSL5INhtCxO
	 ojkMQKMgaWxvLpK2yR88CF63p1xy7sVaIATx/OyhRwtkNKv3iWPKhf9uqnHAdfx8T5BvS
	 W//lXTadhdpHpyhMCYyHrhX1Up+u39ZTEc2ljYqw9NBpzU9HAfNihGTZgoDENS4spppyb
	 iiJCyck9LXkBgW7a9Xo7Nhs32NdgPAQFCUMPHWPoa4/Vz7ZDj39ymJfqNqr7giZw47g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911482;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=cvsi420LyhZ4uEHZRk36XBe2iZkbb3GP1ZpiPo5svGE=;
	b=QlYpxXsOgY8+5jkmQOfmVUE9il83cFTu61m8mcfCzPRTmQltC+Mw8JutdZl5aQpLKA7q
	 8VL3ful+Hzrnhh1C+yb12fuzFdT9l4PNh2B6jmsGyBqre1ZHf8N3aac0DxxXyrz4vtI6K
	 zmHhGmW7PBu70hbZIyWyhxAXR4CpaJAqF+EL97QU92De982VoexGELZs3fuSMM9EMHyge
	 DiqQQAdDkY6M1dk8NHt6d2XRlOAd4l19Hi9YGw5mQSl0xCIbNqCzwBgONNgNVJaJe8aya
	 1z4UoQeiGRpMnEQtc9y+RKhh3SgLw0x3JL+24WmgvwPz15F1KtBFccOulhh6xx7R+NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XTKtFPrr;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42351606A680
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 14:04:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42351606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XTKtFPrr
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc08ef4666so9174435e9.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 06:04:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796911480; x=1797516280; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cvsi420LyhZ4uEHZRk36XBe2iZkbb3GP1ZpiPo5svGE=;
        b=XTKtFPrr3/TfbhEuGkTZ/mD4cuRtArUdKT+Us433nTsTiJnggnqJ73PITPTmX0htXA
         uDcE0g4BobmiRwahuXdzK+XVQeZ0kTUCcXkiPnVN7DHez9zMlewLnGQP2p5bsumeIP86
         RIYt8s5vyumoi2Em3/g9YXCt6iW2DpCDfnUsZvrbhgesml5wToBZXXAESy7Ofgpkx/F9
         xKHInl1tCSGDBEWXknFquluWJAh1GsMA9cC3KYmdiGLyQZgrdwBnAZX8AUm2DIFhvuar
         URdLSWstP3ncq4qUgzIAh4EHXtxl2Zo/gRb16Z7hOXTKfwlTJdN1felunuC6e2t2tv6P
         Vjkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796911480; x=1797516280;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cvsi420LyhZ4uEHZRk36XBe2iZkbb3GP1ZpiPo5svGE=;
        b=Fz/R0EbGs9jUzjEzwDFVbHcVcPfzSic4QrzuF81BS04Q6xMVCpSoYp8CD1z06ZvJiv
         grHqkT9xpF3zoS0Xq6pKv18y5k5QBCbKIy2X5CT+J2SRsZEaf4scv6Fk3BuiPHC5AP4f
         XUTAuHF6JPaA3swnbytLRZkhK84VZmwXQobgR3z09z0v5+ulKk9tW5QdX1ap3siQNfJ9
         6Y/wboSQC7ymD770n5MGQw92cx8Ab0oGhC/a5CEA/urQ0n4DjihcMqTOWb5IlFS38q/1
         e7L7uKssrcU5MPOgqNOVE3a6E0BeSbZNSNe//h3CqtGQSCA1XkLh99WZOtYL9iNFX6ZN
         BCbw==
X-Gm-Message-State: APuU4Z/LFrkhb3YEI1MXy6eMLCDt7I0/fZWzelWoOIhnQul+PSBvUd51
	X9Nxjl7YCzGcgr9C76coUw4MAr+VRtDz3UEqajocSE7Y2lU/QIbCai0I
X-Gm-Gg: AZFdTZdRy/rDymdXwJCX7AQpLMlf5ZaTJLFQLMn18FYQor7wsq5LrZgsBHLj1I7Z+oO
	pa8SxMp8HwJsxND52JGowXOttp5lm7TJwvd/vAIuc2jS5kLMvyZi074tX95LDNBFfVrlyTopCYS
	UeAXS2xOmxEU4bLSanWTjIgjXt4r4naop94GKELNnEYUbyZXDgX0ZA4BGNTqFT4pkv4nUozpVk1
	abXpfuqFSuswq6hQYgiF6pfxb7/AHTO6yAJ5fmrjoa1/sznmlD+pbI41gwW3/GPW1eCYl/MR+5k
	cpHfzx4YeFKskwct1xjhJm5LcP4uEltaJnEnuiAnAkq6x0KBZ/VWe72GEoRKWGZBh3ffRJQWVOM
	UiFSi7KL/2NyEYFEif7a4dVzMLK/2P7jfPF1d3oycbDDr8tJmZEFBIAzsIyMKXhs98c2HOPRSky
	tJNo1dO5XIoM5XQdOEnCBTqsP65i9gAzY/w+E1xu2/qi00aTki19ELLDKWa7c7/X5qYFoeKi07u
	D8g2umajF4+Ng0JeFv8HqVOQB5IQnsnuzDskRmst32sR3fcEkhTGN/3NhAclEjuV+ZJZFtsAo3C
	m09PxcyC9hx+YSPcmEDi2CW8Wew7I090brrrVOKbPH/5jxNUCREPsQlWmttFUXSm8JZ9H25Uh7c
	dBeBa8hvPXles0sBym7HVHhyAaUhfrVWgTdL8iBH3dAKOUxrwXjoUvp4=
X-Received: by 2002:a05:600c:46d4:b0:4a2:526b:d40f with SMTP id 5b1f17b1804b1-4bc19d0b4fdmr55680855e9.0.1796911479540;
        Thu, 10 Dec 2026 06:04:39 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c75sm54045965e9.3.2026.12.10.06.04.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:04:38 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
Date: Thu, 10 Dec 2026 15:04:18 +0100
Subject: [PATCH net-next v26 01/15] net: phylink: make PCS phylink instance
 access RCU protected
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-phylink-generic-pcs-v26-1-5d6de3c16e33@gmail.com>
References: <20261210-phylink-generic-pcs-v26-0-5d6de3c16e33@gmail.com>
In-Reply-To: <20261210-phylink-generic-pcs-v26-0-5d6de3c16e33@gmail.com>
To: Russell King <linux@armlinux.org.uk>, Andrew Lunn <andrew@lunn.ch>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 "Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Lorenzo Bianconi <lorenzo@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Christian Marangi <ansuelsmth@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4347; i=ansuelsmth@gmail.com;
 h=from:subject:message-id; bh=A6J8GQtUmtXlj3MvqzRMhwkec4DoOH82bXezT95qxSQ=;
 b=owEBbQGS/pANAwAKAawAHQmtv+rXAcsmYgBrGrFvyyjxS4ooE8g/uFXdzv3cbIE74Mi81vkAu
 S59SVTHfuKJATMEAAEKAB0WIQRFut3qnX9bUYK8uLmsAB0Jrb/q1wUCaxqxbwAKCRCsAB0Jrb/q
 120cCAClt7qBpcTkl79rSTKiSq1UpPCxgKCUKCUqmI8kINWa3XH0W8VOjz8cZEumemObMWKp9Xm
 M2CVoEX9vpUDqmPbtWy0hQNxEj7YK/Iy+1OJbTBs28TIw1zhHRHmWiKmeVlYaGLhg4Ys6UqiCtp
 HXoKKggWtI6xJe2V34MYNOfgLFPBN2ZpAEJKbIls6phdfdnMAVF1HQTBqpWNJJuUHSKcIj/bLsk
 N1jrODaAa3ilNpkhp9WyonOHuUFbVSjnqJB+v6INy0/2eqMeKd3+JyJKMcqQS3Zhb9L5AKLLVUj
 ok/5fAeiVFzP4n5ORS+Ef+Ag9e+leaUrgn68p9PGieHraUSu
X-Developer-Key: i=ansuelsmth@gmail.com; a=openpgp;
 fpr=45BADDEA9D7F5B5182BCB8B9AC001D09ADBFEAD7

In the context of phylink_pcs_change(), phylink instance is dereferenced
from the pcs pointer present in the phylink_pcs struct.

There is currently a fragility where this pcs pointer is never set NULL in
phylink_destroy() and would reference invalid memory after phylink instance
is freed.

In this scenario, if a PCS driver calls phylink_pcs_change(), invalid
memory can be dereferenced and phylink_link_changed() is called on freed
memory.

To address this, make the phylink pointer saved in phylink_pcs struct RCU
protected and access it under an RCU read lock. Use rcu_assign_pointer()
to update the pointer in phylink_major_config().

Also correctly reset the phylink instance pointer on phylink_destroy() and
synchronize RCU to wait for any in-flight phylink_pcs_change() calls,
even if phylink_major_config() already cleared the association.

Conditional RCU synchronize logic is used to handle case where a PCS is
not used by tracking the RCU state for the phylink instance.

Fixes: 24699cc1ff3e ("net: phylink: add support for PCS link change notifications")
Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/net/phy/phylink.c | 32 +++++++++++++++++++++++++++++---
 include/linux/phylink.h   |  2 +-
 2 files changed, 30 insertions(+), 4 deletions(-)

diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
index 6b6c521f7b35..d53b60ef4b1f 100644
--- a/drivers/net/phy/phylink.c
+++ b/drivers/net/phy/phylink.c
@@ -17,6 +17,7 @@
 #include <linux/phy_link_topology.h>
 #include <linux/phy_port.h>
 #include <linux/phylink.h>
+#include <linux/rcupdate.h>
 #include <linux/rtnetlink.h>
 #include <linux/spinlock.h>
 #include <linux/timer.h>
@@ -45,7 +46,10 @@ struct phylink {
 	struct net_device *netdev;
 	const struct phylink_mac_ops *mac_ops;
 	struct phylink_config *config;
+
 	struct phylink_pcs *pcs;
+	unsigned long pcs_rcu_state;
+
 	struct device *dev;
 	unsigned int old_link_state:1;
 
@@ -1240,6 +1244,13 @@ static void phylink_pcs_neg_mode(struct phylink *pl, struct phylink_pcs *pcs,
 	pl->act_link_an_mode = mode;
 }
 
+static void phylink_pcs_clear_phylink(struct phylink *pl,
+				      struct phylink_pcs *pcs)
+{
+	rcu_assign_pointer(pcs->phylink, NULL);
+	pl->pcs_rcu_state = start_poll_synchronize_rcu();
+}
+
 static void phylink_major_config(struct phylink *pl, bool restart,
 				  const struct phylink_link_state *state)
 {
@@ -1295,10 +1306,10 @@ static void phylink_major_config(struct phylink *pl, bool restart,
 		phylink_pcs_disable(pl->pcs);
 
 		if (pl->pcs)
-			pl->pcs->phylink = NULL;
+			phylink_pcs_clear_phylink(pl, pl->pcs);
 
 		if (pcs)
-			pcs->phylink = pl;
+			rcu_assign_pointer(pcs->phylink, pl);
 
 		pl->pcs = pcs;
 	}
@@ -2070,6 +2081,7 @@ struct phylink *phylink_create(struct phylink_config *config,
 	if (!pl)
 		return ERR_PTR(-ENOMEM);
 
+	pl->pcs_rcu_state = get_completed_synchronize_rcu();
 	mutex_init(&pl->phydev_mutex);
 	mutex_init(&pl->state_mutex);
 	INIT_WORK(&pl->resolve, phylink_resolve);
@@ -2157,6 +2169,15 @@ void phylink_destroy(struct phylink *pl)
 	if (pl->link_gpio)
 		gpiod_put(pl->link_gpio);
 
+	if (pl->pcs)
+		phylink_pcs_clear_phylink(pl, pl->pcs);
+
+	/*
+	 * Wait for readers that may have obtained this phylink through
+	 * a PCS while phylink_major_config() was clearing the association.
+	 */
+	cond_synchronize_rcu(pl->pcs_rcu_state);
+
 	cancel_work_sync(&pl->resolve);
 	kfree(pl);
 }
@@ -2621,10 +2642,15 @@ EXPORT_SYMBOL_GPL(phylink_mac_change);
  */
 void phylink_pcs_change(struct phylink_pcs *pcs, bool up)
 {
-	struct phylink *pl = pcs->phylink;
+	struct phylink *pl;
+
+	rcu_read_lock();
 
+	pl = rcu_dereference(pcs->phylink);
 	if (pl)
 		phylink_link_changed(pl, up, "pcs");
+
+	rcu_read_unlock();
 }
 EXPORT_SYMBOL_GPL(phylink_pcs_change);
 
diff --git a/include/linux/phylink.h b/include/linux/phylink.h
index a7b6294cc4a0..27515d0bc57e 100644
--- a/include/linux/phylink.h
+++ b/include/linux/phylink.h
@@ -494,7 +494,7 @@ struct phylink_pcs_ops;
 struct phylink_pcs {
 	DECLARE_PHY_INTERFACE_MASK(supported_interfaces);
 	const struct phylink_pcs_ops *ops;
-	struct phylink *phylink;
+	struct phylink __rcu *phylink;
 	bool poll;
 	bool rxc_always_on;
 };

-- 
2.55.0

