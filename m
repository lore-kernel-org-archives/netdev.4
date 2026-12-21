Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797863787;
	b=WXa2tZX7X+UVOEhYySeNmMVHPTcF4yXkOy4G6utK8eb6xs6Do6moAEA1ZFJFeKhkVxNn
	 bwT0o+uJUnEG3aci1Eec6hOVo2SN2RJfW7/Ws92Ii3SBJ0QXoUjcDYG0hkRxTjUZONYiv
	 AYoyW3hFdswOkCBCc8drPUZLxenDY/wuQLnnRa2bbSez0CIi5gWHE2NtMmlUWGeoHW95t
	 QWCQjdH9wmgjIjn+otZPfHjZt4+6OO9ciYG6rfxT0UkF0gXGcagHRZgjIlL9Lc2iRbv8S
	 /ReRcRVxqv2NijtarmFEo7wfaDs1123zIFaoDl0niTUHIJu3TZw8dCfalittgJPbxHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797863787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9yT8Ylnp5Sjeyd6pF3QZs08N7zHlPZqCkSXVkDeGvls=;
	b=1mbL5VLVnhPpqgS4BftwIEknbqegjYvs2TLm3AtfTxz52NC/eZKqybiD+xvN9st71yDy
	 b1aUWgbNojSsfS6L7BKt8oItrpu+mLs+nv6BiX5x1lP0qkyfvuJsTlCe2VAmvdZm9GwC3
	 x/yL1WtEarbW2TD4++WVq+7ch+YcSe4LoaykHcASo6YygQ6uYpADdX2nMxjq0dVgOZiHI
	 C/4NslQFA9x76WGeDeRx7ViYN+IhTu6EejujEsqcaz7MuhRJmLJazGbgNLH5jQPudgPiM
	 QdfmQnfk3lEo5B8DsqaInXRnrfBcB4hvsuZ5c8SSuwmiz0Q85MTQSmEdT04bXWz7kkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W45YqdFF;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED1CD606A338
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 14:36:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED1CD606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W45YqdFF
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b9c1371301so740384a91.3
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 06:36:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797863786; x=1798468586; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9yT8Ylnp5Sjeyd6pF3QZs08N7zHlPZqCkSXVkDeGvls=;
        b=W45YqdFFJXiuQizHcnEWELjdgfEVohyBbvNOCM6NCPNxswLNd6E1NgXboQqtSGeduo
         iemamCVyT7qPMuB40eU5JjmQ4nTZPqmThS9ehkW00CnRHmHHU0s2LrQJqArqUKok6OXP
         WmaWXEQtJbxnST2vmwYxNUVt8XldWZ4KKBXEx2PsIKFR9KbZZ2oArZUW4y49UNuxs9mb
         2jseTkBWB91NZ8NPY/r0DoYYT0Q7eIx9UJvcvV3qVNGax5x1Wnpgw1hcpNoByxzLRRTf
         GemFbV2i1IXIp7t02SNrOV8IZHr4QClIXiNZSdHpcuqA7vELaUZWR63/AFfWILxv+INf
         h4DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797863786; x=1798468586;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9yT8Ylnp5Sjeyd6pF3QZs08N7zHlPZqCkSXVkDeGvls=;
        b=ke9w8VHMORYYe0Rcy+Jy0dMezXMt7G3r1cy7A8Y5dWLWB2gQdGSCP7V4VJDfomtriu
         nKoIZOhtqzwGotP/gcQwwX8lFt54maMTvqxL7nlL8/Dr90uhLfYdqgCbW/jNVSWwpvoI
         hGOU6jwPp8kHYGMS67h9nv69eatBXHSH0HWFRhr+e05Q7n856sC74t33VgVvsBZTr8QU
         z9aUlNOoPN5YktWXPTjZLpC0gFcwzJe0jkLhUbUftSLkM4U5tNJx/kkqBQXzx0xZzqWm
         Y1QV7D9+rqj9oVHe7trfD2ZeF5f1LI/zkY2yX5de1i6jv/6MDRpJjKABBwIa1ksjn0d2
         Lpcw==
X-Forwarded-Encrypted: i=1; AL+hErGj6MH8+gOwzpRfLDG2+Ik7I8LVUfFMSMGlixJxwxmJwBwfLj6tsI7RPRJMPrNi8w+pVi0UAWQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8ntEwOuMHkHbplw1E/3VEuTBXst5qA1O8zJrbFGAWBfESPlMt
	oBZhBpaajfNUKNBasgK7nlHeJbgtqxFalE5Hlo+ZeTTCwB0Ej8TW9OR8Is97hK4aQjQ=
X-Gm-Gg: AZFdTZfUVt89mDgE1Iog7jC9r2HfCYdtfirLk4JG7FtfhLR+krDUU1Oc7Z/PZCOObI0
	3u8eTLciQrNIAuFEngrHqcGFoGhCMEee0KGEnHFh7rPUg+aXOtYIZx98Jw0yYAF+X+wdm9uWvga
	zxzQoMG3CBrr948qw3BFPzkWvdF+oxoeQKt+UmTTAolMPHTv2X1EL8P4k5AAhy/HhljStY4tyj6
	My8o1kD7ypd+tFM48nIK3jIGKWqIrJnnomCrkDzzDwZiKtdFzxzOgOVoFoZdcWX+/7lM4i+nehI
	YYD4hXIYCeYVCmjlsSMlqzFwaYaoW/lHHFSTKGCL28cb8OZka7JPo8nVQac0mrUtaRXcbgK1JDt
	EAXMq00OtNiCoKcLJ08Mb0ju+PaulJplWtzAlJ7SS7/Bt2WkxCU9oyalmmnXsipk9K+630idSL3
	zNhJK54cOehpX+7MpykP/vkMKZcqkibWhHzX+R4vtyeQ4DBIKETVyPvzV3w+J7or5TRdVpIhZ0G
	vHg+LKElTaZdLefSXfE8mYXLvmpNSKHkNv1j++upQBZQ/89BVt4txJzziv/ncGeQIJUjh/0XU9N
	iFBZuR2F7N4QuGzl8uTYxdFvLWWs0wZAXLDXMvRsS50ZlO+swFtSBAfDD7kCFD+JUAwSsEtCl1j
	MTwTyWT1BZ/zS5TiFZnO0bG+vBlxR1PsVR/6KtgoXPrVk4TcSjETlEVE=
X-Received: by 2002:a17:90b:39af:b0:3bb:8c11:c7d0 with SMTP id 98e67ed59e1d1-3bb8c11c957mr1770111a91.3.1797863786073;
        Mon, 21 Dec 2026 06:36:26 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b43a6fsm12831987a91.12.2026.12.21.06.36.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:36:25 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: ms@dev.tdt.de
Cc: linux-x25@vger.kernel.org,
	netdev@vger.kernel.org,
	Hyeonwoo So <sid753855@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/2] x25: re-validate neighbour and state after release_sock in sendmsg
Date: Mon, 21 Dec 2026 23:34:04 +0900
Message-ID: <20261221143411.1737-3-sid753855@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221143411.1737-1-sid753855@gmail.com>
References: <20261221143411.1737-1-sid753855@gmail.com>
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

x25_sendmsg() drops the socket lock around sock_alloc_send_skb() so
that the allocation can sleep.  While the lock is dropped,
release_sock() drains the socket backlog, which may deliver a
CLEAR_REQUEST packet.  The backlog handler calls x25_disconnect(),
which sets x25->neighbour = NULL and sk->sk_state = TCP_CLOSE.

After re-acquiring the lock, x25_sendmsg() builds the X.25 header by
reading x25->neighbour->extended without first re-checking that
neighbour is still valid.  The existing sk_state check comes after
the dereference, so it cannot prevent the NULL pointer access.

Add a neighbour and state re-check immediately after lock_sock() to
bail out cleanly when the connection was torn down during the window.

This was found with AI assistance and reproduced on v7.4.0-rc6+ with
KASAN enabled.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Hyeonwoo So <sid753855@gmail.com>
---
 net/x25/af_x25.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/net/x25/af_x25.c b/net/x25/af_x25.c
index ddb32d582e4..6d38bf68b99 100644
--- a/net/x25/af_x25.c
+++ b/net/x25/af_x25.c
@@ -1174,6 +1174,18 @@ static int x25_sendmsg(struct socket *sock, struct msghdr *msg, size_t len)
 	lock_sock(sk);
 	if (!skb)
 		goto out;
+
+	/*
+	 * The socket may have been disconnected via the backlog while
+	 * release_sock() processed pending BH packets (e.g. a
+	 * CLEAR_REQUEST calling x25_disconnect() which sets
+	 * x25->neighbour to NULL).  Re-check state before touching
+	 * neighbour.
+	 */
+	if (!x25->neighbour || sk->sk_state != TCP_ESTABLISHED) {
+		rc = -ENOTCONN;
+		goto out_kfree_skb;
+	}
 	X25_SKB_CB(skb)->flags = msg->msg_flags;
 
 	skb_reserve(skb, X25_MAX_L2_LEN + X25_EXT_MIN_LEN);
-- 
2.53.0

