Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796323770;
	b=uRp8Uj9/+Xl3qV6gM/Nm6x4xJRhABWkf2dhSuETaE5pzOJ5R2AVr+Hfoj+WxF2naXapN
	 +nck4JGP6afB783jFO+fqRRB4svYM5aPsBa4MY3sSLABSvPPYaUtZDSsfzTHtoH8Jma8v
	 Sy+konb4o9X+fgnEjmxOe+Siu/qcQKv+tP9sTjiisthtzfU4/7kMs6ma/APvRKOO4uXA1
	 OIDuGnhtwNZbkMfzCCqh3MpPo31njK4m61opZGHRqyEilXz+qfCcLC0oYfgyNkQULN9Jp
	 D5on/V10Njlkz31HlpvRZUg5f4HGiVPr0RW4NDmlrc+eJFBxhkvlyzycEZeaWD7gBPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796323770;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jY7UO492VYhUQK3++eEzpzdzcMUdags3/ROYf5jjyII=;
	b=O2tQwqJRz8eqhCuC+7gwRVXrGehg8xTPzp7/HoiRKlL0DS0E/iOqEqEe/RRq/s5zdX7T
	 ppXgYySeUa/YGyoflKHuvAa1xuj9SASav5jda5U12xH2IEdtCNaCt446fPji/ywNpnT2D
	 jezoplt3HFIydfSfoqMjXkSlcWi2cgICjvYtAukXpIeZ1oDK1Zww0Luola/ebfermO6Wh
	 y5IdyrfEsbfAbncaYR3TnYw0+5fQBEw5xSkoz0RNKkCmO6zoejbGNh0dvgeTHZjbPnNuQ
	 1HlQKRUErwP4rmeTKJGFMowUHyY8eHgt2XSykIpXk6i8G3tItLN/6AIeEU1k7NhsYKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=I+1Tt2Bb;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDA28606A32D
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 18:49:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDA28606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=I+1Tt2Bb
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-949b0d32315so3926585a.1
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 10:49:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796323767; x=1796928567; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jY7UO492VYhUQK3++eEzpzdzcMUdags3/ROYf5jjyII=;
        b=I+1Tt2Bb1F/NWEgEkRU6H31liL3K4zEjHGyG651U2E+KdXMXMevV4NdHdkdSceWHSF
         g3p7YQLP7gXmE8zEdDofQSm6h7N2vpTLGG7zv12fxn4DNhTCjwxUfab4YfV+BHn3Bn0F
         EgK/AgOiPZ70CE0n0gaO2GVymUTknM6+4gm8ZJJz44FDE2nc0TJGfqjik6BQ/yAcmtYz
         k0E2ZS+v5vh42kzNVDCvqQr8StKl8c/ek81xedfogQ3a8qHkf99IleFEbKTgW9+xeJ/O
         Xn9JNHVY3heJqe6AoGNgKBgYcyHsu0OhX41jmkod0lVf4t99b9J07ZSru5ng10yKqUKf
         aEww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796323767; x=1796928567;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jY7UO492VYhUQK3++eEzpzdzcMUdags3/ROYf5jjyII=;
        b=LxRg8Mjvu2K/AI6amtEjvyzquiZ1S/BlwcVn5GUc6E/7Lb8XEU7zHpmUAEgRD1EsQn
         FdxS0hPGcVK8OkjxI2v5H0oMArn8xINwAQZ7WkzUkJVVfqQNHtP8F/Ji5nT73QwwwJd9
         dE/Lxu3OSjjo6TVWZdsOKsLGXfXEzR201RRhnJM8HmzXIXP1hWS3ncp8nVmmcQgujvT3
         wxxiVaetdzW5E/LzwlE5izBxiHkxyEUAiKfoZzxgyjkK1owx0ecg6MwUPl7k2+883dYB
         5mQDqKpFdUnzs65scv5UJ30VrsoHpe/LBJCzS3wE9x5odB/6nf0O/8fddyDF1PPdrUq2
         dJVA==
X-Forwarded-Encrypted: i=1; AL+hErH9b8H8DKVt1KCpGi4jkDdl4rRD8cs9F65KpSooiu3V5YIEzKVSqGDGEhJYLt46+GYo4CDlW6w=@vger.kernel.org
X-Gm-Message-State: APuU4Z9zb/QHUsVsv5o5emgzPij9rcDhfb8jOwrZpL1NT7dzStdtLVyq
	mwe5djT2jVf2hhL85y3dl5nUF9cLiGOHiIZBQvd2kxOWym4sXU8iCvqkO0LvJoBPwE8=
X-Gm-Gg: AZFdTZeyaDzhi7LtzSjgntN3tAaeteWAssqW3kchqulR4YfzKZxZ2Fe1padCuImhsn/
	3A9UmmaDQKAnT+KVh8c8RrrSfvTgjdRy5U9a+d2hfERnHDjKQYU6UnMPxu0y0fQOkTGdai+1ivd
	LqahlBLbnK+b+GmaDLqIMz2h73r/EIF9ItVISNFIZIEXn1gGKS9bdQE7bZKdXjXBWVWs2gKtTte
	oCbLQX0RCTPNTXCHyxznGrvTtY5lyG/86c+ARI7cDEFpdIxWqtIUzVHGLwlwa1IUuLtcKYkkFoE
	yNrE2VyYDvai6nLcwexbkFTdZOX2Gx8q99sZF7RcPgUvs/rMCS6549Ipyu68JJkWCIoXX6bN+JT
	yaGwdDvxizgtBq1XicaHGB01ya+KUos2z99ouXHqLVOL5KxPn83+at/r7o6oEN81zi+fyGczekA
	m/QzUNK4zj0BWXqmO8ZdKVg0iQ8N0RlWwoQligpN/e2u+DWUsgUtgnccW9289J25ccn8aGkJJP2
	YqGEtMSxOZhQ1MQlvGkfH5lYgvYMG55LAEF5PQ9Y+oE0cHwmZvQEASpkZ3TxcdWjuNGme5/GIsC
	qeONzRoag+/hWY6kLTqo2tZ5ZxyWz9XdLlsyhgOVlo9dAz5kemKVQ7fpuT/88K1PA0rLH847e/t
	2hw==
X-Received: by 2002:a05:620a:2702:b0:949:6fd6:d05c with SMTP id af79cd13be357-949ba9acb3fmr7928399585a.42.1796323767516;
        Thu, 03 Dec 2026 10:49:27 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:c810:be07:df67:ac94])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4f52f3sm11266385a.32.2026.12.03.10.49.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 10:49:27 -0800 (PST)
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
Subject: [PATCH net v2] vsock: wait for EOM before reporting SEQPACKET readable
Date: Thu,  3 Dec 2026 13:49:26 -0500
Message-ID: <20261203184926.10262-1-bugs@stellman-greene.com>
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

For SOCK_SEQPACKET, virtio_transport_notify_poll_in() and
vsock_data_ready() check the number of queued bytes, so poll reports
the socket readable and blocked poll and epoll waiters are woken before
the packet carrying EOM has arrived, while a nonblocking recv still
fails with -EAGAIN. Check for a complete message instead in both
places. SO_RCVLOWAT then no longer affects SEQPACKET poll results or
data-ready wakeups.

Fixes: 9ac841f5e9f2 ("virtio/vsock: rest of SOCK_SEQPACKET support")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
v2: Also skip the data-ready wakeup for an incomplete SEQPACKET
message, as Bobby Eshleman suggested, and drop the comment from v1.
v1: https://lore.kernel.org/all/20261202181307.73934-1-bugs@stellman-greene.com/

Tested on net 90ae4042bd9f (7.4.0-rc4) in an arm64 QEMU guest with KASAN
and vsock loopback: with a test-only three-second gap before EOM, poll
and epoll reported readable while recv failed with EAGAIN in 12/12
samples on plain net and 0/12 with the patch; with SO_RCVLOWAT=4096,
a blocked poll or epoll woke for a complete 26-byte message with the
patch and stayed blocked until the test's timeout on plain net; and
vsock_test ran IDs 0-43 on both local peers, with both exiting 0.

Found with Quality Playbook
(https://github.com/andrewstellman/quality-playbook) running Claude
Opus 5; the fix was drafted with OpenAI GPT-6 (Codex).

A reproducer is available on request.

 net/vmw_vsock/af_vsock.c                | 3 ++-
 net/vmw_vsock/virtio_transport_common.c | 5 ++++-
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/net/vmw_vsock/af_vsock.c b/net/vmw_vsock/af_vsock.c
index 1d7d53542724..d403d3226ef8 100644
--- a/net/vmw_vsock/af_vsock.c
+++ b/net/vmw_vsock/af_vsock.c
@@ -1117,9 +1117,10 @@ EXPORT_SYMBOL_GPL(vsock_stream_has_space);
 
 void vsock_data_ready(struct sock *sk)
 {
+	int target = sk->sk_type == SOCK_SEQPACKET ? 1 : sk->sk_rcvlowat;
 	struct vsock_sock *vsk = vsock_sk(sk);
 
-	if (vsock_stream_has_data(vsk) >= sk->sk_rcvlowat ||
+	if (vsock_connectible_has_data(vsk) >= target ||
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
-- 
2.53.0

