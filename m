Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796428610;
	b=WaMBRym3+DxL4O0SNt9NFjGD/KegeWp8dVXD8ExQvdC7Xh9PVC0OBVDmsSSnhfbTKsIZ
	 YqcjDVjAqqJuTYHwCT9KRnMnsbTHHx0CZxNq3LQPTm02iTkDbm4i/S8M3tfdJWaZaiaj0
	 wiJNMER02ueoyQbpobJDgbag93VNXWxqOCrrHppI6C4MeacKd15uPSDbD+vmo2IYnQO9N
	 /br9drfoGp+Ahyhx6DuiafVXK+dy226HvmTO5DNTLQL9JnXyNXgTZBNGRge/md+cfkpAc
	 RaX6jozJ+EqPF19o0gs9hfPX/zPC81oIIlcO7RaK8d0PPnqNeyRhLaaymHsHg8iJbgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796428610;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ZMsFIdJQvTiYqeOlotbOozSC4XSq61TtxUcS3n+dvPA=;
	b=AQiMLR8kMduoZfcdG8THg+IBOE1yBYQ35jMg2tozJ/ZgYGqdZst0JefvK+3Lw3+y2keF
	 VLRa/mbz44mP9ELqpncQ6uTLSpP1JC75wC7sSWTLHeLIdiryxT+lBA4sYehuJ+HsKAnME
	 93Xh7NGfzngfvQxbvIGO6dGlP02ev6hSra0sGeqYGU6bkxcjsKJc8230aq4UKAnAW0TWW
	 y2pORqhLE0RpWQGjS2JxBxATRz/zjMqhslYE0+o0I7i2YMoYT3lqc8Zcb6EscIsY+rYlK
	 IGNcKJfiSIG8dIb6xfvCbrpXJgOFjJIxPd8onbKyv8wcJwW9dQG07gyiHIc/Gk0XL1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=KFdazdVN;
	arc=none smtp.remote-ip=209.85.210.225
Received: from mail-pf1-f225.google.com (mail-pf1-f225.google.com [209.85.210.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 838AC606A690
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 23:56:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 838AC606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=KFdazdVN
Received: by mail-pf1-f225.google.com with SMTP id d2e1a72fcca58-8b5e5e64494so906836b3a.1
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 15:56:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1796428610; x=1797033410; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZMsFIdJQvTiYqeOlotbOozSC4XSq61TtxUcS3n+dvPA=;
        b=KFdazdVNkJQCoaLTWkIAlUejRSmBPwGwVUROm628cFXXLzH4KvzkmGiel+uBuZ6exv
         1yXO0ksXneApMaakfsDO7LYsroi4lahg4uy/qNme2bFIwx4wfjkvjTdyyOvZWrG6fgQR
         Ij10Vdp0P4/bvPPlDizygpWT0vJe9FO3LjjXMRtzU3oi+aQar8C0WIm37JMBfpx3jNm+
         prSiXPOJP1HhCepEvB2GB9b1UqebRHnkbGbn3eSbf97G0G9VZh7sPpYXlAH1tJD3MQEw
         CT+VfCDKhuCtzlEq0tE/nUsszgIHA70FaOiVjAppSrM55+3/otRJ3QeTHJt3hfZJ/Nob
         dDvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796428610; x=1797033410;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZMsFIdJQvTiYqeOlotbOozSC4XSq61TtxUcS3n+dvPA=;
        b=dUrabTQLo4pyrlrpMhMoV4mDoqXwPr5Zpk3ZsHlnGKEU1qxhLPWE1LvT0m8sGYVgZY
         FeW8C9rlIdVBJqzoEbDf2qeaLikCHRpkkSKGtrPeWmfmh7mVMOzGi2YobULZloiPLhwj
         /HzPptWDS0bOUCvOc6CeiQi7ZG5F1XQ3pR5XnKPAFDjD2x7BhXOmnmQ7esN7lD+UVggQ
         tqCrZmrcMsYVUTrRbfR0NCKFJ6enOPZ8mC/9wl9s56RsKLXaygAzXXYWX8xOp6BbD3U8
         +cKvg/SeXgLIKp/eLyOk8FoGO58bW2QHxk0LAay9IdU6agqnZwitm+j33did/oSqoAwZ
         pwRA==
X-Gm-Message-State: AB4q+uHQw0dMpddgRZNK0sHT3IZhxJwwUZOQhDzwaJIE+o0dJOhxvO1m
	yM4oDvZQNqGvfa7UTSF7MdZznv2aBlUmFToXZauXelWS2lHbSwFeQXe6E87NIdI3aufQwScpWqk
	SR/e4BXqkLFwUpbj0xI1oTEOySBTyN98OpelO
X-Gm-Gg: AZFdTZdZ2k78hZH3QzVyq8ARVzVG/3WZdXg3z2Hh0gYajQIHVfye5ZvKBz2rROvvRh2
	Gl5xO0tFqYs5ra6S/xVwhThz4Gc0BIuRPM0y6rDQdFXA7c7dxyojT2tsK08/cXbSKVpu7tjo3k4
	/75+m5tCsOpDw8GU76+yfbJZgl9gpbwgdX8PV/qA0Nl30xjfdSAWoInbmyJTfhD5UcyEyrrEcrC
	7m61zrtfofxtOJRYNoys2uGBzi0IdrIfXcoVgIrytPLgapPoh+COw/+ie6mqk8ko3DW/kNWzWVh
	bjVgZzN93pwcrkbWQaPacvswsXFPIDFr/HyhXhEhLLXBYDycODlHlunHkmHeNgNRNPaf4QQhejo
	tBFl10u8BmSVllXeJeNtoFm73jF44bawUoKY=
X-Received: by 2002:a17:90b:4488:b0:3b4:fa3:36de with SMTP id 98e67ed59e1d1-3b5e063a901mr3125479a91.51.1796428609769;
        Fri, 04 Dec 2026 15:56:49 -0800 (PST)
Received: from c7-smtp-2026.dev.purestorage.com ([208.88.159.128])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b61663492bsm246411a91.1.2026.12.04.15.56.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 15:56:49 -0800 (PST)
X-Relaying-Domain: purestorage.com
Received: from dev-rjethwani.dev.purestorage.com (dev-rjethwani.dev.purestorage.com [IPv6:2620:125:9025:23::2ea])
	by c7-smtp-2026.dev.purestorage.com (Postfix) with ESMTP id 246AF400F2;
	Fri,  4 Dec 2026 16:56:49 -0700 (MST)
Received: by dev-rjethwani.dev.purestorage.com (Postfix, from userid 1557719937)
	id 218B3DCE140; Fri,  4 Dec 2026 16:56:49 -0700 (MST)
From: Rishikesh Jethwani <rjethwani@purestorage.com>
To: netdev@vger.kernel.org
Cc: Rishikesh Jethwani <rjethwani@purestorage.com>,
	stable@vger.kernel.org,
	John Fastabend <john.fastabend@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sabrina Dubroca <sd@queasysnail.net>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Alice Mikityanska <alice.kernel@fastmail.im>,
	Tariq Toukan <tariqt@nvidia.com>
Subject: [PATCH net v3 2/9] tls: device: keep tls_sw_fallback() from encrypting its own output
Date: Fri,  4 Dec 2026 16:53:49 -0700
Message-ID: <20261204235642.36653-3-rjethwani@purestorage.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261204235642.36653-1-rjethwani@purestorage.com>
References: <20261204235642.36653-1-rjethwani@purestorage.com>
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

After the TLS device goes down, TX validation can run the software
fallback at both the bond and its slave. The second pass encrypts
ciphertext with the same keystream and can expose plaintext.

Pass unmarked skbs through tls_sw_fallback() and clear skb->decrypted
on its output. Backport the preceding fragmentation fix first:
otherwise fragments of offload plaintext can also arrive unmarked.

Found by manual inspection. On two mlx5 hosts with TLS 1.2 AES-GCM-128,
both the idle and in-flight bond bounce tests returned a mismatched
echo without the fix and passed with it.

Fixes: c55dcdd435aa ("net/tls: Fix use-after-free after the TLS device goes down and up")
Cc: <stable@vger.kernel.org> # 5.10.x: fc6d80eb5044: tcp: prevent collapsing skbs across boundary in rtx queue
Signed-off-by: Rishikesh Jethwani <rjethwani@purestorage.com>
---
 net/tls/tls_device_fallback.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/net/tls/tls_device_fallback.c b/net/tls/tls_device_fallback.c
index b547027cc879..42afbe7e60b5 100644
--- a/net/tls/tls_device_fallback.c
+++ b/net/tls/tls_device_fallback.c
@@ -192,6 +192,9 @@ static void complete_skb(struct sk_buff *nskb, struct sk_buff *skb, int headln)
 	skb->destructor = NULL;
 	skb->sk = NULL;
 
+	/* Ciphertext now: don't encrypt it again */
+	nskb->decrypted = 0;
+
 	update_chksum(nskb, headln);
 
 	/* sock_efree means skb must gone through skb_orphan_partial() */
@@ -371,6 +374,10 @@ static struct sk_buff *tls_sw_fallback(struct sock *sk, struct sk_buff *skb)
 	s32 sync_size = 0;
 	u64 rcd_sn;
 
+	/* Pre-offload data or tls_sw_fallback() output */
+	if (!skb_is_decrypted(skb))
+		return skb;
+
 	/* worst case is:
 	 * MAX_SKB_FRAGS in tls_record_info
 	 * MAX_SKB_FRAGS + 1 in SKB head and frags.
-- 
2.50.1

