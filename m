Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.226.149.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350383;
	b=4ij+h8R/etfOKU23PEHtoK3px0qtRkWj0k8Hf1Gv/DnwyR3zlalPLhv5BtIFWltRw+3O
	 qy+Kkqo8jsFUZAHDUppJizj+MNQ5zPjiRMDrvAPNzMLM95J6T4VA5t7AJWQAmaB6O9Nx0
	 XfusH4+cij0a2Scw2qhAPtCPAXSlT7irLXo+e5xdtAXUjPAWbLzQm3U2Oa8LaCMrJILwW
	 uDrvUe+TlnuTHSw+vOlhp3q3WjKPSs2PyPoamBZgiWXUvAIWoRaw08zh01GL7UirSDIlE
	 bsVHdiufUv4xz/kFcLCphrFm9tKGFJ8oyo7/32ih8djuW8I2fY+AHXOHx8gVuYfDiig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350383;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=MwS8uYa/yF/EFvDJsHmEgaoi3Xw3kFMskbcdOEoCtzk=;
	b=j6rkOrgo/NlSfmPHG1yq4O8weK6XhamKpy7YLBL6/CdRgsZ01qTGk6YgWx6p0LNRMD5f
	 khZib9yPW9azK47AaJw/OevUnbeVIvklPgdNDV1vWXBZtCZs7qQ+C1y501rfz8Bn5yo/G
	 NkIbusHPM8nC6w03qcPLWy9bbto6h89KnloRtmCLsYNnzmpfAcc8cs8eyuEO15Q0i3hEN
	 N8ZXn9Z9rvcxi7tECpJvQorV+tOSex9lsuNgdjDC+2kvV10d+4TgHs+TZRE/P6lfjvqEA
	 P0hYpO/8FSP1d/tATgg41gTKsRkJ2EwDVhm8uMCfVt5JzauMyDNw3v1OplLA+NBZrsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rbox.co;
	spf=pass smtp.mailfrom=rbox.co;
	dkim=pass header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b="jM/9RECs";
	arc=none smtp.remote-ip=185.226.149.37
Received: from mailtransmit04.runbox.com (mailtransmit04.runbox.com [185.226.149.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92623606A31F
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 15:59:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92623606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rbox.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rbox.co
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=jM/9RECs
Received: from mailtransmit02.runbox ([10.9.9.162] helo=aibo.runbox.com)
	by mailtransmit04.runbox.com with esmtps  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.93)
	(envelope-from <mhal@rbox.co>)
	id 1xdUw1-0038U4-D2; Tue, 15 Dec 2026 16:59:25 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rbox.co;
	s=selector1; h=Cc:To:In-Reply-To:References:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From;
	bh=MwS8uYa/yF/EFvDJsHmEgaoi3Xw3kFMskbcdOEoCtzk=; b=jM/9RECsNixNi8qXmoHJauH3DY
	OHBAPi2dlbUWbMW3wykkqHz9KIcQwKSBdeqIKrnynhnSFn14UFTcQ1BySivYyfzLi9bSZVR3nyXFz
	b+oxyeU7/0boYJjesIrzCcvjl7KI2pRHLjEc1BOy/aMcQWXuMz/1HqeX+5uDU+hV4qBsdn7/2HC4h
	k9rleLxGs2C+jSk4cHtOWAp90Np/c3tSBqL/MGoGixeEh2e3KYMn7eK9TRWZLaTc+7eUSBu4BZOjC
	Pyq3Ov/oDwXdxlcHHSFU44UEDIMvR/sLbzQWFxzDDjkxeuHkT+hoET1WDuE8ClLs0e1CAGKTTD4nS
	PbSDxj7A==;
Received: from [10.9.9.72] (helo=submission01.runbox)
	by mailtransmit02.runbox with esmtp (Exim 4.86_2)
	(envelope-from <mhal@rbox.co>)
	id 1xdUvv-0006bT-2E; Tue, 15 Dec 2026 16:59:19 +0100
Received: by submission01.runbox with esmtpsa  [Authenticated ID (604044)]  (TLS1.2:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.95)
	id 1xdUvl-0050Zv-29;
	Tue, 15 Dec 2026 16:59:09 +0100
From: Michal Luczaj <mhal@rbox.co>
Date: Tue, 15 Dec 2026 16:58:51 +0100
Subject: [PATCH net 4/4] selftests/vsock: extend loopback tests with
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
Message-Id: <20261215-vsock-ns-loopback-seqpack-v1-4-c9a98e4aeb34@rbox.co>
References: <20261215-vsock-ns-loopback-seqpack-v1-0-c9a98e4aeb34@rbox.co>
In-Reply-To: <20261215-vsock-ns-loopback-seqpack-v1-0-c9a98e4aeb34@rbox.co>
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
 tools/testing/selftests/vsock/vmtest.sh | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/vsock/vmtest.sh b/tools/testing/selftests/vsock/vmtest.sh
index efa36f56d8ca..761751fd8413 100755
--- a/tools/testing/selftests/vsock/vmtest.sh
+++ b/tools/testing/selftests/vsock/vmtest.sh
@@ -1151,16 +1151,19 @@ __test_loopback_two_netns_sotype() {
 
 __test_loopback_two_netns() {
 	local -r SOCK_STREAM=1
+	local -r SOCK_SEQPACKET=5
 	local exp_rc=$1
-	local rc0
+	local rc0 rc1
 
 	init_namespaces
 	shift
 
 	__test_loopback_two_netns_sotype "$@" "$SOCK_STREAM"
 	rc0=$?
+	__test_loopback_two_netns_sotype "$@" "$SOCK_SEQPACKET"
+	rc1=$?
 
-	if [[ "${rc0}" -eq "${exp_rc}" ]]; then
+	if [[ "${rc0}" -eq "${rc1}" ]] && [[ "${rc0}" -eq "${exp_rc}" ]]; then
 		return "${KSFT_PASS}"
 	fi
 

-- 
2.56.1

