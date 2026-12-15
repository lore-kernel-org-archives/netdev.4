Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333669;
	b=y9U05bDSYucK0ToQkiQlwZAzrnVW6/2kKGVnwtVAcdLkILbD94Ryeq9MrJIF01KHdFeR
	 cw6mu7GLTcvUqxPI0kvo0HkHUOuTtYu0OHGGoqmnzPZppVxKDluIlOvCMKrJgM4T9LJhN
	 WrvrROGcSsaMzYFN96+pjL2zfbzSw0L8Koz1WbLNytJlLTNi38XQON71vNQ5hy9dX0oji
	 nyZkE1U9dkuqfzEDC7TYq/pIxgv9OY2MOm0jH1nGLURYyv7dBbYLmnMmM+4a2M48kEGQU
	 CR9iR6tPWi2s68uT1t/1lmYv2hY+YxfEyafZbFB7YlUG2TYfqSBrR2W9htrNOcOMgYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333669;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer;
	bh=LdTUcNcmycl2h0wV1F7OLK2QsfL6CQHpOlvBGdmT2yA=;
	b=fKvqUHK89RUoe+6ZEMSaravjwW90FeWDgYCeZzoEZN7WLKOnEV9/0uOOu57cRcAenoJj
	 5qczs83YUuBIGLoIfOlPJO0GuSXldSYhdaK/ZFB6md1yjoAu40VyEvdT2ZnyN0RnF+++R
	 U2dS//RzZ1ChrxOGDuYuK+yMVjoV/Q10gaz+t07Trot7Mwm/iGXFZAxGI6qQSJ12WXYTm
	 ISWdWSH/rj+2qn6vHqw2kbZuiiOh7vTkG/R0y74rTpuRS6LT81RvWUw8zyB4UmWXoQvLc
	 CjhHhjCb2IRnLl3bBnNry/G05s2JUwUdsEJ5dvaqvy+WZiUUsqPBrzoyk90jMCSPb9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ispbBFKs;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DC09606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 11:21:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DC09606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ispbBFKs
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-94c93485068so46744785a.2
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 03:21:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797333667; x=1797938467; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LdTUcNcmycl2h0wV1F7OLK2QsfL6CQHpOlvBGdmT2yA=;
        b=ispbBFKsjrDw91XA7NM9Nlj8zwl/NERwWSwoRfDRN3oAtD9YuDpg4gcLZL3unbVSFX
         pOwYIJY89H8jguCS1IDCMofHdopsNZIVGnWxnvXvGzMWqLhyc9BU5wZFg+xML3IimDBA
         EAzZn3HUvw8lDX1qMwecRxFDoI8vrv1VODXueSsdGXe+F3wtgqpuWyNEnct28QplAoep
         e78TGk3yFG1ZB2iENVE+edQOaEb/BoEBwF0e/o0oFENDXtoVbFfVH/O6danZ8p8PKqNE
         8YbUaN0AMYFyzgNMXZexDO96Gf/2Z8hIzS+c879VGHjX1l1RxknGZeuRbJjrzAw3CDqQ
         WLxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797333667; x=1797938467;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LdTUcNcmycl2h0wV1F7OLK2QsfL6CQHpOlvBGdmT2yA=;
        b=DbvajDA9QMvlZze2wnYLyVcx9EmlvRVZ4iXwsDmAPLh66oS8/TwBvc4UTiVo19Uc3n
         wPHXmcQ3+GLSslqc4Nsqf05G+cb3SQjkuAPy8lOesHWQJ8uFlxkDi0hTSrZrl58WMpTo
         rgZmNBsD27BzgXMQA2sH8tFqauqdl7iaQ0EO0BA4LK2mkqQiderwjIbbbGao55XcxdBa
         XP1AoOafgHTo0fcPE/7up39GaizfSUYrSYaW650FFyBIpaE/J5zK0pXhg/ghoCp+MZIh
         TDeNdn7KlMdAz44N2pT7QRF9nFf/fVgKERQkLcQjGevCC2CtKGXLxImu2KgiPwqztPz/
         HyoQ==
X-Forwarded-Encrypted: i=1; AL+hErEs1rWowuW4eRX3AhISR/IAKlqtHpbMvDucVFbW2zXnE7kahc7AMDDAwF38+wrizKHVytlyIDw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmkdIPNRdwGY2SAl6J8PYnP1D2HcCh1lL0/FymSinnGNqKg0fa
	6SgT1hEEDyVA0nKaCCuiWXDXoRpzyoYBfOTKJ7+Tc+6a7+aiJUgqt+pq
X-Gm-Gg: AZFdTZfQRo1KibnGV5eiemv9OfzZri1YN9CA5LU/bqS2iozFCfy/UqUWg9AceMnxPGj
	KoPN++Cn4S8t8bFkZ+aJew7gONLdYiFcXoxtbTKSndsIn7y1jAM03SrtSluyDsgbVJghYMadlyW
	VlbCm8swryhRM5AKisiV9T/jioDObqbXLPCp7y0YnSIPheGbNKbLl5npRFnmX7lEYbC0HoX96D1
	q/AdWH5FSW+mZ7YNYXgMt4ODGPfEi3hEt+S//0Ak7b3sh1mWNMCeUXrmZoDRl9PKanhccZXnzN3
	fiVaRtB5SZzoUB/CsVjSS8aOJjlasht9VTbTtpcVFAY4RF9uprIJlkNvfXR0ktxzLQqekUcIYs1
	jIPQKZMGtG14B8skNpW2kayYikaepJqNbwT2QeZM4dL3NIhV95pvSjSdL8B8XIHWsFKglPHreCM
	MlgkC3Wi0HfhYFWxz/rAtvPVv3ZqUd5pwix839ht9LvTZzMHI4+evcXFe6PYmXzAvuZWP1P/QDE
	xc0iMNNEstKFronuLLTT9Xa6eM3V6XJW3gl5+Gt+l0XKc4xGnEUQkJQlGkZkWQPpXZKs1qCsx6T
	JudttyHdg2gYqUuijESl6jNrDM0QdGzZpkrOELmMVp3NASK8
X-Received: by 2002:a05:620a:7004:b0:949:bed0:b895 with SMTP id af79cd13be357-94b003a7b97mr1730387085a.72.1797333667164;
        Tue, 15 Dec 2026 03:21:07 -0800 (PST)
Received: from localhost ([2a03:2880:30ff:42::])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94cb2ef9a9bsm93823185a.18.2026.12.15.03.21.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:21:06 -0800 (PST)
From: Daniel Zahka <daniel.zahka@gmail.com>
Subject: [PATCH net-next v2 0/4] eth: mpnic: default RSS context
Date: Tue, 15 Dec 2026 03:20:59 -0800
Message-Id: <20261215-mpnic-rss-v2-0-3cf8fa0481f4@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAJsiIWsC/02NQQqDMBBFryKz7pQkorFdeY/iIo2jDjRREgkW8
 e4NWXX5eJ/3T4gUmCI8qxMCJY68+gzqVoFdjJ8JecwMSqhWSiXQbZ4thhiRhO20rhsjuhHyfgs
 08VFaL/C0o6djhyGbheO+hm85SbL40lPi8ddLEgXqdmrexmhZK93PzvDnblcHw3VdP+poLqGsA
 AAA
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
Changes in v2:
- eth: mpnic: report per-skb Rx hashes
  - report PKT_HASH_TYPE_L4 when the hash fields are a superset of the
    4-tuple, e.g. with the flow label added
- Link to v1: https://lore.kernel.org/r/20261209-mpnic-rss-v1-0-76f5baa71327@gmail.com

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
base-commit: 8bfefbc8a65696fc8ce2beb5b981bc3bfb298a7b
change-id: 20261120-mpnic-rss-e0c87735a08d

Best regards,
-- 
Daniel Zahka <daniel.zahka@gmail.com>

