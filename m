Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796103737;
	b=DXyW5trFNg5LnTcvS+JqPFSZEG52YGbwtEl/uEoJihGB06AMOdt62JVzNXtp0X6jwa6N
	 v/afpbDvSkOQgvnyFF86tcrK2hE09P1f2rtzq4PTioxBNjyF9074NeL8il1u1/1pZ71i6
	 7UN6y86i1l4fFgUspryNQH4jyfu27VXLm0rIhmLmEOAeHmgau9P9Mgy5/x7DZA/MxwZqz
	 LQeadbu+FV0y7LW3ivGCF+ooEc2YqYbaUwoSP/NlO+GQJ0sFJCemPfdPbjNM8i9es9Eey
	 G9MVsM+bzXdBJ4Ka2UESnPfJkvs1g5tt9BFXOqhdSFmqWlTJwU3TBYZ6H5EYd05Wajg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796103737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DVOp2/7oJMuYun1sdEFIyfg90A4WOwXDvKg4uTyJrJg=;
	b=V22zINFHG1BaJA1L6kFB78TcydhYtfiom6Xcjp+XHTzKepLkzVLnZzbvLJVlchp6q5UK
	 DIUzUnc7M7/dYFoBSmcCvroKorR1dP7ksjnYsrYmkbPwTA6n5vO+ptkoO2tRz6YXoI6ct
	 iABI8tosr7DpY6l3k1KmVgohm9GP7SRNlUi/2QwIWSaW0poHyUHyThsOcVl6ttS6H6O9o
	 RHL1asC4369AxzDTD4VPiGHOufUFIy0kwlg+pWD1tl5NXkAvgY+qDZV1NtW3gp3ekIJW9
	 oLm+3l4VVFwyy1JTwC68FGZjPfsAm3WkHWoLlI7SDA3Ykd3L7Pb81r2WU4CXs7GkURQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uWdtWHek;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0F63606A320
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 05:42:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0F63606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uWdtWHek
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cdb628232d2so6216031a12.0
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 21:42:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796103736; x=1796708536; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DVOp2/7oJMuYun1sdEFIyfg90A4WOwXDvKg4uTyJrJg=;
        b=uWdtWHeki7fc4n0hggl1b/YmVrv1faZ++YiXSMuCpJoOeGpv5UjoF3ymnVWnjNd41G
         UlUJe7krbRalT6HOaxL81HyC6nnmLGvYIdcW81cVbq1q77U+cs/0oIK+Dxal0m2UNWVS
         79QwHcRe/6pl+hdIN/DbjQIvHTMuLi/OAMTei0yEOhqCm3EYYkKDfXIuQPUrLjNd/ghb
         ZUAsIjD4jt/Un+y3TPLcPpOf9PzXGIwwsTwJMBoPW2EYi3Aa4Fn0qej4pz9RQ81O0pT9
         i2sPqf1m0RcNquMDl8fLfnkQ95v9XNoI82odKxp1htt8PiYralQbXGrdARD0AAWYfC/x
         QRPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796103736; x=1796708536;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DVOp2/7oJMuYun1sdEFIyfg90A4WOwXDvKg4uTyJrJg=;
        b=ALDDnI6jvh4Ev0G0d+F9HFumYtg4vQ2EmSZdf0BCF2X8Jq4xpFhTsstyz2DHPiEyxx
         BvKjzzh+0F6TPWX6S27dmSKdfcSYOIM4LNGUVQnypemcozd+cGr/evmYW3zbk9Yx4Gcf
         z/X93FmCIyrdOdsF+jmUwOda0/nGkFqHw0IjF4H1kAyysK55NshhVWyF9UCNi2t8n/mK
         NJXNxqunfCWYsSJOqwVs4cC9en6gjrJWYywxIYZb7fvg6nzhMFUVdbxSOS+SLKGtbqwS
         iYYuuYI+0oS0lDJ/Tqp2RWEJdszv05mkKNbLFlJzGINEA3UFyHQFHhIRDc2UQB0d0a8H
         ZFTw==
X-Forwarded-Encrypted: i=1; AL+hErEpYaH1V2FYG3dtwf7GchwS+ojezdcTnVZDIUXnri6if+DehJUq1kUHG2inKP+WQ75rrT+34yc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+yMQYrUbX2VwtXJPZuA+41e6jRMHq7M3GsPVnbTlKT/IyT+qFu
	kWViD0C81Vn395vY+XHiM3UJApM9qq6ygKF7US4WSqUWv4GtdlH6bCcN
X-Gm-Gg: AZFdTZdI2BE/SMkp0XxCaqqnuyYlItR8jhoEXMEVEO62aQTCY73g+t+POkHmt5RHVTL
	387OQAF1NKkwFz78hnz4ixRgzQ4S7SkLkQiKMuecOhd6i1mIRbpxl8emgCCQBRXIfrwGMoDYOQ2
	FpXJ+3aKrvWKVtjOuwr4XOVUMRqTHKzhCc+H2chbUywWgzZ6NQqzDkoW2TD7i2B7+H9NxfRLoGK
	7jl4ieZ4csTWZA58cDTFA9w0ecVgh25h1cR6jHz8vUdoEh41Ko/vSrK+H78Gx45am7SG6JjOsXi
	ar/pwKEatAOPdPo2SdxEymwJ3rM0h/bINoEJg7MOHHqpYYbsjfJm2nRSiTqNY3miX+MGOxj54wM
	gTvwR/vZ+SsrBQjB7ffbxq5F2Wr9ARaNCC588ud+dM7gUBI7hrpJACzGZC7THtYyLLinglWa9M6
	4RGocGIObf46jHoOgHE4ZJXS6Blyjp/VyWraGv75hBmnYg8tif1F5bueAdBHtM47S3CkbOujtFP
	vk8LjpVCuc0UvT/9AA+BwrAyCiGqC+WvtQx/pmJk+7Evx5MeYfXTxUu1XBs1D3fBhgMfPzKilMX
	nLq5V7ODk6srqB4m5VrhWQOCapXQkHo=
X-Received: by 2002:a17:90b:1802:b0:3b3:cae0:2b6c with SMTP id 98e67ed59e1d1-3b41c92c569mr39798853a91.34.1796103736015;
        Mon, 30 Nov 2026 21:42:16 -0800 (PST)
Received: from io.local ([159.196.197.79])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b21e19fsm21978329a91.0.2026.11.30.21.42.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 21:42:15 -0800 (PST)
From: Jamie Bainbridge <jamie.bainbridge@gmail.com>
To: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	Xin Long <lucien.xin@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Kees Cook <kees@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: Jamie Bainbridge <jamie.bainbridge@gmail.com>,
	linux-sctp@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-hardening@vger.kernel.org
Subject: [PATCH net-next] sctp: improve memory allocation patterns
Date: Tue,  1 Dec 2026 16:39:37 +1100
Message-ID: <610167b27c7b303afe9650a950161becf890b48f.1796103100.git.jamie.bainbridge@gmail.com>
X-Mailer: git-send-email 2.47.3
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

Much of SCTP was written before helpers such as kmalloc_flex() for
safely allocating structs with Flexible Array Members.

There are also some instances of allocating an object using the object's
literal type as the size, rather than dereferencing the object type.

Use modern alloc wrappers and dereference types where appropriate.

Annotate sctp_auth_bytes.data[] with __counted_by() to enable checking.

Use a macro instead of magic number in endpoint hashtable creation.
Only set the global hashsize if allocating the hashtable succeeded.

Tested under KASAN with tests confirmed by gcov to exercise this code.

Signed-off-by: Jamie Bainbridge <jamie.bainbridge@gmail.com>
---
 include/net/sctp/auth.h    | 2 +-
 include/net/sctp/structs.h | 2 ++
 net/sctp/auth.c            | 8 ++++----
 net/sctp/chunk.c           | 2 +-
 net/sctp/protocol.c        | 4 ++--
 net/sctp/stream.c          | 2 +-
 6 files changed, 11 insertions(+), 9 deletions(-)

diff --git a/include/net/sctp/auth.h b/include/net/sctp/auth.h
index 85efa65d3912280b0e93ea7fb34bc32dc96ccc48..84e0a9f3405b1f11014c7587a297bd7979626cd4 100644
--- a/include/net/sctp/auth.h
+++ b/include/net/sctp/auth.h
@@ -37,7 +37,7 @@ struct sctp_hmac {
 struct sctp_auth_bytes {
 	refcount_t refcnt;
 	__u32 len;
-	__u8  data[];
+	__u8  data[] __counted_by(len);
 };
 
 /* Definition for a shared key, weather endpoint or association */
diff --git a/include/net/sctp/structs.h b/include/net/sctp/structs.h
index b21f23b736fd20acef0bc8d79b1ee3821565f235..ba966eeee97b348ee8ecd970da1dd5397416fdda 100644
--- a/include/net/sctp/structs.h
+++ b/include/net/sctp/structs.h
@@ -138,6 +138,8 @@ extern struct sctp_globals {
 #define sctp_transport_hashtable	(sctp_globals.transport_hashtable)
 #define sctp_checksum_disable		(sctp_globals.checksum_disable)
 
+#define SCTP_EP_INITIAL_HASHSIZE	64
+
 /* SCTP Socket type: UDP or TCP style. */
 enum sctp_socket_type {
 	SCTP_SOCKET_UDP = 0,
diff --git a/net/sctp/auth.c b/net/sctp/auth.c
index cbeb8a87a17a7333986b9b168b89915012f20a84..2b9b3ca6b67406286787870e71d176b39970a853 100644
--- a/net/sctp/auth.c
+++ b/net/sctp/auth.c
@@ -65,7 +65,7 @@ static struct sctp_auth_bytes *sctp_auth_create_key(__u32 key_len, gfp_t gfp)
 		return NULL;
 
 	/* Allocate the shared key */
-	key = kmalloc(sizeof(struct sctp_auth_bytes) + key_len, gfp);
+	key = kmalloc_flex(*key, data, key_len, gfp);
 	if (!key)
 		return NULL;
 
@@ -82,7 +82,7 @@ struct sctp_shared_key *sctp_auth_shkey_create(__u16 key_id, gfp_t gfp)
 	struct sctp_shared_key *new;
 
 	/* Allocate the shared key container */
-	new = kzalloc_obj(struct sctp_shared_key, gfp);
+	new = kzalloc_obj(*new, gfp);
 	if (!new)
 		return NULL;
 
@@ -1027,8 +1027,8 @@ int sctp_auth_init(struct sctp_endpoint *ep, gfp_t gfp)
 	if (!ep->auth_chunk_list) {
 		struct sctp_chunks_param *auth_chunks;
 
-		auth_chunks = kzalloc(sizeof(*auth_chunks) +
-				      SCTP_NUM_CHUNK_TYPES, gfp);
+		auth_chunks = kzalloc_flex(*auth_chunks, chunks,
+					   SCTP_NUM_CHUNK_TYPES, gfp);
 		if (!auth_chunks)
 			goto nomem;
 		/* Initialize the CHUNKS parameter */
diff --git a/net/sctp/chunk.c b/net/sctp/chunk.c
index 5b889e89e9f2b6dbc089476b3f115bb99f10b229..65f38644ae0fb8803a7a226920711df819d4ef20 100644
--- a/net/sctp/chunk.c
+++ b/net/sctp/chunk.c
@@ -47,7 +47,7 @@ static void sctp_datamsg_init(struct sctp_datamsg *msg)
 static struct sctp_datamsg *sctp_datamsg_new(gfp_t gfp)
 {
 	struct sctp_datamsg *msg;
-	msg = kmalloc_obj(struct sctp_datamsg, gfp);
+	msg = kmalloc_obj(*msg, gfp);
 	if (msg) {
 		sctp_datamsg_init(msg);
 		SCTP_DBG_OBJCNT_INC(datamsg);
diff --git a/net/sctp/protocol.c b/net/sctp/protocol.c
index 27c26e12f95d82fc56f8ea4e0dd70f4218f8119a..6c9d32e9fcd8ff8f39d1a2bddc3ee8cb466d5ca8 100644
--- a/net/sctp/protocol.c
+++ b/net/sctp/protocol.c
@@ -1550,14 +1550,14 @@ static __init int sctp_init(void)
 	order = min(order, max_entry_order);
 
 	/* Allocate and initialize the endpoint hash table.  */
-	sctp_ep_hashsize = 64;
 	sctp_ep_hashtable =
-		kmalloc_objs(struct sctp_hashbucket, 64);
+		kmalloc_objs(*sctp_ep_hashtable, SCTP_EP_INITIAL_HASHSIZE);
 	if (!sctp_ep_hashtable) {
 		pr_err("Failed endpoint_hash alloc\n");
 		status = -ENOMEM;
 		goto err_ehash_alloc;
 	}
+	sctp_ep_hashsize = SCTP_EP_INITIAL_HASHSIZE;
 	for (i = 0; i < sctp_ep_hashsize; i++) {
 		rwlock_init(&sctp_ep_hashtable[i].lock);
 		INIT_HLIST_HEAD(&sctp_ep_hashtable[i].chain);
diff --git a/net/sctp/stream.c b/net/sctp/stream.c
index 30037d0ca160ec63ba1154ef6b142e589e2a2e84..19f10e4e099df650c4162b82c7a1670ce93cb930 100644
--- a/net/sctp/stream.c
+++ b/net/sctp/stream.c
@@ -326,7 +326,7 @@ int sctp_send_reset_streams(struct sctp_association *asoc,
 			goto out;
 	}
 
-	nstr_list = kzalloc_objs(__be16, str_nums);
+	nstr_list = kzalloc_objs(*nstr_list, str_nums);
 	if (!nstr_list) {
 		retval = -ENOMEM;
 		goto out;
-- 
2.47.3

