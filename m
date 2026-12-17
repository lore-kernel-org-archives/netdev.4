Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528429;
	b=px7ldhyBHwyQkYYNz9HWuMwSRGC8rgjUlBs6a7i0XSV9jg7QfQgop2IRrtaUyLKJqKfW
	 clyJB301jPSyXzTnLSzksxqEk6eSZmnwMnbmzesAYnv1SVVTMuPoGRfArR5DTQXDfLX7G
	 446coujGe6RaN67Y5yxQqzjlzW7OgbBnuGgUJ0cmAFKj8OgcxIV4uh8sC/y85yzjc7uFI
	 U/FseSYvevJAaq7pl0TOFE6TFXSek+MnseLJ/FwAWKQ90SVe0TZklX6MyTK0ISt9cSeue
	 C0Vnt4lnZTSItHxNjhUqTZj6HW5WjU5YhdR7rBrLdezAMh6tZF7PcJmUY5f6kOgsjXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528429;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=X/rDAVr6+D7D/YEbcmyeWQT0hJdo2PyaaYoWeoiJHK4=;
	b=gfhz7jPNBUfLs+0RycZAjyjlYyGVy54waxOxZiuL/o7mlIMYJkxOOXKyiyXszcdhs28e
	 L0AcIee48t1HIEVfGXEWnvrRoYTrSq3nhxbcCe1jn72DhM+KyDOrP5zbkS8hHPsrnSPsS
	 lZLMWpGGfF6kqgfthqqTPi870ZhgYNMz+uMViix/hJpeP7qmzgueTr7l9nD7aDCrxoqN+
	 14q84weJoTqeUi+tvpOGe6OuiBKyNjR5ZbBjNWvbkkSgC7s4CQNf3gjVv62IFLTVgyPN0
	 awpaQt8woEL9Asg9QPOUuTbOoKr+KEIzziQy6hJzipEfe1jzN4yiQcDFqbRqwEDFQAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dk5lGAxh;
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C679606A32D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 17:27:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C679606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dk5lGAxh
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-5569551d19dso13647321cf.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 09:27:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797528428; x=1798133228; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X/rDAVr6+D7D/YEbcmyeWQT0hJdo2PyaaYoWeoiJHK4=;
        b=dk5lGAxhyJ+C+0Y9qBgM8S7FrpHzBUO4eO5ZIJwIZKuYOPFZVmpBa6+acT9zGBamrS
         qjBM+3FLnQXpxBOd9rbwYOYmOuuhz4VLGnONuoREJjsHFJcVm4El/AxNdfX2+BK8Jdet
         KKdekd6pn72UYOsTatHIrL/s9J6cj545b+aC46ajd9cK90sfip5sxFN+ss/9N3OU6poe
         7dFPj8/GU5aJFWwR3E8DhpTgWcCBNnEDz5/6EFXK9xW5vqsTeXnCIYNeX2mQrE3ndy02
         QDqLjP9iguQJ4ssCxllPg9pY/lcGTbtAvFTS/XXtOZ736bDZ5oxFyPfO1JuaI14s0paD
         u3Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528428; x=1798133228;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X/rDAVr6+D7D/YEbcmyeWQT0hJdo2PyaaYoWeoiJHK4=;
        b=xsVMOG2+2KduyB4Mq+iiJENQPLbWg9pNXVeRRidIA6O/ySQsXVrmBA97biqRtZXlZ2
         +SAUHpacR9cy76BjTZHAJVO0JN9PEpN0PZjd4qxc43x/teiaK59uEccVie+gqNRkcSWF
         zmpM8PjRJRSWgvrEmEY+n7j6hvxteeDlweW3YzoKyKdPrYD82jJBYcQUXvxPhdApEW92
         vg8M50TVxkFDX2ufKzZfPyjElQhLmxo4HMrjgw4SCGSRYJSfwOTx97wblhjIiYQISb1W
         DytD/onXfTYWNzSn+fc1qE32iOcyZcJzvwgUwYX0SecOoe0ZUauOrR7dEnXp66BWKcsR
         zKpw==
X-Forwarded-Encrypted: i=1; AL+hErG51Rcon+8xzMA7NYLlQ6rEdhPismBjayQuTaU+tO0o+7JcMB1joi08De1PFcS8iD1NNfXxMyQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGezVwiThRD57XJAoOyD/+hE/TiVKFOURD/VAWUspPzedMh0qR9
	5ZTZOP8CdaIcLhHxLBQH0Ri/K3j5yoE5dvBoJYzfDhZ//S2zLs4VeTzq
X-Gm-Gg: AZFdTZfbKWPtXvZHGTPTQK0InaCFg4MBekYr0O8RdgtpsxC8HgbcGEhGNZlKm1PvPbn
	xksan02Fj+KvAf+Q4gd+3bO2m+5FmbClkZTkS63tjch38M7ROfNlnQ6noCf3MtMEbeRl+PX8F/n
	juoEtUfuK8nsStdgpgX96BD3n1W5zmC/OWHaJBXQOcHLdgfwzXXrVrKCywnDXe3Pnw2Nyh/21Va
	76osCTJdmZSJOtkAAMXRaEi0CwWghU3IbouTgJufOjWDslOc8rwOXUpuQWExfc8Y7L7K97kfLeJ
	UhztsN+pI5+vb23V0G56xph9pqoe+854uVFGtl1gZac49U2C/48EfzlD1CrhlSw/tBizBBVPLQg
	lJWT0H/bYpxFNT3uTXibBkR2pbGALdFC8QKf3nhojRpIzEFgWNc/c6Hznm86Xonp5S10iwOlzVu
	LPCJzUOwUFYcDgyW42OyhS6B9kfUDSh78l8lcfUUWsMaQ29WDtD5mwfNMQ8OklgVr1a9xpG4uhh
	4mgHnmUjCPrKMfa4XrbpFkBXRf/MDL3/Ug38S9mfmokMA87hZVRsZV1Y3xJv3PMsl7BHb7YLfd+
	LEj5/IMg2J89i7Cmwa9a1KxYKcee757uUi2hTDa89A==
X-Received: by 2002:a05:622a:5e09:b0:55f:cf8d:7d42 with SMTP id d75a77b69052e-56048d8fea6mr66635661cf.32.1797528428512;
        Thu, 17 Dec 2026 09:27:08 -0800 (PST)
Received: from localhost ([2a03:2880:30ff:71::])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e09dd98sm49536881cf.10.2026.12.17.09.27.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:27:08 -0800 (PST)
From: Mykyta Yatsenko <mykyta.yatsenko5@gmail.com>
Date: Thu, 17 Dec 2026 09:26:46 -0800
Subject: [PATCH bpf-next v2 3/6] net: Move sk_bpf_storage to the
 sock_read_tx group
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-sk_storage_prefetch-v2-3-20d342ea2f4f@meta.com>
References: <20261217-sk_storage_prefetch-v2-0-20d342ea2f4f@meta.com>
In-Reply-To: <20261217-sk_storage_prefetch-v2-0-20d342ea2f4f@meta.com>
To: Alexei Starovoitov <ast@kernel.org>, 
 Andrii Nakryiko <andrii@kernel.org>, Eric Dumazet <edumazet@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Jakub Kicinski <kuba@kernel.org>, 
 Neal Cardwell <ncardwell@google.com>, daniel@iogearbox.net, 
 kernel-team@meta.com
Cc: Mykyta Yatsenko <yatsenko@meta.com>, bpf@vger.kernel.org, 
 netdev@vger.kernel.org
X-Mailer: b4 0.16-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797528419; l=2196;
 i=yatsenko@meta.com; s=20260324; h=from:subject:message-id;
 bh=FfCUz2lUIIXvUaK3PKC5tygunNc/Gd6/iZzJFcuZlGM=;
 b=lBWPAKQklCOylIThDGIaW8CXBbTHAVrcwSUDe/R8MFhODeBQhiHDwTUuECiasnqoUVYsT8kZg
 9RzToT5yl19DUU5My/cq3grzjHzmkYSHX2fD4HQVMS94CEPpEYYaz1+
X-Developer-Key: i=yatsenko@meta.com; a=ed25519;
 pk=1zCUBXUa66KmzfjNsG8YNlMj2ckPdqBPvFq2ww3/YaA=

From: Mykyta Yatsenko <yatsenko@meta.com>

Egress BPF programs that use sk storage read sk_bpf_storage for each
packet, and the next patches read it before each TCP transmit. The
field is in a cache line that the transmit path does not use otherwise,
so these reads often miss. Move it to sock_read_tx, which
tcp_sendmsg_locked() reads already.

Signed-off-by: Mykyta Yatsenko <yatsenko@meta.com>
---
 include/net/sock.h | 6 +++---
 net/core/sock.c    | 3 +++
 2 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/include/net/sock.h b/include/net/sock.h
index de23cdc894778..bec5a4424bb0b 100644
--- a/include/net/sock.h
+++ b/include/net/sock.h
@@ -514,6 +514,9 @@ struct sock {
 	u16			sk_type;
 	struct dst_entry __rcu	*sk_dst_cache;
 	netdev_features_t	sk_route_caps;
+#ifdef CONFIG_BPF_SYSCALL
+	struct bpf_local_storage __rcu	*sk_bpf_storage;
+#endif
 #ifdef CONFIG_SOCK_VALIDATE_XMIT
 	struct sk_buff*		(*sk_validate_xmit_skb)(struct sock *sk,
 							struct net_device *dev,
@@ -586,9 +589,6 @@ struct sock {
 						  struct sk_buff *skb);
 	void                    (*sk_destruct)(struct sock *sk);
 	struct sock_reuseport __rcu	*sk_reuseport_cb;
-#ifdef CONFIG_BPF_SYSCALL
-	struct bpf_local_storage __rcu	*sk_bpf_storage;
-#endif
 	struct numa_drop_counters *sk_drop_counters;
 	/* sockets using SLAB_TYPESAFE_BY_RCU can use sk_freeptr.
 	 * By the time kfree() is called, sk_rcu can not be in
diff --git a/net/core/sock.c b/net/core/sock.c
index 5ed63d2d8976f..3d0a75fa40c56 100644
--- a/net/core/sock.c
+++ b/net/core/sock.c
@@ -4692,6 +4692,9 @@ static int __init sock_struct_check(void)
 	CACHELINE_ASSERT_GROUP_MEMBER(struct sock, sock_read_tx, sk_protocol);
 	CACHELINE_ASSERT_GROUP_MEMBER(struct sock, sock_read_tx, sk_dst_cache);
 	CACHELINE_ASSERT_GROUP_MEMBER(struct sock, sock_read_tx, sk_route_caps);
+#ifdef CONFIG_BPF_SYSCALL
+	CACHELINE_ASSERT_GROUP_MEMBER(struct sock, sock_read_tx, sk_bpf_storage);
+#endif
 	CACHELINE_ASSERT_GROUP_MEMBER(struct sock, sock_read_tx, sk_gso_type);
 	CACHELINE_ASSERT_GROUP_MEMBER(struct sock, sock_read_tx, sk_gso_max_size);
 	CACHELINE_ASSERT_GROUP_MEMBER(struct sock, sock_read_tx, sk_allocation);

-- 
2.53.1-Meta

