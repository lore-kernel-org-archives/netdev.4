Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849007;
	b=zuABrFSSYl1AwLiRhgpwasQ79hXVo1BVs5SRFZkf2zgvtvujZ+YeZXD8GXL3OjQqJ+zx
	 PkCQNnzkqnu0A9mT8cRAD3snrsy0GFpz6fJLjYAIZTgQY7tQsEIIVhipiqz8VSEPsiPoH
	 WEZlMiFps+qYcZam1dlhEiCdXdK62UwRqzhrMOrGVVwr9VHL7JF32dC1M6zjx/Ymj53Xj
	 ohFacrN09Bpe927VHIvXPgOzP+7Q2oOSLRCY0dimDrdaI+J/OSWGn2fdoMiXd/33Kxo55
	 PFeFXK/PZrEUvFqUIWkrYxKz3U5ihgs+bnByN6Kab39PT6JyxKzgwNQKLv8hNX7xbXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849007;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer;
	bh=rRlY+4gwHHueg+lF/+bBOjRMj2R++t3aSgNqKm1H23E=;
	b=vsTRKQEtmwRaZ71oE97Z8xuBFeO/+CJ6iaDM4ZyK+yBjnL2XMFkOUBmgeB8gjgSxfcvh
	 H8PkNeLKTvjPuwgJKywPDJwjvBTn9EDbVZqkGSFW/agHfDWUM88zULCDwOTuyQjVOINz5
	 ZPqUHFbzHiSbivu8jBb3o//J+SgNPHqNVFINNmACmW/cp6Gle5GXhpoeWmbN4nNp032EA
	 ml/bKK3hAt+gVQs4lToUGfAuEohgyMb7F5dR/bU9wPy2mjAdpHAf6P3+wEPekp2v0SP4v
	 jLVGkN+Vc5gOEXp8fgqeziwk0VaxujQAkhh8KJaUgn2ogN+bklZPyhFBwG4i5gcz1qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jg9mX8p5;
	arc=none smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 866A7606A329
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 20:43:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 866A7606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jg9mX8p5
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b4c2da74c0so8746337b3.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 12:43:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849006; x=1797453806; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rRlY+4gwHHueg+lF/+bBOjRMj2R++t3aSgNqKm1H23E=;
        b=Jg9mX8p5d35SGPyjdyXLMtzBHL5GH0pFJ4Cvx/5I2dZws2lx6RvQU+pKrCvgHc7CXK
         Ir1haX4bqooBY+dfu4N99FNPC9x0hyYnq2juwvG//88zNASNcG/bTVmMUYnuC4brCTNk
         6cX4y5wmIN+wIiOWDI/GXPwhwRsNyomp+A0qEVz/uu0oqEMvj2OST1KldnU/EE6TTqf/
         oM2ccpTY0Rw9Ufuzkw3pEU7/vYNXTcnMa8L480CYUUc5ceOXxUBuBCeINzunGS2Z9VG4
         dmcNP1vE0DWCEXgoMdrkZ05HtCQ2Y768lQiiqGBOLD1o+zIJqRdLBHmAb1T7icNg/Aga
         zJAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849006; x=1797453806;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rRlY+4gwHHueg+lF/+bBOjRMj2R++t3aSgNqKm1H23E=;
        b=P2OAXsvVwsjHsPh1gANYkSWBo+/Bgx7GpKpIDg0HlvzjjN1KU1nXePTaG1Fcc3/xaF
         BS7ksxW6UEo7zPI9g4XgeUEt9XlyHuPlkTA6qgvJMqs+1GPyb/jMjNQTpSOo3DKctfNj
         1OsRIvFkZbmKioB2HvTi+QhIAUSOBNpnWOgvb1dA49wHgjEyAJdwWlO+/Nx8uEcbT6qh
         BqDr5kNeXjRVletYVO8CR9wCSve4iXZZXsZvTQcl5/57VNGFrA+Uj+m0Xe119+MD9q9I
         ZlYReAnoMAUccKVNVVm1IlfV86IazIfpkuqo8nlarvAkBN9J8t6OHTYrC9dzZ8btbu8G
         OssA==
X-Forwarded-Encrypted: i=1; AL+hErGoqdc7DScLoTcGrPuANsgW+gyMabWNvgVUZzGgOqy7F3ISrvIE4zJnYT/NZPgbj4UcZZpW2mk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9J/wYqnNmHJLTmV50s1ECM6vtbTPbr4yJa2jn3/r9uB4GvnOF+
	8DOf1W9LGVtVGDLS5F/mOWLZgrcmkvl77nxBOs0UtbpIRV1eg76ly9hL
X-Gm-Gg: AZFdTZc34O9NAvGm4IXTKbP1jPu0TH1yIFiSJWQU8lQ6+L01xkOOSnmYye1pvgeKyLQ
	07Va0sFgIFUUvuxyAxWE2MI91VkexCEzQsYiYoqPF3zFls0fYrKvG4M9UN1Oma0pBp9U1JKuaYE
	CWkMFs5QwML9LuFXVd4qiLDzBRRIzeXe79AZRgZANGismDGV5L0GyovcIQoonVvuV2HFgQCJsa8
	JkPaDh8eoeBysv1IbgU08YN7MTbpzfUcUocgKY6uWFd5qu1JznyNfAXiPndtrU/Xm4hFnNcTI/2
	yYrQOPU5+e28KE5jhZT2N7fOi5WFxzUX5xGF2ieGIAHE4q3Wrf0Pw/r5BO9RhvYYJ7xjHssgOWF
	kq4WaFJRfr2gx+oWfA0Hk5kTds9JdjnF4sKCPCha51XStHVoMMQQN8yPqjDiigUTvdoc2wU9XTA
	tvzLRxeSggutA0co4+/pBXkMIXqRPU7QD+VxejzhH5ZqxeWjsA2vhFJluJi8HSG52SorXf+8W1m
	/FRgsM7dAiiezMvlfpTzcx/H4/EsPePRnQl9EcaFNDtFF5oOlpMoxKfdgItIex6gVrwW5Kn4F2l
	ou1zwRMve+fOsmXxhrKVi3/7iQ==
X-Received: by 2002:a05:690e:11c7:b0:67d:b66f:dc96 with SMTP id 956f58d0204a3-6802db5e957mr1455031d50.118.1796849006586;
        Wed, 09 Dec 2026 12:43:26 -0800 (PST)
Received: from localhost ([2a03:2880:30ff:5::])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366dec83sm14945717b3.36.2026.12.09.12.43.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:43:26 -0800 (PST)
From: Daniel Zahka <daniel.zahka@gmail.com>
Subject: [PATCH net-next 0/4] eth: mpnic: default RSS context
Date: Wed, 09 Dec 2026 12:43:17 -0800
Message-Id: <20261209-mpnic-rss-v1-0-76f5baa71327@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAGW9GWsC/x3MMQqAMAxA0atIZgNtRSteRRxKjZrBKI2IIL27x
 fHB57+glJgUhuqFRDcrH1Jg6wriFmQl5LkYnHGdtc7gfgpHTKpIJvbeN20w/QylPxMt/PyvEYQ
 uFHoumHL+AIBpDIFlAAAA
To: Alexander Duyck <alexanderduyck@fb.com>, 
 Jakub Kicinski <kuba@kernel.org>, kernel-team@meta.com, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Paolo Abeni <pabeni@redhat.com>, 
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
 Jesper Dangaard Brouer <hawk@kernel.org>, 
 John Fastabend <john.fastabend@gmail.com>, 
 Stanislav Fomichev <sdf@fomichev.me>, 
 Dimitri Daskalakis <dimitri.daskalakis1@gmail.com>, 
 Mohsin Bashir <mohsin.bashr@gmail.com>, Eric Dumazet <edumazet@kernel.org>
Cc: linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
 bpf@vger.kernel.org, Dimitri Daskalakis <daskald@meta.com>, 
 Mohsin Bashir <hmohsin@meta.com>
X-Mailer: b4 0.13.0

This series hashes received frames over the active Rx queues with a
default RSS context. Until now the device delivered everything to Rx
queue 0.

The RSS parameters for a received frame are computed by the device's Rx
action metadata pipeline. A baseline set of actions is applied to all
frames, and then select actions can be overwritten as a result of TCAM
or table lookups with configurable priority. The device can store 64
426b RSS keys, and a flat 2^14 entry indirection table. The action setup
used to implement default RSS is to have key id 0, and indir offset 0
and current size be applied to the default action set. Then the mask of
hash fields is selected by a higher priority table lookup keyed by the
packet type.

The raw 32b hash and 4b packet type are included in Rx completion
fields, which are used to set skb hash fields if NETIF_F_RXHASH is
active.

Lastly, ethtool support for configuring the default RSS key, indirection
table, and per flow hash fields is provided.

Signed-off-by: Daniel Zahka <daniel.zahka@gmail.com>
---
Daniel Zahka (1):
      eth: mpnic: support configuring the RSS key and indirection table

Dimitri Daskalakis (3):
      eth: mpnic: hash received frames over the Rx queues
      eth: mpnic: report per-skb Rx hashes
      eth: mpnic: support configuring the RSS hash fields

 drivers/net/ethernet/meta/mpnic/Makefile        |   1 +
 drivers/net/ethernet/meta/mpnic/mpnic_csr.h     | 102 +++++++++++++++
 drivers/net/ethernet/meta/mpnic/mpnic_ethtool.c | 167 ++++++++++++++++++++++++
 drivers/net/ethernet/meta/mpnic/mpnic_init.c    |   7 +
 drivers/net/ethernet/meta/mpnic/mpnic_netdev.c  |   6 +
 drivers/net/ethernet/meta/mpnic/mpnic_netdev.h  |  10 ++
 drivers/net/ethernet/meta/mpnic/mpnic_rpc.c     | 147 +++++++++++++++++++++
 drivers/net/ethernet/meta/mpnic/mpnic_rpc.h     |  16 +++
 drivers/net/ethernet/meta/mpnic/mpnic_txrx.c    |  16 +++
 9 files changed, 472 insertions(+)
---
base-commit: c6178d99575e0f97246ac255c7b086393bb6af90
change-id: 20261120-mpnic-rss-e0c87735a08d

Best regards,
-- 
Daniel Zahka <daniel.zahka@gmail.com>

