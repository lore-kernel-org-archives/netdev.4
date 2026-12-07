Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628538;
	b=km4EPPKhe3xNHIvwquALKfL/jJCRY9GlEJ4rKFAjLUk9LeuK7Y2OkrL34U6RhpjccddJ
	 k01djBZNEgrj7ZF0JW/le0Sh1V2zSzwSFwgAnHsPDEuC/97sgqKnX3Cbluw/ssiNZl9N3
	 9liOx/j7xNMogu87lcTNPwnzmFJwElGlIp3kRh5RpwoeiDkF6xNxBLrb+rJ4bCiF7oODl
	 wVGMIEQenWisUnGcYJdXVO4Pxb50bvvZy3WKe9OkVNKAyQKwY0l5YoLwPhmd4orgwdA7Y
	 dDA/kRhfktmxdsgDBv0vlWe6JMWRzeB7Fsw+faijWAJBaL2v4HuLmprb0pSWKvilSzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628538;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=GWl7Rbqd0AgZGnSrM+6JOV4PJlgKsXDGkzKvbBgSHdw=;
	b=P4D3IdqphYDjVjhr3rfnKIdAatddU2Yhi5ePhIr/l+oxUJubr6dqWOz7IwMi02Z2U72O
	 VH+coB/VNK3Ln/CmKEA0ki/Cr2yXoUzEekuf2fwf7uhSDqup+iSRK8s023itnjH77+puQ
	 P5GPtDWiXvs8XLiA1eDvzEB+eklpqYZSOazFME1p8RmzZZRH2xFuAKd7Hg6xTEyiOe+9J
	 S/iKZcXJ4s1Jd8FrbUeziE9N2rp4eMqJ4cdUVN6lrUogKwl8pePFt0D1alQizaboyCiI3
	 hwcJAIZEeu4Gid5+u9W1yMVV380sWROGhywzmEG7e2SETw2RQTAAAlJBb02dBHrT6+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="J/2MnMW4";
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B8D5606A322
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 07:28:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B8D5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J/2MnMW4
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8a0880a46e7so1906129b3a.1
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 23:28:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796628538; x=1797233338; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GWl7Rbqd0AgZGnSrM+6JOV4PJlgKsXDGkzKvbBgSHdw=;
        b=J/2MnMW4pPQ3iSXfkS0vtD01XtBNYgppPpyLr3OAki+mX7c44mSZ5JR8J2XaBmp/49
         45fgp1SveUqJIOIOkSEe+8HbMGlevbpiVO6WiPaEk4T2zDXOyn5CUf/wuJRJuW9gaLOf
         djnW7cawUkFpKjhFYRo/CCyH0ATZGx4ybVgZIQx+eb3q2WS/7OoqoMxmMGCzHRWm1SGR
         xoTTnTGKcp37Q96Q8MRkx6RAdlkQkD2BwYLXsugncn1iDfZmWpAS1D4panCwwlgkD7cV
         uYSOw2p5gldFDg7BXS73gtibxRHIqfdrepk0SMn227qP7ip7IKzqXlXF8ZROcmk6qSuy
         u0mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796628538; x=1797233338;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GWl7Rbqd0AgZGnSrM+6JOV4PJlgKsXDGkzKvbBgSHdw=;
        b=cBhOOwMAGk71RNZq91mrMCNWTEO6Ny7GXBommcOdcxQQbIM3WZPZMeZ+/rsvVUD6lC
         S/qABRTce3W5/uj7MF3Oc0P6l2CyNC6YUKGH0I/PEWWQHQ+fH326SW4Zg4c2DgNhl2x7
         FzjdBR8k8wac0bdIYkzxxZki2/8wZdFnUAzkrPpxmSDPf/441xjMBxSbkhrcPqv73IRD
         RrVV4Z0NlkuNB97JnvnnBU+s4UylWMJeNn+jUHA4660o6B1McUbi37vJaZ1TjL14IaIn
         qTXivexoc8QhukeSSANIlXOt4V91QBMDhJIYfwIFWsyUEtsahHZU6fFrOmicqkPK2YRo
         BQaA==
X-Forwarded-Encrypted: i=1; AL+hErHy15kj9c9tk3GjxLTgkO8wCdGIdM8tOqRdK6Dblunk6CKXB4TZbu138c/l3FCLMUjt5NKQHzw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9InnfHMDZwpi32ufeUOf+eZWsCwRnlEofi16BUjueIR3hSMgU5
	wFB/ON4UyurAeqNBLkpwSagkAfI4s58+XnwkJkfnMmgds3iKdaECqVnF
X-Gm-Gg: AZFdTZerJ/TCmYSYIU/LtSBC87jrxh3Nmfv31iH18FickMmqSfLTS5lhnHTZRrv/Hrf
	vJ6J1sxuWWyZ3MEP8r10Hr3WD01kovi5kiqdtZAvy/ZiRvgdxXiPzJJfQgoXMoTsO9lV6CQOFHS
	x9FNiZvURG0K0ySEmwZngZbsjAE0lcfsav0pKWYfvSdMgzuhy9lPXHYpZ7bWigRx35/RscV0oW3
	9wCDKJ3y/0JGj6TmV2KvPduJ7HUR7gqyhuuTGfTaUNJApZn26cJ9LWxYZsqxJ+pP5efleLDvo0i
	8U7H9FKxXQ0U6XeEOjevbQwIRhe8ln1CC72/6GDGVWEK2T0+iCJX3yL1aDBuW0XoSZT5ow9zctm
	DH7PTCDHD/rbvacloK8dH14qDVSJtX/ngrZfaIFopOayO8LmyA7GiOOZtukq7OvOWsmIo4OPVjk
	i6YHDX7g4KX5GgMw7qw55efCXLvHb91xruRmxUiRZ/c1w7Szc371vYboLGME2KZczktYhjdVUET
	gm71qBabsQGTGAhvH60bwA6iABsnOhPMl1+7wHujp0LCmHVZ59vTM+lI8DmMvynzyznp8WV616n
	bFbEK51YQ+Gc047toxI7Y3P6WP4euNn4TFNGNj/GulRZzVnEwcB+wJs=
X-Received: by 2002:a05:6a00:2f98:b0:8e0:bf84:7187 with SMTP id d2e1a72fcca58-8e0bf84741amr2114309b3a.9.1796628537456;
        Sun, 06 Dec 2026 23:28:57 -0800 (PST)
Received: from [127.0.0.1] ([219.152.236.33])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e0daf71c7asm1841322b3a.47.2026.12.06.23.28.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 23:28:57 -0800 (PST)
From: zhuorao yang <alex000young@gmail.com>
To: idosch@nvidia.com
Cc: dsahern@kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 netdev@vger.kernel.org, johan@kernel.org
Subject: [PATCH net v3] ipv6: Do not mark temporary addresses as permanent
Date: Mon, 07 Dec 2026 03:58:56 +0000
Message-ID: <329ac4f0f3d94bbd8d854d3e182794fb@kernelpatch.local>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

This is v3, posted as a new thread as requested by the netdev process.

From 35a35d967cf4a170d171b4bb84d406a69fc57218 Mon Sep 17 00:00:00 2001
From: zhuorao yang <alex000young@gmail.com>
Date: Mon, 7 Dec 2026 11:42:21 +0800
Subject: [PATCH net v3] ipv6: Do not mark temporary addresses as permanent

When userspace omits IFA_CACHEINFO or supplies a non-finite valid
lifetime, RTM_NEWADDR initially marks an address permanent. A later
finite valid lifetime clears that flag before the address is modified.
inet6_addr_modify() clears the permanent bit on the existing address and
then ORs the requested flags back, but leaves IFA_F_TEMPORARY set. This
creates a temporary address with permanent semantics.

If keep_addr_on_down is enabled, addrconf_ifdown() first removes the
address from tempaddr_list and then preserves it because it is marked
permanent. A later RTM_DELADDR calls ipv6_del_addr(), which deletes the
already poisoned tmp_list node.

Temporary addresses are never permanent. Clear IFA_F_PERMANENT from
the requested flags when modifying a temporary address so that the
existing replace operation remains supported without creating an invalid
flag combination.

Fixes: f1705ec197e7 ("net: ipv6: Make address flushing on ifdown optional")
Signed-off-by: zhuorao yang <alex000young@gmail.com>
---
Changes in v3:
- Post as a new thread as requested by the netdev process.
- Use the more accurate subject: ipv6: Do not mark temporary addresses as per=
manent.
- Clarify that the invalid state also occurs with a non-finite valid lifetime.
- Remove the redundant source comment.
- Link to v1: https://lore.kernel.org/all/20261201122605.8080-1-alex000young@=
gmail.com/
- Link to v2: https://lore.kernel.org/all/bf54add17e884aa5853605ca2d8ea6f7@ke=
rnelpatch.local/

 net/ipv6/addrconf.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/ipv6/addrconf.c b/net/ipv6/addrconf.c
index d9d13e78bf13..e8d8fbc9e80d 100644
--- a/net/ipv6/addrconf.c
+++ b/net/ipv6/addrconf.c
@@ -4928,6 +4928,9 @@ static int inet6_addr_modify(struct net *net, struct in=
et6_ifaddr *ifp,
 	if (!(ifp->flags & IFA_F_TENTATIVE) || ifp->flags & IFA_F_DADFAILED)
 		cfg->ifa_flags &=3D ~IFA_F_OPTIMISTIC;
=20
+	if (ifp->flags & IFA_F_TEMPORARY)
+		cfg->ifa_flags &=3D ~IFA_F_PERMANENT;
+
 	if (cfg->peer_pfx &&
 	    memcmp(&ifp->peer_addr, cfg->peer_pfx, sizeof(struct in6_addr))) {
 		if (!ipv6_addr_any(&ifp->peer_addr))
--=20
2.56.0
