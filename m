Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065932;
	b=bbYnQstf0S4oroDbhGHq3McP+2nXWSAoH+NWqykp324Bd2r7J34+EtGgk1O+eR0Dg4S/
	 W8CaHte7PVEkkxYW+y/4QjHVYOTd7klPkAjpocxbr2S35FmK0WSewo1/6Td7cqvtTRMwK
	 pibWuJnPdjsY8thrAmNoDG5MxMQOCPGVN8McDqFP70q4GQNKA9Xzr3ZUN71S9FBWiJ/ou
	 KnAJ4nYO8CB+IrNyt1HpFbn4rdqSBmtI24lLdivXWXetIeuvQ0PKFFOu3ItW5N7EYdKd1
	 GGyWpN0BwQ7EkQNanplNGZztBt8Q850WrIm8IgLkHse3mgO0wE9NUmHxTCq9mtCOdqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065932;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=lXTShx9t2kMvsAC0jdqhFTREViC1MIzNClkXopmEFok=;
	b=lpZuOIWTQqIZlgunlKrnFZ4Jvra6x1SBpq+8HKxKWNiUu+733DehIQq85BN2xTif8fFJ
	 R2NOMPMFwIJlj1OzH+f/MqwQioReGPDhKxOCDZ+3vXUeZB6E57YVawvIn1lcAS6T9Inqy
	 dW8ahs8tPurTW48Y/JXVGN0EmExNlHGjSIolsqaFdE2kcXourL6FQRkDasaty5WfxiT9O
	 qO/gZiHxmHAMa0KrzPdV29NxCT0a2pKc9ufXQ49teT3OZeNZB/i78K13pCjsy4jyJlOgm
	 c/n04FmQCYQSiqyzz3TimrlYmmmRqP/GlC5BTddM39aTMXCw6CLl1iWRiv3d3/dvrMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ikotaslabs.com;
	spf=pass smtp.mailfrom=ikotaslabs.com;
	dkim=pass header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=CuOpZXt5;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E5F3606A31A
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 08:58:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E5F3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=CuOpZXt5
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b546061d58so3956413c88.1
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 00:58:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ikotaslabs.com; s=google; t=1797065931; x=1797670731; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lXTShx9t2kMvsAC0jdqhFTREViC1MIzNClkXopmEFok=;
        b=CuOpZXt5y4QHhWQwr8cADU49cT8dSUzrrTZpcf3GH6EC5xv9O2a99jK9T8ys5lA3xJ
         7rAuAbQ4HQWc/V/XZnefgkaE7XVI0SOuxcWKXM09NkfNvbT21mBYLKZVrO1/2cVSwNkr
         myJ4kUqRVtpnpEphNOIZX5rffPX9wrgaoInJDpry4FQn3uBkGfAlDvOIVlmKnjn6HR85
         LlhU/EJcWSg4uJtYQlxEyzrqRdduSZNEaINpQxM6CP4x5qhdRlcOVqvVxJGHBc+QgQ8u
         3lvX0X7TPIgIYAwmLIb4MPzbaY4yIlTR3MPRc556k46Xkmb/upmQxHCd4iuYBlY8ZkWZ
         JzeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797065931; x=1797670731;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lXTShx9t2kMvsAC0jdqhFTREViC1MIzNClkXopmEFok=;
        b=M+ROSs6irHs+ghuEkiBvO/7a9rj9X0FdpKieYRA1u6ay5AfottjyjcInPODnKo+X1X
         PW1fWxNL9WCPZxjEKlYDP8Uo6J3/g1CWgyWGvwoIzwgk9piQIN7EkWwv1h3bBe84/eY4
         rEbJQC2G8Yux2CSjySIurP7cTnWVIeRX751ILJ33hwpsMXDqTdnjgCRHDfSJzJJlpGcA
         tYapeAMPVjNNDAc3sUGPxMONvDLSANywUAtkfHv8qTo2SWFzoEgXD4E+a0o0uwFWC+sF
         JBOTt+xX03dt/FJHVW8s9ZWPd5fj65DVicc4OlX9tQnm7RbY4viCK8zBcFABdd5JVgqZ
         6NUQ==
X-Gm-Message-State: AB4q+uED4RcquNDzeVGJzGONdBk182bSrHGBbnZAQeozeisCYqx3U9vN
	nEqsL9ZX4xzPaGC0cTffKjhz9Zcpaeo31d7XvmIlGKWIzGyQPWX+nCGO9mXFbX8iurVKND9/TOD
	fI6Eh3Hxn5hW7HA==
X-Gm-Gg: AZFdTZej8NSNbbMQV9hJtIx04osB3/M053UXA8kLCKgVjW+cCClCOeToKBNUFPRvUbM
	WmEuCxuNp8+rX+a3l4Xn6bnuJTJyASa5+mq7nVQG2+rytPJg08F48KR6WSDT/KHuabzM+qW0kw5
	nrVTfIbaqHALmPaQcsY9c0CONmk3xaCnHRKscL2+Pf6bnTsdmARHEoeiY8gVOAwvoihLpDJZD6Q
	P/wbTxuWeF6cV1ucb9i5DKkdyhx5fDmLotNeMFzwcEd2wDEYlNJAQTGzqrLtvhv6N34/CoxEA4t
	G30IBgJKaaCXhwIV+A3hC06wcUVubIoSQrLU8gfFttsjXFaiQ28ox9fhN7eAssIYK9763sRKNzZ
	mvoyTr032kHcFxDvcsEWJtZnqQ8jDcq1UElJkFbPY0mFenhnW8toglsnutqAyfhktOJLbcyZ306
	60gPfaJoph5hIznr5W75kZtlan41x0x5FD0uG2TYyxgproKJ1ng9jzAQO7OHcLvq0/qCDXgEcUp
	XBYvSnjWzTO9hxEaiVyfZ5jbmak4N3mgqZLZWaREnm0lVv4GB1zMKtNmZUiMUIJcWcigT/9bw4B
	KivX0dtb36Lc7DFViYwMlUsEyo0FQNZU5lBFNQMVVDI/yasnOmCg5IJx0JWP6Tx7ZHDBCt/9AYW
	3sUyf6CP0aPLFtQSWKa/VlTgoAEs0MnD+xK22uYzCzPS7yxpzhOP3xzbZjXQXCl5/hepDI9twnE
	L2W0KbReByWCivGtVRoM0=
X-Received: by 2002:a05:7300:2215:b0:36d:3c0f:cc6f with SMTP id 5a478bee46e88-389fc803c93mr413640eec.3.1797065931041;
        Sat, 12 Dec 2026 00:58:51 -0800 (PST)
Received: from gx81.tail3ecf1.ts.net ([240b:11:99c0:1c00:9e6b:ff:fe84:e26e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770bd70sm4751240eec.24.2026.12.12.00.58.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 00:58:50 -0800 (PST)
From: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org
Subject: [PATCH net-next] net: validate interface names before requesting modules in dev_load()
Date: Sat, 12 Dec 2026 17:58:47 +0900
Message-ID: <179706591595.3321089.17649596030946817700.dev-load@ikotaslabs.com>
X-Mailer: git-send-email 2.56.0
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

A lookup miss in dev_load() can trigger a module request using the
interface name. The fallback passes the name through unchanged, and
modprobe now accepts paths as well as module names. A path cannot be
a valid interface name.

Use dev_valid_name() after a lookup miss to skip both requests for
invalid names. Leave the alias lookup and fallback order unchanged
for valid names.

OpenAI Codex assisted with the change, commit message and tests.
A standalone test with a stub module loader checked lookup hits and
misses, capability combinations and alias lookup results.

Signed-off-by: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>

---
 net/core/dev_ioctl.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/core/dev_ioctl.c b/net/core/dev_ioctl.c
index f6029f60c1dc..e604215077fd 100644
--- a/net/core/dev_ioctl.c
+++ b/net/core/dev_ioctl.c
@@ -663,7 +663,7 @@ void dev_load(struct net *net, const cha
 	dev = dev_get_by_name_rcu(net, name);
 	rcu_read_unlock();
 
-	no_module = !dev;
+	no_module = !dev && dev_valid_name(name);
 	if (no_module && capable(CAP_NET_ADMIN))
 		no_module = request_module("netdev-%s", name);
 	if (no_module && capable(CAP_SYS_MODULE))
