Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797969713;
	b=fd1yCC3c66gYi2lyMk1jiby54BK4TBwNplmw8JGniehFykx6LyRQ3mAjNi9P471rYvX2
	 KNVuR2CCto1JDzLpp6uezRBYRNXxnFYz/zGwHDbnDWPgewvTmzskmQ8u8F48Rcy+CTqcK
	 upEdA31YHJeYQJRpAbmQq9T0nEoKNnGdtXLwG5rop+GPlLuRxgcxs9tE3AzpYqrKVKai2
	 dq0P2q+zZauj8rjVItlW5vNdkeMSqQLeIn4ZFxUbSfZqw6c7jkTrQoQtCxs62Xq8EpBR6
	 ruIGKeIrDV1h8o5+UjtNZ55xXGY9TBHthF2lAXAdtHCRsXRLchhgnKAhyfNoSVho/FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797969713;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dS1T/jLJNZYfkV1vpX30ljE/BpN98ve8CKrckfgCsS4=;
	b=lNbBTwXHGDxYy/NiHcmtHeXjjp6eSBtFmYYwJkZuXMi1a5mgaCgbc/5vm36rUl4SP5A1
	 1I+WMUNX6XFWQkuRuQKvXEyzBwm/HyaZ3HxiL/RThQuc3ueiQPbXKrjwgdyWZnIQsKm53
	 +E1jU2a3f2lRdd+QPAGvgbckJvf09JtJsG9JYZs0ZgKjj2ib7uG+09q5bNGjdJtwVyeGz
	 mUITGGys0NpyhIvsSKN8Us1O2k98evuR7f1O3fczPeggZGrgeP0Oe4bdrhUFQlxFMtjOk
	 6EQ8AalH0dC8aNERqZsawq/psjkrnTJU37JcJ4YWLNdsM7lGDOehT+Qi68ZK+4JV4EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e1ScSxWS;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57E81606A684
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 20:01:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57E81606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e1ScSxWS
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38adbe81e8dso1392061eec.1
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 12:01:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797969712; x=1798574512; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dS1T/jLJNZYfkV1vpX30ljE/BpN98ve8CKrckfgCsS4=;
        b=e1ScSxWS6Znj7cr1a79kOhx9jdYJd4AqWB9wNmDPIEXIkOEkbHmEnyBfeL7a90Wwub
         cYgbVUgK/M8hF09EIob9oFVXRFhQ47lTnjYIdccNbssR3V0Q1gEStDbUHJXUsRDwfmvR
         uJSjvNAIDlUy/KVOI2AzHXd36soAxBF/3yAuOhqYs83RinkXoTz1v/7T+dWvXGtFugwj
         cTniBm5V1P91QNzj4QAKFd6GyVNxf7PJhLt5nxgrRld0ZgnWv1dGFwUPvYYxAgtkm/S/
         ZltkOvK8KD6j3Sl0fYKH+ebHXiEfihk8J6ZBzVO8GgPoqQ99PnUN07i+j+p0xA0kLJx1
         pTCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797969712; x=1798574512;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dS1T/jLJNZYfkV1vpX30ljE/BpN98ve8CKrckfgCsS4=;
        b=DhDhPfYE9kQ3oJaa4jH5o9ydst5EefolPS4KdNrYxleRpa5bAMjjI/9j29oTLhOxS1
         0zMSwTR0qCrdz3w9E7x+g5KB27Yfrfk3moWd9e5mOtMxZSfmAKwhg27CFfcUEeiZbZd5
         jR46/GwmWjA2/HIQT3k5QfXGWAWbm6uc1Tneakt7TsWCSMLQwpA5HDB9adV0i/YX9a27
         gNTFOdV9U+rMD4qUQx7qLZ+WrHQSJguL/c/6sq/sgVGlXHBcjnvbHPi4eSasIvOG45Lp
         KDqxZRbEr7q/dc9mpQtqvOrIXtE2WfCYMJ6046gMhLiwDGkEYgN58YqSX1ImA2NZxBIx
         aWrA==
X-Gm-Message-State: AB4q+uFucc0hNlXTupYkjMHPmI2JkDQtb4biMonn0teeQRTBXkLeAkfC
	eZKSWG5nlCkWzQGH4ihPs7gCNifehKeE3OQZc4br/hOMZkse/hcCWFlM4BOa4DFD
X-Gm-Gg: AZFdTZcS2jA9bPRYfW/klPQcBWJi08FzSARyFU2Klk2C558zTLKR5R9gB/OCVQmw7kN
	92K8Ue3zKyzUDv4fmdlJHU3fK/l1e7sZvdvPCoQ8+w/CL9DIAy2g0+3+6pV+xE/AhEhOvwtB4HD
	lqKgRz45WDgmzMg2pnyoxJCAZEChU6dfn+iEWo8ctNOzWBmWs8JA28FP57ReAE56Zk8LdIKe9hy
	UNugXhU96/fo1K9nbx4LJ+dqfuooZQjQnRsCZh8EJoh5QUAoD/yD3gHx4xdEF9aEQjLIs8eetJj
	j07zk/sM4ozoiOXLVJyhiVM76ewx7kFLL4tgTedwwNIdNrJzJYvlig2MgvN21UxFbMR2GjTX9wW
	Gf7YB292m3wXkmAkl0UPlMkLMyEUjdgiWLZh90vsWSphN+u8ZuPqZTS3WNu/gR+53sDZDEP+Bvp
	V3gnK1zKlwu5XfzuyyEo+pBXNnxPpJe2oA8eyPH0P0x2VBj1QRchgxDvrQ9Jraj0rudjJHvknXd
	zFGc8TXFzZV/v/H0rR7IReaQ3ADvYWuyrxwikdyHUvgjWXKR4PFQGG28RDta6YEWNjJptYZMZRo
	+jhAJ5/pTz9Gl26fLzUCTVe4Pc+yZFo/QrqdPgfZMux6g0pKZenrhKrFXHtqSLRTpSiwKr72PdO
	8gevLRiQ8PPR6HkTJ57rwvPsANw4gV5zxd5n1wmfj+X5rDfx2j2LoOStUcT7x49WGhgY=
X-Received: by 2002:a05:7300:3210:b0:386:1e2e:ce0a with SMTP id 5a478bee46e88-38b2787ba02mr4485927eec.27.1797969712160;
        Tue, 22 Dec 2026 12:01:52 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:97b3:7a8a:5d8f:b72a])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm25428100c88.2.2026.12.22.12.01.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:01:51 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Neal Cardwell <ncardwell@google.com>,
	Matt Mathis <matt.mathis@gmail.com>,
	Christian Brauner <brauner@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Ondrej Mosnacek <omosnacek@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	selinux@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dave.seddon.ca@gmail.com
Subject: [RFC PATCH net-next 3/6] inet_diag: add INET_DIAG_NETNS_COOKIE
Date: Tue, 22 Dec 2026 12:01:44 -0800
Message-ID: <20261222200147.131735-4-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261222200147.131735-1-dave.seddon.ca@gmail.com>
References: <20261222200147.131735-1-dave.seddon.ca@gmail.com>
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

Add an attribute carrying the network namespace cookie of the reported
socket, and emit it from the full, timewait and request socket fill
paths when the dump state asks for it.

Nothing sets all_netns yet, so no reply changes. The value comes from
the dump state rather than from the socket: a later patch reports
sockets from namespaces the dump holds no reference on, and reads the
cookie while the hash bucket lock still pins the socket in the table.

Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
 include/linux/inet_diag.h      |  5 +++++
 include/uapi/linux/inet_diag.h |  1 +
 net/ipv4/inet_diag.c           | 19 +++++++++++++++++++
 net/ipv4/tcp_diag.c            | 10 ++++++++++
 4 files changed, 35 insertions(+)

diff --git a/include/linux/inet_diag.h b/include/linux/inet_diag.h
index 704fd415c2b4..ce9acfa5a4a4 100644
--- a/include/linux/inet_diag.h
+++ b/include/linux/inet_diag.h
@@ -43,8 +43,13 @@ struct inet_diag_dump_data {
 	bool cgroup_needed;	/* INET_DIAG_BC_CGROUP_COND present. */
 #endif
 	bool userlocks_needed;	/* INET_DIAG_BC_AUTO present. */
+	bool all_netns;		/* Dump spans network namespaces. */
+	u64 cur_cookie;		/* netns cookie of the socket being filled. */
 };
 
+int inet_diag_put_netns_cookie(struct sk_buff *skb,
+			       const struct netlink_callback *cb);
+
 struct inet_connection_sock;
 int inet_sk_diag_fill(struct sock *sk, struct inet_connection_sock *icsk,
 		      struct sk_buff *skb, struct netlink_callback *cb,
diff --git a/include/uapi/linux/inet_diag.h b/include/uapi/linux/inet_diag.h
index 21f0d735fbae..0902e15bb363 100644
--- a/include/uapi/linux/inet_diag.h
+++ b/include/uapi/linux/inet_diag.h
@@ -170,6 +170,7 @@ enum {
 	INET_DIAG_SK_BPF_STORAGES,
 	INET_DIAG_CGROUP_ID,
 	INET_DIAG_SOCKOPT,
+	INET_DIAG_NETNS_COOKIE,	/* u64, in SOCK_DIAG_BY_FAMILY_ALL_NETNS replies */
 	__INET_DIAG_MAX,
 };
 
diff --git a/net/ipv4/inet_diag.c b/net/ipv4/inet_diag.c
index 34b77aa87d0a..4119283480e5 100644
--- a/net/ipv4/inet_diag.c
+++ b/net/ipv4/inet_diag.c
@@ -206,6 +206,22 @@ static int inet_diag_get_protocol(const struct inet_diag_req_v2 *req,
 
 #define MAX_DUMP_ALLOC_SIZE (KMALLOC_MAX_SIZE - SKB_DATA_ALIGN(sizeof(struct skb_shared_info)))
 
+/* The dump captured the cookie while it could still reach the socket's netns;
+ * the socket may have outlived it by the time the record is filled.
+ */
+int inet_diag_put_netns_cookie(struct sk_buff *skb,
+			       const struct netlink_callback *cb)
+{
+	const struct inet_diag_dump_data *cb_data = cb->data;
+
+	if (!cb_data->all_netns)
+		return 0;
+
+	return nla_put_u64_64bit(skb, INET_DIAG_NETNS_COOKIE,
+				 cb_data->cur_cookie, INET_DIAG_PAD);
+}
+EXPORT_SYMBOL_GPL(inet_diag_put_netns_cookie);
+
 int inet_sk_diag_fill(struct sock *sk, struct inet_connection_sock *icsk,
 		      struct sk_buff *skb, struct netlink_callback *cb,
 		      const struct inet_diag_req_v2 *req,
@@ -250,6 +266,9 @@ int inet_sk_diag_fill(struct sock *sk, struct inet_connection_sock *icsk,
 				     net_admin))
 		goto errout;
 
+	if (inet_diag_put_netns_cookie(skb, cb))
+		goto errout;
+
 	if (ext & (1 << (INET_DIAG_MEMINFO - 1))) {
 		struct inet_diag_meminfo minfo = {
 			.idiag_rmem = sk_rmem_alloc_get(sk),
diff --git a/net/ipv4/tcp_diag.c b/net/ipv4/tcp_diag.c
index 4aa2020b8262..a9317eded2e0 100644
--- a/net/ipv4/tcp_diag.c
+++ b/net/ipv4/tcp_diag.c
@@ -226,6 +226,11 @@ static int tcp_twsk_diag_fill(struct sock *sk,
 		return -EMSGSIZE;
 	}
 
+	if (inet_diag_put_netns_cookie(skb, cb)) {
+		nlmsg_cancel(skb, nlh);
+		return -EMSGSIZE;
+	}
+
 	nlmsg_end(skb, nlh);
 	return 0;
 }
@@ -266,6 +271,11 @@ static int tcp_req_diag_fill(struct sock *sk, struct sk_buff *skb,
 		return -EMSGSIZE;
 	}
 
+	if (inet_diag_put_netns_cookie(skb, cb)) {
+		nlmsg_cancel(skb, nlh);
+		return -EMSGSIZE;
+	}
+
 	nlmsg_end(skb, nlh);
 	return 0;
 }
