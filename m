Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798566679;
	b=JRs6F9rjYYh/n86T5TfVnlsAPlAi7PG2/7vZ7SL3rLmLcQjEHcPBSm/MJWWfjQPm6u+A
	 Ky2pF+ONZehJcmu3itZoDM58kpQAx9SV7gObfEApRah4aAKqD0Npryt/rbtXoR8ocK3yq
	 oaCpAvsNSYsfF3e0+qoubDInvcAMGMCeGzrDkimIZf9atDWyC/89OhPaF1qh621na+Oww
	 LZTQpA8NbfWPAt151eyuo36+bPrcX6ukGlNbp2zHL9KOOf6odKMIlMx+isiebn0xOR3Ap
	 j49ZAdx46Hwxz0CfenYY8TtZCWbAXEJihvUY0tzFmbkbCSsUTMUPRNPjB8+W39PW2+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798566679;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=vCnesE0I8bXZii2cEj2q3ty99vZ2vC8VSkxxpJwah3k=;
	b=0dns1kEw/1eEwCpOrmHKtsM67uxkBBcvM1HOTerhPgYLqa6hyzY0/euT2Vwb7h2BKM3w
	 u5p7Dm34MsM3nWBPLX460kxoxlItPl+v+MlBorvHQjZmi2e3VNagcxkp1JSDDlRHJEWY0
	 c8AceetpjdfJFf3pU3omUMrJvTfrg4zUELnGjzbyu0JTt7aUD6FMDTjSohe/BPIAneNcv
	 wLuV06lJdlVZPaGdyScBaYt6guyNbETEpgLb2AOOaTlCaeyrdSL9fZLTFaqTVqZ5GzYkU
	 zfIVDsnxS+mgZXmVwTXjXaMv9sM9AxkGCz9nai5YasArz5vlPUiJyb+8uUrJ1dp5y7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jh3Z5b5U;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCA6B606A335
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 17:51:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCA6B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jh3Z5b5U
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so44012315e9.0
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 09:51:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798566677; x=1799171477; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vCnesE0I8bXZii2cEj2q3ty99vZ2vC8VSkxxpJwah3k=;
        b=jh3Z5b5Urc0BTuINhCJTNQ2go5CNVn1Lx9Oe+DU2PzPYsIFGErJUbq0jeAmomPsWlo
         W5/5vl8SPBFooGQbQ7pfwpPgWZgFuvkWTDxVkJIivDOcq5Fa4ND4z1h/r4sE0dRZPBsT
         Q/Iv6jbjN/cYza+t/YFb+/H1Z3ZiPR35CU/95w800lmEmfXSn31XgbqUtGnGJV4Hn8+n
         g6F7NULlcerApRqlbn0A1kyPeEgxni75rPQgQEGq5xAGup/GVmfQu6mbmBJf5xcMybsA
         rr6rinUjBy9XfLdCPtNwycCCSKkdtOGG5wpQvE/NGHLDIRYGHJ8s0aK+Q6Jm62A9gFYS
         lhVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798566677; x=1799171477;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vCnesE0I8bXZii2cEj2q3ty99vZ2vC8VSkxxpJwah3k=;
        b=raPTfAv9+9nyE9Q4VjnmAU6gwUgX7zouPo11IEgiTTehphFaMaRRD9SyQnJF8hKrMI
         Bdy2UlOdT6mWNEvmYQw93jbFnmz9DAUM/jQRW6fhDYSO99HdbtYfshVVLY9gSu4PWzec
         KZ7srwO/UXe3vWrtbHdkxjAos+bDODSlZwyE1M5Af3Re4IU0hI852H3oF+ezJmFcgKpL
         xY4vOe9unS3+kdyGfc1121JfB2+9o3Nrb9FgA62jJx3mEhEg7ZNSUpeW5/QcXmpGB2ot
         u9YLfiauc8EMFVSOCrjeSNKOechG75mYqG2sUfahJoqjuDq8RI5p9we2XNg0zDZG5Wf6
         567A==
X-Forwarded-Encrypted: i=1; AL+hErErSdZkemkGMkBlxyHkOJo0j1BSDHMbV1lkRw+znePzJCG2I5QEnIyzvaSgrUAQISV6iNjLelY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmeuNGCcWeKvyE2rCxtoee4ej1/lYSHkIblgBk6K/8TEkdC2IS
	+fYsjilJRIvzYAV1gY+8oBR6g2Q6fB3BcIUmcqB1LK13mJyO+Mv48EZ3
X-Gm-Gg: AZFdTZd1TP5FG0wWWOecQKAxbueY5VCj0Pexerus4eJlWUTVStYa8BE3r79M3oNPIJ6
	i38D8k0fUgnFvQWldNpLS2eUTVAZ0m/OyDmW2zTWW1i8zM0o/zuJAHRj4r6DRzAeKrSHqlKQsTC
	rrpMygGE+RlgYDZ8rBtFndKPu728IWuX5gT3LLU3uFWOCa7VQGhiGqKpRCMRcs31TXsF+p3e3+o
	TCSQuBGvREPeD8ShYtA9IetKBUa5mlO2ox+md4s445IYmeG4KGn1JiIHSS0CyWXhEyskPEF+ugl
	0L7o0a184c+uqaK6vcKiGOAUEA969XikzYdEN5UuZ2Q/+7qQ07nWXH/NI5seOx+WoTAevpGV0IZ
	mZ7EoOQJY1TEjusJEAGEn8QccQBNc1ZoRpbBb6J9lWFfHfoSgEvjlBkZ0ISMibRV42lpqPEynI6
	J2ME9xA3mavhXofz8OlPPAyJD5eqK49HN+qRCf3j8BnX0TFme6RqiA0MNIjIy/cFJFZphJ+y7gU
	kQfYLqBtTtON8c3E05p4D4keJr5UjjrGXVmLRcRb4BEQTk2POsWhVhXv8IXnBBzPtERI79Qrs9y
	rTM/UjvGBt1ZKurNPbjIulUf5iMMdu8Qz0Co9tdLpk4Pqw3omXqcSoFlHoXDlQuoKiGC6g==
X-Received: by 2002:a05:600c:4151:b0:4bd:cd1e:1ab0 with SMTP id 5b1f17b1804b1-4bdcf89aebfmr273219125e9.14.1798566676986;
        Tue, 29 Dec 2026 09:51:16 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f16cdb738dsm13267393f8f.22.2026.12.29.09.51.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 09:51:16 -0800 (PST)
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
Subject: [PATCH net v2 0/2] virtio_net: fix XDP send queue selection
Date: Tue, 29 Dec 2026 20:47:52 +0300
Message-ID: <20261229175058.577998-1-omermetekaya0@gmail.com>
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

Patch 1 stops virtio_net from counting dedicated XDP queues on devices
that offer VIRTIO_NET_F_RSS without VIRTIO_NET_F_MQ, where queues cannot
be added. Patch 2 is the v1 fix, which depends on that count being right.

Changes in v2:
- New patch 1, for the RSS without MQ case (Jiaming Fan)

  virtio_net: do not count XDP queues without VIRTIO_NET_F_MQ
  virtio_net: fix out-of-bounds send queue index for XDP

