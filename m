Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798543915;
	b=0lCHv5qJPGbUNoCLjU0ET9+cm99cUzU/zq1kLVyTU11WjG2vu/kehTyGT6strcOg5Nb2
	 ARpU/XWyXmw8cZwl7aNlN9EB8Qd6ZfV31Yqtn8k/BgKS3ICXzeZU2VZ6QKILrLZ0TxTDu
	 oLX8Yti1q3wz9mcDkDQ9EKEZAVs5x476uP2hqdG7qo/O+9+IlHEjPrIYzVURjEOTBmFuz
	 utw2eOOmS2wI7XHtgK0Tm033oGLXFYERB8btHvts7dzUKd86kUrlFafxgWmMCus9bKFx+
	 ImSc/IKn9pP3sfGS4zijLI1Z1c6kMnecq7eqnvU+AGCvuS2YJZbgmgXqK48rfBBtLxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798543915;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=UqMfNKl0bWen8qvnK58Vp7yKhEmGq2dTzX8u1hTZYTE=;
	b=cSs+EqfCGl35OkbVppiCWza2CEZmsvOOP+L6haOmuqOYBx3gOuk4zOxhheVsiAdswonl
	 5Qxy0tgFJaNPxxJxmxMdNxw6bhdZnLOlFD6v0aQR4xxfGNcc7csGJq/jHWi7w317Ol3zv
	 AXDToXOkoSm0D8gSoUQaHml5PCJLuEpLdLYYVEwleB4nOjckNpwDC8OkVEO17v62Y1Yp9
	 UXHf7nMZy0zrkrvuu+FXzyHxGBqE21SpJT30ImmFTK5+F8lMX1ohIcqw9dAeVyoWVMhAW
	 CsfnO2T0/mKE9LgKfgZVLXezn6WHWgEmGD7kIPvtMZk3HZ4G7ZMpO+B66V6ORpDRkvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="CTGrA/Pj";
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1F8F606A683;
	Tue, 29 Dec 2026 11:31:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1F8F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=CTGrA/Pj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Uq
	MfNKl0bWen8qvnK58Vp7yKhEmGq2dTzX8u1hTZYTE=; b=CTGrA/PjlVB7aaacI0
	mxdZpAY21PTYs5XtcpoW/5+pP8S3Qg+qjIXGNlW8vHW/nAgeWleq07fmdk5FCxGZ
	vYSULuxRSsG1RW90yhjQPHWD02hPFoifdr7KrmT/6ITbajZJgVC6OrHrwGy2Yel8
	/Rfd22KVcGEzUR/BzFtxciSOQ=
Received: from shaos.localdomain (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgDXlh0LmjNrSgsdNw--.40747S2;
	Tue, 29 Dec 2026 19:31:23 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: Manivannan Sadhasivam <mani@kernel.org>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH net] net: qrtr: bound transmit flow state per node
Date: Tue, 29 Dec 2026 11:31:20 +0000
Message-Id: <20261229113122.3637381-1-shawnq1@163.com>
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
X-CM-TRANSID:PSgvCgDXlh0LmjNrSgsdNw--.40747S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxuF43Xw15ZF1xXF47KrW5Awb_yoW5CFy7pF
	WUK3yYyr4DJrnxWay8t3W8Wryjqa18CrsxAFyxGw4FvFn7Z3ZIgFyDK3yqqFW3CrWxJ3yr
	Xw10gr1jy3WUC37anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jjlksUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC0A1RX2szmg3aUAAA3W

Code review found that qrtr_tx_wait() creates and retains a flow object
for each distinct destination node and port until node teardown. A local
sender can therefore grow the per-node xarray by sending to distinct ports.

Bound the number of tracked flows per node. Once the limit is reached, use
the existing confirm_rx fallback so packets to new destinations still pass
without allocating persistent state.

A QEMU test using the existing qrtr-tun device confirmed the issue. An
unprivileged sender (UID 1000) sent 10,000 one-byte datagrams to distinct
ports. The baseline kmalloc-32 active count rose from 1,020 to 10,980; with
this change it rose from 1,020 to 1,980. All sends completed, and a follow-up
send through an existing flow succeeded. No QRTR-specific kernel selftest is
present in this tree; the userspace reproducer was run on both kernels. The
test required no test-only kernel changes or error injection.

Reproduction material: https://gist.github.com/shaos26/9ce56059e65f261fa94da65a662a0030

Fixes: 5fdeb0d372ab ("net: qrtr: Implement outgoing flow control")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---

 net/qrtr/af_qrtr.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/net/qrtr/af_qrtr.c b/net/qrtr/af_qrtr.c
index 45cb8e8c36ca2..ce528c2e7b85a 100644
--- a/net/qrtr/af_qrtr.c
+++ b/net/qrtr/af_qrtr.c
@@ -121,6 +121,7 @@ static DEFINE_XARRAY_ALLOC(qrtr_ports);
  * @nid: node id
  * @qrtr_tx_flow: xarray of qrtr_tx_flow, keyed by node << 32 | port
  * @qrtr_tx_lock: lock for qrtr_tx_flow inserts
+ * @qrtr_tx_flow_count: number of entries in qrtr_tx_flow
  * @hello_sent: hello packet send successful
  * @hello_rcvd: remote has sent a hello packet
  * @rx_queue: receive queue
@@ -135,6 +136,7 @@ struct qrtr_node {
 
 	struct xarray qrtr_tx_flow;
 	struct mutex qrtr_tx_lock; /* for qrtr_tx_flow */
+	unsigned int qrtr_tx_flow_count;
 
 	bool hello_sent;
 	bool hello_rcvd;
@@ -158,6 +160,8 @@ struct qrtr_tx_flow {
 
 #define QRTR_TX_FLOW_HIGH	10
 #define QRTR_TX_FLOW_LOW	5
+/* Bound persistent state created for user-selected destination ports. */
+#define QRTR_TX_FLOW_MAX_ENTRIES	1024
 
 static int qrtr_local_enqueue(struct qrtr_node *node, struct sk_buff *skb,
 			      int type, struct sockaddr_qrtr *from,
@@ -277,6 +281,10 @@ static int qrtr_tx_wait(struct qrtr_node *node, int dest_node, int dest_port,
 
 	mutex_lock(&node->qrtr_tx_lock);
 	flow = xa_load(&node->qrtr_tx_flow, key);
+	if (!flow && node->qrtr_tx_flow_count >= QRTR_TX_FLOW_MAX_ENTRIES) {
+		mutex_unlock(&node->qrtr_tx_lock);
+		return 1;
+	}
 	if (!flow) {
 		flow = kzalloc_obj(*flow);
 		if (flow) {
@@ -285,12 +293,14 @@ static int qrtr_tx_wait(struct qrtr_node *node, int dest_node, int dest_port,
 					    GFP_KERNEL))) {
 				kfree(flow);
 				flow = NULL;
+			} else {
+				node->qrtr_tx_flow_count++;
 			}
 		}
 	}
 	mutex_unlock(&node->qrtr_tx_lock);
 
-	/* Set confirm_rx if we where unable to find and allocate a flow */
+	/* Set confirm_rx if flow allocation failed or the table is full. */
 	if (!flow)
 		return 1;
 

