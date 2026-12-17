Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.226.149.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543336;
	b=IyKfhWh5jv4gTF0Oz3Sr7/3rSeDt6EDa+bvNR7TMT/ilgKVOfct/BRI7PP5pLo7achON
	 DaFSnn3EQZvo40G1WwvlBe3Gi/1i4qwYv6iHwlZOoyWtKmM2mfbXTfxZfhpp5GQGm2wfk
	 WipOxZSPuHe1sArzhJG2mWLrChzP44yISCDDe05J0+yPcvmGlHFY1we5Zx76ktXzvUyMu
	 zwvgC9m+V4zEmzaYT7xCdfY/x7HEfkm7asSAAz5qsPI77AtwCGGU9Jz1RcXWxtIRUm7vq
	 u1sYlIr+PRiSdrOd3wkGWZho1aMTft0b0JB8REWgUruC5AQBrNFux+Q8/l69t05Wn5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543336;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=g403Vqm5whhfmXkbgxN9Ru5mkHeBeF7+wufp4r2o4qM=;
	b=5oWpHwItyUH1RTUJLteBwZRC0Fi8x2enssAwEoeDVVDQMhWRxnE+RYsFW1C3SiqFm4rS
	 Oy/5FS/GQoT5WCIicsSagxC/J/C5h6SRT1ubQxW+YRcvhlIhKN63oz0nPsdxk4WOXJlN8
	 Rf1s9MN2TX6NRHDwH7Sliyl5FlQDn8QLmAUeXPCiiklY74ISzM1eDhHIicYUH0WltFAx8
	 doXMN1P8O4kwRWiXF0RwRDgPNngWfp1lYFGLGHi80tk2pAIFEjMSCgqh9K1dIUUqJ/i8G
	 ec1fLu74pJWRKPnUs//sSsvJLH1jzFvLHWYmNVPZ45T6ZxBF8tbf9RKMk0SAn5dH38g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rbox.co;
	spf=pass smtp.mailfrom=rbox.co;
	dkim=pass header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=es3BaD5Z;
	arc=none smtp.remote-ip=185.226.149.37
Received: from mailtransmit04.runbox.com (mailtransmit04.runbox.com [185.226.149.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22ECF606A32F
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 21:35:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22ECF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rbox.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rbox.co
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=es3BaD5Z
Received: from mailtransmit02.runbox ([10.9.9.162] helo=aibo.runbox.com)
	by mailtransmit04.runbox.com with esmtps  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.93)
	(envelope-from <mhal@rbox.co>)
	id 1xeJ8H-00AbF5-VJ; Thu, 17 Dec 2026 22:35:25 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rbox.co;
	s=selector1; h=Cc:To:In-Reply-To:References:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From;
	bh=g403Vqm5whhfmXkbgxN9Ru5mkHeBeF7+wufp4r2o4qM=; b=es3BaD5ZKbP49ae6EneSFD0dxR
	AYxdrobClBPLPI9DYt/YISuzqfm7GpqRH5IAwY0z+iFZXhsem3SxBDd3CRkdlCVisRxy1A3jGoNnT
	CwvruLs7yZoXkEsDJ0YTuLFYr8teWNsFK4nqTJl/qluK+voTsMVVGOQahy9AXf+4GKUQSdhAUBv4N
	jMpUblwDwQkKSsCYh8O4StDIlHOFMcsHxAo7rq7pCFcbBSEDutCMAooGldCYteYaOt0pWv6GPr/B7
	enHba3HpHiw+qHVC+i0y9BUuAcrTbFIrzKv3ffjEFHUsl+erwdItPsu8ydW5uQlCAZTgFq96Fztyl
	/IWg+t/Q==;
Received: from [10.9.9.74] (helo=submission03.runbox)
	by mailtransmit02.runbox with esmtp (Exim 4.86_2)
	(envelope-from <mhal@rbox.co>)
	id 1xeJ8C-0001lC-H0; Thu, 17 Dec 2026 22:35:20 +0100
Received: by submission03.runbox with esmtpsa  [Authenticated ID (604044)]  (TLS1.2:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.95)
	id 1xeJ7z-00EENI-RU;
	Thu, 17 Dec 2026 22:35:07 +0100
From: Michal Luczaj <mhal@rbox.co>
Date: Thu, 17 Dec 2026 22:33:49 +0100
Subject: [PATCH net v2 5/5] selftests/vsock: extend loopback tests with
 SEQPACKET
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-vsock-ns-loopback-seqpack-v2-5-27b740ab40e6@rbox.co>
References: <20261217-vsock-ns-loopback-seqpack-v2-0-27b740ab40e6@rbox.co>
In-Reply-To: <20261217-vsock-ns-loopback-seqpack-v2-0-27b740ab40e6@rbox.co>
To: Stefano Garzarella <sgarzare@redhat.com>, 
 Bobby Eshleman <bobbyeshleman@meta.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 "Michael S. Tsirkin" <mst@redhat.com>, Shuah Khan <shuah@kernel.org>
Cc: virtualization@lists.linux.dev, netdev@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Michal Luczaj <mhal@rbox.co>
X-Mailer: b4 0.15.2

Test both SOCK_STREAM and _SEQPACKET.

Signed-off-by: Michal Luczaj <mhal@rbox.co>
---
 tools/testing/selftests/vsock/vmtest.sh | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/vsock/vmtest.sh b/tools/testing/selftests/vsock/vmtest.sh
index a7ddf0837986..771e4dddd64f 100755
--- a/tools/testing/selftests/vsock/vmtest.sh
+++ b/tools/testing/selftests/vsock/vmtest.sh
@@ -1156,7 +1156,7 @@ __test_loopback_two_netns_sotype() {
 __test_loopback_two_netns() {
 	local exp_rc=$1
 	shift
-	local rc0
+	local rc0 rc1
 
 	init_namespaces
 
@@ -1166,7 +1166,11 @@ __test_loopback_two_netns() {
 	__test_loopback_two_netns_sotype "$@" ""
 	rc0=$?
 
-	if [[ "${rc0}" -eq "${exp_rc}" ]]; then
+	# SOCK_SEQPACKET
+	__test_loopback_two_netns_sotype "$@" "socktype=5"
+	rc1=$?
+
+	if [[ "${rc0}" -eq "${rc1}" ]] && [[ "${rc0}" -eq "${exp_rc}" ]]; then
 		return "${KSFT_PASS}"
 	fi
 

-- 
2.56.1

