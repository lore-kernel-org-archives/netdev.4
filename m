Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528551;
	b=XF/Nbhs0bZhN4Gsss3m7e9iH33B8qDqxeQuhdRj73z5AKxZobLabh2eizDUK94xr4y+e
	 t8Bag7WU3LSsthT+H2uzCCIOaiS3whQSksFE9yMJ+H8T3ogWVPDBloHEvpnEdVmb7tO9D
	 iFTUQ6kMH/TPcybY9KYltZGmww05yT8ccU5h37ie8U1NsJ5PziNGCGIGDTCaAZMyyHhKQ
	 8mDoKk0n51m724Ce/Ka90fmOF2fSiMaP1PdPxXMhO4qwRayp/i4RcO0DK/7TPsiGknpie
	 591J3/2e1/Q1/oS834lYVSzcAaOqbuKhXDPIBP0hM2445AyQCFEv5ZcQDW7ONvrscEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528551;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=x9XmjMLyCKEtlDNfA1e/8a9i+WbK27AsSx/2OEh7lY0=;
	b=OXzORHMlsuh1qvl2xdqMgDR2RjUoDfGaaA7KRc27nVSvLu8NuC/WOwKen6u06Su5VDS3
	 xTCFL75Pp4qYXNn8ix0g9USpXdq9NuGTEyzeU22YRzTe2sDoRCcsUdz06fA9oW/IBK3x0
	 yiixAxAdAwFzzZ8y2g7s2wZql31mXoTKH3gN/RawX1KlNaV0VtoDsOkwuwGyPG/H4HN7r
	 s71pc1xEzCezVWZtx+DpEAC2v/noYiEHX/nh2DSGOr4cz1DqD9rMMu1UGhN13kUNlNIsa
	 e4h8MabIEHxigFqfW2J5Pw9G2A5rNmnxkcf8qpMMSlu25vn5mBPKmMZycPdZleDXsTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WwKZlBLf;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A16B9606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 17:29:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A16B9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WwKZlBLf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797528549;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=x9XmjMLyCKEtlDNfA1e/8a9i+WbK27AsSx/2OEh7lY0=;
	b=WwKZlBLf/92g2g3sHwt3UzNVbY/Jbb6uxYMzrLPvswmXFiN0gLVfkKelrEgZ/CIxUenId0
	Z4PH3Oi8EY4gQiTmufg0zFZgpthNprwlUVtzFmyQgeh0Bqz10yUBSsvxKiw5qJ1YRHfMA9
	15+ZUFTj6nujTkkiEXJBSyFnhiggen8=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-281-RQDe598fMSeCp0bhEbRNyA-1; Thu,
 17 Dec 2026 17:29:03 +0000
X-MC-Unique: RQDe598fMSeCp0bhEbRNyA-1
X-Mimecast-MFC-AGG-ID: RQDe598fMSeCp0bhEbRNyA_1797528541
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 4263018004F7;
	Thu, 17 Dec 2026 17:29:01 +0000 (UTC)
Received: from sstamou-thinkpadp1gen8.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id CA79C1800BFE;
	Thu, 17 Dec 2026 17:28:57 +0000 (UTC)
From: Stella Stamou <sstamou@redhat.com>
To: sstamou@redhat.com
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	hangbin.liu@linux.dev,
	horms@kernel.org,
	kuba@kernel.org,
	linux-kselftest@vger.kernel.org,
	liuhangbin@kylinos.cn,
	netdev@vger.kernel.org,
	pabeni@redhat.com,
	shuah@kernel.org,
	willemb@google.com
Subject: [PATCH net-next v4] selftests: net: nat6to4.sh: clean up network namespace on exit
Date: Thu, 17 Dec 2026 18:27:43 +0100
Message-ID: <20261217172743.116394-1-sstamou@redhat.com>
In-Reply-To: <20261215110149.39630-2-sstamou@redhat.com>
References: <20261215110149.39630-2-sstamou@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111

tools/testing/selftests/net/nat6to4.sh does not clean up the
created namespace on exit. This was verified by executing:

ip netns list
./nat6to4.sh
ip netns list

Fix this by enabling set -e and an EXIT trap right after creating
the namespace, so the test's exit status is not overwritten.

Signed-off-by: Stella Stamou <sstamou@redhat.com>
---
v4: Add set -e and exit if netns add fails
v3: Set the trap after "ip netns add" succeeds, so a failed
namespace creation doesn't try to delete a namespace that was
never created.
v2: Clean up the network namespace inside an EXIT trap instead of
directly after the main test body.

 tools/testing/selftests/net/nat6to4.sh | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/net/nat6to4.sh b/tools/testing/selftests/net/nat6to4.sh
index 0ee859b622a4..5ea954524110 100755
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
 
-ip netns add "${NS}"
+ip netns add "${NS}" || exit 1
+trap cleanup EXIT
+
 ip -netns "${NS}" link set lo up
 ip -netns "${NS}" route add default via 127.0.0.2 dev lo
 
-- 
2.56.1

