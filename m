Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.239.133.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797610852;
	b=dOzvWzAFQZHjJtCHeoo/IYYmKv2CJiBtHx2R6p4YVSzPaD5kFaBWosNx+c0i73nvtjy6
	 ABleQTAESEZ65rFUn/DiZNy5aUG4HME5HHkehjbvXkg95Rqe9ILFpy47dLLGa3Kw5zJzF
	 6+Uc/8MRXGVdydzVQ4eBEizssGZLsDScWi2DYavw4/SKfJ6B1yB4Uu2l8bB6k9l/k3smE
	 x+C/+xM46IsPxrZ5Kt1kEY0WgbLBLQ977ONA0PkXpMFWonfkCyVV4DjZ5tqx+0qa3ozcL
	 a74Jy1Y4KeGQvAvxqhfxOT1StoPfA2527AY6oNnlggyThDxJ1hDqmn7wnNLphNMaGug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610852;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Authenticated-Id;
	bh=IeMizPnNiT+48EG0FBf/17Wz17E1XHD3cx2hwuRB3/I=;
	b=O5UaIMAnOnshTBS3UnPQwUBxH61DSepn92N/pA0RjcvEp4ttzGAnQOTgDmRJZ8FDjEgR
	 Pu6SL9115jQ/wmz6QqDlwdWbbZmW9FW5IqIPH3+QOLcXPbLjxvRILrJGS0StFqJ9yol6q
	 ABby3l4yz3sa2lCNlGNiD6eQmcym7qRdgoh2FsmVvDESMgKKRm4D0S5kwTHUkjM7lQAW6
	 7Wu6CzTTjmHS3NoODIC9hvr9baY4PyfHuhruUXWZoMrNJD9NwO8TWg+lsUk/eCh1HG24F
	 4VS6Sj8yoFXKTP3YaJMAJ5kwClYrVlunknIukRJWtMuAgxXsd8nflxQfskawjrgo4oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kubik.pl;
	spf=pass smtp.mailfrom=kubik.pl;
	arc=none smtp.remote-ip=213.239.133.39
Received: from mail-e618.seohost-mail.eu (mail-e618.seohost-mail.eu [213.239.133.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10879606A696;
	Fri, 18 Dec 2026 16:20:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10879606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=kubik.pl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kubik.pl
Received: from static-46-238-236-132.awacom.net ([46.238.236.132] helo=localhost)
	by h84.seohost.pl with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.99.5)
	(envelope-from <piotr@kubik.pl>)
	id 1xeahN-0000000DzcH-3nbz;
	Fri, 18 Dec 2026 17:20:49 +0100
From: Piotr Kubik <piotr@kubik.pl>
To: daniel@makrotopia.org
Cc: Piotr Kubik <piotr@kubik.pl>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Kory Maincent <kory.maincent@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chad Monroe <chad.monroe@adtran.com>,
	John Crispin <john@phrozen.org>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH net-next 2/4] net: pse-pd: si3474: add interrupt support
Date: Fri, 18 Dec 2026 17:20:38 +0100
Message-ID: <20261218162038.3775678-1-piotr@kubik.pl>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <10f29f3c198598ff918d687eccd07093872b7485.1797515533.git.daniel@makrotopia.org>
References: <cover.1797515533.git.daniel@makrotopia.org> <10f29f3c198598ff918d687eccd07093872b7485.1797515533.git.daniel@makrotopia.org>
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
X-Authenticated-Id: piotr@kubik.pl

Tested-by: Piotr Kubik <piotr@kubik.pl>
