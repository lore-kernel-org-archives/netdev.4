Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522249;
	b=17u+2Xkr9t7SkGJZdNNj3kSuM/Cdu52G1u4U1w9Dpfmv76wXvwp0v1rvuf+dmZHN3wZq
	 AG6zg0PK7j6cf91jXoB2GC/9ssL5pnA9gn/FrlJJJo3LYxjSm55bqkiiiqZisc/MZS6L3
	 +R1IuMrbREff0CVVuDPlk9iFB5kSeyxHZ5nkg6W4JOudUoMSyytMa+8sEEcdTKGL8vsOH
	 AddeYLncIzu6W3iyDsXlWCCnHPcyZy7a/3fB/vL6XAKfOYSYoJoWboKst5cubYbdAPjB9
	 bDSE969g9gW8B/tkq4eHeLyMdZm721XVRNbg6+yDSuMUu5CRbMv2G5Lz7SxMESZQr2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522249;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Qgso2FtPUcwRWsAKcbnf2XqYF8x/yn9xWXLIn+ArHeM=;
	b=tWMViufX0+zU4ZeKCc38UDT70eP2J4DTdn8YEc1VZ8xWMmRqPnJaPyX2IjslsIt9H2pk
	 U5eXtwHEEwQRvYtkkPBdfnFNXPrnmkM6/f+pwdSUt08LzOlvCQcKdYkTtwx8GpV5trxMK
	 z4otfsqxGo26yJCrumVKn0ucl1bDXQAfecCV7l88xR3Yrx8NQabdy4ABmhzJt8YHZ5iCM
	 pqr1pnCT/4sNQaAijpGGoWZVQssoGEVjvNf5N/UxNllffWkP9vR2SIbXS+aLIoX8t+Xtg
	 A+Eu4kSn+CjNF7+KMChjmtc4SfjHFeRx2DWOn8WgSRyqEvMwOyrp1qlFPdkr+IQuJZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VhKxSrCc;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=LuWoRl2T;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50BDC606A332
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 15:44:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50BDC606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VhKxSrCc;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=LuWoRl2T
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797522248;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=Qgso2FtPUcwRWsAKcbnf2XqYF8x/yn9xWXLIn+ArHeM=;
	b=VhKxSrCcSvZ+ryhSxOpZTLPKaXfVCCvCmRUtmeG8CTptKelpqST8AdBgW/LWqeq0lYvwuB
	akF2C+3PsEZ0LpW+qQGPKPdd+OMnozVQ4s0uRhbgQ6j0uc002mOvDs48A1bug/j5ahtdGQ
	q5AjCSnb7qQNG+9ZcA9OH3OuPJXaJ/E=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-8-Y9tpSchBPbW4lSKpMBaYFw-1; Thu, 17 Dec 2026 15:44:05 +0000
X-MC-Unique: Y9tpSchBPbW4lSKpMBaYFw-1
X-Mimecast-MFC-AGG-ID: Y9tpSchBPbW4lSKpMBaYFw_1797522244
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bc07bcb7ebso7120025e9.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 07:44:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797522244; x=1798127044; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qgso2FtPUcwRWsAKcbnf2XqYF8x/yn9xWXLIn+ArHeM=;
        b=LuWoRl2TT5BguxFCU/5VQMB9K+0tw62YX3RAWiranx1zWE/BMYXfPTGsyS7LdAMa4O
         Rj7kwXzkrv6FCeoH8T7gE8dgm8rLwzuytmaS7n8Ucyr/SH1tzS+T/eUl6X9Tu3eAoBva
         S9CwYGC3mPIyyJNb1C6mlKZJUND/tTjYK8ZBTwSM49q3VVBfoEM0YsQY48LELjpkxWVR
         901tamdxykpiG4yFrNON3tj7m2m9biCWmEDYMiAjwUlujCJPj/Kg01+QKrq6mRee4CMw
         Sd0C0gfRFHHQlD0vkmw/bIfJi4J/iVVv9xwLgxYgA6eeZg3SVqgUvGrPeSMj4cE6ph0M
         ISHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797522244; x=1798127044;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Qgso2FtPUcwRWsAKcbnf2XqYF8x/yn9xWXLIn+ArHeM=;
        b=lu4BzzuQ9VmQwfPDOpUr6mNwnOywW7BjlIrxF2LIjnKeuARmRwR51gW+jrhzM1URbY
         WQequlTVi/QukwAkX68Z6sD9YZAZUgkpuqDkBA6BZs7cxEEHfzBjLhJjVfjq0cCq5vFR
         iUokMENYHEZVFVbMgcoLgJxBbE4gSdqs7+xCbQPhxk9kuZOgswfsLKMdgfRMEfRLDe/v
         CpLYc9MruoUVz5B2cTTcxX62lMj7V6gxjIIEdvsdUpdEZrOwSC5iFQG55oeMso3vIJ6z
         wGRloIpuQwG6hfgUp2uVSTHyt7Az0zIGvE8J/jSbtyh5+IrzmDv3wRhQFNEEeZAMYFq4
         Dd3Q==
X-Gm-Message-State: AB4q+uGe55NLSUTFMC/IwaiGVQpGT7NO8IOz6kVgWAcN0yZgUV5+aUgu
	4A6lQMjZ99+24AlhzTD07TzeN0rmgvUubM9c8UUY5FJB7dqGm7uklTuZJ28lqAaZut8Xi3MJMB+
	i4VRkD5AoBXOlrrJIXuwIml5YRjQpXlY0Cohn2fF7PiQfqCF/OuEGVF0GWQQ9YBzYrWt64Iz76x
	BaKzHpMJ3MyChCMo780GfyhbYjHAAoNZUeB9+ApmdJAA==
X-Gm-Gg: AZFdTZc/q5glau97nuXHRNNkZ/yU9MGpE7lfXBp/XBPLojXVWaezxapGT3aiDo2Yycj
	chV6kG6sz+QajTj10IHggzc9QylWqDTCjOpF0aCU7c1SFFMMO8PMHgNrqpzUnR1D1PCx4wIOtqE
	zi8XhrxZAYVkNYWq3R8131bghmlhQVNDTsXtVNoGgl6lNfmyqxP4+EjLwFJGIGgSYLXSUXwYpu0
	QSvWRNavtRuM9l0+nYcWwigr7gCpdMde87NEq6r/OHW44pz+7mWAkRjwVIJ3O05fxVmPui/hPGk
	T1kp3aHiDF3PRrthJMoUQLsy1w+kLofVOi1yBy0F+UwO5yf50XU4U2AzkHFfbaxjv6w1EAadD53
	xJj6ZZm80widiYfC6k3WGEfpPgd5unwcSRgJwCt/KkOd8ZyNXr0s=
X-Received: by 2002:a05:600c:c08b:b0:4bd:a2c5:1baa with SMTP id 5b1f17b1804b1-4bda2c51d6bmr6539065e9.14.1797522237873;
        Thu, 17 Dec 2026 07:43:57 -0800 (PST)
X-Received: by 2002:a05:600c:c08b:b0:4bd:a2c5:1baa with SMTP id 5b1f17b1804b1-4bda2c51d6bmr6538505e9.14.1797522237313;
        Thu, 17 Dec 2026 07:43:57 -0800 (PST)
Received: from stex1 ([80.116.143.202])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfe1070sm264247605e9.15.2026.12.17.07.43.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:43:55 -0800 (PST)
From: Stefano Garzarella <sgarzare@redhat.com>
To: netdev@vger.kernel.org
Cc: Paolo Abeni <pabeni@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	linux-kernel@vger.kernel.org,
	Stefano Garzarella <sgarzare@osdev.it>,
	Stefano Garzarella <sgarzare@redhat.com>
Subject: [PATCH net] MAINTAINERS: Update Stefano Garzarella's email address
Date: Thu, 17 Dec 2026 16:43:46 +0100
Message-ID: <20261217154354.757047-1-sgarzare@redhat.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Stefano Garzarella <sgarzare@redhat.com>

Switch to a personal email account.

Signed-off-by: Stefano Garzarella <sgarzare@redhat.com>
---
 .mailmap    | 1 +
 MAINTAINERS | 4 ++--
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/.mailmap b/.mailmap
index 3b79640629dd..d36287764991 100644
--- a/.mailmap
+++ b/.mailmap
@@ -929,6 +929,7 @@ Sriram Yagnaraman <sriram.yagnaraman@ericsson.com> <sriram.yagnaraman@est.tech>
 Stanislav Fomichev <sdf@fomichev.me> <sdf@google.com>
 Stanislav Fomichev <sdf@fomichev.me> <stfomichev@gmail.com>
 Stefan Wahren <wahrenst@gmx.net> <stefan.wahren@i2se.com>
+Stefano Garzarella <sgarzare@osdev.it> <sgarzare@redhat.com>
 Stéphane Grosjean <s.grosjean@peak-system.fr> <s.grosjean@peak-system.com>
 Stéphane Grosjean <s.grosjean@peak-system.fr> <stephane.grosjean@free.fr>
 Stéphane Witzmann <stephane.witzmann@ubpmes.univ-bpclermont.fr>
diff --git a/MAINTAINERS b/MAINTAINERS
index d32831da7c9b..26639c9d4acc 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -29627,7 +29627,7 @@ F:	virt/lib/
 
 VIRTIO AND VHOST VSOCK DRIVER
 M:	Stefan Hajnoczi <stefanha@redhat.com>
-M:	Stefano Garzarella <sgarzare@redhat.com>
+M:	Stefano Garzarella <sgarzare@osdev.it>
 M:	Bobby Eshleman <bobbyeshleman@meta.com>
 L:	kvm@vger.kernel.org
 L:	virtualization@lists.linux.dev
@@ -29944,7 +29944,7 @@ T:	git git://linuxtv.org/media.git
 F:	drivers/media/test-drivers/vivid/*
 
 VM SOCKETS (AF_VSOCK)
-M:	Stefano Garzarella <sgarzare@redhat.com>
+M:	Stefano Garzarella <sgarzare@osdev.it>
 M:	Bobby Eshleman <bobbyeshleman@meta.com>
 L:	virtualization@lists.linux.dev
 L:	netdev@vger.kernel.org
-- 
2.56.1

