Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.215.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796402150;
	b=RLPwDQaMjXZdIaPezGi91dO+3zLuCQymQ5/DN/lIxzEarOLQG5erLkpxKl0/pdqvrng/
	 28hbkaFdK2+XYFQrCHDyf3t4+Ih8ngqL97CKcFvYz44fkFxM6ddaNJ6cgptRFJBPlnguC
	 n/0sTG3Xy1Fa0/ShB/ulsMrEJ3DIJTuh6PqsYThHnhWsyJAMmL8xcB6PyAAucZZZyLs7Z
	 U/MuwiiqsWIoBthmpbMj3lRR/8HVz1pIrUYLb/tqKtQ9nYeIQn9OMZHmj8ah9Olyzv8RE
	 zGTEz3iCr45Ba3l4/kj0y8p4H8FjsD57ZNIW/njHxE8V5epfQH6Vaf3Ss6XEcrikimg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796402150;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=+gD/CyMyEe2Z8imrKCvdE4wgEXSyM4BmfFtbDGJ8WJk=;
	b=CJSEvF9qlA1FIIMp7S8ZGK3Jdd3VDD7O7jSDwlENCxLKvPNhkZ2ZF/azvw0hkMXczsKq
	 5ZpSEfFmGBOFIJkelzh927HcOEoakdxvJzSyNw5eJkby/6gwsKgu1yfsdftzNTeZoBfUB
	 PLQ+Ui4rYHnxJYkxT+6PASPlBeIc4yy215HxYjQ67yvl6btvL/aXjr9Tck/SFjr+xnqah
	 ifE9z0eycQcR2eU/FWYr07OwwL3BCpxa5Q+g7nbgWeIZcyRHEsk6z+ZmtM5bblMv0dRfR
	 YrxdpuNgiW/B0OWcP4YBcNHFLbVw8hyDK0LsQhTo2S4DAk2Ds7COH7JxGJGTBzjJQyw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=ikotaslabs.com;
	spf=pass smtp.mailfrom=ikotaslabs.com;
	dkim=pass header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=KXOm2DCR;
	arc=fail smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6CFD606A333
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 16:35:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6CFD606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=KXOm2DCR
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cd60c5da24cso901798a12.0
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 08:35:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796402149; cv=none;
        d=google.com; s=arc-20260327;
        b=HKwCjgjR6NPlMeW2bCXHe63RsbzAYXnHX7DF2ErXeqbHZav75zjyTXgr7OGINE46d1
         B5NpUHVxsFpkJfD3vjmQnveKKtTNG7zXEm9cqiGu8JHR9x/nxIbACFM+AO42WzPtu8lX
         p3uFGCHBt2MpzNc6X6Jqj9QDiCkCuhhhwEHtXSqf6lim4alJpuGT2ZHgPsbAzbH7OMlF
         5bLII7UAF6VsPsRuXIsx13h0pcLRNjskVs2od+s0U89Vi7HJ99YvBr6xL1+wA03OmwW3
         V/EgM9hnpJ1Y5JjgtTTQGv9LceoWq4Etq++FCVSi6NztJ2q1NHqEFTCpXiHjtTIh2g5V
         dp8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=+gD/CyMyEe2Z8imrKCvdE4wgEXSyM4BmfFtbDGJ8WJk=;
        fh=ZJm6C19/hijHkpm/DOeW7dmXCfClaLPlzyvR5Lj9IXE=;
        b=fgYc3iWQmkmC0REMj+xe5uweY3olhm1yz5atq5Un7jvHupJVzbx1kwOMLYzK0ymiNy
         8dthjE7c5rMjeeLIYCBHB7xMXEK0S1jKsVMRZR9J1mftTMI6X3h6/RmLAtkODhrhoeEV
         oURTwPRWQsid+utRa3QA2q1iUy7s0ZrQCvc23puyDSORbrFALPUuLKj9A2eKNqiCAieD
         tN4HDVt/HSJk3MpfNXj6m8BOSc6NUtdncXzRibfeqjuHZj3kIygEiV67mbTSMcg1Qutf
         Cu9T1YSe4nSlNw8pAY6vFXFtbqlXmzzUx5YkKZ4IEBdIRN54qBuq6SlPbsBONKcfQ7bd
         iPPw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ikotaslabs.com; s=google; t=1796402149; x=1797006949; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+gD/CyMyEe2Z8imrKCvdE4wgEXSyM4BmfFtbDGJ8WJk=;
        b=KXOm2DCRkEB3N8MTSjGzNUkBlVf5LmJYeznvq+7Xzva6jM00IY7IKeV7dkSCPDuX5m
         NlxeFuwE2MYKxpr4pCTOSQ80nT/KnKY0Sgg3zF8A+s2DT9fxDsAlS/p9MCAb8o/cNhsY
         ErPqfhDYwhczY5RiEgxL4ImFoHOMan9BSJ+8aE5E5ocMUj88w+vVQMKZRzr8UETK0eQ6
         /PoBzXtSPbfPbrCRL2Vh8QAzGMkdAqqLWJ8g/JJWLzpmbP48dWqQgp+nAZ7PhadfRKUN
         dBJyuI76b6SfZ+F4zcCKe3I+Mk212TYPWZCG4OCqSdeR4SVc/ToCW658bDtn3T0QhQ2R
         0DGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796402149; x=1797006949;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+gD/CyMyEe2Z8imrKCvdE4wgEXSyM4BmfFtbDGJ8WJk=;
        b=C+lk7S89m56ghr1H5uD5vRy/3QVf9WKwOhICyQETad1u5VYDpKKHDRr1RHRBm6tJPL
         wbAncTZ6YbURF/AUG1VVJsNYVrk9IKauPj7/ohr7U62dwY516SWWfQLWfnj6m5OBWrdC
         YzAkOh8BfQnhFXZsGgzhlVrPsfyPL4pofkxRivr4MNZtWXuNRQuLK13ZIVeLq8oLaKOf
         LsFFrPWaCzkhPwWDkOP6Y9uzC8GNGWaPExN8rRAOZOlBcMstAdX3cp8ThBlRgoLRr0W5
         D0C3/voYkO0RGXXRCB2MAaeOkMtAhN5P4i2uyzzJ39sudFkmGDW4UYABTz1sUUcI4lyT
         W6sQ==
X-Forwarded-Encrypted: i=1; AL+hErFJqMK1lRMLbT3SLZ1E2/XNpMYA9foh1HxZwsDX2Tk9KGINq+wXGS2Me/9E/5BXCl1lHxBt/Gk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOckF4ZneWmVSP4rNwW9PWiHkJr09rmxEKAhdjRgqv6Xiy/j9y
	Za2MAo6C3WV3o5hX1KJWLQcK4Erurs4VCLsZ8GpxeuiVkd7wa9eIDUkXwj5/K2bm2FKNYpg9qYj
	mkaP4nqeQDGpVU0soc2jm97y2fHQ6y4S40re7VxlP1OA=
X-Gm-Gg: AZFdTZcgMqb8Di9LztwvFj1o9Y+BLtupL13ZEE2DfgcT78z1vOAOq0P1TX19/UE9E8i
	GdnMtlIyqdMzt7LTdDNOibrIuJNJ0FJ1SJiIgH1vIN5rursxJct0+AqSCVKcpBJmeSSBy2h4Gkw
	gTcIpyK8CFl9J+WC6hWwUvNWwsqleYQrhtT8fKPQQlp97I9jaCuUbcpdJc+5KhtAy6hRwsywxiJ
	2bKRS7GpZB+tQFp5c0kTFiuMospsL9RbD1sTWODtkZAXpZW5cQIcqhrgR39xmtgDA7oBoAuRS5I
	oxvLmLakrA50a/HM0bhVlwte7yxeLmvtKop1OsSeEpiMaSjNYVn5j0OCAwFopKULKIoP+ioT5bG
	np8Z+mZRaixjTZdOaNhJ+WVRK06lDw7T1Jrm6NrPlEwfpWhLuMHN2cli+QY95mK1Ow60t2eJaZP
	KWgIBlqf+qnMRNb1VtI7ld1WcG/B/8KpllUAFvtzXTG/UFx8rz5AmG
X-Received: by 2002:a17:90b:3f0c:b0:3b3:fc1f:a5ba with SMTP id
 98e67ed59e1d1-3b5e0694e09mr2321034a91.44.1796402148697; Fri, 04 Dec 2026
 08:35:48 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 4 Dec 2026 10:35:46 -0600
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 4 Dec 2026 10:35:36 -0600
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
Date: Fri, 4 Dec 2026 10:35:46 -0600
X-Gm-Features: Aa3M54rJG6KgIoEAYzy1v0UGuPhrAnvTXc5oNvBY3yZTr2PJmwu6VlZYcol6xb0
Message-ID: <CAN2NGG68dKx9L5sezmDhBNizJVAMGUPEnY0S78---NLRa-frUA@mail.gmail.com>
Subject: [PATCH net] vsock: avoid narrowing the receive queue length to int
To: sgarzare@redhat.com
Cc: bobbyeshleman@meta.com, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	virtualization@lists.linux.dev, netdev@vger.kernel.org, 
	arseny.krasnov@kaspersky.com
Content-Type: text/plain; charset="UTF-8"

For virtio stream sockets, vsock_connectible_has_data() returns the
number of queued bytes as an s64. If the receive queue grows beyond
INT_MAX, vsock_connectible_wait_data() can narrow that count to a
negative int. Its callers then report an error even though data is
available.

Both callers only test whether the return value is positive. Return
one when data is available, preserving the zero and error cases.

Fixes: b3f7fd54881b ("af_vsock: separate wait data loop")
Signed-off-by: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
---
 net/vmw_vsock/af_vsock.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/vmw_vsock/af_vsock.c b/net/vmw_vsock/af_vsock.c
index 1d7d53542724..3bfc0bf9bd1d 100644
--- a/net/vmw_vsock/af_vsock.c
+++ b/net/vmw_vsock/af_vsock.c
@@ -2468,7 +2468,7 @@ static int vsock_connectible_wait_data(struct sock *sk,
 	if (data < 0)
 		return -ENOMEM;

-	return data;
+	return data > 0;
 }

 static int __vsock_stream_recvmsg(struct sock *sk, struct msghdr *msg,
