Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798291317;
	b=jR15tud7voPplUdBmtjRTmg03r2x+BxBBr50EMpnPxyUjpby+IE9er++TyPgsG9CU9yD
	 Is4tcAVUXU55WqqqQ3GELMjCs7ggUqPI1aIkwkpPFEqTkavwKuhCn5zHVsKCdIoEF3XNn
	 HYvZ7y1awJ5kexvQtHlMHS96QcywwN6AlS+tB/uOO0GKh9I3BJCTsC/U6sxb6hc5aE6G9
	 PadLrE/maVqtcjZ2x3RbIjiKQH+eq41qzSuHawuNBwMswKL04C9A8pTjIj7qGkITcXhv0
	 nk3Jx/Ix2U9EfCqIxI3g5ND4HU3VgffRmaL+LiWNKBJ5sv1Ne/+YI4urP12JY+xl0rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798291317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KJTPWMjA+i8AnfUmnrgT97qYw05p0dKfj9eh7q58DxE=;
	b=ZyxKfF/k1Cy/CgPdxIhuyowGaNoS4NNaB6e92fv0tbo8Kmlg+ApukP0JN8k56RLR2vgI
	 3avqN6+tW0sMs9U9X2B+bO3Vwi0UXVRFtpvttQRYfgVuQtlT8m955Re1IqfBGiD3LwuSq
	 yErDMg/5BD6XD5rc8yuAMV6InMf6nv8eUM7nY6WJx9R+GCHbVCaNVsYMaCGJ94rPDz7HA
	 yDfYzyJcFPfDtDZXLu/TFW4/Z/6zx9/Nq/wGl1I4IqRe4+012PFYC0Gcjtsc5GuHpojjq
	 qoSjRF3Sl1GDkZtx+J4GAXvyQjM0ATkcanCjmHunFW0f45XAxEkIdwO/life1vYvE0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sebastiandrazsky.com;
	spf=pass smtp.mailfrom=sebastiandrazsky.com;
	dkim=pass header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=FSw29eEl;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46684606A31A
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 13:21:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46684606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=FSw29eEl
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so27154155e9.3
        for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 05:21:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sebastiandrazsky.com; s=google; t=1798291316; x=1798896116; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KJTPWMjA+i8AnfUmnrgT97qYw05p0dKfj9eh7q58DxE=;
        b=FSw29eElwdB5jZfxOqhKpqSqwCbc9huqMBxge71hTl3DFODaNcQJ0lqWnN5JWTV78g
         Tny6oj5LGCVTNi6/TTu8J9oQzHwB8+88G+w+0AK2IEuQeaLcXNJ4r4pJOHLTusU6fVxS
         BWct5c+rHTf0fyga3hXCss5MjwtLoU15zwl3QfX1K36Tzo5H5yR6qD/LBpecmungz/vl
         92ZLnFWuOtC9hV9Fn9XCa/ARZbPZKqp45BEKcCdchEH3J/ZlmM3m/07ZSh2MefsvhlFg
         nh8w3Mpp+2hPqcBIJvV2p3xqk8Z3guhFhCzs7J6EJAUdzJSNNNNvQgvbZtCDZoLSydzO
         JefA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798291316; x=1798896116;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KJTPWMjA+i8AnfUmnrgT97qYw05p0dKfj9eh7q58DxE=;
        b=OfPUWRdU9QSthUW2dfX7r5xf2XWMXcXHwosqHCwXfcdPyEOdazXWov4VSUkGr55MZg
         sgnxLHND8cLWZBudIufkQadVrjGLDOXqFIzgQIYlu6BVsnLH9xv/hAT3HpdJ3A3I1ByD
         j9SS2QcaKA9Ybor6dq+L3zGbVYwmV4PH2DgET/rPTBE0/x+p7uvWnGMnOHOzJnbTCOzU
         wnEdGc/yJ9S7t0kiPxWfCryr36BW4DA8uQb4lMPPBvKocZd7mnF1ey4hVRqImlrR+uB/
         +9sdA6iQBmXg6MpF25Qek1I3nOhR+csd65YTZlEDEIEY+xPRNLNa9DIm7yLAiEj6XSPz
         gdpg==
X-Forwarded-Encrypted: i=1; AL+hErGiCsvwgTU9CaHodb7aI7VChKN01afAV+UT0yDyxbSYdfBIEMD2IeSYvLYZyf+Zu9BIg9kepQ4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwX8AOEp5aoI/S92Qe+P3TPLtMThh3P9ZSJ9drqla9NndMJ5L2
	pPM4EuibkhQS3fDL9yOK9mL6RS79TC331RvEayrTA3vt6ygg3fTPbhYI4iHO5597im3P
X-Gm-Gg: AZFdTZdC0ujrOsplAusuNeRZD5YsKQ/JEDBpuE51ysct6DcP5Damp/PXsGZYYnIdLa/
	SFphDugA7B+RopGJDb+f9B1DQqe2e/0XvyQEYhlxrxIzyzeoSfDXQ/agYDy4qGQwEqcgHMp8sW+
	92OmURw9rv4tRgnVw6qYp0eGwQENz9P9+k46NAze7T/ZDPCTL1O6BKKRclPw+IWkP6wJ5TPAIRa
	ahLI+3huQc5eJr2C7R38tN7HYTK9ezqnENq3rQXzDGiMhsDw3aQADT3rlDheCdSuNRyTg2mNmNm
	kru14m3wT2MIIJodygIQDjTEHTZEaD5OXl3gksKhV6wSDAlmJg0xGj4z2Wzx8yOPEekfYdCNBRv
	G7NFLp3XsUKcxzcAco6VHonGJwk1DBve9CPllJdK0K6m0RZOtDLFz6GZRqEXJN2uOB0HPg2BdqP
	sEkVsqXw8HwBNJgEk/Rvx54d/wV38k4QB6iFgnm++uosHhwrLVM2pa1BSQi3NZdxOtf7za0ApM0
	Sp959EpQh21/hGnwezOaOxEaaKrvqk8CbI5/J+JSZqwbK80tu68ioEqpV4tJcyAIpi9zX9b7Q6c
	bvUJt6/OTQZMorOCYMsZpKbXZWnHai/c918ZX8BPgCqTHp6hQWPXplf8hYniLtgBDF0OzDq7vOR
	0ucyw7EkCM1f9v0EIVLV6AHPtdLmC+FJb9nadY/uZwhe0ZYPpZ5im2Nd3IlXoDgmlpR+fLI1Csb
	1ehMEOJHWGsq93rVp8yQhT73j5jxI3nSH9wAGKaQwXX1rZJ54kqZSkCRjhm88swyTSZ0pkFds2J
	UPFSHPQfePcjF4ght2Myp5E2ga0OOkeeWvBXGQ3D5E9NqVb
X-Received: by 2002:a05:600c:8b74:b0:4bd:be32:98a2 with SMTP id 5b1f17b1804b1-4bdcf8924f0mr230687975e9.11.1798291315739;
        Sat, 26 Dec 2026 05:21:55 -0800 (PST)
Received: from localhost.localdomain (h082218055176.host.wavenet.at. [82.218.55.176])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aee05fsm399397625e9.4.2026.12.26.05.21.52
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 05:21:54 -0800 (PST)
From: Sebastian Drazsky <sebastian@sebastiandrazsky.com>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	Sebastian Drazsky <sebastian@sebastiandrazsky.com>,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH bpf-next v2 10/15] bpf: Keep the length of a packet between 0 and 2^29 - 1 bytes
Date: Sat, 26 Dec 2026 14:21:21 +0100
Message-ID: <20261226132126.95296-11-sebastian@sebastiandrazsky.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261226132126.95296-1-sebastian@sebastiandrazsky.com>
References: <20261226132126.95296-1-sebastian@sebastiandrazsky.com>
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

The verifier will rely on 0 <= data_end - data <= MAX_PKT_LEN = 2^29 - 1
for all programs. Two places do not keep to it.

__skb_flow_dissect() subtracts the tag of a DSA switch from the length of
the linear part, if the device is the conduit of the switch. The linear
part can be shorter than the tag. With 14 linear bytes before
eth_type_trans() and an EDSA tag, a flow dissector program gets
data_end = data - 8. That is harmless today, because each check against
data_end fails then. But a negative length is a large number for
"if (i < data_end - data)". Give the program an empty packet. hlen itself
does not change, __skb_header_pointer() can handle a negative one.

bpf_msg_pull_data() and bpf_msg_push_data() copy data into one page
allocation. With 64k pages alloc_pages() can return 2^29 bytes, and the
data can fill all of them. Refuse this one size with -EINVAL. Kernels with
smaller pages cannot allocate that much at once. All other packets have
other data or room in their allocation, so they stay below it.

Signed-off-by: Sebastian Drazsky <sebastian@sebastiandrazsky.com>
---
 include/linux/bpf_verifier.h | 8 ++++++++
 net/core/filter.c            | 6 ++++--
 net/core/flow_dissector.c    | 3 ++-
 3 files changed, 14 insertions(+), 3 deletions(-)

diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index 340da56f4b..3da8b7eebe 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -3195,6 +3195,14 @@ static inline bool bpf_is_mem_insn(struct bpf_insn *insn)
 }
 
 #define MAX_PACKET_OFF 0xffff
+
+/*
+ * Who sets data and data_end for a program has to keep 0 <= data_end - data <= MAX_PKT_LEN.
+ * A packet is in one allocation of at most KMALLOC_MAX_SIZE bytes, with other data or room behind
+ * it. The buffer of a sockopt program and an XSk frame have at most one page.
+ */
+#define MAX_PKT_LEN	(BPF_MAX_VAR_OFF - 1)
+
 #define CALLER_SAVED_REGS 6
 
 enum bpf_reg_arg_type {
diff --git a/net/core/filter.c b/net/core/filter.c
index a89c777a3d..88daf28e23 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -2776,7 +2776,8 @@ BPF_CALL_4(bpf_msg_pull_data, struct sk_msg *, msg, u32, start,
 	} while (i != msg->sg.end);
 	last_sge = i;
 
-	if (unlikely(bytes_sg_total > copy))
+	/* the verifier relies on the limit */
+	if (unlikely(bytes_sg_total > copy || copy > MAX_PKT_LEN))
 		return -EINVAL;
 
 	page = alloc_pages(__GFP_NOWARN | GFP_ATOMIC | __GFP_COMP,
@@ -2908,7 +2909,8 @@ BPF_CALL_4(bpf_msg_push_data, struct sk_msg *, msg, u32, start,
 	if (!space || (space == 1 && start != offset && start < offset + l))
 		copy = msg->sg.data[i].length;
 
-	if (unlikely(copy + len < copy))
+	/* the verifier relies on the limit */
+	if (unlikely(copy + len < copy || copy + len > MAX_PKT_LEN))
 		return -EINVAL;
 
 	page = alloc_pages(__GFP_NOWARN | GFP_ATOMIC | __GFP_COMP | __GFP_ZERO,
diff --git a/net/core/flow_dissector.c b/net/core/flow_dissector.c
index 1be6c739e3..51c398ab51 100644
--- a/net/core/flow_dissector.c
+++ b/net/core/flow_dissector.c
@@ -1145,7 +1145,8 @@ bool __skb_flow_dissect(const struct net *net,
 			struct bpf_flow_dissector ctx = {
 				.flow_keys = &flow_keys,
 				.data = data,
-				.data_end = data + hlen,
+				/* a DSA tag can be longer than the linear part */
+				.data_end = data + max(hlen, 0),
 			};
 			__be16 n_proto = proto;
 			struct bpf_prog *prog;
