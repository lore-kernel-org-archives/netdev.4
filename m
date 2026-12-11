Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951279;
	b=1NUYTzz1iYnoBpr2vZG/fvPClhkyv6p/FTrN6LB4s0xYwcgJz/Vr/eApnZCMMkhKWgak
	 RYm/d8b7i4Nlu708byYf8ka/hvQz0d8MHSwPf/8iCAgB/rzl7dPooHKxTBVw5GH7gvsV6
	 uk86hs3FMM0e0HEbOxs9JPkQM1N1f/STlTTzl8KzaKHay8rnDicYIvZDJGomNKNZ/ksPG
	 mG2ui4F/rVD8uS2teKvETMp3Zuub6Aw9Ia1IudPEbJ++6WR7VkVWacgqT3MAjYYh80BdO
	 5BaTliCRV374zVtAgtsuvY/1qsapmxkK6T/xmORvFXQNZs5w+2VoLBe8W2JK8Tf6Khg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951279;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=JbAwTFkTMh2VumY8NrEmY94tga7xS9nBWdJHsZrMXV0=;
	b=ByKOIvu6rBDb/8iTFVAIco4GZCdbk01Yo789xUQihucEyMidSaylKv1Pze/iFULIY/mw
	 FebEDlPFryibSIptKzRx/+hgZd1q0W+WsiV9S9QiOcfOiMZb94Ty0hLQ/3TBitjZmL7vw
	 lT2/bMcH0+ZWCtLP21HRKLJCmOhibhjDgra3WXGJruHG2DIzSg7ZaB2vlY84DzRqFIrGN
	 sFgI6LwChBa01zq0J6unqh8jR6QwzzOI5KXMrS6Dk8w+BpP9P+AZArR5say06mQXHVwnc
	 LpwSktkMTWtDXgMw+HB78OUgyWSYbAw5UCZNRA3o9aXWRVSrOxV/XsGAgwb0ru9atTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 131AD606A6B8
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 01:07:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 131AD606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b5f67966adso3623857b3.3
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 17:07:58 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796951278; x=1797556078;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JbAwTFkTMh2VumY8NrEmY94tga7xS9nBWdJHsZrMXV0=;
        b=QUVHKxNyahzBF39BjvLr4GzVACgGP517Ykd6FroDCwOAiYHEU3WCO2b/Hv7nMiu0vv
         sjcpUMiBgRMPquZhxWLl0W3Q9AdXgv2q4hRSFsOBKz02nFNWWxIdpwc/y54BdN+nMzvg
         HuwVnk1vw1RTls/kdjwbOIs9GBcKHoxV7CgFgyN6NmcCuWXamNUy2KHz4vSTuGlM9cbD
         npF5OBUD7gYgNiAB3I6j5SzFBdE35fj7Ys30xW95Sab4TSz+tKinCilDlYxiM2ntzDuN
         KO6XKEMon+kFs+L74usEVpdidW2z98UAyX88OjPDw3D/BP9NZNyj7+lSDkn0so8Q8Me0
         FTbA==
X-Forwarded-Encrypted: i=1; AL+hErE4cfs4DDUZ5MC83acus8L7lD1T9RUK1tpDz3afVhYVrS5rzW2TzJdJji9/UCdHrT0DOsfDxVE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/wo++PdXEqasN0p0+DJLC8q69eLOQgxJqYMPD5OYCC1qyoRQsT
	2/4AKH3od5Ce6hKYTMBG7QbQJR1mYan1p5pQkXf6sUUPV8qhQ0LWFTpZ
X-Gm-Gg: AZFdTZdtvaNvNUQXV5KjOS5MQbeL9oJXs/3sZ+jjCoqPc0gRs8AglhWueOYSWvwzlSJ
	SeeBk7u5dyxPEFmcWABlNHqxCv16NNFo9lp29DPYL03mA93HpofMQfUIlf8Br2DSnRblE2V1Jxv
	sxqShCBHHRwkvpPhbeCgimgUaxz03e+oZ0dGOf/hIyiMyl3PVHHfKlgtMNiExi0/k/hlLD10jWP
	CEGXscBhcygVPK533sYPFrxyAyqbIjzVkWE58MkausQRJgdXkxDpGtk47RZay4lDeuXdKR3I1+j
	gOc8KPxpXYJ0o5PRN0mN1KwgVbA42ycyKisN/4G2rCz/o+XnVuKbsxHoFkDomubfYkCKZ4mVmwp
	qEucP3BD5duzkXtvOgfPJnqLdwa7zJpt2DXy+sQbsmBiCqYRNChbJ5UY0dr3wguZqlX0tGThJkp
	69E9qSpVKJibCS9ugPFrkAq0iN14znM6zLmPkhnw9S7RUipDUgsahD2XJRFvTktbt6NHJPHthrq
	+FTSlFED4Q3g2Ul9YY8d1zgGmD/8gzr2js+iclYPEI8UJyqLyWJxZKfzdhQutE6I3QumkgI2iY5
	x4Vo58KnH070x4y4MAMdhvfszZ2EUqS5ZZPB/hh9Ig3vEVFSpSGH2NqX7nCA7PY9od2FhzmOYwm
	5x3l0vG0WN6fx1NjCBBO2eKA/wWxPdaEKkbb2xMBLSKVkaz5GDQ87LIoVNeqVxJCD6jQWQJvvRY
	XztfFP3/gVDD2o4/V5LS4BI40u
X-Received: by 2002:a05:690c:f05:b0:8b5:4cff:d81f with SMTP id 00721157ae682-8b75eadd79dmr6129737b3.42.1796951277924;
        Thu, 10 Dec 2026 17:07:57 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ea60483sm3904717b3.6.2026.12.10.17.07.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:07:57 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Date: Thu, 10 Dec 2026 20:07:50 -0500
Subject: [PATCH iwl-next v4 4/4] e1000: disable EEE on a CE4100 PHY under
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
Message-Id: <20261210-e1000-phylink-v4-4-849aa0a0bf52@telaak.dev>
References: <20261210-e1000-phylink-v4-0-849aa0a0bf52@telaak.dev>
In-Reply-To: <20261210-e1000-phylink-v4-0-849aa0a0bf52@telaak.dev>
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
index 3c4f6a097a1a..1efadaa3275c 100644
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

