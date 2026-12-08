Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796689417;
	b=edgmzHuu+D7G8sMs6M5442keyMTyiR/Ifm7Gp1l/jNx3pauGIXMfwWo4PFbW+ZD98Jcb
	 FQDIcxjuZld/IVKn81ogBsKsv+sF75Gow45PiNOM514VGY4X8mVCIQ0E/lb6U8vjM+BGU
	 gljsp3qtqWazqU7Wah98PhAB8xjy75NXRIUjtqTHxyte7Wy8dYJGWWyR/PhBet/JtfYfc
	 JI9DoqUUTH+/elbLdJfE0GsmDDTNGdYQ893D1o1/ybvlsMAcyPJJG17s6xp6Km58IYqcM
	 AjgmOE2gffrh2ltREDpxWRiJX3nR1cwa7lJDWMXhok8JeE78Tv6d9178HzSonaPpUiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689417;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=bhnlXi91bBU1C4AjhOhN9Mt0gIivyaJH6qMKVBB6EJc=;
	b=FrMFm3KUm8kv9oHmbn8p9bxpHiFyKfeQOr4P17rfgrBnNqEzCGUPBKUz4YXjoOnu91I1
	 Hpi7wtlY4hSAa0GtTkgRW9t9M9kZwsHAq18IhQLovmMvWZ7tNoZE+GCJrqDhQJJodioFx
	 x/jJkQ1Eji8pwPoBgE4PsP4tPb0UXX2tevcMYi4vnotO825DgTxBN0xsKqgHWmp3sbM4R
	 FVd9ZrAfLEXUxYg5PTUqdvoxsD46suuflTpbVJYB6ONM1DWaDB8pvi8jRwN8bUxl1NCb9
	 Nyi41AttP7fkAMCxuZNcf8sJ2RwBXuV8tg8mJUtK51DIX0HNaXe8OS5MbMVxo/sUmbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30A38606A6AD
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 00:23:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30A38606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-9495d543c42so357319285a.3
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 16:23:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796689416; x=1797294216;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bhnlXi91bBU1C4AjhOhN9Mt0gIivyaJH6qMKVBB6EJc=;
        b=LgYmhhF2r/6apT5bCBb9N+6evAmb3KHrvzpinaoGIqIvMXg0yiN/iELmAAbfzFeKVQ
         QxRscJdy7uuScSp/8lfVyNveI3HWBr0WW45xWnxjx6D7LpFWCjiBLNbZgjPiclcVAaBs
         RuFfGBj24eqL1RZ+v/MbCY03A29MkPWrt2Ez27RZ+ILlM0jdGaU5uGa71RmI84bmT3jf
         EPp9RklR3KUn5k8SLcFmFx3xNH/C6GsKI1pZl2SkrhFzHu9F2BPl0RLHdIgX+SEsalkg
         7BkbZMrlgGJXBXi+Okm1lZsXaoPICbyOjbYMiLV//M+QZJXGxsix11u0kVLyVgvmXfHN
         1ikA==
X-Forwarded-Encrypted: i=1; AL+hErEM97vG1IkIdvMET/sarZQiKH5ht38FfwGGj9PwKeOcskvJOH6KSLamtEFATvE/au4229sNK4Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z9nLa1/hLDshSO8E0tUv9Oj3ofEK36Br2Dm7vCjzwKYwKp3mYSU
	jURKxI10vFHGafhbHQCroyrvLctLS9LfXK2HnUBIUAC7480z+JFkyTLt
X-Gm-Gg: AZFdTZdg4jp6kw8jMsHlyOLkcAA2F8BVw1qcK7RPk1eK5ejV53mdQz4Yve3utVHzYom
	X2ydXxSi3n2EUQw0ym/hz2soYfJINJLKraTJqSEGHcxCz5a8mdAUrEiypogJ7WxG4/6tK31o4lm
	jq6dfmemm6G7AXQbEdgbd075DF95LWn+czrkIkXLY/PunNLpHgU+ZD3klx82bTITCU/S+zxVCHA
	qju0/crQkB9ClWArLp2FmzNWGf3eU5SQyj0SYQHhjEN2B89t7C+ksLKxhbxzkGhHM2LjIheeD1b
	fRKEdJVj1Tp5Smk6NCzJtARNkk0kxbdyfklvkJBXwSU1JkMiaqLUZwvC1t4NaUpSSHX1DjiyCPP
	yX9i2YlKMmedW5gMa4xs5DhjgoPfzdygESHcKrpYsiu6WKMiYhrVhjwxUKLwHjKWG9+MyiiMRC7
	2aePEUtDeF1EkV7L+E2Ea1u8/uy7BsLiyBqgEpA4No4WmdqPgGzlRVe0iyOWMYENA+4jAIWRTE9
	IT/YBOOfui5G9FKAHY8A/4222nYHyZ8aM9N2nKFJSgRDYE2EE+aEIV7ctKvCNUlca7JulP1soZY
	GzP1Az/726FO/lFtb9vnPdgpgrP+tg+KAdxPIZl5ECuQLceBK1DLWSZmEvCgilJ0sLIinA0aZGn
	PB+FNecg6SOPmJRGdT4Cz2oj4oV93aGB+OYP0/kEgZgvcXuFXR8YnEi4h880iBkDxnRHyVvzEVq
	4NKqLV7ADfbIYu5BLvlQBsopjcBtggQUUIm2Kxx++zfNcX
X-Received: by 2002:a05:620a:46a1:b0:94a:70bf:23a4 with SMTP id af79cd13be357-94a82807145mr1801123485a.50.1796689416216;
        Mon, 07 Dec 2026 16:23:36 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4b93efsm1046287685a.20.2026.12.07.16.23.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 16:23:35 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Date: Mon, 07 Dec 2026 19:23:23 -0500
Subject: [PATCH iwl-next v3 4/4] e1000: disable EEE on a CE4100 PHY under
 phylink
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
Message-Id: <20261207-e1000-phylink-v3-4-c9976c2047b7@telaak.dev>
References: <20261207-e1000-phylink-v3-0-c9976c2047b7@telaak.dev>
In-Reply-To: <20261207-e1000-phylink-v3-0-c9976c2047b7@telaak.dev>
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Russell King <linux@armlinux.org.uk>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Joseph Telaak <joseph@telaak.dev>
X-Mailer: b4 0.16.0

The MAC has no LPI support. phylink only disables EEE in a PHY when the
MAC implements the LPI operations, so the PHY keeps its default EEE
advertisement. With EEE negotiated, an RTL8211E blinks its link LED about
once a second while the link idles, and a link LED offloaded to the PHY
no longer shows the link state.

Implement the LPI operations with no LPI capabilities, so that phylink
disables EEE in the PHY. With them, phylink also tells the PHY when it
attaches to keep its receive clock running in LPI, as
eee_rx_clk_stop_enable stays false.

Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Signed-off-by: Joseph Telaak <joseph@telaak.dev>
---
 drivers/net/ethernet/intel/e1000/e1000_main.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/net/ethernet/intel/e1000/e1000_main.c b/drivers/net/ethernet/intel/e1000/e1000_main.c
index 7a23cc77e230..6c8b47f04a32 100644
--- a/drivers/net/ethernet/intel/e1000/e1000_main.c
+++ b/drivers/net/ethernet/intel/e1000/e1000_main.c
@@ -1076,10 +1076,26 @@ static void e1000_mac_link_up(struct phylink_config *config,
 	mutex_unlock(&adapter->phylink_lock);
 }
 
+/* The MAC has no LPI. LPI operations with no LPI capabilities tell
+ * phylink so, and it disables EEE in the PHY.
+ */
+static void e1000_mac_disable_tx_lpi(struct phylink_config *config)
+{
+}
+
+static int e1000_mac_enable_tx_lpi(struct phylink_config *config, u32 timer,
+				   bool tx_clk_stop)
+{
+	/* Never called: no LPI capabilities */
+	return 0;
+}
+
 static const struct phylink_mac_ops e1000_phylink_mac_ops = {
 	.mac_config = e1000_mac_config,
 	.mac_link_down = e1000_mac_link_down,
 	.mac_link_up = e1000_mac_link_up,
+	.mac_disable_tx_lpi = e1000_mac_disable_tx_lpi,
+	.mac_enable_tx_lpi = e1000_mac_enable_tx_lpi,
 };
 
 /**

-- 
Git-155)

