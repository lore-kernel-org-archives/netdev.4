Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797562164;
	b=Uu632rmZ9PWkphBQATIZ/O3ZX/A/RDooPqhvM2YfFZoY2Zvgc1G/BfbB/lYcFbMTha98
	 1y+BOp69uy0393pfW7iFlbOrz9xMSfR+gTjP+5qx17o7+i6WNZLQ2gboHAnw9ONpaTzrV
	 ag5xApT17WD+7X1JhCn4/CQq3H4vhlIorVkbVWlm9SVFBp2ZCEFk2OztqTQdNR7t33VUa
	 VP9nUUXU8n0vQzdVATs5brxX5itEMtlwLtB5FfmWdy2T67P4EuT2SNRap68I5IeVYr5Yx
	 UN1BzviErW+S7afaQadqjCEqgMSiu+FYCnUcznY5MPmkQtHBkuYhd8N/4CeIxO2JZJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797562164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=R+ROXgzN/PCo3ooj1jyiJrEhqfH1BVaQqFDsyaRaMTk=;
	b=qnVJqoNDG/y1ZV7ltsEwX+0pC6sfDA8jA+6l/iYB3sb2J+faYQ8EdS1ey1KJU4QmhQny
	 BGjRGVYevnRQnUAlBjjaRKw0BVQw5kqsvsWt8sMMV72j80cX+S48ebkZeGIpWhXfVmt+8
	 VwdBml+JGb6XeMJ7nYw3PsxEcJFmwUSMm7ziFkxwiIqe9qIC6Tvk2rsFXcSzUDIWXI4ff
	 S8flLLXreXXB/DUn2PIgrkYqycsIuqEkehtGpyYLOEzhsA6niXRTXYtqGJ4/MY92ZJuxz
	 QX95isgVIiNwF+1Je5+plrCxGjJJsDIwzcKHe7nQQoJylO6LROvb90djkGWFJ+hVKJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="VH6/T/u6";
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78910606A684
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 02:49:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78910606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VH6/T/u6
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b42ebf632cso1298690a91.2
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 18:49:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797562164; x=1798166964; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R+ROXgzN/PCo3ooj1jyiJrEhqfH1BVaQqFDsyaRaMTk=;
        b=VH6/T/u6vPqj9W0VB0t6mIrWqUa+HcSKDX4AGLPimh8eKhR67E8lKjHYwxsGLQxsgq
         eeZQ3439MZVgUuWRzcnYHn8MvoKlGBFcDmbIOWCigK9bHoa2lX0t0tPeun6s8uurBByW
         h9tc/aMF+EylAv0Ik6E9dL/VxEIF+0OsW4SwJx9GXC3+cozbyaVsLg45fiSdn2SY+u6z
         P1PSLyA627HdIomSWI3DAxc1MbZddi0/xiE8BlJmjeU1HnW8YbD3st5HhfJceZQ2e9NJ
         nDlqRL6ik1rX7jedNdFL0ue33xjcr5ggDhu3faZwrNNV4y36UeVmjR2qzxB687iTWP9k
         cmiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797562164; x=1798166964;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R+ROXgzN/PCo3ooj1jyiJrEhqfH1BVaQqFDsyaRaMTk=;
        b=gg8YQvJL6UlzbhbPTaEDy1uAmFrIL1K8FAkwC1ns7ZuLz+bbTeNH9bMjIoRAYtKcAJ
         pJo5j+SEftHtpFYumXqbr1IGbS4fwQobGywpq4FcG0PVClErZqoj7aRK6Hb8gdT99gfU
         sPXa5b72Ltzh5hnl0Y/2GuiGs8RoF4pz8dTmddRO5s/33i7Ea3+cS+sfrK7hZOLccBTW
         3qtKmquK1qTsFpGrQ7V5O0+jfdg9ueEq13JTGty/T64MGOt12PDIGhQc/w/MblQ7PCcJ
         Z2ay6Jq8JbR7JLnILjg2ju3vM9CVj5IgfnMkg8NQiRdmgVADcrtrCd6MCxJuoHXx6xVa
         WHQQ==
X-Forwarded-Encrypted: i=1; AL+hErEqq9GzjhkxI1k4scW4oOmH3YXaaB4nUq4Gy5Y+R43aPpUT0pid7CPGex4YOOc6pJcWp8Ur0VQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEwBCSHZov2YCi+yGAYsZgEdKhi7/I9FIYnMh60EDNTOYQJYRow
	35Af9VHCiQ17M2TQoyVvbpc0m/+fJYq1U4w6uCZGBDfhr2qMq1mcKIvdWdRiOo4RRKXnkBsDej+
	RmjvZjw==
X-Received: from pfbig2.prod.google.com ([2002:a05:6a00:8b82:b0:8e0:a61:6ec7])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:55c3:b0:3ac:aa8d:19eb
 with SMTP id 98e67ed59e1d1-3b98f5dbdfdmr557763a91.3.1797562163697; Thu, 17
 Dec 2026 18:49:23 -0800 (PST)
Date: Fri, 18 Dec 2026 11:48:32 +0900
In-Reply-To: <20261218024919.1313996-1-kuniyu@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261218024919.1313996-1-kuniyu@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218024919.1313996-4-kuniyu@google.com>
Subject: [PATCH v2 net-next 3/6] tcp: Forbid SO_BINDTODEVICE and
 SO_BINDTOIFINDEX for SO_REUSEPORT listener.
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>, 
	"David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>, Kalash Nainwal <kalash@nexthop.ai>, 
	Kuniyuki Iwashima <kuniyu@google.com>, Kuniyuki Iwashima <kuni1840@gmail.com>, netdev@vger.kernel.org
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

As done for SO_REUSEPORT, we still allow setting the same ifindex,
and such a call will skip sk_dst_reset() for all protocols.

Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
---
v2: Mention sk_dst_reset() is skipped if ifindex is the same one
    for other protocols
---
 net/core/sock.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/net/core/sock.c b/net/core/sock.c
index 61d725bf094e..bbbb5f1c400f 100644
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
2.98.0.rc1.299.g237ac43ce3-goog

