Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928529;
	b=wD0Prg5IPBXQNCXOoMKzgQalC8u/jRS0CyE76tYGo6yCpQuTvPDYIIEG0zLMK3mCysMh
	 fgAilMXhT/pwwURrEDeAsoQKgt9RF5R3xXjipEQizBP10wfL1Fu3eIKIk/F8PSckXYr3D
	 N8dam5cAr720170YSe/FzqIigfQbN5BSZXEVYsuIpLpCg/FIHZGfUIF4sc4InbbMSICZv
	 J7DWKfNDO0uy3aCaNZyNldDD9CRIyurs8ymH0O7H19oODexLQZKGqYV/+gr4q1yasPwAr
	 ljB31N3VWJ0QkEdVA4qviF5jUU/L3wwnAQyrOMjEZoHPn2744F0+0RCvyjPUdrtV/TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928529;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=4Lmo6Mk8skZXVCNmt6z3wk3y83XqLwwJv9Wp9EP3mx4=;
	b=isjVeq6V8LaWKLrF+84DVM0nwXVWiVQXQMB5fnzwJOOTcc90peaKxfDIHdnf+IEcQkWk
	 i/7C2GGT8/u9yYst4MYRJuJewHQAGkonixsE3xIngm3jIH3NeDQZV+vbWImLUVwNydaCn
	 945WIj4ACcAPon9JtHQnCEfSoMZX3NfGR1mrlgKj6xTBowqYH4ptn48uSiSjmk5pDRCg5
	 5oOurUQDOtToiXvXnM/BexCRF/qqjS9CR6+HXaTPXOCeVgaRLmSL3t2maSw7GtJ0CcBb1
	 5UyqkqaVlmABVed7a4mjeg+7dtcpp1XD2zzO2lukNKLmYD581BhopU+pNmor2z48sEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b="gcRBOE/G";
	arc=none smtp.remote-ip=209.85.214.226
Received: from mail-pl1-f226.google.com (mail-pl1-f226.google.com [209.85.214.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B05B1606A32E
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 18:48:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B05B1606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=gcRBOE/G
Received: by mail-pl1-f226.google.com with SMTP id d9443c01a7336-2f02f04a426so278885ad.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 10:48:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1796928528; x=1797533328; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4Lmo6Mk8skZXVCNmt6z3wk3y83XqLwwJv9Wp9EP3mx4=;
        b=gcRBOE/G5jL6DT18w0dN65QCrxTOLeQ9v8J0XtQ/cpN0kEjGDYxAqScxKxRBosAAZd
         IpHOGSSR7fAqa7MVprHxYA09AeQrX9Uww2I909o2mRR7KlNzE1SruHUkVR7CsZFrSzyY
         TG3gX/uXxL3T0hvHnHZ0zA8VItDjPQX7/0Jw8eqksmUlItj5AN/EfPv3L7JrSj1C2Z9p
         1ml0SfEKIdN4vU9wqebiO8bBLCDT5GKeA4LwpITvtbsLztMT1tH6Lo4Xk+SB4oUwyuMq
         HlL4wpvhtBJ95zcdRKp1Y61ItzqktNcY5oZsKt9GAiwb1JcDyQIDjrWm/MDy5gE+Y3mx
         dRSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796928528; x=1797533328;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4Lmo6Mk8skZXVCNmt6z3wk3y83XqLwwJv9Wp9EP3mx4=;
        b=V8jVVo0Riy7EVMhadDoeuNOO2J1ZmA9LIBhQVaGIXZdn397jj1+3cTIL1mfLfG2MBH
         AA4JxeTVHqKt7FPYhXGQIJeITQE073gvU0el40jW3sT1AHi2jUPl2rIIhQluASm1hWuP
         cC6ppUp70v2pHVbfi30M5LPpySltoSgkc4u7kvpiy6myJNhWWZe862uQIS87UODAu/Bu
         xSze+llPtyWVDD3sy29eavUSXANNeXYxQ00mx7P6yzalff99pTPWUBDgCfEYfxgeC8CE
         ndAaoFQHqz3H3Qr2G+AMzqt+BPiednxIyiw0gMdjqzFgpswNghgaOpqwExE84iYqRX+I
         M6tw==
X-Gm-Message-State: AB4q+uFRns59ZRgbqum+epMhxOVcPSTt1nuzS1EO3hB/e111OklJHyyU
	32PIUd1X3CYMu/A9semYtESaqJNf1IQkcbuAowlwpCbRr3KmKoHU2KGxWSFh36WIg9I9bk0YEYo
	3zQfB0k7q5Col8Q+FbvfzmQw/ds1eyEM9X1+J
X-Gm-Gg: AZFdTZdDvRf72uGtjC5hHHlEn9DXnEq2u/dfmt7OX+IPfdmiYgxMXvjL387+ALOJ/RP
	8PwHjSQgtPPbE+5xANS+JtVjFkPHF3oyg9Y0cyB1ytPjRRYPCUn4HHErX+9vSY9EoUP/utD5/dM
	p8N2toDoMNaB2tbo1DDsI6Wmg5YEElszCf7SZnQiUdx2nHxpCpwXH01sUwOyhGDdX35BupK+D6e
	YL9SIyq19Z1jBBx/9XoJNUGS3K9n9aTQnObIySi9eKcDbEjXV/mjQM9RhLBaqrmD/bAPUoF+11d
	jfMXjXIhXPytiiwXc8daGgOUDG7QQR7TCmAUFCdS7eIuNVqiQgprjUzz9V+zA+26slSl3UbTfUs
	8mVaFbiU81a8RaUfr5zHETOMMsGqIVbYjbBU=
X-Received: by 2002:a17:903:1a4d:b0:2f0:96e5:1850 with SMTP id d9443c01a7336-2f47bc323d5mr2640305ad.58.1796928527818;
        Thu, 10 Dec 2026 10:48:47 -0800 (PST)
Received: from c7-smtp-2026.dev.purestorage.com ([208.88.159.128])
        by smtp-relay.gmail.com with ESMTPS id d9443c01a7336-2f42c3e0c58sm2189265ad.35.2026.12.10.10.48.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:48:47 -0800 (PST)
X-Relaying-Domain: purestorage.com
Received: from dev-rjethwani.dev.purestorage.com (dev-rjethwani.dev.purestorage.com [IPv6:2620:125:9025:23::2ea])
	by c7-smtp-2026.dev.purestorage.com (Postfix) with ESMTP id 2F358400B7;
	Thu, 10 Dec 2026 11:48:47 -0700 (MST)
Received: by dev-rjethwani.dev.purestorage.com (Postfix, from userid 1557719937)
	id 2BDE1DCE176; Thu, 10 Dec 2026 11:48:47 -0700 (MST)
From: Rishikesh Jethwani <rjethwani@purestorage.com>
To: netdev@vger.kernel.org
Cc: Jakub Kicinski <kuba@kernel.org>,
	Sabrina Dubroca <sd@queasysnail.net>,
	John Fastabend <john.fastabend@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Willem de Bruijn <willemb@google.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Joe Damato <joe@dama.to>,
	Alice Mikityanska <alice.kernel@fastmail.im>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Rishikesh Jethwani <rjethwani@purestorage.com>,
	stable@vger.kernel.org,
	Chris Mason <mason@kernel.org>,
	Neal Cardwell <ncardwell@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Ilya Lesokhin <ilyal@mellanox.com>,
	Aviad Yehezkel <aviadye@mellanox.com>,
	Boris Pismenny <borisp@mellanox.com>
Subject: [PATCH net v5 1/8] tcp: don't add TLS offload data to an unmarked skb
Date: Thu, 10 Dec 2026 11:46:50 -0700
Message-ID: <20261210184843.1791918-2-rjethwani@purestorage.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261210184843.1791918-1-rjethwani@purestorage.com>
References: <20261210184843.1791918-1-rjethwani@purestorage.com>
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

A plaintext send() racing with TLS_TX setup can queue an unmarked skb
past the write-queue fence if it waits for the socket lock or drops it
to wait for memory. TCP can then append TLS records to that skb, even
midway through a TLS push, and the records may leave unencrypted.

Start a new skb when MSG_SENDPAGE_DECRYPTED and the tail skb's
decrypted mark disagree. Exempt PSP sockets: PSP sets the mark without
the flag.

Chris Mason's review bots reproduced the race with a module that made
veth advertise TLS offload. On two mlx5 hosts (TLS 1.2 AES-GCM-128),
22 of 30 individual send-race attempts failed without this fix; all
25 passed with the series.

Fixes: e8f69799810c ("net/tls: Add generic NIC offload infrastructure")
Cc: stable@vger.kernel.org
Reported-by: Chris Mason <mason@kernel.org>
Closes: https://lore.kernel.org/netdev/1796814038.1.18709.0@kernel.org/#t
Suggested-by: Chris Mason <mason@kernel.org>
Signed-off-by: Rishikesh Jethwani <rjethwani@purestorage.com>
---
 net/ipv4/tcp.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/net/ipv4/tcp.c b/net/ipv4/tcp.c
index 80de376a9d2e..63b91b8403e4 100644
--- a/net/ipv4/tcp.c
+++ b/net/ipv4/tcp.c
@@ -1253,8 +1253,14 @@ int tcp_sendmsg_locked(struct sock *sk, struct msghdr *msg, size_t size)
 
 		trace_tcp_sendmsg_locked(sk, msg, skb, size_goal);
 
+		/* TLS offload data needs an skb of its own. PSP marks its skbs
+		 * without the flag.
+		 */
 		if (copy <= 0 || !tcp_skb_can_collapse_to(skb) ||
-		    unlikely(skb_frags_readable(skb) != !binding)) {
+		    unlikely(skb_frags_readable(skb) != !binding) ||
+		    unlikely(skb_is_decrypted(skb) !=
+			     !!(flags & MSG_SENDPAGE_DECRYPTED) &&
+			     !psp_sk_assoc(sk))) {
 			bool first_skb;
 
 new_segment:
-- 
2.50.1

