Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626879;
	b=iPxEWmVU/aZ+ByslLd/hXGGeSHmBsdLwrTKA7n4vvcK1xvcIYiCV55U06tFpaLBuYqxm
	 j7vMavnGzjUyjlqMJAJeB2NmN6ud8QSJ955LngGjx3rRUxm8qn+DQSe1W1X+X/Ohwz8BZ
	 AH1Mf8XaFMhlrwOd/HqyF0BtAbczGpvGNuwciLQErQABcUm0TP5p1yhJixat9mKjQ8OPV
	 +iOaJSLwHenOtrRBeP9nqX36ggoKHCFt+fSp1eRkoRwXuVp4oWByA9IeOY+hL/F/9SUeZ
	 bPGfulxNbzPbbhXA3ewYqY6xiVZzspo1PfnvoBqm4gRoNr16wdif71kxds8MdPZXKBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=abNo4ja4urfRNVmWN4HHFXisfHXqMn9Lj5UIZlbUsYA=;
	b=wykgfbISXTzByyqoz68bNnYiKOyQwOBUMF0N0Of59drZzHZXaZJY/tFw9Lx3YyTB14ZR
	 WM54TfiO2dL/tGOt5H4wc+W/8Oktye/QFfk8W6pOTBejbSDeN2rpq/2uljFvDGEOt/4Ox
	 iVakzlAwNEjo8dGiAO+n1fMG6DzweUnahlsi875uGG7DGtgOoDFOPkDI1VtpZ1XZxrBUb
	 QJv9hCB8jppQCucEOMyW7q8CejWT2r4Ky75fHCrmzgEzYiH6IgpGPe78YFn6Lhvq4FDWf
	 riN7SFR6XIA1Cr7SS/BZyv473pE3vi/u2n8XXRB00iibLe/l5jiUnLKMsgeHfB8v/oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A3qLx3pc;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE2F4606A324
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 07:01:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE2F4606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A3qLx3pc
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e18ee32ab6so246717b3a.2
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 23:01:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796626878; x=1797231678; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=abNo4ja4urfRNVmWN4HHFXisfHXqMn9Lj5UIZlbUsYA=;
        b=A3qLx3pcfngHpVUZNkz3qMa+C29DhXE37FBkpqWdF7sk6dLfO/d0coP4kmvlLj7D5e
         RzZRJYHXrOTpNCDDb3soi8ja4Nd31HOTOxJ6qXjQmluK2ATj7K4S+q7R0HpRTKcyGz1r
         AFzNaxe7gEdig/iClXlXWotEtxAzPLinKOiBh07HK25UV4WZce02jygvzXB4eId4VaWS
         NCSjYlIg/9AjAPhZcNIap5wPh1seG+JhPWcBfoDBK83CHKuZsuYltIAL7tVrvYUJWTYc
         yjEosWMatiAL7Jclik0FORWQpHcZo3nZrDJN7eluHJUb5tS/faKTUDplJeKWxqZKY9a6
         anlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796626878; x=1797231678;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=abNo4ja4urfRNVmWN4HHFXisfHXqMn9Lj5UIZlbUsYA=;
        b=Knv3bQrrMu5stNZ0AbtchTv8jTONLH9WQYNGpMvzxFeUVsGC3cFeQ/XugokxYCoGii
         jvIJ/KDeu6P7zI20sqRTeNpHoMYBvVVFxzz0cQ4V85OROC47cS8vWKHOsg9nMYYzjMt1
         SZIYltN3yI7EfwjAI+6opdn8PvwizkhJ9dVthZl43rp058oyVe0FZbC77neQxa7OxnhI
         +3+Xj/WyPoW++/MdYxAUHSELmQmUacmjofFc5fOG8RBR0cqt9NjF0dXd3nMc04IRBrJg
         8Mc8t/nLl5qrYiMIkCbhQYqxN1+wf/U7njBvAgZp9VLed2J+pSTPyDJFTtgjE1NuQhy/
         vDoQ==
X-Forwarded-Encrypted: i=1; AL+hErHIG59st2qOvcaBbjnH6w5R8evWszj5+tQl6H0WACKqh0hF4DD8PvfO4TTMI7I/5ycRJ+0zE+Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Wq10LtbEqXAPcubgS+lUNPkHYWBJ5NcPrFPqlKxvkKRTW1JpE
	WXW4699OoW3rWTU/uNQtB5wdSmuDov7KkdkK9UfIHJE4X3wzTzql2CDH
X-Gm-Gg: AZFdTZebnn7hutw2p6fveJYrqBN9jpVtII6GDPMNd/swBxzcZUrQGdBB6/RVt4LkHvG
	MDiT/6uNSJZBGbfNEcW85+debJkojt/1MuJAaZTnRnI3RIPqI5xbZDFj/H9COpe0qmh5dl3wyUD
	mcZxZCDJFolqzz0qy7ZsOQ1DC9C9pMUT15i7gZyyG+0zCIVgCDpPxRQg0HP5rp2ihSenD9MK4F1
	q2iXrnOwH0rKQ1fTdbw36bGo7VMcbWWwkrkazxzOUkkYxZxWztzXfUhS1VdyUxBXzUDg7JF6H2b
	gtWgCWbqfrgpPWWMEym07Mq/MONhbPKTZ6fv8mPY91Y9sSihayTPkZmarBpp3j3kArJU2KmcvdR
	ebHmPRo47auYktOXwsXlJp+GsvJI8+/k+A0uJn9jU+BSs3SIgWmbtY2cAaromIs0WBQQf0n5cBT
	qZ1zlMiKjPyoknzXVUkJOWQENwAYl0Tk2Uj1kfyuf4Ml4OYG3tlJB1pGB/m6t1QzVJLaEPEcoIU
	aFY+KtR95F29TZTmZJHcGKdFRNEl58XIesI0fFEe5SNpRbUA5DF5Y4K6vTbfsgzHKd89PGAvQM+
	XOKlI+AUTHkPeHrdEALEYu77reYyc33NvupmIb8b80EDTcjZnPj8OhN44Bkt5wttXfUXsMscQhy
	cYprKnEYgd3IB1oXZGBhmJ0k7Ev2PQW6NjQ/ByNR/KMv3M3o=
X-Received: by 2002:a05:6a00:ad88:b0:8e2:80ca:5329 with SMTP id d2e1a72fcca58-8e280ca5562mr868582b3a.52.1796626877903;
        Sun, 06 Dec 2026 23:01:17 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de128c254asm5301464b3a.23.2026.12.06.23.01.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 23:01:17 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Wei Fang <wei.fang@nxp.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Frank Li <frank.li@nxp.com>,
	Shenwei Wang <shenwei.wang@nxp.com>,
	Richard Cochran <richardcochran@gmail.com>,
	imx@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 0/2] net: fec: ptp: guard disabled PTP clock and preserve PEROUT reload_period
Date: Mon,  7 Dec 2026 15:01:08 +0800
Message-Id: <20261207070110.2593457-1-shunsheng1218@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Two small fixes for the FEC PTP clock callbacks:

1. Take fep->ptp_clk_mutex and check fep->ptp_clk_on in fec_ptp_adjfine()
   and the PTP_CLK_REQ_PPS branch of fec_ptp_enable() so ENET/PTP
   registers are not touched while the interface is down.
2. Move fep->reload_period = PPS_OUPUT_RELOAD_PERIOD into
   fec_ptp_enable_pps() after the perout_enable check under
   fep->tmreg_lock, so a rejected PPS request (-EBUSY) does not
   overwrite an active PEROUT period.

No physical i.MX FEC hardware is available; both patches were built with
W=1 against net (x86_64 and arm64) and tested in x86_64 QEMU (KASAN +
lockdep) using fec_ptp.c with a mock MMIO buffer and /dev/ptp0 ioctls.
Assisted by AI (Claude/Gemini); all code and testing reviewed by the author.

Yaohan Li (2):
  net: fec: ptp: guard PPS enable and adjfine when PTP clock is disabled
  net: fec: ptp: do not overwrite reload_period when PEROUT is active

 drivers/net/ethernet/freescale/fec_ptp.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

-- 
2.34.1

