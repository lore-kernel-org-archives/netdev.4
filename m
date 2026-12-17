Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510963;
	b=FeKYGxDj8cYCsRTQ4mJg5ftgacQS+suwu2SYC2TEkZjDWNOmuDxdVMiHOelAEJyCr44k
	 WZYplHJhH6c9r4DANeSdu0b7nFcSCwegP5CSc/P7MNeNFJ7xN2Z7VhdR4d52GXFV0xmiL
	 PeFAlubrcmXbv+PsWpSbz3nTlSOPT6vzLRFfF8n/oIPiiA36lUupPEOdFEEwU3cY0ApmQ
	 y1182uNwB62VDMhlsWHT9/kYEFREkM877jPA7ZGwtvEZrLkzosfcFrRcnIUSL5VUVV5Hc
	 lA2iMh+vm/bahJhvkIpvlJ8IRqtHF4J6zO6WVGQeFWAnOHHAy56HvDYwpb1XC9otFEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510963;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xKZP/2Zqwakg+JOgLx0DxhneSmBEG5E57rGwWQJdcVM=;
	b=44N9vfwrhOqV6YkzW5xwyNgqUKw6X/SaQAXt9S7HIDXHnvZAl7beAdEGhule5clEu3XS
	 EuQFQrl1Nfyhkmu4zr+y+Z7+V837Z6VtOF72ukraS6poZTaBbkeTnVyAkvMBb8x9fqryP
	 H1+nvX0RzrCqj/WBLuo6MPgqX0PQDpesuY5inrjacd7v2stY1jsT4z/e0CdebyP+BRRP8
	 ntn+90Nv59DeAy7RD1SvbBlmG3HLh9LN7DDNNaZ9+fNAUVSVDgG7mA//23q8NiXuQR3Zk
	 TijCP2M2emWyP8HJAvyPr2wNcBqLkuDweKbvGye9Hugdo9hPOgA3u/ydGeRMl/QwK+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IwD6rXfD;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DC20606A329
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 12:36:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DC20606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IwD6rXfD
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8b4c8b51b58so487110b3a.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 04:36:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797510962; x=1798115762; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xKZP/2Zqwakg+JOgLx0DxhneSmBEG5E57rGwWQJdcVM=;
        b=IwD6rXfDKz1SoLHUgxRS8n9OSnpDJqYhT+hJqPKhEFXyfISGU0UJHAP9e85Ui31rQ8
         c9xOx/oCvgPUYZM+wiHfQT6FuZGf3su5Mjm9aOe8dvnJLVG8dMzBxKyZxjww8EbECmfp
         cRabtyiSFFn4/jrmCHUw1/nHCfGRR8YUPgQeHitExZIj0M4vnOwePdWtb/Eu8GhYSJLM
         Zrxh3fI/A9lEK8P+QVjBI52rvwLnIwwTXB+XomhanoPFEhmtBrppiAi91hQQ6lGYVD6V
         66blsocBq8j04xNQ+WPK7Vxv5ThXDY4ceYBaQa0gBZlNJgsYTXnkYjb6e1jLuWVKF7QB
         UCUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797510962; x=1798115762;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xKZP/2Zqwakg+JOgLx0DxhneSmBEG5E57rGwWQJdcVM=;
        b=KI69zbus5T6J+Q2bKEpA2aM3Gmf+43OZq0i366JAysvaeOC3p5RckoPxV4JC7KDNwM
         l0e2ss7P085rHlrIaA3k23WUMFOuFWSkIBYMxyBUhQ+fDspg1m3eZc8NZlnFbl+oSYl4
         dPQYtGsgUkjbrfcNiIFXSWr9jVbuVS+4E8G02+eQbWU01+o13bJ5EMHUhpBLN/0iW36s
         ZCVV4l3aiNuIzuF5jBAD7XXmem/BNBBTfGMVUk7SyFeaiIm7JEdJyCZHDyb7lCtxWF7k
         gt9Q1EpOyHWXP+QWaIGIEKQV454L1Gtj3E021w3zLYbi3HLOdPm/mn5fYXNmulPDhqBS
         PkEQ==
X-Forwarded-Encrypted: i=1; AL+hErGw4l9+UwWoMl5xrHn0rjyCpstXGqCbjLTT/5kHXPfCFLSWEU+dXy8KCfuJajgMPcqh/b9dAgk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWvKLIehmG40qNC7nRQEGp/aVzfL+5hYj58TQ9w2zXKBx30mQI
	RzF5Gg7d5JH5xpYD5tJnzwjnGkcTqel+uI+JkO8bkhQ9bygXs6Ir1ZAt
X-Gm-Gg: AZFdTZeGpgVzxAq8OP16/6s2OC3zbIwZiDSERf+XH+8opuve2LMat3VuibR3aed08Nu
	PjW9WquVY6pIP3XBlKPk7cKH5iCi4caHYIh9Gx328H9LbdY29bO/mKxRiEwsrYAunglV3n3XWlR
	oW+xQZLc/6xO0rS05GprDA0OmrdFWLllYOxb+4FMvXJysB1CWMB0h0xFYn/fz4DXm86ldsyHCgb
	pAq92uPQ1PIfmpF2EBVd80gYvsO10/GfYjuZdKzBk3KqqU6Zrx0xdYfKVHsU0KjI36Ce0gq0QLJ
	d5Vz+jHEKqrOFM+DeYWrH2e6FpMq7TgvdkpY4CTDIyG02Q5DfKo9MnnpnQRuL34j3OFICd1cCNq
	FgpH1yNBHVBC0ujHFoNadAS2bbsr/VqRGt8wNql2cZwxeedS3oQuUiJz7gwgwPVY1fvvLkm9klG
	XYmyzA3RAd4G3QwU7G5brfxYUdqjAVOpNbBayp2fNrDnMvCQZIcySbZQrUKLw14FIsT8VR0rmu3
	ceyfZqEQlZt0Dlid9rU8seDRExBxu6EFwLGCLJC9AvyYl7h/YFRIv5pF6V5dyN+e7u1dnB7k17J
	jfnvkajfULF4s8vp+GDn06mcgaqtq6hHCQgBohsd1cRpwyIP38o1UsMeDEW/4M/pOhqIFkEAJ/D
	7l+lskj6rlCefV741fNAKpHXNzcIH
X-Received: by 2002:a05:6a00:14c5:b0:8ea:b12d:52d0 with SMTP id d2e1a72fcca58-8f213086590mr1470980b3a.49.1797510962251;
        Thu, 17 Dec 2026 04:36:02 -0800 (PST)
Received: from localhost.localdomain ([112.158.192.173])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608bf89sm8221241b3a.1.2026.12.17.04.35.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:36:01 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: Manivannan Sadhasivam <mani@kernel.org>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] net: qrtr: don't flow control messages to the control port
Date: Thu, 17 Dec 2026 21:34:39 +0900
Message-Id: <20261217123439.2226605-1-hyeonjunhong330@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Any local socket may send a datagram to {QRTR_NODE_BCAST, QRTR_PORT_CTRL}.
qrtr_bcast_enqueue() then calls qrtr_node_enqueue() for every node with
qrtr_node_lock held, and since the sender is not the control socket the
message has type QRTR_TYPE_DATA and goes through qrtr_tx_wait().

The flow is keyed by the destination the sender asked for, but for the
control port the header is rewritten to carry the node's own id, so a
RESUME_TX from the remote is accounted to a different key and the
pending count of the broadcast flow only ever grows. The 11th broadcast
from one or more unprivileged sockets therefore sleeps in qrtr_tx_wait()
with qrtr_node_lock held. Until that sender is killed, every other
sendmsg() to a remote node blocks uninterruptibly in qrtr_node_lookup(),
and so do endpoint registration and node release.

Skip flow control for the control port. Control messages sent by the
name service are already exempt because they are not QRTR_TYPE_DATA.

This was found by an AI code review agent (Claude) reading net/qrtr.
It was then triggered on an unmodified kernel in QEMU, with no fault
injection: root registers a node through /dev/qrtr-tun and completes
the hello exchange, an unprivileged user sends 11 broadcasts, and a
sendto() from a second user to that node stays in D state in
qrtr_node_lookup() until the first process is killed. It behaves the
same when the tun peer answers every confirm_rx with RESUME_TX. A real
modem or other hardware endpoint was not available for testing.

With the fix 40 broadcasts return immediately and the second user is
not delayed. Flow control to ordinary ports was compared before and
after: with a peer that sends RESUME_TX 25 of 25 sends complete, and
without it the 11th send still blocks. The reproducer and the ordinary
port test give the same results on 6.12.122 and 6.6.165 with this patch
applied.

Fixes: 5fdeb0d372ab ("net: qrtr: Implement outgoing flow control")
Cc: stable@vger.kernel.org
Signed-off-by: Hyeonjun Hong <hyeonjunhong330@gmail.com>
---
 net/qrtr/af_qrtr.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/net/qrtr/af_qrtr.c b/net/qrtr/af_qrtr.c
index 45cb8e8c36ca..a3c5917150a8 100644
--- a/net/qrtr/af_qrtr.c
+++ b/net/qrtr/af_qrtr.c
@@ -275,6 +275,14 @@ static int qrtr_tx_wait(struct qrtr_node *node, int dest_node, int dest_port,
 	if (type != QRTR_TYPE_DATA)
 		return 0;
 
+	/* The control port is not flow controlled. The header carries the
+	 * node's own id as the destination, so a RESUME_TX from the remote
+	 * could never be matched to a flow keyed by what the sender asked for,
+	 * and broadcasts get here with qrtr_node_lock held.
+	 */
+	if (dest_port == QRTR_PORT_CTRL)
+		return 0;
+
 	mutex_lock(&node->qrtr_tx_lock);
 	flow = xa_load(&node->qrtr_tx_flow, key);
 	if (!flow) {

base-commit: 08d0d57c8b4e3bb880f959d2ef94c67d4cce8a40
-- 
2.34.1

