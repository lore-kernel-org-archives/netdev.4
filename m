Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928530;
	b=2yavl1+u6d5iC++j50RVS8kE/LdeIoqB59v1zBBbA9bN0nvf8NIfKHHcI2DC+H1tGRcd
	 l505fo1u9AK/mRB3lMUrisC7DQfSb8sJMyuhk9QVH+6qk5tzOf5oZJEV5pQSgz7IBFBZh
	 FpsRcRDT7PShGXxs7BI5crUAkeLISkHXdr4R6bfIG9dc+LQEsbRvL7y7tEFOApKqOTkPh
	 v7kNnBodAriipscY6Dw0kxJVJdDPbusCZPuLtZVs90UhHw9WMagOdt3CCXHb4JeuSxv/N
	 R4DAl4oO0im6yv7kVrkR4k8R3L/M1U5FOS8wQ3RiB2BIH35EHrw+2SghXQodmJooAhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=sZQOZmz2P80XDIi9naSQa3sQuEJZr7dF06Eh1Zh6VZY=;
	b=cPBjue662mUpfVW1UDGSN46xpgoBjebyy2+1WAevBEJ8b/wvlZPQbIZM4Ddu3Pu3GtAN
	 0thW8xemO8nZevtNWUZ+SeTZ7gS1dVRf7RysAToCf5wCHnj0ujSLlLjOLxf2L2ujcpLOe
	 godTUPdUZK2DA5iP41SgMhV8di6w9G3g+vCm8P3L7MHxyEzRAWpGjEV2kf1KwDjdw1KAe
	 ZFiEHWKILpk6TYLGzVAGOKq02i/zXS6uwS2/UldtIiYE3uIjktPWoKxOZssIm65qDj9d+
	 iuCtFYP8PiWbyE+7Q88Q8jwXGLjzHohnHYMb5YfnRW4Vo2paeigyvJR5GccHZAh8eSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=Iqoxj4MP;
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C01F2606A335
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 18:48:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C01F2606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=Iqoxj4MP
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3b4cd193b50so47678a91.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 10:48:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1796928529; x=1797533329; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sZQOZmz2P80XDIi9naSQa3sQuEJZr7dF06Eh1Zh6VZY=;
        b=Iqoxj4MPVmcOHALzxConDqA+6MebBGt/PhilpJjyUBUQ7Tmv4uZYdOofPvc0SXO7Pj
         oVz0UKPJUAxh5afodCbLFUVaHnzKuj7ieOfxqpvqJ4zXGlA6GEJVqKsp4nq/d1T2EQ5b
         gnDOBlmbfG7jW7/irvx0tL57C/t0yop1Kj+KRnAuuKGcvYaVaTi0jmZHq9H3rSrQrdOl
         cmT4Ic+tmCeWKXqVnlfc417uQpEk6020ludCu8OcOZpVKe0CMCK+J2gODl9fgE2EKlUq
         cjEyVctROytqWO6PYohlV1FVFo+moJQSIyXWCBoxcLoxvwDtzljUhGMTUzBYAJthxQQW
         5o5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796928529; x=1797533329;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sZQOZmz2P80XDIi9naSQa3sQuEJZr7dF06Eh1Zh6VZY=;
        b=m0/MLeGETP+/HveJon0CMvBoK15aSUO2ayH1sjyuUm+JhRPlOh7mYvnewedZ9qr5We
         fScC93Kc9p9IQyze61PPXO8yK7d6bzzwvV4N0lPK3+ls4Jhj9mbMmKKalDVOvFVCo+DR
         YH7wNgpvWetNdczKbkBeravKAPIbq+ma228LGTVUFEkq+ys9+vwg9hAKqzj4HE8u+mij
         IbuEI0UYToQg4k9dVQhmp+yfKJPyGX7agKsa2wZWIRGKst2onIA/9Bl4GUQt+patISyU
         T4PQkKfI1SnVOFHFefMhYhGak31S950KbqzC08unmJslTw07c/uwy0/I0DAN4PTFINg+
         3yLA==
X-Gm-Message-State: AB4q+uFH4uyEPX23KGm3Oeu+f1Nn5gb5kI9LW6yh0FWwWCtneEmBFsvr
	xaOo67Oye8FIqoa75ETuaDYry54xUlptzHr0tbSnkc4u7TEdEqzVRvrITQ82JcyD2EJle0pOrFr
	MpfPm+9JhaOaCVROdCCKQBhMDJdm6XDeIs1T2qbrkBbv70++k+l1Y
X-Gm-Gg: AZFdTZeaIRKcGpnSzA23gBP9LakeEnCYRCbsYJ7ZPAMcdhLLgVxCOqhqET9AgpOoACA
	uObfgCaG48qr7Ld3RbOE57/lfGhPJ0hZ5zM8TWy6nncZuCZIUcF7XBjV0BVy9L86yT5quyqHqDV
	bO6OHzdWW25HIu39m2kW1XlVDdtZ8iV/0PMytRCvwVETgK1h0I0AO0CEQVn5iCSKT9r1IO5WeXp
	nOksnlh781OierrQhiE5gqyw9TWHMzhIMPaW3qGN31da/2BRhRTJRO9K55OGWkRREj118Ixal37
	bu+mzFmsk+5CDgYPZ0LXlqUe6KVYwIIdDdcPV4oLqqU6To26kZQh5QNU6WWRK+GAF8OJxeylToL
	ivbPPbnm2KOfVRjE+gqo=
X-Received: by 2002:a17:90b:53c7:b0:3ae:6fda:78b1 with SMTP id 98e67ed59e1d1-3b86f72739fmr6573664a91.43.1796928528959;
        Thu, 10 Dec 2026 10:48:48 -0800 (PST)
Received: from c7-smtp-2026.dev.purestorage.com ([2620:125:9017:12:36:3:6:0])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8b9630c51sm62483a91.2.2026.12.10.10.48.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:48:48 -0800 (PST)
X-Relaying-Domain: purestorage.com
Received: from dev-rjethwani.dev.purestorage.com (dev-rjethwani.dev.purestorage.com [IPv6:2620:125:9025:23::2ea])
	by c7-smtp-2026.dev.purestorage.com (Postfix) with ESMTP id 5430D400B7;
	Thu, 10 Dec 2026 11:48:48 -0700 (MST)
Received: by dev-rjethwani.dev.purestorage.com (Postfix, from userid 1557719937)
	id 514D1DCE176; Thu, 10 Dec 2026 11:48:48 -0700 (MST)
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
	stable@vger.kernel.org
Subject: [PATCH net v5 2/8] tls: device: keep tls_sw_fallback() from encrypting its own output
Date: Thu, 10 Dec 2026 11:46:51 -0700
Message-ID: <20261210184843.1791918-3-rjethwani@purestorage.com>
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

When a TLS device goes down, both the bond and its slave can run
software fallback on the same skb. Encrypting it twice can expose
plaintext. Pass unmarked skbs through and clear skb->decrypted on
fallback output.

Backport "tcp: don't add TLS offload data to an unmarked skb" and
commit 7a4b2f431908 ("net: don't fragment decrypted skbs") first. Both
are needed to keep offload plaintext marked.

Found by inspection. On two mlx5 hosts (TLS 1.2 AES-GCM-128), the
idle bond bounce corrupted the echo and the in-flight bounce returned
EBADMSG. Both tests passed with the series.

Fixes: c55dcdd435aa ("net/tls: Fix use-after-free after the TLS device goes down and up")
Cc: <stable@vger.kernel.org> # 5.10.x: 7a4b2f431908: net: don't fragment decrypted skbs
Cc: <stable@vger.kernel.org> # 5.10.x: fc6d80eb5044: tcp: prevent collapsing skbs across boundary in rtx queue
Signed-off-by: Rishikesh Jethwani <rjethwani@purestorage.com>
---
 net/tls/tls_device_fallback.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/net/tls/tls_device_fallback.c b/net/tls/tls_device_fallback.c
index b547027cc879..80732be9a6ba 100644
--- a/net/tls/tls_device_fallback.c
+++ b/net/tls/tls_device_fallback.c
@@ -192,6 +192,8 @@ static void complete_skb(struct sk_buff *nskb, struct sk_buff *skb, int headln)
 	skb->destructor = NULL;
 	skb->sk = NULL;
 
+	nskb->decrypted = 0;
+
 	update_chksum(nskb, headln);
 
 	/* sock_efree means skb must gone through skb_orphan_partial() */
@@ -371,6 +373,10 @@ static struct sk_buff *tls_sw_fallback(struct sock *sk, struct sk_buff *skb)
 	s32 sync_size = 0;
 	u64 rcd_sn;
 
+	/* Pre-offload data and fallback ciphertext need no encryption. */
+	if (!skb_is_decrypted(skb))
+		return skb;
+
 	/* worst case is:
 	 * MAX_SKB_FRAGS in tls_record_info
 	 * MAX_SKB_FRAGS + 1 in SKB head and frags.
-- 
2.50.1

