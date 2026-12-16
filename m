Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797405752;
	b=f6NwLnTAo+dOnk8oBS/6qjnKb39embU86jNeGU5OkrWMOhFJM3P/wTYJPP1VtKZR4gGm
	 yDl3IRjZj1RlqMMPG72ANTBxzgLcb3W8ucCXwRARcdLSEBLG6Ag0G/aa44ja4zW5BNdFc
	 tQ4vPHEqTAi3K7XK36wjlPFJ3nzJ5vR/m6AqSkk4VMN+2aNFCOZymztSTUK1F155dXrZU
	 hBEzonOI08afS6VGbMPQZpAZP5dpLeBKPHqkVX+Stb+WJGQgF9M71eEHktchFiNj97v2S
	 13ahCUtEsGmz00uJH6D++3Y0xY4URd1wDhTrnzEeRbhP3KjCVrSZutLjeigbuSxhdGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797405752;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=eeedDOnk6WK0VsOr9RoKA/b0Iwg6MOKkzfXko0UhrnU=;
	b=u+fAZpBY1y1AHp32st1loWFqu+cpwAgbiAGkOzU1WW18wlwfUmqkDxfU3Ig9Kw3npoNM
	 DhDYzYWooFGk0NCnCxVPPD736zt91mW/+RDLYn4Zd9TcQZwCcM3xz8omMHR2ZTYZiAbRw
	 vjPI8Gf0I2qA1mT37QeSl0O/NVtFoqck/luMJHNX6Mr5XGhzXyyrg2zGA9HNy0d6kU6e4
	 zbvy0VVlVH9A1Xx06cnjmURZGcxsG/jzDH6/8szPOV6ARC8Decw+JV5KMM3TMKsWAnltx
	 Pz4099Wdlgp0v4M0aDGYvFuKNryk6UC8r+vkz5z32GjM8dDSJL6SrgZ3+iZUjqn2TLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8206606A693
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 07:22:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8206606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-924234c90b7so14848966d6.2
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 23:22:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797405751; x=1798010551;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eeedDOnk6WK0VsOr9RoKA/b0Iwg6MOKkzfXko0UhrnU=;
        b=bNaW9eWhqjLmxsBxIVLhoXh7Uw8EC3DKK1efvw3Wan7Zx2/kKl75W4RznvZ/6hmsqv
         87Mjvm89iJ4q5D+uXt6uxiiL04cJbQ6fo4tY7s8SwqmDQMrwkL5XCStOLAE05OB7wPQX
         nan91gQKoQ4CjgamsV/JF5zx3m5VQm3QgULDKrcS5iGa8hDVL5WytMY5pu1KL7IyXpUS
         BHlHLSFEZ2IJl+fCvZCroDO/6zzjPrEJJAIwxqtORCdKmyz16vB0M5p5hVjUDws/SDs5
         LJk8DaRqXls40Vtool1oh0KXVAlU5LssYY7tUQEFOqU5MERfmi85o2p/uabz5YkL9jmx
         UUzw==
X-Forwarded-Encrypted: i=1; AL+hErGfLsmalYlr+g2S2ZNVycNDw8LQFuAUfnGhXsYcGRVMhJTX8wQ2Bg5ejQX9swccTWGaqm438dE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG01sUe9/hEz8RjgAWZoU/pxIImC26jwMT6hqdd04AD0ki/Bzpe
	0QXNO4SKSwLRS6eieouEmtXua4k/ibBm62xdvShuRuxkyEfEuw6tJznq
X-Gm-Gg: AZFdTZdVk3i/46x+IbvYUhZEgtatLEss86eje6ms1uQ36bNKg1shOodpQQgQY2Y9+lv
	zKb1RYj6v3EyBmPeN5pQNZm0rgpEJEVJXgWjQKAIEOfpPdEAuqn74jLHv1dL+nkrkU4t+ta2W81
	Ayldxe+aVehUBf2ba2PdE7T0yEKQwKV//Gu4o0dn1Tx1DVNg+3ii8Fci2nSSjnMG++0h97mXoU2
	/9AG25pmUoxlgOLjgZuF0HjrXMxiQgggb9zwwv1v0fXLsNj9slKbQIuLn2L+SQbZ1nPOUaQtHXq
	TK+ej8P3We+/nzr55ftpwT1U3KKit+OBeAG3uPuKZLbEWGiwNAgMRK1pqfefR/lQKuCFh3sCCs5
	yT2y/C0oAkTBYOAQXFyJpNckVlR/gwQwUdoXGuUtOG8YO2MbL3i9hKrzEobWAY+i62QM7PS7/Vk
	enWxsMgq9E/L3h2nxNxrui2ChQPzPnca43aEQhssLkGuqKh0Qv8tuvbCcKJf7GM18x6M0yfCnJf
	PmD7NSVIsp7SdMr6MOCZZF5oQ1INwSpb+sma0g0VFrrgQpSA45K2P5LH6coTj5G4YxhURTAIbqt
	U4xUEASK/6++krVuJW7Wa7cR/773xn9nr1cMAyd4S2EpsJahwv5+zTch21KmXyuODqTwJ04EuPP
	4VaWjNSH84EbTig60rsUI+vxhcs5U8taOi9RezQsE5Bz9lx4FR0qeNazukeGaU03WuhSQ+NCAr4
	oj05DOh8HTbRfs721iPbMx5hU8yRfOslSiztnCPyqyxhPonQ==
X-Received: by 2002:a05:6214:451c:b0:921:227e:e2d7 with SMTP id 6a1803df08f44-924358a0480mr29904776d6.43.1797405750822;
        Tue, 15 Dec 2026 23:22:30 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9243581e516sm12852896d6.27.2026.12.15.23.22.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:22:30 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Date: Wed, 16 Dec 2026 02:22:24 -0500
Subject: [PATCH iwl-next v5 4/4] e1000: disable EEE on a CE4100 PHY under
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
Message-Id: <20261216-e1000-phylink-v5-4-61d881e9e2c7@telaak.dev>
References: <20261216-e1000-phylink-v5-0-61d881e9e2c7@telaak.dev>
In-Reply-To: <20261216-e1000-phylink-v5-0-61d881e9e2c7@telaak.dev>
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
index e593a3a7ff7f7..bc80a5484ff98 100644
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

