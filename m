Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796425255;
	b=e7SuHZEElsx6lIquN7hsRU03tfBUivSSW2RhVeBMcW7ue9Z+m+RDcnHIBCzrWlyxB9Mi
	 2v+i2YuVJAaeFHdxJhZ53jf5CwdLY+YAi/Xq2031+e2ZYlgx0S314gbSiQfjann7YcgXe
	 FlxqbO0Cz5SiBPWXkCj5QRYvdD/kbFuZRpFiRhAjwXQHS6Hts0wksjSchvAbZ8rH7aK3P
	 Mjg+MSQL/zc/+s7f8VcUiBMBHHHSwVVKZOrfta5SHu6OF0qkarsyAUNsZlIB41eKc1KRT
	 2gXsT3+Gd63XMVPzSyBA4hySbPwEEBX8abBR2hkiRlEABS2uF8Zn327ySDX+lqcxGNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796425255;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=Rw6oeJ/orklVP1p/stE0nOrqAvONCMME5yHm0/nvusE=;
	b=gVyX98IlogiXbZuyZnpE6Kvk+E7KsOtycpdy7fSoM30y0vBFcFt//5onusGsgIxHmh/r
	 z85QKhRMU2/j1XfiLjegaNu/76LAUh2sgFThhpbEUxrbz0KqfT4LjgERxYqicDrSeo4C4
	 dwUx6kCp9TnUyngjYf342PtA/ohchXyAygST6KjAoYTMN1bzXsgaXPragk06kS1664zEY
	 7zv2YmJ7Czh493ITxmsX5WcEZdw22kyQinRf+WLvNvQbdJfgjjvQz7mHNdw5UkPs7qxEc
	 eTXUiTPROmZbU9F425fR/Gjk84l6igeugwQ8IAQreHNGewgRaWteG3mDTXmpbp+Y4pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=EHcV5xZ7;
	arc=none smtp.remote-ip=209.85.210.228
Received: from mail-pf1-f228.google.com (mail-pf1-f228.google.com [209.85.210.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C0DC606A322
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 23:00:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C0DC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=EHcV5xZ7
Received: by mail-pf1-f228.google.com with SMTP id d2e1a72fcca58-8ca6a12efd9so861085b3a.1
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 15:00:55 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796425254; x=1797030054;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Rw6oeJ/orklVP1p/stE0nOrqAvONCMME5yHm0/nvusE=;
        b=oJqmJ9MaGPAtsWQHR/VXs/7dXZP9Na1EEl8DDgWICN3Up/A71ntIA6qka8zo/6I0AR
         cNMwyl6UPKjjSPdHnJQjgbloEpOMe7iiD0AoI16j0fS0NRjAFzGtZrgFdPPcyFE1ubA5
         CqRuMnmQIbMpvfkdsJSji5MWLxzAKzM7JIRroMr6yAZGdercbq196AmADKxMKO1/UVas
         weWzXRo6DrUkxjbs8I2NIn/O9ZMCayl1bcpdbNKxp7KcURoIXLAdbiGrmfpwQpVJkHCE
         P4HxOhvy7OuZIIGmaiDc9m63ehyKK7PRr8ewhiSi6+mry5nmW7yPnSOkskKyGNr7NU2/
         iHpQ==
X-Gm-Message-State: AB4q+uEjrzxizoAt/vHWjaQ5EfXDVa4x1Hyi6SbwnitdWQMBTZ0lYZA+
	MHr4NT2zE5PdjfYh4ynVJjIw1HmygRWvrGHJ6MPDeSzuV+EzYzp1YJT5XfvVRR9SA+9ap3mrfdZ
	k1tDvQdMiDFrxNZIZA/84cxYXw1XIyXHHUcsBupuKxj9h6Orh4wefn0arPwXJ/6iHEScxYdJbfj
	9yEQYqfJ/DMX+F7y8L0/mT+g96NukGcGr4rAZ8n6SeVXmDPnvoRuM8BsIZ2UHL0WRX83UHN7u7s
	W3F3YA6FjA1whq9
X-Gm-Gg: AZFdTZcWw1H1obMaiDrh58+2rJzMcdXtbltqW8PR8VD+y8EJk80OHZlAsTPpR4Snxxb
	IoNxCb5QR/ucD7JV9h1n0jf2Y99wfdQU9yqsCj5Hvmco4XZpN+eAPJP1/zqC76Q8XcHhAZ4Dhpv
	zWh4+JCkCtum6g5ZRvw3OPjuW0vN95wH3mKaBO2iEhshU2368EjEtrA8bDe1kNYhxtZfSNn8EI0
	tkkVfHEo5E8qbwtMuQ2ztxfu6Dv9d/95g0R3L9d7TIEWbFYjwcqjqDlUaw8D3PfUAQGwCk8vF2e
	bnoaawxbxmzS6ovJsybWyxQo7BIPwPbtU4L2uSPRi4UVLz4YQDQs8qhMk2WeT3u/3ONbpLRvtzI
	XRPwhke/AoWT6ohWyBxgn3Ruugs8+Vx/uokdNKM0aZgE8wPW9NBKdVtyC0bgbt8GMC0rgjVNYah
	NaBEYYQGcPLSYAORwSeajxlTlO/6SCPPOEbw5PmEAB
X-Received: by 2002:a17:90b:4d0b:b0:3ac:adce:60ad with SMTP id 98e67ed59e1d1-3b5e0600d9cmr2480844a91.22.1796425254439;
        Fri, 04 Dec 2026 15:00:54 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-26.dlp.protect.broadcom.com. [144.49.247.26])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5ddc32aecsm2354198a91.5.2026.12.04.15.00.53
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 04 Dec 2026 15:00:54 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-33713e5e6daso2538608eec.0
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 15:00:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796425253; x=1797030053; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rw6oeJ/orklVP1p/stE0nOrqAvONCMME5yHm0/nvusE=;
        b=EHcV5xZ7yptxeanzfEDBQtn8dD4T4dO1G4EI1dG+XvdBlxZz4zaoWoUToyhmjkgJIh
         +dlckoRlx4KMOWTzUFOjm4YYyMQOwbEkLmorOwNst6vrq9PmtZW4voHZuEewVNQFElU9
         YFE2QAMCf52tA9sLL1/7+E0wYFaR87BYJ+rjU=
X-Received: by 2002:a05:7301:a0b:b0:387:5b34:9388 with SMTP id 5a478bee46e88-3875b34bf16mr1719139eec.40.1796425252564;
        Fri, 04 Dec 2026 15:00:52 -0800 (PST)
X-Received: by 2002:a05:7301:a0b:b0:387:5b34:9388 with SMTP id 5a478bee46e88-3875b34bf16mr1719084eec.40.1796425251493;
        Fri, 04 Dec 2026 15:00:51 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c6a6sm11719545eec.5.2026.12.04.15.00.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 15:00:50 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	Doug Berger <opendmb@gmail.com>,
	Nicolai Buchwitz <nb@tipi-net.de>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net-next 0/2] net: bcmgenet: Support for NETIF_F_RXFCS
Date: Fri,  4 Dec 2026 15:00:46 -0800
Message-ID: <20261204230048.3554713-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

This patch series adds support for passing the FCS up the networking
stack which is a feature that the GENET controller has always had but we
did not wire it up to NETIF_F_RXFCS.

To simplify the implementation, we mandate that the interface be
administratively brought down in order to toggle the 'rx-fcs' ethtool
feature bit. Doing this live would require draining the entire RX path.

This was tested on a GENETv5 board using a BCX972160DV reference board
using runtime tests as well as across Suspend-to-DRAM (S3) to ensure FCS
on/off survives properly.

Florian Fainelli (2):
  net: bcmgenet: keep FCS forwarding when exiting Wake-on-LAN
  net: bcmgenet: add support for NETIF_F_RXFCS

 .../net/ethernet/broadcom/genet/bcmgenet.c    | 46 ++++++++++++++++---
 .../ethernet/broadcom/genet/bcmgenet_wol.c    |  8 ++--
 2 files changed, 45 insertions(+), 9 deletions(-)

-- 
2.56.1

