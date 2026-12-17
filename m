Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546228;
	b=pvOeZyeATrx/FZBS7pW/r+/g+33mTRmUQ6axFj9VFcdTIwmkH1MBWWUbt7ywIRZpXKmE
	 YaglFTEmVKMHumSkz7VpebSO+5vmuxYQAfz1nj1+A8TWb4/t2kAbKi1pjqVkn8P907n+A
	 V6/WUqjBdWq59u4bniRKcrpxHM7polaaMen5TLgzy8L/q1ErvCNfokpI7q+leHx+dhiMz
	 jjfaGi94KnAklMVTfChrUy8gMueBwnG26xtYHgVQKlnpjJUOhQlw5aIIZO+lNIIaNaonL
	 kuAOCR/oLb3uqeo9zoMWTRsUTHjbfY3j/MDCyjX4nl1QnU4r85lzHZsCqcoQhQEBVAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=ehDO1rKY8RsTjMvvEz/dyoGn5yp8A60M/xH82IxdZGY=;
	b=vYwtNxksP/2hhA79zGd7qLrXJt+7zH2mfhXXhKsxlGlYnyEgKbvBtY0q2IDiNwaO/FJQ
	 DoWH2rvI2I8tTht3gheOv3em/DwmEauxc2Hx944VMuWoTPHMkFM3X9GyKxs3Z6EvX9zyY
	 4ceOp7BAUX31qFmjoXp63OMkodgglPF32aryma/o1Cw7UJlAO49X0bil3pIpVu9H/3eM2
	 bQLgeXh+oEtKqpatbKTE7DfwHjj/F2Iq4NxhlAihI328S7mUQyVv7W934CwQpIDNZnCQ/
	 0/oMh/uEo+QmZ9pxETJE+TDJkZUfdHAEsPRHqUzuTodsrSk4Boa53yBDPcOzeKEUKrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--hramamurthy.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="WRkGp+/S";
	arc=none smtp.remote-ip=209.85.214.199
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 122C2606A68A
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 22:23:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 122C2606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--hramamurthy.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WRkGp+/S
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f3fd180b58so18599785ad.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 14:23:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797546227; x=1798151027; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ehDO1rKY8RsTjMvvEz/dyoGn5yp8A60M/xH82IxdZGY=;
        b=WRkGp+/SKAbI9LVgrOvfwTY/dMwvgeckpAXJfq9s+5Qp7b62ymZ+lsYW7Fhc4WYpz+
         kOGVGnoWCPQxPYt5/IBUbp4S8YCZLFIQelg4wTqf1Wm2nusvZ57DhmBmiI/Kbfi3Y1MW
         F2hsTLLZQG3DKRUne4Qi+tzIJ9/vPB1OqGCBQ5EHPJMz9MfHwLaU4l14UjIQExdzFYd0
         KjNiUTGZOzuP5+I8sZ0ghTh31kiHXqVbmWT5VT/OOSDcTidFDPkNZhDaakNtS2PO6iXS
         WNqrnlTB+F4B1d+kL9rLEbTSq9ifqMdHu0EAHG8RtypydHvtXjfbvV4YOZbNWvi+t7Np
         1uNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546227; x=1798151027;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ehDO1rKY8RsTjMvvEz/dyoGn5yp8A60M/xH82IxdZGY=;
        b=iMEgNWzpZZt+21PjvaHz+4EAjH/UcqcWFGig5kUXnpY/s3mSd4RUCSWQPyY9KDm7V9
         u0Y1iGmwCPO8USf1VTzDhurV2dWdRR2V1uvefKJlPsBrPEyy3Eldu5zWTA/9AuAjYJ3k
         UH1W+GAK57WETz/UelsjvEaypDOGxK+QqQTcGTon2NBQeJwXraN+dZW9ks0WPPdIcxIC
         2JoaDafJUnHZ3KpVzOaNr/UaWFoRU3O8qYAj/88ZbEMOzgZx1cKDxkwr5PDs8n5j7Q+G
         XIqCSoq9mcV3m/LDsoTpVVLACcrHKhbJcewYK1x0fZpP52PtB39Yfmqze3kQ4XyWhqLN
         4Jjw==
X-Gm-Message-State: AB4q+uHiUKTtbToLnvYFsoxH+FU/AglHnlC9wF9mHXD2Io08aGS4BajT
	pHM8C6K9UBGUylpYNdkpVZ5F9c+wY7+x1j6Si9GgxWPQThrEmOoQzi894yeGYCOvGcUwJysZVvv
	ZUAmpZkN9Zu96xP64lrpiQKryhC64DsfeL4tlFX1Qgj6iPWFfQP+ETP5cd0BjtmzF068+a71+wb
	gnTnJml7hOBeanlPtQSPFuq2nAMdPX/fheGfd4giaxvDbvNytO863JxBfSh0SjJaM=
X-Received: from plot15.prod.google.com ([2002:a17:902:8c8f:b0:2f4:a76e:6521])
 (user=hramamurthy job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:f791:b0:2df:991b:4368 with SMTP id d9443c01a7336-2f54902677emr31194185ad.53.1797546227111;
 Thu, 17 Dec 2026 14:23:47 -0800 (PST)
Date: Thu, 17 Dec 2026 22:23:35 +0000
In-Reply-To: <20261217222336.3587200-1-hramamurthy@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217222336.3587200-1-hramamurthy@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217222336.3587200-6-hramamurthy@google.com>
Subject: [PATCH net-next 5/6] gve: add the send routines for mailbox messages
From: Harshitha Ramamurthy <hramamurthy@google.com>
To: netdev@vger.kernel.org
Cc: joshwash@google.com, hramamurthy@google.com, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	ziweixiao@google.com, willemb@google.com, jordanrhee@google.com, 
	przemyslaw.kitszel@intel.com, maolson@google.com, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Add support to send a message to the device over the
mailbox and wait for its response using the completion
API.

In preparation, create a message pool sized such that a few
buffers are always reserved to receive async messages.
Each request is sent by the caller through gve_mbx_send_msg_wait()
and the caller passes a buffer for the response payload.
Each request takes a slot in this message pool which holds
messages that have been sent and are waiting for a response.
The slot index and a per-request salt are packed into the
16-bit cookie field of the TX descriptor which the device
echoes back in the response. This allows for the driver to
associate the responses with the sent messages.

Since responses can arrive in any order, the salt and opcode
are also checked so that a late response for a request that
has already timed out is dropped. gve_mbx_process_resp_completion()
completes messages waiting for a response and copies the
payload into it under the message pool lock.

Reviewed-by: Willem de Bruijn <willemb@google.com>
Reviewed-by: Jordan Rhee <jordanrhee@google.com>
Signed-off-by: Harshitha Ramamurthy <hramamurthy@google.com>
---
 drivers/net/ethernet/google/gve/gve_mailbox.c | 273 +++++++++++++++++-
 drivers/net/ethernet/google/gve/gve_mailbox.h |  47 +++
 2 files changed, 319 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/google/gve/gve_mailbox.c b/drivers/net/ethernet/google/gve/gve_mailbox.c
index 81ec909e0750..4992dda93b26 100644
--- a/drivers/net/ethernet/google/gve/gve_mailbox.c
+++ b/drivers/net/ethernet/google/gve/gve_mailbox.c
@@ -43,6 +43,217 @@ static void gve_mbx_prep_rx_desc(struct gve_mailbox *mailbox, u16 idx)
 	desc->addr_low = cpu_to_le32(lower_32_bits(pa));
 }
 
+static int gve_mbx_alloc_msg_idx(struct gve_mailbox *mailbox, u16 *idx)
+{
+	struct gve_mbx_msg_pool *mbx_msg_pool = &mailbox->msg_pool;
+	unsigned long bit;
+
+	lockdep_assert_held(&mailbox->lock);
+
+	bit = find_first_zero_bit(mbx_msg_pool->map,
+				  GVE_MBX_MSG_POOL_SIZE);
+	if (bit >= GVE_MBX_MSG_POOL_SIZE)
+		return -EBUSY;
+
+	set_bit(bit, mbx_msg_pool->map);
+	*idx = bit;
+	return 0;
+}
+
+static bool gve_mbx_reset_detected(struct gve_mailbox *mailbox)
+{
+	u32 len = ioread32(&mailbox->mbx_rx.reg->queue_len);
+
+	return len == U32_MAX || !(len & GVE_PF_MBX_RX_LEN_M);
+}
+
+static void gve_mbx_clean_send_queue(struct gve_mailbox *mailbox)
+{
+	struct gve_mbx_queue *mbx_tx = &mailbox->mbx_tx;
+	u16 ntc = mbx_tx->next_to_clean;
+
+	/* Only descriptors between next_to_clean and next_to_use are posted */
+	while (ntc != mbx_tx->next_to_use) {
+		struct gve_mbx_desc *desc = gve_mbx_get_desc(mbx_tx, ntc);
+
+		/* check if desc is marked as done */
+		if (!(le16_to_cpu(READ_ONCE(desc->flags)) & GVE_MBX_FLAG_DD))
+			break;
+
+		memset(desc, 0, sizeof(*desc));
+
+		ntc++;
+		if (ntc == mbx_tx->ring_size)
+			ntc = 0;
+	}
+
+	mbx_tx->next_to_clean = ntc;
+}
+
+static int gve_mbx_send_msg(struct gve_mailbox *mailbox, u32 opcode,
+			    u16 msg_size, const void *msg, u16 cookie)
+{
+	struct gve_mbx_queue *mbx_tx = &mailbox->mbx_tx;
+	struct gve_mbx_desc *send_desc;
+	struct gve_dma_mem *send_msg;
+	struct gve_priv *priv;
+
+	lockdep_assert_held(&mailbox->lock);
+
+	if (gve_mbx_reset_detected(mailbox)) {
+		dev_err_ratelimited(&mailbox->pdev->dev,
+				    "Mailbox reset detected, cannot send mbx msg\n");
+		priv = READ_ONCE(mailbox->priv);
+		if (priv && !gve_get_reset_in_progress(priv))
+			gve_schedule_reset(priv);
+		return -EIO;
+	}
+
+	/* reclaim TX mbx descriptors */
+	gve_mbx_clean_send_queue(mailbox);
+
+	if (((mbx_tx->next_to_use + 1) % mbx_tx->ring_size) ==
+	     mbx_tx->next_to_clean)
+		return -EBUSY;
+
+	send_desc = gve_mbx_get_desc(mbx_tx, mbx_tx->next_to_use);
+	send_msg = &mailbox->tx_bufs[mbx_tx->next_to_use];
+
+	send_desc->destination = cpu_to_le16(GVE_MBX_CONTROL_PLANE);
+	send_desc->pfid_vfid = 0;
+	send_desc->buf_len = cpu_to_le16(msg_size);
+	send_desc->cmd_opcode = cpu_to_le32(opcode);
+	send_desc->cmd_cookie = cpu_to_le16(cookie);
+	send_desc->addr_high = cpu_to_le32(upper_32_bits(send_msg->pa));
+	send_desc->addr_low = cpu_to_le32(lower_32_bits(send_msg->pa));
+	send_desc->flags = cpu_to_le16(GVE_MBX_FLAG_BUF | GVE_MBX_FLAG_RD);
+
+	if (msg_size)
+		memcpy(send_msg->va, msg, msg_size);
+
+	mbx_tx->next_to_use++;
+	if (mbx_tx->next_to_use == mbx_tx->ring_size)
+		mbx_tx->next_to_use = 0;
+
+	dma_wmb();
+	iowrite32(mbx_tx->next_to_use, &mailbox->mbx_tx.reg->queue_tail);
+	return 0;
+}
+
+static int gve_mbx_status_to_errno(int status)
+{
+	switch (status) {
+	case GVE_MBX_STATUS_PASSED:
+		return 0;
+	case GVE_MBX_STATUS_ABORTED_ERROR:
+	case GVE_MBX_STATUS_CANCELLED_ERROR:
+	case GVE_MBX_STATUS_FAILED_PRECONDITION_ERROR:
+	case GVE_MBX_STATUS_UNAVAILABLE_ERROR:
+		return -EAGAIN;
+	case GVE_MBX_STATUS_INVALID_ARGUMENT_ERROR:
+	case GVE_MBX_STATUS_OUT_OF_RANGE_ERROR:
+		return -EINVAL;
+	case GVE_MBX_STATUS_ALREADY_EXISTS_ERROR:
+		return -EEXIST;
+	case GVE_MBX_STATUS_NOT_FOUND_ERROR:
+		return -ENOENT;
+	case GVE_MBX_STATUS_DEADLINE_EXCEEDED_ERROR:
+		return -ETIME;
+	case GVE_MBX_STATUS_PERMISSION_DENIED_ERROR:
+	case GVE_MBX_STATUS_UNAUTHENTICATED_ERROR:
+		return -EACCES;
+	case GVE_MBX_STATUS_RESOURCE_EXHAUSTED_ERROR:
+		return -ENOMEM;
+	case GVE_MBX_STATUS_UNIMPLEMENTED_ERROR:
+	case GVE_MBX_STATUS_UNSUPPORTED_ERROR:
+		return -EOPNOTSUPP;
+	default:
+		return -EIO;
+	}
+}
+
+/**
+ * gve_mbx_send_msg_wait - send a mailbox message and wait for the response
+ * @mailbox: mailbox to send the message on
+ * @opcode: message opcode
+ * @send_buf_size: size of @send_buf in bytes
+ * @send_buf: message payload, may be NULL if @send_buf_size is 0
+ * @recv_buf_size: size of @recv_buf in bytes
+ * @recv_buf: buffer for the response payload, may be NULL
+ * @resp_len: set to the number of bytes written to @recv_buf on success,
+ *	      which may be less than @recv_buf_size. Required if @recv_buf
+ *	      is not NULL.
+ *
+ * If the response is longer than @recv_buf_size, only the first
+ * @recv_buf_size bytes are copied.
+ *
+ * Must not be called while the mailbox is stopped. Callers are serialized
+ * against gve_mbx_stop() and gve_mbx_start() by the reset path.
+ *
+ * Return: 0 on success, negative errno on failure.
+ */
+int gve_mbx_send_msg_wait(struct gve_mailbox *mailbox, u32 opcode,
+			  u16 send_buf_size, const void *send_buf,
+			  u16 recv_buf_size, void *recv_buf, u16 *resp_len)
+{
+	struct gve_mbx_msg_pool *mbx_msg_pool = &mailbox->msg_pool;
+	struct gve_mbx_msg mbx_msg = {};
+	unsigned long timeout;
+	u16 idx;
+	int err;
+
+	if (send_buf_size > GVE_MBX_BUF_SIZE || (send_buf_size && !send_buf))
+		return -EINVAL;
+	if (recv_buf_size > GVE_MBX_BUF_SIZE || (recv_buf && !resp_len))
+		return -EINVAL;
+
+	init_completion(&mbx_msg.work);
+	mbx_msg.recv_buf = recv_buf;
+	mbx_msg.recv_buf_size = recv_buf_size;
+
+	spin_lock(&mailbox->lock);
+
+	err = gve_mbx_alloc_msg_idx(mailbox, &idx);
+	if (err)
+		goto err_unlock;
+
+	mbx_msg_pool->salt++;
+	mbx_msg.sw_cookie =
+		FIELD_PREP(GVE_MBX_COOKIE_SALT_M, mbx_msg_pool->salt) |
+		FIELD_PREP(GVE_MBX_COOKIE_INDEX_M, idx);
+
+	mbx_msg.opcode = opcode;
+	mbx_msg_pool->msgs[idx] = &mbx_msg;
+
+	err = gve_mbx_send_msg(mailbox, opcode, send_buf_size, send_buf,
+			       mbx_msg.sw_cookie);
+	if (err)
+		goto err_unmap_cookie;
+
+	spin_unlock(&mailbox->lock);
+
+	timeout = msecs_to_jiffies(GVE_MBX_MSG_TIMEOUT_MSEC);
+	if (!wait_for_completion_timeout(&mbx_msg.work, timeout)) {
+		err = -ETIMEDOUT;
+		goto err_lock_free_cookie;
+	}
+
+	err = gve_mbx_status_to_errno(mbx_msg.status);
+	if (!err && recv_buf)
+		*resp_len = mbx_msg.resp_len;
+
+err_lock_free_cookie:
+	spin_lock(&mailbox->lock);
+
+err_unmap_cookie:
+	clear_bit(idx, mbx_msg_pool->map);
+	mbx_msg_pool->msgs[idx] = NULL;
+
+err_unlock:
+	spin_unlock(&mailbox->lock);
+	return err;
+}
+
 static void gve_mbx_post_rx_bufs(struct gve_mailbox *mailbox)
 {
 	struct gve_mbx_queue *mbx_rx = &mailbox->mbx_rx;
@@ -85,6 +296,49 @@ static void gve_mbx_process_err_resp(struct gve_mailbox *mailbox,
 		gve_schedule_reset(priv);
 }
 
+static void gve_mbx_process_resp_completion(struct gve_mailbox *mailbox,
+					    struct gve_mbx_desc *recv_desc,
+					    const struct gve_dma_mem *rx_buf)
+{
+	struct gve_mbx_msg_pool *mbx_msg_pool = &mailbox->msg_pool;
+	u16 cookie, idx, retval, len;
+	struct gve_mbx_msg *mbx_msg;
+	u32 opcode;
+
+	retval = le16_to_cpu(recv_desc->cmd_retval);
+	cookie = le16_to_cpu(recv_desc->cmd_cookie);
+	opcode = le32_to_cpu(recv_desc->cmd_opcode);
+	len = le16_to_cpu(recv_desc->buf_len);
+
+	idx = FIELD_GET(GVE_MBX_COOKIE_INDEX_M, cookie);
+	if (idx >= GVE_MBX_MSG_POOL_SIZE) {
+		dev_err_ratelimited(&mailbox->pdev->dev,
+				    "Received invalid cookie = 0x%x\n", cookie);
+		return;
+	}
+
+	spin_lock(&mailbox->lock);
+	mbx_msg = mbx_msg_pool->msgs[idx];
+
+	if (mbx_msg && mbx_msg->sw_cookie == cookie &&
+	    mbx_msg->opcode == opcode) {
+		mbx_msg->status = retval;
+
+		if (retval == GVE_MBX_STATUS_PASSED && mbx_msg->recv_buf) {
+			mbx_msg->resp_len = min(len, mbx_msg->recv_buf_size);
+			memcpy(mbx_msg->recv_buf, rx_buf->va,
+			       mbx_msg->resp_len);
+		}
+
+		complete(&mbx_msg->work);
+	} else {
+		dev_err_ratelimited(&mailbox->pdev->dev,
+				    "Stale mailbox response cookie 0x%x opcode 0x%x\n",
+				    cookie, opcode);
+	}
+	spin_unlock(&mailbox->lock);
+}
+
 static void __maybe_unused gve_mbx_clean_rx_ring(struct gve_mailbox *mailbox)
 {
 	struct gve_mbx_queue *mbx_rx = &mailbox->mbx_rx;
@@ -96,6 +350,7 @@ static void __maybe_unused gve_mbx_clean_rx_ring(struct gve_mailbox *mailbox)
 	 */
 	while (ntc != mbx_rx->next_to_post) {
 		struct gve_mbx_desc *recv_desc;
+		struct gve_dma_mem *rx_buf;
 		u32 opcode;
 		u16 retval;
 
@@ -115,6 +370,9 @@ static void __maybe_unused gve_mbx_clean_rx_ring(struct gve_mailbox *mailbox)
 		if (retval != GVE_MBX_STATUS_PASSED)
 			gve_mbx_process_err_resp(mailbox, retval, opcode);
 
+		rx_buf = &mailbox->rx_bufs[ntc];
+		gve_mbx_process_resp_completion(mailbox, recv_desc, rx_buf);
+
 		ntc++;
 		if (ntc == mbx_rx->ring_size)
 			ntc = 0;
@@ -202,6 +460,8 @@ static void gve_mbx_free_rings(struct gve_mailbox *mailbox)
 {
 	gve_mbx_free_bufs(mailbox, mailbox->rx_bufs, mailbox->mbx_rx.ring_size);
 	mailbox->rx_bufs = NULL;
+	gve_mbx_free_bufs(mailbox, mailbox->tx_bufs, mailbox->mbx_tx.ring_size);
+	mailbox->tx_bufs = NULL;
 	gve_mbx_free_desc_ring(mailbox, &mailbox->mbx_rx);
 	gve_mbx_free_desc_ring(mailbox, &mailbox->mbx_tx);
 }
@@ -228,15 +488,25 @@ static int gve_mbx_alloc_rings(struct gve_mailbox *mailbox)
 	if (err)
 		goto free_mbx_tx_desc_ring;
 
+	mailbox->tx_bufs = gve_mbx_alloc_bufs(mailbox,
+					      mailbox->mbx_tx.ring_size);
+	if (!mailbox->tx_bufs) {
+		err = -ENOMEM;
+		goto free_mbx_rx_desc_ring;
+	}
+
 	mailbox->rx_bufs = gve_mbx_alloc_bufs(mailbox,
 					      mailbox->mbx_rx.ring_size);
 	if (!mailbox->rx_bufs) {
 		err = -ENOMEM;
-		goto free_mbx_rx_desc_ring;
+		goto free_mbx_tx_bufs;
 	}
 
 	return 0;
 
+free_mbx_tx_bufs:
+	gve_mbx_free_bufs(mailbox, mailbox->tx_bufs, mailbox->mbx_tx.ring_size);
+	mailbox->tx_bufs = NULL;
 free_mbx_rx_desc_ring:
 	gve_mbx_free_desc_ring(mailbox, &mailbox->mbx_rx);
 free_mbx_tx_desc_ring:
@@ -321,6 +591,7 @@ int gve_mbx_init(struct gve_mailbox *mailbox, struct pci_dev *pdev,
 
 	mailbox->pdev = pdev;
 	mailbox->reg_bar0 = reg_bar0;
+	spin_lock_init(&mailbox->lock);
 
 	mailbox->buf_pool = dma_pool_create("gve_mbx", &pdev->dev,
 					    GVE_MBX_BUF_SIZE, GVE_MBX_BUF_SIZE,
diff --git a/drivers/net/ethernet/google/gve/gve_mailbox.h b/drivers/net/ethernet/google/gve/gve_mailbox.h
index 9f48496d13dd..ebd669201c6a 100644
--- a/drivers/net/ethernet/google/gve/gve_mailbox.h
+++ b/drivers/net/ethernet/google/gve/gve_mailbox.h
@@ -26,6 +26,20 @@
 
 /* No. of descriptors in the MBX queue, max the HW supports is 1023 */
 #define GVE_MBX_RING_SIZE		64
+
+/* The device can own at most ring_size - 1 RX buffers; the spec requires
+ * 16 of them to be kept for async events.
+ */
+#define GVE_MBX_EVENT_RX_RESERVE	16
+#define GVE_MBX_MSG_POOL_SIZE \
+	(GVE_MBX_RING_SIZE - 1 - GVE_MBX_EVENT_RX_RESERVE)
+
+/* cmd_cookie = salt (bits 15:6) | msg pool index (bits 5:0) */
+#define GVE_MBX_COOKIE_INDEX_BITS	6
+#define GVE_MBX_COOKIE_INDEX_M		GENMASK(GVE_MBX_COOKIE_INDEX_BITS - 1, 0)
+#define GVE_MBX_COOKIE_SALT_M		GENMASK(15, GVE_MBX_COOKIE_INDEX_BITS)
+static_assert(BIT(GVE_MBX_COOKIE_INDEX_BITS) >= GVE_MBX_MSG_POOL_SIZE);
+
 #define GVE_MBX_BUF_SIZE		4096
 #define GVE_MBX_CONTROL_PLANE		0x0801
 
@@ -39,6 +53,8 @@
 #define GVE_MBX_FLAG_RD			BIT(GVE_MBX_FLAG_RD_S)
 #define GVE_MBX_FLAG_BUF		BIT(GVE_MBX_FLAG_BUF_S)
 
+#define GVE_MBX_MSG_TIMEOUT_MSEC	60000
+
 struct gve_mailbox;
 
 struct gve_dma_mem {
@@ -90,6 +106,30 @@ struct gve_mbx_queue {
 	u16 next_to_post;
 };
 
+/* Requests sent to the device that are waiting for a response. Each one
+ * holds a slot until it completes or times out. The slot index and salt
+ * form the cookie the device echoes back, so responses can arrive in any
+ * order. The pool size caps the number of requests in flight. Slots are
+ * released only by their owner, so the pool is not reset when the mailbox
+ * is restarted: a request outstanding across a device reset times out and
+ * frees its own slot.
+ */
+struct gve_mbx_msg_pool {
+	u16 salt;
+	DECLARE_BITMAP(map, GVE_MBX_MSG_POOL_SIZE);
+	struct gve_mbx_msg *msgs[GVE_MBX_MSG_POOL_SIZE];
+};
+
+struct gve_mbx_msg {
+	struct completion work;
+	void *recv_buf; /* caller's response buffer, may be NULL */
+	u32 opcode;
+	int status;
+	u16 sw_cookie;
+	u16 recv_buf_size;
+	u16 resp_len;
+};
+
 /* MBX queue descriptor format */
 struct gve_mbx_desc {
 	__le16 flags;			/* DD bit, extra payload etc */
@@ -121,6 +161,10 @@ struct gve_mailbox {
 	struct gve_mbx_queue mbx_tx;
 	struct dma_pool *buf_pool;
 	struct gve_dma_mem *rx_bufs;
+	struct gve_dma_mem *tx_bufs;
+	/* Protects msg_pool and serializes senders on mbx_tx */
+	spinlock_t lock;
+	struct gve_mbx_msg_pool msg_pool;
 };
 
 static_assert(sizeof(struct gve_mbx_desc) == 32);
@@ -130,4 +174,7 @@ int gve_mbx_init(struct gve_mailbox *mailbox, struct pci_dev *pdev,
 void gve_mbx_teardown(struct gve_mailbox *mailbox);
 int gve_mbx_stop(struct gve_mailbox *mailbox);
 int gve_mbx_start(struct gve_mailbox *mailbox);
+int gve_mbx_send_msg_wait(struct gve_mailbox *mailbox, u32 opcode,
+			  u16 send_buf_size, const void *send_buf,
+			  u16 recv_buf_size, void *recv_buf, u16 *resp_len);
 #endif /* _GVE_MAILBOX_H */
-- 
2.98.0.rc1.299.g237ac43ce3-goog

