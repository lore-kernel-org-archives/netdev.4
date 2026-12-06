Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796600408;
	b=DcXZyTcN6egIRLDrmCYoD05rs/jFSbXkLw0GGY3PsPata6nchINg8Z4Fsr9tW7bYnvWG
	 TyoBvccQgHLnMYuk7ix6hJUa9eYuXmcxfjzgTUbUJWlndEFe1qKbMSKIBfJF5fb7dTn8T
	 fLwZrPmxHwyavlSYoGVESMw2BsvWxahzrl1KWLyqYCm+++iKOhbSIK7H+ZNqt2U9tscgo
	 0FxYmmhIxkUgusqf+DZeF0s4XZmbFgLTef0oIp45tRVjDhcBtXWCYQmLQbqw9oS0os2ul
	 xDUNjEDV+Mjay7NnihmDhcUfMoZsr4GqNnaEcHIGu3deGKec8oIat/pcIzavE6GKo1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796600408;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=RaW8x3wy2dy9KRWxzMBJFya20NKzKWRFujyB0bIcDJk=;
	b=k4V5LT1c1D4l0xBxHcoABvIv4ZghZ3Z8o9BaiR/uef+yjyYSKPmraah5it6lL7ULrQS4
	 ttdluOCfxMiCgdHF6ByX1OZGa8C+iX694uPwmO/pnAdvTcFGX8q3LD0++YMiKQ7GKVJs+
	 Ol5ZkD4/eDrGKlo19J+iCO8OQnhThhscQQ9SsK0+yFvXDHuHHwTubYEnj68glB7FYPk8a
	 ue5P+p/M/HVO+m+t3eeKT9LyUtdS7K4t4sKDX1triXpJkHJp++37uQYyQdZ3vFsaBZGM8
	 GxU+6QSNuB6xrhdUmGkxy1/43bJBwby2zTJnAQ/3a8J0XWEieZKrcSKb+OPdLsVQQDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=wwlwERDU;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00463606A338
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 23:40:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00463606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=wwlwERDU
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso1168160f8f.1
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 15:40:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1796600406; x=1797205206; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RaW8x3wy2dy9KRWxzMBJFya20NKzKWRFujyB0bIcDJk=;
        b=wwlwERDURSY7gPlyiQW5kV6qbt02bgNJiJtGa7cempADE6J8fEx8D9nGmkWyVdY5y5
         cfgnSGegIWUdcQ4o+PSpHEBh+CURf00jlXoRwO7QYptLnOiIVlEhZHEh0+wYYyYZSE4w
         gl8xW+Sa7ddEJgYxSkhcA8WGrcN3UOHMhDAKw2shdZJO8brsIAZygpgl6aGJ76RsxwLC
         u35sk5FQu4QG/4YRGKchclhvRomLw0QB4FqC23ZnzysXcZTyUC50ITJn/yCUJH90imRu
         N/S0ZCWhl8qkvd1wajkjIZRzsnoVEuE5XRV0j5G48AGMvOcmvvWXL/7uDYutpA5Pw9WF
         +Sxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796600406; x=1797205206;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RaW8x3wy2dy9KRWxzMBJFya20NKzKWRFujyB0bIcDJk=;
        b=FsUO4vetA1fTHBbehAsoXIRNVWaGtCpkpsCTwEu+zTvJyZjPQVXqlffYN4FEAa4ntB
         WQL3VNcU8j0NXP1WYBLvB+3lYZ18L6727Wd7COlPJYQL7INDU+gBh2Aoi0A4jN2eaVT6
         0rHEZL6Av6hSlcuSsegQB7+md1L8sgLxUTHYYJ7gfTM0PB4mM5PjbfW1Z57I5YULM8u3
         cs6TYGxhIE/SL3sLAxpPQiG9sPXzkP15aBP08kw8yNvFDBwkNnA/bgALVgzfkY+4v35X
         Fu41ppR+7C/YfxOz38RmdzZ3x2stc2Sd1q4TJXDp3r396nFPf9jUCxL+ZGkn/ZSJ7OMz
         KjPw==
X-Forwarded-Encrypted: i=1; AL+hErFNXyoNIkByVWZTJm5kn3/gwRwX7AXChL+J5wLRuNrrFo06NO+AawBQ6OgTLnGsnx7weYBEs84=@vger.kernel.org
X-Gm-Message-State: AB4q+uFtHVxUUDbCaUMHnhXXkHgxJewSxIuRL2jECc46Rc8X/jUOaGoI
	e8Dp33i3ypl5wP97I6iZ6DGjJcsogNxuwy8KbdARWG2VKzO0eVqkUp2us0izHW/fcsY=
X-Gm-Gg: AZFdTZcyfq591o1dFNNGjRceiBrzJfqzKr670noGLvmOCR7cNRjsc18oOlBGOqDXwnz
	WRVYYJTwQcLKI9beRJRdmHoaWRCMR6dTj0Nfdd/GhCBZ/L5qUXWRssp+t4E/n6LsZrUnLRxua/J
	am88RTOUiQrjhb0jfE2xwKhCZk5nuhatOc8hU/UNjmaihtPwIThnRTEz5UAX7G5Gk/XYLa5ITbQ
	kB8y648/bzW0Qy1bWxdEpu2BAW6QoPTrIjYz2zDPgaSF6DSsOOXeQDmQL3T6bwGwISobkFasNj3
	c5bS1W7/KN7hDnEr5TdnkstH5KXZSDhKmKv8NeZJde6o59rwx9BfYQ5wNOOYQSz83RgHfkXZVSF
	0abZo6bw32WNd73uI4nfb0WJbf+1xybI8e5XzZ5Xbjzt/tudrWabZbzAVCjdL1r0KyFdIJzvNWw
	itNCLT7FCjNsdlyK6yMQA7fO0ZmgWGXI+yQKoPGsIWOLdCg5EnioCChvUnWqL9i4Mx+619bFiDC
	i0kth/bqv11WZN+YA1G/5X8lHaXvZ6LekJDglZuVMtbh3aPn2rYXEVShZA4L9Ec1XlPYgKaFVrB
	mTc1jEUthuZsPTGOZUwFXz4ecVgS1Sz6no5THuVnUuv9K8cQjaSx5o+vdImkdOI5HOeB2+0bKQ=
	=
X-Received: by 2002:a5d:5888:0:b0:4cf:4a06:5d26 with SMTP id ffacd0b85a97d-4d1ec91ac6fmr17331908f8f.51.1796600406407;
        Sun, 06 Dec 2026 15:40:06 -0800 (PST)
Received: from linbit.com (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08a6fsm20390804f8f.56.2026.12.06.15.40.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:40:04 -0800 (PST)
From: =?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Philipp Reisner <philipp.reisner@linbit.com>,
	Lars Ellenberg <lars.ellenberg@linbit.com>,
	=?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>,
	Chuck Lever <cel@kernel.org>,
	kernel-tls-handshake@lists.linux.dev,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org
Subject: [PATCH v5 06/21] net/handshake: allow the DRBD TCP transport to enable NET_HANDSHAKE
Date: Mon,  7 Dec 2026 00:39:26 +0100
Message-ID: <20261206233942.344522-7-christoph.boehmwalder@linbit.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261206233942.344522-1-christoph.boehmwalder@linbit.com>
References: <20261206233942.344522-1-christoph.boehmwalder@linbit.com>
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

NET_HANDSHAKE is available only to the subsystems it lists: the SUNRPC
client and the NVMe/TCP host and target. The DRBD TCP transport uses
the handshake API for TLS-encrypted replication in the same way as
NVMe/TCP: its BLK_DEV_DRBD_TCP_TLS option selects NET_HANDSHAKE.

Add BLK_DEV_DRBD_TCP to the list, as NVME_TCP is there for
NVME_TCP_TLS. Otherwise that select would enable NET_HANDSHAKE with
an unmet dependency.

Signed-off-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
---
 net/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/Kconfig b/net/Kconfig
index 76ab44aa439a..db53f7474b7f 100644
--- a/net/Kconfig
+++ b/net/Kconfig
@@ -92,7 +92,7 @@ source "net/xdp/Kconfig"
 
 config NET_HANDSHAKE
 	bool
-	depends on SUNRPC || NVME_TARGET_TCP || NVME_TCP
+	depends on SUNRPC || NVME_TARGET_TCP || NVME_TCP || BLK_DEV_DRBD_TCP
 	default y
 
 config NET_HANDSHAKE_KUNIT_TEST
-- 
2.56.0

