Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798750567;
	b=JemHm0VsrMVPPb32Aguaph2JAPefXjokFyryogNAREZO9i3YLQlv1sVkWObZzn7UbRjC
	 whwM0aZLVRoJSe9eAowriUtVrRRhm2xCEoG9gEwM1MpI5qZ+oLCmNQJ8ypJhElKrNAZ/1
	 ci3DeVIHI4A9ylnZzeX7l6ZOW8ZwAA8AIFL6JOvTd/dTXIRSB1gY0gXeQMp1optdXNAQO
	 uU0VfA8cNKSBxRM/rmy3SjKjLEJWi8R4esTVmrm3D9//UDCsBhdpOfU6Rq7N2U9VAKQ6d
	 ZMD8P1y5Tc2baHbKNCm6Ly7XdesM8l5J/rKVntU9+9F1X/B3GokiIliaqxYayDF1S+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798750567;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/QCcofKYWur/DR+CCz4poXcGEM2KS7ZTHgHhTGO8W0Q=;
	b=BUKqpZwelaUH2DJ2zlCa+y2oNLwOOjTCASrFoaN//M7rFBrA7SBFngm0uujD8sp5KvSW
	 ZIqw7aRBVt5Ie7j10qUvnWvMmNydpccrMLdOE4d8laJFQDr/2zR5B4TEAP4fiwte7+yHv
	 TFQjANr2qiAH670LDlzNGiuPtAKi/DcAj/KUEhLu/ezcSkbyQXDFP2uaGfsuYE+gGFA82
	 SZFcehjaqNG1rd57TU3HPbFWhJ/BsWV56t0N1IlHyxXOxiPEPYz/QA2Hwx74o98PZFQqd
	 Er1wr5miEE5BvCz0pZ94MuIFzZpzfcZwM8YcMuSQrGIY1UVcMD+CPHdW+dRMwSQNVTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ut383T/c";
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8D04606A6BA
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 20:56:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8D04606A6BA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ut383T/c
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38acbc73b74so8034738eec.0
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 12:56:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798750566; x=1799355366; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/QCcofKYWur/DR+CCz4poXcGEM2KS7ZTHgHhTGO8W0Q=;
        b=ut383T/chPzInNkxwh0RD5IrhoROPkdytQ1XzoeeA7adiZ3Ud7eSABqFSXnG02PWOg
         VZ0VW5NrDe+xN8PRjWgBlYY9FYs7m3eeM5zuZS7XizStty9LmauA1LtaQyXLe8vhBErz
         RAgSHMdQnyAwc1fq5zsRUJybK3xQBQ8hJUOOlKYiqA0tUKrv63IKIfyDyHox04lTY4YK
         cqELRJmo4zMrseNBV1CeA620u78l87S1hmAhoTR/uTpv0CryGe2/8gnvlNI6fKFqrtjR
         5QR8Rq05u1Sz+4UTNau0rdZ19okh7qX56Pq6iJ/vxfO4fvOwrwx0BqMLqomKqPh3F25C
         YO3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798750566; x=1799355366;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/QCcofKYWur/DR+CCz4poXcGEM2KS7ZTHgHhTGO8W0Q=;
        b=IbXGdU308m04J/4j+cAOIB6i6IAAKkrkM9TucojcekSV3czug0n8n82sOewgO9sUq+
         AxsGTwicXFwDvCJcmf1D5gUjCyzQok378nMq+yg/rmmkRHevUQVamkiXlXy6MPzgDv8S
         L0oFmGXQXqg11Bd8yVVjvhLD0E5fTXYb/uiDUfiFpaTV3LXeC1y9/h4ydkAZcM4lEbj/
         aAimWPg+5zGokAjMF2QREyFPs1Drpe+tapfeykPHuHmAXlfAyQUhLqAGpsqDsSDcdpoE
         4y+mtpQi1n03tXpUx0mPgQijAvqarAp4Eyxb31ewJyWnimigwVxUX+lBIxGFQTDqPzd3
         sqSA==
X-Gm-Message-State: AB4q+uFFyLNeIHEH8f+MTYHpFZEQ8YvQLj6+QmnaDe7A3mIhalG9YxEi
	dJI3yhLgYdY2HlSfg854Pwt6CiSzz+BnhOykni8VsgxXmaUvIL8z0iH4UJzM4A==
X-Gm-Gg: AZFdTZeS6bXioF6cLuN6TBe1oQGl0G/QtgivQ9RDzIMquwu6fNdcXuCnOgp0eWGZNR0
	XFhV00njjSAtCSnqmbd4YIh1P8ziPJpsirnRTdVyXVP2rjGK5JGeKORlxT3xMauiZsgm35/QN9q
	c9qHefRFbLh0wBNYkXVpSxIiEFuiDDlOfDiAasAsAdrh3zATh75cmwjIGXSp7ZWfA04RE1Bxjke
	GcWLJsyFn8jpX7wQH2z9K5fDyn3ZBgCydTsOPX7ikKHFa//9DN2JSMcBLVfQaOZ5ZHQwrnC4M1w
	/i8Cb7qQpYONsHI5wlOvi44R/ZXwrfERsnSMb/E/Mf3hyq2sCvRO+2hCNaTucN0YEVWtIEBr7Ln
	F0CKvDRKdShbRbupuwfJMUSYg3x/KTmfuNjX5chDys9cSMWnCe2bqtEJ3X4+E7yoD3gJbgYMurL
	2mQiUhSCZjr6Obe8/hQKHeBr12EJQDcJ480IzpaMTq6K3X6PYRzQnpTVY5xz3bKKdkYgvg6fSuM
	4PUCD49gzKSt76wVPFKQBZVZLCH3/nSX8pshSB4V/hwVxvZA8DL1uemVYzTSDCUukvBE+bentAA
	StfPDb9JfehoNigyXkrBSyaBQLZ3mA==
X-Received: by 2002:a05:7300:f409:b0:38b:7ca7:3a33 with SMTP id 5a478bee46e88-38b7ca7480emr32987529eec.14.1798750565847;
        Thu, 31 Dec 2026 12:56:05 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm86673377eec.11.2026.12.31.12.56.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:56:01 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Jijie Shao <shaojijie@huawei.com>,
	Simon Horman <horms@kernel.org>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	David Yang <mmyangfl@gmail.com>,
	Herbert Valerio Riedel <hvr@gnu.org>,
	Danny Kukawka <danny.kukawka@bisect.de>,
	Mugunthan V N <mugunthanvnm@ti.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	linux-mips@vger.kernel.org (open list:MIPS),
	linux-kernel@vger.kernel.org (open list),
	Manuel Lauss <manuel.lauss@gmail.com>
Subject: [PATCH net v9 12/15] net: phy: preserve the link state on a failed status read
Date: Thu, 31 Dec 2026 12:55:16 -0800
Message-ID: <20261231205519.1376908-13-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261231205519.1376908-1-f.fainelli@gmail.com>
References: <20261231205519.1376908-1-f.fainelli@gmail.com>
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

A PHY driver can update phydev->link before it has finished reading
the link parameters. For example, genphy_update_link() can clear it
before genphy_read_status_fixed() fails to read BMCR. The state
machine then enters PHY_ERROR without reporting the link change.

Both PHY_ERROR and PHY_HALTED test phydev->link to decide whether
to notify the MAC before suspending the PHY. If a failed read has
already cleared the bit, the carrier stays up and a MAC such as the
Au1000 can lose its MII clocks with RX and TX still enabled.

Save the link bit across phy_read_status() and restore it on error.
This lets the existing error or stop path report the transition
once, even when phy_stop() runs before the error worker. It also
avoids a spurious down event after a failed read on a down link.

Sashiko AI review identified this sequence. A host test with simulated
MDIO timeouts on MII_LPA and MII_BMCR reproduced the missing callback
and verified the fix. OpenAI Codex assisted with the change and test.

Fixes: 74a992b3598a ("net: phy: add phy_check_link_status")
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
---
 drivers/net/phy/phy.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/net/phy/phy.c b/drivers/net/phy/phy.c
index ae5cb367badd..86e778548b76 100644
--- a/drivers/net/phy/phy.c
+++ b/drivers/net/phy/phy.c
@@ -1005,6 +1005,7 @@ EXPORT_SYMBOL(phy_config_aneg);
  */
 static int phy_check_link_status(struct phy_device *phydev)
 {
+	bool old_link = phydev->link;
 	int err;
 
 	lockdep_assert_held(&phydev->lock);
@@ -1016,8 +1017,13 @@ static int phy_check_link_status(struct phy_device *phydev)
 		return 0;
 
 	err = phy_read_status(phydev);
-	if (err)
+	if (err) {
+		/* A partial read must not hide a pending link-down event
+		 * from PHY_ERROR or PHY_HALTED.
+		 */
+		phydev->link = old_link;
 		return err;
+	}
 
 	if (phydev->link && phydev->state != PHY_RUNNING) {
 		phy_check_downshift(phydev);
-- 
2.53.0

