Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590559;
	b=HcajnOvSJ+ZYu8MELUeKh2Bc2qf8V0dZb1omynuLtNgMWgT6WAjHcukcrI6SO8/05NqH
	 7gpMNuKdAwimQhR3kFEhw7h9iIJ3Yyp5K6GN2hrfNP95QgjYTUZFR8PNIQzwtJf3n3WXz
	 dMKNuoOo2I7qWVk7CIBEYPNp0lSLj3No71/04ZiROT5iL2vnUASXjWXbFE56u4BOx2/l/
	 1WaukSHNbyH9ET/NAUXhQ+nrLF6IkDioia11p2NqNoMPbAsAfperp9gE4972Wp9Raiypm
	 Msvp/hVXngHyfdhd3WBbywKZsjI/7013DO+u33IxX6/CEIZviRNN47jb51EjRk+kn6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590559;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=18c3qhDc5J7t3mQz8gXUK/837LBGUxKaDxO6gYJCbYg=;
	b=naVMMM5pyp9ItrwEV0uKSNVki/UnnRPwkLiS/nviFtQWUTeHO7IXL8NVgzBgDGt8ihQ5
	 dJjBakNqyQBSJTJ99qcn/ktu4DjMU69Tz2kqAenR6ffyCmAxGmYfLD/AQ0HQDBmjPiFEA
	 9hJ7YDkUNCuGaqP5ESfiiFJ2x7RKYm2Nqr9I4QgE8v8vWonHJwrLvN4gD4+joj9bAqPK2
	 uMbdBXOcwmkHAnfk4WSJi0OBi65IyC7/wWls3s8yrbrqzl8GNpt7XDZA/DHOcke28E6Ly
	 9+le9NOSidtT8VawC+u3cMcAZYKWnbLLQ2lizNCmhOSF8uF77pru94KAYvqa3vWGNjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CDveEXtt;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BC3C606A32E
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 10:42:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BC3C606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CDveEXtt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797590557;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=18c3qhDc5J7t3mQz8gXUK/837LBGUxKaDxO6gYJCbYg=;
	b=CDveEXttpDYAh5RekDimO6blTefT3Kkg6nu3UXMnyObkoUf4J9CYaJulJkoty0gHicD9rP
	baMlsd1vaGlapEQvGT8ziznRH5VAQPOXALTpJV3x56+0BRA1hSS9ZS4+NNcQQTf/nOVcEp
	BptliG0KAppQoTv925K57rlLYLgVUmc=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-602-d5svH7mTOHuANnbhbxvtZA-1; Fri,
 18 Dec 2026 10:42:35 +0000
X-MC-Unique: d5svH7mTOHuANnbhbxvtZA-1
X-Mimecast-MFC-AGG-ID: d5svH7mTOHuANnbhbxvtZA_1797590553
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 3FBD81800542;
	Fri, 18 Dec 2026 10:42:33 +0000 (UTC)
Received: from sstamou-thinkpadp1gen8.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id DDB7E180034D;
	Fri, 18 Dec 2026 10:42:29 +0000 (UTC)
From: Stella Stamou <sstamou@redhat.com>
To: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	shuah@kernel.org,
	netdev@vger.kernel.org
Cc: linux-kselftest@vger.kernel.org,
	hangbin.liu@linux.dev,
	liuhangbin@kylinos.cn,
	sstamou@redhat.com
Subject: [PATCH net-next v5] selftests: net: nat6to4.sh: clean up network namespace on exit
Date: Fri, 18 Dec 2026 11:41:56 +0100
Message-ID: <20261218104154.38557-3-sstamou@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93

tools/testing/selftests/net/nat6to4.sh does not clean up the
created namespace on exit. This was verified by executing:

ip netns list
./nat6to4.sh
ip netns list

Fix this by enabling set -e and an EXIT trap right after creating
the namespace, so the test's exit status is not overwritten.

Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
Signed-off-by: Stella Stamou <sstamou@redhat.com>
---
v5: Remove unnecessary `|| exit 1` from `netns add`.
v4: Add set -e and exit if netns add fails
v3: Set the trap after "ip netns add" succeeds, so a failed
namespace creation doesn't try to delete a namespace that was
never created.
v2: Clean up the network namespace inside an EXIT trap instead of
directly after the main test body.

 tools/testing/selftests/net/nat6to4.sh | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/tools/testing/selftests/net/nat6to4.sh b/tools/testing/selftests/net/nat6to4.sh
index 0ee859b622a4..dd3849e550eb 100755
--- a/tools/testing/selftests/net/nat6to4.sh
+++ b/tools/testing/selftests/net/nat6to4.sh
@@ -1,9 +1,17 @@
 #!/bin/bash
 # SPDX-License-Identifier: GPL-2.0
 
+set -e
+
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

