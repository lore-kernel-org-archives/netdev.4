Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798095192;
	b=gpw2Iy3oATZeq61T+tudkzthNh1Ag58FXmBKwAqPGEerl+lBvtskAshxfddY1ScjiDqk
	 ue2u5XeA1/1uFknkFrwtPaZ8xKpXXyCGeq/0WmWmnoI1nJ/BCbRVSSo24HxrnXJxbiKcp
	 mfi6lpSQMoVsb+oG4t/rw9rNBlyNGit0MM960pBpHu4cLPsaLBpVocWuuuMWjrFPfQDf+
	 6N3H2Ir29iSvPgQYa0GeEhMDLNIL/oVu52CmKhK4l4jwS0cktBwSu0Oi5OQZXeZzrTh/z
	 ksJOpaNymW01hHtHlnuzPmaxY6WxY0SVV1ssmU9zOseATMMhI3ZB+2PLpE7frKqk1SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798095192;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XosdPSfB44yQfab2DiOgnEnbayPP1CLrZ7stCm/qP0c=;
	b=p9oacDtB2jtMRfe2admjzYjbONRQFgSscFvT6/7kKKipv75gPC/mKFzf8nPb1FNc60VC
	 6MEhSFb861V5Dmg13ilxlHFk/J2enkPd67xACIN2XftptRNuh6fbEgwwc1jbkyYQLXdEi
	 0zh9Zn6Koz/vCJFpX65J0+c+6Om40SSXUEkAoiWn8CgM5WGYWlQWNG6EuYHbYAgNpMH7P
	 9QIc4NZOOg68GVgp1PWvrlui8efgesNg1BrCU44lE2YL/A/Tc4+clyD06n2kPgdEAy6kr
	 NaMOqdk2FB+sUtcjBSoONYBm4CneOysWJOEFPUMcHKFPtTQaiAvh/xczgijICIcZJiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PX449In9;
	arc=none smtp.remote-ip=209.85.222.50
Received: from mail-ua1-f50.google.com (mail-ua1-f50.google.com [209.85.222.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DAC8606A333
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 06:53:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DAC8606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PX449In9
Received: by mail-ua1-f50.google.com with SMTP id a1e0cc1a2514c-9a36d8defb4so746950241.0
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 22:53:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798095191; x=1798699991; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XosdPSfB44yQfab2DiOgnEnbayPP1CLrZ7stCm/qP0c=;
        b=PX449In9UQtkZ/qe43jvmovtSbIL/73/I4h4MtMQ9yTq6aO+45f3w959CpN4KtNnhn
         itUc8/kPKqU6izNq+uMc97vGJZs72QF5WxN7l/JcVkaz0YwqfsJ54BKjFzaTLNyl3BW6
         wbPlDObAqvmqTCMnbY1RLbbMsV1UCiy3c8ufBwPehOlm1lAApnGe+6nteLul0/JyqjUE
         jwdv7U/xcruHBWLG7vCWu3kBBsv7309eKyFh98MuQXNrD7H0QZrVAv4jz6cBCf27/2Nu
         IP2b9OQDjQc2wr1WGWCQgZyb/2CClnYe7L7NKngGtO7F+3FbZqt5/2y+yoQR0YFPWxIG
         Mh/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798095191; x=1798699991;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XosdPSfB44yQfab2DiOgnEnbayPP1CLrZ7stCm/qP0c=;
        b=njjfxdMM4ycHu3ddD6TwrSbYhyi2dPl9PtbLrsZVc4hISa+5V0+bcnuk2AxQhk41RG
         Of9ICjwlbOsXCzXBYXp+TTcIlwimEj+rIqusexrakUzcIRx8kERWdvsQPD/kIllang3t
         uZxo+OhNHf+Hb5oTL23/m9wlEL4Nawv5559kng4UxgPffce6hMqA99kL4CysckuILrDF
         p6+7CJCdbhjogAcUOMVJ0b/mHnuchKQAiN9a665S9Z2pCRuvYgeasyxJjhOnsL5umEQa
         FS5O3gX6i/zoG1KS+5S28Kg8Ub+r4XY+X8uG1lMEuzbZna/wN60Iin3y1cIWYe3ok7uC
         myzA==
X-Gm-Message-State: AB4q+uFeKZvvl0jCwgyKuVTEiNEz1owL5JwgY83DbwevM9T2lKgcJjeV
	7F4yJpBRh9s50fzO1uDc4NHaUjjSW/Jo91zxfGMu+fADI7uv41TNkjfQgTyFguMN
X-Gm-Gg: AZFdTZcX5OtLlna/UjgG81DKGDEvxnPSyh2dVx4CvpHVScLXVeHpm9q4vaSz/vZ0ecV
	Z7Lb7h2QTIckWa+hAwH+WvHK/GdzAb9pMrCXM0VzELnK8yYrKLYb8VQDS0hJjVTVipSkDJ2wB0a
	Ttj7SzXEFQ17C7yf6EwI+y0edD8DV9GDl9Pkq+IrbHpVm/MX2Nw9pKiFYh9CgcUiYrcPALYzZCD
	w+P4h7+a6jxZYL0/MVinMmpj1Zs+suULt0nrkWMe9KvAXvNgLWkaYb8jHRzt/0oEnwYJ9FJlFY3
	81NLFhMotjgyJ1biHsLLm+nhL61dSL6L0vdcaaVOpcRLmbdjx8722aMUl1TC6NzYXu5kvA5vE/N
	lx/gxLP216MUFD0hCAwGS/5bFRRFCCLYsIWOnRk17tjyZ8Il1aneFhUSRz9GGCqVwEmIdYFs2p6
	MJjBDLxk94cv0iGU8U2YyKLAbcOLwuP0JztKE6cmnnAGMjMi29facijhq0p+NOdIU4+0rJQyOaf
	ZyoyJmCnH1MUjI2dBfNyGNC8TYuDFad6OJ09bOmu/Xl3HoEHT21P4kpl9Vo2+Yj/oAEXNbJJBNX
	f7a1nRXKXCPtSYmXDCbJC5Dx5H+RIYPUt92V6uVpg2qlAqFhl5cuRQM3a/Q06nEFe+hazhvjNKu
	j5Qy6kw==
X-Received: by 2002:a05:6102:2b87:b0:7db:2cf2:cf09 with SMTP id ada2fe7eead31-7ddbffe69a4mr2852618137.6.1798095190990;
        Wed, 23 Dec 2026 22:53:10 -0800 (PST)
Received: from houminxi ([61.170.225.237])
        by smtp.googlemail.com with ESMTPSA id ada2fe7eead31-7dd9087b5cesm4765236137.3.2026.12.23.22.53.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 22:53:10 -0800 (PST)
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
Subject: [PATCH net v9 1/4] net: openvswitch: read the datapath features once when sending an upcall
Date: Thu, 24 Dec 2026 01:52:43 -0500
Message-ID: <20261224065246.3615325-2-houminxi@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224065246.3615325-1-houminxi@gmail.com>
References: <20261224065246.3615325-1-houminxi@gmail.com>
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
pad_packet() may extend a nonlinear skb. SKB_LINEAR_ASSERT() then
triggers BUG_ON(skb_is_nonlinear(skb)).

OVS_DP_CMD_SET needs CAP_NET_ADMIN, which a user namespace that owns a
network namespace provides, so the window is reachable without
privileges on the host.

Read the field once and pass that value to pad_packet().

Fixes: aea0bb4f8ee5 ("openvswitch: Pad OVS_PACKET_ATTR_PACKET if linear copy was performed")
Cc: stable@vger.kernel.org
Signed-off-by: Minxi Hou <houminxi@gmail.com>
---
 net/openvswitch/datapath.c | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/net/openvswitch/datapath.c b/net/openvswitch/datapath.c
index b2a0b09fd4a5..0454311377fb 100644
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
 
@@ -494,11 +495,18 @@ static int queue_userspace_packet(struct datapath *dp, struct sk_buff *skb,
 	    (err = skb_csum_hwoffload_help(skb, 0)))
 		goto out;
 
+	/* Keep the hlen decision and padding test on the same feature value.
+	 * hlen is the number of bytes skb_zerocopy() copies into user_skb's
+	 * linear area. If the value changes before padding, pad_packet() can
+	 * extend a nonlinear skb.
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
@@ -598,7 +606,7 @@ static int queue_userspace_packet(struct datapath *dp, struct sk_buff *skb,
 		goto out;
 
 	/* Pad OVS_PACKET_ATTR_PACKET if linear copy was performed */
-	pad_packet(dp, user_skb);
+	pad_packet(user_skb, features);
 
 	((struct nlmsghdr *) user_skb->data)->nlmsg_len = user_skb->len;
 
-- 
2.56.1

