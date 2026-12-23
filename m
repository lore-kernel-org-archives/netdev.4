Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797998718;
	b=OTdwblW3DBoPz8BI3/M0kWfc8eNMXpU6cHLExfGlGt46nM0I4DmrniPjmrZmrvr6zQIO
	 8dK/qGtxmdWe+LSlBwsL9hZiXlLLRo+zfyKyyGDQ9LoFtZDTeLW+N7DbPfwwjgS5qw5V6
	 u0DgvzJZq4zKG6CJNUq7gGhxBiJGVcvy0EYUwv9dIJMeQv/JLFKrlobVdSCmgG0KBzWl1
	 YyyRKGypvBh2yVA+ML43oQcLiHN+b3AJHuTLmU90hhMg+u3TMOsVXewiGAsLH5ICB5q+1
	 hayJXcK95vh4VZ1NQJES3hh8wHQ7A6lln2LzDJ8p/5si4/S3ATbKGJmLrSXOYJCCykg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797998718;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OJuJbNthxCZcqt+VAVKgZZkcmnlzfvYBnn4A7N26MnU=;
	b=rggoXrsdoQfJPqROS5s2GfwlHVaf6To941L7qH2nFQ/nIVrLCpe8K4StCeH+tvXO1Nz0
	 Jy9UyZK7Ijm91Q1Q74OvwKBnCRcQWfkQTc4NyIB+LJXyYJ4xroiFuDvoI+0ktFYlu8/Yy
	 cY4w+cJknFCkdAUPzd41h6c4Ya70dJAwR3ecoYBd79UhXASkE8AmcJSPk3HWm348CYYkc
	 qOhKD4RSQFY/VQymIH62AREylEwMbbeGjeFfImYYZmhQoT1EA1xvticxpRYZ0Kv06I0pi
	 6VRGdEo/RZnE7ChJgn3cgMnCQ+gGdjHAy0TwjSd46GaEbZJRGhdzM7COJ4NMLAj4LcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="qX/Q55c6";
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28FF8606A333
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 04:05:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28FF8606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qX/Q55c6
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b589050416so1395485c88.0
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 20:05:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797998717; x=1798603517; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OJuJbNthxCZcqt+VAVKgZZkcmnlzfvYBnn4A7N26MnU=;
        b=qX/Q55c65TsZQaVI5npxBnOQv934L9jWJbXWaVNkBoFKNxFEBME5JXDbqCMghXWhhH
         YOQXT9gFQLqui/5mrdtIa0uY96io0YPuztlQJZiPTmK7anB+/Apz93trUhPMFYgzxRpa
         3zdDO20UmDlD7Q2OMFba7zjEkZ6+/T/DBnqSpQNAzHISYcthVI+qR01VMyo4xtEwLiIL
         eo5oB/+gM9B1z4KONYroSAX4t///MGJvu2r8wvFujws3wopc1Ej4g/sDC1PqnidvtSw1
         kt3X28nK0mdK+2uxpIqlNBU5VaRTElg0pm8HjeXMQUaR6+D9+cIFpCzuRU1g4Rb7ou+q
         Yi+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797998717; x=1798603517;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OJuJbNthxCZcqt+VAVKgZZkcmnlzfvYBnn4A7N26MnU=;
        b=vTAUUm3Nu63htg1HVExK9Dx86LiuMYMSrlC19PBAS4PNWGkYjvoPrpv0RavA9hgj3M
         VLFiFOOOjVb669j3ej2G/9clEQRWOm3zRENWu3aLpzn1OVzs4z1fUVseCejGa/81y/tE
         A7h/avgCUILiFGuRdk+1dKbT9BSYI2NjzrITFZMUdhH5Hofd+uOtds0henvPqdGx8Fs9
         CGp5ghBfuh+kByMa1eixp+STF/taGKiYkpYsgIEgp6wFEUnRgwCLcnq+kOtCev00PTUg
         S1v2RffFDznI2Lx5qgqp3pH5JqXDssqABpU8Lrxrr9A2vU8T4jNT3HLQZ6KK6MLRRtyI
         uU5g==
X-Forwarded-Encrypted: i=1; AL+hErHIV7kkHSeMXNeRNRsJ8C9vSKb6Zfo9rUhEzg9ovcGRFnWVvF+G/F0dMhntdfTD2trUQPn+y7w=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+k/AGZsTjATeCNdTxp2ee0+V9Y9rvB9KSF9GxXaiiBLNoHBRQ
	PBwEm7I55eut7ywp86u/dHClPBdOvhUWslhg1XqGxqfkFxnyUjk1uhCa
X-Gm-Gg: AZFdTZeqqwNwVvJ1JYAKhfxmngcw+zZuH9UdpxoDSPoKut5+Ty2Wr61t8xMIiIuVXAf
	I0uXQuEkSuME/A+7mgkAxAPiqHijNqRB72+zjYwPXBGPCAJwDQR7B3VcGQX6feZd+mMYiJ4x8PK
	pThV+8pNvGEn2dENaN76Ta+uAJxCJo/Ds3/j4tN6jN5EIiE/qQmNGjKmEdwVqYCeIddc+zI/sbG
	O3qVxELVZVvqtQge16/e8KVb68fppkk+5zMyaBJB95PtqnaANIgItwZGEust/60lYNPRAr6NCTc
	/VP0CHIDiN/Mg6UZPShl8wPzG7LuUFT0PMKluTCRac8u0vcy6ReM5iUAgEGDwwPsQnEJrxXSqWe
	mLQ1RqjyJOl2Jcl6mPSqrYe0KX7SVw6F48qg7jZeIp1QF5IastsOk0aUphD3qHF4/vwhOnpaEfO
	k8j2Gv0aeINOUsz0VGrwNJVj7bvu9woWyfIp09FBpftf3SKBzAvlFJBFboN8IqJoQ0gjwJ73Lgc
	uyIAGlVIFJq7+g5ez+vGTjUz8fLazmlgbFlUJ06aFThdyWoUPRQ4SSWQT47qJ7sCNXTVfgfwmQn
	QgcsWdDsPBR6Q+066dvQXwTWufLwXZ7ADSFo6ueuJBnmZoOiE+bkl9LdPhcCOhrHubC5/UVnc3Z
	KafmyY/CCVcdevTwRAZsdsgVKJzjfyHmDBg==
X-Received: by 2002:a05:7022:b053:10b0:1b7:8073:c15e with SMTP id a92af1059eb24-1c9b6d54b05mr4309579c88.17.1797998716981;
        Tue, 22 Dec 2026 20:05:16 -0800 (PST)
Received: from Mac.turtle-clownfish.ts.net ([117.20.155.86])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160189a4csm36826228c88.13.2026.12.22.20.05.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 20:05:16 -0800 (PST)
From: Zhefu Peng <ilskdw@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: andrew+netdev@lunn.ch,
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
	netdev@vger.kernel.org
Subject: Re: [PATCH net v8 1/2] vxlan: reset the remote's dst cache when snooping moves a MAC
Date: Wed, 23 Dec 2026 12:05:01 +0800
Message-ID: <20261223040501.28275-1-ilskdw@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <179799675387.179043.13856401828662504212@kernel.org>
References: <20261218032832.26394-2-ilskdw@gmail.com> <179799675387.179043.13856401828662504212@kernel.org>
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

> [Severity: Low]
> Could the changelog mention that static via entries were dropping all RX
> traffic from their remote, and that this patch fixes it? The selftest
> described in the changelog also doesn't seem to cover this case.

Yes. The v9 changelog says so, and the selftest has a case for it.

> [Severity: Medium]
> Can a TX path running at the same time still cache a route for the old
> remote after this reset?

Yes, and the mixed remote_ifindex and remote_ip read is part of the same
window. It is the one answered for the earlier versions:

https://lore.kernel.org/netdev/20261127184010.74433-1-ilskdw@gmail.com/

vxlan_fdb_replace() has it too. Closing it needs a different
invalidation scheme, which I would rather propose separately for
net-next.

> [Severity: Medium]
> Can a switchdev veto here leave the hardware entry stranded?

Yes. When vxlan_fdb_notify() fails, v9 puts remote_ip, remote_ifindex
and offloaded back and logs no migration. It restores these fields one
by one and resets the dst cache again, because "*rd = oldrd" would also
bring back the old reset_ts, and a route cached for the rejected remote
could then stay valid.

pw-bot: cr
