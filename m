Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957872;
	b=okjHn5U6T1grBOZwlFSxX8RWVo84mYmwk5r7FbODQ2bhDxMtCAGfc9lEpudqW555GHGR
	 6DhHu6+xKzDVrZ2gzL+BRchC7Li/+t0nx/EvF3Rvkn23tcUQYmpOGY2ffjd3Lv60UoiyE
	 yCQLseMcHCjenKR5j2u9Q3PUFGTOi5fu10BoduIeDw+IfKvPnXfs5uppLxlDEgc7B2Dfy
	 FFxs9GFPIqOZv6nh2I73tLnzHMa8FKoSXWHjRc23VCmWLrsjRsCtv4WQu+5IZm8gtNxXj
	 AlJZRBa5ZpLkpCBTKDVOoB5qgGeXdJ2p4LI8YGhXrDlfE10GjLM7eFRow8t5XfhgA9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nYB7ejJe4YoKK/Cug0IQdkTuPYKY39aBAVGxkZxfH5M=;
	b=qNCNGzUmZJrcJZN0ZMM/mxslKaVVSTuMLK14yoh3/FCrsv52hLwyvorIjh83Ck1Y8VJ3
	 ctM59PhQIS4aW5skqddefWrzBvAnvbNtWpXZVcWRU7vLO3NG+RN2aHzlJHfg8lOEoxoP2
	 9YJKQUA2bFbgSeAzbpoE5we6FRJTaY9JiQkOZyjt1HmTNWittREPPV4Y6jW6FanX3iwbY
	 mtb6pwZy+aRC8Bd8+uQfoY2h3hMp34AnnvaDdjut5oy+L3SmrY9n/SLKbCux51g/9Dmi8
	 Pdpg5/z0i3CcXWe6sc5+JO1/H9pXPH1PAZT4z/DtilvvEpAkYNutgDCd3Xu4GHh6sMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zermyrE+;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81580606A32D
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 02:57:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81580606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zermyrE+
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-3874cf36e63so637922eec.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 18:57:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957872; x=1797562672; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nYB7ejJe4YoKK/Cug0IQdkTuPYKY39aBAVGxkZxfH5M=;
        b=zermyrE+CPxZ4TFz++LtUARmKnDIJU35bJemyp1mbkcCL4Z5b6JUGEOVbWkW820yB9
         Fnymdno2V+M5zH4Et/8CH12cFfYRPKb0kHPE6nRlQEBEHddZLlqHYLO2kzegElNLbErQ
         6ihk6cJr4wvsdm6zGet1ycaXdMopgew1qHzlzeJx3YJHkwyDw6lA55A1U5A4EBKMkLqg
         2fCD/hbqX7RN+i0oamBhfMiW59wl4s8gmrzzYmkZknpQk8T5C3DmA3HjZ0tC1XCjejhW
         tg/mkJAJnPgv0Hqt3hZ7qmF5DfBW8dyOsWUXAdKUqazOCPAyPnnKHqtPo2oXoM6KAvuf
         UsjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957872; x=1797562672;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nYB7ejJe4YoKK/Cug0IQdkTuPYKY39aBAVGxkZxfH5M=;
        b=Wlp03MqwWW5h51/lDvz1bZQbtBIlDqA0wotJzHdUpoqxIAhO1Re7eMDh4uA39Wx6VL
         6UwO7EWW5/yBYttQ2ZfrjII3FLzzzhGNsMTzhMtCdyFQjVR7a77Eq+2JfxVbGlZXAQdz
         XAqVNESx1Of+ReBxSpbhRCwk6y0cS4MJI88aBIhf5Vct77CpiM4TPezNj/H9WAUmZ/76
         fFwTcsR74XCL4PxypTjWAtKLOCz/hBoXCTL8h0TaLN4KMVy4SrYHb703Lh1ECSlZjF/B
         z9jKXuV88kFQmGy1NnE1Xcf4pCemnuDlzXtbPGbVrKQfew3XZbQjzcmR/zFZXne55WEp
         Qn3A==
X-Forwarded-Encrypted: i=1; AL+hErFNyUpOHwjFnlYcMnnyg+m+hRhZH5glu3Vb9bqqSRr9ukL5b07Ni0Jr2A/Do3gQmP8brzsKbbI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVtIoUUIpfU2MV6auquc2EAkyorxDKKvrBnTivyV26bqZrPvh8
	fRWJ9Pf96cIcPdvNG8w66vvkO3GuMEWND0dqNBvb4t18CXm2ZE+xqjVl
X-Gm-Gg: AZFdTZd2U2XRsTiOA7rHgCX3sxKnuuxnAmkHJhDenaMNAg549c1tIoCaj4b2ekag6iC
	FJYsdAndwEblc6thSGBIVBEmhq0uh3xf+DopsZfoJpIYBzceiL+nLwLe9sPghBzo3h/OJDayefP
	LwQFdH7ZrI3Ip0Plu4Kltv4g03fwPJV6EGsf/fhY7WiMBh5DPhJcLpJyxkj6Rp/KcPMOCVtz/+u
	7IDtw7Av/Dyshjd2z/HiCsPIH4lJcyUR6BZXBKayruSQUCIGuYbgWj5XuMEv4yJxh5AOePDFTzE
	bTMZlBViZ5m/VE9TE5zdQUVZH9DcWOZV6F9HwK35CNjEDRT+5qWwdCkxEZICAZdOsODkxTlZTAR
	4wf6w9ZCRxB7sv1brcv6ua/yV2kJKi8XVHjMoNoMolHRc0l6pXRrwjyVHIyVoSr4/XfmvRMh59q
	N1QImThQzRN821YLVlQ81GnMcVfxVJ9R70qgFBLzJiM4CA+zbreJgf3RIlVfaBvMxvKjXyfpJAY
	oXQIKIYeyzY97dP/ZEqLcNQ2g1mUX5pA881wImVtdBIfC9Iyn5TLbXIPDU57c9pYhNpEF71EkXX
	lBv98XHzNKfDWglRJrOqfY5EGTPQ
X-Received: by 2002:a05:7300:ed0a:b0:386:b99:8ff9 with SMTP id 5a478bee46e88-389e36af9c5mr1328664eec.40.1796957871175;
        Thu, 10 Dec 2026 18:57:51 -0800 (PST)
Received: from dbg-srv ([111.194.74.218])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e776d434sm975543eec.13.2026.12.10.18.57.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:57:50 -0800 (PST)
From: Jia Jia <physicalmtea@gmail.com>
To: Stefano Garzarella <sgarzare@redhat.com>,
	Bobby Eshleman <bobbyeshleman@gmail.com>
Cc: "Michael S . Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v9 2/3] vsock: factor out connected socket matching
Date: Fri, 11 Dec 2026 02:56:54 +0000
Message-ID: <20261211025655.17892-3-physicalmtea@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211025655.17892-1-physicalmtea@gmail.com>
References: <20261211025655.17892-1-physicalmtea@gmail.com>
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

Extract the connected socket lookup predicate into vsock_connected_match()
so the virtio RX batching path can reuse the same matching rules.

Keep the peer address, local port and network namespace checks unchanged.

Suggested-by: Bobby Eshleman <bobbyeshleman@gmail.com>
Signed-off-by: Jia Jia <physicalmtea@gmail.com>
Reviewed-by: Bobby Eshleman <bobbyeshleman@meta.com>
---
 include/net/af_vsock.h   | 10 ++++++++++
 net/vmw_vsock/af_vsock.c |  9 ++-------
 2 files changed, 12 insertions(+), 7 deletions(-)

diff --git a/include/net/af_vsock.h b/include/net/af_vsock.h
index 5549298c1ec6b..e2fe5c0390dae 100644
--- a/include/net/af_vsock.h
+++ b/include/net/af_vsock.h
@@ -330,4 +330,14 @@ static inline bool vsock_net_check_mode(struct net *ns0, struct net *ns1)
 	 */
 	return mode0 == VSOCK_NET_MODE_GLOBAL && mode0 == mode1;
 }
+
+static inline bool vsock_connected_match(struct vsock_sock *vsk,
+					 const struct sockaddr_vm *src,
+					 const struct sockaddr_vm *dst,
+					 struct net *net)
+{
+	return vsock_addr_equals_addr(src, &vsk->remote_addr) &&
+	       dst->svm_port == vsk->local_addr.svm_port &&
+	       vsock_net_check_mode(sock_net(sk_vsock(vsk)), net);
+}
 #endif /* __AF_VSOCK_H__ */
diff --git a/net/vmw_vsock/af_vsock.c b/net/vmw_vsock/af_vsock.c
index 44cee74519555..52640f7e15565 100644
--- a/net/vmw_vsock/af_vsock.c
+++ b/net/vmw_vsock/af_vsock.c
@@ -324,13 +324,8 @@ __vsock_find_connected_socket_net(struct sockaddr_vm *src,
 
 	list_for_each_entry(vsk, vsock_connected_sockets(src, dst),
 			    connected_table) {
-		struct sock *sk = sk_vsock(vsk);
-
-		if (vsock_addr_equals_addr(src, &vsk->remote_addr) &&
-		    dst->svm_port == vsk->local_addr.svm_port &&
-		    vsock_net_check_mode(sock_net(sk), net)) {
-			return sk;
-		}
+		if (vsock_connected_match(vsk, src, dst, net))
+			return sk_vsock(vsk);
 	}
 
 	return NULL;
-- 
2.53.0

