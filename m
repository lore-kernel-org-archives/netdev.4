Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797975562;
	b=4fcm1mJfsrMQdXEzhb6qCB6W1Tzw8Hpg+0QOao9bbYBw/yvGRR4pjNNgX5zeBQuNKrSO
	 x2Zrn5aTYNcP5lkA7CE+I3UVYSOGS4iUkFcK6ziFepyKj7zqdYT0A9g/4/1/I8DS18gXU
	 OmP7pIYnrRWfhEzUjnzd5j0jtkGxeeH9rQkRllqdzU0Gq26GyPPpBYqSiEAG+VdI9yL0s
	 dEv1DqgShyrKoLiHpoI+BAZXJGDt0OCc03GqvlmKPtU/j1airiqJJPzpSGSkk3rBnYNrV
	 UqxA06u++jjXuBFLWM0TBpW5R9DXQCCZ9dRaYZvO/nKPK7YDWuPj+afHPe80VNTtEqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797975562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6NwSWNnsykWXeFYSkZgtpDaVYsF49bUsXVhLfPtGroQ=;
	b=yLRY+L1P+eDMALu3KOSngJJdGe0bdnN5pQRCG/AYo6Y+pNbb0jmQfgzDOZsyOwhNi3l9
	 Wy730uDD5SohiML5hA2RQDe/l4JScqGo+cwGgZjg1k4BUV00TRkwipz1DfHKPUxiPlRU8
	 Qa7Px8vF9BgFE2kng3I6eQl4vPZ3/hbF0I3KnjZGA+Lvcaff79tWNhG2Jd8ZwlH030fRs
	 XZLY5DyQ+97BZOH30fOdOqRIERfNnfxIG7mMK+xuBWTwA5vRFlyYTqjm9oE2ZC/3fqH5N
	 UaZj7rJbvvTUh4QN6HsKNlHEWrFeNAwIcD6JFf5Juoq5VzlJuiacAUNWN34VVkUEWlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=KrS0XZvt;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E121606A680
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 21:39:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E121606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=KrS0XZvt
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1a2761c69fbso2182452c88.0
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 13:39:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797975561; x=1798580361; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6NwSWNnsykWXeFYSkZgtpDaVYsF49bUsXVhLfPtGroQ=;
        b=KrS0XZvtLye1x5MUydoI9BSSO2rsZBHizrTk5W6IATFPzQzzzC1K8U3uH7rj2/ENgh
         RhFGKbd+yILLMGDxebG81LCjNNdRTeljynshmcbnvU4bJhJFxrTZiziqJ6uiU05GnFTd
         yoT/MHUxAcPNVX30RSsolNnJHhu7uu4zDJWwUlIemyPyDWKxMBG/PdNxS5TcxX2ohwbF
         JIvQG7UPoTdhLBaNiHh7l5g34IoSKDT1+KGpszAagzgBnjRqO1MRCdkKS9mM4GTfK60F
         Ytn0F4rdUYRKqaEHXG9QTfRdMbQnHbw7gsr/Wr8aIgTURLDmFgh/NNGFoz5ju9L5+4T1
         q8hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797975561; x=1798580361;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6NwSWNnsykWXeFYSkZgtpDaVYsF49bUsXVhLfPtGroQ=;
        b=Rna5MNXBwq1IK3KZxIaUBh3BDWMr5uYd+nMuXzvXKV/EpsHPJR9b6ugFMzKzF/YJyj
         SjTtTqgs5jaSHaG7vnkOJWTgHEv3jcv+Ne+07lbC3mLP5dzXZNeS+8yGkaFtPuDElTxL
         aGOExWzyjf8VVHhQEcJM43dI5i5Yh5AeLeSm2Pttr1hkFuGB3q8MU99xnnjosAk3TLBf
         UXtbL/eD/zHmZU+R30GBEas6Kz5doPIUYWvwErL1Z22MJx70ntWLSLrgYppDO4fSjNFL
         mrQiTrt3dHLtavDESWkQzHfbYMSQWEtK1iFCnIrwyyBOkspcVghEKcweqAgyVNOOAugd
         dmAw==
X-Gm-Message-State: AB4q+uGsuGgCh076dPc9fsR8l3IjkKJU6L6zQo8YrvI/ZztdwcI15g9p
	4vlTOb7Pr3TnfNUOPeokQhurELFMeoVLnc/G4w7h7zEqaOu6TknelLgc30zyEoGTcpt+Q1zYBj4
	o+LPsXws=
X-Gm-Gg: AZFdTZc7EP/7D4tYuzXzigPkmGQRTuZ6tKQ0ONwG8D/6GH7o2yF7QaNzCg0tUpn9ujU
	wRaxNoPnsbk/mA+SCN/4BRBGavPmlQBZloxWoQKKaDkgmxwtnVNWrt65ZL1Hjt/vYEUBVwy4Ovs
	kel6DR3fpG3dElbxaBmv4Q7ec55OaN0rWNKppq+AKWbRQEeGd0GhiaVOP3mb1HKFz+Z126jz1AD
	KjfLGF0So4h3hC03ue7F8b3KVC+AzhVk5XiAoBIjypP+JN3Dnif571ruYMnMpKpbHkKsvkLatqf
	x9RAVpmc7ZsNJegu6EPY9RdGti4dr8R/Z6FQ0pAZcNF0kYnTqSKO3ZjcryUkq/5YGBlPoWLO+6U
	SoQ2Tm9gWbYbiYoFBQSwFuJGDf9Ux+8T/83MB+K1GOlcwUNszRxKOxjYEE9WmHKK5RzViI7UGQ7
	Z4CEEQ7uTw0i7Dxx3WhgeCF+gXyW69x0lgAhirDV3LqO6qceirzJp855QwqfgjxWybSLy6EJRwM
	eLQ3QiCnPu1kl8kLZchsXdrqdFV/KV5LR4614zuxQuALGAs85Zay5Uu0BSbMV5agiFOe4xrH55g
	hK6VuUR9bZTq+QHqtvbsmOu3tvy32/BXbuIF5zI17p1VwPTj9Q8Q3BsWuEt1BcYbDsGDA3ISOfo
	y7MQ8kLCfotE8BtBZu7X2th6raCpI/fUuAkQcgCxDF7WPpZecSfjFgv3OGluNIVBA+bzPs+3Z02
	YBae9xQ/TGlA0NaOvevZs=
X-Received: by 2002:a05:701a:cc01:10b0:1b7:7f2d:b84f with SMTP id a92af1059eb24-1c9b6883c9dmr3496977c88.8.1797975561547;
        Tue, 22 Dec 2026 13:39:21 -0800 (PST)
Received: from m5pro.uguest.utah.edu ([155.98.132.6])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm35718921c88.1.2026.12.22.13.39.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:39:21 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	kuniyu@google.com,
	Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 2/2] netlink: rewind msg_iter when a send fails
Date: Tue, 22 Dec 2026 14:38:16 -0700
Message-ID: <20261222213917.288217-3-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222213917.288217-1-axboe@kernel.dk>
References: <20261222213917.288217-1-axboe@kernel.dk>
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

netlink_sendmsg() copies the message into the skb with
memcpy_from_msg() and then hands it to netlink_unicast(). If that
fails, most notably with -EAGAIN from netlink_attachskb() when the
receive buffer of the destination is full and the send is nonblocking,
the error is returned with msg->msg_iter fully consumed.

A caller that keeps the msghdr around for a retry then has nothing
left to send. io_uring does that: a SEND or SENDMSG that gets -EAGAIN
is retried with the same msghdr. As netlink refuses a zero length
message, the retry fails and the request completes with -ENODATA
rather than waiting for room and sending the message.

Rewind the iterator when netlink_sendmsg() fails after the copy, which
is a failing security_netlink_send() or netlink_unicast(), so that a
failed send leaves it as it was passed in. All successful returns of
netlink_unicast() are positive, including the one for an skb dropped
by the receiver's socket filter, and are left alone.

Link: https://github.com/axboe/liburing/issues/1707
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 net/netlink/af_netlink.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/net/netlink/af_netlink.c b/net/netlink/af_netlink.c
index ee573ba6396d..1b518d42665d 100644
--- a/net/netlink/af_netlink.c
+++ b/net/netlink/af_netlink.c
@@ -1917,7 +1917,7 @@ static int netlink_sendmsg(struct socket *sock, struct msghdr *msg, size_t len)
 	err = security_netlink_send(sk, skb);
 	if (err) {
 		kfree_skb(skb);
-		goto out;
+		goto out_revert;
 	}
 
 	if (dst_group) {
@@ -1926,6 +1926,10 @@ static int netlink_sendmsg(struct socket *sock, struct msghdr *msg, size_t len)
 	}
 	err = netlink_unicast(sk, skb, dst_portid, msg->msg_flags & MSG_DONTWAIT);
 
+out_revert:
+	/* Nothing was sent, don't leave the iterator consumed for a retry */
+	if (err < 0)
+		iov_iter_revert(&msg->msg_iter, len);
 out:
 	scm_destroy(&scm);
 	return err;
-- 
2.55.0

