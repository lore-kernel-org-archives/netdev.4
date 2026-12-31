Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798730698;
	b=ZQ9UfcWAC8aeQyckrjmMPLJoH0Q5riI5elV1q4/Xik9aMZQzs+fycx5GzNrmkkjMrlm2
	 TpohUIV2h+X9UUUlB5v3YZ7gL0BcrEBf8OwmYQucGg/B4dpB67JEDh7iYLArDQAR8fNvI
	 1CEgSVn3yXKqWr/Kd0MeI10rckhohGiozbSxfQWWNdnJigqrEE9OtKSbfwAIWEHSZUAvR
	 xs4kuKT4VSUTMDnswANJCBv1ikOFqgv6Rjyvf7n+U1+cXysxlNglKBjLRdwcQ6yI3NYEL
	 0I/7xfT93WNW1lFsdGUWNYkwAMw1mmKEPWlXQxoSy90oMWK4kg7ORn6fWCO3teSZhHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798730698;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CZQj2Z/xDE1r0xBI01TsiLRGmzRcMkqN8Wwpq3vVLf0=;
	b=Pyq5JmVkZg6jpkUYAqKEWMFrKHUWJRnjyC7mNQSmWxDiBqAAlUZf73DAeCbXMNBW+TJw
	 vs0DUrMFPAQ7/eRXhkW6HRVN4QOJKwGaR8qdw9STaiA3J3iokC0JTH7NxgQpD3v4D5+Zr
	 xCyQz2/ktoTYWVNcCO/U2valuH/CDdyALSegLDCS+DELhRzyTqVMfZBlY6+VN5aKlT4+1
	 S0M3yBetxEOmWMzvF1UHShe8C3lPibfSW4B6oqi1REiNjC7aq95S1EYVNAo3+YxZa16Vh
	 MQNA4ByMoHt1aasooMPBCCoEnJIiJdyRVyW8Wtk5yvRVYma95cXcqA1NwU1ZRDA17Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T9Xhx+kI;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 820C7606A683
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 15:24:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 820C7606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T9Xhx+kI
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38d03109f4cso726621eec.0
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 07:24:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798730697; x=1799335497; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CZQj2Z/xDE1r0xBI01TsiLRGmzRcMkqN8Wwpq3vVLf0=;
        b=T9Xhx+kILjwuM7OfiCU0u0MCyj7JIoXI2Ml608/p6xMQVAZZ/MFOD49eRk6BNaE5Dh
         aNrbNKfDY1cg3q9RYtgRnRCZr2ou3j8RmHIUjuemD1uQ2AIivbBIE/AAWHoR9bX89IPr
         9dCddi+kjtgOXoMbNF0FNkPlOF3MGKOGdODo5sratfkT/dBbT/+DGuQWXcxX7BPPbr0U
         xDUjH7N9P2DKbQhDLoy62FvAUsHQiykH3lE+nYcPhP13ifcDtCz/lCbXwyenDm/ZgWdk
         Fet3mwkIpfPdGQc4dLRnfiIjSOTcsuwdBQZOVe0d+XLPRrcqgGfvyjRfJmLgU0r71cl9
         3r2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798730697; x=1799335497;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CZQj2Z/xDE1r0xBI01TsiLRGmzRcMkqN8Wwpq3vVLf0=;
        b=X7ciYW1drgdHq8BU5ucUGE5CGPZHBdmEKlOl+qrj2gpyXGH3zgsleXqsEg6yUChaiB
         8OJthQ6I2wP2Krw2JewR18eT3Qacq6sMaD28DukU4UG3aRT6JJvNuQmxEg2P7V88XPnH
         NNxuntb1QqtKWEppmF15GzmpPOOrS/wGhdu4sk0vI5Ir9nwAGJH4m/moe/3xpTDF2Kun
         JAEa1Wa3vFaZR577s+JDKTJbhCak7D0713rvMukz8OBZrTotXXKLisH4ZBzo7z54+BTk
         5tB1rsdu5eksCsSPOBhOyI5mwRfDoySlOz03wduTgKF4nzCQAz/XBzVs9chnN2tIJW6w
         tWQg==
X-Forwarded-Encrypted: i=1; AL+hErHw/tjxVliKKkLkEZE+MpSYkw8kQiZu7DGwZzIzvlpxt6VxX7HwvGmZsqrgWt9AyqYzUEfXPk8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHlxcQ4Mog2zvRFKxhGkWJUXPpoivEqMHm3wQJM29EV5NiXK+1L
	j3h/J4qRuquVVgsUOCcITj2nvcZ3l91D+BPNKGarykVdKcCXRJ6S0HpL
X-Gm-Gg: AZFdTZfxWTEWA2MpHPYkZr1QRNaakjPL64SAUbsFFO8eIPJDMe1Dyt1xTFg5SbFXWO/
	PLYO0sZsHlMAuibTOqymnGO3lB3kUl5BPBl3sf0j2awJsPjeNTLlfDeQ/HgEoCmFBHmsvwVVA+s
	+aj7nOaD2pHSF2nUGkCKJNvzloWL9MmOiAJWKItnOki0AM2hGXFfQBU6VnGElnuNo9B4fTWhskf
	gUdmghKDEMs/fzC8FDs+vZW/zPs5cb57nISsa70o0EIrqwYjm0CDGtyr5007UzeJBObJ8FeTTx+
	/ESZTv4IWBqvaQ20YufGxhk+sUZLnyTzuhESWOMSfyeVRAjYzSa1cWGqCnW8ECobKUeEr0dBDzt
	XwIem/Dfc3GK/MYrD/3LXN4DhRVzVq1eoTD/9D3iSZKKCs3SYA46fww8KAlnoOAXcAkU6SWm5oP
	4rFKSDiQWuLK1uy8bPB8f5LLsLAO8T8bXj63IWlBn3TrBQVgR3AysTBUjJQsgHXGciTU/8NlGx0
	WD8y2z9nrlqntiIu4HbWzeUtTGN/rlqrOcJaKlJWIh+Mc9vOi8KlSitzUsiatWdnBb+WRys/xDn
	RHhQyey611r1qYiiVk6+8QhlwJ7TKGcbj/jqvjqWEkQnEdQ4LhneyHPPcT8=
X-Received: by 2002:a05:7300:5bab:b0:389:ade8:b005 with SMTP id 5a478bee46e88-38b182068a6mr46020139eec.9.1798730697399;
        Thu, 31 Dec 2026 07:24:57 -0800 (PST)
Received: from ubuntu-a.localdomain ([39.118.158.168])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c078a3dsm65340087eec.26.2026.12.31.07.24.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 07:24:57 -0800 (PST)
From: Kiwon Lee <kwl3434@gmail.com>
To: James Chapman <jchapman@katalix.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Kiwon Lee <kwl3434@gmail.com>
Subject: [PATCH net] l2tp: prevent connecting socket to a dead PPP session
Date: Fri,  1 Jan 2027 00:24:45 +0900
Message-ID: <20261231152445.263047-1-kwl3434@gmail.com>
X-Mailer: git-send-email 2.43.0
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

In pppol2tp_connect(), when attaching a PPPoX socket to a pre-existing
PPP session created via netlink (L2TP_CMD_SESSION_CREATE), the code
checks whether ps->sk or ps->__sk is non-NULL under ps->sk_lock to
prevent reusing an already connected or closed session.

However, if the session is deleted via L2TP_CMD_SESSION_DELETE (or
L2TP_CMD_TUNNEL_DELETE) before any socket has been attached,
pppol2tp_session_close() runs while ps->sk is still NULL, leaving
ps->__sk as NULL as well. If a concurrent pppol2tp_connect() obtained a
session reference via l2tp_session_get() just before the session was
unhashed, it then acquires ps->sk_lock and passes the check:

  CPU 0 (pppol2tp_connect)           CPU 1 (l2tp_session_delete)
  l2tp_session_get() -> session
                                     test_and_set_bit(0, &session->dead)
                                     l2tp_session_del_work():
                                       l2tp_session_unhash(session)
                                       pppol2tp_session_close(session):
                                         mutex_lock(&ps->sk_lock)
                                         ps->__sk = ps->sk /* NULL */
                                         mutex_unlock(&ps->sk_lock)
  mutex_lock(&ps->sk_lock)
  /* ps->sk == NULL && ps->__sk == NULL */
  sock_hold(sk)
  rcu_assign_sk_user_data(sk, session)
  rcu_assign_pointer(ps->sk, sk)
  mutex_unlock(&ps->sk_lock)

When the socket is later closed in pppol2tp_release(),
l2tp_session_delete() sees session->dead already set and becomes a
no-op. As a result, pppol2tp_session_close() never runs again, leaving a
permanent circular reference between the PPPoX socket and the
l2tp_session. This leaks the socket, session, tunnel, module reference,
and the owning network namespace, and can be triggered by an
unprivileged user in a user+net namespace (GENL_UNS_ADMIN_PERM).

Fix this by checking test_bit(0, &session->dead) under ps->sk_lock in
pppol2tp_connect() and returning -ENODEV if the session is already
marked dead. Because l2tp_session_delete() sets session->dead before
queueing l2tp_session_del_work(), the ps->sk_lock acquire/release pair
guarantees that either pppol2tp_connect() observes session->dead and
aborts, or pppol2tp_session_close() acquires ps->sk_lock after the
socket is attached and cleans it up properly.

Fixes: c5cbaef992d6 ("l2tp: refactor ppp socket/session relationship")
Signed-off-by: Kiwon Lee <kwl3434@gmail.com>
---
 net/l2tp/l2tp_ppp.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/net/l2tp/l2tp_ppp.c b/net/l2tp/l2tp_ppp.c
index e10f8228e4..d441da134f 100644
--- a/net/l2tp/l2tp_ppp.c
+++ b/net/l2tp/l2tp_ppp.c
@@ -731,6 +731,11 @@ static int pppol2tp_connect(struct socket *sock, struct sockaddr_unsized *userva
 		 * been connected yet.
 		 */
 		mutex_lock(&ps->sk_lock);
+		if (test_bit(0, &session->dead)) {
+			mutex_unlock(&ps->sk_lock);
+			error = -ENODEV;
+			goto end;
+		}
 		if (rcu_dereference_protected(ps->sk,
 					      lockdep_is_held(&ps->sk_lock)) ||
 		    ps->__sk) {
-- 
2.43.0
