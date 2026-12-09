Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827987;
	b=3X6cQ4MtuXJ1HdDpBbgyBxP91P+fFdOOI65XkWmOiwTVssOZ4vdBPrzXmMdxG756chKG
	 vOclq3GipKz4ZBOUhkcNII9slGANxYpxi4iGFioCZNWKpmx2myTsAmDtTc6zBQhNsGfUD
	 uq+dDdhy/b/8mccqzgj79m/cXoCc/6UdQJOv1+iHPfhZLdB9Y0Y03QW6XvWnE9I7hPgwM
	 ceafFgttWsq0z+tJZrKbfJ4WJXrloSLuMST7vF8d7JTK9YOYh4Oem/cvmETVJGAkYk7Ou
	 t1IsHkZpFpmoIIBfRWjRAZ6oaU/gFGxWQK8kpkNZOKBxQbhNuKedvGWEbo9phzMuNpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827987;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=y5mQzqONS8kudk721Od5JCcwuMojc1CHRdVhhXitCso=;
	b=zfflT2p7WwUn1Qp1zCVrcSTDgwRVpjjNMasZAUWQPXyvoGj3dsFZAIMDtZaIdUn1yvPi
	 A3CYe5exrm0h1NGhrPZ1QUH0S6AyN6USbl2avJl5jJw4vEciPvNNuCuDloUojMGvXL0GN
	 PlAtSU3fd7BnuJ/IOher7StswV/5yBOJNkEjOalFpo0Cy7LyO7/3uZhvl3J5VTPXpGc4n
	 XsPhiUsJa30g+M27gJn6djJTAa0NOJsJQ/VxTqQhEyoT2xRwB4nnEutogm4WlasovcO39
	 +iLqOXIjwvpQBtjVbiaaSGyRFeIxiCLcuAlZ2fYvLTk1S+HEKjMtG2JJXc76NyejRrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kha8bZ6H;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9ED360A262F
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 14:53:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9ED360A262F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kha8bZ6H
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f04bea9a93so9956845ad.3
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 06:53:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796827986; x=1797432786; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y5mQzqONS8kudk721Od5JCcwuMojc1CHRdVhhXitCso=;
        b=kha8bZ6HP1LjBAxjOVfCRSklMfE/w5Gda5oQ76k/So48MtSpBtudZgRm4GC68VCN36
         +GSZDlLSadTa3XFp1teQUnWOgVJ6jAJgvx/SbqSW6d97Otv9QKD/YvlIxv26+XcCG0Gz
         NvRrrGtyvTtK3bszQhN3Mo/ml0hhF0s3cSKRPDVzykj/rtSnO67cPJZr29Qttk8IdP20
         mP3Lz5D/lwWgaFRSpIgAu3cqVswd3sx9gjqPNg7flmpHNClj6fVgLGNc2JHDNA8FXjyB
         GWso1WFt1TpRrmn+Jf88msQpfexpWa5y+Eo7R/C+ZseY6vV9Qw2NifWQYuf8T8sBCkxY
         t4eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827986; x=1797432786;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=y5mQzqONS8kudk721Od5JCcwuMojc1CHRdVhhXitCso=;
        b=b3tyGmei+EvUFSDqzVv26Xgb0iERFOrornPgjOidhVsLKnnraZyjZnWS5MFutqnJYj
         R9vNjB0Z9ZUkr9aVDZYciQppi43Ke123TnECAIshOAE1kOc90fGJ86iJEP/ZkEvTHsrU
         hYH29/k3h0mJfGMi1YlCvYHeWI9tLX5IYxE+nvMktwYqMXlWRJLuqG0zoVshg4mzBRnG
         G2I89nf0dj8GfqiXAdHJGh0AlMZSdiRSr3hd360ZvCXBfy10zJMZhk4+bnV+13w+mlV/
         EpTJc4d874eTjaUCqdwWOzsMrJqIk0vcS1S73k094bCMMo25yCvkxa48vNIZQXTmlM0N
         gpaA==
X-Forwarded-Encrypted: i=1; AL+hErFvj+34oy4ycKlGOeKAfYJPCWb+6/7FF99Bf4GmbA4rvhYK5DNC94ULi15gvJKeXfgRC0wBb2Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDvyr7eweyonqXp6AdlKdoEvfK878q/mzC6VkWu4gC3jEyIlWq
	fv5JpbPo0IHGo2TrXPL4Xbnesoah+WFuUXaz1UE5TKq3yZhS7Y7WIlRj
X-Gm-Gg: AZFdTZcIc+C+HTPuzDTR+gjT4/vGzweb+uWUA+3ZGhMcFiBbTakedGoN91vUNtCXTsP
	3zWJgnFGXjpei58KdLvZkCRWTI7zZmoycKNhiKtTCL/xWhbfeQMa51MRRqMoB9pozTpokKvs7lF
	fJ5Xk19XbS1F1tJ9pyC5hz6F+BBEhysD8Naozp/ime0Wds7bEdTzR1KVyP50ycok/QS5Ek4LA23
	MavBTRtVBl5VDwiCfCsW+xz3V4el6a8AAKHER51zlmbOf7EENW4W2W3bKNvWfTAtcyG3fTW0MOP
	5bYgplLW3CZLKbGJxVyElT6jgBCl+UNDs16tm68G4Z2D/6W/n8VQCiWksdKwiU9EwiNldkhNeJJ
	g65tDuve619V8RNZBedWUcs4dwpLGA/tXnkAfO42xQqkQcohGPxmRmbzkKI/N2DruXwFa0lIyKx
	ScynBwG03SbmtBMEpP+lh745rcBZ8Skgq8eu7/Gr3HxfQt37bSAhgEjh2xTbJVYs011C+qGj20Z
	cqc6oAsSycdg0vYFpKCh8cz4iry0QzDe8UqSup8w2cGT7EPByUfTRIGBWPISGJMxKsJIhTKx1Nh
	aynsrAJCFukU+uUy4szkoK50zXcU
X-Received: by 2002:a17:903:985:b0:2e2:d77b:e587 with SMTP id d9443c01a7336-2f42c3f9a66mr32900565ad.18.1796827985666;
        Wed, 09 Dec 2026 06:53:05 -0800 (PST)
Received: from dbg-srv ([111.194.74.218])
        by smtp.googlemail.com with ESMTPSA id d9443c01a7336-2f42c3f6b08sm18220715ad.64.2026.12.09.06.53.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:53:05 -0800 (PST)
From: Jia Jia <physicalmtea@gmail.com>
To: Stefan Hajnoczi <stefanha@redhat.com>,
	Stefano Garzarella <sgarzare@redhat.com>,
	virtualization@lists.linux.dev
Cc: "Michael S . Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Bobby Eshleman <bobbyeshleman@gmail.com>,
	kvm@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jia Jia <physicalmtea@gmail.com>
Subject: [PATCH net-next v8 2/3] vsock: factor out connected socket matching
Date: Wed,  9 Dec 2026 14:52:48 +0000
Message-ID: <20261209145249.143330-3-physicalmtea@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209145249.143330-1-physicalmtea@gmail.com>
References: <20261209145249.143330-1-physicalmtea@gmail.com>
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

