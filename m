Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332551;
	b=S86LLGsfkNfj4+e4mwa1VW/kgGQROJxZg8nHPUCAO4s5ChZ6AN8gL3wo8YCgjlUj/oPG
	 ibDbw3e7IiUOXEJLftcrowuXY9SQjFSYfi9K19ds7wziXDSAh/FsuEQwrsaLumF3Yeu7M
	 1uG3SzERIw9gXXna+4EDAjM7cWMas5AO449zExvAoKUKwZselMfbDQpRoRInwo2kS8rER
	 YnI15PasCci7K7jrB6sbNkDUOSb/41mequrB7r7MyngmwimoVMIJO+qMzXMbMRnAYM55X
	 oUOFFdr2JjPcHtne5VhzEZS9YWSd6zDIzO7K0wmThPTpVIbRKHW5uptw5PrIN6RRnxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332551;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=5FnditLidcon2mDALPydG8IpI0qBDTbn+k0DUxCJx5Y=;
	b=udx1Is0k+A+heHSTm54YQtwQsBihO6ctllNrjGFH+O7mFvy4Mt8nxJf8hEhhVRsz0JvH
	 bcahB81K+XMnrfKxXJxid8BJCRcWywxRkqMU1fDQgsjmR64B5Hr/zibhfjM7k7xogkgSN
	 A8NADXzIZ7pdQVVX+nli94LlaDhs2PULn01VchyzTpRpUxtcWY9aqsx3PBI1CZQwaF3po
	 kQlOLT2iQ6PJ1sb7njH9TXn9Ciqs+82gqFc+LHugJwymDWkyNO0CRyLyXtNOE7amasTM5
	 R1hwyA4FFpZY6e1dWu3mD9+fGYaebRbWdHjq+GjE4VB8XhuEMLGPgsU0+La7NmPGgAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VKS9bDZr;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2C15606A31F
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 11:02:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2C15606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VKS9bDZr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797332549;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=5FnditLidcon2mDALPydG8IpI0qBDTbn+k0DUxCJx5Y=;
	b=VKS9bDZr81xPdflMrZfP7DcPOVeTfRC5xayIDh5wzkkRXmmi2/0aVckNRMzyAjrSBIFqZV
	pZgrgsrLCU472cR2V52opB4obMoVC162CKcFEPQikQFyiWTZdl5ub0Mj37fSqmt4gg9eqn
	T0vLF/qvvcZCtEZGBnhWasQoaO6IpG0=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-313-iBMFzI9TPKK8NyQVRhuZTQ-1; Tue,
 15 Dec 2026 11:02:26 +0000
X-MC-Unique: iBMFzI9TPKK8NyQVRhuZTQ-1
X-Mimecast-MFC-AGG-ID: iBMFzI9TPKK8NyQVRhuZTQ_1797332544
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 32B2F1954B12;
	Tue, 15 Dec 2026 11:02:24 +0000 (UTC)
Received: from sstamou-thinkpadp1gen8.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 9674B1956086;
	Tue, 15 Dec 2026 11:02:20 +0000 (UTC)
From: Stella Stamou <sstamou@redhat.com>
To: sstamou@redhat.com
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	hangbin.liu@linux.dev,
	horms@kernel.org,
	kuba@kernel.org,
	linux-kselftest@vger.kernel.org,
	netdev@vger.kernel.org,
	pabeni@redhat.com,
	shuah@kernel.org,
	willemb@google.com,
	Hangbin Liu <liuhangbin@kylinos.cn>
Subject: [PATCH net-next v3] selftests: net: nat6to4.sh: clean up network namespace on exit
Date: Tue, 15 Dec 2026 12:01:50 +0100
Message-ID: <20261215110149.39630-2-sstamou@redhat.com>
In-Reply-To: <20261214140518.72466-1-sstamou@redhat.com>
References: <20261214140518.72466-1-sstamou@redhat.com>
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
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17

tools/testing/selftests/net/nat6to4.sh does not clean up the
created namespace on exit. This was verified by executing:

ip netns list
./nat6to4.sh
ip netns list

Fix this by adding a trap on EXIT that deletes "${NS}", without
overwriting the test's exit status.

Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
Signed-off-by: Stella Stamou <sstamou@redhat.com>
---
v3: Set the trap after "ip netns add" succeeds, so a failed
namespace creation doesn't try to delete a namespace that was
never created.
v2: Clean up the network namespace inside an EXIT trap instead of
directly after the main test body.

 tools/testing/selftests/net/nat6to4.sh | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/tools/testing/selftests/net/nat6to4.sh b/tools/testing/selftests/net/nat6to4.sh
index 0ee859b622a4..8d275b6d78a6 100755
--- a/tools/testing/selftests/net/nat6to4.sh
+++ b/tools/testing/selftests/net/nat6to4.sh
@@ -1,9 +1,15 @@
 #!/bin/bash
 # SPDX-License-Identifier: GPL-2.0
 
+cleanup() {
+   ip netns delete "${NS}"
+}
+
 NS="ns-peer-$(mktemp -u XXXXXX)"
 
 ip netns add "${NS}"
+trap cleanup EXIT
+
 ip -netns "${NS}" link set lo up
 ip -netns "${NS}" route add default via 127.0.0.2 dev lo
 
-- 
2.56.1

