Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796763323;
	b=2eo/tXh+b7hIn9mLqCwMutgh/wTV/+RVpvMw19YbK4DxmMs1rqJXGVRfjzsXOYHPFKJ4
	 /DJUsUx5u/WZrsHGl5tOEQazLXFRTULtpTPd0+K6h1GlRxAhojfEUPgqDxE61tIkAatL3
	 n6uuEWMNsTiuWmb2a6hxxc/YLp0/ldf0cvhxU7qCMrgHgmP93imLs2biOZrMncKrNQ2CA
	 i49P7pLIht2BbiBP3xRHL+/RNZkkmc9G3Pe3AD77JaCn+oBHHdWo7kaKg0bW8DSxSz1n4
	 iz/SxEyZv1xdMmuaEQgL8UEVE4q79LEzk2MR2Zrc327oiTo/qCHEGqVLjfD+YVesh2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796763323;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=9lUKlK7E6eVdhuYZujx2rXiLNIijxU4SIxHJyT5m5QU=;
	b=aneCT6NoJ1s6GEDKWt8pWWG7VD14ngdpBG+Un4QHscg9Ezn3A4VEbZu31YiArOgkzYZe
	 ia7PAJwONGqJKwWQApeKvAAwOYKRg6aCr19LvCBgDIrHQB1ltDOsyPnAsgupNBXA1099k
	 fErcxn9KzgO/x7gPYGLhlv8N/3DQA9GrgN2a6vDXBNHIsLzlg8339FMtqJUQoHQVs1Bst
	 uh98g8ucR7M0I/zcjcUENgVwaA/+7yx1+0IShhPCUPru9i410/v7AZKTtqo2NSonbzirF
	 8wvQu/ji76ZEheP9pKV4axDaWpF/c6jg2QPkRm74FxVhmd9zyXfSBRE+6nhXBo6ueQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TSDs31ba;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5EC7606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 20:55:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5EC7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TSDs31ba
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f04fab527eso2334895ad.0
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 12:55:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796763322; x=1797368122; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9lUKlK7E6eVdhuYZujx2rXiLNIijxU4SIxHJyT5m5QU=;
        b=TSDs31badLczyXRtwa9nCLifX/7e26lbvK7HBRNNntQTMEfi871NrqaaoRsN16Lq++
         UeYzICFBD8I/3yN4B5/4LUXq/Kj1JQSyFqGNU7UylHJFBIpfnEJMcfWa2tx5xg68Xbxn
         lgOkbcpQQarvvcO0g3WWEWrhVtTyMW1og4L1ov9kvQfAtKGmRoBkYj1k67upTMdTwBul
         8IN7ypDy/lU5IndykbUWOufnJTkJ5NbpRcm4eFdNahbq7u393rlf5NVZTpPBCr5nlniL
         BYmWe/PXdxgF0RXfywkZJYYo1q9r+0uZZ4W+4xv2tKIa/gfKkgjTOPmISxl6EtiW5YX7
         C2yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796763322; x=1797368122;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9lUKlK7E6eVdhuYZujx2rXiLNIijxU4SIxHJyT5m5QU=;
        b=NY1t3bThgq5psCM7CbJQWfXw478HvWCm/K2QjgBGSPbFTrRcb7ve2I1a9wj9TWus7V
         fBoK3La1oTVr92eB1rnMfIQxBfgFRNK5ilnfUNJ8WH0qWV93uB3e7M3ilvxHE+OXRl0T
         V5t6f6ZxpQidHadenlHmMMztmknJ4ouglLQMW8xPcNI9xUwlNWqGUJ9dZNyCbotFlSQJ
         mHKdp93kngOkDOSnSG1IL8ixWK4hSqrYGqj8/VQ1tKlWfmE4/WDG7BdZgZbJyWghD1vo
         vvhfonO4ffN/0BuTTRm3ArxNlmqBL/TQLgbi6+puVMBEV+5mAT5RyMD4/H7guxAb680S
         byTw==
X-Gm-Message-State: AB4q+uGxY8EIx8bIHrSDFUO0FzntFXcgT9p4C77jnPZq7Kc00gl2NKRB
	xy4QoGrZsavqMNkSmnWv+hkDri/klrVBInUqVwJGert+CX/nDfwd3L76
X-Gm-Gg: AZFdTZfxVRNUAe41gvTVQIwHucelaN0FFshpvMnqBN5vlyzAXjPG87X2JN0p/leJRbG
	guEZjVH9r4b57b2fUuTwZsAzM2Gqqugjbu+CrSwBbk7E1jmr4Lbc6GK5C5DtzPh2m50x+KSOXCf
	6RFvzMEce2gHEW1RECAGmf+VOXeRz7WajupjSOVUpGPfQ2IJyTmlRsLSRuHgyCKDuv8Ba1Wy64B
	3iUFzvSZ4TxbBOkJSNkDLASDc0rNrfcQeDmi+ZKVTU54XDcF+ZO6ie68LuYiAHeXmXcu3JGEZz1
	ODRQuSfz0h8fEtF6J8zLlLYqCBmkk2WN+yQk8JXXuc6qHgsPVUO0fWxA3RUB2Uc8F6b8YLcqTl8
	lJ2Mtb9U5bE056ymeXnbr2O0fYDl1antpq10n5TFeIXYHO5BpEXuMfNdh/RROH8BdZveqwW12b+
	TkXJ60tvUvQuPpxuxMH8V2izx2V/bBdRgiKEojiZiX/l/lZFn98hIEAFs53qJWY4dJdOJzYtDUT
	RBi9EUENOVR2h0SDrcsVIXJtXTmJkOPXb4Vhw6JwZOi2bwe8EVnhXBzV6cZmhdDfM1c7ZRFTdwH
	FmqXc9jYIyQxahE6Pn7FwRu2okf82DX7XMIWCrqlIbQSVskXhoZmy14=
X-Received: by 2002:a17:903:acc:b0:2f0:2a4b:8f82 with SMTP id d9443c01a7336-2f42c42ad19mr5029205ad.32.1796763322163;
        Tue, 08 Dec 2026 12:55:22 -0800 (PST)
Received: from localhost ([2a03:2880:7ff:2::])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c4e59sm2044835ad.30.2026.12.08.12.55.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 12:55:21 -0800 (PST)
From: Dimitri Daskalakis <dimitri.daskalakis1@gmail.com>
To: "David S. Miller" <davem@davemloft.net>
Cc: netdev@vger.kernel.org,
	Alexander Duyck <alexanderduyck@fb.com>,
	Jakub Kicinski <kuba@kernel.org>,
	kernel-team@meta.com,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Bobby Eshleman <bobbyeshleman@meta.com>,
	Mina Almasry <almasrymina@google.com>,
	Dimitri Daskalakis <daskald@meta.com>,
	Dimitri Daskalakis <dimitri.daskalakis1@gmail.com>
Subject: [PATCH net RESEND 0/4] eth: fbnic: queue stop fixes
Date: Tue,  8 Dec 2026 12:55:16 -0800
Message-ID: <20261208205520.309882-1-dimitri.daskalakis1@gmail.com>
X-Mailer: git-send-email 2.52.1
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

From: Dimitri Daskalakis <daskald@meta.com>

AI uncovered some pre-existing issues with fbnic's queue stop handling.
If the idle wait fails in fbnic_queue_stop(), queues can be reset with
in-flight DMAs and completions. fbnic_queue_stop() did not wait for in-flight
xmits to complete before tearing down queues. And fbnic_wait_queue_idle()
waited on the wrong idle bits for Tx queues.

Patches 1 and 3 were verified on HW, and patch 4 was verified in QEMU.

The original series seems to have fallen off the review queue. The status
in Patchwork was 'New', but it was archived.
Link: https://lore.kernel.org/all/20261121033215.1020506-1-dimitri.daskalakis1@gmail.com/

I added Simon's Reviewed-by tags, but no other changes.

Dimitri Daskalakis (4):
  eth: fbnic: restart queues in place when fbnic_queue_stop() fails
  net: add netif_disable_subqueue()
  eth: fbnic: wait for in-flight xmit in fbnic_queue_stop()
  eth: fbnic: wait for both TWQs of a Tx queue to go idle

 drivers/net/ethernet/meta/fbnic/fbnic_txrx.c | 84 ++++++++++++++++----
 include/linux/netdevice.h                    | 36 ++++++---
 2 files changed, 91 insertions(+), 29 deletions(-)

-- 
2.52.1

