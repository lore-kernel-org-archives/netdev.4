Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999120;
	b=e1WeqsH0OLoDP9ApY3IVBYjs87Z9kE0ittNgb8GGj8pXS9ObCHvtJgrUtpsMnBwlBTxN
	 aFiZpTMs6H5ur3KRWWfV5BWntH4PtXFVTChd6K3eo23oCo7TkIuCEdz+iyD4RPTH66fGI
	 AWULmEsQlJW2YjKOX46BEEkw8GzywH+CdkKV1xH6+/eiKp7AeT2Opo5sUuIouEpodRWk+
	 pD73aRi5+4pzxYlbdn77SK1m1GOeNec4y8E1zAzEaTDHG+YKCRTGTR7Vt2PvNB3eGi+Of
	 uGOwwwONVzLMyetxSsyAnyxX1fnZOiedWTaSNhRQW8bOGv94p21khxSylRw/PRRFDDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xKuCveXrwjaRWCJ18K9wiBtracEx1Sp6JQupwqKAPP0=;
	b=iIuxnjwLv0nAUJ7aj5mLKJ/kjicQinCXI3d6/i0gmjpCEgyf5/cqaX2St2rIf1vBZP30
	 s82Oyn3rcNwaYR2JjKyrKBuK/uSNfpCF3Yw1H5qHCcevTrPGeWGIrzQ01A+JObZkqQJPu
	 5/OBriTqoxeZ0snMZOPuOUqLRjod9W5yLytm7CKZudLQbFuAHo5sq1xA/T6D6q0kSIQnA
	 5o6OTyzyez7MrWVVIWonGRBOxJT0gRmuMTXNUXXKCvHWIuxacYcQxtvY3/Xo1rjT4D6a3
	 STRiGK9Y82+fQ9pMMAKXrLY3GxWsC8cd2o2YbUq4NoXWv9THDSQ1Yguq5usMf76uxOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="nGwhBA9/";
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3EC8606A32D
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 14:25:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3EC8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=nGwhBA9/
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-9495d543b91so62717385a.0
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 06:25:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796999118; x=1797603918; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xKuCveXrwjaRWCJ18K9wiBtracEx1Sp6JQupwqKAPP0=;
        b=nGwhBA9/zd00D00UwbWQlmV6sIjiYntlLafNUaYJprvBLmyRvuv+UIJpSltESx5Jwn
         98b9uJ2VPKVpZvD7i8+5sDWOWC+htJeXhNtkUHh6Pe++fMLeYbROqYPI4OuMMSKOzTRz
         S8ps6m0scbASH8etWN2N9uofprb+KqCaS8nDnJDLseglesBpGRsacbPR6JDXTmyZrE/S
         WHl/vgqeEvVjxUBW0QxL4baftViHczgQq6eeJlKwSt+U1bjuLekwXLX+Gruem1+Vg6hu
         A8ybhbSM+oiQ+5ZqaR07q0PeoU3H9DY6Y8W3j2c8YZxkOTVcUmACCpQ8lq3V8fKtsKLm
         KXrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999118; x=1797603918;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xKuCveXrwjaRWCJ18K9wiBtracEx1Sp6JQupwqKAPP0=;
        b=gLzl4dVmbaEark/qREV+Bc1aSdiQGETSROhK3RKNuX0t7A0vrLfHpEKDRKbbeCxzgX
         XEm2nAbCCQ4Q++Osbt5+WKe08wHXjqZK9+kBDv0UaqQnGsPz6aRKB42e6g2c7oubtU+J
         fxI1mDKNnqxYdV6mQF2sXvaTg2ysR+gdw2LlleeXPBB6pVUKMd6y3J6CHqeFuut6t8zy
         65VmPZ7bsJnmuWAdiPP6dstdp/U2b/gHSHXyo/OPxyLgZc+ku+g1B/OP9l1gX2BdnIKF
         6rwvi+axx7Ozijz80BVrvewpH8w554KWJUQNz3Np9CEtikIHCw31sBJ5I1Hc1XlerDz0
         KyOA==
X-Forwarded-Encrypted: i=1; AL+hErGqAJeYKkPJI3jBVz5XBiZaDYINhKZsYCq14U2eO1/rUAvFfLuzfMG1KCRgWIloy0h0DBxXFUY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9cO1wtY7bElau99WVho5Dq35HZkW2xHMxAAMgKQIp3jnHd0QtG
	vk5sK327Hx+VlGEB5y+VyHpRA/KePBxScrHxeAUYBnTCdRY+iW388YTlVw1HTTzVEWo=
X-Gm-Gg: AZFdTZcpujNVhxDB1De864tFhHZwDhuqWXXCvWsEYXhrsSbVAIlT8rCJPiy27e8OxDQ
	j3LH0OVJFWtQqRdX/vaLUb7+CtKJlknuNptzq/2sWthSQbFJJKEAPTblcLaEX2RTMbbWNl3tlQN
	pNQYGdtABx9P+2GBT7ZiDu70KQWbDTYX+Bpk9aYSdKVwtXoUPT0jMu5xvspgD9/0sQrO01/+F7H
	H5++qFmscSld9syWY/ARgZ9jlrj/zgqxpfkxeEgyGO6hdvoOBrAbrEfrDidZG38xZVDNx0l8Trt
	nbNtnQDMarndLrneMi266YvnGf7Z1Odc2NgUanP+KrcS5ZW71lrxKA1nTOk0PaRSmM298Xm0+3k
	pvVHE5/wsb+zed6yq6wRMDCHtZ9HlygllRCdGKODcNUFx036qS7Zo+I5RbylI9xspBP1v5o51mb
	hMoM4atshFo6HJqH9ikgiWKOBmRNldsdF5g7lc1F19pfEXFixka0t0+ijf7Q4BqnaCeODiM2GGo
	fAtJz2YEV8SPQ9aJH/yvHYd+3clkeq7x0y4syCYF/9w5uKV24VuFJ9vwNSieRcdF5x645862Gfc
	ks06blpxZvlm3quDBFduQghAJSyCa8vQ/J46sK5K3P1Juo04GEIwH88wM7vXTmSj5PBzpZA0edB
	nMLj2id4Wa6nez88mVA==
X-Received: by 2002:a05:620a:390a:b0:949:3066:5563 with SMTP id af79cd13be357-94ae6f6ce7cmr450571485a.74.1796999117904;
        Fri, 11 Dec 2026 06:25:17 -0800 (PST)
Received: from localhost.localdomain ([2600:4041:5c28:200:c579:420e:c171:2146])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4c01c7bsm246017585a.23.2026.12.11.06.25.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 06:25:17 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] vhost: limit indirect descriptors walked per chain
Date: Fri, 11 Dec 2026 09:25:16 -0500
Message-ID: <20261211142516.94046-1-bugs@stellman-greene.com>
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

vhost_get_vq_desc_n() follows NEXT on a descriptor that also has
VRING_DESC_F_INDIRECT set, and get_indirect() applies its 65536-entry
limit to each table separately. A guest can chain up to vq->num
indirect tables in one request and make the worker walk all of them.

Count the indirect descriptors walked for the whole chain and fail the
request with -E2BIG above 65536. A chain that walks more than 65536
indirect descriptors in total is now rejected; VIRTIO 1.3 2.7.5.3.1
forbids setting INDIRECT and NEXT together, so a conforming chain has
one table.

The issue was found by Claude Opus 5.5 and Claude Sonnet 5.5 running
Quality Playbook, an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
OpenAI GPT-6 (Codex) and Claude Sonnet 5.5; both were reviewed by me.

Fixes: 3a4d5c94e959 ("vhost_net: a kernel-level virtio server")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on mainline b3b75d4f18c4 in arm64 QEMU/HVF with KASAN and
preempt=none: before the patch, a request chaining 256 tables on a
256-entry ring took 0.376 s and one chaining 1024 tables on a
1024-entry ring took 1.484 s; with the patch the request was rejected.

A reproducer is available on request.

 drivers/vhost/vhost.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/vhost/vhost.c b/drivers/vhost/vhost.c
index 241a2e2a6e24..c71f20e6c607 100644
--- a/drivers/vhost/vhost.c
+++ b/drivers/vhost/vhost.c
@@ -2829,7 +2829,7 @@ static int get_indirect(struct vhost_virtqueue *vq,
 			struct iovec iov[], unsigned int iov_size,
 			unsigned int *out_num, unsigned int *in_num,
 			struct vhost_log *log, unsigned int *log_num,
-			struct vring_desc *indirect)
+			struct vring_desc *indirect, unsigned int *indirect_total)
 {
 	struct vring_desc desc;
 	unsigned int i = 0, count, found = 0;
@@ -2871,6 +2871,10 @@ static int get_indirect(struct vhost_virtqueue *vq,
 			       i, count);
 			return -EINVAL;
 		}
+		if (unlikely(++*indirect_total > USHRT_MAX + 1)) {
+			vq_err(vq, "Too many indirect descriptors in one chain\n");
+			return -E2BIG;
+		}
 		if (unlikely(!copy_from_iter_full(&desc, sizeof(desc), &from))) {
 			vq_err(vq, "Failed indirect descriptor: idx %d, %zx\n",
 			       i, (size_t)vhost64_to_cpu(vq, indirect->addr) + i * sizeof desc);
@@ -2949,7 +2953,7 @@ int vhost_get_vq_desc_n(struct vhost_virtqueue *vq,
 {
 	bool in_order = vhost_has_feature(vq, VIRTIO_F_IN_ORDER);
 	struct vring_desc desc;
-	unsigned int i, head, found = 0;
+	unsigned int i, head, found = 0, indirect_total = 0;
 	u16 last_avail_idx = vq->last_avail_idx;
 	__virtio16 ring_head;
 	int ret, access, c = 0;
@@ -3013,7 +3017,7 @@ int vhost_get_vq_desc_n(struct vhost_virtqueue *vq,
 		if (desc.flags & cpu_to_vhost16(vq, VRING_DESC_F_INDIRECT)) {
 			ret = get_indirect(vq, iov, iov_size,
 					   out_num, in_num,
-					   log, log_num, &desc);
+					   log, log_num, &desc, &indirect_total);
 			if (unlikely(ret < 0)) {
 				if (ret != -EAGAIN)
 					vq_err(vq, "Failure detected "
-- 
2.53.0

