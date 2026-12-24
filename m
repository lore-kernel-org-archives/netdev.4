Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798136528;
	b=mq0e9IfWfttgxKFNp4op0Z2GKAk5Y5TqgVksqBIBK9iAlFTA+cRq6ZkSDnTJ7ka+qM9F
	 Z5h9QiPyUu1Nne1GC5fn4UZtxn5lOZTaLEE4ZCNeznZKmf6HXm54NuLbGcdoF4VLXWPg+
	 1UkUy8+i4/ZXMbc1ctWmUVrhIqgVwVc9DDLp0G0P2tutMJmvOahVMIr5hef50lv80UOIO
	 m0GonLi08H8FQW6rT8ag3AMzhqQ1xtF5pz3fx+uuOVmEHFbR8ecaqC8kzPy57DeSZKcEg
	 Hikpr3yiUIXG8qntMA2aG+HXqO7igL0fhDYvhGammGe17/j3JJzfbmIvMTWUHyD36Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798136528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=M4oMmNbBDIqWDtDGtvQKAkoqSmcLTFTKef53Z4XX4qo=;
	b=zEByrHih82gsab0csxpvUVW62+rURVIADcT5PcF82wADni41EwulUH4ZdczxdEKRdrbs
	 S0qhhUrLd5fiEhZB/oGVXysJxZkDr3a7gqjzgVX664i7PKFu5UBbosxWAuHp2dRxFwrDo
	 Y3i4MDMkVeLS3lnErSoh6G9T3Gv/wZcrNtX4NlA/zpr/366bCzKEbVcBv/c3C7lsgbpap
	 C6BbfvznvtkgXaHJusKTTJ2AHEQgh4XYrCkskK+dExBTRo3hwN/Gq2RjA0fFEsmu781QP
	 bxX24RGOyDsgD+xZCTTQj5McWnhHeJw28v+haBn2JmlOCx3oSuzoAjoK5HUUP87VH+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensec.in;
	spf=pass smtp.mailfrom=opensec.in;
	dkim=pass header.d=opensec-in.20260707.gappssmtp.com header.i=@opensec-in.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=p+RLA3lh;
	arc=none smtp.remote-ip=209.85.160.49
Received: from mail-oa1-f49.google.com (mail-oa1-f49.google.com [209.85.160.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13D06606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 18:22:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13D06606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=opensec.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensec.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=opensec-in.20260707.gappssmtp.com header.i=@opensec-in.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=p+RLA3lh
Received: by mail-oa1-f49.google.com with SMTP id 586e51a60fabf-5135e1fcd25so2124420fac.3
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 10:22:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=opensec-in.20260707.gappssmtp.com; s=20260707; t=1798136527; x=1798741327; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=M4oMmNbBDIqWDtDGtvQKAkoqSmcLTFTKef53Z4XX4qo=;
        b=p+RLA3lhN+4IYMYF/HKc2o4T0gaoV4/0Ipi9y7IjHKqkWp5eFCyTt/k751Oghs58x+
         n1oKb9tNqIoAHt1iz5Ip33jMhNoJJ1P6sYi2bKV10zmU5ndTMUApUSWssrz8EbGSjHHq
         uArFsG1NykxEw1DHnf1j0WyUSqgCe2BpWhlDT+vd1Y/fSviVC6Hns/UdhT9BS+MJAZiP
         10IpzJGoiHDIYf/6mhgATK0GGajbixUwQh6sBJQes5ycqZj9MwB5cPxx1yw9nkKPtKBB
         7y3KDy8ghUQ5zBYmHWx8LalAZCfnHXh1SPGqesyiU9Og9MFRgTKL9pwRbou89QD30o9j
         Ma6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798136527; x=1798741327;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M4oMmNbBDIqWDtDGtvQKAkoqSmcLTFTKef53Z4XX4qo=;
        b=WRWEiphZTBycISdhR1K6AZJwTNHxoU38stJAuZKT9E5jDV9ueljJL4AjLVcFvWyTBE
         m3R2F6P8hPZZ7sKYHuLacrvLVMNXHx8jlSexGvNtdOcDPTSF0kmYIF1N0wcxaKv7b2sV
         yZQqcCZgGVUUf9TxAsIdmpJr+HCG+XEDwvlbssUiup3BJINEaIVlPH/IJj3Z8HEZjQ0x
         xcTqwSUfOjLsr3zvm+qmkaBSA+BLF9O7SOf/WG/Mw5oCflZN/tx/HAgZuczW8UFCpsGv
         7RX2ZZaSzCU+8ziFzHLsN6JRBWUNB1BE8ayInO8F0KIRU/WgGeDzTOo2dnKpntsL3xjQ
         Fi7g==
X-Gm-Message-State: AB4q+uFj04QRCibippv8LoGOBeWFPf5ywpXs7MYefTLq585joY9ubM2V
	8ma58CotqUnDsUghhBZZqIZy0adKQYq8AcCS3C28/VVMiPllPDPdHgctVBq9OiktmzkRWsbdbXV
	kgdlnseRiROp9rg==
X-Gm-Gg: AZFdTZfz5VDR6oNuyRs6bvzP59gP61BJoxdmp3xQ6YVoJs22ZmeN6/PDVCrWjdPt/SF
	gUXW3HpQzeyVIIEkFTwCFuumqIx7W0UE8OK6JaOkaW/2zg95ZsCeST/oTDK1UnIIb1fHKU3ght4
	Gwok78l0NvP/a572rSkfWV7cZFvMRcu+sswgmcSrAoUOvy2idQyeu4/JO9CF6Qq+ivTd/D+KWna
	X1dAVUciZxKBGBUvLJ5hA9xXqiNzb50UKu+Z313chsbL4ybLm30pXznxZlELagtP3xy2TMF1xdF
	MdC4ZMrt5+mQKrJ+f+F8IAkyY08owyAM/gJoKgHugzP8Hq90t49xOHRXIDjwa5bgJn0oZNK3RXe
	ObXAFRt88B3S+B3VL9nqZyyR0Z/mriEDGSt58A+FmAgNYAaYxn+Xp8a5nEMDAWmGmw17XgSQU+V
	YEeuJZJ0D4c8LKR+CFGoLrJjSD9bkBE/qFHuicfk7hfp3rKOx6DR4HYq9xPdcvYF8Tf8T/blOks
	tEg5afFhE3zIDu/6RTzqxWLhwUPEpMZ5vsVkJRB/Ra2SJSFAei6cLHEAHMz3rJ7j0X6aqYTMd+d
	Jo8gCZRVGv+ruROUBE0kn9Yqh3CFuJQj1x8mLdRetzxLm7WuYYBOaFBT8elqaZzs2F7b03vLrTk
	xpwV2lNU7rw9mCb8=
X-Received: by 2002:a05:6871:c313:b0:483:67d7:e045 with SMTP id 586e51a60fabf-51a7643f032mr9234273fac.17.1798136526675;
        Thu, 24 Dec 2026 10:22:06 -0800 (PST)
Received: from m66706.contaboserver.net (m66706.contaboserver.net. [207.244.246.6])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-519b4a6e261sm8843146fac.11.2026.12.24.10.22.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 10:22:06 -0800 (PST)
From: "Kushal Khemka (OpenSec)" <security@opensec.in>
To: netdev@vger.kernel.org
Cc: cel@kernel.org,
	kernel-tls-handshake@lists.linux.dev,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	"Kushal Khemka (OpenSec)" <security@opensec.in>,
	stable@vger.kernel.org
Subject: [PATCH net] net/handshake: keep a copy of the peer name in the request
Date: Thu, 24 Dec 2026 12:21:48 -0600
Message-ID: <20261224182148.3562938-2-security@opensec.in>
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

A handshake request stores only a pointer to the peer name of its
caller. For an NFS mount with xprtsec=tls, SUNRPC owns that name and
frees it when the handshake times out after 10 seconds.

If the agent sends ACCEPT right at the timeout, tls_handshake_accept()
can still be building its reply and read the name after it was freed.

Keep a copy of the name in the request, and free it in a new hp_destroy
callback. handshake_req_submit() has early error paths that free the
request directly, so call hp_destroy there as well.

Reproducing this required a modified kernel. With a 2 second msleep()
before the name is copied into the reply, and an agent that waits 9.3
seconds before it sends ACCEPT, KASAN reports:

  BUG: KASAN: slab-use-after-free in strlen+0x85/0xa0
  Read of size 1
   strlen
   tls_handshake_accept
   handshake_nl_accept_doit

It was not triggered on an unmodified kernel.

With this patch and the same delay, KASAN reports nothing and the agent
gets the correct name. The handshake KUnit tests pass, and a normal
mount with xprtsec=tls and tlshd works.

Fixes: 26fb5480a27d ("net/handshake: Enable the SNI extension to work properly")
Cc: stable@vger.kernel.org
Signed-off-by: Kushal Khemka (OpenSec) <security@opensec.in>
---
 net/handshake/request.c | 18 +++++++++++-------
 net/handshake/tlshd.c   | 42 +++++++++++++++++++++++++++++++++--------
 2 files changed, 45 insertions(+), 15 deletions(-)

diff --git a/net/handshake/request.c b/net/handshake/request.c
index ff739ee81cb8..ce487fde9c4d 100644
--- a/net/handshake/request.c
+++ b/net/handshake/request.c
@@ -255,16 +255,14 @@ int handshake_req_submit(struct socket *sock, struct handshake_req *req,
 	struct net *net;
 	int ret;
 
-	if (!sock || !req || !sock->file) {
-		kfree(req);
+	if (!req)
 		return -EINVAL;
-	}
+	if (!sock || !sock->file)
+		goto out_free;
 
 	req->hr_sk = sock->sk;
-	if (!req->hr_sk) {
-		kfree(req);
-		return -EINVAL;
-	}
+	if (!req->hr_sk)
+		goto out_free;
 
 	/*
 	 * Pin sock->file for the lifetime of the request so the
@@ -318,6 +316,12 @@ int handshake_req_submit(struct socket *sock, struct handshake_req *req,
 		handshake_req_destroy(req);
 	}
 	return ret;
+
+out_free:
+	if (req->hr_proto->hp_destroy)
+		req->hr_proto->hp_destroy(req);
+	kfree(req);
+	return -EINVAL;
 }
 EXPORT_SYMBOL(handshake_req_submit);
 
diff --git a/net/handshake/tlshd.c b/net/handshake/tlshd.c
index 7567150c2a4f..e19ebb5d86d0 100644
--- a/net/handshake/tlshd.c
+++ b/net/handshake/tlshd.c
@@ -32,7 +32,7 @@ struct tls_handshake_req {
 	int			th_type;
 	unsigned int		th_timeout_ms;
 	int			th_auth_mode;
-	const char		*th_peername;
+	char			*th_peername;
 	key_serial_t		th_keyring;
 	key_serial_t		th_certificate;
 	key_serial_t		th_privkey;
@@ -43,14 +43,22 @@ struct tls_handshake_req {
 
 static struct tls_handshake_req *
 tls_handshake_req_init(struct handshake_req *req,
-		       const struct tls_handshake_args *args)
+		       const struct tls_handshake_args *args, gfp_t flags)
 {
 	struct tls_handshake_req *treq = handshake_req_private(req);
 
+	/* The consumer may free its copy while the agent still uses ours. */
+	if (args->ta_peername) {
+		treq->th_peername = kstrdup(args->ta_peername, flags);
+		if (!treq->th_peername) {
+			kfree(req);
+			return NULL;
+		}
+	}
+
 	treq->th_timeout_ms = args->ta_timeout_ms;
 	treq->th_consumer_done = args->ta_done;
 	treq->th_consumer_data = args->ta_data;
-	treq->th_peername = args->ta_peername;
 	treq->th_keyring = args->ta_keyring;
 	treq->th_num_peerids = 0;
 	treq->th_certificate = TLS_NO_CERT;
@@ -264,6 +272,13 @@ static int tls_handshake_accept(struct handshake_req *req,
 	return ret;
 }
 
+static void tls_handshake_destroy(struct handshake_req *req)
+{
+	struct tls_handshake_req *treq = handshake_req_private(req);
+
+	kfree(treq->th_peername);
+}
+
 static const struct handshake_proto tls_handshake_proto = {
 	.hp_handler_class	= HANDSHAKE_HANDLER_CLASS_TLSHD,
 	.hp_privsize		= sizeof(struct tls_handshake_req),
@@ -271,6 +286,7 @@ static const struct handshake_proto tls_handshake_proto = {
 
 	.hp_accept		= tls_handshake_accept,
 	.hp_done		= tls_handshake_done,
+	.hp_destroy		= tls_handshake_destroy,
 };
 
 /**
@@ -291,7 +307,9 @@ int tls_client_hello_anon(const struct tls_handshake_args *args, gfp_t flags)
 	req = handshake_req_alloc(&tls_handshake_proto, flags);
 	if (!req)
 		return -ENOMEM;
-	treq = tls_handshake_req_init(req, args);
+	treq = tls_handshake_req_init(req, args, flags);
+	if (!treq)
+		return -ENOMEM;
 	treq->th_type = HANDSHAKE_MSG_TYPE_CLIENTHELLO;
 	treq->th_auth_mode = HANDSHAKE_AUTH_UNAUTH;
 
@@ -317,7 +335,9 @@ int tls_client_hello_x509(const struct tls_handshake_args *args, gfp_t flags)
 	req = handshake_req_alloc(&tls_handshake_proto, flags);
 	if (!req)
 		return -ENOMEM;
-	treq = tls_handshake_req_init(req, args);
+	treq = tls_handshake_req_init(req, args, flags);
+	if (!treq)
+		return -ENOMEM;
 	treq->th_type = HANDSHAKE_MSG_TYPE_CLIENTHELLO;
 	treq->th_auth_mode = HANDSHAKE_AUTH_X509;
 	treq->th_certificate = args->ta_my_cert;
@@ -351,7 +371,9 @@ int tls_client_hello_psk(const struct tls_handshake_args *args, gfp_t flags)
 	req = handshake_req_alloc(&tls_handshake_proto, flags);
 	if (!req)
 		return -ENOMEM;
-	treq = tls_handshake_req_init(req, args);
+	treq = tls_handshake_req_init(req, args, flags);
+	if (!treq)
+		return -ENOMEM;
 	treq->th_type = HANDSHAKE_MSG_TYPE_CLIENTHELLO;
 	treq->th_auth_mode = HANDSHAKE_AUTH_PSK;
 	treq->th_num_peerids = args->ta_num_peerids;
@@ -380,7 +402,9 @@ int tls_server_hello_x509(const struct tls_handshake_args *args, gfp_t flags)
 	req = handshake_req_alloc(&tls_handshake_proto, flags);
 	if (!req)
 		return -ENOMEM;
-	treq = tls_handshake_req_init(req, args);
+	treq = tls_handshake_req_init(req, args, flags);
+	if (!treq)
+		return -ENOMEM;
 	treq->th_type = HANDSHAKE_MSG_TYPE_SERVERHELLO;
 	treq->th_auth_mode = HANDSHAKE_AUTH_X509;
 	treq->th_certificate = args->ta_my_cert;
@@ -408,7 +432,9 @@ int tls_server_hello_psk(const struct tls_handshake_args *args, gfp_t flags)
 	req = handshake_req_alloc(&tls_handshake_proto, flags);
 	if (!req)
 		return -ENOMEM;
-	treq = tls_handshake_req_init(req, args);
+	treq = tls_handshake_req_init(req, args, flags);
+	if (!treq)
+		return -ENOMEM;
 	treq->th_type = HANDSHAKE_MSG_TYPE_SERVERHELLO;
 	treq->th_auth_mode = HANDSHAKE_AUTH_PSK;
 	treq->th_num_peerids = 1;

base-commit: 4fce10a18a46651e1994b112e8fb44038d1c02b3
-- 
2.53.0

