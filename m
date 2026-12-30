Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798605577;
	b=XdFyK6fvFnTacNRk/w2yH+4BScxxJejHWM0cuTBE0CSwxFPJp21MluOl1hNunA2UGVjk
	 0NrIr/xS7l09SEa6k50JcjL2eR7peMvMtoeD1HnP9nltbINUuf3C0MatwHo32kt0/JKOk
	 O6pDyTVAX8jTIOT1Qic7BCxoaiVe9zUGzmo3pU0CPs3d3wuP0utKoNNKNR6rOfliXl5Iq
	 cZEvt4qn31bm6LLo25j8n9+K0RrWZFgUEm3kaqROgfokTrvbQ64CxblC7KPP6zYUm/Mfm
	 u9+P8HqBI0ARF0GO2WqtE8oyek7F7wPZM+69OT0J6TphOJk4Zzwf2sFUi6gxI7mmmtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798605577;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pzqUAwoCvjvCW8wT2toVPdsrtgS5VDqGG/F0fboRK78=;
	b=xlU6CAbebJLACMGnGv5NnH17Ow4ZYy6i+zM+UEAodIJhLXVrUrLdjQ/gE06tz+wPHHdU
	 dKQhwDfCxVnTrmPDLA2ZKAL3bmOsucFbZj2D1nPt/eAy9qbeo7CcatF1UdFejO+Wqn5fZ
	 modRzMfuMqwbxiTjnRRt5/DAXTzvoN8vVfk4Vyq2Ca8+k1GPQuNxwvGWo9k17AIA1yMCx
	 SRtEoXWJl7KJLfidumMs2/pkTMSiO2SUuryxoVwqUg+ofS2JeWMZbZcTYsXBu9ss2SJvb
	 yz8GD/EU5sfdscbnSnFwN2V3zUhIe4NXOJ1euCcCIjYGl/3yLXYN4+MiwolXeeh8eWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M6s5+kDa;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A322D606A683
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 04:39:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A322D606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M6s5+kDa
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8e1a4dbdabfso4494164b3a.2
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 20:39:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798605576; x=1799210376; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pzqUAwoCvjvCW8wT2toVPdsrtgS5VDqGG/F0fboRK78=;
        b=M6s5+kDaLh6zgfGiAQlm898ofwB8TCarcRGhVseeSpA8TA59JdKQ0R17OBsxSPxst9
         cMT/+7dGgsCDczPScrneiSINPdrih2Jn04iFT0zBtWLlf/cxjkW7kuOoAnY15hplZR+Y
         VsS8zsYXFEp4ObrihtRw7TIQ0vwiLa6UYJVHuL/LobcURESX4GYS7PENu7PKbhsVHsqW
         Qw9LZZnEKhPJ1BFKbd/t40g+rr7hHN/1zNGJy6JuTFJXqkWITMuQe37GFW1B95EVgQRF
         fhlhkPMLbnicxbRATM0bGGT5zO8nUuQPA73EZAgf9IzG7ByLznfqhT68dCyaPymSbZL0
         JJhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798605576; x=1799210376;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pzqUAwoCvjvCW8wT2toVPdsrtgS5VDqGG/F0fboRK78=;
        b=wh9fLfSKqVNAoSutkQL8YGlb1jwAUSUJT9q87rIhzJjpioDaBm2xQ1XJUCStr4/euu
         qyLhq4u9qXo6nqLQYrsBRrea1tFxZRDFqcKe+D7vHpD6MJfy41ca+LPFUpC2t9XMTeWq
         N4AEhtohjZKlS4rJyWDaSF6oDkwm5plYIWzKOGrgvgaP7e+/cL/uj0qAP0+iu067gxzV
         uC8g//8YXh+6x2l20g1geW5lA31Gu9CrP+LJogHC9bP1LY6k7kYxffMKFV2FRjyLfzGf
         D1Vbiv9tdF2wS7K0OuzXqIKWWzT7mg/LsTnY0BHCVwlvVWIFc12Hl35GyhcmJubHZA3h
         2bUA==
X-Forwarded-Encrypted: i=1; AL+hErHpa1VZNUPLh4f6n6XaZbeIN5HPpGL32eATB6aqKh9ngtoa36rHUP1zWKsrxTMeNwT8f0zR2m0=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5ZqTA3etscLRtQnNw6TSdgL39WlZxaq656v2DwGBI6UP5uPDA
	9R9fHi3rwLBKkxoie22PXwmztXTEuXQ12xtiHONBt/Jk6mg7AteoQAqX
X-Gm-Gg: AZFdTZcIxjieu07mF267U3llOOEiccx3Qry4hVwXe4XIm5VlxeQ9DoXJjt6uxlzf/VN
	wuqXVBeqEOLwbw4GQz3MUpyvvHhyRZutwLUOjz/9KMoBTf6LxlxNtgoC4GixQuXp/nvhArRHmu8
	Vwu1bbztq7qf7WakVxxtaHVKplvpZFvdPeQuZbHqcPaHk8fnUBWmJ4S9mkortg+1I35j5ZmV4yg
	u32v5XKZNHgFzvJwCwQnCr+BemThqNvtwohIcoDt6mYs1UvpuI+X2KOw/VurOiwfmU7Qd6xEAea
	Kfe2/j9r1IwrxQp9aqYco02m00kZZ3jEf+OsLqA5YAKWeTY2koaW4I46wrzm2TQWk6uRyb2InlE
	V9x1SGHTdu/pm2obo/YLsMrn7IngRENRGJQ77QIX0gBFeQTAf/vZpr4DFSJXqbus8aU93TC6Jhd
	AYu33Ucaf1SKC/gSms4hy3KHftnHTfzE83hz4VX9SvqgDUlJlf6m2tZVydzxfJ4keaXDWAWBZl6
	X0qCz+Ib+VkufBVPVNe/NO3wcr/yAk9GvqFm5SkkIgKWn4CsYiem7FfW20JdRIfpxmK7N7PHBaE
	GR1dFGXSsIoMVMJrP4RT1AzkuRkCUOMLD8KEnHs/wp4sv9SS8JSXEgGdDTFnEVwPOZsprVFM8Rz
	VdkLzhFWpj8kgC4arEDdQbWZuQab9DhTa34LS9sggcRTpoYtsggMeL3W0n9YrFsuIdNxOGUuacU
	3+mlb+n35YyCh1g2WlxGYy7SYsK5LBatQc24mv/cyjwHEiFCT+37AqGIVrNqSTqOaxEps4HNod8
	SpQeUOsZ7diCZiqzPc2x/By31fXEsc=
X-Received: by 2002:a05:6a00:4107:b0:8a0:3ed7:939f with SMTP id d2e1a72fcca58-8f274dd2edbmr19058798b3a.30.1798605575907;
        Tue, 29 Dec 2026 20:39:35 -0800 (PST)
Received: from desktop-ukjw9at.dns (ec2-52-220-177-19.ap-southeast-1.compute.amazonaws.com. [52.220.177.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b244sm23654944b3a.12.2026.12.29.20.39.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 20:39:35 -0800 (PST)
From: Bin Luo <luob87709@gmail.com>
To: Antonio Quartulli <antonio@openvpn.net>,
	Ralf Lici <ralf@mandelbit.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Sabrina Dubroca <sd@queasysnail.net>,
	John Fastabend <john.fastabend@gmail.com>
Cc: Neal Cardwell <ncardwell@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Simon Horman <horms@kernel.org>,
	Rishikesh Jethwani <rjethwani@purestorage.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 1/2] tcp: generalize kcm_attached flag to disallow TCP ULPs
Date: Wed, 30 Dec 2026 12:39:20 +0800
Message-ID: <20261230043921.479-2-luob87709@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230043921.479-1-luob87709@gmail.com>
References: <20261230043921.479-1-luob87709@gmail.com>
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

Commit 746dbdc5fa60 ("kcm: reject TLS on attached TCP sockets") added a
KCM-specific kcm_attached boolean to struct tcp_sock and checked it in
tls_init() so kTLS could not be stacked onto a TCP socket attached to KCM.

Other non-ULP TCP socket owners such as ovpn face the same mutual-exclusion
problem with TCP ULPs.  In addition, checking the flag inside tls_init()
runs after __tcp_set_ulp() clears SOCK_SUPPORT_ZC and after tls_init()
calls tls_build_proto(sk) on the socket's current sk_prot.

Generalize kcm_attached into an unconditional tcp_sk(sk)->no_ulp flag
protected by the socket lock, drop the tcp_kcm_attached() helper and its
tls_init() check, and enforce no_ulp directly in __tcp_set_ulp() with
-EBUSY before invoking ulp_ops->init().  Update KCM to set and clear
no_ulp on attach and detach.  This also extends KCM's exclusion to all
TCP ULPs, which are already mutually exclusive with KCM.

Suggested-by: Ralf Lici <ralf@mandelbit.com>
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
 include/linux/tcp.h | 4 +---
 include/net/tcp.h   | 9 ---------
 net/ipv4/tcp_ulp.c  | 4 ++++
 net/kcm/kcmsock.c   | 4 ++--
 net/tls/tls_main.c  | 3 ---
 5 files changed, 7 insertions(+), 17 deletions(-)

diff --git a/include/linux/tcp.h b/include/linux/tcp.h
index 3d6eb6c..e7be3e4 100644
--- a/include/linux/tcp.h
+++ b/include/linux/tcp.h
@@ -517,9 +517,7 @@ struct tcp_sock {
 #if IS_ENABLED(CONFIG_MPTCP)
 	bool	is_mptcp;
 #endif
-#if IS_ENABLED(CONFIG_AF_KCM)
-	bool	kcm_attached;
-#endif
+	bool	no_ulp;		/* Disallow TCP ULPs on this socket */
 #if IS_ENABLED(CONFIG_SMC)
 	bool	syn_smc;	/* SYN includes SMC */
 	bool	(*smc_hs_congested)(const struct sock *sk);
diff --git a/include/net/tcp.h b/include/net/tcp.h
index fcaf800..515c06b 100644
--- a/include/net/tcp.h
+++ b/include/net/tcp.h
@@ -2913,15 +2913,6 @@ void tcp_cleanup_ulp(struct sock *sk);
 void tcp_update_ulp(struct sock *sk, struct proto *p,
 		    void (*write_space)(struct sock *sk));
 
-static inline bool tcp_kcm_attached(const struct sock *sk)
-{
-#if IS_ENABLED(CONFIG_AF_KCM)
-	return tcp_sk(sk)->kcm_attached;
-#else
-	return false;
-#endif
-}
-
 #define MODULE_ALIAS_TCP_ULP(name)				\
 	MODULE_INFO(alias, name);		\
 	MODULE_INFO(alias, "tcp-ulp-" name)
diff --git a/net/ipv4/tcp_ulp.c b/net/ipv4/tcp_ulp.c
index b58045d..feaa5ca 100644
--- a/net/ipv4/tcp_ulp.c
+++ b/net/ipv4/tcp_ulp.c
@@ -136,6 +136,10 @@ static int __tcp_set_ulp(struct sock *sk, const struct tcp_ulp_ops *ulp_ops)
 	if (icsk->icsk_ulp_ops)
 		goto out_err;
 
+	err = -EBUSY;
+	if (tcp_sk(sk)->no_ulp)
+		goto out_err;
+
 	err = -EINVAL;
 	if (sk_has_decrypt_user(sk))
 		goto out_err;
diff --git a/net/kcm/kcmsock.c b/net/kcm/kcmsock.c
index ca78981..4f0fb79 100644
--- a/net/kcm/kcmsock.c
+++ b/net/kcm/kcmsock.c
@@ -1313,7 +1313,7 @@ static int kcm_attach(struct socket *sock, struct socket *csock,
 	psock->save_write_space = csk->sk_write_space;
 	psock->save_state_change = csk->sk_state_change;
 	csk->sk_user_data = psock;
-	tcp_sk(csk)->kcm_attached = true;
+	tcp_sk(csk)->no_ulp = true;
 	WRITE_ONCE(csk->sk_data_ready, psock_data_ready);
 	WRITE_ONCE(csk->sk_write_space, psock_write_space);
 	csk->sk_state_change = psock_state_change;
@@ -1395,7 +1395,7 @@ static void kcm_unattach(struct kcm_psock *psock)
 	WRITE_ONCE(csk->sk_write_space, psock->save_write_space);
 	csk->sk_state_change = psock->save_state_change;
 	strp_stop(&psock->strp);
-	tcp_sk(csk)->kcm_attached = false;
+	tcp_sk(csk)->no_ulp = false;
 
 	if (WARN_ON(psock->rx_kcm)) {
 		write_unlock_bh(&csk->sk_callback_lock);
diff --git a/net/tls/tls_main.c b/net/tls/tls_main.c
index 002cc56..f1aafa9 100644
--- a/net/tls/tls_main.c
+++ b/net/tls/tls_main.c
@@ -1060,9 +1060,6 @@ static int tls_init(struct sock *sk)
 	if (sk->sk_state != TCP_ESTABLISHED)
 		return -ENOTCONN;
 
-	if (tcp_kcm_attached(sk))
-		return -EBUSY;
-
 	/* allocate tls context */
 	write_lock_bh(&sk->sk_callback_lock);
 	ctx = tls_ctx_create(sk);
-- 
2.43.0

