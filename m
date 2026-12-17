Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797498344;
	b=enhMDQRuLRodOmq3v/2dPB6U5MfCspfvLvHNLo+Ff+xxJnI1r5RffQ0yujT7/FQQ3bFL
	 Wdjwla9u/5Ko4EFCp/dPmf0ZJ8tE9BNaR9Ai4KkYmCQmbWkvNy6fX3JNUbe8XNzaQcVj9
	 wilil4Ay5k9rHIK7ZJNwvoxIpJGkqdoiVDo0gFCfxR/gRFyeb7kEXkcwln4caZnaBYz/P
	 8+q2y6m7VwfSS2SY4GoRfvB9TW8LZ3d84yhvvxqSAkaQL7CBuWoyDZU3eALNeCqXyzzkJ
	 Fcosjq9K6Q/KzkRqEQeYWNF5UwksHPoUShmK4BHuSJCW0lNdRUHz4j6SJnfPImfPcDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498344;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9jX0THdBxnQCXyeFdVmHTRKW1gMfaJ8oliW7sUIhu2w=;
	b=rVewPYMZY1QhXz9YWfzRJiLwE2YmxjR0dNNCTYRvWnQw0zyY4pBPgMdEDsdzDSVzf3Ln
	 +tdNOl3hVpqXWzhuc+1PuAMueeTzXAa1+Di5qxnMes3FsBtjXI4JsIqrQDIk0MRX2bAUQ
	 1rRmC/PnJhoeC4UXLF0ipqpE4Az36QIQKURXN8Vn9dw/rB8dFCRENM4o5Qi58Xdd236Bm
	 LtscV5hWryv2TnLbDvgSs1WU8gli/ti42AK9uUfy+TQ+vTRhSS4PlfWA6yFbzD5WaRaMf
	 TM+4VTiyETHzQvFCCd59YZkzdJBEYaaKyH9vBZim3Zf2VrloZO6aKhYzFKjYfN2Uang==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wafWdOU1;
	arc=none smtp.remote-ip=74.125.229.5
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EFC5606A329
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 09:05:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EFC5606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wafWdOU1
Received: by mail-dy2-f5.google.com with SMTP id 5a478bee46e88-386a9c93b4eso375937eec.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 01:05:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797498343; x=1798103143; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9jX0THdBxnQCXyeFdVmHTRKW1gMfaJ8oliW7sUIhu2w=;
        b=wafWdOU1IvGQvrYIAJS173iP8I242Oq8OovWY0YYtC3cm9t+4JBl5kGczpOP3W4Ym8
         q72eFtsKcLslF4RIIT1UtC8CYGkiQ/WxLPqNoQ+bP8B4B8dFjoU9rH1IBVsPqeFiNXsY
         cfW4a/L0ie2TSY4anlO5/M7vlR0mmufdOkqUZTxbQbXMDNf9EBQrmWorGhDaZ0+/QUZs
         DpHOjQwV5b5FrpQRQZh+Lux1tPoq2tzHgpCVUhwbWMOOajcvqqHydIuzQJ4Mt6sfHp6s
         8rV0rW5MeQlUnkZR/1AxyxpHj6z+TDcmVTmcSctIMxatCnDy+KtQFaLM8Pq37d4yHsBr
         kZ9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797498343; x=1798103143;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9jX0THdBxnQCXyeFdVmHTRKW1gMfaJ8oliW7sUIhu2w=;
        b=wSTNxVEGvU5BYBHrJlvd1YD+T9vZlgAUJsTL1I54yaNjlHjBaGq0h4i31EJM5o7NaT
         VNY5/TiNjHrfBFWHsB7WjKgJwcAOKgZm8g/B2+XW7JfifvvkmHSxbeAn4ouP9c7YcD/d
         aCxDVtmlywr0ejg0ZGg3XUlomQtQNhBn0yJu/0P4vFjUw2J9f5YGVlXKO88XnNLoinQE
         42eLHmShAubSq2VGdckCdjxan/UrsEH2NNXmsCiXIS9LiPBRwmVKhsapsDXkAfp5p8fa
         C0wwqxImowTGD7x/LCvw4o0/WWtbdEWP15K1r2MARYB6hqaCPj9zjMf2QgDVmwc+VgpF
         K2ug==
X-Forwarded-Encrypted: i=1; AL+hErFzf8TwocA0qhH3jSPdgfa/QG0aA8OxQRONPzEpT+T3xjrvIhVuSMMBV+YDOwnDFFYHvjKhrEg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQOS1FpXRTDWoM3prtatj/XVUyaZXPi+Y8qVVbeon2s9yn4ZPS
	4rp9dOtcnPO6UsqVI8p9JotwRL2SO+wQeU98P+P5yL1sMCe1DaSzGWdh
X-Gm-Gg: AZFdTZeXMZafqRi8k9OX09RXZox0JfaXormgD5vcMz7NtkXHRV97NI4nqGVZuZdwt42
	Qe7mDvksJsHyr8Qogi1OnrxrnLOBZarpBBtn0afP7a5vCPuxwj4yBw72uaMlA4YFd21tCNKcILN
	WTIAB1yJC/vPRuqyoRGlEjkSCwS3T2/A1T5lOWWcURr/UJbuB2YWMevb7riJXAJFNnngVyDvSuc
	kCEf0x8UwU3UEwrflKaWOLIwAOp0nZCZNa6zNGUENcLSLDbJZVmGWbHJ6U+vNrwaROx8bR1sEiQ
	3iygwos3sZBE7MHCzW+ZGtv2qr/mPaG6eum8qCEYms8Rh8zZ8khVYGMfV8SL3jL8hVi4eoJJQ4V
	8RMPspLedGRyZpfgh8ZMNirZJyTYwOhIUCpA7w087Ql68uBS5JRgLhfQohk13gupUevcyepiZ95
	6OGvbrNa/KoMRzhHdyeujp0HxUX9hmoS56cOdtM9wC/kUKKhyX7GpwMP5KtYYYC/VfgLGhTZzDD
	3Q/Bwe6lWbsVfqpP7+SQm7LEB0oZJHLk8dUdAP8r0/D0q1z0y5CWyRlRvY2OXysX8RFudC+kli7
	p1V446WUVwplaHyHLha6R9RVj5B6a/YsqMWvEPi0ilYOZzuf5ly8F/9OWxq+o6T0pfneDbNQs2m
	5tr4=
X-Received: by 2002:a05:7300:6c2b:b0:386:cf0c:8482 with SMTP id 5a478bee46e88-38a72622cc8mr1559117eec.24.1797498343413;
        Thu, 17 Dec 2026 01:05:43 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a6622fc84sm6399718eec.23.2026.12.17.01.05.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:05:42 -0800 (PST)
From: Jiayi Zhang <zhangjiayi1014@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	Norbert Szetei <norbert@doyensec.com>,
	Qingfang Deng <qingfang.deng@linux.dev>,
	linux-ppp@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 0/2] ppp: fix the stats ioctls racing with state changes
Date: Thu, 17 Dec 2026 09:05:26 +0000
Message-ID: <20261217090528.3993062-1-zhangjiayi1014@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The two PPP stats ioctls read compression state that other ioctls can
free at the same time. Norbert Szetei reported both races in June with
one patch that took the transmit and receive locks in the stats paths:
https://lore.kernel.org/all/CF6F0CC7-C448-406B-8E24-2025AD585D18@doyensec.com/

Paolo Abeni did not want statistics to block those paths, suggested
RCU, and asked for two separate patches:
https://lore.kernel.org/all/f81d25c6-4b14-4e48-a230-2d41a036a065@redhat.com/

Patch 1 fixes SIOCGPPPCSTATS. Besides the use-after-free, this ioctl
can call the stats function of the old compressor on the state of the
new one. The compressor and its state must be read as a pair, so a
separate mutex orders the stats read against compressor changes.

Patch 2 fixes SIOCGPPPSTATS with RCU. The old VJ state is freed after
a grace period, and the stats read runs under the RCU read lock. This
also covers the receive error path, which touches the VJ state under
rcu_read_lock_bh() only.

Neither patch adds a lock to the transmit or receive path. Both stats
races reproduce with KASAN within seconds on current mainline. With
the patches applied, neither shows up in 300 s.

Jiayi Zhang (2):
  ppp: serialize SIOCGPPPCSTATS with compressor changes
  ppp: free the old VJ state after an RCU grace period

 drivers/net/ppp/ppp_generic.c | 51 ++++++++++++++++++++++++-----------
 1 file changed, 36 insertions(+), 15 deletions(-)

-- 
2.53.0

