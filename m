Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416618;
	b=5bE3wOUm/pbYgTdYFtd3TqZuZDss9IsYQxtosecygbshyoM4MmOAbJvIMy2ES+U06FBm
	 g+5AznW49Kaz/xIc+HhrHaM/XZqmRpkEcoLg6mnkucvVT0XVQV7p+9iDVxJ9Bb5Qimvw0
	 I/Tvx7npGq81fsp7nKGK/uBH+TxVJeyFHojF4A4FH9fsq/RskddEZOv6v3hpByhxED1l6
	 AgjXGRuFQMynvlY06AZW1dCDbaOkV8YHzOlhrBHklZKKR0NEVUeFZLTxh1D64CjrCRiDF
	 MKltSP2pM1eVZIM6GwfR2ZijUQMsdzryff9+gkWGXcRyc7hQewv3EU0ErHeZXjtOkZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416618;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/a+l92tVyDxdrQkHc5YBlEw9k+V0HoXtfoHVgiisMl0=;
	b=aQSD4Bmgr8Z25mk2M/Ow9dRsgzVqcZiauBxZgTWCMb7/aIf3fYWIPZ1Rv5K+Q8va2XhM
	 mgqj0w8+Le6Hdy3glRS1bP8s3RognCHftFqz+u2D6HZDUtfmZZRdsMo03IZoPwWWkVP5+
	 FBLVkbTfVDMvNHEbkFhTvPoUabQVBS58pQi1QFvLhJ2hQOdypmLyxFlI+4lTD72IOaIpB
	 qf07dVN9blpm0lzyhFpAndpyXqJwh6RVGRFm/hscJmn8lEAL40ifwj+9MF5JpJ9ToQhZr
	 HOWAVtXwioXQsVa0iT2gFAk300aeO3aeHmq8zjB8MOo+M96hHQH4gqARbTG4sG9Cy4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eBusyMEd;
	arc=none smtp.remote-ip=209.85.215.195
Received: from mail-pg1-f195.google.com (mail-pg1-f195.google.com [209.85.215.195])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F965606A320
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 10:23:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F965606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eBusyMEd
Received: by mail-pg1-f195.google.com with SMTP id 41be03b00d2f7-ce1d4b727daso1050087a12.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 02:23:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797416618; x=1798021418; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/a+l92tVyDxdrQkHc5YBlEw9k+V0HoXtfoHVgiisMl0=;
        b=eBusyMEd7eRSn0VOV0jVwyCKHFIvMhH6Zmo5DYjpZiDQWVCrHdDFtzbD4v04Ak+aD6
         nCR7exFfCrIhZPcBUnq2ps50KH9jeAxbFLJEkmvJc7+4weWd9LycpnDZ2F4l1rLsujZX
         pG2rwCGEVnxyh+tcbLDnp7pv1L7QKxfXOmUxHmTZ0QLEG07mEQqAbkPVqazfWKO+TYg2
         Yxxj+at6soYSpZK/kDa9hKrjUIFfFYdzh1DNyne6OeMm4Grm70S+fwcZEXGmTDL0hVFG
         lD8ectZWp2QC65PpEjCPtQFZsbhbExjtBYYuyOdwrch2/CTF3PH1pWIlMXgA5df/dqR5
         ujTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797416618; x=1798021418;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/a+l92tVyDxdrQkHc5YBlEw9k+V0HoXtfoHVgiisMl0=;
        b=aRestFNxOP1RQ7/n23O1O5ITdD21e8d2zmy0PNv9iSwAM3xjephQnXvdlv1bnMATTA
         7SkwRUklmtllYqggSqznkZpQOIdBA3XnO3bvGCZnEmEyirCr53FLkkcPuR5zyK6ftHQo
         y47zwOhwj/RS8UcVgBtU8oyjYa51vgSZAlVT4pJm/8h5aHFLPX4G5+q+vZClc4k1EpyV
         hJqRaHz7y1TYYvH+MtNnEuGTR+oUX1xEzjfd7Cx4pjrFbkLt6p2X+qwdBkzGFxY7jlSD
         +7Ew0Zbyx7dMITIJXL3YKsxuT1M3VjJjC9q9LDzMk0DCOQS76iEs6aik91mT6NS1vEYV
         4njg==
X-Forwarded-Encrypted: i=1; AL+hErE+bFmutm0yTYBzg+EoKZxFOXeJBonHJXAhkc9MwNveUgQSpcM9eZ337POTSH81XsV4NCjKwNQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uH09lcIdWu3rENxWuRyroSzRsBIGQnHvNpJXSFEt1zp+PTsAhLP
	UqKF1C73AMPLPUjyv8OJ0DCy3uzvZOdBgAO1Kw7V7GTYxvnaKodgEn8=
X-Gm-Gg: AZFdTZeUrph6BtD6Ckh9yyMWLFNuEPyTUbjZmbDlbtu6o024If45j5hzV79kBBZeUgM
	5pxGB8Rr9GFITuCGKbKaRPTdqMp+9MRsS4CSvpTChdXv6p/gHIcUQCryjKr/9v9ldErTMqZulVn
	WQk04WEs/FVXJxG8Ym6OCq2Z9DWOCpVdviLlqIOimBPRhN7AnPa2tg46TzC35crDzEdtJrn/QqD
	saBiG1s3yRqXtlZLMbdw75Mn4PCuUxT6WcQw1dJrUSHyea6advbWt8/f3LScbXmwqx9PA724Xa7
	KEeJdU2tsy5urm/XvS35ZutLEgZmvOTLW5P9Q6n54xe5s6YImN3rjAE7U0f4+2joN8o/JPYNjMb
	u88xcH+2A5cm+Pw5PEtLjGaVYFGmFTxdqPVCm7aufiRfMprS5H/q2tQW99c4usptGYQVIRG7q8D
	VqoRcOmgrU/S2IYCFw6/bx0h9LdYjMwK2U4ieFdvHe3e/4LCWBOQjE+BHGHK3DqvdT8hVL4+hgh
	Ux6HY0mf2Bdt+BgVyZUXJ6ZQklvRjvLcBSN8VeRofKeBqguXFmvrpj7U3hptpxB+RFjMhoBaSNk
	yUUu4/B/uuucIsvarAdVDMHearHrFoq2HEAgUH2pRilF
X-Received: by 2002:a05:6a20:a109:b0:425:9818:6090 with SMTP id adf61e73a8af0-4285f3b5243mr1259846637.18.1797416617514;
        Wed, 16 Dec 2026 02:23:37 -0800 (PST)
Received: from localhost ([2a09:bac1:36c0:108::1c5:146])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf7cc1fsm2212739a12.21.2026.12.16.02.23.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:23:37 -0800 (PST)
From: Murali Krishna <muralikrishna2444b@gmail.com>
To: elder@kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	Murali Krishna <muralikrishna2444b@gmail.com>
Subject: [PATCH net v3 0/5] net: ipa: fix BYE handling in the QMI server
Date: Wed, 16 Dec 2026 15:50:26 +0530
Message-ID: <20261216102231.10232-1-muralikrishna2444b@gmail.com>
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
it gets, and nothing locks that state between the server handle, the
client handle and the INIT_DRIVER work.

Patch 1 adds a mutex around the modem's address and the handshake
flags. Patch 2 ignores a BYE for any node other than the modem's once
the modem's QMI service has been seen. Patch 3 keeps an INIT_DRIVER
response that raced with the modem's BYE from marking a new modem
instance ready. Patch 4 also records the modem's node from its
requests, so a BYE before the modem's service has been seen is
handled too. Patch 5 fixes a use-after-free in ipa_qmi_teardown(),
where init_driver_work can be queued again after it has been
cancelled.

Patch 5 is older than the rest of the series and doesn't depend on it;
the Sashiko review of v2 found it in the same code. I've kept it here
so the ipa_qmi.c fixes go in together, but it applies on its own if
you'd rather take it separately.

All five are build-tested only (arm64 with W=1); I have no IPA
hardware.

One case this doesn't cover: a BYE from a modem instance that has gone
away, if it is handled after the next instance's NEW_SERVER, still
resets the new instance's state, and after patch 3 it also discards
that instance's INIT_DRIVER response. The BYE arrives on the server
handle and the NEW_SERVER on the client handle, on different sockets
and workers, and the BYE carries only the node, which stays the same
across a modem restart, so the driver can't tell the two apart.
Handling the reset from the client handle's DEL_SERVER instead would
order it against NEW_SERVER; I'd rather check that with you before
reworking it that way.

v3:
- New patch 1: a mutex covering modem_sq and the handshake flags; the
  INIT_DRIVER work sends to a copy of modem_sq taken under it (Sashiko
  review). This replaces v2's smp_store_release()/smp_load_acquire() on
  sq_family.
- Patch 2 (v2 patch 2) now comes first among the BYE fixes and compares
  against modem_sq.sq_node under the mutex; its comment above
  ipa_server_bye() is fixed
- New patch 3: count the modem's BYEs, so the INIT_DRIVER work drops a
  response that a BYE overtook while it waited
- Patch 4 (v2 patch 1): record the modem's node from its
  INDICATION_REGISTER and DRIVER_INIT_COMPLETE requests too, not only
  from its QMI service, so the modem's own early BYE is no longer
  dropped (Sashiko review). A request sets the node only while none is
  known and only if it comes from a remote node. Renamed to match.
- New patch 5: use disable_work_sync() in ipa_qmi_teardown() (Sashiko
  review of v2, pre-existing bug)

v2: https://lore.kernel.org/r/20261209095540.13069-1-muralikrishna2444b@gmail.com
v1: https://lore.kernel.org/20261207034316.310232-1-muralikrishna2444b@gmail.com

Murali Krishna (5):
  net: ipa: protect the QMI handshake state with a mutex
  net: ipa: ignore BYE for nodes other than the modem's
  net: ipa: ignore a stale INIT_DRIVER response
  net: ipa: ignore BYE before the modem's node is known
  net: ipa: don't let init_driver_work run after QMI teardown

 drivers/net/ipa/ipa_qmi.c | 90 ++++++++++++++++++++++++++++++++++++---
 drivers/net/ipa/ipa_qmi.h | 13 ++++++
 2 files changed, 97 insertions(+), 6 deletions(-)


base-commit: a219d9ce3b857f5ee15fd9c410213d24e78a56e4
-- 
2.43.0

