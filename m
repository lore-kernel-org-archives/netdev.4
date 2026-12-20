Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797773736;
	b=1gW1/s1+ZzmPsHzX2I3TOLmL3eo6sv6JpULGWa+5/L1SW48OsQ+/gL14XYb/Qg5+jWZk
	 OPl8xkPS+15GsZ8FCwkUKnLqCF3nWdQyhUkZXAgGVTS2yaykAPqhOXtAYEe1rsWN4bVBV
	 bXnUVNc7pqillgW0ZS392a3tjDbuWBtXMnkfAGHnDCRqRGv5oxwjzXen2psXf+NDdvWkl
	 RUePt6zJiYHJlSiy1uWaii0rEuXV/QJx5dRsE/yj08zmNW71rlcoSVly8Pl7SD9u7Onns
	 u7XeezVkaPX07lJK/yzIfw6dbeDPlMhd91+AYna6VoGb8Lh/0yCm++Re3hJrVMUx97w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797773736;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LxS93cUl3KcVCkScgjTP8KFJ5OPmsV1Ur4JEhRXmDts=;
	b=zsyjxku/zsSgVgTFFx5F9ZmsZ4oyORpXBOMJ2+Zqd1M4XQa1zLtNY3flBcQcT2AGvZjs
	 oqLBex1E1sHwVXtJ9T1ULoky9xZ0p4yubh+0+UjFbN7Aouiiijx4cDALRa2pkWd294B2D
	 Dv/NKL05WREBPqNoc1LDn/2D3ghnmgCnWchrqQm4jmC13abg+Q4oSCXPeoDZaYVV19Ijf
	 PSTKP++cGVjswYAs9g6SMsJpr71oH9qaF5f3D9e7EWRzzfZknwI1beUskrcweLqXAxn5S
	 UiXBIiwOKXTn3Jaj5OikwWq1EKrr8qA+En/S/+O1JnM+yDAtmqO06CHsTWZfvdd9L3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GIeOBeDc;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC6C0606A31A
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 13:35:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC6C0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GIeOBeDc
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-33e48934fa8so942793eec.0
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 05:35:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797773734; x=1798378534; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LxS93cUl3KcVCkScgjTP8KFJ5OPmsV1Ur4JEhRXmDts=;
        b=GIeOBeDcbMtQZwInjG+jMopaEgdZYdGESxAuj/IrAt94cn74ueqdeIk5+JYmBeV9Id
         G16JBNNdcqovCkCrXcalIzfo5R998fLEu/djv9e1CTsv0gcpu2rvWrpD7kALN/DRmAms
         wgCjZ7qe35EDOauQuJGjfK7XOXeDdGoN84AwpUrsISgRUpDBjyrI3m8noNkhuGfIBqbZ
         MLnIYwm8OkKSRv5oBWkqB16ObhPaX6kEF/FdTob0Bf4h5iHuFvFENP/F1oXroRsGLlEb
         dNi20aO9MLiLh/XrMNnPWyUYpcARPJTwKHzofsV6aa9ks+uqVEA7Pnbc9Irk62eWO9bw
         nTug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797773734; x=1798378534;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LxS93cUl3KcVCkScgjTP8KFJ5OPmsV1Ur4JEhRXmDts=;
        b=PVwAQ6rVUQCJSdrNZQ7n56eaqOQh9ljPyed1/O7xMWr7LnKbxNWA9AR5o1u82Vejr8
         VIOWG+Ova1EGuBVgB19+Gg3o+iT4HDwx0pg97wyUmUQJ7U1h/fbYdvJ82fCQs9GBv2VW
         IFLJK5sEJbOZtfTaN3sxEYTOyI41igY5hNWyVDovYKXjKOprh1aEqtkitW29c19UAAZM
         IZSfH42T/1EpL4RsBiOb7MUG0VdlhK4Qy3HY5jXVPSCJIqWlR3XTAkLGA1BiTcPGXYuG
         yN/dwWGM46RXdL7hRXHoiBIyqA+bySnGOeqeN/2OCbkLjSJ5pnS+j0PYgTGStkQr+IJA
         HyoA==
X-Forwarded-Encrypted: i=1; AL+hErGdCVzppr4mF44vItoCwkxipP8f1NCNJxpF5hZTw47BEJJ6+UASAE6AcpA7Q6hkEdk22ByUH4M=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMVoC/YB2NZGJs2sWaxRLFTT8/TvlTGdJhUSjcDNzwSVl794K3
	vrr6klLGFEgO/RoBcSW0OiuJTGEF4E18sBlCYP/qFC8WRV0YBAVBWgM=
X-Gm-Gg: AZFdTZfJW9s5zT+S++yrxy5dFLXrLODQjbBYTSx8QPg+ZUA3tk89wm/oYsY+q4840ol
	S0oP97nwDtaHDPF6PPzZFcGsDdIGRfOb5UHNQsnX5D8RWXGV/vPhvZgMECbD7qNhf65Z78jgXFm
	QcK4gCRaJd9/Z1XmxjlIG7upNAOn+6aDjaLmxwCOQMe8di1uoOLl6xwan/4gpFdaZl6M0e18E92
	01/noVs/Bkkh0ZN2Um8hC9q6lQ986S7QeatbnyvSbtP1QWgVz0+lSdNgytDDwP4Hj3CAqXeHizi
	o9pfTJhJhwuOnKOusYDVr55Gte3BQIFsap7WvCTPxM5biLMVte9MQrbOmHHKk9NSx1SUzkHW6Af
	X/0GbKYFD4OlTa6rPzpP7DI1pL5XzgNUDH50z3Iwe39HLAS4yde9+W5hoRs3dzdQY6+uSD6X0RZ
	8w5ot5viPCwcy9tPmK99275JZv4vv8QNBgodSjz8iDYDrnPFBs0H1eMPi7PptP9yjzQGsk4s7QH
	eoCFBOo6WHAmPqwdJcALDgZMizVY7A6hKsaGQE/W0EaOveCmpIMDQKrOUXIxML3oKwTewhhQOOq
	jTivsWOBlxkDZhJxK3ZkCaBiC6SXycZb/df2wXCQS+7Qbg==
X-Received: by 2002:a05:693c:224b:10b0:38a:b5cc:97f7 with SMTP id 5a478bee46e88-38ab5cc9953mr1040618eec.28.1797773734433;
        Sun, 20 Dec 2026 05:35:34 -0800 (PST)
Received: from localhost ([2a09:bac5:3b24:11c3::1c5:160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3376d4sm16031494eec.13.2026.12.20.05.35.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:35:34 -0800 (PST)
From: Murali Krishna <muralikrishna2444b@gmail.com>
To: Alex Elder <elder@kernel.org>
Cc: Murali Krishna <muralikrishna2444b@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org
Subject: Re: [PATCH net v3 0/5] net: ipa: fix BYE handling in the QMI server
Date: Sun, 20 Dec 2026 19:04:03 +0530
Message-ID: <20261220133438.47985-1-muralikrishna2444b@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216102231.10232-1-muralikrishna2444b@gmail.com>
References: <20261216102231.10232-1-muralikrishna2444b@gmail.com>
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

The netdev AI reviews of this series found real problems. v4 will
handle them:

- 3/5: an old instance's BYE, handled on the server handle after the
  new instance's NEW_SERVER, makes init_driver_work drop the new
  instance's valid response. v4 resets the modem's address and
  modem_ready from a del_server callback on the client handle, which
  the name server delivers before the next NEW_SERVER on the same
  socket; BYE then resets only the indication flags.
- 3/5: the SSR notifier runs before GLINK is torn down, so a stale
  INIT_DRIVER response can still arrive before any BYE. v4 also drops
  it from the SSR shutdown path.
- 1/5 and 4/5: a local socket can register the modem's service or send
  the modem's requests. v4 ignores services, requests and INIT_DRIVER
  responses from the local node.
- 4/5: nothing in a request identifies the modem, so the first remote
  sender is taken for it until its service appears. v4 says so in the
  commit message.
- 5/5: ipa_remove() stops the modem before QMI is torn down, so the
  handshake can start it again. v4 keeps QMI from starting it before
  ipa_modem_stop().
- 1/5: the commit message got the BYE/handler race wrong; fixed.

Alex, the del_server change is what I asked about in the cover letter,
unless you'd rather go another way.

pw-bot: cr
