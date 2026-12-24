Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798106555;
	b=mD9criPhCM/HlTQvB/KSEXaUBlriUycAV6FmMEA8kceQ+7eqfDBcGHT76ftNb94ztNoy
	 LYCYIHiq+Cq9mnxiD9i7j7rI3QjqYlr9pSyJV5XFfXYaAEA1kVZVj3tzd7W5u7U5qFY0B
	 u54bUBSbl0U/66LWuRNOir9cDQxbVUdoILyzqLYT2VG0W1VpoPLW1APQOYjEzonebLz4e
	 pqn7X04d1YQ68xIfLSox63PMG0OvOcMx/3rRl+VbKwdkfi6ppRmVmasY3fsKwwGr38yEA
	 PqiRjnyLR+w3hi7iI8d53rxfcu2D4BulXIdkDTycsnaoMSHhXU4J/wyHJIe9oHIar5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798106555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=q9U576UYC1tNu+OKxBeTzdXlucsQBA+mWSND8egPX0U=;
	b=ENzM57GMtG1Hx8Ul3rGj0octwzoHgTXSoFJZjKBaEuT/Cj8nfYJMwOq0MC/VidJj7YJb
	 ngxDk0i5BeCdQJrhhe4jURNEk+8NA1KznErU+0ZAEdSNyQwBuJY8Y8Otb2/x+3NGsVlGM
	 k5LkpqhEZUJB3NZ4iWEgNG1fWj4px+A6tDKV2n3eJYZIPN9MfsKrSE8H2uq5kw5sdsQUY
	 0IQe1k+GCBc4uuqjsmJpH65ZjmT70d26gRGX7nMVVo7OCRUME4lZeQY7hSo2bd+uFGubY
	 JtKSKro3+hj9tVBBPeRhJA274lTB0QkMqsmzNtIOXfthWenUXgHi4UCifXbSNDtFe6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s3D4asM5;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15F46606A31F
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 10:02:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15F46606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s3D4asM5
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-89d6bd67045so1408117b3a.0
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 02:02:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798106554; x=1798711354; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q9U576UYC1tNu+OKxBeTzdXlucsQBA+mWSND8egPX0U=;
        b=s3D4asM5ZAFhHn5G1c3qxt6VsdAwSUIK4SfR2gRC8BBMTHLv91pidD15d2Lg+MSfA9
         A3xpRmg3vQnr/BQvu+uoeUQWDslJMDrOAGtWKOTBJFr+CiJCWlD3AvGHKOWwCt4yKfMk
         R4/W1lfV02FUxq4GZAF++IwRD5lWGefp4RrKrYghr8ar+mIJTrvqaY323Rtc0X7uX8wA
         0iYzYPd7eznKtTPjle9RHvOg847iRTxGnC2QgVFBKhXIUKxPQkA0JNJ/bYK9WqUwvS1B
         8i6FchmaVzumF0hBBlfKZlFr2LeJx5+VF+ZVAMNCr/XfpAUakuMQkdu1YhZajaITCBGx
         YXuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798106554; x=1798711354;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q9U576UYC1tNu+OKxBeTzdXlucsQBA+mWSND8egPX0U=;
        b=TWhhCwRpEAYqvRpXwPw8xbVbdfb4kqd0rHHqaCEDQam7lHB46vAEpvc/KrgoXI5t1g
         nG6Edg5U/04SlZ0wQDQCOyrn3RerI+D5VvB+GjLyqzVB/6SI2ufPh+5o99vZaIokuHGo
         TpGm8sOgrVQCRRPaY/DtIA3bVXBB+DCnepJ6LaIIZpEIjIVTVxkZmz0X7ihb6IZE+zQv
         FgrZW6WnzMJ3SU0QlZTweiDGFTAQRn0NuQ/z6y3zQ2gs+iAnXxRB8crHubs5b5g64Qv3
         pjXr4EHci5tqLoLcT0cEzx/MTpbXyvqUk6xYbUIIaEXMktJowL0iFVEy+6z1ogxrGjRC
         DiTw==
X-Gm-Message-State: AB4q+uEjMyaXSyRu//w56V+1jU0vA5dFGCsJGtmlPJ8ng7qeHNAYgAjQ
	AmrHt8X+/a1l71vxXROKmwvTZOLbJxWLndTZQya5RD3mZMI/tJluzrY+
X-Gm-Gg: AZFdTZesU3UZLBiJ+BmUEgCf9qZSLqQQiC52J3eO5UMIvMIpF9G7nUkA+KQGU03gssn
	kIVAMmPTyNaXEaEQwLTqYp381ldLfHeroPobE/SKUF0k7eV9PjoggzWBYFfzrjiQ86oRIObkVU+
	EfXeVeADKQFhHgo7pzDU7CV2WjfQuRHfZ83AAZiSm7wa7imsA35Bx8Uh/n3LsLhfffNoVmg4F+T
	idF9p7gQFrd0o9YDGB9d90RLAo7gTE1Zo5wKOvf7vJD28xNPVqgfgBwp4mN1dyvAUqPy8Y/ItZD
	UzMHwawer1b4jz+3GkI1d0gJDI0JRxtPEUTe8OPz02mjUWej1e1Qxwy7QkKDnY8mhNm6R9cZJUi
	7kYWCaE/k8G5cIXbDz1vMD1czTyzKxwMNQERhAhEtNbNMRoguJtkCh/bJFEh9rUmFczLor/2hXZ
	e8SSer7qdSh4YjbOiloKr/yciTdlrsj7f3BUaKgJMIgP8R8dAcTrdNR1bvvTzPwsCqby1DHYVCp
	pRNw1e+pKQmrwD+NvIbPOtP0Yss3gfiqqKESnZYi4/yMuD0pM7s0dSSuGNu406gg7T9hkXj10ce
	kihcwts95LW1LaX445vqhQ7pBwxM4eCHJd0Au+Z/l7kVPvFkqAAqM9kLiTwNMDMKFsrOyvxnV44
	Hb2S7/jTBLq2b1Vxe96mrpGTq+Osa7JhYOA==
X-Received: by 2002:a05:6a00:338d:b0:8b5:f0e3:afa3 with SMTP id d2e1a72fcca58-8f26fc28d5bmr5416068b3a.26.1798106554167;
        Thu, 24 Dec 2026 02:02:34 -0800 (PST)
Received: from Mac.turtle-clownfish.ts.net ([223.119.20.251])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626c7e8sm12989099b3a.36.2026.12.24.02.02.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 02:02:33 -0800 (PST)
From: Zhefu Peng <ilskdw@gmail.com>
To: wangliang.w@bytedance.com
Cc: netdev@vger.kernel.org,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	kuniyu@google.com,
	mschiffer@universe-factory.net,
	nicolas.dichtel@6wind.com,
	willemb@google.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	idosch@nvidia.com
Subject: Re: [PATCH net] selftests: net: expand VXLAN snoop migration coverage
Date: Thu, 24 Dec 2026 18:02:21 +0800
Message-ID: <20261224100221.57222-1-ilskdw@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261224092049.38758-1-wangliang.w@bytedance.com>
References: <20261224091848.37556-1-wangliang.w@bytedance.com> <20261224092049.38758-1-wangliang.w@bytedance.com>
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

Hi Wang Liang,

Thanks, this covers what my test was missing. I ran it on net
c7e9456f54e0 with v9, in guests with 1, 2 and 4 CPUs:

- v9: all eight checks pass in 28 of 28 runs, including two with an
  offline CPU and two with a restricted affinity.
- v9 with CONFIG_PROVE_LOCKING: all eight pass in 6 of 6 runs, no
  lockdep splats.
- Without taskset only the cached-route case skips, and with
  ipv6.disable=1 only the three IPv6 cases skip (2 runs each).
- Without patch 1 of v9: your three new cases fail in 6 of 6 runs, as do
  the three old ones that should.

If v9 needs another version, I will add your patch to the series as
patch 3, with you as the author. If v9 is applied as it is, please
resend yours after that, since it does not apply to net before.

Two small things for that version:

- Three lines are longer than 80 columns, and there is a double blank
  line before ipv6_available().
- From: and Signed-off-by: say "wangliang.w". I was asked for my real
  name on v2, so you may want to use yours there.

The plan for the follow-up sounds good to me. I am happy to review and
test it when net-next is open again.
