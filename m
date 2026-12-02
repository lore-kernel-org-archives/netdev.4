Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796235190;
	b=dXO1ojtbuK+3a59denqBVj7mMFH85sH8jWejvpTWaMlwDZKA6kP37uIEN95ulWxPNY7P
	 4e6diIOFQ3a2Vm6yA9TV3D2a+NBby7h9VNuDB5sCI2GKXzyzNIoGCtMkDrNz4Xr7YErGH
	 vIzk/V+x3GVO9Sg35roDxnrLMOYF8zpNI1nlOQ/w9sXkTptO5gmqNjcjDwt9FunhDLzRo
	 lvBBg6UznqR8KJ8a3Uw36Zr8vrF05KMs5NSv5K3+JpV6vAu9zHO0WfcTYCcItPL1V70qg
	 W53B8Ax3HZFNc7wtIiVi6Y4YuzFCu4tFUk8C/8odhxQQ8T6hKyJdLx00jaPj9DRxQJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796235190;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LMQD2by3qgj3yixivGbA8nBMIKT5HMr9KbRK/PpPOG8=;
	b=3QInnYvyryyCj/0uCq4rUJXPd65WNnLBzKPMsFspimCBQ0dCSikFOCgOrjYVfiiM5GPv
	 P0eNTCAUWho1gkeP3/6y6q4zxNelHDPZ7yV8sVoCN3RI9NXrvV4RceXtsRavDGFcAHrc/
	 ZfRlh1RcUNLo3QnzJVG/S2maVjpBBOiGa9+zLe7yFAC3oe99cg8Z4txpWwgqguSPd7xVT
	 q2TL2kaCuseNuey7jXEcVf4LiNkHuGQf8O5jjVJW4D3y49Z6X84sd5sZkz4i9h4XIgPWM
	 HVD+XZep4vG02GPb03IYwHc5VSYJ/b6+o9eArx5NpMeDYw2Fcs4q0A2OX7df/t4sYXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=iuQIMA7E;
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CD38606A330
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 18:13:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CD38606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=iuQIMA7E
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-55db674106fso1016331cf.1
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 10:13:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796235189; x=1796839989; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LMQD2by3qgj3yixivGbA8nBMIKT5HMr9KbRK/PpPOG8=;
        b=iuQIMA7ESz9Egu6FOxdyGpqj+QWkBLWelm3oTEAB28HlLAjOFkcmPkJg5hniPe66gk
         uttTkrvKCBf1xMfk90DK5+Ul+MG6i3tlQqCZ+rXN+IgNGJ/E3UiTSkz8kZail90Wl0np
         iMiY/y/Qod1IneFDuPkWE4bDAcG5bPDOhhxWCxXK4nwSS8YLGyE+aM0c8YSdU1wm3qUA
         bPE+6ETBxTRe2kxFKY3cjXBvq+rXURFD17PVs8cROLT2B0gJQRS2z9ZqVInkya+rWvr0
         XXFCzXcl8KPxqGpRvrU9DGNKvsDw+BrgCS8v9g52c2dFfxE2+lrN9sGmQc5CDThPnQiN
         46DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796235189; x=1796839989;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LMQD2by3qgj3yixivGbA8nBMIKT5HMr9KbRK/PpPOG8=;
        b=jWZWWrDWpkjaW+ayIeCSed2YzxHBu6qgdUVhjsG0J2YVSaTR3ywPE8Ez2lNzojSfeg
         +Q7LOxQE0jny5E7BrnDwIG2+hycG33TlmBxr3z16gO7HD68pYj6nlnl3MLmek/CcZhhz
         2U+OMaDAcUG/V7O/K9da84tgzO/xU35BBS9y+VVhgtqrBDjdNNg2RfZNKKfPRv9c9DrI
         W8RKLOBGDAXHq99bv2V2ljcta2Kf5gpeIupEXgZqBNSEkXPD94bulT6xGZS47kcXcgbM
         N1EgXZAss+Lae/s0Z+QPOD/3p0ChD9Di2M2eLAjk9YAqYazDMZYAYZX5V8H86csWuh/x
         J8mg==
X-Forwarded-Encrypted: i=1; AL+hErGjSJBFXm2P4maTILSnttElEa4qs2xxqzo7mdxAMGiv1so9/S1TiSLm9zq+AgI8ikdYT3NdS0o=@vger.kernel.org
X-Gm-Message-State: APuU4Z8AT7dk91avxzMu/jU6bK+IYAHh6VU0VBGqVwhs1otMfEpOvX8Q
	G8DtT+Mh8wAwZsIagOuFjdCA647lVVaCXOr3uDkYUOZ5pA2K9YzockyhHRXPrJKNIns=
X-Gm-Gg: AZFdTZeEm/hLm+DzZzfe5OSW/5NAk0YxTNZUjsGJApxM8ko0WDUaB0gNj64FZcpUetD
	PSkCmMfWLdbhOPosvDX/3DydRU84qZw6BLvaOaNN7RbS8PSjMsMNkq4sacrdvS4x4BhY/vNcNG0
	PtAMVCCLVya5xGHj6ghIOCqtnamhQhaeLOD9E5Up6kAHtknnCdBi8/TseyBsFpnUTptwjppSV2u
	4ywkJWRZy/XoxF4yYr43pF3QWQzZXQTwgvgtNH2CUUbdSuduM9Ly2/PeLtN6PMtXaimJkqhvQFq
	R2IKXWgQmFBLX+wsqh6OPgmUz6KTX1c8Rb3cBGjNvCQRkomeANvUFRO6YcUi+xB8c0d7dXu89Zk
	6xrJwffoDC4DOqE/fzHBj6624lTaOdGx5GQafM0pJvtDOOq1iF/uvKjwUsZrCG7i5Bwtfdmm/Qd
	SfU8ahhfL3UcSb77HCoYZXwHKvfKwOAEvk8o/rA3HwSQWoWuGUgBfWBBryxgSiJE61gi9kRes9W
	Dih8i0w8pZCRHzbvPY3UFYewPoSrgkmxu+OJJUmlL0AZAfuN0dvgm1TiYblcRmO7S2NSnVUw1Rn
	xd7jknyawUwi8LpstHOheTvJZFqN9pl0wCjFFLa3QSk6Lf3BEthH0khmoTBpKfvbtuAxB1cu17l
	g
X-Received: by 2002:a05:622a:e413:10b0:55c:4ffd:df8b with SMTP id d75a77b69052e-55d6fcabd6bmr530108341cf.8.1796235188990;
        Wed, 02 Dec 2026 10:13:08 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:9fd:9761:5b78:f32c])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a16754sm354817226d6.39.2026.12.02.10.13.08
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 10:13:08 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Stefan Hajnoczi <stefanha@redhat.com>,
	Stefano Garzarella <sgarzare@redhat.com>
Cc: Bobby Eshleman <bobbyeshleman@meta.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] vsock/virtio: wait for EOM before reporting SEQPACKET readable
Date: Wed,  2 Dec 2026 13:13:07 -0500
Message-ID: <20261202181307.73934-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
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

From: Andrew Stellman <astellman@stellman-greene.com>

virtio_transport_notify_poll_in() compares queued bytes with the
receive low-water mark for every socket type, but SEQPACKET recv() only
returns a message once its EOM packet has arrived. When only the first
packet of a message larger than 64 KiB is queued, poll() and epoll
report the socket readable and a nonblocking recv() returns EAGAIN.

Use the completed-message count for SEQPACKET, as recv() does. An
incomplete message is no longer reported readable, and SO_RCVLOWAT no
longer affects SEQPACKET poll.

Fixes: 9ac841f5e9f2 ("virtio/vsock: rest of SOCK_SEQPACKET support")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on mainline 693c2e04e3f1 (7.4.0-rc5) in arm64 QEMU with KASAN
over vsock loopback, with a test-only three-second delay after the
first packet: before the fix poll() and epoll reported the socket
readable while recv() returned EAGAIN, and with the fix they didn't.

Found with Quality Playbook
(https://github.com/andrewstellman/quality-playbook) running Claude
Opus 5; the fix was drafted with OpenAI GPT-6 (Codex).

A reproducer is available on request.

 net/vmw_vsock/virtio_transport_common.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/net/vmw_vsock/virtio_transport_common.c b/net/vmw_vsock/virtio_transport_common.c
index 1e762a480df4..d659986bb48b 100644
--- a/net/vmw_vsock/virtio_transport_common.c
+++ b/net/vmw_vsock/virtio_transport_common.c
@@ -1107,7 +1107,11 @@ virtio_transport_notify_poll_in(struct vsock_sock *vsk,
 				size_t target,
 				bool *data_ready_now)
 {
-	*data_ready_now = vsock_stream_has_data(vsk) >= target;
+	/* A SEQPACKET message is readable only after its EOM packet arrives. */
+	if (sk_vsock(vsk)->sk_type == SOCK_SEQPACKET)
+		*data_ready_now = virtio_transport_seqpacket_has_data(vsk) != 0;
+	else
+		*data_ready_now = vsock_stream_has_data(vsk) >= target;
 
 	return 0;
 }
-- 
2.53.0

