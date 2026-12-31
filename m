Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798727016;
	b=lc8HquotmEsRNS5Uo1NH6pGU4FhwCWNyqdpVVj1PRiFaCN1mXGibu6fj4DM6AoeHmEW5
	 HfKl+TeBrNULOGBZz19m75lIN1VT7m24KQptle1wzQ2nBQU5HbQXTkSnLNmh7KygJuhgn
	 Xw7a8wv0fkqGTg/0GWVIYZQOzgwHVfXIutv7u6QwyiqrS8OQeW0axeW8/A4XCkFdjqrLR
	 LHLMlw9uB1xe7k7xueHtJcoYwHqXl5iXqcUntXManFS4AEpGjM6TEsD2zCVPod2gMvzbZ
	 1+qRrIoXMQ8RMywgB6jjFewzbohKO5NsfpzROKMKXTY/KA7SWIXwTPEl35KBW2OYZzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798727016;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KSEYc9RL9x3SQ66k/HBq96MRjKF4LZByEba1tTJ+RFc=;
	b=f2bJKUmUI86FESy8li+rPWA5+dbQaHmY8uA9BwZU7GOhU8e38Uziqgy/TchqanU7tSNx
	 sdbWd1siIOw78VF1Kx2IvFc9czegLtbmTxvmuWE8xt5PMzcX4rr8b2aGoOpsVTj/45pF4
	 L08/9wstH3ozCjAf23f6YdtcJwP7uWp3EK1jenki9fcBRFGt5VcOJkXOBA89RJDZGPCR4
	 vNf5D7mTWu/+nxjHoqWaAR+oKwtuQBy579kWnY2IeGhWucUhdSBFi8x97j9K7rdppTjC6
	 /8i+sWmA4pCnFP0LEm2ygaa6zXtC82fXVz3bXGStKjrUGhRvezM4GUU6wBWNNa+J8zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wNyfVz8P;
	arc=none smtp.remote-ip=74.125.229.138
Received: from mail-dl2-f10.google.com (mail-dl2-f10.google.com [74.125.229.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A992F606A686
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 14:23:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A992F606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wNyfVz8P
Received: by mail-dl2-f10.google.com with SMTP id a92af1059eb24-1b56273f6d0so2766745c88.1
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 06:23:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798727015; x=1799331815; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KSEYc9RL9x3SQ66k/HBq96MRjKF4LZByEba1tTJ+RFc=;
        b=wNyfVz8PALCb+45t09BHUxVEvHLJqqNwNXbE7X5SP5UUkSGVfJTZf+xkUiqzZiYVRW
         rfofqMy/CsAsLuI3A6UQLlwEm64cdoOQQaoFeZIl1zgswx0PWTf8SSLawCGmbjliVdas
         28I7WpDSdzeuLi6Tqe6j5dWOHrE4UwIre7J87F9ZZy9+hnV2up7nz3+HN3cLExbXbeB8
         zo0CEGQeG0qcIatpKwEu7cp2bCD3WSRHUPnVrHC+pwuKIaUx4FztiUBm712dSoI1d67/
         i6oRWWIn34OoniLuuSUV0q0akgGd+71I+U+R54VHeeQqzQT8LQDgbcZgeEblm5DP9HCp
         Sv4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798727015; x=1799331815;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KSEYc9RL9x3SQ66k/HBq96MRjKF4LZByEba1tTJ+RFc=;
        b=f3hCNgDUUS4ch8Y44W9XuckV+nmwkzzLJBTCmiDmLO/1KedFxmj2DZduGm8EorOv1f
         CTXaZnH6vuZYmZClQhz8OYO8EPG7n+pOAU0QsLK+6aED1YyeNxw4jQ5n9rnf0gM7FarL
         toGnA778Z8V0NtOTt2XZq/YS/gmhex3O1T6hZf2t7CqflqOUNpXrxTm52Cyg1pNF66yz
         aCcSLGjZgR8RK7RB03PnKw4mmP2yDb9b0I04VsIJ1Ej+MUoIDy7csP5kkAJG1lvKm/2T
         f3cuelp92W1ZiD9AzkvQSQSpbTMxr62USqzRpWFdG7XrNil8ky2iBpVQGG/fwzHVqVI5
         BGLw==
X-Forwarded-Encrypted: i=1; AL+hErE6WRmKIFFPLy56soO+L8U52ddTudiXvAPn6n7zfhMTIIKwcCofMIlHdy78cYcxIYYbKGWLslo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHTSNAhiXUCwnIfB6Yjc+HJnEslWIW7T7EpLwjWTQGycK9oKS2F
	O7VT/v4I3j15NPXIkzl5Y5ijKwoVe1VeGggukFRuEWRxvV0s+1BofC8=
X-Gm-Gg: AZFdTZch0irj/A8MAeVq/IRP+sbrnSmfSqnATKLNU2Q4dEX4PESIYrz9WMCGwoNOBdS
	BM+zhSp4VbLAY0YQl3SHw/VYfwz4X1v01VcET1VQprWGlB5gJi5AxbRbKCKjsck6RvuVirscJJe
	L84CQHavwbkvCDikexbHlA1Lw5IPmtaAF4ZBXbOhvmHLf6o7fhvpX75tfE0fOivyMOkriIvZja6
	o5wGgdHyWs5RmKgi2s61rccs+n3n/pjWKTul2vi3qJwRQzAffu7v6ZjDNWEONmWQqWiAnK4vTh1
	O249k5rOvdLgOwbK+L+ZyzZEc2NQNb7nF8zFeRvPMRvqarv5ee8qhU3I8vmH0cCAxwxypsrIhUi
	hVocFZeRKNhB+a0R3T78J7GTC+zoVmY27MPgoSmLW8uv6EXiesGHD/iZuXhDgioEDNn8eU82LAE
	/aLVX6ER/ndm4Jtz15KR3+x1zw8pvnHT0EMKf0wtu3+z723rR6hPuwz9lZVKbzB3uuxJTZYpgqc
	RYCPQzpI3HFgcb/k1ZxnjrwXk43siP7+ZQYEAajzG4xOSrEbY+5korgGuCzeRcjpB5z9gimwtcI
	YGo8bLVIZkcNZAPJnK/3Us0OdZBx3aRwt3oG3TMxXA==
X-Received: by 2002:a05:7300:504:b0:379:f7aa:1013 with SMTP id 5a478bee46e88-38b182a901cmr44769916eec.15.1798727014623;
        Thu, 31 Dec 2026 06:23:34 -0800 (PST)
Received: from localhost ([2a09:bac1:36c0:108::1c6:5])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm83263435eec.11.2026.12.31.06.23.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 06:23:34 -0800 (PST)
From: Murali Krishna <muralikrishna2444b@gmail.com>
To: elder@kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	crimson1984@foxmail.com,
	netdev@vger.kernel.org,
	Murali Krishna <muralikrishna2444b@gmail.com>
Subject: [PATCH net v4 0/8] net: ipa: fix BYE handling in the QMI server
Date: Thu, 31 Dec 2026 19:51:55 +0530
Message-ID: <20261231142242.67398-1-muralikrishna2444b@gmail.com>
X-Mailer: git-send-email 2.43.0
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

ipa_server_bye() resets the AP/modem QMI handshake state on every BYE
it gets, whichever QRTR node it is for, and nothing locks that state
between the server handle, the client handle and the INIT_DRIVER work.
A BYE for another remote processor can stall the handshake, so that the
modem network device is not created until the modem restarts.

Patch 1 adds a mutex around the handshake state. Patch 2 ignores a BYE
for another node once the modem's QMI service has been seen. Patches 3
and 4 stop init_driver_work from running, and QMI from starting the
modem again, while the driver is being removed.

Patch 5 is the main change since v3. The modem's address and
modem_ready are now reset when its QMI service goes away (DEL_SERVER on
the client handle) instead of on a BYE. That is in order with the
service of the next modem instance, so a late BYE no longer resets the
new instance's state. This closes the case the v3 cover letter left
open.

Patch 6 ignores QMI messages from local sockets, which need no
privilege. Patch 7 handles a BYE that arrives before the modem's
service has been seen. Patch 8 drops an INIT_DRIVER response that
arrives after the modem has crashed.

All eight are build-tested only (arm64 with W=1); I have no IPA
hardware. A test on a board with an IPA modem would be very welcome.

Sirius Crimson's "net: ipa: keep IPA powered across modem shutdown and
boot" [1] changes the same modem start and SSR code. It takes a new
modem_lock in ipa_modem_start(), which is called here with the QMI
mutex held, and in ipa_modem_notify(), where patch 8 takes the QMI
mutex. If both go in, ipa_qmi_modem_crashed() has to be called before
modem_lock is taken, or the two locks are taken in opposite orders.

v4:
- Patch 1: don't hold the mutex while sending INIT_COMPLETE, since a
  send can block until the link to the modem is torn down; correct the
  commit message (netdev AI review)
- Patch 3 (v3 patch 5): moved up, since patch 5 changes the teardown
  order
- New patch 4: don't let QMI start the modem after ipa_remove() has
  stopped it (netdev AI review)
- Patch 5 (replaces v3 patch 3): reset the modem's address and
  modem_ready from a del_server callback, and count the modem's service
  coming and going instead of its BYEs (netdev AI and Sashiko reviews)
- New patch 6: ignore services, requests and INIT_DRIVER responses from
  the local node (netdev AI and Sashiko reviews)
- Patch 7 (v3 patch 4): say in the commit message that the first remote
  node to send a request is taken for the modem (netdev AI review)
- New patch 8: drop the INIT_DRIVER response of a modem that has
  crashed (netdev AI review)

[1] https://lore.kernel.org/r/20261230-sm8650-ipa-ssr-pm-v1-1-1fa40e06bf84@foxmail.com

v3: https://lore.kernel.org/r/20261216102231.10232-1-muralikrishna2444b@gmail.com
v2: https://lore.kernel.org/r/20261209095540.13069-1-muralikrishna2444b@gmail.com
v1: https://lore.kernel.org/r/20261207034316.310232-1-muralikrishna2444b@gmail.com

Murali Krishna (8):
  net: ipa: protect the QMI handshake state with a mutex
  net: ipa: ignore BYE for nodes other than the modem's
  net: ipa: don't let init_driver_work run after QMI teardown
  net: ipa: don't let QMI start the modem while it is being removed
  net: ipa: reset the modem's address when its QMI service goes away
  net: ipa: ignore QMI messages from the local node
  net: ipa: ignore BYE before the modem's node is known
  net: ipa: drop the INIT_DRIVER response of a modem that has crashed

 drivers/net/ipa/ipa_main.c  |   3 +
 drivers/net/ipa/ipa_modem.c |   4 +
 drivers/net/ipa/ipa_qmi.c   | 284 ++++++++++++++++++++++++++++++------
 drivers/net/ipa/ipa_qmi.h   |  37 +++++
 4 files changed, 287 insertions(+), 41 deletions(-)


base-commit: 32e1a480465c3651c2afcf064910df15726ba5c6
-- 
2.43.0

