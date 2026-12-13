Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797203138;
	b=lF3J0H7q5hfxV6BsguyapYHYT1XYv8MNdHSvCo6RuPIgZ7yLHaCLQH/1kDw1oFG7MeNB
	 VRCVjOibb+4Jaclr1jf3bmkGM3pg+CwrX8y803kRkV1kyO2OGepdcREGPo3Bj2GAi+v0V
	 t60XH/4cB3YgL9dt76/wlXX+JHzZTrU485ZYAU5HA3NM06Dir2nbx5dzLPxU6adRSbZlG
	 HcBG/pBcF5kKP6HxVRkOM1Ijso64oTk3INNHt6i/GH+BBYPnfGsWMCQgt5aB+uNn2QY6S
	 +d3v4Z+vJD/DLpYg4bGvqOjx1mhCtYovZZuBawkZCvK1fSpwVNIAYshCCd3xyk5+8KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797203138;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5COtZ0X4tDAOs8hj5c9RgDIpfhzIGbmysSJUZuC9B2Y=;
	b=okja5usbywFq67DLcUSvDyyb6LDRJLecXz8511ppEyhj1BxSGY+4jL00BposOpk2sRIy
	 4CmFuAmY0bXIPeFMCP90CUV+MRi2r6FgEcktfqalSrZEUaeyDlDy+xd2CwkExIbFAu/rr
	 4tUeSAPEZQCGvAivJQPvYtiRmX41SATPY8n2ILJinFxTxIgYWnC3hhFxr1OjNXsBp3iJh
	 7oaN8aKucFOmb/PdU9NMQERVIGK55nD0HY63lDSA5fkR929rCDauaz8B5UcyCGAmqGqSL
	 yUHs5VLfr8GKytl0Jb7Gyjw/Cr3PFKy0qo3sWrWgS5Qf7XPQTMNGFr1yFrqmGKoVKOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hGNmtscR;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFD1A606A685
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 23:05:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFD1A606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hGNmtscR
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5ffcf1681so3340055c88.1
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 15:05:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797203137; x=1797807937; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5COtZ0X4tDAOs8hj5c9RgDIpfhzIGbmysSJUZuC9B2Y=;
        b=hGNmtscRM5+vO9gA9cRUBD3v8u4D3Oc7KSEMjjQIXB75SAFZb1ZeAEy99C9MKuS697
         whtOiRViGnMW1nT9knWNVuSfR3kiPBCi3XMjXNxpYpbPBjzBAbEDv04GV0eea6P70jCV
         bWcDiWoFXPkUA2oniEQr/GPIp6Fhwj3UdBCBJzVgSknc/LD3W7YKfV4i+t9MhEqn9kDy
         dz56m1E6K6V/nkQY8ZBlYk7ERij5jw/PZozoLUhqdWESnRAugRY9cG+JlIKA/JH09WOy
         AjP7/XeJQeWRXiJTYyq47Y9Cb1VBkMT3038sdmKnoFBHcSzERw8sHbe0iZkYhFP6pnOc
         ZU0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797203137; x=1797807937;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5COtZ0X4tDAOs8hj5c9RgDIpfhzIGbmysSJUZuC9B2Y=;
        b=EcFX5GW6qZo1dRDfGiBxx4Gwb/IobE6BFug6qOFh5HqA1NB/kcx/gdV3kJ0zVCKLCb
         EHrS75lcyRgQW4s8YlBEUlxe0YISGrfJZk/s8tZjc4JxTchCwQDVbHK7BHDswmiY9PhN
         oCvQiWoGNDRdXFe7SLDBK2fk42EJIjmRIZyKr/uBHG4gJ4QNaWalC46gcqneRHVnfjvO
         iNBJttXLzDG7UIZqOqV6hAdv2ZWxy7xEZfSdsCpu0AbSNuJb4eKR7EaD9zEUZxqdTyhI
         HmScaLhYE6Nuea83pCdB/nsoUZkkijqhOp/7JxTdUYw0W9rOeBdUSRHf2zVAKOyiSPqc
         4KrQ==
X-Gm-Message-State: APuU4Z/O2EINBTVCnShRVeZmKfepqAG7v7htojhVigqViyTe/mhNclW1
	fRweVRjFmC9Vr4HhhUJQV7oz9PECJQhxjta1G8vU6CTZw3Hmqms24yy50lzspA==
X-Gm-Gg: AZFdTZdQRhePmtalCTiUFrw+oGWJFJ2pmv56L0NVOw4NTMZoMxrIn+87hP2B1egP0Bi
	soM3zHSRpAd1jsZEPhK2lZxq0gkTgijw4hu8UV7ORyPpKnLRFpoM2h4W9ZVeZpx7O+9V3ZYG7eE
	ctyIt21prbdFxGE/jD4TxGJbX5/kXU5Ux9Dk5X84XcAjsYzWldXa2KmCXM1TZlkf4rInDVy/5/w
	4i7zkelvkTRLzXDk2a39tyPXk4iuZ8QeJVPzIwsJ1r//amjHlp+QXIt4X82x2DR2vjCFYxZ2pXN
	zvtNOdag8cuf3BEacvNmpyXgIphXGEqD7iFp3GlSJmEkOOas4xQSYZ29fxgAGF4koUTVByFkHys
	YxLWdZTcBPTdMwDgiIYrclBGLGCABKkbfByapdu5xaKmx/J5Uo0cs4JvvnI+E5oXz42CB9V9IcZ
	tJYdh1dAxNqZGGtf01i2HbGUSSs6d6GWmaMLextxoh5IpxrBqA2w26P7+Fce6A0hVGqylODQULv
	CnuDqv6BCrxzWtqMD6ZG5VujMn09Ty4Jmpd/141O+ccf8QVyZIJzcwofNVqPwtvH9zese+K6Y6P
	5lHrb1RdvQnMNefmWOGKB/SFOot1ZNF/HsndZ0YVqSMGcCM0KHwtLNKTIy2n/MmaBwMNQ5Oy+QH
	VdsmX2ynIB+WXHr3OBAvjq4sUhxLi4weZXIbWW0Veo2khmw==
X-Received: by 2002:a05:7022:b15e:10b0:1b5:8265:33a7 with SMTP id a92af1059eb24-1b621b86ebcmr3800092c88.17.1797203137014;
        Sun, 13 Dec 2026 15:05:37 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:f1fd:eb00:2fcf:8370])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622149410sm17902188c88.10.2026.12.13.15.05.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 15:05:36 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: David Ahern <dsahern@kernel.org>,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2-next 10/15] ip: l2tp: do not show the previous session's cookie
Date: Sun, 13 Dec 2026 15:05:24 -0800
Message-ID: <20261213230529.2107201-11-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261213230529.2107201-1-dave.seddon.ca@gmail.com>
References: <20261213230529.2107201-1-dave.seddon.ca@gmail.com>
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

"ip l2tp show session" keeps the cookies of one session when it reads
the next, so a session with no cookie is shown with the cookie of the
session before it. The same goes for -j:

  # ip l2tp add tunnel tunnel_id 1 peer_tunnel_id 1 encap udp \
      local 127.0.0.1 remote 127.0.0.1 udp_sport 5000 udp_dport 6000
  # ip l2tp add session tunnel_id 1 session_id 1 peer_session_id 1 \
      cookie 0102030405060708
  # ip l2tp add session tunnel_id 1 session_id 2 peer_session_id 2
  # ip l2tp show session
  Session 1 in tunnel 1
  [...]
    cookie 0102030405060708
  Session 2 in tunnel 1
  [...]
    cookie 0102030405060708

The reorder timeout and the interface name are kept in the same way.
Clear them before each reply is read.

Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
Tested on x86-64 as root in QEMU, kernel 7.4-rc5. With show_cookie.t,
to follow in a testsuite series, 7 of the 12 rows fail before and none
after.

"ip l2tp" cannot change the reorder timeout or add a session with no
interface, so those two were checked with a small netlink sender: a
session after one with a timeout of 500 showed 500, and a PPP session
after an Ethernet one showed "interface name: l2tpeth0". Both are right
now.

 ip/ipl2tp.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/ip/ipl2tp.c b/ip/ipl2tp.c
index 97f7ff08..48b2088a 100644
--- a/ip/ipl2tp.c
+++ b/ip/ipl2tp.c
@@ -343,6 +343,12 @@ static int get_response(struct nlmsghdr *n, void *arg)
 
 	parse_rtattr(attrs, L2TP_ATTR_MAX, (void *)ghdr + GENL_HDRLEN, len);
 
+	/* optional in a reply: do not keep the previous message's */
+	p->cookie_len = 0;
+	p->peer_cookie_len = 0;
+	p->reorder_timeout = 0;
+	p->ifname = NULL;
+
 	if (attrs[L2TP_ATTR_PW_TYPE])
 		p->pw_type = rta_getattr_u16(attrs[L2TP_ATTR_PW_TYPE]);
 	if (attrs[L2TP_ATTR_ENCAP_TYPE])
-- 
2.56.0

