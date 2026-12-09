Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816792;
	b=f7Ouj7/3ly7Xy197mVTyZ0JrbjP9raQbiTgG0iyp/hzC3Y8Nq8++2oMYVm9QJ4Kzd/ON
	 +ChpwPgH7oJqM0UW5qBfhnYbD22fTpIOiFdOEHrI+hsqG7fFKK3dGh2UA8FiltDfsrFH6
	 8grIe5ry1lyScDW6TiSlnxyWmGq51IRDLCPsIZ6uhzxy56geLH0hQPloFaxSpE4JHEOy5
	 KRWapr5lW0xVwtZyA3YkqdfPyFx7NKkhRHRZQbwdKzOl71FJzCZvqxXBpcgZDPeVWlRXL
	 iDA1LLY25DEqT9Qkv28C7NXX+z3MzeU5ZNmbs8bJckVszvgDZlZJo2gSbCqFACLXMCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816792;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=FcivH95TNQYFQ5FKa5VJRApGJVnGsvDnh9QGTKMUqD0=;
	b=SYFGuBtUrdsXCqO26Etbqs3IPAk93tmGb6YkJFbe8p3cTBks2qTbAAUVlqBns8SaVDB8
	 co9x9UGi3J+g+7JOkzFeZHusb/HzZT2l8YxIc7YL/hyqhF2TQvbmSnArA/cv+SDGSvLu8
	 zrTtJuR5CfzrMnnjAOyivZxlxiSpdC5lYallODDmnUycA1xN6SXDAtVa0fx8CRM3fNwEo
	 wHvXIwvrVpEmktKAoF1qxzwj8hhi4tuvo3PN2FrhEYxQD2Rzwk0q+tb5PY+BvLD6FreI9
	 bugGmD/EdC9fOxfOzkn9uKWt2df0+Hd4VP91KIh9HFIm3D4imcFGCF9RnJZTUNulBuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=N7VvxkEv;
	arc=none smtp.remote-ip=209.85.210.198
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6F06606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 11:46:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6F06606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=N7VvxkEv
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e0e9e61bc9so679861b3a.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 03:46:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796816791; x=1797421591; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FcivH95TNQYFQ5FKa5VJRApGJVnGsvDnh9QGTKMUqD0=;
        b=N7VvxkEvrkYVmWzNQQqtk3lmIHmqVKg8oHjGz5QKqSI2OZspoRsfsaIopaNI/sCaEs
         0TTHnMXu26OgTw2CzkWEl8buHThwQjqAhbBCfjVzDpCG6zCqP4MBdHtIyjn7tbE8vQvq
         MCmJtcp4fMlqWo9aT6f+SblXsmlddrHS2q7MStrIYL2KiteupmhfvSPvQtmEZ4szRHl0
         Uw8GoElMVCO9ZAYKbgFYsIn93RxudulkolUoBVqf6ifmyed2+ZROfZoBvBvqWtGfFLIU
         TM/Il/qy/sfKYe1jEoX2UkbA9pxNWic5j60EBPlKZ4yQqZ02euPgJQ+MeRCo22mIUmvS
         FDDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816791; x=1797421591;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FcivH95TNQYFQ5FKa5VJRApGJVnGsvDnh9QGTKMUqD0=;
        b=GxBAX//S4X4iVETq6AWFX+6PA7cgFKw070gn1wlwinuDdWZqkW8kl/8kB/O8sHA6du
         HghePJ+7B5noQ2itrh6CVa2h6ETFdj4BfAfGctLWcfRPJwFdDNdVpkTEE4rE/CSC/CUi
         aB/LMt5FYc5sDIPqf2LyFShz3EZztAsq2eh+tIyxprtu0kp+2oY45twioUP27H9jOyIV
         W9G7Bbvzm47JlSiztxnLQp7/MRnuDvMjWpQ0jDnyvwPHIaDkvEXh6K1lAJ6AmAhhtCPZ
         v9g6Z6Se+i+hdQArJn3QwrpSjEZz0qZNXwuCw5kl53kVL7wVrNyAnDfuN2D/c3+Bz3+D
         HIuQ==
X-Forwarded-Encrypted: i=1; AL+hErFrdXzcXNn+869rMgqGCaeINaCWirGlc6ORUCmXWpsaxyI4pkmVP0NTHCRKB+IlqaGBBfGD+ro=@vger.kernel.org
X-Gm-Message-State: AB4q+uFAV//P2qnm+cV1HPRPh6eCbd+6r+rz8NBq5dyPoL7lr2xmUZO4
	YebdfkiHWbyqzsG3Y6dvNqjsdwcdp2JqANBkWn3K5JbL2FD3NhxVuX6vK278iv2G7F6DRMjvGMO
	N6zWEAA==
X-Received: from pfbna3.prod.google.com ([2002:a05:6a00:3e03:b0:8df:db1a:5acd])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a00:1d89:b0:8e1:1559:8fb8
 with SMTP id d2e1a72fcca58-8e4fe824ee2mr2836871b3a.18.1796816791071; Wed, 09
 Dec 2026 03:46:31 -0800 (PST)
Date: Wed,  9 Dec 2026 20:45:37 +0900
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209114629.3120399-1-kuniyu@google.com>
Subject: [PATCH v1 net 0/2] tcp: Fix VRF bugs for bhash.
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>, 
	"David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>, Joanne Koong <joannelkoong@gmail.com>, 
	Robert Shearman <rshearma@vyatta.att-mail.com>, Kuniyuki Iwashima <kuniyu@google.com>, 
	Kuniyuki Iwashima <kuni1840@gmail.com>, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Patch 1 fixes a bug reported by syzbot, and Patch 2 fixes a sibling
bug found while fixing the first one.

This series is related to another series that I'll post to net-next
to forbid SO_BINDTODEVICE and SO_BINDTOIFINDEX after bind() / listen()
because it confuses SO_REUSEPORT logic.


Kuniyuki Iwashima (2):
  tcp: Don't allow changing l3mdev between bind() and listen().
  tcp: Use icsk_bind_hash->l3mdev in __inet_bhash2_update_saddr() and
    __inet_inherit_port().

 net/ipv4/inet_connection_sock.c |  3 +++
 net/ipv4/inet_hashtables.c      | 12 +++++-------
 2 files changed, 8 insertions(+), 7 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

