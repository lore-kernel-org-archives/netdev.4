Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798732566;
	b=2V50pbZRICqNICOyznwmiOLWP84RxcaoD4MLgmzhmec9HdanhkM1ItXftNbMuTzoH4ja
	 HnrFZ5tDnCtJEg6JeJuc83MiXW0pvbaBgVqw6MeO2PGmmovyOnAcFmOZtRX8o+K5AsGFW
	 +XUTWjQNmzcRw6xhOumrcaKZkV5U+vqbpGl5rosejTK0KWFtpReLMO9BZT9Q8HLKYNBHt
	 fdxGddSqVhSU/3T3NWDFA9wnrluMlnvo7lMNZLXklJOlm03XAgowSZEXaURT1/I1UrBZp
	 RZYYa2raET0XCvEwzzSTTK9ID3UH5twE2mK8yvy/2tkUnFd438jzN0di50Zdg1zvAXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798732566;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Content-Type:Content-Transfer-Encoding:Mime-Version:Subject:
	 Message-Id:Date:Cc:To:X-Mailer;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=3LxzZntANAwszY6SS5YU0gOPET8/oJS7iSK3/Uz4J+Fp46Ng2KouXES08RLENYqacUDC
	 SA5Z9THFLdk6ntJTEDa06fpZQWPFE90Xq3Xap6jgVz36+nC6MP5hFTbPhTXSaIbl0x3mi
	 5jZmrsc0iLBms/XbKsIlNDR19jQh59DNkxjrTBH3WhMB3q8959yXlnTB4EtQPW5UZp6XI
	 B51CzpBj/3JX7Qu4ZTEFDPlevIcc56bW+7KLsEJftmhdJM4+YsJiikZM7Me63d+faES8o
	 QfeWpwQeGukcuNQ2doGOl5jbvra90O09aeb11ckEQmSsgSe3hUTHv7fE1YQF9+vJaxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bVnDwoHi;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63547606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 15:56:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63547606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bVnDwoHi
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso58592175e9.3
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 07:56:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798732565; x=1799337365; darn=vger.kernel.org;
        h=to:cc:date:message-id:subject:mime-version
         :content-transfer-encoding:content-type:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
        b=bVnDwoHin83wcin1+XZLoB2wn9Xe+hAdMgu0BZwhXqy2kUg4QRFuzDcJaM7K83vV20
         JP3QwXF9E1jyFAIV0mgd68hTo5fryqRSq/huQCrsbZOlgPCoM6QutKAAeubxtY3rtVgr
         x5rMf9KFcBdHQcalv9gRmnD+NS/kEinH5HedCmC8/MN7EaeIOcNsxPGf2mP9XH7lykov
         /Wolud6JyDiQ/a0BKDpWkRa9rsHEoM+PFuGG64X+OZfcal0ey2ef9ebwvntQpF0k62FC
         SpRvub2rK8V2oPou62gSQ8qA9xkvee+wP2Tr7ZFgLxWk+jxy2Xir7HIf6loM+Fk9i2pc
         rFQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798732565; x=1799337365;
        h=to:cc:date:message-id:subject:mime-version
         :content-transfer-encoding:content-type:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
        b=1PbpfuEqvX0Rv7h69JSFNaGgQ02iOtkV6BxEfvD99qfMi6+v4ioeYfmNhK1ozsfU1s
         YYh62SF35gbifQ+yumP30Xf+7XKcLlmAAkMkGJJlZmg1NQE6OQCwz2bTxp6r90diUu//
         PIqSMJkR9PP/0gO5yKBMOyPEOi2IDrYAM5pQrMJwcmFaB8QdMSkrERSfgvmN6AUbzM7l
         kUziYbwcOZIJFE4ZO4IrVFebiVfgncuQ/j0hsTjhLrembSXtyEKOFs+w0/PzFSsbykau
         74nNOYSKqYl+WSgVrnuRGO9N3qeHUh2CLnku5bqu9831bSS6RgeZqshPw+4N9baGXgys
         UM6A==
X-Forwarded-Encrypted: i=1; AL+hErFusxVu4ejGLN1TBS9QKfaFPYbjKhri6O3msHVkK7v/6ECzdV8O01mixWgrG1OrlWIOZ+M62DQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOGj+m0EpSFb4EsYaDi3hVx2QXrIz77XMNDjNNOGZeltNdoLzD
	8cK3yx5uoUv0Kep4Vr6B3zopzpZ6kZddIuP4P7wVFrl0JpUHPpsqrH6M
X-Gm-Gg: AZFdTZePz8N0nAKkkXYbpuZd4L3gNl9GOzv+kEU19+t+fluzWI/5AHog9+vJyog9umX
	/bch41O9mtNXVbshm6veaWRIXFh7y3I2SD+R9snm4c8i2P3zbUDHCsfa3wPFQTq9zjGnM3BGmMS
	RKqLk11mLcvokchi94pkSG7jPK8h2X4ARTlPkgAH1HFTxH7A0eNKLFrX7BBx2dJ7nejVMOIL7tK
	vzE8kAhWs2Bxt6nd0tQoDS8JPwEGrrBgCtE9dPFwzOjAuXiuD0B7lzL7aPMU6DgTls4LxFJtxyC
	AQCzjEr4dpRB0gpXZiwAEhREqHD+PxeU9KWoplRIXzMRCAzeTyWTQvMn023dvG/sr5Ljm8zYwxq
	gEQB+JBj4WktKapemqfmi1mwhtxdVPjZY99lPVE3NDfOEKNYeV5HqFGWZIrDTM4JLgG4ydZ+H7b
	9Qe/HCePoxx5DqpzOIqP7CqccCOXY0q42VZrqg84lhdJ/H9o1T4xVOwTAEteTXwmVBfPdzKaVIo
	9kQvWYuEPtFBkzeMTutvpWFUSMLJfGG2yq6IUxqZ6ZhDYwogo5k1Y8vS2M2oR7m6zEQ7cu7juRd
	f/t4g1BxkI9Tzy3EhVPTRCeEABHpO19RhH0YAIaJWU19ZAwJfz3opsUKNg7oVbM7l/Swfo3JPnj
	dFUu1OjmGaJBKKYdY7XFWIj781fcAww==
X-Received: by 2002:a05:600c:8b17:b0:4bd:b6f7:7adb with SMTP id 5b1f17b1804b1-4bdcf8d9d75mr506263475e9.26.1798732564735;
        Thu, 31 Dec 2026 07:56:04 -0800 (PST)
Received: from smtpclient.apple ([2a0b:6204:44e5:7600:bd0c:fd8a:4398:dd71])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32b42sm608624495e9.1.2026.12.31.07.56.03
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 31 Dec 2026 07:56:04 -0800 (PST)
From: Giorgi Meskhidze <meskhidzeg4@gmail.com>
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH net-next v2 0/5] net: remove dev_validate_header() and
 net_device::min_header_len
Message-Id: <2134A6EE-6BBC-40D3-923C-175797A89172@gmail.com>
Date: Thu, 31 Dec 2026 19:55:52 +0400
Cc: andrew+netdev@lunn.ch,
 davem@davemloft.net,
 edumazet@kernel.org,
 elder@kernel.org,
 horms@kernel.org,
 kuba@kernel.org,
 netdev@vger.kernel.org,
 pabeni@redhat.com
To: willemb@google.com
X-Mailer: Apple Mail (2.3901.200.71.1.16)

