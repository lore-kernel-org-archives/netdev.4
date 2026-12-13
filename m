Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797196435;
	b=fU0CdKjdu3H35oTCUJADYunbDRxaGrhx/NDidAC+ROBsWAeiNdok4yEoroaia1NOFRhW
	 vUA23eZe0sHSyh7+cBSbi5cBCDHyvspOBTre0IKUgfrm9Ek/fbgCFZ4osdeYDYWC8+1Wv
	 YWpKG2wCYOVIB8ATUEVSNaoe4E9A2Zz3WrGEUch6K5rlTt/beX6BBKANcQhgzcNQapLFT
	 e1RTbf/BG087xT+32Jahy50OjvE5XjZrW8A9btjBoWLp7CmTkRHlGHuGX6O/30XCyHAf0
	 nA/vwEPZIX2o/pUci883i8G9Yde4UWkWNBrthPtdlkd0DQtuJUIjnMe5M4qr294Lrsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797196435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tQHu0QxlapmCp9KLY/GbTJIxuQTsVzChmlQFRkY3yYE=;
	b=oCNGLuDcFkQLtqZPJQU7rv3Snrfc9Tp5QjCzS3M/62AeDve5XN3AO5G0ImJD8N7IZBhE
	 z6G3VzAmO5TFUIrZae/rAOwUL2n1JBOZ/nXHMSqqITEnNAzarxISgqU2qRlbvuvP4jrvu
	 jPFIQG4zoLKib4ZI5fYo3P5gQuIi3aEmrBgI8dbPzjozzgc9LUoyoPq6D9iN7bfEUjchp
	 cfCqG6Bdc2NIzjezz/QsB8OTsPmnL4f7gvMURNEBAyWYFxc13L4fwDXE0Y86aaECppWWj
	 4CiIdtErBixST257G3SzCY47ImftbSTnIqJiQs7mw2OFK3ZBu5HAQuZy1Nl5cPiiOUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=iXc840TZ;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60BB6606A330
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 21:13:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60BB6606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=iXc840TZ
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so31992015e9.1
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 13:13:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797196434; x=1797801234; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tQHu0QxlapmCp9KLY/GbTJIxuQTsVzChmlQFRkY3yYE=;
        b=iXc840TZsX4pujo72P5aESonkTIfmqm/LtWrdeFDCmEpwDTwAThr1XxA6kVJsjmf34
         NHGzJXVMNwHO0AKwL++b0mjhFU8Bq+RTvC65kcfBECWjROnPLQyLChHUKEDGPVfKL2Wc
         +1SpGAtAF1X8pdPioYq4aKxkmtORqu8efzPvpssf8k3bRg5TjGGnh5G5qBv8LzaRhgXk
         ybU1ZUOS9tKFlCRTQM+xEkxxJ6L5kntbg1SxNGfuzF0fvuUaleIJEgg/WeJV3WPbC/7X
         doJApIKqJ2Iiy9pvCasujF2IZTDheqIYEMj8y/FnpKM+d3fd0dcHpWdD3sFmvu+NLJsQ
         kqGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797196434; x=1797801234;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tQHu0QxlapmCp9KLY/GbTJIxuQTsVzChmlQFRkY3yYE=;
        b=H0kvu68O8HAMclee3KrD34PGR0BFbLqKrLRtZY0abtfEkwWByz+QBPb+i9009yqmdS
         Zt2IT4Wp9NP/LJkHD4PbowvqTjwue73hD5V6MwShiKGVfK4BZTEOpg1uBaa3fnK4HhdX
         rI6CMkDwYPu1R2x0CyNvY4S64n2himK1ZFQ4icH2SkcCp/cdUD9U0dIAecocYnAFCrZQ
         oKkPrpBTKvr4SfPLXpL8Vf46/1HL7kkxLkwz4+TWuJXWS3Rwc5bmZSFuoNTc13S5qG47
         8wBlyQQ2pGtABtGjTTAZsQX4s/WrahpDRBrnt2aCA27K/qccC2gfjXLbxpzhlqpQ4VGx
         2qrg==
X-Forwarded-Encrypted: i=1; AL+hErEY2oLjqZCHohFx4DxVQ1RDQKQW/aZdLBexTIO01D6Xhu2Pq7oUujS9bnrBY5n4kP3V5LOFZxs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9bItxokRzkykk2AfVaMkgc+kR4zrp874xMq5lHzOUVAfmqJoXM
	SAI7Qf+ji1k3eX641C97Ro71UY2CZo+ZPsx9fEVy/8Lh0Crt+0iWKrYrmFCyJtvqXBA=
X-Gm-Gg: AZFdTZcyRvosEzzjY88ltdjJu4f1Xqn95SRTk+dK9lk0xf5YwVy/V/67kRQMhzQ6/mL
	YywlMNvkZzY1DaOogHjLjY7VQOaUmbiLwTyDtu4PsJjmL1FnNdzo1k7vzTT7bax/Gqg+O/mzPJw
	MLXGtm0TvRYsRqcc2/02d/JsEUBjUv5Mu9HqK9p/0yOZQZtZwlqLgS3z4hA5Iu29kUmfOOjxcWT
	Qz6z7NA7/8pttEKBV7nJhbFq96k2LcLti7eZ+oRBPf6Q2Or1ipOYBFLU9lAnFA3fsd4u2frFn0o
	07a3n9fTRBUv38kFj2pUjugjw2ClIkpb0Mcge8EPDGwfqfErERmSIkKnDFsySCZjbodxgBS8I0H
	As6zG273NAKTWJxPATh47WG7DIJQspeUbe/B25slHS7uej31Is+zvBiO2vmh/+s5/EJrGXwlksT
	mN9k8xttRsH2umweAdUDTK1ZtrSMT1ZBkvTLFuRxCIShGTmEH80SYWP17WHrBPinEoQnxoEG+sO
	i2wenFHncMKrr7jYxKtZK7kNxp13FDGuA3TtnMWEQkyb+qEIYDR7cNAYV/1aIrr3Jr9JXGvuJfB
	zwc9gfWUju1RXjnwPIPZ4ALfAPAijhJqncl7ai81A86/xnF0qQM=
X-Received: by 2002:a05:600c:620a:b0:4bb:7757:fe6d with SMTP id 5b1f17b1804b1-4bc36878633mr73002655e9.11.1797196433776;
        Sun, 13 Dec 2026 13:13:53 -0800 (PST)
Received: from localhost (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4e64c6d91cdsm6156710f8f.23.2026.12.13.13.13.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:13:52 -0800 (PST)
From: Nikolay Aleksandrov <razor@blackwall.org>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Mykola Lysenko <mykolal@meta.com>,
	Willem de Bruijn <willemb@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	Nikolay Aleksandrov <razor@blackwall.org>
Subject: [PATCH bpf-next v2 07/12] bpf: query XDP multi attachments
Date: Sun, 13 Dec 2026 23:13:29 +0200
Message-ID: <20261213211334.3483437-8-razor@blackwall.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261213211334.3483437-1-razor@blackwall.org>
References: <20261213211334.3483437-1-razor@blackwall.org>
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

Report the multi links of a device in execution order through
BPF_PROG_QUERY with BPF_XDP_INGRESS, in the same format as tcx and
netkit. Native and generic XDP cannot be active on a device at the same
time, so the query takes no mode and reports the one that has multi
links. The legacy program is not part of the query; rtnetlink reports it
as before.

A new link is visible to a query as soon as it is attached under RTNL,
but bpf_link_settle() only assigns its ID afterwards. Settle the link
before releasing RTNL, as tcx and netkit do, so a concurrent query
never reports an attached link with ID zero.

Signed-off-by: Nikolay Aleksandrov <razor@blackwall.org>
---
v2:
 - Report only the multi links and take no mode in query_flags.
   rtnetlink already reports the legacy program, replacing it did not
   change the revision, and native and generic XDP cannot be active at
   the same time. This drops BPF_XDP_LEGACY_PROG and the patch that
   factored out bpf_mprog_query_member (Alexei)

Notes to Sashiko:
 - copy_to_user() under RTNL can stall on userfaultfd. Pre-existing:
   tcx and netkit queries do the same via bpf_mprog_query().
 - revision is written without checking a short attribute size. Same
   as the other mprog attach types (see 21c4b99b27f3): BPF_XDP_INGRESS
   is newer than query.revision, so no older caller exists.
 - The revision restarts at one when the chain is recreated after its
   last multi link is removed, so an old expected_revision can match
   again. Same as tcx, which frees its entry and bundle when empty;
   documented in xdp-multi.rst (patch 12).
 - The BPF_PROG_QUERY description in the UAPI header does not mention
   target_ifindex. Pre-existing: it does not cover tcx and netkit
   either, which also query by ifindex.
---
 include/linux/netdevice.h |  2 ++
 kernel/bpf/syscall.c      |  4 ++++
 net/core/dev.c            |  3 ++-
 net/core/xdp_mprog.c      | 22 ++++++++++++++++++++++
 4 files changed, 30 insertions(+), 1 deletion(-)

diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
index 721b79b5087e..aa374145188d 100644
--- a/include/linux/netdevice.h
+++ b/include/linux/netdevice.h
@@ -4446,6 +4446,8 @@ struct sk_buff *dev_hard_start_xmit(struct sk_buff *skb, struct net_device *dev,
 
 int bpf_xdp_link_attach(const union bpf_attr *attr, struct bpf_prog *prog,
 			struct netlink_ext_ack *extack);
+int bpf_xdp_prog_query(const union bpf_attr *attr,
+		       union bpf_attr __user *uattr);
 u8 dev_xdp_prog_count(struct net_device *dev);
 int netif_xdp_propagate(struct net_device *dev, struct netdev_bpf *bpf);
 int dev_xdp_propagate(struct net_device *dev, struct netdev_bpf *bpf);
diff --git a/kernel/bpf/syscall.c b/kernel/bpf/syscall.c
index 4cc601d1eb74..4bae46b9f5e1 100644
--- a/kernel/bpf/syscall.c
+++ b/kernel/bpf/syscall.c
@@ -5082,6 +5082,10 @@ static int bpf_prog_query(const union bpf_attr *attr,
 	case BPF_NETKIT_PRIMARY:
 	case BPF_NETKIT_PEER:
 		return netkit_prog_query(attr, uattr);
+#ifdef CONFIG_NET
+	case BPF_XDP_INGRESS:
+		return bpf_xdp_prog_query(attr, uattr);
+#endif
 	default:
 		return -EINVAL;
 	}
diff --git a/net/core/dev.c b/net/core/dev.c
index 8f6baad7424d..674824ed1d26 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -11053,15 +11053,16 @@ int bpf_xdp_link_attach(const union bpf_attr *attr, struct bpf_prog *prog,
 	else
 		err = dev_xdp_attach_link(dev, extack, link);
 	netdev_unlock_ops(dev);
-	rtnl_unlock();
 
 	if (err) {
+		rtnl_unlock();
 		link->dev = NULL;
 		bpf_link_cleanup(&link_primer);
 		goto out_put_dev;
 	}
 
 	fd = bpf_link_settle(&link_primer);
+	rtnl_unlock();
 	/* link itself doesn't hold dev's refcnt to not complicate shutdown */
 	dev_put(dev);
 	return fd;
diff --git a/net/core/xdp_mprog.c b/net/core/xdp_mprog.c
index 99dc494b5e26..85c177944225 100644
--- a/net/core/xdp_mprog.c
+++ b/net/core/xdp_mprog.c
@@ -416,3 +416,25 @@ bool xdp_mprog_destroy(struct net_device *dev, enum bpf_xdp_mode mode)
 	xdp_mprog_remove(dev, mode, chain);
 	return true;
 }
+
+int bpf_xdp_prog_query(const union bpf_attr *attr,
+		       union bpf_attr __user *uattr)
+{
+	struct net *net = current->nsproxy->net_ns;
+	struct bpf_mprog_entry *entry = NULL;
+	struct xdp_mprog *chain;
+	struct net_device *dev;
+	int err = -ENODEV;
+
+	rtnl_lock();
+	dev = __dev_get_by_index(net, attr->query.target_ifindex);
+	if (dev) {
+		chain = dev_xdp_mprog(dev, XDP_MODE_DRV) ?:
+			dev_xdp_mprog(dev, XDP_MODE_SKB);
+		if (chain)
+			entry = rtnl_dereference(chain->entry);
+		err = bpf_mprog_query(attr, uattr, entry);
+	}
+	rtnl_unlock();
+	return err;
+}
-- 
2.47.3

