Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.142.180.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517178;
	b=DdKASSEicbMVNjv+Kp3ETT6x42M9G2nDQjW7qymtRNn6eakUI6OhWuMHES7GkprqAq0z
	 wMZ3H+ug5jcPkufnKwd1MVIpY9QbijIC4MB0rLVEjI1AI1I7wl5iPRDD3NSEmHjoca4hr
	 uUfNLEkFZ+R3il/Zp/lXtM9rKMWu/NRCP51HHpsFgvVKqeGb+L2ZHF5wjN9l2zEVfaDiz
	 3o8Px2YqGhOdLwdWNKwy1zTwahxZEzMtWaodL+g4chMVMc/uTU2uSDWvjRyaeHUtRnfnR
	 DS8hHa1xPekLi+BcbURmS+1Gs+WrnZZantNIYcQol9hS26rXsk6wCrCt5ScEA8Zcusg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517178;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=smqbTHX7o0Dl4kIwIhYuH0D6d2F4sUbnL2dEj4WSWsY=;
	b=eh8NWKsKyFyE5g8OEDmfnaZSJ/Pk8MR+SY/d4qqZ4z7sisb0mcTiz/LFygf0V4QSu2RF
	 TSLduo8HuaQDECL/yc2cFdVbdMEX3zalHU7DHviuMdtG+wOIGNfLdCY71zoQXi4S6s4h5
	 3PINDz69i2KPe1KU3nFOe/OfZQTcknfFfCNSUpmF3Nhi7T4dgrAnavnzS/fxNM9/QgPEW
	 hjAkJoRj7TtVdetS8RJUcIqSEdryMTFxAqqFf1ufh/ZlbouhjJPbv3v30AxOVxgFMFa0h
	 eP2SRTpGObEp/5MDg3MC/Ihw5I4u9d6XtOzZNvmVgu8WRpj7/w7qZ9uRvzq1XeLbBjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=makrotopia.org;
	spf=pass smtp.mailfrom=makrotopia.org;
	arc=none smtp.remote-ip=185.142.180.65
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org [185.142.180.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12107606A333;
	Thu, 17 Dec 2026 14:19:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12107606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=makrotopia.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=makrotopia.org
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xeAjV-000000005uB-2QFa;
	Thu, 17 Dec 2026 14:19:33 +0000
Date: Thu, 17 Dec 2026 14:19:30 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: Oleksij Rempel <o.rempel@pengutronix.de>,
	Kory Maincent <kory.maincent@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Piotr Kubik <piotr.kubik@adtran.com>, netdev@vger.kernel.org,
	devicetree@vger.kernel.org
Cc: Chad Monroe <chad.monroe@adtran.com>,
	Piotr Kubik <piotr.kubik@adtran.com>,
	John Crispin <john@phrozen.org>
Subject: [PATCH net-next 0/4] net: pse-pd: si3474: add interrupt and reset
 support
Message-ID: <cover.1797515533.git.daniel@makrotopia.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

This series adds support for the INTb interrupt and the RESETb input of
the Si3474 PSE controller.

With an interrupt, the PSE core controls the power of each PI in a power
domain: it enables the PI once a PD is classified and disables it on
disconnection. Patches 1 and 2 describe the interrupt and run such PIs
in SEMI_AUTO mode with pushbutton power control, the model the core
expects and tps23881 follows, and report over-current, over-temperature,
classification and disconnection events. Patches 3 and 4 add
reset-gpios, so the controller starts from its power-up state after a
host reboot.

Under software power control, the power delivery retry of the core
currently enables a PI again right after it was admin disabled. Ross
Cawston's fix for that is on the list [1]; admin disable of a PI with a
PD attached needs it, the series builds without it.

Tested on a SmartRG SDG-9000 (MT7988A, two Si3474 with the AUTO pin set
to 4-pair class 4) running OpenWrt's 6.18 kernel with this series and a
fix equivalent to [1], with a 100BASE-TX camera and a 2.5GBASE-T 802.3at
class 4 PD: admin disable and enable cycles, unplug and replug in AUTO
and SEMI_AUTO, a disable during power-up, a PD removed from an unpowered
PI, the supply event latched at power-up, and a warm reboot with and
without the reset line. Over-temperature and undervoltage events could
not be produced on that board.

An LLM coding agent drafted the code and the changelogs of all four
patches under my direction, worked through the data sheet and ran the
hardware tests above while I moved the cables. The briefing was to make
admin enable work again after a disable on the SDG-9000 following the
tps23881 contract, then to handle supply events and the reset line. I
personally review every line of code before submission, and test
manually on the hardware, then add my SoB. LLM is producing drafts
queued for human review and submission.

[1] https://lore.kernel.org/netdev/20261019220835.613-1-ross@r-sc.ca/

Daniel Golle (4):
  dt-bindings: net: pse-pd: skyworks,si3474: add interrupts
  net: pse-pd: si3474: add interrupt support
  dt-bindings: net: pse-pd: skyworks,si3474: add reset-gpios
  net: pse-pd: si3474: support reset-gpios

 .../bindings/net/pse-pd/skyworks,si3474.yaml  |   9 +
 drivers/net/pse-pd/si3474.c                   | 564 +++++++++++++++++-
 2 files changed, 563 insertions(+), 10 deletions(-)


base-commit: 2d7c304aac2a2775e51fab5ff86905f894d8133b
-- 
2.56.1
