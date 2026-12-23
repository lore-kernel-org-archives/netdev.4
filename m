Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798039829;
	b=VHHQpzitNgm660ZTyUI901yutUsl5Kyq/r2114nHWHPfQDoV91rTEEL6BVVw/2IzxnFe
	 5rpYEUJ5oRSIAGdki9bN4wkwh/ANgA4b5IER/irV1QnAlf4PoX44yB02CgaOPyPGirxvU
	 9U6EwkpRNsz6BKTuk/hhCN3X2u2bOv7BbdBpIk7OsJc1tJmu1IcMGYOBOihz58jsTkYuo
	 dj3N6T4T9Z7KykKE+mEKfqaa+WywsgzsLRV1NhgbIf1ryG2UtxJtgmjNL5icOFmn/i+tM
	 NaRIGUNU8kkixjqRLpc3aNmlxhQPao4RRRRZye7167gxqqVqtDGi8StRY0YXUbRh+yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798039829;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=QqcgmQQu4FXKKr7oyAg6QPLWaTJfi8GZdKdoLsUhclA=;
	b=eyCYX+yd6X7zVxLOnKZ2VWxdhavkcncrVRX0pmwDTRvCtIda+z7i1NU/krQLFBkiATbU
	 zIJQsUu6FxYTB43RPCpkm4OU3fAXZlUeByJSAaDVu5EuDJJI35fhvZCS9DTW4i8EnQt/W
	 UoNPE7EHbcsVLqKqXUzmdpvaNM7w/9gOxa8lCnAPUb5hvWkoHR3q3/C6Zd2YshL1tXOTl
	 XeyEM/U9qorp03ku0mCaFjO8Tdnm9IZlmDMnqEs6VMqJdAwtS8QGR655soDQrtHI8b82l
	 eWbCIYeWOHuH+FGjBnxNvVk5fdtSqeGi/u9gY704jhvRhcwhlznK5XPCFiJ9TPur/Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TaQxN0zU;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 831A5606A333
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 15:30:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 831A5606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TaQxN0zU
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso14653465e9.3
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 07:30:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798039828; x=1798644628; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QqcgmQQu4FXKKr7oyAg6QPLWaTJfi8GZdKdoLsUhclA=;
        b=TaQxN0zUHJShaMFdQs71wZM2j6DJlMdlOtI6asr/MDdBfds6w+4xCYJKHii26XuW2e
         KIFy+RfhYoDqtHz0s9qnq1bPTssn/nOGf2BZtAZXiIcnKjF3bfCggiOsxLzXFvKsZcFh
         c5BsiO7bD6PyZMdSFXagTyzg/ZKkj6z6FDBFRiqnbA7muR5Fs83lArf8LRUqZLbIij7o
         3sCtBPImzpVum4wQxsqXn2cqrDtlcJYZwTpNZS2zGQzxNiqNf1ZeQqiYsAYx0q8SRwzG
         jXzpqRU1O9qCXLcvlI07cWI89aLQ1EgiVaFw28YniOff8joQD5nUsyjG4x1YveoEyqo7
         mXVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798039828; x=1798644628;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QqcgmQQu4FXKKr7oyAg6QPLWaTJfi8GZdKdoLsUhclA=;
        b=QtLc0XzQv0/B7zMrjyhZQ0/2icOU27lhxj22+PZwe60vDAX08OBb5I9zUIsO34LujM
         cBtWn1jBsb2kEddaPHMm89GUTZPmqvFau9P4Pkgcw01YiHPXH8mJSuPbMOX0AwkB9XUy
         hpXsjD10QlR2nXHGW0dvjhtEafee178/7gc7QXqoyTNXNR4bvwlOBaUTsGmXa1pT5Ydb
         uwBN7hHQI+KB0QH8d+W/LofnZHB8RZTbKSXIcuy35LHAh6TNduyu0E7JqdXlLicuGSq5
         uMtZP3tVPZVLVxgApJ09I8HcjTF1tZxLGhdUAmto5g0CDXnmS6vJ0ZuETq9CVjVk8mLu
         IpPw==
X-Gm-Message-State: AB4q+uGVFYmu11ES783oF1s1VyzQWMytSYIOAd8o3jbLAPxHR8Fv6RsO
	dWQgylOJ8EYMCaRs3C0GREm5UML5xk3elHEJBnf7VrOSlyiFl5FWf0XsPMv+ztqX
X-Gm-Gg: AZFdTZd+YX0Tf3YoMSETTQRdVgtgTPtcAtCuU1NJpr9lq65d3o+2qlu8cTWAUQKwh17
	VtLwEh4D3BcO5izu8Vdgjde1+CzT8rg1dI3IoLmdmvW6SgIAMAeJHmMp34DTV8fzIL+4883XMR5
	Iq9yTYJobIbpBgHDapeLE5r3AVEuRVZ4uuLcqBVO8TfqSjM1kdbnGSKE4nGNJL4ZKW1OxPAtDxD
	8jnTBM3fJ1nQ4IREcTEaUP/QEUx5ndWRfG1Q25d2+dUTYWrVVwDoKJvIxjWLdHBXjznIDt0Ev6m
	E6vlw3YqoJ7pMa4/LL2PvKcpOuA+yRXtY3U5JHYT3axS37ATjaU4sXq1L5mo6KyLe+O9RFFPUY5
	ce0Yv+JjsELEQQB4zrpC6qCz33DEhEzKJZ6Td1QCEQft8mFoGFPIqPmYng0bHoKVnjl5r9oNZi7
	78XUB/lgh8EBRu5E8li0JNSruaUccFz8w18RfAQf5x38NEkn+35wlrHW2O8JaX+aZ4IvLfUbAla
	F4Bi4fpL3QX1PcoTME6VBQ9f7CVUVdH94i518UTs2ybmHPZVSA/8o1QSEDtYUUHtwXPO5YEPcXg
	9TxIqYIifvjCUEh2bBduDsYsIEavj0BZmCv7w459+taqlMmNWK+D59INkX7MA/ntEOuW2hmq0yT
	etZrHwP12NQLWwtYT4pQGl7WFK9yMFiS8rxGo321UBr2SY4vBC/A+FG0Qf8aK/49ynIqxN9ewKn
	ZaMUfmutsc1hFAqjaKN9OGbSAGJyaKIr0=
X-Received: by 2002:a05:600c:4e89:b0:4bd:b7cf:b1cb with SMTP id 5b1f17b1804b1-4bdcf8cc990mr112222485e9.20.1798039827620;
        Wed, 23 Dec 2026 07:30:27 -0800 (PST)
Received: from localhost (79.103.16.154.dsl.dyn.forthnet.gr. [79.103.16.154])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f8c51sm381346125e9.6.2026.12.23.07.30.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 07:30:26 -0800 (PST)
From: Asterios Panoras <asteriosp98721@gmail.com>
To: netdev@vger.kernel.org
Cc: edumazet@kernel.org, kuniyu@google.com, pabeni@redhat.com,
 willemb@google.com, davem@davemloft.net, kuba@kernel.org, horms@kernel.org,
 ncardwell@google.com
Subject: [PATCH net] sock_diag: add missing netlink_ns_capable() check for
 SOCK_DESTROY
Date: Wed, 23 Dec 2026 17:30:02 +0200
Message-ID: <179803980243.2731582.16893190841696331558@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

SOCK_DESTROY lets a process with CAP_NET_ADMIN close sockets that belong
to other processes. The request is sent over a netlink socket, and this
is what "ss -K" uses.

The permission check is in sock_diag_destroy(). It uses ns_capable(),
which only looks at the process that sends the request. The netlink
socket may have been opened by a different process with fewer
privileges, and that one is not checked.

The same problem was fixed for other netlink code in 2014, in commit
90f62cf30a78 ("net: Use netlink_ns_capable to verify the permisions of
netlink messages"), which also explains why both processes have to be
checked. SOCK_DESTROY was added in 2015 with the old kind of check, so I
think it was just missed.

Fix it by using netlink_ns_capable(), which looks at both. It needs the
request skb, so pass it to sock_diag_destroy() from the TCP, UDP and RAW
code.

"ss -K" works as before. It sets a destination address when it sends the
request, and in that case only the sender is checked, see commit
2d7a85f4b06e ("netlink: Only check file credentials for implicit
destinations").

I tested this on the current net tree with User Mode Linux. The test
opens a netlink socket without CAP_NET_ADMIN and then sends the request
with CAP_NET_ADMIN:

  before: the request is accepted and the target socket is closed
  after:  the request fails with EPERM and the target socket stays open

The result is the same for TCP, UDP and RAW sockets. When both have
CAP_NET_ADMIN, the request still works. I can share the test program
privately.

I also ran "ss -K" on TCP (IPv4 and IPv6) and UDP sockets. As root it
closes them, and without CAP_NET_ADMIN it fails, same as before.

I did not find a selftest for SOCK_DESTROY. I ran two that use sock_diag,
net/af_unix/diag_uid and net/mptcp/diag.sh. The results are the same with
and without the patch: no failures, and 3 checks of diag.sh are skipped.

An AI assistant (Claude) was used to help find and fix this. I reviewed
the patch myself.

Fixes: 64be0aed59ad ("net: diag: Add the ability to destroy a socket.")
Signed-off-by: Asterios Panoras <asteriosp98721@gmail.com>
---
 include/linux/sock_diag.h | 2 +-
 net/core/sock_diag.c      | 4 ++--
 net/ipv4/raw_diag.c       | 2 +-
 net/ipv4/tcp_diag.c       | 2 +-
 net/ipv4/udp_diag.c       | 2 +-
 5 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/include/linux/sock_diag.h b/include/linux/sock_diag.h
index 110978dc9..76d3b9bf6 100644
--- a/include/linux/sock_diag.h
+++ b/include/linux/sock_diag.h
@@ -95,5 +95,5 @@ bool sock_diag_has_destroy_listeners(const struct sock *sk)
 }
 void sock_diag_broadcast_destroy(struct sock *sk);
 
-int sock_diag_destroy(struct sock *sk, int err);
+int sock_diag_destroy(const struct sk_buff *in_skb, struct sock *sk, int err);
 #endif
diff --git a/net/core/sock_diag.c b/net/core/sock_diag.c
index f67accd60..0308b1df0 100644
--- a/net/core/sock_diag.c
+++ b/net/core/sock_diag.c
@@ -309,9 +309,9 @@ static int sock_diag_bind(struct net *net, int group)
 	return 0;
 }
 
-int sock_diag_destroy(struct sock *sk, int err)
+int sock_diag_destroy(const struct sk_buff *in_skb, struct sock *sk, int err)
 {
-	if (!ns_capable(sock_net(sk)->user_ns, CAP_NET_ADMIN))
+	if (!netlink_ns_capable(in_skb, sock_net(sk)->user_ns, CAP_NET_ADMIN))
 		return -EPERM;
 
 	if (!sk->sk_prot->diag_destroy)
diff --git a/net/ipv4/raw_diag.c b/net/ipv4/raw_diag.c
index 943e5998e..fe4e4a890 100644
--- a/net/ipv4/raw_diag.c
+++ b/net/ipv4/raw_diag.c
@@ -202,7 +202,7 @@ static int raw_diag_destroy(struct sk_buff *in_skb,
 	sk = raw_sock_get(net, r);
 	if (IS_ERR(sk))
 		return PTR_ERR(sk);
-	err = sock_diag_destroy(sk, ECONNABORTED);
+	err = sock_diag_destroy(in_skb, sk, ECONNABORTED);
 	sock_put(sk);
 	return err;
 }
diff --git a/net/ipv4/tcp_diag.c b/net/ipv4/tcp_diag.c
index 67a21b3cf..6c64822a0 100644
--- a/net/ipv4/tcp_diag.c
+++ b/net/ipv4/tcp_diag.c
@@ -649,7 +649,7 @@ static int tcp_diag_destroy(struct sk_buff *in_skb,
 	if (IS_ERR(sk))
 		return PTR_ERR(sk);
 
-	err = sock_diag_destroy(sk, ECONNABORTED);
+	err = sock_diag_destroy(in_skb, sk, ECONNABORTED);
 
 	sock_gen_put(sk);
 
diff --git a/net/ipv4/udp_diag.c b/net/ipv4/udp_diag.c
index f4b24e628..93d566e90 100644
--- a/net/ipv4/udp_diag.c
+++ b/net/ipv4/udp_diag.c
@@ -198,7 +198,7 @@ static int udp_diag_destroy(struct sk_buff *in_skb,
 		return -ENOENT;
 	}
 
-	err = sock_diag_destroy(sk, ECONNABORTED);
+	err = sock_diag_destroy(in_skb, sk, ECONNABORTED);
 
 	sock_put(sk);
 

base-commit: c7e9456f54e0ca943a63b627386add955565b9fb
-- 
2.43.0

