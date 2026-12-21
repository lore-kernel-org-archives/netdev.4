Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797897426;
	b=jFtcclgW/VQZCdqN89HQfhStBP7lEgiJdgX42lKGeZjiFOs8mmTziugrChGA/zlI5Fgr
	 Fl1uTJcDohJJj9DT1ZFeaTQmVsuU4G5vZV1nCJXslINuilKfCM/CCDeHuPxryfdlpQHcX
	 wB7Pn6ATMZOa7GjF2yQ71BZEhV8ExZuJXMamcKvsaB68vkcX7rSNCnz4E1ISR+8q5d1R1
	 vi6/VWSnuBCfjXnCsOKbmXFqmVsJ6niMZ50kYhdBEp/jNPw1beQlZXsrpKbhhCVpjEOQg
	 +rF4gnRnrKIo1X2gE6TllqAxXpX0atXAZF7Kh42dlrpYx9KmCr6OVYDdYPEKe9yLn9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797897426;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uqO72aSdBGbW0y6W4oaIsdEe6lFC4VvaXhPis3bslyk=;
	b=z6FAPaEKAvSsdQ19s1b/onVjdC8mJrXVnKc0SEZGKeUa24giLRQe/8szdpE0od0J7F+V
	 Bs0ko6Qkf5L3LS4KWUQAZEB4yY7Ip7wHPOVb0W9IM8wImKS11ukFV/QAdJFE7dCsTdRgh
	 auWLgKjUKlZPae/9Y6cGAKf3GZedtvMoIi8efZbKDzANP3QU85F/aZScA9YV2AuSz7fM7
	 u0jo7UFokolJFqNOuBg73ZpC8PHbAjWWYq5IoN+epD53JtQO0V1KuLkYn4le2Gs8Vmijk
	 KNz/KvirTyi/LDcBEfDltmUZoopiPJAuYpwv9I+tT4KH9+gyWFlv71O27yM/TKwoGtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JyD3R7rC;
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0F5F606A682
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 23:57:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0F5F606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JyD3R7rC
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-7206decfbc3so162359eaf.2
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 15:57:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797897424; x=1798502224; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uqO72aSdBGbW0y6W4oaIsdEe6lFC4VvaXhPis3bslyk=;
        b=JyD3R7rC//j13E2JnfnHQp04Q0Zu0UDFqUY7UNRPO2S13UIvH11IVxHuierojwXQ8n
         aVD82rOmvE/DcOa6HJltxApIG31QkhO6vtALCSi2+30yxw2Jrj0L7RoHysdmiWAzmTVT
         lla/kxRMKyvBfXKrXFE0b4Xq7vV/zalrnZ9Ck2hMZ5vcBi/P2AkdZP3oqX1IX65mCZYj
         2IKmYSRUUwSDb3Wg1zZk7u2YPiRESWxAuyPZGjt0Lvs4Err9odXk8DBvSr6lQ60wiXd+
         THfgmRoHLE3pcUmRnHtoQvxi/stiN+qTpTXkqr2npCM9g+qT5CZQFshtnUzoeKIQZj/N
         JeWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797897424; x=1798502224;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uqO72aSdBGbW0y6W4oaIsdEe6lFC4VvaXhPis3bslyk=;
        b=suCjybH2oWI+JD/rmkvJolIR/vplbO4iCryF7Mso1rBd5TEFnDPHTYse/+rABzCmrR
         3XH+jSyt8hvFJ+PI5QTHMUSixyQbJ9N2CpTgE61xXBZb/PyLD+r9WmwL3vJlYdavJou3
         hk3j7AF0KdqrgH+0owpT2BMmw1PJratUMBoZEA7tQC1YeuTXB5GFXdGHUvMUwGQf6OlU
         iJi6Zntxvgw8cqyi5m4SK1nKfdRqEyLnj934WFyG5kjO5uUIdwnr9nEFqmS+FisdPAeE
         COtF6N94Y6o7qAuGJpuxycqlh1/RYcJYnW4VyIPAdiQmIR8YbbHX5z4QbP/VFoLthf1A
         81EQ==
X-Forwarded-Encrypted: i=1; AL+hErGvzONqmSv/23eqYU4EcEFPX5Jdu0HepXF31rPzSyrq/WsCunAMhmMIN5b5tbeTYeJfzLqVHps=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZ4BD4EpbNL/Dzf9Bxz/i1y5ERzS40W4XdrpXZJ+p/qPuo0ycO
	O8CNPAHI5PjPkRItgMeETS8LY9h/ocn0GU+Q0N55Ymo+QZ1dI+sgfLXmsbEsuC0H
X-Gm-Gg: AZFdTZdepoxAA07UKr13FkG33i0TIPt0B4nMfY9w8Nf0H+xFvzZYcMaX9UjOcBQ5ruH
	JisnKAZmitRrcQnzOGGFed/irgkbfuOK2wx7SdyAWYGtFfukYkVbjGLvUnAzIclY54EjLkd65U0
	gs8RbVKtkCYXkEGKtdPI1/xFDXCfHE+AncT08qDNkVtVkfe87cP7uQOoc/xYTRRqrmrjTgRYD5e
	rUztfwfJG/1gTRjB8rUDhTCITo5JDTfBRkRgbwWImiU+p99uxYW1xdct1pWRsXECSVyuzHKC+nm
	AnNYPat/BVLXyXvxlM2kQWX+cG0r6/i9haKmvnSgQ4tb+Cfk3e+B7DFPrsjzp7/Xtqs8O92Ph4Q
	Lof5SqxOsEi4AYxp5jDrilByyeFyMoWmtKZ/w5qVufe+hnbHnuYAgtPO9jyMfg4kSAuXk2kxYp3
	zueakHOzebtQuHBmSEni+9K1hLICfmL5bkyUB88ITjzTyPfrs49dlDWA3+KbMlnWn51WGyAavXG
	CYmoJ9S/dRP6qfKu2zdHONF9CV/JEfC/eiyUc8cqnSfQLrifo/IDgQ8IjaTu1ffylINPq+fAPuO
	zKe+mqO/HZ8YifNZMispzCZKoDFhFECC+bKC7ra89fLRysJUTpCVC6Ya157Gyz93m2QrXpVi5jr
	194ws65zh6JMd2N0e24L4TnKgDwqsYOPANaQ2vGo=
X-Received: by 2002:a05:6820:1387:b0:723:9bec:388a with SMTP id 006d021491bc7-73ac59021fcmr287149eaf.47.1797897424639;
        Mon, 21 Dec 2026 15:57:04 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-51204326681sm7967039fac.1.2026.12.21.15.57.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 15:57:04 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Antonio Quartulli <antonio@openvpn.net>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Sabrina Dubroca <sd@queasysnail.net>
Cc: Ralf Lici <ralf@mandelbit.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] selftests: ovpn: fix socket leak in nl_ctx_alloc_flags()
Date: Mon, 21 Dec 2026 23:57:01 +0000
Message-ID: <20261221235701.1021323-1-bailuyao1997@gmail.com>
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

nl_ctx_alloc_flags() allocates and connects a netlink socket before it
resolves the ovpn generic netlink family. When genl_ctrl_resolve()
fails, for example on a kernel without ovpn support, the code jumps to
err_free, which only frees ctx, so the socket is not freed. The error
paths before and after this one go to err_sock. ovpn-cli exits soon
after this failure, so the leak only shows under a leak checker.

Jump to err_sock here as well, so that the socket is freed with
nl_socket_free().

This was found with an experimental script that looks for error gotos
that skip the release of something the function has already acquired.
We wrote it for a research project that turns review feedback on
earlier kernel patches into search rules. The hit was then checked by an
AI code review agent, and I confirmed it by reading the code.

I tested by building ovpn-cli with -fsanitize=address and running
"ovpn-cli get_peer lo" in a QEMU guest whose kernel
(v7.4-rc7-58-gdb76e4b3b62c) has no ovpn support, so that
genl_ctrl_resolve() fails. Without this patch LeakSanitizer reports the
64 bytes allocated by the nl_socket_alloc() call in
nl_ctx_alloc_flags() and the 224 bytes of the callback set that belongs
to that socket. With this patch it reports no leak.

Fixes: 959bc330a439 ("testing/selftests: add test tool and scripts for ovpn module")
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 tools/testing/selftests/net/ovpn/ovpn-cli.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

The fix and this changelog were drafted with an AI coding assistant and
checked by a separate AI review pass; I reviewed the analysis and the
change before sending.

For the test, ovpn-cli.c was built outside the selftests Makefile,
against the UAPI headers of the same tree. The build and run scripts
are not part of this patch; I can send them if that is useful.

The nla_put_failure path of the same function does not drop the
reference it holds on ctx->nl_cb, unlike nl_ctx_free(). I left it alone
because I found no way to reach it (the message has just been
allocated); I can add it if you prefer.

diff --git a/tools/testing/selftests/net/ovpn/ovpn-cli.c b/tools/testing/selftests/net/ovpn/ovpn-cli.c
index 00b80bc5157f..ebc1d694e932 100644
--- a/tools/testing/selftests/net/ovpn/ovpn-cli.c
+++ b/tools/testing/selftests/net/ovpn/ovpn-cli.c
@@ -204,7 +204,7 @@ static struct nl_ctx *nl_ctx_alloc_flags(struct ovpn_ctx *ovpn, int cmd,
 	if (ctx->ovpn_dco_id < 0) {
 		fprintf(stderr, "cannot find ovpn_dco netlink component: %d\n",
 			ctx->ovpn_dco_id);
-		goto err_free;
+		goto err_sock;
 	}
 
 	ctx->nl_msg = nlmsg_alloc();

base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
-- 
2.43.0

