Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797740054;
	b=4SXzHl6w+zVtGdhioXCwPm8XmQFr20gEYdFjYv8yTLVRiMA97Zd4iBqXdMHxV8wBhaYB
	 hkiT+iO+/7FIsdSv89PJmgbMlVKbjLqWHhZBlfYurcvVNEGH0p4DXIQ4nJjCq6H81D7FI
	 A0aoKQSh5DRcX57l/BlXPpsjZ8WjtMlj6u3KZXrte88gRllN3mAZTYvIOxdRTH/ZBs/sm
	 ho2gCqNe8QryRW1dn1JVpEDvpvvDFfTwhHjH5ZNpO7VK9j4Cvvlfpv6zm8oH51mWxnpmg
	 zHadcjq1YynovgjdKcV86xuBoL9cwtRduuU950oDs7t4y0P8zHMYTWs2z2Ie0EqyfaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797740054;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=OFNUSTdTbB3j/aAwV2lDU6dHT8pddQO2kU4igRRBJ8U=;
	b=rYlhxPC6RxmcF1VztH/drNhSRFPKWHb3NttQA5vUhKxYNYTJ9Chf/ofy8yAa7PVF6FN+
	 lnhmxLon42gqj5+8fwoSjlWIJMIEHtSgq2Eqtr9idHHAzLnudDctX6JzbO7Gw0w/8tXlX
	 dQOY9dUD2Xb9Kk4Js4BVvNZV0OyBNTWj3qcKP3qd9M8t/JSkUMoUI5xjYvd/IvIeqwJ7W
	 TrqxZPojn6oCRmFELqHzdD8UvhQmAYu7XLxqapDtfImwa+CsAhpntK8WIqPvJR1oFW0Ls
	 couNKfHGSYhXQ4tKKrBTyqeR8sLy5Rrc/A6lalrx1Nt37HIMTB8E6iMtrKAZeOJog1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cggLaIWV;
	arc=none smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8695E606A31A
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 04:14:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8695E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cggLaIWV
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b7ec222ea4so27794077b3.1
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 20:14:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797740053; x=1798344853; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OFNUSTdTbB3j/aAwV2lDU6dHT8pddQO2kU4igRRBJ8U=;
        b=cggLaIWVJkYg65ox9UQ5flQgM7FErwgQLDmMSNdx07++N/fajeeTDCZ3Sah1TC1a5C
         dZ6VnJlHgaKn9RCGshv3TbxM8SJflcUnByJ5fJLsTkd8brlgxHeLq7WEGZzqNzzBU7zy
         8AQdAOkrBOHFhYhKb0+MRL/DYapeWosldZue/xDvYGoQfrfJDoPnhyOJiMvUQ7Ebddtc
         NmhT+byDPRpEK/FnpgWEIUFgy59qyPMiHnMC3fXdhLSALv87d+aCm1XucxbBhexc4joe
         Do96jmYIrUZYjBnzPi6KyPQCJFb8EGL6wW0ndJhOC94JfObEaixVWu8N6Didk1ucONIT
         va+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797740053; x=1798344853;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OFNUSTdTbB3j/aAwV2lDU6dHT8pddQO2kU4igRRBJ8U=;
        b=lmxWHeSk0o0gns+AkXupzdl+7huA28c2uNXF75ZOJ28KQ1Kocmb2ghpADMcCqLn0lG
         3TkUFDzpt6HD86mbdZ1vNzN5+UxRos3lWfM4XJ0/kSDvZ0EGGtKbT9ey6ACwEvhllqbB
         kQZQIn66DKRIif/eyERfT8Q0Xrp2EtVOG1RfShCBNvobeRb4Ylxb1paYnfvQ/2hn4jY8
         tFej9CDRtRlrR0tR80urVYgdoFOZDs/vlMXPvRxnsOZSnJEmQZBVq6lXzDOJwiYmmrdy
         jc9yZQ9lNrGOHbJyOW0KqPwb1AyW3bsu29wEY8KhEqU9V/V9a1/XOA5hpaydXhup92in
         Ye9Q==
X-Gm-Message-State: AB4q+uF8/ue+ELIS8T+xy0AUGBkMD3a/feyQ3iH+kHBCIBosvWF/HF0Y
	1GaVvTSG1jo7S5xWlO34gqI7BWjSejTK7Z6NmfL9s8qVJb6n8te02KVe/tQHUjwp/N2rHw==
X-Gm-Gg: AZFdTZeOMAnlPtFyMJ3Lmn4O+YT9L0bYCNXBcs8vdUju+XVxqMW50CYOGmvib+xj78B
	yulw7hZotQJOX/fV0xc0+I96JwYKUKtwAxgMqJc08nzFw/B55F7ycyksqxHxtcVb+cyG0wxHap0
	6dtPx1iUrDZvdaLvn9uCnSVMV0umE3oB96D1N2EDXwBCqfTWF4xVsET471W8ii/zWqp9vNVUTX6
	Gbeix1BbOZNPtMlsbX13tWgzK/izB55XUWFB+vEDOWgdO/ZymVSwj2Ch4jUL4TafBIuQGfOdbtk
	vS2zM/tpjIoI8u7xQlx/u0/7fnCQGU31zO3OLmOr6fgu57e5Zu1D8DILPlC1XFKztYMCLiunHFJ
	uAtYSew2DjdpR0T0hhBL1J4VLA5t8t8ff1Z0Twg+lginmT1LdgPYLB1OBN7ch2yzJwGg2wgHIwe
	Wl7P7HLJz3+RtyQGzl58BnoOW9X7zAocvnH7nsWCAtCpaTnhwQbAmg0rRNulukZ0aVgOaSV2FHB
	OPvZNSamoS/C63jeSMJLXs4gsRI+ws13JSyNSxuTwgWsb7g9jLsXdvDWfih6kkUS0u02zIKwvpk
	w+Zf3vq7r1akHtV9hcoaq1/PET2yvN0RUzhKMzuQaatGLLicUED5HUqQdmZg7dExRiMCb6ZCi6K
	qNglz2czTsvQVjDLFY9Ne
X-Received: by 2002:a05:690c:6185:b0:8b3:25ea:62c2 with SMTP id 00721157ae682-8b8e4d86552mr10769707b3.20.1797740053437;
        Sat, 19 Dec 2026 20:14:13 -0800 (PST)
Received: from VPN-158-226.vpn.usf.edu ([2607:fe50:0:f802::4046])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2ed63b0sm16568417b3.31.2026.12.19.20.14.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 20:14:13 -0800 (PST)
From: Juan Agustin Niccolini <juanagusnicco@gmail.com>
To: netdev@vger.kernel.org
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Neal Cardwell <ncardwell@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Juan Agustin Niccolini <juanagusnicco@gmail.com>
Subject: [PATCH net 0/2] inet, tcp: fix two IPv4/IPv6 type confusions
Date: Sat, 19 Dec 2026 23:14:06 -0500
Message-ID: <20261220041408.79968-1-juanagusnicco@gmail.com>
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

Fixes two type confusion bugs in inet_match() and tcp_v6_err().

I found both during an LLM-based audit for type confusion bugs
in core networking.

Juan Agustin Niccolini (2):
  inet: fix IPv4/IPv6 type confusion in established lookups
  tcp: fix IPv4/IPv6 type confusion on ICMPv6 errors

 include/net/inet_hashtables.h | 8 ++++++++
 net/ipv6/tcp_ipv6.c           | 8 ++++++++
 2 files changed, 16 insertions(+)


base-commit: f9586e5537ad77b981cc3d4647fe3de68c49c69c
-- 
2.53.0

