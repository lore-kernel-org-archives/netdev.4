Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798109126;
	b=GTP2DGuyt2mvRqQF3oDSSndqhpnapARiU04+g2RkEcXrW6KPosiQQB7HTm03zS0SQEqR
	 ihw5j/9HkdNYhq6qT7MUhb04dsTo6XVLjLUYM5UEKWZpS2WWO6tUm7rpzgzhJkWRnPgs+
	 rkIscnc5y+7h4kwZ0HJom8UEs7PMOGy0gYWHG1w2640qe7WmGB+sXKKA9G1+o5rYnxAQ4
	 Ee6xferpdHWzTuQatYLCVJSXZdr0611EWCrmdowSutcaaQh2HOQxSqGJ4JGHBigQVs996
	 t/++CVRVm7rOz8LX5dgcDgqsAzQaqIxoCFlYmQwfX9vO6tGKGJi/A1vKmocUtbGux/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798109126;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9+XmlqVDuFE9RdSMVoYh+H9tkNMkfzXPEeR2n1TlKos=;
	b=WAvA8t1hzqJrqE6r7exwMs7VAe5Hy3OIP4iqcofNL/HlwFTNM1J+AijGbg5Vw7VD3hsK
	 os3WGf35PilOIHblH+vvgU/PK/7qKUwBnSX8BMpjmyjLz+VH6iuXnGQIyUHV0BuX+pdTN
	 kzD7sqRBXiQIA45IpY3HatsBQ2Q0yIwOwL1EqAhg0CrpmgEvu2qECjrwnXUifyZvMDrP3
	 5jScHnZOQ3jxvPyKgaQF2ohNmwngiB+dtR6kiSt+UCQ4IZbU2GaQm3uM1GYD3/oQIuejN
	 9VxYrWrYDi4zLPJffQ/VQiJE5QxVkxT11gyQvcoyKR2zPlOggo/Zk+rgUb/f3hue4rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bk4Gu0of;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F36C4606A324
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 10:45:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F36C4606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bk4Gu0of
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so1867025c88.0
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 02:45:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798109125; x=1798713925; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9+XmlqVDuFE9RdSMVoYh+H9tkNMkfzXPEeR2n1TlKos=;
        b=bk4Gu0ofhroIppVZEfxSe+BT0r5/CRZ+8gS1YY6pBprdmLzwJWJqkWzu3KJ5tWKNfP
         bmqTWiECn7yLdTk+zzZDxYTHoLB4BeJbyDPLUuPh0gF5+p7VjdBIg46uFbxJqZOPMrt3
         ud/5XoSQAzN2DgYg89eCSzykGz/Nc+uYO3+uWN4XUeCu8uufelR8qlNI6ZLB4kt9iATa
         s657eVIzEeJ7SuSHGMp+PB6pEepTwOyXFgtKRDgIeVLn/mxieNashjgwhmRZAY+ddjOL
         eFeD88Rl/XPdEj8lWY8Md4HDdGzW5YWrv75B5bHW52ok+Gmc94plD5SGq4guuUU6julK
         O8vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798109125; x=1798713925;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9+XmlqVDuFE9RdSMVoYh+H9tkNMkfzXPEeR2n1TlKos=;
        b=nas+q30/08wq/1WR9OJuNjXPaH6EJMEVF0VLKy1Gv3aE0Cu1hteWtZuv0DySmBozez
         kthipUVPvFGu1r+0IRHXbwKpsdlqi3Jq1Mz33rPSAphKN3KpaHGPtFGDLvkC0HVTfTGF
         5/yWJxAKGoVIyatkqVhC4fhHl5h+m/QUxRMfxzaLD2+XkkF1GrIvjSn77fwtGwe0ALFA
         G5B87WlZ9NCOGr3rvdDEJK38jExfiVgky7aixFZAOaf8STy2htHGQmr51lrwgZ/entBL
         I5tF1JXSj1JxXjpny/tYK+AZG0XAyme7RKIaXU3ElLugZdoX9nWBNWu4pqrm/Oj4Mz6Y
         tzhQ==
X-Forwarded-Encrypted: i=1; AL+hErGfS5SwkYYAb3o7QR6AWlXBUb5/7sDNdjmXXXetPWMAPazVkmUnp6ChiYYT8jwVeZ+xdq+bCy0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEuVi1WsXr1EIRWuN4+pTUszYqv8nkIAW/At7HyUEBQXwZxUc1X
	RMxEPmMuJhPU3f62LV/amOo41TZAR64UoP6Pr9EHZ2PewS8W6LBYfKg=
X-Gm-Gg: AZFdTZdRF+gtLaMHU6cCMLdFaWgRYv+a6puqEbaOCgfqWZpXN4tom8m/oCCy9Y0+ZST
	hOaY7ZyxNNr3FeqN49aQRFOUmwiSvsBCWKDIaYYMSrhnOQbSN9pQIUueTKotvVev/Ygk64cn1ui
	nL25/XGKKuWU5uIT7fqo+irc5+N5vMs25ohwoDU1UFAol11bk2thucljj7S44W0qiWbv9Fexr9p
	Tij4RZWORCTa7+yIb/ZpXY9nMMJ/0QT3z/aoHjyaNnAhkU1gYe23NcFT2bBHp6qRnLLTTgc1Rto
	paSyz4eTZL26E1GFftn2Oph3XA0ILGv1GIbYmAGCW1vu2DYemUblGIsDPPVVm7Yl4wmIuWIjJEi
	npgHTeXFpf3tR3jf7E18zeGpXXhNlULSNxoNn6oLJ/DtxBscwJFsiJk5/yQX5L34Qw3NAf9eqyh
	WZeLTh9ywrLXmSgmYxzMxeMIkaCkWGofnt2ahMhPUlk9jA8QRIgVD9sZYAtCFl7aTmovCnpFYjE
	WOu8Ah+pntxd8AQi0yukwN15ztiB31oF1P9yU/PwM515mqbD7/+NKkh2ADQOoLcwJKzkiV1iev3
	wyK5S5gq23DucSZQY6o+lTao80MD/YpcCr6VN3Ahlh6QwsmcJrrKOcobrhdjcdivvcvMsQSOfG3
	KxqXSlvdUR8Ng
X-Received: by 2002:a05:7022:283:10b0:1b6:1e04:6f2 with SMTP id a92af1059eb24-1c9b383220cmr8164343c88.3.1798109124969;
        Thu, 24 Dec 2026 02:45:24 -0800 (PST)
Received: from MalHyuk.localdomain ([211.201.32.99])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18dd03sm50037500c88.5.2026.12.24.02.45.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:45:24 -0800 (PST)
From: "JongHyuk Kim(MalHyuk)" <malhyuk97@gmail.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	netdev@vger.kernel.org
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH] xfrm: interface: make the skb head writable before transforming
Date: Thu, 24 Dec 2026 19:45:19 +0900
Message-ID: <20261224104519.868666-1-malhyuk97@gmail.com>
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

xfrmi_xmit() hands the skb to the transform, which rewrites and can move
the network header. When the skb is a clone (for example a tc mirred
redirect into the xfrm interface) its head is shared, so the rewrite
writes into memory another reference owns. Cow the head before the
transform, matching commit a45dbf182137 ("ipvlan: make outbound skb
headers writable").

Reproduced on v6.12.123 with KASAN by redirecting a cloned frame into an
xfrm interface with a transport-mode SA behind a delaying qdisc; KASAN
reports an out-of-bounds write on the output path. Reachable without
privilege on kernels with unprivileged user namespaces, admin only
otherwise. I only observed a crash.
Fixes: f203b76d7809 ("xfrm: Add virtual xfrm interfaces")
Signed-off-by: JongHyuk Kim(MalHyuk) <malhyuk97@gmail.com>
---
 net/xfrm/xfrm_interface_core.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/xfrm/xfrm_interface_core.c b/net/xfrm/xfrm_interface_core.c
index 52c0dc28ea749..92edf890abbbd 100644
--- a/net/xfrm/xfrm_interface_core.c
+++ b/net/xfrm/xfrm_interface_core.c
@@ -587,6 +587,9 @@ static netdev_tx_t xfrmi_xmit(struct sk_buff *skb, struct net_device *dev)
 
 	fl.flowi_oif = xi->p.link;
 
+	if (skb_cow_head(skb, 0))
+		goto tx_err;
+
 	ret = xfrmi_xmit2(skb, dev, &fl);
 	if (ret < 0)
 		goto tx_err;
-- 
2.43.0

