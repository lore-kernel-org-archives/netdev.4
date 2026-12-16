Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417692;
	b=LD6HVIz+rnac5xLu2CyDf9h4TD7lNib3qUslh0PJttugGQpSqYVd1RjOgEDGPgarRLaH
	 zE59utW2M0KNT+zhObboGa4alBhnBG6oQtBV4tOmlB3EmySPi8nm1NqsbrRZWLvotxSFC
	 bt4JOgD0AnlWHftPY75FahjUCpSAD26UUQNo+jfomal5NuLPOH7RsNwgMh5qOFvxqzs0M
	 5MPC+3kuil0dezK9WP/YMYAP1fZjiZwfUcUMe8iCpzNdRf3VXqZk2p1ilcx8+bKGaaAV1
	 u513JNCRPH5FD3guv4qY8rD94ZLfRaB6YoQpk8zKX7nF4yqqJeQAWzpDtpxo+cH15Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417692;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fey4hbiFG80Db+qZddliCQCL415HFTDptrK4sqNYpVE=;
	b=3jApBR4HeLYlFOc186Xowz9FfurqFvY6qt4amIgcowpJ2+6Q1r0Zf79tqC8RdlHm9FfU
	 fSCWNyvBrqOilSjh4mSirWD95WbwEE3zvfBxnj8Oce5t0rZ1XhBV3DAV3kWWuQadKzY+f
	 UyLbshMJdeRoHCEjwiphv12px1g/k2u9U0Kz8g+8ileo74DrwEgVc7oeEnI8q+P+l9H3f
	 tNgw2B1K/DjNnEJz4giuK5IdTwYz3WUPwUguosmxf4QT7Vwq5JgKaVT00gLXfkNHY0EzN
	 UEg8cNca9c66MvlBYtzzGBwiirKcge834GdNCLzsE4SOpFqQRFoAmPOujC1fQzfEgZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZYVTcWzu;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44DBC606A326
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 10:41:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44DBC606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZYVTcWzu
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-56036ab118dso16918521cf.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 02:41:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797417691; x=1798022491; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fey4hbiFG80Db+qZddliCQCL415HFTDptrK4sqNYpVE=;
        b=ZYVTcWzundM79tAjG4jQ8SHhZAllG0nhEPyt2W+F9qcX/fy63I2mgFYuLvIiZOsM67
         aeHN/bCKHQADYRGQ+qCHqH/Bb3RGAf2gcbDq5Dkya44Q+XIb178IAvRXqfIlsBdM8QFc
         PpdRjZfhWQSEYhDeDapIEG1V/R/RRg6/llDSS0lfbKl0W5RPCjn2mgOeieNjXvD3Fa92
         iXvYvLbQ9tU5rgJgab8CRvcJSxPez8Kk2DB/ymfi0lRoyc4wKpHZ0LlnpQVC52xjQLyt
         bCAd8pjYr9zNlPmPT2qLdG7VmaOi/OLIC1fThqb537vm+uNY8gQ8PqupoCi1Z2iQSAfE
         PN3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797417691; x=1798022491;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fey4hbiFG80Db+qZddliCQCL415HFTDptrK4sqNYpVE=;
        b=nk94kFRPHkOmZloRF+D7+HKn9qMui1Q3PjQNF20oFFFDHipae8UVZwWKZWt3PTFcQr
         lpNT3vLlgr0SO40XEnnw12VXxGLLJ7NCR9HY19slYQ7qaJoWovS6z9jILZbz15UGiN3B
         vf7f+EbQf7EBbmzqpSM0bXAp/RIpzPfYLPiWnabc8zSzDN/0Ci8+wFCP/EtF/OC9hP7D
         Kn3GcEPuCyfiYa462XvSew60YNEe2KXr5VTLkz5sX4MeZonCEVSFCs665tQ9bjJggMXj
         Wum4M1CEGwVNQSOLJqxKizmU8WbcIKNxIK/E+YP7nA+VFISNWhbFTP7yNOKem+U80fCc
         Ol1g==
X-Gm-Message-State: AB4q+uGidcvEU4PLyRIDRG0xuyCDEYaE2sy3ORxV+IyPGVBsTNNiVAzJ
	EcP48fnBanec+SMgVa186hzvcZ/iCQtkEVKioitpbXrfFMpL09xFVCiS8kOOVOob
X-Gm-Gg: AZFdTZcfysgPBCo1SUnaBPPB+dl76QKgX7Rz0gRl+Knl+NWIQZkURsqDkiZ3S8Z6kPh
	JhYhQrGJ7jSnxs9T1QDnJi/WHF8nRtE8Lnr3rIknUmWJVWM7VR/UEc0KHVj/bB4I2/hzcaXIQI7
	wvWlxqUON68dV9OpSACQuzwWCHzuecih1+4VZtgRBKAC+CE3gU9pFMTExz/UbE3Hwu9KTqqxZye
	CDEe7Cn01xUyMr01Y/GDZ7tpnhHbjUyMNrTt29udP55eOLIZbAQPgbOUAPPOP1q+fUamtotnUru
	BWUlLP6zlC/uRl8xTUVKbZGW5ZYfPKXTMUcKzI75d9UC0NEtb7DtxkHIFTP8WC8DYs7858w5V5h
	U/z3Orrlii48ZO16puSob1G+QJ7u56pFsUbOrSbe1w6ucVYKQ09NlLGiyEbI7XWtuw7od/zmsZp
	GdleQHbhC85EqOi0AtXLFLfw1GqJOjnYi/AL7tcjzSefDCfVh0qJod7EsXMriYTcavVgJnucWOp
	8f9DNZXB+rtB8yDMFCVKdrauc31t7mGtmugTn9n68wEQFUVcbBLaGkr1z/nkF3BYFlWU0zDcq5t
	wR8otANsD5X1iPrnSAdeA0V7OH6qET0hcxtNdHhllPEqBzKSQ65Q9qySc7GoWUDKdncp6Y4Svbz
	wzymZ2GjpCYis/axrYEwF40pekmY=
X-Received: by 2002:a05:622a:1ba3:b0:55b:ccf5:c04e with SMTP id d75a77b69052e-5603fcff512mr24214231cf.6.1797417691097;
        Wed, 16 Dec 2026 02:41:31 -0800 (PST)
Received: from houminxi ([61.170.224.199])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d38e0sm15988926d6.15.2026.12.16.02.41.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:41:30 -0800 (PST)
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
Subject: [PATCH net v8 1/3] net: openvswitch: read the datapath features once when sending an upcall
Date: Wed, 16 Dec 2026 05:40:11 -0500
Message-ID: <20261216104013.2701388-2-houminxi@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216104013.2701388-1-houminxi@gmail.com>
References: <20261216104013.2701388-1-houminxi@gmail.com>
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

queue_userspace_packet() decides from OVS_DP_F_UNALIGNED whether to copy
the packet with skb_zerocopy(), and pad_packet() reads the same field
again after the copy. A concurrent OVS_DP_CMD_SET can clear the bit
between the two reads, so padding a nonlinear skb can trip
SKB_LINEAR_ASSERT. skb_put() asserts that the skb is linear, which can
oops on certain system configurations such as panic_on_oops being set.

OVS_DP_CMD_SET needs CAP_NET_ADMIN, which a user namespace that owns a
network namespace provides, so the window is reachable without
privileges on the host.

Read the field once and pass that value to pad_packet().

Fixes: aea0bb4f8ee5 ("openvswitch: Pad OVS_PACKET_ATTR_PACKET if linear copy was performed")
Cc: stable@vger.kernel.org
Signed-off-by: Minxi Hou <houminxi@gmail.com>
---
v8: Clarify why zerocopy and padding use the same features (Aaron Conole).

 net/openvswitch/datapath.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/net/openvswitch/datapath.c b/net/openvswitch/datapath.c
index b2a0b09fd4a5..960d97c71fc3 100644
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
 
@@ -494,11 +495,16 @@ static int queue_userspace_packet(struct datapath *dp, struct sk_buff *skb,
 	    (err = skb_csum_hwoffload_help(skb, 0)))
 		goto out;
 
+	/* The zerocopy decision below and pad_packet() must see the same
+	 * features to avoid pad_packet() tripping the SKB_LINEAR_ASSERT.
+	 */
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
@@ -598,7 +604,7 @@ static int queue_userspace_packet(struct datapath *dp, struct sk_buff *skb,
 		goto out;
 
 	/* Pad OVS_PACKET_ATTR_PACKET if linear copy was performed */
-	pad_packet(dp, user_skb);
+	pad_packet(user_skb, features);
 
 	((struct nlmsghdr *) user_skb->data)->nlmsg_len = user_skb->len;
 
-- 
2.56.1

