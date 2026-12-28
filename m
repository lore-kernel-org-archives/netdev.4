Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798498684;
	b=kiDm736jEyUE0eWK6abccV22M4AKUb4/ENCHtLdHYs0H4SrONntw6y33D67gyJGSpovU
	 aE3l86ISo1/FpgEMGyNCrqv5NCzmQkCC/h9PrtoxscD341CSh4n79NFsSwyJTOLy9O4HD
	 xoFW4AT5E0zwxYM/5FQ5SE6DNTb4dyEMjqJW/+ISomKOHNSKt8g/f0/uhnj8WFH7A3tzG
	 R9+KUfwV4mNfApH93UwIGNZzgANz2w5kXD8xhViSH00cymzscssC86kbr84Nfm7x0xgZ/
	 zkM6GvWZ31oXhJIy80WlYujoS6iy1D9iTw1zR53b+Nwr4HN0/GLVGPnwopmJCXN4t8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798498684;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=4pRBpHWz4xcLta9R0qw+l2IVZ5WPx0noH6Gf0VZ7i7Y=;
	b=OR4RYs9iQKZOi2bxhMhsKO3UKNuGuOor/k675bZzjrYMOrCul/ZePh1n4OKJw+CWZU4T
	 5V8vbRgFUNkJCDZMwZwIwXzji8GsMFNnpiGqhSXqdlnD9tQY1fQA2vJZi3qia6RkJw0M0
	 CrrxeFXuIV0Z6NQ853Goz2SPwCMBCbl99Av5juxKHvNW7p2RMxLKaHJD33rZjf3Gw0FTb
	 bLbneqbZ+ZoZOYvlAUZvc0QaOTPidCWsV/0ggZqf7ePZWmdEgpbWLcV7Zgjlph7nD4ZqY
	 RRyvTVKJwyTh8dUXH0h8aD7EguUKWbX6+lKgyEgId10m5C6lo/u+Jt5J9QLz5Kq1jfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C05E3606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 22:58:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C05E3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-68260cf1766so1164255d50.0
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 14:58:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798498683; x=1799103483;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=4pRBpHWz4xcLta9R0qw+l2IVZ5WPx0noH6Gf0VZ7i7Y=;
        b=wyEn1q8exrvHqTU10Yw6+I0+AXkcc3LTPz4L+izN4y//JXQuUEFyVE42fhV6S8OkAi
         7Q1xWduMq8S9bGm/692jFvDu3bHGVIPAis8M+YddTgm2/XYtwQbKS1kBX5+jRc5bUn/A
         xyCkGQRzKwMVBHqgXj2qa8SFQJXMXEhAap9SIABfxAIE+F3Bws7c3WwpgS7FGg2Cl5dK
         NfXtmLSmOSOoBMHzE33e6g2fJ/lYMrYQURKU0f3h2o56WxEtkBFQ3Tr6FYoUAX1Sncew
         xfNaL9MfvJsalgYJ51uwdfCC5PT6bkkmXa/jjoO7R8hruVrOo0CNIeYgQ6X8V2XIwNMz
         2Kpg==
X-Forwarded-Encrypted: i=1; AL+hErFRpBv3a0KiCirmPvPMJaxeayrMrRZo6AydwSTX231OMYvzrd7TvzAWSMdgvTjHCPgBGlMwqLE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGOQUkojEASDiXp1Dqt52BA5iYRlcpVomubUb4Ws5oJqK6Vh7ij
	GTFyyh0v150aXNiaDqg8QeaH22R4nIshVzMaEjNRg/9J0LqgmNxVvY6K
X-Gm-Gg: AZFdTZe6lrINp8IJYsWjaQ87QVAL6HxEBJEclY+X2391iNGGFnO0zX/7aiXL9PDnXtA
	lcrqTCedPmL0TP6ifxERQ5GxP9H7YQAHvPc3bR8q60vE4yNChvX6WRNLQZHYpiQdcbXdwj4XZ9X
	Ga0uI1Oaa9Ujt6S/99mppAKCvKHkrQqr+hMfU02WQHTBYBfERgzBNONsWOKCGL6sITeIJTBMLHq
	FJE0NS2C/VIVfJT5TVZqiDLbh7n4wL+lYxvqT59cUTuDgC1BQ2HoXZXC4GmQTwNX/0yZMra3RzZ
	OyxwLwGfFENaOM8Qylhr9ZYh3mCbLnrAa2c3D569EbQsCyg15RvahRW+kC+EJMyVVsJLxRJ6Erb
	m4MUBJTJHcqK4mQPetS0fTgI6QLDS4J+xemiTAtcvxksXLX4LQa7s/sgY3BxaupRVeiCdgU/hid
	j+WiE4cHuIiHU9D3xdQq31eTuldm7eXrtU30m+TrwSg4RLgKyeGZS4htQESXFJSmRE3TSSwssx2
	QGgVnU7VXxMOYXroNq7V7mpQa6nlamwYYoXJ+FPuE5EooeJ8nQlY8uk4iCmFXQPmYrEjoX7KLGX
	JUkgbtyMhKwBUG7/YJexXQnALbk7XwzMzTpgTK6auH1q0VlpRerd0m78+lbN45hBCjoYU4osvsR
	zRrSkc5EyJar2PVUaLWuDRyAcqESNRz2AR5DYuga9Np1c9svh/JxpTgxNSOZXcZMXiUP22fsPEw
	myAIIH9ol6fzPMAmKdHW12QQ94CWy2MtWvdVTvSsGztkZ349Eq
X-Received: by 2002:a05:690e:12c3:b0:682:64ef:fd5e with SMTP id 956f58d0204a3-68264f00303mr1385116d50.63.1798498682876;
        Mon, 28 Dec 2026 14:58:02 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94e62f0sm12902076d50.20.2026.12.28.14.58.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 14:58:02 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Date: Mon, 28 Dec 2026 17:58:00 -0500
Subject: [PATCH iwl-net] e1000: fix RTL8201N 100 Mb/s detection on CE4100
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
Message-Id: <20261228-e1000-rtl8201n-100mbit-v1-1-824037771309@telaak.dev>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXM2wrCMBCE4Vcpe+3CZtESfRXxooeJrtQoSdRC6
 bsb9fJjmH+hjGTIdGgWSnhZtnuscJuGhksXz2Abq0lFW6fqGU5EOJXJq7jIVbfeCu9lBwQXvG+
 3VM+PhGDzL3wke08cUej0H/Kzv2Io3yyt6wfhF6sjgwAAAA==
X-Change-ID: 20261228-e1000-rtl8201n-100mbit-905eef1f8864
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
 Jacob Keller <jacob.e.keller@intel.com>, 
 Alexander Lobakin <aleksander.lobakin@intel.com>, 
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
 Joseph Telaak <joseph@telaak.dev>
X-Mailer: b4 0.16.0

e1000_config_mac_to_phy() reads the RTL8201N's BMCR into a u16 and
tests it against RTL_PHY_CTRL_SPD_100, which is 0x200000. No bit of a
16-bit register matches, so the MAC is always forced to 10 Mb/s. When
the PHY negotiates 100 Mb/s, the MAC and PHY disagree on the speed and
no frame gets through, though the link is reported up at 10 Mb/s.

The RTL8201N updates the speed and duplex bits of BMCR with the
negotiated result: it reads 0x3101 at 100 Mb/s full duplex, 0x3001 at
100 Mb/s half duplex and 0x1101 at 10 Mb/s full duplex. The duplex test
already uses bit 8. Test bit 13 (BMCR_SPEED100) for the speed.

Tested on a CE4100 board with an RTL8201N: the link comes up at
100 Mb/s full duplex and passes traffic.

Fixes: 5377a4160bb6 ("e1000: Add support for the CE4100 reference platform")
Signed-off-by: Joseph Telaak <joseph@telaak.dev>
---
 drivers/net/ethernet/intel/e1000/e1000_hw.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/e1000/e1000_hw.h b/drivers/net/ethernet/intel/e1000/e1000_hw.h
index 95cdd17134e5e..278233e3fded7 100644
--- a/drivers/net/ethernet/intel/e1000/e1000_hw.h
+++ b/drivers/net/ethernet/intel/e1000/e1000_hw.h
@@ -2902,7 +2902,7 @@ struct e1000_host_command_info {
 #define RTL8211B_PHY_ID    0x001CC910
 #define RTL8201N_PHY_ID    0x8200
 #define RTL_PHY_CTRL_FD    0x0100 /* Full duplex.0=half; 1=full */
-#define RTL_PHY_CTRL_SPD_100    0x200000 /* Force 100Mb */
+#define RTL_PHY_CTRL_SPD_100    0x2000 /* Speed.0=10Mb; 1=100Mb */
 
 /* Bits...
  * 15-5: page

---
base-commit: efbde24d4ad31c5bcf05e082a1fb1d932b1c35c3
change-id: 20261228-e1000-rtl8201n-100mbit-905eef1f8864

Best regards,
--  
Joseph Telaak <joseph@telaak.dev>

