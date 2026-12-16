Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797406094;
	b=Io181ADSFDycTDjewpy1hKtpfNyyBnb9ifvsWQTRq7L36M6MEwGgaQCnCh7mWLMm8OWQ
	 JnP2EJnuOVEQrL0FhqiyLRakqoMPACmwP3i4V4z3ps+7ghSp43CKb+Oi3T41tWZxuf5AU
	 GOaSgOXyTnuAwKIotF/L1aECjOSbqigSgmoZMKCOfztqBI/h8xRyR4/0cc8lNc5urz327
	 mgl4Yf/kN3aaD5KSSr589HXlephgrtnjXbVj3D8VeNTLfQukEI529vX/idGN8mhzhJKhO
	 ULkeOG/5Sg3aHeIZ4ZFAjAiNelmrw7qu4sEz+0FVOi3b0A8ab8i+VFYOI55767hqPnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797406094;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=/9SxIXBvFOyTKnB9PXV7t1/rCoZbdXsAaNsDwWzm1Cs=;
	b=HOVVlxhn1hqun1S3rW0ygFjxH2zksP/aqUH9OA+e0ObKKWv4EcKVF8IdYP8naKeROrs5
	 uLUgCOneQjIxgAeo/Yyz4J7go5l7Nnygazg1GSvCgs6+hhOGx0uMXSNCS+o6NQjmJJH6n
	 DUIDWv1+bxWTIMo7kQKqnYMyNaoIeTOvCYfzUtYN9x0liQD0XkLxbX6bF5GiOWSxYH6NG
	 bFFtVmnx30382CqaJfaYiPBbqh46MBqrd/El+cwhqTmz/6pWv8dvElTvUxuR7+8ik6D26
	 ORCySXyusI3gv0Z6ZDqG9axag6vJj5NAnMF5730YLdSc7ECRT/dS8JnFsinY8Fx4zlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=R4avRe3o;
	arc=none smtp.remote-ip=209.85.214.197
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 439EB606A329
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 07:28:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 439EB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=R4avRe3o
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f05c68629cso17904255ad.1
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 23:28:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797406093; x=1798010893; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/9SxIXBvFOyTKnB9PXV7t1/rCoZbdXsAaNsDwWzm1Cs=;
        b=R4avRe3oyw3diypQ6VDn2n7ZI0xHO28Fh1UvZkpR2pwmeT2itmZ/5sZgZ093Uq90wf
         h3qygoQKB4NiPO0ia/C/GMMSo4ZZj3BWAq7o9OvZUgP03IP7rjcjkmA/K18z5rQ8ng2X
         Yg5A2GsDL/ov97+R7rcI1wixwppVBP6H4ljQhDfCAsHCI/1uyT9EFEZdkJiX4kn2kyX6
         z998MqW28wrZXRnwhAaLTt+AR/VOjJChsVzer3abpWBnCAIziCEIDeULKJ4pNomnXYjs
         C1UcpItqwHSUJINsNaNdlT/u4uq3jy4SAs+aZcU79HGO1cFP8lg/ZYVryQc+1/UvXBQM
         EtZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797406093; x=1798010893;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/9SxIXBvFOyTKnB9PXV7t1/rCoZbdXsAaNsDwWzm1Cs=;
        b=dPDi7KfWGPLixagxC7b5cFL+NXFdgGMs74UsHGCJQ+XWTIQL633BGtW2UxZ+7PADdL
         WLyoS4dSdKlj+4ZFZdpYixKZMzgo0yHprdKv+WvAiiMm8t6Fnr9zKTitP/DW2lBJXlyT
         d/5HFnS+67T2V9LD91dAeeSob+e7EfE3FhG8tO+OaRm1RaRQo7Rcj7f/S+wzp0XrKigC
         xBDqFKwJCZm5ErtirgpXkLik2+jszusEwm6FGkBFTlZ5crQVBW0h75pJPNiGP2g79N46
         6phFEPpu5OxqiLDSwx2hX+WsNqoXPy0udA5Dii05rPGcGaEiybTEho+Toaw7yHdy6JCy
         dfaQ==
X-Forwarded-Encrypted: i=1; AL+hErFXJRX9WFzjAl0HgQ8EX/lLNN+iJ9WKWP+ppADiwCV2CJGfcTVh1Xuyo9YdUAqgZg2N52MBVo4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDwoIcJBbr3uLIU3zd2ysmD7j80t6FxezJFbLu2ZaNkIjQQIjl
	OvcZT4AJYeVtqD/Af1l+Tb40IUgft/M1kUnJAS9AyneJ7qkfTLO/Yt/7XN+pAlatSj3n58FmCh+
	v0E8nrg==
X-Received: from plbbd12.prod.google.com ([2002:a17:902:830c:b0:2f5:253f:7362])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a17:903:440c:b0:2f3:c6cb:2484
 with SMTP id d9443c01a7336-2f52123940cmr13151635ad.27.1797406093481; Tue, 15
 Dec 2026 23:28:13 -0800 (PST)
Date: Wed, 16 Dec 2026 16:27:11 +0900
In-Reply-To: <20261216072809.1914227-1-kuniyu@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216072809.1914227-1-kuniyu@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216072809.1914227-4-kuniyu@google.com>
Subject: [PATCH v1 net-next 3/6] tcp: Forbid SO_BINDTODEVICE and
 SO_BINDTOIFINDEX for SO_REUSEPORT listener.
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>, 
	"David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>, Kuniyuki Iwashima <kuniyu@google.com>, 
	Kuniyuki Iwashima <kuni1840@gmail.com>, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

SO_BINDTODEVICE and SO_BINDTOIFINDEX can change sk->sk_bound_dev_if
even on a SO_REUSEPORT listener.

inet_reuseport_add_sock() groups listeners that have the same
sk->sk_bound_dev_if, and reuseport_select_sock() distributes
incoming packets across all listeners in the group.

Since TCP does not implement sk->sk_prot->rehash(), changing
sk->sk_bound_dev_if after listen() leaves the socket in the old
group with a mismatched device.

In addition, the following patches will assign a score to each
reuseport group based on sk->sk_bound_dev_if and sort the groups
in lhash2, which requires sk->sk_bound_dev_if to remain immutable
while listening.

Let's forbid changing sk->sk_bound_dev_if for SO_REUSEPORT
listeners.

As done for SO_REUSEPORT, we still allows setting the same ifindex.

Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
---
 net/core/sock.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/net/core/sock.c b/net/core/sock.c
index 1d5dfdb911a2..26d69057886a 100644
--- a/net/core/sock.c
+++ b/net/core/sock.c
@@ -645,6 +645,13 @@ static int sock_bindtoindex_locked(struct sock *sk, int ifindex)
 	if (ifindex < 0)
 		return -EINVAL;
 
+	if (ifindex == sk->sk_bound_dev_if)
+		return 0;
+
+	if (sk_is_tcp(sk) && sk->sk_state == TCP_LISTEN &&
+	    rcu_access_pointer(sk->sk_reuseport_cb))
+		return -EBUSY;
+
 	/* Paired with all READ_ONCE() done locklessly. */
 	WRITE_ONCE(sk->sk_bound_dev_if, ifindex);
 
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

