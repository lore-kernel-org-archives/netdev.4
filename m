Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008964;
	b=nh6Bfx2ujvEHqlHAEBl0T+NUdW1M9fsBHSlythO+YfD2F/KJtIVpeHnVNrX+skqSv3fs
	 7ff1R/9E+1l7KEihvA1JwfJ6LEnR/dHcSLnRvuk6bbEtSsRNYLvhwR/41kHKn3allQz7C
	 5VVS+x3SJXe4Wn66tkI0D8rwv3d4YuhQMnDp6rkxNzV9Hce+1KjBC1/g9WBGaH+lgtOHJ
	 wauvcLoxnwnqoXhSV4t0RcNR4o4jDwXpzVSZhtQt/wAoa9cWAtRh8f2SX4Vxf+VXAAH7A
	 oEXZJina9jTEG88jAbgJxZAdOin8iDzinNCWH/glfX0AYLcGg1B7D8tI/7/4H6kdDPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008964;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=425f7ZU5yrykCgQBJ18T/D83EGyk2ko81rj0pMzWsYI=;
	b=hIRVkTuLIjtFA0wDVx1vgm2Fr3QibsgMKSCgkJPGFsZyVrWKSIHt898tIkDnS1LiaQA6
	 k4m4Igz71GuVg9glTx36vRv4+bONOh1mZTO/mZJIq8SIkqarvwfZ10IVwLUH3S/Bge5eH
	 sFbbJBh0hdMvZzeEOv+FQBiwB1/9Z+SQ6Ul42a8m8Y6veKEUacRlk0G/nihCCBkYTomsy
	 ARZrGUD56jBdfN1cV/PuObuBxIp6R/riW0/Db3ArwiBGXELYCI6B0qvz0YexQ1WcHHSKf
	 EUdKR8mzbL7qmOaqgjOtgz6cLyABSJcGBj6uCW2JdxdJhydSvNSrI2uNYsQhAxiTnGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EWCJx7zL;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22F46606A31D
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 17:09:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22F46606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EWCJx7zL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797008964;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=425f7ZU5yrykCgQBJ18T/D83EGyk2ko81rj0pMzWsYI=;
	b=EWCJx7zLpJZPVk/JzGT8nYPc+6suILVJj8e7J/dueUI/h9kZ5oqAFbEpQFfUaCZfascAwu
	5u/hRv56nVdNGQ9kbCdeGARa08wotvAO+orR6qmjQ0ac8qzGm13/vg/Yxdy776OYOdnpev
	VQ0xA3zVERh7P0ZaniNYAfWT05LRyvI=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-508-Y0Oc7nr6OQavDGo53OrcoA-1; Fri,
 11 Dec 2026 17:09:13 +0000
X-MC-Unique: Y0Oc7nr6OQavDGo53OrcoA-1
X-Mimecast-MFC-AGG-ID: Y0Oc7nr6OQavDGo53OrcoA_1797008952
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 237E118004E2;
	Fri, 11 Dec 2026 17:09:12 +0000 (UTC)
Received: from sstamou-thinkpadp1gen8.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 607F930002D7;
	Fri, 11 Dec 2026 17:09:09 +0000 (UTC)
From: Stella Stamou <sstamou@redhat.com>
To: netdev@vger.kernel.org
Cc: linux-kselftest@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	shuah@kernel.org,
	Stella Stamou <sstamou@redhat.com>
Subject: [PATCH net-next] selftests: net: nat6to4.sh: clean up network namespace on exit
Date: Fri, 11 Dec 2026 18:07:58 +0100
Message-ID: <20261211170758.91995-1-sstamou@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4

tools/testing/selftests/net/nat6to4.sh does not clean up the
created namespace on exit. This was verified by executing:

ip netns list
./nat6to4.sh
ip netns list

Fix this by adding:
ip netns delete "${NS}"
at the end of the script.

Signed-off-by: Stella Stamou <sstamou@redhat.com>
---
 tools/testing/selftests/net/nat6to4.sh | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/tools/testing/selftests/net/nat6to4.sh b/tools/testing/selftests/net/nat6to4.sh
index 0ee859b622a4..e0e10a8a7e42 100755
--- a/tools/testing/selftests/net/nat6to4.sh
+++ b/tools/testing/selftests/net/nat6to4.sh
@@ -13,3 +13,5 @@ tc -n "${NS}" filter add dev lo ingress prio 4 protocol ip \
 
 ip netns exec "${NS}" \
    bash -c 'echo 012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789abc | socat - UDP4-DATAGRAM:224.1.0.1:6666,ip-multicast-loop=1'
+
+ip netns delete "${NS}"
-- 
2.56.1

