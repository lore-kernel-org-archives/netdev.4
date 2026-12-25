Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798204225;
	b=a4ftwa9JD6LaG3YekeMCMyMcGhSmf8Fjqcf1G5PRjRzI65yjEHN3wEdJHeRHap4QQGvD
	 4KIZx3byNB6TMcawvKVUOM/eMfHnSxiqKr+ync8dxi9WOF2ilVvqo5BVDJX9uqgU8k7W4
	 7aBttH0EmwVb6GUG4gsBLMYYF9yVeoEuOaUHYvpMUTY01bx8O5tmLAFHb+008tVIzl1b+
	 +kWrcXtbyCJ+tt6JN24acEmwuSWZsU4U69vyjQ6409NwJfdizGGhY66sfK+R7EMbuiAP2
	 rlriG37ZFlfgX0wgkLysuQ+rMJQoY7Igs+fQ7/kRGBmO4CrAGFX/XEDw2EJ0r3Wh7yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798204225;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qaCRxksD2rnYUaCJqjm4DiQ3zdh3QKnCpS1d760IegA=;
	b=dKqlEsVqQmpK2EhHWVNc7L5RjuiI2soQvBhAXuLr05qGXTsFjQ8sECf7fdVTORFnnSje
	 /NQLCz1FjZpwfSUd+Yoysr5d0eWK09wDvmA5Na517LPfHlhQagYer0dZ6y+I2UGcoVxbq
	 7Z8ONT4HP9dTSjapkBCI5DPQc/QiAvMIqwYcNauE1jV7GPlYFXTnvSIyRphZi570W4wvz
	 NgVU9Ch2738K2VT87vlTZZ8FMFxKEyzYa5TkiIgezARSDdMMHaFSDEYH6/0JZUseK1aFj
	 ZNE/q9Pb3T74haqn8EAbdqejGf0WLZc9ySanqS8aKcTSGoaSUOwLDlfbpHNQo5uUeOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sebastiandrazsky.com;
	spf=pass smtp.mailfrom=sebastiandrazsky.com;
	dkim=pass header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=RHKlLgjS;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C02E606A31A
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 13:10:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C02E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=RHKlLgjS
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4efa6ffc0efso2258687f8f.0
        for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 05:10:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sebastiandrazsky.com; s=google; t=1798204223; x=1798809023; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qaCRxksD2rnYUaCJqjm4DiQ3zdh3QKnCpS1d760IegA=;
        b=RHKlLgjSLvFPXzOYRjP+zkDPrvDfoRr2zTVHdfMr/krF6HQCqy8CsAVZ8WWBygblLt
         FW4yeCKpHOqOOZ0llgRmfBBtUI2PPakI9Z0iWrpjW67bCHrbTBuDSVs2uB9K9+vG+SuB
         3wXjKAx4Y7njADcGk+3hCUH4PSd82QLK8MELu8uTEzueY4MIzKTw72ApXbI7ZWIjfLaT
         thnxtVgGYqX0Fc21Fa5D/KZ8K/GReLunpSVqAloSLgR8gsylZEh5XqcZmAPSUh5KU9JQ
         K7iirJyhm4c68lEFChGKV5SJWJecmiNSwvfPwQQUMKjc0iEZJVTUtxR9ACjNn7DC7CZm
         HNgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798204223; x=1798809023;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qaCRxksD2rnYUaCJqjm4DiQ3zdh3QKnCpS1d760IegA=;
        b=VFxa+aye1i3P12OjRovVvx10asp6T3pw4f4mCziHZzoK2TW5ANGZKGHWz6pseO4c2S
         hXxXFaxbeqrBqUQVmWysv/ddC//O0DhWgIwJaCYaaO53ljE0l2nyQBBUXvFjVZxv9Grw
         ycPeKuU5+GrXaWHim2o1WcRW30ksXdKVV3RxHBbP10Y/Q7rvynlNHgeYB8CnIHXbT34N
         QBXddy0JxmG1Tb6GtfhwCCqqxVI1UWqFMMYLMBa01MaaW8ydsfC9kw4sfPRG+LGxLj+n
         B/YIRRqWBhhLq9c+oLCBYcNCBGWgBj4IODqP9be5sNto87tAuNz/hciZcs1/GHFKQz0/
         Qb8g==
X-Forwarded-Encrypted: i=1; AL+hErEGBdkKNzS79mQgvGxDwuQXC8NG82L5nI4cIi6RQjzibhJBqbFh3rxasAJtQ+LpqhtDcC0H9VI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIu1ftaQMH3bueIUYkclZGCuwZRKGballGFgjIvr+GjBpfXUah
	GkB56uJBsvsjvpyPzo+Xq+TgZCX1eIKFBxIHphgUdc12zX7Iji0BnrYkARigME3ibDwP
X-Gm-Gg: AZFdTZfrS3FnXxyO4fAyKAwfexdElTbeS8nigSiCne1wIB4CETZsU1/HbyKGjHe3HXF
	kH6Q0XhkUlhK1Qi2C5vtjtqXu5NctqDLABgn5ZcxTopPYBfw3HeNmZwtcLTC+WcHdU9nEfgdFfy
	7UHv96oHqWeOUYi1VPEBR7/YcpYFSHbz6dclH9E48/TVT4EaZqxEcxy78+1Yk7UfgQg87MdZ66e
	GbVYE0XH7nQ2kZmZCGPSG5yJ2VsrkOi+8iWQYwSvQFTSmKj4Yfh2u4DBx9CtyRtX7CXEzVtXddP
	kr27rasHpHWLjIWuUaYRuqI2u09C+JFIEnMuL2izNiEOVK+mtdngCgsKBCZLClBYw/VSWmJxfs7
	nHfB7dCVtWdRgqrD9xAqjTEpqMBVTQAfNplBNyU7SQmR85CYzQIAB6W4eXB8emJGsgitcrhlmHD
	QA2fU100atlZNOOzFGFP62xDccc6hAyr7e8LFpoJ5uYpPiGuusqSSIpVK8v+Sc9qfb0rHqezCFv
	QFSZN+/XPg5uzlLnLQ85XKEl6ikvo+kzhn2LR2wmq0HFcfDjwoweMcndOZJoOu2a47D/9SaivGH
	6NwB9qqziZ2JR6D2pODCrZimnahZWvizRxbxfOSGP61/IANYtEcF3YzKP69+hdQtzNOT2zzyg18
	scVLHB4ktOmESRYni19L6rgtDkPS6RonTGshpNurqlTAAiUZ0osN4ZDexfj4CsPEnmANkymjVkx
	xT+qjUrH1Yq19pi7dHelgMkrZdKg1lFxQcMIKX/H44KzK3lcuiy0Y/TVFNj98Ou1g=
X-Received: by 2002:a05:6000:2b94:b0:4f1:4dc2:d25a with SMTP id ffacd0b85a97d-4f14dc2d2e5mr5845599f8f.9.1798204223546;
        Fri, 25 Dec 2026 05:10:23 -0800 (PST)
Received: from localhost.localdomain (h082218055176.host.wavenet.at. [82.218.55.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa439c8b8sm40807007f8f.19.2026.12.25.05.10.21
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 05:10:23 -0800 (PST)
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
Subject: [PATCH bpf-next 10/15] bpf: Keep the length of a packet between 0 and 2^29 - 1 bytes
Date: Fri, 25 Dec 2026 14:09:44 +0100
Message-ID: <20261225130949.55536-11-sebastian@sebastiandrazsky.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261225130949.55536-1-sebastian@sebastiandrazsky.com>
References: <20261225130949.55536-1-sebastian@sebastiandrazsky.com>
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
index ef7951ac6c..1bce5a8f4f 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -3193,6 +3193,14 @@ static inline bool bpf_is_mem_insn(struct bpf_insn *insn)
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
