Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798797282;
	b=um9F2SffUH0ncWDSGJRMBuX51bOHBnNgCichDc04jPi5jKtwxhcyKvUFw0MoqsnCYhNg
	 bDIQGebNEfs+BlLBFZQEb5Iad6dh+AlNS7ZO+Hp0ZehXg2XU/FS5L79dW1h/Av0MgfQRm
	 8+ATxFjhn8zNmBpEykbG7glIvMOXkdmA31b425gGNH7P053E9aIeSIGaSTBwAecuECeSB
	 rmOctNjd8a6GBculcclznzF5IRfR2pqKxljLkhb2+keb10elYK00waU+zcI2Adn5a3Hba
	 bSZhNtO7e3FGDwY4kcWUolDKZ9fuweouZBgDcf/VzWh4FB8cdpbktCp/7cg+Xz7rcTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798797282;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DNGNXq5pHgVLVx/0C5y5zI8XRzgWByh+hFw6mOi0oCQ=;
	b=c7TeVZu00nitoDQfaLnHR1Q8WVMEKX8136r+Di2jsQSkGlZAx/KBv+gkM+m4lb7IQ5KT
	 qP4xnWyTlAoboCyyVNXS2N4AJkEQ0LjLwLTQDXvPD7L7aE2JcERjT+ABNlxtaQUgL2zBD
	 23+5F7qczdlauGPDPRlF4ADTpfjhy4WVBIHe5WpBf9DcozruGrc3+lAhycJ9FMGxi1Wdx
	 nmlM4GJfG8TjEn4Be/6M8GWsnnELezCGvni9j2YzD2d41yOFvKiggyc1u+rmrVL+ZAq3N
	 8MtQW4U7xLyvr1/2eCKdZFmeYeui48MkQcf8L8sD6sBZg72CVLTpiybCeT3JT2N/70A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="QyKe/gEh";
	arc=none smtp.remote-ip=209.85.221.179
Received: from mail-vk1-f179.google.com (mail-vk1-f179.google.com [209.85.221.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBD8D606A683
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 09:54:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBD8D606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QyKe/gEh
Received: by mail-vk1-f179.google.com with SMTP id 71dfb90a1353d-5f21cc38703so1357690e0c.3
        for <netdev@vger.kernel.org>; Fri, 01 Jan 2027 01:54:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798797281; x=1799402081; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DNGNXq5pHgVLVx/0C5y5zI8XRzgWByh+hFw6mOi0oCQ=;
        b=QyKe/gEhW3XXkHRRG3ajXEK3ANRAFsTn9Xs3zagVoz8OBIlLNuDD7wHL2RslQLqnbX
         QMWv3iZG0K1ojeSjkvMWZNhsYMTjFZKkfYMTfD3YbWV858dNJjPngCi4kFLZk3y/hd25
         Q/1Vt2ZekzZpaPA1h3PDiJGfghB7dF0fWekLD/E++X6vQa8gwEuh91OJCrH6Qqu5sVqW
         7BerLEmYGXyiN9ss7e1xujQaSbEOS8W6KKSKYffY/XZqMLzhB7S4bUOGEg6VQto9kupd
         2AffE6brSMhyz2n5/TcTe3oypxFlpdsFIIqFM5ONehr0sz9sNjNCA9T6n/ewrWY00kYl
         RH4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798797281; x=1799402081;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DNGNXq5pHgVLVx/0C5y5zI8XRzgWByh+hFw6mOi0oCQ=;
        b=Jzam9Tk04ON+MNyvCQ8scH2Kglr/M67r9cYNqFXh56689+DfuVSgoXKUDtdnLgcQGi
         mDhr/1bwZ9VTGJnltIm1Pdz2VZk3dbNY9l/D4ofkG03CKxeomPIlCe3zJ1ebnfUcM1Yx
         zZqiHrXin9+rD1P/3JHmVF+iX9RZy37m2/kzcI5jPnhbePWzMwyAHnEy9WLm3Rn53ALS
         X9UGzAAvUaVS2pPJUdhyJU4xbArM3h3UbpfjeCQahRld3U5e3SE3KSRwdImuXnJL24Fq
         RgoIYkfjkJxafFSemSkztR3F8LzwQNdxgJkg1MDBG8NLLr2K013CooPtNKG2SemwNgUK
         ISKQ==
X-Gm-Message-State: AB4q+uF2nejxlXpwgJjS5I6bfDC1EPhxerYd7LiKihiJxfD09P8Xq4QB
	WUZC4K7FZn0MQzDELBz6dfn3pvv2RfIdIVYq+lQXjg3fyBxWYvz3MLXv9U63fiVb
X-Gm-Gg: AZFdTZe9t4BldPHKa4bf/TpWu1nRoUR4l9YmairYK3xB91MOx4WYHC2ATTj3+t2eOIe
	MpsGz91k2WDkyQePrZekbzGRxLmaZVYEuYyVoPggfpeZX4xL3w5pv3vwLJiWdkV1r0t4Vf90XXn
	Z7Jc6rCWVwpUy03+fLjeH51R19N0WrPDs1XQ4MZJF040iB16jyoeCV7YN2xCSijb1z6Nl37v2Le
	jOGV0Nu29nDQsg0HQjYHvOK92QfbbEsayGcfbkWRMpoJCcanVi+Un0xnoJAy3SRh/tt7MZixTGy
	MmWKmryiGO3j6u6fBFkNy+qxdVAyAot7rLq6F+8ZpcVp6PakUGVtMRJahqy/cr6cFvMhpl3x9JV
	DznXapKIRKgqBNBMMV7Ma9CdZyqtQxsr96wUeJ/l//CGngElOgAZTL9nWeSTZ0dLl12tkZPI2mW
	UsmWwHnc8Hmou1zoLBVppK9K5gpAUg27RBLdyRkAh0kcpVnFyE0QMjA1Hg2i/7ifFz9Dcn0p8pe
	IRThv2wMXP1IpPxZewHiGZ7y3FCXfycfzaw587fyno7PAgiGc6zZJG6jzv8yHRfqC5063uBtzrY
	TQKevBZVfHRnTynsV6G4LdR1yZVkGJe28pRF3MgE4Ysyl0D6danQRMsurOn+f5OU24EQlbLfY+b
	wtnoTHd3RJB9e1f6N+OXLtqVdTVDh
X-Received: by 2002:a05:6122:2986:b0:5f1:a1b2:7b90 with SMTP id 71dfb90a1353d-5f1f4b0abe9mr8679976e0c.2.1798797280774;
        Fri, 01 Jan 2027 01:54:40 -0800 (PST)
Received: from houminxi ([61.170.226.198])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d8f50fe5sm10268882e0c.2.2027.01.01.01.54.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 01:54:39 -0800 (PST)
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
Subject: [PATCH net v10 2/3] net: openvswitch: do not record user features when the change fails
Date: Fri,  1 Jan 2027 04:53:44 -0500
Message-ID: <3a1b3f0df86fc3ca56fb9141aa37704429d095a2.1798727565.git.houminxi@gmail.com>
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

ovs_dp_change() used to record user features before updating per-CPU
upcall port IDs. An empty per-cpu-pids attribute makes that update fail
with -EINVAL, leaving TC_RECIRC_SHARING set without taking its tc skb
extension reference.

The reference also needs to be released when new_vport() fails after
the feature update and when an old-version OVS_DP_CMD_NEW resets an
existing datapath. Both paths now use ovs_dp_set_user_features(), which
changes the shared static-key reference only when the recirc bit
changes.

The %OVS_DP_F_TC_RECIRC_SHARING bit holds a reference to the global tc
skb extension key. It is not a per-datapath packet-path switch. Packets
continue to use the extension while another datapath or tc classifier
holds a reference. Clearing the bit drops this datapath's reference.

Fixes: 35d39fecbc24 ("net/sched: Enable tc skb ext allocation on chain miss only when needed")
Cc: stable@vger.kernel.org
Signed-off-by: Minxi Hou <houminxi@gmail.com>
---
 net/openvswitch/datapath.c | 47 +++++++++++++++++++++++++++-----------
 1 file changed, 34 insertions(+), 13 deletions(-)

diff --git a/net/openvswitch/datapath.c b/net/openvswitch/datapath.c
index bed2ec57c20b..41b69d88feb4 100644
--- a/net/openvswitch/datapath.c
+++ b/net/openvswitch/datapath.c
@@ -1707,6 +1707,31 @@ static struct datapath *lookup_datapath(struct net *net,
 	return dp ? dp : ERR_PTR(-ENODEV);
 }
 
+/* Called with ovs_mutex. Keeps the recirc sharing reference in sync. */
+static void ovs_dp_set_user_features(struct datapath *dp, u32 features)
+{
+	bool now, was;
+	u32 previous;
+
+	previous = dp->user_features;
+	now = features & OVS_DP_F_TC_RECIRC_SHARING;
+	was = previous & OVS_DP_F_TC_RECIRC_SHARING;
+
+	WRITE_ONCE(dp->user_features, features);
+
+	if (now && !was)
+		tc_skb_ext_tc_enable();
+	else if (!now && was)
+		tc_skb_ext_tc_disable();
+}
+
+static void ovs_dp_clear_recirc_sharing(struct datapath *dp)
+{
+	u32 features = dp->user_features;
+
+	ovs_dp_set_user_features(dp, features & ~OVS_DP_F_TC_RECIRC_SHARING);
+}
+
 static void ovs_dp_reset_user_features(struct sk_buff *skb,
 				       struct genl_info *info)
 {
@@ -1719,7 +1744,7 @@ static void ovs_dp_reset_user_features(struct sk_buff *skb,
 
 	pr_warn("%s: Dropping previously announced user features\n",
 		ovs_dp_name(dp));
-	dp->user_features = 0;
+	ovs_dp_set_user_features(dp, 0);
 }
 
 static int ovs_dp_set_upcall_portids(struct datapath *dp,
@@ -1776,7 +1801,7 @@ u32 ovs_dp_get_upcall_portid(const struct datapath *dp, uint32_t cpu_id)
 
 static int ovs_dp_change(struct datapath *dp, struct nlattr *a[])
 {
-	u32 user_features = 0, old_features = dp->user_features;
+	u32 user_features = 0;
 	int err;
 
 	if (a[OVS_DP_ATTR_USER_FEATURES]) {
@@ -1804,9 +1829,7 @@ static int ovs_dp_change(struct datapath *dp, struct nlattr *a[])
 			return err;
 	}
 
-	dp->user_features = user_features;
-
-	if (dp->user_features & OVS_DP_F_DISPATCH_UPCALL_PER_CPU &&
+	if (user_features & OVS_DP_F_DISPATCH_UPCALL_PER_CPU &&
 	    a[OVS_DP_ATTR_PER_CPU_PIDS]) {
 		/* Upcall Netlink Port IDs have been updated */
 		err = ovs_dp_set_upcall_portids(dp,
@@ -1815,12 +1838,7 @@ static int ovs_dp_change(struct datapath *dp, struct nlattr *a[])
 			return err;
 	}
 
-	if ((dp->user_features & OVS_DP_F_TC_RECIRC_SHARING) &&
-	    !(old_features & OVS_DP_F_TC_RECIRC_SHARING))
-		tc_skb_ext_tc_enable();
-	else if (!(dp->user_features & OVS_DP_F_TC_RECIRC_SHARING) &&
-		 (old_features & OVS_DP_F_TC_RECIRC_SHARING))
-		tc_skb_ext_tc_disable();
+	ovs_dp_set_user_features(dp, user_features);
 
 	return 0;
 }
@@ -1942,6 +1960,7 @@ static int ovs_dp_cmd_new(struct sk_buff *skb, struct genl_info *info)
 err_destroy_portids:
 	kfree(rcu_dereference_raw(dp->upcall_portids));
 err_unlock_and_destroy_meters:
+	ovs_dp_clear_recirc_sharing(dp);
 	ovs_unlock();
 	ovs_meters_exit(dp);
 err_destroy_ports:
@@ -1964,8 +1983,10 @@ static void __dp_destroy(struct datapath *dp)
 	struct flow_table *table = &dp->table;
 	int i;
 
-	if (dp->user_features & OVS_DP_F_TC_RECIRC_SHARING)
-		tc_skb_ext_tc_disable();
+	/* Clear only the recirc bit: the datapath is still on the list with
+	 * its ports attached, and an upcall can still read other bits.
+	 */
+	ovs_dp_clear_recirc_sharing(dp);
 
 	for (i = 0; i < DP_VPORT_HASH_BUCKETS; i++) {
 		struct vport *vport;
