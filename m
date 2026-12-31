Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798746853;
	b=lrD4okGD1Sb3I/qN9rwzv7Gm+7wCyAgkCGkutudcSkW/SMsfB1NwKZUZiLARt9DVAG+/
	 SCE2KZqlDPM8jMKZMcnpFZGH3KNp3WmvZVg0x4ua5n+aVcEZFod7d+7iDLa4M3QMym8VS
	 4BV3Nn02YdbGzry9g38l3F73M+Jc+OG2bYCiedArklOBea6UtNyu8mbqpFgCryE8I5tsG
	 N8Z1qT9ktG0uKnJcSSTVtvdyMlmG7+PWgo99gpXjVdxo43+AKY7U1OPPq4js9ycgg4Jio
	 km/r1WjuvXPJRwDAE07KZBB5FZ8kUaBBptprZH00te5Pwb7UZjA/XjBLr/a8fEJIRGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798746853;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=zcRJsl9NhB7HXPkNe2nBjprWyGAiHXlgQTcfxq0D6z0=;
	b=Mg02cLUTukduh8Zk+lN8y69l/WY3zXXzVAv0YheNJx1psjhK2WaGuQpit6xqf5dzp9qK
	 YRLazBtUSCHeUW3HOMv6U08ISdDhivFfg2rW3sDX2qkufMpsZfRrr6yrDt9taG7EV7vM7
	 dyTmrlFPvAuuEFWee4gEG6ekRcdBdT9XVUN1GDwgO0tm0sGLksDkhjUCxyOhYbS05KhTQ
	 vJPn61zFfA8ksEogiCDPsvIaoEYMNPuvnDK9Qu/9qq2qYHPMmlSJK2YmZlpXiApgjJ2Rc
	 31UA2x5EKvbd7cPpnHjNjYyii/hHuDfPYMOCAN6sZIvV86J8HqJgZ3xpT36UXRD5acQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kpbk2rhY;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E68D1606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 19:54:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E68D1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kpbk2rhY
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4efdb556955so4255865f8f.3
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 11:54:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798746851; x=1799351651; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zcRJsl9NhB7HXPkNe2nBjprWyGAiHXlgQTcfxq0D6z0=;
        b=Kpbk2rhYHnx6RTOX5Qx8HGV/SjIw1fqwM/WCUflU9LLvWrjTqy7ZtxluxAwWPjYfkY
         qMfainkmqEjvhqOXWmvYXMWukX4TU70+/Ns/cAsGHOLUh+oCM8u7tkCDVDrCyuL22gw2
         OtH8+XhgxeJugbtJZkkW5M9XorJbmESDUgAxOynjXxGoqYebeat7BlgcnCoGjvX3bUvv
         naZVgFOl2klne8PnClxPePLf9alFqO6f93XYKf/OCVZGUPKfKlOlwpBG6Rvxgw4aNOCZ
         MYkDKGXt4Q+b19UkgT29be9Ee5QXvukzQZBQoKCvHCHnlI8MqPLDZEckbawUuhl4767+
         Kxmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798746851; x=1799351651;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zcRJsl9NhB7HXPkNe2nBjprWyGAiHXlgQTcfxq0D6z0=;
        b=yoULJwOX2GuAGWfEQvTaqyWJkwt7qvn/EqCdstsp7Jr+/oHOCPVrVOnM+dibjSI2B+
         p6IplF416boEK+kNWEY1G03B+QMLQNLyFCj5dLoXX4iyqjB0JF6nKL8n7Lpu936T4+5k
         j1ulROhEJKWMNh2JMCAxHtt98JtNTLnfiWkRk1kL+MWnJog0kb3wr1kwgTNKex5gEOwt
         owcdCi2pNjCG9IxCum4RQQHmb5CVaNvKpchQDsU64FAo9Kssqq4aGLfViVpDEY3pnAhZ
         kaFE9p+zEFKx9WoJibssAFDmn1FtXy5I1ZU33blqSWKLwS5aNJihUIilLxNFkAGReAIC
         c/lg==
X-Forwarded-Encrypted: i=1; AL+hErGgGUZ3MxsdfRuStUEm82exQgeG70v3GcEUNaxhOcol33mFurt4PgOFI/RWpn2a/PdD33EdM7M=@vger.kernel.org
X-Gm-Message-State: AB4q+uErwPLNDUh9YOeCRrFczYdpWgO81ad7cUWUR16RKJeWok1MouB7
	c+TyY3oituqvvV91EtGTZ4ix2nNSdzCLPYqTmm9A2p6WdiRn63MoSWBO
X-Gm-Gg: AZFdTZdTTT15t9tHaviK+zmwAV2cFpvO5d2wujYZHSmAPVOXrkiywBfHDJftts+ZPAA
	VSf3cRKHSffXJaSdXp0JiLkSzMtJ5mycjS/ZoiTkZs1ltJnYi+N4mJASPMIZ4yM1b1PrmDLXmMc
	rsboKrNjlCGR2Q3MzrDbPU4DskU5NlfLPesUiOWKNr8JcE8pJvD9GGOBWQ7ZaGvFgfHQwOD0bC/
	2RDvWGU1HVhiCoKW0E5LIHfhU5D/hJsyDUe1NLGUFuDwBFmtMR7YWO/pDH8Yjt5UKP9AwJnLKTE
	pAhMdxG64c41zjHCkXShB/Fm420VhCDaS4bYckZnOlaAw39OTQNQterkVewRLYzKebrjzMppcAE
	b4AfvnEKYo5+M9hCZVIEIVziUxOLZs5BjeusjohfP/zifvZl9Fh6/k55p97sDpOVa3hhVnwVLzJ
	+WPWfWTk6WreJ42c0DGu/KOmHrCuOvldcLBWkpIRYzz5ctu/I5eiwBCVuTm/Th2Ccs3bi9KZgVU
	ZtjEREiBvcq7q9a3wspp/+9aH6EMaMfwAIDuoU1eUJu6xsfSiBLXKkNt2FXMlsnDEereIZ0ZzaO
	OaxG/1LR98iHay+pzqQf9cQ5MTlcxKHA4k8tVNi9B3ulVRKoNIPTcCXVtJb8oyUQDLVq8Vs=
X-Received: by 2002:a05:6000:2601:b0:4f1:440d:fb96 with SMTP id ffacd0b85a97d-4f1440dfc96mr41826466f8f.44.1798746851141;
        Thu, 31 Dec 2026 11:54:11 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f01653ea71sm62134010f8f.13.2026.12.31.11.54.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 11:54:10 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>
Cc: Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Andrew Melnychenko <andrew@daynix.com>,
	netdev@vger.kernel.org,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org,
	Dust Li <dust.li@linux.alibaba.com>
Subject: [PATCH net v3 0/3] virtio_net: fix XDP send queue selection
Date: Thu, 31 Dec 2026 22:51:51 +0300
Message-ID: <20261231195354.463712-1-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes for XDP using the wrong send queues.

Patch 1 makes changing the number of queues work for devices that offer
VIRTIO_NET_F_RSS but not VIRTIO_NET_F_MQ, instead of silently doing
nothing. Patch 2 gives the XDP queues back on suspend. Patch 3 fixes an
out of bounds access when there are not enough queues for XDP. It relies
on xdp_queue_pairs being right, so patches 1 and 2 should be backported
with it.

Changes in v3:
- Patch 1: fix the root cause in virtnet_set_queues(), so that ethtool -L
  works as well
- Patch 2: new
- Patch 3: no code change
v2: https://lore.kernel.org/netdev/20261229175058.577998-1-omermetekaya0@gmail.com/
v1: https://lore.kernel.org/netdev/20261228145343.299794-1-omermetekaya0@gmail.com/

  virtio_net: set the number of queues without VIRTIO_NET_F_MQ
  virtio_net: release the XDP queues on suspend
  virtio_net: fix out-of-bounds send queue index for XDP

