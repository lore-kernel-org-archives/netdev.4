Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798175520;
	b=g3iB6iHOpNfzRoJzQNePJxcFdWC8R8qR1JFCSr6yoRkHqv1Cf37SprBkRYly/D/wW5HE
	 0trYFRcdmft/+GBKuUFulHWwoBCu7RerXFSGn/K0ydOZQQjhpOCBuzGdsHbU+4CZO9cNq
	 UjAZnd19WOojeObqaLyaG1WJKUrg0pTLqKy6RfIiIlL0TnjXaEfSLMPItvrP1hU6pTfM5
	 mJ83ijSxdVPaodQQVOfgkI9vPUMSmXXrc4vmLGWp7NH2QUqw/GfKoUtYgPs5OE9ukgAij
	 aOb9Yzq8HckRFJGAFF+jXaO934ir2MTtRQAD4xAsy1JKa63AzYSp5uvwahHHlr+oitg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798175520;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=W22ANtWCIG4LmSO47ONmmZuyjA046RuBSdJSpA0j05Q=;
	b=cQExrrOFPYfPMsE6AGyw647NccHbGH+bC9LE7CK9QvWcMqCwGsuRRhnEZc71GBz0GGJL
	 ixm2DVhvYRROptJhpU2NFPQXVGPAlYimFnUYfBJwljmTg5E5MENHN1sZTx9BSg77HS22k
	 Hm4ThHXq/4W7wXd6h4yx3eLHRXL6Absm3m4fOsEsd6AHbijxqycoYIaCu9m5lHWP17kpz
	 EHjNBaT+pHQfeOXKOZyFpuWiSnK0bpRXNpzgjPj4MfwiwHjQLu5KCWyxbhqVShBFsI5Ym
	 EhLp85zWjtNTlfE3vSAnVbOKg9nyZysaukxrROHuXVB9cEjQdBHjRzpMtJlAp4Yxk7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DdytKyTs;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2F2C606A321
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 05:11:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2F2C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DdytKyTs
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f76bb5e893so25626845ad.2
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 21:11:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798175519; x=1798780319; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W22ANtWCIG4LmSO47ONmmZuyjA046RuBSdJSpA0j05Q=;
        b=DdytKyTsZEk/TGRcI4q8HsKb9bV/vTcKs0xHuS+rojExkCuB+Mw7mNqYisJpdk4jB8
         CUR2brgRjiCIeMgVoJhVsr+cgo1S4x+e01hmuFaJRCVmKbUM3e9szBSqYlpViI3uUM9P
         Al2ZgHwfSXFwMGOaUzLA2Za48/u5PHV0iF80yAlqo3+Mz4guQZvn/sAGoG25hS5kHa/d
         PvnMuP68wAdhVQV/RJuD7Vkxjm6qqrwG7okId+t/ZYgJGjn7+QizCGWylyHvXWv7pebg
         siLtNJfZJ3TEQhH348Z/jjX54f0Z0M8ogvWPHURcMtwDgFr8IEJV8o1+bQK7PiANO2Gm
         YEeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798175519; x=1798780319;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W22ANtWCIG4LmSO47ONmmZuyjA046RuBSdJSpA0j05Q=;
        b=d/Cz8ZindUPwF0n80B2PCcdRTYHx+oKWXGB/Zvd4YBmm++kz4dna2a0JyVZLIYHt4Z
         1sLYBNxQgBZ3pOzHeDA7yaJ7vT4G/1OdKWCZOcmx3BaY/lTqO4BUmG4zYHHhPl/JXGn0
         meGLx/yMEMfBw3Lg1vJpkjVhtYUf48pB5vJzFRB90dzRPvQb4oty3LrPOrbEWEYoJorL
         o9PBept8D6MoqcagO/HUtxx4TGR5DPMvwYB3dbVWiSg9emDS93c5XxdE/vlTfrnNLCKE
         WER+Z9fagnmmwnB1UK07mBdkhvozKfu8lvxCybY+LHBHPHFvWLzDhG6g1fEk+iMry7vX
         J84Q==
X-Forwarded-Encrypted: i=1; AL+hErF6D76Rv/unSMahyLXNtAhZi+z6X4Ce9ckwehFmPO0QNw4h5L3WUoaDMnXroQnXVSlPhEeHE9Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3rns+i95PUIXXgj4Hl5cXr2uzGqiuFwwDNwMrkQw5vOMuqpZr
	OCkok2ALqdNECbgUe0vKYjfFcC+7271/IIzLWUc1uT7vW4qosukwILlx
X-Gm-Gg: AZFdTZetACcMRZal70063AdaaFXDxHpcLti2OUERGVTiCGkn+d5ICe4MUHnZMXVzaPl
	/8sgiDBzJDQr1gWxNljJ9tCsTokJ8jDYG2uHmtImLr3HSAEprOrI9JT3plpFBdFDlBw9jJflVEj
	0cmmUOjO50qltmqgYbJDiCnE69BG2mbBBo1mi/e2TbKWFJXi/E5dw62eRr4SJzCmc0fPUA5WPgH
	AWid7MLUMRMpbUZRyHeK20RJeQWrWf7/s1RlCivz2/10/DGLwzbMIvNkR2gdSBvJw8rEm934XwJ
	HLYuDwNhO5kG5bskQ9DcKMbwol6EUXRb2NtbLm2QtNjKwep4CAEHPeQVtfd08+tLJIr7FREQaDl
	XCsAipj5D9K/1qtAn/bt+zw31FRbdR1YnZTDJ3TXmKLd5jVB82RpITQORiUQMdtPTaW0tqe5Z1A
	NQHu3tXAZao8T5v1wAfIKNKk0AUIvQm/8Ke2hb3FX2Rn11Hb/vPmo2lxc77ApULMVbTWLNWKcOG
	Q3vzq69qhNn1Bj/N4/s4YLKs5+P+oR7epynJX1kIRPQdYHFdv9bFUyr1hQkDFOzhGU8SCYEjsA/
	Ftd7uWIBbAAoiv7GvZKirJiVs4j0dyo7Q4LsDKMin+Mq8FFbM4mM/9wPV1nHRtCv1HlKpqrpwUf
	Gants4Y/lIcxhotnPAuMOf8OZeaAYUv9F11rTioy839IUg5B3cKMiveQ=
X-Received: by 2002:a17:902:f650:b0:2ed:2176:244f with SMTP id d9443c01a7336-2f772386796mr96626875ad.51.1798175518907;
        Thu, 24 Dec 2026 21:11:58 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f79964a40dsm47387805ad.47.2026.12.24.21.11.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 21:11:58 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: 3chas3@gmail.com,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com
Cc: horms@kernel.org,
	linux-atm-general@lists.sourceforge.net,
	netdev@vger.kernel.org,
	stable@vger.kernel.org,
	sid753855@gmail.com
Subject: [PATCH net v2] atm: add sock_orphan() and protect sock lifetime in pop callback
Date: Fri, 25 Dec 2026 14:11:00 +0900
Message-ID: <20261225051100.564-1-sid753855@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222073241.492-1-sid753855@gmail.com>
References: <20261222073241.492-1-sid753855@gmail.com>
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

vcc_destroy_socket() does not call sock_orphan(), so sk->sk_wq
remains set after the socket inode is freed.  atm_pop_raw() then
dereferences the stale pointer through sk->sk_write_space().

Also, atm_pop_raw() drops sk_wmem_alloc before calling the
callback, allowing a concurrent sock_put() to free the sock.

Add sock_orphan() in vcc_destroy_socket() and sock_hold/sock_put
in atm_pop_raw(), matching sock_wfree() pattern.

Tested on v7.4.0+ with KASAN.
This was found with AI assistance.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Hyeonwoo So <sid753855@gmail.com>
---
 net/atm/common.c | 1 +
 net/atm/raw.c    | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/net/atm/common.c b/net/atm/common.c
index 81195727fa1..488d309b481 100644
--- a/net/atm/common.c
+++ b/net/atm/common.c
@@ -190,6 +190,7 @@ static void vcc_destroy_socket(struct sock *sk)
 	}
 
 	vcc_remove_socket(sk);
+	sock_orphan(sk);
 }
 
 int vcc_release(struct socket *sock)
diff --git a/net/atm/raw.c b/net/atm/raw.c
index 87d136c7554..fd6cfb0bd42 100644
--- a/net/atm/raw.c
+++ b/net/atm/raw.c
@@ -36,9 +36,11 @@ static void atm_pop_raw(struct atm_vcc *vcc, struct sk_buff *skb)
 
 	pr_debug("(%d) %d -= %d\n",
 		 vcc->vci, sk_wmem_alloc_get(sk), ATM_SKB(skb)->acct_truesize);
+	sock_hold(sk);
 	atm_return_tx(vcc, skb);
 	dev_kfree_skb_any(skb);
 	sk->sk_write_space(sk);
+	sock_put(sk);
 }
 
 static int atm_send_aal0(struct atm_vcc *vcc, struct sk_buff *skb)
-- 
2.53.0

