Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796498135;
	b=ZblAi8kHTBytoGQZcKwtGrGisAn2skANIx1O47htfME9QPvSVMe9S56za3x2sPHoO2TV
	 7pkb0RadOxUI/Bja3D11yL/H+RLscOJpBwkrqyrZBUQhtLuRF4+ZQTF7LNkwM6a2+kWrG
	 oamPCoEMLd0Sc7ReyOu5LCjgiOdW36P4pbCl2HvIenwkq1wlM94SVuXKEDKEW1n+ZjbFT
	 nUu5PKFF4x9vVj1YE9ZLOypVCHhD8bNX6I7vMjNUUYSPTqGDsRu12YXKvc/TbMZOm9p7J
	 o89B22dZCv/dv8zjhVtyuB1/vhR3XycA15Tt3l1Vjp/IQHgRXSu/uLv/pTXKeFnjj5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796498135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=thK8TVOYYzIRnvy4/7VE/qTnZzz/KoC5fz0bKP51/mc=;
	b=xIoNNNXrAK2977EZ2VCwofpNzhA01QGmAep0zzg0ip0CyJ/rg9EDcFmlc3+Jsq8QV8mv
	 ZiCqtBTleEfczaC7GK2ZxDpfnVpo2BzJckkRjC9zxsXLpw4TJcub6e8rzaCBtF5N816Kl
	 pIiLeUCAyMRpF9cmb/NU440W3x8rV4W11jZg6LgkKKDxrRpOpDuSA16H8rMdObSWfhc3b
	 mRRorISxjix/Mhd6FOAgs56bukO/YpbELv0zMt8LGIaosVDyIDncjYt45wmkYXi8Iwuao
	 lKQqdaOYg43+3cgQdIfR1ndYCCmpSy8n7N/5M6Smqy2wdyE8rXIeLwxEcBjZIDBG99w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=CtAAFQp2;
	arc=none smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D72B1606A31F
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 19:15:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D72B1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=CtAAFQp2
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-921d4d38913so23324746d6.1
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 11:15:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796498134; x=1797102934; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=thK8TVOYYzIRnvy4/7VE/qTnZzz/KoC5fz0bKP51/mc=;
        b=CtAAFQp2shGtukPK+F1U4P72+X1stTC/BlU0E+mLPsK2/JYu9IFG1YjoQbTKf5XZ90
         M2vMB32Dbz1e9/8VsTvjJE0/Jo45mdapf9cFhq9cmOVPQT6jqfYEH1JizurJADdVPr5k
         3NTfW2kzp8YD8HUkQEY5ZS5hBbramj0OutaSk70XCYmdRAZIfmOPTKMznvh3qAKIflKL
         pHbzmbGpeJUJqpHeIYh2A7EekHeF/CtH0ADn/a5GogFK27bea+/8Okd7yJ7K3TpHXDkt
         jMaPy2Ilk5Fe7SuOQYXa7CWf9n4vKvqobT1yAJ2Lz6nliuuHAPlnFqcdzCwCLXrDodLZ
         PL5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796498134; x=1797102934;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=thK8TVOYYzIRnvy4/7VE/qTnZzz/KoC5fz0bKP51/mc=;
        b=A/Dho0xW9qQpwQUw8p/Zbvf9LOanRt7rThHcn8I7CkHphs3e9aC2iQZjYZ55pj8yxj
         grJUyaluLj42hyhwMpmhW9vsncAfj8XNZiHAumIsn5b8/kOFAn3lU+1j4bMlN0WZn4q1
         19gJqXBujGgHfyzQh3FW0+urQ8K22149Hanabx49fDJ8e537QS1xya2GKSVcw6OR0cuf
         FaplbN0VpfOO0k6jtLYiulV2WsM7IQiGI/bi3eEn6jG1n4+r/vWOelqQAdknXQeg3uUL
         ri9aavjzJa0MjnLWKBadLq43jTszTfDi9U/JTFPMcS2s1utQ9faMYt/hRldL60Y7pZVA
         3FBA==
X-Forwarded-Encrypted: i=1; AL+hErEHW3zVUOBbzDZceK9JsLySMr6j1BePom4wSnCr7xTxh2QaANOCN47xlpXqBhDVfafl9Gg2p3c=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfWcJHOnqNDY3CQE+XtDAln1P65T/dIyvk1l0m1rYbHnja9gtH
	RVksmBxuE5kn0Y4cxdP0AV2XlKENg4Mz3kdW+ZMyaClB/Bt3ZySoQiVZHM5CbXuQn0g=
X-Gm-Gg: AZFdTZd8uCppq+SPpo7+xbXMFyCmFbSUeTcoBCVl7UtI0b6fZs+WFHX3B88LZnSlIh+
	wedRaqWmW9gobRJFUZs65HdIwvDo+cy5/RibmdY/PDMZf95Kmk+1D4QuUYSImWLbKKrQt0pea/j
	oQqh8BmM92fpMfk5Rrc2niz/TYgaV2ctX7zEAqTu8mw4RAXelO48j2BUs3cJa6dzKsBy13NsOKY
	Ti2W82APw/CcGa6csXuRu/WCu5AnzNX3sYhlgr2DuOyPwuhMicu5bLCoyXqVocD3wj83Nh7MoDy
	y7EtiHxUHgBJI6yE3FbzEU8/WczM5Cf/wxFsgpM2dD793tYHFlcyw2Op9Qp/zr6nrHpn+rJdi0c
	D4Y8g2EIcVpOvH96V46EkoL9hlc1Yvwt+Ak6wpgvWLRFffS3D1oYJoFB4p4eFpHZv2wmbyS5oSS
	cgpp+H1rI5xMbqHWFJ1dBJf1G6S3WmzTjg1GesP+xI5VE1Ip0KDVTrwzVlRCTPsCq4UgezmXFxa
	uMVk0tTOWf1E3Yn4v4NV3nYxsT0HrAlLB7Uo3L8rPPdH9yEsLmRMk7dJDNOwAyCCtbgVxAk4cYy
	gAlVX45X74SIxwV0aeUHT2r6PNUoa+IDguuhD6TM3mxIO5LWTYwP1CveB+kkOmH/j2OwP6WquNF
	wiA==
X-Received: by 2002:a05:6214:3384:b0:921:5577:a429 with SMTP id 6a1803df08f44-921e23bb82amr86255136d6.6.1796498133884;
        Sat, 05 Dec 2026 11:15:33 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:89b9:99c1:9dee:bcf1])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05627e3sm50250686d6.8.2026.12.05.11.15.33
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 05 Dec 2026 11:15:33 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Stefano Garzarella <sgarzare@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>
Cc: Bobby Eshleman <bobbyeshleman@meta.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v3] vsock: wait for EOM before reporting SEQPACKET readable
Date: Sat,  5 Dec 2026 14:15:32 -0500
Message-ID: <20261205191532.24016-1-bugs@stellman-greene.com>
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

For SOCK_SEQPACKET, virtio_transport_notify_poll_in() checks the number
of queued bytes, so poll and epoll report the socket readable before the
packet carrying EOM has arrived, while a nonblocking recv still fails
with -EAGAIN. vsock_data_ready() also compares queued bytes with
SO_RCVLOWAT, so a complete message shorter than SO_RCVLOWAT does not
wake blocked poll or epoll waiters. Check for a complete message in
notify_poll_in() for SEQPACKET, and apply SO_RCVLOWAT in
vsock_data_ready() only to SOCK_STREAM, so SO_RCVLOWAT no longer affects
SEQPACKET readiness and each SEQPACKET packet carrying data still
triggers a data-ready callback.

The issue was found by Claude Opus 5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex), this changelog with
OpenAI GPT-6 (Codex) and Claude Opus 5.5, and both were reviewed by me.

Fixes: 9ac841f5e9f2 ("virtio/vsock: rest of SOCK_SEQPACKET support")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
v3: Keep a data-ready callback for each packet carrying data, since v2
broke BPF sockmap verdicts on a two-fragment message, and use Bobby
Eshleman's form for the threshold.
v2: https://lore.kernel.org/all/20261203184926.10262-1-bugs@stellman-greene.com/
v1: https://lore.kernel.org/all/20261202181307.73934-1-bugs@stellman-greene.com/

Tested on net 90ae4042bd9f in arm64 QEMU with KASAN and vsock
loopback: with a test-only delay before EOM, poll/epoll reported
readable while recv returned -EAGAIN on plain net but not on v3; a
26-byte message under SO_RCVLOWAT=4096 woke poll/epoll only on v3; a
BPF sockmap verdict saw both fragments on plain net and v3 but one on
v2; vsock_test passed.

A reproducer is available on request.
 net/vmw_vsock/af_vsock.c                | 6 +++++-
 net/vmw_vsock/virtio_transport_common.c | 5 ++++-
 2 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/net/vmw_vsock/af_vsock.c b/net/vmw_vsock/af_vsock.c
index 1d7d53542724..8f3daee52d45 100644
--- a/net/vmw_vsock/af_vsock.c
+++ b/net/vmw_vsock/af_vsock.c
@@ -1118,8 +1118,12 @@ EXPORT_SYMBOL_GPL(vsock_stream_has_space);
 void vsock_data_ready(struct sock *sk)
 {
 	struct vsock_sock *vsk = vsock_sk(sk);
+	int target = 1;
 
-	if (vsock_stream_has_data(vsk) >= sk->sk_rcvlowat ||
+	if (sk->sk_type == SOCK_STREAM)
+		target = sk->sk_rcvlowat;
+
+	if (vsock_stream_has_data(vsk) >= target ||
 	    sock_flag(sk, SOCK_DONE))
 		sk->sk_data_ready(sk);
 }
diff --git a/net/vmw_vsock/virtio_transport_common.c b/net/vmw_vsock/virtio_transport_common.c
index 1e762a480df4..7baab79d5808 100644
--- a/net/vmw_vsock/virtio_transport_common.c
+++ b/net/vmw_vsock/virtio_transport_common.c
@@ -1107,7 +1107,10 @@ virtio_transport_notify_poll_in(struct vsock_sock *vsk,
 				size_t target,
 				bool *data_ready_now)
 {
-	*data_ready_now = vsock_stream_has_data(vsk) >= target;
+	if (sk_vsock(vsk)->sk_type == SOCK_SEQPACKET)
+		*data_ready_now = virtio_transport_seqpacket_has_data(vsk) != 0;
+	else
+		*data_ready_now = vsock_stream_has_data(vsk) >= target;
 
 	return 0;
 }
