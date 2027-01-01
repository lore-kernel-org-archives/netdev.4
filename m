Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798797274;
	b=aXOkd+ENj1vTz1APMIOoMy7v2yyejVQniUwP2MdJ3Qj+IvPyZSCELjajn3K57GE+G9BB
	 WxMBi+/hzLpx7p2S1mpRSULEvdfclqnIC+8gi2an2MXof+IpiMraWCfzNX31ve9OSFSIu
	 +ca5iqX6BeaGyLOKViWmHMqML04lGJlk72x6skm5mjPQahMbH2nAAf/ljHV6ZYM+AaDZX
	 nnHRCMD5kVSObPpQYRMiRs97AMgW9bFw0+x67GjXnI4T3JoNOpTxgse3f3iAdXa5RBXkJ
	 OLrD3rP1jp5XQ+eOnvk1Uf4cqpMhjRvUSc73xK7mHhPGLqVsIT0+melYogDdxiKhNjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798797274;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=N5y4aepeN2wul72EDCqPu7iu59GsgNmBwtH2KjWUegQ=;
	b=EeOU5D0BPFoymQYX9Lls930qSZZzNkZuC3kd/rVtPJ8hgh3G88y9AuRMnt9LQ8o3mvqo
	 c60lrHibxlxbnqpICvCWY9Vgchpow1pfpgf2JNi98fFcQlLewulFL0Xg6oLTwd/Cay4mJ
	 +h0vUzezPEfBS/ibZIB7FGP26Hvvh6/VkKbpX2i/i6JTavzVpMEz686isuNQyFlC4QbAk
	 KvslMZowcDmkI9Mj7so1seVgK3OcliHx1nIsszNiI4bCgrujFnEaW5CXSUTQvlWdPRQiB
	 qqyoMm8U+C9fN4fOtZVHGkk9r1OmNthIS64oJWk7/u139hqrGjBsDgmTNVS6Dvbh9CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=StgaQz8l;
	arc=none smtp.remote-ip=209.85.221.180
Received: from mail-vk1-f180.google.com (mail-vk1-f180.google.com [209.85.221.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7096606A31F
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 09:54:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7096606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=StgaQz8l
Received: by mail-vk1-f180.google.com with SMTP id 71dfb90a1353d-5f04b691931so2892564e0c.1
        for <netdev@vger.kernel.org>; Fri, 01 Jan 2027 01:54:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798797273; x=1799402073; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N5y4aepeN2wul72EDCqPu7iu59GsgNmBwtH2KjWUegQ=;
        b=StgaQz8lGJmqxkN0Vht/L3iL5Gk4lzdXW4LUri9tQuVdLpjivtlKgvEawMS8tKpVmm
         hN3UuvURyn7grx7VEzjg/nMf6akCmc085HOZWTtMnYSQyCvo8M2uj96nxIv6ZjyFFUyd
         w3QLdeRNr1rtYu61FcayKRIG2hTO4pikTDc0JC7QvLopX7uYiwVunBzPCBIhRqpfRadO
         wXWn4QIfffAv/O4hfOiykYFOC3WBA7NEcuglKedwzVxK6VRn6FXFCUpIP113IYuPr1qE
         qIUXkWYkLKqax+gknj0mlFEStzwXSRXS/5ucAsuFb44/Nxs42/Hi0OavOmLeeB+IcNTk
         qxzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798797273; x=1799402073;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N5y4aepeN2wul72EDCqPu7iu59GsgNmBwtH2KjWUegQ=;
        b=ukaCCpsmh5gqkYIOA0EyGS2ptg3q5jo2B7pbh44FOxJLJfHy0v37mX0wVv9DggUOfk
         6DWjVqkKkkLfH8Qaek0DfvwGo2HE1MEqNgX+KQZXIpgpKNcR9ifZtKunNeMdgISlVckh
         Lrp+r4axVobJN+381bsxgKpEN3xMIERKZ/WnmiSMDHYN3s7cqJPRBs+MQS06UMOr1Yem
         uoMVyRzzgPGTS7bTfOvenegLP6KFhesUhpUwK4mHjR7OUDnHZR+AzziHazpkYc6zLWCT
         74dB3WionHN8XVTO/V777kDfq8cWtB2Yoc8MOqXPZ8EqAbFqtpoM0IN/lKkP4RJjzFCH
         46ng==
X-Gm-Message-State: AB4q+uGF1di9raXBJwZDnna1wVE4Xix4iv+vkTpOSUIFmi06TburHf6o
	xrsp8fNCnuDraqsK9sgyWaf5cw8aC9JtCkw3FAJEbgzjBZRayUpyGpreyhyf1z6V
X-Gm-Gg: AZFdTZf7jm0N1BmYSUWH3uZk8sUjtnccvNZBZt10K0p5Y4ntnt1/y9Fk44+Jba81uoM
	eD6DisNpSvgmi8RRwDa5aJKAPbuxSB3j/oxMHgXB77WLOqVr62MsPgcbQWIhh0fW8aH4pHDzsnx
	xJx49uVmZzvZ/8bSfdkBUY20xPI3pteG160nlyC5oXVEsUv6ow5xa3RjsG672qZ65DI6Bc88NSc
	Ul8h3zWeDVH9p17IdqZtmr2InScp7G9yPqmTAThJcxsg1o08GxZfXaeaZq40OsClurWBigKY/6t
	2eE6MV5hSAwr/L5CJAkQaiVQVbU4g4h2pXXJyYPIlNzM3gErxVL/6JMHQwu5ilVe0GOMrynH25i
	3uw1BuhXF3Sa5at/fCOoOYBAlfCl0/G03PK83yU1mgTawuZ/6W2stos6g7TNVC36SoB6vvZwp6X
	s/pr2aTeO7h+pZF+A67+DEvTyL4MIo4nqmaCc1TNle0YV8YIRpB4iaR0AVHG2upoq/+7oA0Ojqo
	sxYI4V0/C7/VOi5BMEgg/gAzckaM9vgcUEoGU47I6FKTB2KUsEz09A9HQvuL44fQysoIe4V+UDC
	az9P7ytRwJuD4H7+CLNsWqIkXWsIquKvc5EL0HbytIuMRaciDYU7NY7OgR6de89iNFfSg0ks78T
	EX5sf3Q==
X-Received: by 2002:a05:6122:7cb:b0:5f3:5d56:8c4 with SMTP id 71dfb90a1353d-5f35d560955mr382547e0c.10.1798797272779;
        Fri, 01 Jan 2027 01:54:32 -0800 (PST)
Received: from houminxi ([61.170.226.198])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d8f50fe5sm10268882e0c.2.2027.01.01.01.54.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 01:54:32 -0800 (PST)
From: Minxi Hou <houminxi@gmail.com>
To: netdev@vger.kernel.org
Cc: aconole@ovn.org,
	davem@davemloft.net,
	dev@openvswitch.org,
	echaudron@ovn.org,
	edumazet@kernel.org,
	horms@kernel.org,
	i.maximets@ovn.org,
	i.maximets@redhat.com,
	jesse@nicira.com,
	jhs@mojatatu.com,
	kuba@kernel.org,
	linux-kselftest@vger.kernel.org,
	matttbe@kernel.org,
	pabeni@redhat.com,
	paulb@nvidia.com,
	shuah@kernel.org,
	stable@vger.kernel.org,
	tgraf@suug.ch,
	willemb@google.com,
	zoltan.kiss@citrix.com
Subject: [PATCH net v10 1/3] net: openvswitch: read the datapath features once when sending an upcall
Date: Fri,  1 Jan 2027 04:53:43 -0500
Message-ID: <6781c97a7c28e17e2bda63ad670cd6de4816c1b2.1798727565.git.houminxi@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1798727565.git.houminxi@gmail.com>
References: <cover.1798727565.git.houminxi@gmail.com>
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

queue_userspace_packet() uses OVS_DP_F_UNALIGNED to choose hlen, the
number of bytes skb_zerocopy() copies into user_skb's linear area.
pad_packet() uses the same feature value to decide whether padding is
required. A concurrent OVS_DP_CMD_SET or old-version OVS_DP_CMD_NEW
reset can clear OVS_DP_F_UNALIGNED between separate reads, so
pad_packet() can extend a nonlinear skb. SKB_LINEAR_ASSERT() then
triggers BUG_ON(skb_is_nonlinear(skb)).

OVS_DP_CMD_SET needs CAP_NET_ADMIN, which a user namespace that owns a
network namespace provides, so the window is reachable without
privileges on the host.

Read the field once and pass that value to pad_packet().

Fixes: aea0bb4f8ee5 ("openvswitch: Pad OVS_PACKET_ATTR_PACKET if linear copy was performed")
Cc: stable@vger.kernel.org
Signed-off-by: Minxi Hou <houminxi@gmail.com>
---
 net/openvswitch/datapath.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/net/openvswitch/datapath.c b/net/openvswitch/datapath.c
index b2a0b09fd4a5..bed2ec57c20b 100644
--- a/net/openvswitch/datapath.c
+++ b/net/openvswitch/datapath.c
@@ -439,9 +439,9 @@ static size_t upcall_msg_size(const struct dp_upcall_info *upcall_info,
 	return size;
 }
 
-static void pad_packet(struct datapath *dp, struct sk_buff *skb)
+static void pad_packet(struct sk_buff *skb, u32 features)
 {
-	if (!(dp->user_features & OVS_DP_F_UNALIGNED)) {
+	if (!(features & OVS_DP_F_UNALIGNED)) {
 		size_t plen = NLA_ALIGN(skb->len) - skb->len;
 
 		if (plen > 0)
@@ -461,6 +461,7 @@ static int queue_userspace_packet(struct datapath *dp, struct sk_buff *skb,
 	size_t msg_size;
 	size_t skb_len;
 	unsigned int hlen;
+	u32 features;
 	int err, dp_ifindex;
 	u64 hash;
 
@@ -494,11 +495,13 @@ static int queue_userspace_packet(struct datapath *dp, struct sk_buff *skb,
 	    (err = skb_csum_hwoffload_help(skb, 0)))
 		goto out;
 
+	features = READ_ONCE(dp->user_features);
+
 	/* Older versions of OVS user space enforce alignment of the last
 	 * Netlink attribute to NLA_ALIGNTO which would require extensive
 	 * padding logic. Only perform zerocopy if padding is not required.
 	 */
-	if (dp->user_features & OVS_DP_F_UNALIGNED)
+	if (features & OVS_DP_F_UNALIGNED)
 		hlen = min(skb_zerocopy_headlen(skb), cutlen);
 	else
 		hlen = skb_len;
@@ -598,7 +601,7 @@ static int queue_userspace_packet(struct datapath *dp, struct sk_buff *skb,
 		goto out;
 
 	/* Pad OVS_PACKET_ATTR_PACKET if linear copy was performed */
-	pad_packet(dp, user_skb);
+	pad_packet(user_skb, features);
 
 	((struct nlmsghdr *) user_skb->data)->nlmsg_len = user_skb->len;
 
