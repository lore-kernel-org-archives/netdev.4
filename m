Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797099564;
	b=yWR6unxSpfNTIciYweHLKqxtSLNm5gKgNjSpgwPKcUFSrfOIJDVPYNMFV5qO32DsZl/M
	 mTVnPaDXzVkglZ00qJRS4wzpeXvmUJWmQO4CdI24eatT7oBQZNNBfugTPAAcCC4jrdVP1
	 niXDT84ztPPiRDyvP0lwm4sWxHlocQWL1OFb+vVMBK8ppll1Yk3yhNNd9FAhNEZIahDT9
	 tvb2o5SE2TIeZWkbN2vfqrNiyoq+tEvXDQW8uGtpG2vIiGMLMJF6kSor0n58I2tOeOzcC
	 Cqm1Tu3H1Nvm7Kg+PiKat3sEV133EnjHu4AJEcIvmr697DQvETHGX7EKnnl5LWxatMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099564;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YJbO1gM5A57d6Wx/IHuY3f3giENLTSMiP9wMPRKOlqI=;
	b=iepzv2UudapFMHNhXdLufd3v3FZNIRRjHGdb7ofuJe5hBQxWFqO4AcvCvvnRGj2Z9NW0
	 lZS7hMWG/qyI7BypMNOf6LjgSe1CELzmriueMg/+gHRYazSXFtpRogxrwyTZWmXvzmnZ6
	 7/QEj53Zht5lP3BJz16g9JpJpqGdtd38xH5G54atb/Lz93mUhny9IX7jvk+n+GCSZqYc7
	 1m+RRIswGpw26EE93tW69R/r4mfSUDe1UYxJvsnwGyWYrwOjHeFwQOG1mHys9K07telaE
	 ddm/I8uc3O0AG9zwhoWougnyScbBa3888Jbo+elfsaMAnOPpYA+4kkQdJy5+YunQT+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PS2NwdD9;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3BB9606A31D
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 18:19:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3BB9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PS2NwdD9
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f04bea9a93so18279315ad.3
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 10:19:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797099563; x=1797704363; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YJbO1gM5A57d6Wx/IHuY3f3giENLTSMiP9wMPRKOlqI=;
        b=PS2NwdD9umOZrQdn6Z0I9Pgtax0UunrhqxhimO458Sq5yCxETcgn+eZWvH7O/EJHas
         5JZxZZXceY04V/awlzXknFB1LdMFh6FdTn0IVT/xnEoraeGXHzEBUX19+0VaaoHBGz2H
         p4M3MU1+FaPVMzUSP2Y7jM0jXMe/hzwGEBRdSkG+Xgh6dQXaZvdb7iVS2AUDsfGt0hkR
         jYe6eG9Mf4IsKTMnXNojeLTw8PdKj8x/6jgQXiWH3Bc0yiRYBwiAh7DGDJhX/Z0DFime
         6kmXQEZCD0cbTBnBmDTO4KwL6dZ3vyzbera/sv0iuD5xRrVqwfd0K7xiOJgPKtFMrt7w
         AfMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797099563; x=1797704363;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YJbO1gM5A57d6Wx/IHuY3f3giENLTSMiP9wMPRKOlqI=;
        b=RwkUwhz5+GaC/fwydtsa2see5IzAnXK9J6y+Prpnsh7/khxPGjdPLzxrGET4t4AQ7l
         3s1cRDbY8FoQQIrkp6UxZiNabFmXHuS409FhTOeVz3EGzPsjvkeBD+pNgbUpNmUGPwXb
         s6arI8Rav4QITsOnla0oy0YYV/sUPausqyL528uG9V4Cx3yzvFu0zwbrzjeUEdEky6X9
         K8uvD+xCKWWYR627Unp4pXuRvBK5UXn6PFv/Ak5NecDUlFbH6rQ43To8JoCXcXu+YnxV
         PYPa9j/0J+3MoT7Ba3fJvaZgm2qjHwXgOzR4POFjn4ESuAcK3QpA6R2TY8V52fYF8r1N
         W/6w==
X-Forwarded-Encrypted: i=1; AL+hErGRDe78wa7wzWxfGPx0I6IeX3tW4AFNY9zOhMx714Ze4q0wriT68wkei0EeCI3fINy4XeKo3RQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFlxvCP9d5uV7JvGlb811fjN/oA7+0Biiv7vtzdkOFsFrrskbja
	0M6/lkrNoO1tbagBjRzMshOcLdk6gCpYbnqeF2QMIaDxiajZs/Wdr2tUWb7w/T/3
X-Gm-Gg: AZFdTZdODnj39Q4KNGHxAxSEq6093bjRwL3I3B5uAjDuftk8sXCoEi6E6meVPQOvGGU
	8jYXhcAhG8dwSKnAdGXxFJPNePrf67Xk0MBMKu1mA99GuehRMmGWPKIAuRu+73tnPu93jmv+RvL
	QaPlVIMXfWcX0sdMidDibP6rvFgB7eeGpI241xg12FJUBUI/VzcaNH+ErhstuHoXN402HZrBd3D
	bBZDYl/n27W0Nys96FvyeCD3/x8nYCrZ2AynRVBiVcqf/lWqOcRWZdt03ieaCXX6GUyE1q07xZt
	e7hK6hfEF0XWzhvp9CxGE9TTiOHX8ttJkStNIkLhM4gW6Wok0ZMjLemQwIzFRd1yx9jzglCKfK2
	jfA33jgHi+zSmBtkQa43B4RXK59OabhW2dvwhLa8fwtfInE0o3irpDWE4oZJJ6v7BJgXWPAyzgK
	6HHXt1HCeUtZ8n42bkqGG/BNh5mhYa9C+E5UZQJ9dvZRPPA8vH/mEXGx2oz27/rWaDF4T4mimhG
	aQYmgNjA76tTpO3HEFgDVYSMFzWx5YHiR1rVvL/kziKDJPYW43nEdnIr/SV4wle/xojur3auS8D
	wQVzJ3Evm9UMgqBsOzVgwCWaz+Xilma/pvorKLlkZB5cFvrhaW1JL8MfVBjeDBQ6iA+rt3LTlqU
	mmKh6HG2aU4JmNJPfCwmJZGxr7OH4yAmmBF/mmftTpkTI5xjBYdYv5OOrmeqa17jeL7KDQjJm/p
	eo
X-Received: by 2002:a17:903:2443:b0:2e9:cb4:b345 with SMTP id d9443c01a7336-2f4a978bc88mr12208045ad.55.1797099562953;
        Sat, 12 Dec 2026 10:19:22 -0800 (PST)
Received: from localhost.itotolink.net ([42.119.84.11])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b2d61401sm6758415ad.3.2026.12.12.10.19.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 10:19:21 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: stable@vger.kernel.org
Cc: davem@davemloft.net,
	dsahern@kernel.org,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	netdev@vger.kernel.org,
	Damiano Melotti <melotti@google.com>,
	Ido Schimmel <idosch@nvidia.com>,
	Lee Seong Hyeon <ihopenre@gmail.com>
Subject: [PATCH 6.12.y] ipv6: fix potential UAF caused by ip6_forward_proxy_check()
Date: Sun, 13 Dec 2026 01:19:07 +0700
Message-ID: <20261212181907.59414-1-ihopenre@gmail.com>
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

From: Eric Dumazet <edumazet@google.com>

commit 7aaa8f5e45a92678256c1e17f1fa2c2f45c61dd1 upstream.

ip6_forward_proxy_check() calls pskb_may_pull() which might re-allocate
skb->head.

Reload ipv6_hdr() after the pskb_may_pull() call to avoid using
the freed memory.

Fixes: e21e0b5f19ac ("[IPV6] NDISC: Handle NDP messages to proxied addresses.")
Reported-by: Damiano Melotti <melotti@google.com>
Signed-off-by: Eric Dumazet <edumazet@google.com>
Reviewed-by: David Ahern <dsahern@kernel.org>
Reviewed-by: Ido Schimmel <idosch@nvidia.com>
Link: https://patch.msgid.link/20260505130056.2927197-1-edumazet@google.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>
---

Notes:
    Build-tested only: make W=1 net/ipv6/ip6_output.o (x86_64 defconfig + MAC80211/IPV6=y), no warnings. Not runtime tested; no reproducer was run.

 net/ipv6/ip6_output.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/ipv6/ip6_output.c b/net/ipv6/ip6_output.c
index 65a5f7c2952..5c7a5a2b99c 100644
--- a/net/ipv6/ip6_output.c
+++ b/net/ipv6/ip6_output.c
@@ -463,6 +463,7 @@ static int ip6_forward_proxy_check(struct sk_buff *skb)
 		default:
 			break;
 		}
+		hdr = ipv6_hdr(skb);
 	}
 
 	/*
@@ -576,6 +577,8 @@ int ip6_forward(struct sk_buff *skb)
 	if (READ_ONCE(net->ipv6.devconf_all->proxy_ndp) &&
 	    pneigh_lookup(&nd_tbl, net, &hdr->daddr, skb->dev, 0)) {
 		int proxied = ip6_forward_proxy_check(skb);
+
+		hdr = ipv6_hdr(skb);
 		if (proxied > 0) {
 			/* It's tempting to decrease the hop limit
 			 * here by 1, as we do at the end of the
-- 
2.53.0

